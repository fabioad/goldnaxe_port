* Golden Axe (Sega System 16B): Interrupcao de quadro, entradas, creditos, fila de som, seno e aleatorio
* $02F60 a $0395F
loc_02F60:
    movem.l d0-d7/a0-a6,-(a7)                           ; 02F60
    tst.b   $ec1e.w                                     ; 02F64
    bne.w   loc_0316E                                   ; 02F68
    tst.b   $ec1c.w                                     ; 02F6C quadro_pronto
    beq.b   loc_02F7A                                   ; 02F70
    addq.w  #$1,$ed4c.w                                 ; 02F72
    bra.w   loc_030FC                                   ; 02F76
loc_02F7A:
    addq.b  #$1,$ec1c.w                                 ; 02F7A quadro_pronto
    moveq   #$0,d0                                      ; 02F7E
    move.w  $ecc4.w,d0                                  ; 02F80
    swap    d0                                          ; 02F84
    movea.l d0,a2                                       ; 02F86
    lea.l   $1f2000.l,a0                                ; 02F88
    moveq   #$0,d0                                      ; 02F8E
    move.b  $ec95.w,d0                                  ; 02F90 banco_de_tiles
    movep.w d0,$1(a0)                                   ; 02F94
    move.w  $ece2.w,d0                                  ; 02F98
    dc.w    $C07C,$01FF                                 ; 02F9C and.w #$1ff, d0
    move.w  d0,$110e98.l                                ; 02FA0
    move.w  $ece8.w,d0                                  ; 02FA6
    dc.w    $C07C,$01FF                                 ; 02FAA and.w #$1ff, d0
    move.w  d0,$110e90.l                                ; 02FAE
    move.w  $ece4.w,d0                                  ; 02FB4
    dc.w    $C07C,$01FF                                 ; 02FB8 and.w #$1ff, d0
    move.w  d0,$110e9a.l                                ; 02FBC
    move.w  $ecea.w,d0                                  ; 02FC2
    dc.w    $C07C,$01FF                                 ; 02FC6 and.w #$1ff, d0
    move.w  d0,$110e92.l                                ; 02FCA
    movea.l $ecec.w,a0                                  ; 02FD0
    move.w  $ecf4.w,d0                                  ; 02FD4
    move.w  d0,(a0)                                     ; 02FD8
    movea.l $ecf0.w,a0                                  ; 02FDA
    move.w  $ecf6.w,d0                                  ; 02FDE
    move.w  d0,(a0)                                     ; 02FE2
    movea.w #$eb00,a0                                   ; 02FE4
    movea.w #$f800,a1                                   ; 02FE8
    move.w  #$3f,d1                                     ; 02FEC
    bsr.b   sub_0306A                                   ; 02FF0
    movea.w #$ea00,a0                                   ; 02FF2
    movea.w #$f400,a1                                   ; 02FF6
    move.w  #$3f,d1                                     ; 02FFA
    bsr.w   sub_0306A                                   ; 02FFE
    movea.w #$eb40,a0                                   ; 03002
    movea.w #$f800,a1                                   ; 03006
    move.w  #$3f,d1                                     ; 0300A
    bsr.b   sub_0306A                                   ; 0300E
    movea.w #$e608,a0                                   ; 03010
    movea.w #$f400,a1                                   ; 03014
loc_03018:
    moveq   #$0,d0                                      ; 03018
    move.b  (a0),d0                                     ; 0301A
    bmi.b   loc_03030                                   ; 0301C
    addq.w  #$6,a0                                      ; 0301E
    lsl.w   #$4,d0                                      ; 03020
    lea.l   (a1,d0.w),a3                                ; 03022
    move.l  (a3)+,(a2)+                                 ; 03026
    move.l  (a3)+,(a2)+                                 ; 03028
    move.l  (a3)+,(a2)+                                 ; 0302A
    addq.w  #$4,a2                                      ; 0302C
    bra.b   loc_03018                                   ; 0302E
loc_03030:
    movea.w #$eb80,a0                                   ; 03030
    movea.w #$f800,a1                                   ; 03034
    move.w  #$3f,d1                                     ; 03038
    bsr.b   sub_0306A                                   ; 0303C
    movea.w #$ea80,a0                                   ; 0303E
    movea.w #$f400,a1                                   ; 03042
    move.w  #$3f,d1                                     ; 03046
    bsr.b   sub_0306A                                   ; 0304A
    movea.w #$ebc0,a0                                   ; 0304C
    movea.w #$f800,a1                                   ; 03050
    move.w  #$3f,d1                                     ; 03054
    bsr.b   sub_0306A                                   ; 03058
    movea.w #$eac0,a0                                   ; 0305A
    movea.w #$f400,a1                                   ; 0305E
    move.w  #$3f,d1                                     ; 03062
    bsr.b   sub_0306A                                   ; 03066
    bra.b   loc_03084                                   ; 03068

sub_0306A:
    moveq   #$0,d0                                      ; 0306A
    move.b  (a0)+,d0                                    ; 0306C
    bmi.b   loc_0307E                                   ; 0306E
    lsl.w   #$4,d0                                      ; 03070
    lea.l   (a1,d0.w),a3                                ; 03072
    move.l  (a3)+,(a2)+                                 ; 03076
    move.l  (a3)+,(a2)+                                 ; 03078
    move.l  (a3)+,(a2)+                                 ; 0307A
    addq.w  #$4,a2                                      ; 0307C
loc_0307E:
    dbra    d1,sub_0306A                                ; 0307E
    rts                                                 ; 03082
loc_03084:
    move.w  #$ffff,(a2)                                 ; 03084
    move.w  #$ffff,$4(a2)                               ; 03088
    bsr.w   sub_03280                                   ; 0308E
    move.b  $ec18.w,$c40001.l                           ; 03092 controle_de_video
    move.b  $ec94.w,$c43001.l                           ; 0309A
    subq.b  #$1,$ec21.w                                 ; 030A2
    bcc.b   loc_030C0                                   ; 030A6
    addq.b  #$1,$ec20.w                                 ; 030A8
    move.b  #$1d,$ec21.w                                ; 030AC
    btst.b  #$0,$ec20.w                                 ; 030B2
    beq.b   loc_030C0                                   ; 030B8
    move.b  #$3b,$ec21.w                                ; 030BA
loc_030C0:
    tst.b   $ecc2.w                                     ; 030C0
    beq.b   loc_030FC                                   ; 030C4
    addq.b  #$1,$ecc3.w                                 ; 030C6
    move.l  #$7fff7fff,d0                               ; 030CA
    move.l  d0,d1                                       ; 030D0
    move.l  d0,d2                                       ; 030D2
    move.l  d0,d3                                       ; 030D4
    move.b  $ecc3.w,d4                                  ; 030D6
    andi.w  #$7,d4                                      ; 030DA
    beq.b   loc_030EE                                   ; 030DE
    lea.l   loc_66ED0.l,a0                              ; 030E0
    move.l  (a0)+,d0                                    ; 030E6
    move.l  (a0)+,d1                                    ; 030E8
    move.l  (a0)+,d2                                    ; 030EA
    move.l  (a0)+,d3                                    ; 030EC
loc_030EE:
    lea.l   $140040.l,a0                                ; 030EE
    move.l  d0,(a0)+                                    ; 030F4
    move.l  d1,(a0)+                                    ; 030F6
    move.l  d2,(a0)+                                    ; 030F8
    move.l  d3,(a0)+                                    ; 030FA
loc_030FC:
    move.b  $ec96.w,d0                                  ; 030FC
    bsr.w   sub_03338                                   ; 03100
    bsr.w   sub_03314                                   ; 03104
    bsr.w   anima_paleta                                ; 03108 Copia o proximo quadro de um ciclo de paleta.
    addq.l  #$1,$ff80.w                                 ; 0310C
    btst.b  #$0,$ec26.w                                 ; 03110
    bne.b   loc_03148                                   ; 03116
    move.b  $e014.w,d0                                  ; 03118
    addq.b  #$1,$e014.w                                 ; 0311C
    cmpi.b  #$3c,$e014.w                                ; 03120
    bcs.b   loc_03130                                   ; 03126
    clr.b   $e014.w                                     ; 03128
    addq.w  #$1,$e010.w                                 ; 0312C
loc_03130:
    move.b  $e094.w,d0                                  ; 03130
    addq.b  #$1,$e094.w                                 ; 03134
    cmpi.b  #$3c,$e094.w                                ; 03138
    bcs.b   loc_03148                                   ; 0313E
    clr.b   $e094.w                                     ; 03140
    addq.w  #$1,$e090.w                                 ; 03144
loc_03148:
    move.b  $ec96.w,d0                                  ; 03148
    tst.b   $ec02.w                                     ; 0314C
    bne.w   loc_03174                                   ; 03150
    not.b   d0                                          ; 03154
    btst.b  #$2,d0                                      ; 03156
    bne.w   loc_03246                                   ; 0315A
    btst.b  #$7,d0                                      ; 0315E
    bne.w   loc_0326C                                   ; 03162
    andi.b  #$30,d0                                     ; 03166
    bne.w   loc_0319A                                   ; 0316A
loc_0316E:
    movem.l (a7)+,d0-d7/a0-a6                           ; 0316E
    rte                                                 ; 03172
loc_03174:
    btst.b  #$6,$ec26.w                                 ; 03174
    bne.b   loc_0316E                                   ; 0317A
    move.b  #$f0,$ec99.w                                ; 0317C
    clr.b   $ec02.w                                     ; 03182
    btst.b  #$0,$ec26.w                                 ; 03186
    beq.b   loc_0316E                                   ; 0318C
    pea.l   laco_da_atracao.l                           ; 0318E
    move.w  #$2300,-(a7)                                ; 03194
    rte                                                 ; 03198
loc_0319A:
    btst.b  #$0,$ec26.w                                 ; 0319A
    beq.w   loc_0316E                                   ; 031A0
    moveq   #$0,d7                                      ; 031A4
    tst.b   $ec1a.w                                     ; 031A6
    beq.b   loc_031B8                                   ; 031AA
    moveq   #$1,d7                                      ; 031AC
    btst.b  #$0,$ec1b.w                                 ; 031AE
    bne.b   loc_031B8                                   ; 031B4
    moveq   #$2,d7                                      ; 031B6
loc_031B8:
    move.b  $ec00.w,d1                                  ; 031B8
    sub.b   d7,d1                                       ; 031BC
    bcs.w   loc_0316E                                   ; 031BE
    move.b  d1,$ec00.w                                  ; 031C2
    btst.b  #$4,d0                                      ; 031C6
    bne.b   loc_031FE                                   ; 031CA
    btst.b  #$5,d0                                      ; 031CC
    beq.w   loc_0316E                                   ; 031D0
    move.b  #$3,$c43035.l                               ; 031D4
    moveq   #$0,d0                                      ; 031DC
    move.b  d0,$ec28.w                                  ; 031DE
    move.b  d0,$e018.w                                  ; 031E2 frascos_p1
    move.b  d0,$e01a.w                                  ; 031E6
    move.b  #$1,$ec29.w                                 ; 031EA
    move.b  $ec19.w,$e098.w                             ; 031F0 frascos_p2
    move.b  #$1,$e09a.w                                 ; 031F6
    bra.b   loc_03226                                   ; 031FC
loc_031FE:
    move.b  #$1,$c43035.l                               ; 031FE
    move.b  #$1,$ec28.w                                 ; 03206
    move.b  $ec19.w,$e018.w                             ; 0320C frascos_p1
    move.b  #$1,$e01a.w                                 ; 03212
    moveq   #$0,d0                                      ; 03218
    move.b  d0,$ec29.w                                  ; 0321A
    move.b  d0,$e098.w                                  ; 0321E frascos_p2
    move.b  d0,$e09a.w                                  ; 03222
loc_03226:
    move.b  d0,$ec26.w                                  ; 03226
    move.b  d0,$ec09.w                                  ; 0322A
    move.b  d0,$ec0a.w                                  ; 0322E
    move.b  d0,$ec0d.w                                  ; 03232
    move.b  d0,$ec0e.w                                  ; 03236
    pea.l   tela_selecao.l                              ; 0323A
    move.w  #$2300,-(a7)                                ; 03240
    rte                                                 ; 03244
loc_03246:
    btst.b  #$2,$ec96.w                                 ; 03246
    beq.b   loc_03246                                   ; 0324C
    moveq   #$7f,d0                                     ; 0324E
loc_03250:
    dbra    d0,loc_03250                                ; 03250
    move.b  #$0,$ecfc.w                                 ; 03254
    move.b  #$ff,$ec1e.w                                ; 0325A
    pea.l   modo_de_teste.l                             ; 03260
    move.w  #$2300,-(a7)                                ; 03266
    rte                                                 ; 0326A
loc_0326C:
    btst.b  #$7,$ec96.w                                 ; 0326C
    beq.b   loc_0326C                                   ; 03272
    pea.l   partida.l                                   ; 03274
    move.w  #$2300,-(a7)                                ; 0327A
    rte                                                 ; 0327E

sub_03280:
    movea.l $f002.w,a2                                  ; 03280
    lea.l   $f006.w,a3                                  ; 03284
    tst.b   (a3)                                        ; 03288
    beq.b   loc_032B4                                   ; 0328A
loc_0328C:
    movea.l (a2)+,a1                                    ; 0328C
    movea.l (a2)+,a0                                    ; 0328E
    move.l  (a0)+,(a1)+                                 ; 03290
    move.l  (a0)+,(a1)+                                 ; 03292
    move.l  (a0)+,(a1)+                                 ; 03294
    move.l  (a0)+,(a1)+                                 ; 03296
    move.l  (a0)+,(a1)+                                 ; 03298
    move.l  (a0)+,(a1)+                                 ; 0329A
    move.l  (a0),(a1)                                   ; 0329C
    cmpa.l  #$fffff400,a2                               ; 0329E
    bcs.b   loc_032AC                                   ; 032A4
    suba.l  #$200,a2                                    ; 032A6
loc_032AC:
    subq.b  #$1,(a3)                                    ; 032AC
    bne.b   loc_0328C                                   ; 032AE
    move.l  a2,$f002.w                                  ; 032B0
loc_032B4:
    rts                                                 ; 032B4

* Copia de toca_som usada pela interrupcao (som da ficha).
toca_som_na_interrupcao:
    tst.b   d0                                          ; 032B6
    beq.w   loc_0330A                                   ; 032B8
    btst.b  #$0,$ec26.w                                 ; 032BC
    beq.b   loc_032CA                                   ; 032C2
    dc.w    $B03C,$009C                                 ; 032C4 cmp.b #$9c, d0
    bne.b   loc_03308                                   ; 032C8
loc_032CA:
    moveq   #$0,d1                                      ; 032CA
    move.w  #$2700,sr                                   ; 032CC
    movea.w $ec3e.w,a0                                  ; 032D0
    move.b  $ec3c.w,d1                                  ; 032D4
    move.w  #$2300,sr                                   ; 032D8
    or.w    d1,d1                                       ; 032DC
    beq.b   loc_03302                                   ; 032DE
    dc.w    $B27C,$0020                                 ; 032E0 cmp.w #$20, d1
    bne.b   loc_032EE                                   ; 032E4
    move.b  #$3,$1.l                                    ; 032E6
loc_032EE:
    subq.w  #$1,d1                                      ; 032EE
loc_032F0:
    cmp.b   (a0)+,d0                                    ; 032F0
    beq.b   loc_03308                                   ; 032F2
    cmpa.w  #$ec60,a0                                   ; 032F4
    bne.b   loc_032FE                                   ; 032F8
    movea.w #$ec40,a0                                   ; 032FA ax_na_cauda_estado_04
loc_032FE:
    dbra    d1,loc_032F0                                ; 032FE
loc_03302:
    move.b  d0,(a0)                                     ; 03302
    addq.b  #$1,$ec3c.w                                 ; 03304
loc_03308:
    rts                                                 ; 03308
loc_0330A:
    move.b  d0,$ec3c.w                                  ; 0330A
    move.b  d0,$ecfc.w                                  ; 0330E
    rts                                                 ; 03312

sub_03314:
    move.b  $ec3c.w,d0                                  ; 03314
    beq.b   loc_03308                                   ; 03318
    movea.w $ec3e.w,a0                                  ; 0331A
    move.b  (a0)+,$ecfc.w                               ; 0331E
    cmpa.w  #$ec60,a0                                   ; 03322
    bne.b   loc_0332C                                   ; 03326
    movea.w #$ec40,a0                                   ; 03328 ax_na_cauda_estado_04
loc_0332C:
    move.w  a0,$ec3e.w                                  ; 0332C
    subq.b  #$1,d0                                      ; 03330
    move.b  d0,$ec3c.w                                  ; 03332
    rts                                                 ; 03336

sub_03338:
    cmpi.b  #$a,$ec00.w                                 ; 03338
    bcs.b   loc_03344                                   ; 0333E
    clr.b   $ec00.w                                     ; 03340
loc_03344:
    not.b   d0                                          ; 03344
    andi.b  #$b,d0                                      ; 03346
    move.b  $ec03.w,d1                                  ; 0334A
    move.b  d0,$ec03.w                                  ; 0334E
    not.b   d0                                          ; 03352
    and.b   d1,d0                                       ; 03354
    beq.b   loc_033A4                                   ; 03356
    btst.b  #$3,d0                                      ; 03358
    beq.b   loc_03364                                   ; 0335C
    moveq   #$1,d1                                      ; 0335E
    bsr.w   sub_0348E                                   ; 03360
loc_03364:
    lea.l   $ec08.w,a0                                  ; 03364
    lea.l   $ec04.w,a1                                  ; 03368
    btst.b  #$0,d0                                      ; 0336C
    beq.b   loc_03380                                   ; 03370
    move.b  #$11,$c43035.l                              ; 03372
    bsr.w   sub_0350A                                   ; 0337A
    bsr.b   sub_033B8                                   ; 0337E
loc_03380:
    move.b  $ec0c.w,d1                                  ; 03380
    cmp.b   (a0),d1                                     ; 03384
    beq.b   loc_03390                                   ; 03386
    lea.l   $ec0c.w,a0                                  ; 03388
    lea.l   $ec06.w,a1                                  ; 0338C
loc_03390:
    btst.b  #$1,d0                                      ; 03390
    beq.b   loc_033A4                                   ; 03394
    move.b  #$11,$c43035.l                              ; 03396
    bsr.w   sub_03518                                   ; 0339E
    bsr.b   sub_033B8                                   ; 033A2
loc_033A4:
    lea.l   $ec04.w,a1                                  ; 033A4
    moveq   #$1,d1                                      ; 033A8
    bsr.w   sub_034B8                                   ; 033AA
    lea.l   $ec06.w,a1                                  ; 033AE
    moveq   #$2,d1                                      ; 033B2
    bra.w   sub_034B8                                   ; 033B4

sub_033B8:
    moveq   #$0,d2                                      ; 033B8
    move.b  (a0),d2                                     ; 033BA
    cmpi.b  #$14,d2                                     ; 033BC
    bge.b   loc_03426                                   ; 033C0
    moveq   #$0,d1                                      ; 033C2
    jmp     loc_033C8(pc,d2.l)                          ; 033C4
loc_033C8:
    dc.w    $601C,$6018,$6014,$6010,$600C,$6008,$6016,$601C; 033C8
    dc.w    $6024,$602C,$5201,$5201,$5201,$5201,$5201,$5201; 033D8
    dc.w    $616C,$6066,$4A28,$0001,$6622,$601A,$0C28,$0002; 033E8
    dc.w    $0001,$6C18,$6010,$0C28,$0003,$0001,$6C0E,$6006; 033F8
    dc.w    $4A28,$0001,$6610,$5228,$0001,$603E,$4228,$0001; 03408
    dc.w    $7201,$613A,$6034,$4228,$0001,$7203,$60F4   ; 03418
loc_03426:
    subi.b  #$14,d2                                     ; 03426
    lea.l   loc_035E6(pc),a2                            ; 0342A
    move.w  (a2,d2.w),d2                                ; 0342E
    lea.l   (a2,d2.w),a2                                ; 03432
    moveq   #$0,d1                                      ; 03436
    move.b  $2(a0),d1                                   ; 03438
    addq.b  #$1,d1                                      ; 0343C
    cmp.b   (a2),d1                                     ; 0343E
    lea.l   (a2,d1.w),a4                                ; 03440
    blt.b   loc_03448                                   ; 03444
    moveq   #$0,d1                                      ; 03446
loc_03448:
    move.b  d1,$2(a0)                                   ; 03448
    move.b  (a4),d1                                     ; 0344C
    beq.b   loc_03452                                   ; 0344E
    bsr.b   sub_03456                                   ; 03450
loc_03452:
    addq.b  #$1,(a1)                                    ; 03452
    rts                                                 ; 03454

sub_03456:
    move.b  d1,$ec02.w                                  ; 03456
    move.b  d1,d2                                       ; 0345A
    add.b   $ec00.w,d1                                  ; 0345C
    cmpi.b  #$9,d1                                      ; 03460
    bls.b   loc_03476                                   ; 03464
    moveq   #$9,d2                                      ; 03466
    sub.b   $ec00.w,d2                                  ; 03468
    move.b  #$9,$ec00.w                                 ; 0346C
    bra.w   loc_03526                                   ; 03472
loc_03476:
    move.b  d1,$ec00.w                                  ; 03476
    movem.w d0-d2/a0-a1,-(a7)                           ; 0347A
    move.b  #$9c,d0                                     ; 0347E
    bsr.w   toca_som_na_interrupcao                     ; 03482 Copia de toca_som usada pela interrupcao (som da ficha).
    movem.w (a7)+,d0-d2/a0-a1                           ; 03486
    bra.w   loc_03526                                   ; 0348A

sub_0348E:
    move.b  d1,$ec02.w                                  ; 0348E
    add.b   $ec00.w,d1                                  ; 03492
    cmpi.b  #$9,d1                                      ; 03496
    bls.b   loc_034A4                                   ; 0349A
    move.b  #$9,$ec00.w                                 ; 0349C
    rts                                                 ; 034A2
loc_034A4:
    move.b  d1,$ec00.w                                  ; 034A4
    bra.w   loc_03536                                   ; 034A8
    move.b  #$9c,d0                                     ; 034AC
    bra.w   toca_som_na_interrupcao                     ; 034B0
    dc.w    $4E71,$4E71                                 ; 034B4

sub_034B8:
    move.b  (a1),d0                                     ; 034B8
    beq.b   loc_034D6                                   ; 034BA
    bmi.b   loc_034F8                                   ; 034BC
    tst.b   $1(a1)                                      ; 034BE
    bne.b   loc_034D8                                   ; 034C2
    or.b    d1,$ec18.w                                  ; 034C4 controle_de_video
    move.b  $ec18.w,$c40001.l                           ; 034C8 controle_de_video
    move.b  #$6,$1(a1)                                  ; 034D0
loc_034D6:
    rts                                                 ; 034D6
loc_034D8:
    subq.b  #$1,$1(a1)                                  ; 034D8
    bne.b   loc_034D6                                   ; 034DC
    not.w   d1                                          ; 034DE
    and.b   d1,$ec18.w                                  ; 034E0 controle_de_video
    move.b  $ec18.w,$c40001.l                           ; 034E4 controle_de_video
    move.b  #$6,$1(a1)                                  ; 034EC
    bset.b  #$7,(a1)                                    ; 034F2
    rts                                                 ; 034F6
loc_034F8:
    subq.b  #$1,$1(a1)                                  ; 034F8
    bne.b   loc_034D6                                   ; 034FC
    move.b  (a1),d1                                     ; 034FE
    andi.b  #$7f,d1                                     ; 03500
    subq.b  #$1,d1                                      ; 03504
    move.b  d1,(a1)                                     ; 03506
    rts                                                 ; 03508

sub_0350A:
    movem.l d0-d1/d3/a0-a1/a6,-(a7)                     ; 0350A
    lea.l   $ff00.w,a6                                  ; 0350E
    addq.w  #$1,$10(a6)                                 ; 03512 x
    bra.b   loc_03542                                   ; 03516

sub_03518:
    movem.l d0-d1/d3/a0-a1/a6,-(a7)                     ; 03518
    lea.l   $ff00.w,a6                                  ; 0351C
    addq.w  #$1,$12(a6)                                 ; 03520
    bra.b   loc_03542                                   ; 03524
loc_03526:
    movem.l d0-d1/d3/a0-a1/a6,-(a7)                     ; 03526
    lea.l   $ff00.w,a6                                  ; 0352A
    ext.w   d2                                          ; 0352E
    add.w   d2,$14(a6)                                  ; 03530 z
    bra.b   loc_03542                                   ; 03534
loc_03536:
    movem.l d0-d1/d3/a0-a1/a6,-(a7)                     ; 03536
    lea.l   $ff00.w,a6                                  ; 0353A
    addq.w  #$1,$16(a6)                                 ; 0353E
loc_03542:
    lea.l   $10(a6),a0                                  ; 03542 x
    moveq   #$0,d0                                      ; 03546
    move.w  #$37,d1                                     ; 03548
loc_0354C:
    tst.b   $0.l                                        ; 0354C
    move.w  (a0)+,d3                                    ; 03552
    eor.w   d3,d0                                       ; 03554
    lsr.w   #$1,d0                                      ; 03556
    bcc.w   loc_03560                                   ; 03558
    eori.w  #$8810,d0                                   ; 0355C
loc_03560:
    dbra    d1,loc_0354C                                ; 03560
    move.w  d0,$e(a6)                                   ; 03564
    move.l  $ff80.w,$0.w(a6)                            ; 03568 flags
    lea.l   $ff00.w,a0                                  ; 0356E
    lea.l   $ff80.w,a1                                  ; 03572
    move.w  #$1f,d0                                     ; 03576
loc_0357A:
    move.w  (a0)+,(a1)+                                 ; 0357A
    dbra    d0,loc_0357A                                ; 0357C
    movem.l (a7)+,d0-d1/d3/a0-a1/a6                     ; 03580
    rts                                                 ; 03584

* Copia o proximo quadro de um ciclo de paleta.
anima_paleta:
    lea.l   $ee01.w,a0                                  ; 03586
    tst.b   (a0)+                                       ; 0358A
    beq.b   loc_035C6                                   ; 0358C
    move.w  (a0)+,d0                                    ; 0358E
    move.l  #$140000,d2                                 ; 03590
loc_03596:
    tas.b   $3(a0)                                      ; 03596
    bne.b   loc_035BC                                   ; 0359A
    movea.l $4(a0),a1                                   ; 0359C
    move.w  $8(a0),d2                                   ; 035A0
    movea.l d2,a2                                       ; 035A4
    move.w  $a(a0),d1                                   ; 035A6
loc_035AA:
    move.l  (a1),(a2)+                                  ; 035AA
    move.l  $4(a1),(a2)+                                ; 035AC
    move.l  $8(a1),(a2)+                                ; 035B0
    move.l  $c(a1),(a2)+                                ; 035B4
    dbra    d1,loc_035AA                                ; 035B8
loc_035BC:
    subq.w  #$1,(a0)                                    ; 035BC
    adda.w  #$c,a0                                      ; 035BE
    dbra    d0,loc_03596                                ; 035C2
loc_035C6:
    rts                                                 ; 035C6
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 035C8
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$100F,$7FFF   ; 035D8
loc_035E6:
    dc.w    $000A,$0011,$0016,$001C,$0021,$0600,$0100,$0101; 035E6
    dc.w    $0104,$0001,$0002,$0501,$0101,$0102,$0401,$0101; 035F6
    dc.w    $0202,$0102,$2030,$4050,$6070,$8090,$4E71,$4E71; 03606

* Poe o comando D0 na fila $EC40.
toca_som:
    tst.b   d0                                          ; 03616
    beq.w   loc_03674                                   ; 03618
    btst.b  #$0,$ec26.w                                 ; 0361C
    beq.b   loc_03634                                   ; 03622
    move.b  $ec1b.w,d1                                  ; 03624
    andi.b  #$2,d1                                      ; 03628
    beq.b   loc_03634                                   ; 0362C
    dc.w    $B03C,$009C                                 ; 0362E cmp.b #$9c, d0
    bne.b   loc_03672                                   ; 03632
loc_03634:
    moveq   #$0,d1                                      ; 03634
    move.w  #$2700,sr                                   ; 03636
    movea.w $ec3e.w,a0                                  ; 0363A
    move.b  $ec3c.w,d1                                  ; 0363E
    move.w  #$2300,sr                                   ; 03642
    or.w    d1,d1                                       ; 03646
    beq.b   loc_0366C                                   ; 03648
    dc.w    $B27C,$0020                                 ; 0364A cmp.w #$20, d1
    bne.b   loc_03658                                   ; 0364E
    move.b  #$3,$1.l                                    ; 03650
loc_03658:
    subq.w  #$1,d1                                      ; 03658
loc_0365A:
    cmp.b   (a0)+,d0                                    ; 0365A
    beq.b   loc_03672                                   ; 0365C
    cmpa.w  #$ec60,a0                                   ; 0365E
    bne.b   loc_03668                                   ; 03662
    movea.w #$ec40,a0                                   ; 03664 ax_na_cauda_estado_04
loc_03668:
    dbra    d1,loc_0365A                                ; 03668
loc_0366C:
    move.b  d0,(a0)                                     ; 0366C
    addq.b  #$1,$ec3c.w                                 ; 0366E
loc_03672:
    rts                                                 ; 03672
loc_03674:
    move.b  d0,$ec3c.w                                  ; 03674
    move.b  d0,$fe0007.l                                ; 03678
    rts                                                 ; 0367E

sub_03680:
    sub.w   d2,d0                                       ; 03680
    beq.b   loc_036EA                                   ; 03682
    bmi.b   loc_036B6                                   ; 03684
    sub.w   d3,d1                                       ; 03686
    beq.b   loc_036AE                                   ; 03688
    bmi.b   loc_0369A                                   ; 0368A
    bsr.b   sub_03706                                   ; 0368C
    beq.b   loc_036AE                                   ; 0368E
    cmpi.w  #$80,d1                                     ; 03690
    beq.b   loc_036FE                                   ; 03694
    bra.w   sub_03730                                   ; 03696
loc_0369A:
    neg.w   d1                                          ; 0369A
    bsr.b   sub_03706                                   ; 0369C
    beq.b   loc_036AE                                   ; 0369E
    cmpi.w  #$80,d1                                     ; 036A0
    beq.b   loc_036F6                                   ; 036A4
    bsr.w   sub_03730                                   ; 036A6
    neg.w   d1                                          ; 036AA
    rts                                                 ; 036AC
loc_036AE:
    move.w  #$100,d0                                    ; 036AE
    moveq   #$0,d1                                      ; 036B2
    rts                                                 ; 036B4
loc_036B6:
    neg.w   d0                                          ; 036B6
    sub.w   d3,d1                                       ; 036B8
    beq.b   loc_036E2                                   ; 036BA
    bmi.b   loc_036CE                                   ; 036BC
    bsr.b   sub_03706                                   ; 036BE
    beq.b   loc_036E2                                   ; 036C0
    cmpi.w  #$80,d1                                     ; 036C2
    beq.b   loc_036FE                                   ; 036C6
    bsr.b   sub_03730                                   ; 036C8
    neg.w   d0                                          ; 036CA
    rts                                                 ; 036CC
loc_036CE:
    neg.w   d1                                          ; 036CE
    bsr.b   sub_03706                                   ; 036D0
    beq.b   loc_036E2                                   ; 036D2
    cmpi.w  #$80,d1                                     ; 036D4
    beq.b   loc_036F6                                   ; 036D8
    bsr.b   sub_03730                                   ; 036DA
    neg.w   d0                                          ; 036DC
    neg.w   d1                                          ; 036DE
    rts                                                 ; 036E0
loc_036E2:
    move.w  #$ff00,d0                                   ; 036E2
    moveq   #$0,d1                                      ; 036E6
    rts                                                 ; 036E8
loc_036EA:
    moveq   #$0,d0                                      ; 036EA
    sub.w   d3,d1                                       ; 036EC
    bmi.b   loc_036F6                                   ; 036EE
    move.w  #$100,d1                                    ; 036F0
    rts                                                 ; 036F4
loc_036F6:
    moveq   #$0,d0                                      ; 036F6
    move.w  #$ff00,d1                                   ; 036F8
    rts                                                 ; 036FC
loc_036FE:
    moveq   #$0,d0                                      ; 036FE
    move.w  #$100,d1                                    ; 03700
    rts                                                 ; 03704

sub_03706:
    cmp.w   d0,d1                                       ; 03706
    beq.b   loc_03726                                   ; 03708
    bcc.b   loc_03716                                   ; 0370A
    ext.l   d1                                          ; 0370C
    rol.l   #$8,d1                                      ; 0370E
    divu.w  d0,d1                                       ; 03710
    lsr.w   #$2,d1                                      ; 03712
    rts                                                 ; 03714
loc_03716:
    ext.l   d0                                          ; 03716
    rol.l   #$8,d0                                      ; 03718
    divu.w  d1,d0                                       ; 0371A
    lsr.w   #$2,d0                                      ; 0371C
    move.w  #$80,d1                                     ; 0371E
    sub.w   d0,d1                                       ; 03722
    rts                                                 ; 03724
loc_03726:
    moveq   #$40,d1                                     ; 03726
    rts                                                 ; 03728

sub_0372A:
    lea.l   loc_038DE(pc),a0                            ; 0372A
    bra.b   loc_03734                                   ; 0372E

sub_03730:
    lea.l   loc_0385E(pc),a0                            ; 03730
loc_03734:
    cmpi.w  #$41,d1                                     ; 03734
    bcc.b   loc_03740                                   ; 03738
    subq.w  #$1,d1                                      ; 0373A
    add.w   d1,d1                                       ; 0373C
    bra.b   sub_0374E                                   ; 0373E
loc_03740:
    moveq   #$7f,d0                                     ; 03740
    sub.w   d1,d0                                       ; 03742
    move.w  d0,d1                                       ; 03744
    add.w   d1,d1                                       ; 03746
    bsr.b   sub_0374E                                   ; 03748
    exg     d0,d1                                       ; 0374A
    rts                                                 ; 0374C

sub_0374E:
    ext.l   d1                                          ; 0374E
    adda.l  d1,a0                                       ; 03750
    moveq   #$0,d0                                      ; 03752
    moveq   #$0,d1                                      ; 03754
    move.b  (a0)+,d1                                    ; 03756
    move.b  (a0),d0                                     ; 03758
    rts                                                 ; 0375A

sub_0375C:
    sub.w   d2,d0                                       ; 0375C
    beq.b   loc_037AE                                   ; 0375E
    bmi.b   loc_03782                                   ; 03760
    sub.w   d3,d1                                       ; 03762
    beq.b   loc_0377E                                   ; 03764
    bmi.b   loc_0376E                                   ; 03766
    bsr.b   sub_03706                                   ; 03768
    beq.b   loc_0377E                                   ; 0376A
    rts                                                 ; 0376C
loc_0376E:
    neg.w   d1                                          ; 0376E
    bsr.b   sub_03706                                   ; 03770
    beq.b   loc_0377E                                   ; 03772
    move.w  #$200,d0                                    ; 03774
    sub.w   d1,d0                                       ; 03778
    move.w  d0,d1                                       ; 0377A
    rts                                                 ; 0377C
loc_0377E:
    moveq   #$0,d1                                      ; 0377E
    rts                                                 ; 03780
loc_03782:
    neg.w   d0                                          ; 03782
    sub.w   d3,d1                                       ; 03784
    beq.b   loc_037A8                                   ; 03786
    bmi.b   loc_0379A                                   ; 03788
    bsr.w   sub_03706                                   ; 0378A
    beq.b   loc_037A8                                   ; 0378E
    move.w  #$100,d0                                    ; 03790
    sub.w   d1,d0                                       ; 03794
    move.w  d0,d1                                       ; 03796
    rts                                                 ; 03798
loc_0379A:
    neg.w   d1                                          ; 0379A
    bsr.w   sub_03706                                   ; 0379C
    beq.b   loc_037A8                                   ; 037A0
    addi.w  #$100,d1                                    ; 037A2
    rts                                                 ; 037A6
loc_037A8:
    move.w  #$100,d1                                    ; 037A8
    rts                                                 ; 037AC
loc_037AE:
    sub.w   d3,d1                                       ; 037AE
    bmi.b   loc_037B8                                   ; 037B0
    move.w  #$80,d1                                     ; 037B2
    rts                                                 ; 037B6
loc_037B8:
    move.w  #$180,d1                                    ; 037B8
    rts                                                 ; 037BC
    lea.l   sub_0372A(pc),a0                            ; 037BE
    bra.b   loc_037C8                                   ; 037C2

* Tabela de seno.
seno_cosseno:
    lea.l   sub_03730(pc),a0                            ; 037C4
loc_037C8:
    btst.b  #$8,d1                                      ; 037C8
    bne.b   loc_03802                                   ; 037CC
    btst.b  #$7,d1                                      ; 037CE
    bne.b   loc_037E6                                   ; 037D2
    andi.w  #$7f,d1                                     ; 037D4
    beq.w   loc_037DE                                   ; 037D8
    jmp     (a0)                                        ; 037DC
loc_037DE:
    move.w  #$100,d0                                    ; 037DE
    moveq   #$0,d1                                      ; 037E2
    rts                                                 ; 037E4
loc_037E6:
    andi.w  #$7f,d1                                     ; 037E6
    beq.b   loc_037FA                                   ; 037EA
    move.w  #$80,d0                                     ; 037EC
    sub.w   d1,d0                                       ; 037F0
    move.w  d0,d1                                       ; 037F2
    jsr     (a0)                                        ; 037F4
    neg.w   d0                                          ; 037F6
    rts                                                 ; 037F8
loc_037FA:
    moveq   #$0,d0                                      ; 037FA
    move.w  #$100,d1                                    ; 037FC
    rts                                                 ; 03800
loc_03802:
    btst.b  #$7,d1                                      ; 03802
    bne.b   loc_0381E                                   ; 03806
    andi.w  #$7f,d1                                     ; 03808
    beq.b   loc_03816                                   ; 0380C
    jsr     (a0)                                        ; 0380E
    neg.w   d0                                          ; 03810
    neg.w   d1                                          ; 03812
    rts                                                 ; 03814
loc_03816:
    move.w  #$ff00,d0                                   ; 03816
    moveq   #$0,d1                                      ; 0381A
    rts                                                 ; 0381C
loc_0381E:
    andi.w  #$7f,d1                                     ; 0381E
    beq.b   loc_03832                                   ; 03822
    move.w  #$80,d0                                     ; 03824
    sub.w   d1,d0                                       ; 03828
    move.w  d0,d1                                       ; 0382A
    jsr     (a0)                                        ; 0382C
    neg.w   d1                                          ; 0382E
    rts                                                 ; 03830
loc_03832:
    moveq   #$0,d0                                      ; 03832
    move.w  #$ff00,d1                                   ; 03834
    rts                                                 ; 03838
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 0383A
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 0384A
    dc.w    $4E71,$4E71                                 ; 0385A
loc_0385E:
    dc.w    $03FF,$07FF,$0BFF,$0FFF,$13FF,$17FE,$1BFE,$1FFE; 0385E
    dc.w    $23FD,$27FC,$2BFC,$2FFB,$32FA,$36FA,$3AF9,$3EF8; 0386E
    dc.w    $41F7,$45F6,$48F5,$4CF4,$4FF3,$53F2,$56F0,$59EF; 0387E
    dc.w    $5DEE,$60ED,$63EB,$66EA,$69E9,$6CE7,$6FE6,$72E4; 0388E
    dc.w    $75E3,$78E2,$7AE0,$7DDF,$80DD,$82DC,$85DA,$87D9; 0389E
    dc.w    $8AD7,$8CD6,$8ED4,$91D2,$93D1,$95CF,$97CE,$99CC; 038AE
    dc.w    $9BCB,$9DC7,$9FC8,$A1C6,$A3C5,$A5C3,$A6C2,$A8C0; 038BE
    dc.w    $AABF,$ABBD,$ADBC,$AFBA,$B0B9,$B2B7,$B3B6,$B5B5; 038CE
loc_038DE:
    dc.w    $03FF,$06FF,$09FF,$0DFF,$10FF,$13FE,$16FE,$19FE; 038DE
    dc.w    $1CFD,$1FFD,$22FD,$25FC,$29FC,$2CFB,$2FFB,$32FA; 038EE
    dc.w    $35F9,$38F9,$3BF8,$3EF7,$41F7,$44F6,$47F5,$4AF4; 038FE
    dc.w    $4DF3,$50F2,$53F1,$56F0,$59EF,$5CEE,$5FED,$62EC; 0390E
    dc.w    $64EA,$67E9,$6AE8,$6DE7,$70E5,$73E4,$75E2,$78E1; 0391E
    dc.w    $7BDF,$7EDE,$80DC,$83DB,$86D9,$88D7,$8BD6,$8ED4; 0392E
    dc.w    $90D2,$93D0,$95CF,$98CD,$9ACB,$9DC9,$9FC7,$A2C5; 0393E
    dc.w    $A4C3,$A7C1,$A9BF,$ABBD,$AEBB,$B0B9,$B2B7,$B4B4; 0394E
    dc.w    $4E71                                       ; 0395E
