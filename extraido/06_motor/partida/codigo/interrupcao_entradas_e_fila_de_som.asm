; ====================================================================================================
; Golden Axe (Sega System 16B) - Interrupcao de quadro, entradas, creditos, fila de som, seno e aleatorio
; ROM do 68000: $02F60 a $0395F
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================
loc_02F60:
    movem.l d0-d7/a0-a6, -(a7)                      ; 02F60  48e7fffe
    tst.b   $ec1e.w                                 ; 02F64  4a38ec1e
    bne.w   loc_0316E                               ; 02F68  66000204
    tst.b   $ec1c.w                                 ; 02F6C  4a38ec1c  quadro_pronto
    beq.b   loc_02F7A                               ; 02F70  6708
    addq.w  #$1, $ed4c.w                            ; 02F72  5278ed4c
    bra.w   loc_030FC                               ; 02F76  60000184
loc_02F7A:
    addq.b  #$1, $ec1c.w                            ; 02F7A  5238ec1c  quadro_pronto
    moveq   #$0, d0                                 ; 02F7E  7000
    move.w  $ecc4.w, d0                             ; 02F80  3038ecc4
    swap    d0                                      ; 02F84  4840
    movea.l d0, a2                                  ; 02F86  2440
    lea.l   $1f2000.l, a0                           ; 02F88  41f9001f2000
    moveq   #$0, d0                                 ; 02F8E  7000
    move.b  $ec95.w, d0                             ; 02F90  1038ec95  banco_de_tiles
    movep.w d0, $1(a0)                              ; 02F94  01880001
    move.w  $ece2.w, d0                             ; 02F98  3038ece2
    and.w   #$1ff, d0                               ; 02F9C  c07c01ff
    move.w  d0, $110e98.l                           ; 02FA0  33c000110e98
    move.w  $ece8.w, d0                             ; 02FA6  3038ece8
    and.w   #$1ff, d0                               ; 02FAA  c07c01ff
    move.w  d0, $110e90.l                           ; 02FAE  33c000110e90
    move.w  $ece4.w, d0                             ; 02FB4  3038ece4
    and.w   #$1ff, d0                               ; 02FB8  c07c01ff
    move.w  d0, $110e9a.l                           ; 02FBC  33c000110e9a
    move.w  $ecea.w, d0                             ; 02FC2  3038ecea
    and.w   #$1ff, d0                               ; 02FC6  c07c01ff
    move.w  d0, $110e92.l                           ; 02FCA  33c000110e92
    movea.l $ecec.w, a0                             ; 02FD0  2078ecec
    move.w  $ecf4.w, d0                             ; 02FD4  3038ecf4
    move.w  d0, (a0)                                ; 02FD8  3080
    movea.l $ecf0.w, a0                             ; 02FDA  2078ecf0
    move.w  $ecf6.w, d0                             ; 02FDE  3038ecf6
    move.w  d0, (a0)                                ; 02FE2  3080
    movea.w #$eb00, a0                              ; 02FE4  307ceb00
    movea.w #$f800, a1                              ; 02FE8  327cf800
    move.w  #$3f, d1                                ; 02FEC  323c003f
    bsr.b   sub_0306A                               ; 02FF0  6178
    movea.w #$ea00, a0                              ; 02FF2  307cea00
    movea.w #$f400, a1                              ; 02FF6  327cf400
    move.w  #$3f, d1                                ; 02FFA  323c003f
    bsr.w   sub_0306A                               ; 02FFE  6100006a
    movea.w #$eb40, a0                              ; 03002  307ceb40
    movea.w #$f800, a1                              ; 03006  327cf800
    move.w  #$3f, d1                                ; 0300A  323c003f
    bsr.b   sub_0306A                               ; 0300E  615a
    movea.w #$e608, a0                              ; 03010  307ce608
    movea.w #$f400, a1                              ; 03014  327cf400
loc_03018:
    moveq   #$0, d0                                 ; 03018  7000
    move.b  (a0), d0                                ; 0301A  1010
    bmi.b   loc_03030                               ; 0301C  6b12
    addq.w  #$6, a0                                 ; 0301E  5c48
    lsl.w   #$4, d0                                 ; 03020  e948
    lea.l   (a1, d0.w), a3                          ; 03022  47f10000
    move.l  (a3)+, (a2)+                            ; 03026  24db
    move.l  (a3)+, (a2)+                            ; 03028  24db
    move.l  (a3)+, (a2)+                            ; 0302A  24db
    addq.w  #$4, a2                                 ; 0302C  584a
    bra.b   loc_03018                               ; 0302E  60e8
loc_03030:
    movea.w #$eb80, a0                              ; 03030  307ceb80
    movea.w #$f800, a1                              ; 03034  327cf800
    move.w  #$3f, d1                                ; 03038  323c003f
    bsr.b   sub_0306A                               ; 0303C  612c
    movea.w #$ea80, a0                              ; 0303E  307cea80
    movea.w #$f400, a1                              ; 03042  327cf400
    move.w  #$3f, d1                                ; 03046  323c003f
    bsr.b   sub_0306A                               ; 0304A  611e
    movea.w #$ebc0, a0                              ; 0304C  307cebc0
    movea.w #$f800, a1                              ; 03050  327cf800
    move.w  #$3f, d1                                ; 03054  323c003f
    bsr.b   sub_0306A                               ; 03058  6110
    movea.w #$eac0, a0                              ; 0305A  307ceac0
    movea.w #$f400, a1                              ; 0305E  327cf400
    move.w  #$3f, d1                                ; 03062  323c003f
    bsr.b   sub_0306A                               ; 03066  6102
    bra.b   loc_03084                               ; 03068  601a

; --------------------------------------------------------------------------------
sub_0306A:
    moveq   #$0, d0                                 ; 0306A  7000
    move.b  (a0)+, d0                               ; 0306C  1018
    bmi.b   loc_0307E                               ; 0306E  6b0e
    lsl.w   #$4, d0                                 ; 03070  e948
    lea.l   (a1, d0.w), a3                          ; 03072  47f10000
    move.l  (a3)+, (a2)+                            ; 03076  24db
    move.l  (a3)+, (a2)+                            ; 03078  24db
    move.l  (a3)+, (a2)+                            ; 0307A  24db
    addq.w  #$4, a2                                 ; 0307C  584a
loc_0307E:
    dbra    d1, sub_0306A                           ; 0307E  51c9ffea
    rts                                             ; 03082  4e75
loc_03084:
    move.w  #$ffff, (a2)                            ; 03084  34bcffff
    move.w  #$ffff, $4(a2)                          ; 03088  357cffff0004
    bsr.w   sub_03280                               ; 0308E  610001f0
    move.b  $ec18.w, $c40001.l                      ; 03092  13f8ec1800c40001  controle_de_video
    move.b  $ec94.w, $c43001.l                      ; 0309A  13f8ec9400c43001
    subq.b  #$1, $ec21.w                            ; 030A2  5338ec21
    bcc.b   loc_030C0                               ; 030A6  6418
    addq.b  #$1, $ec20.w                            ; 030A8  5238ec20
    move.b  #$1d, $ec21.w                           ; 030AC  11fc001dec21
    btst.b  #$0, $ec20.w                            ; 030B2  08380000ec20
    beq.b   loc_030C0                               ; 030B8  6706
    move.b  #$3b, $ec21.w                           ; 030BA  11fc003bec21
loc_030C0:
    tst.b   $ecc2.w                                 ; 030C0  4a38ecc2
    beq.b   loc_030FC                               ; 030C4  6736
    addq.b  #$1, $ecc3.w                            ; 030C6  5238ecc3
    move.l  #$7fff7fff, d0                          ; 030CA  203c7fff7fff
    move.l  d0, d1                                  ; 030D0  2200
    move.l  d0, d2                                  ; 030D2  2400
    move.l  d0, d3                                  ; 030D4  2600
    move.b  $ecc3.w, d4                             ; 030D6  1838ecc3
    andi.w  #$7, d4                                 ; 030DA  02440007
    beq.b   loc_030EE                               ; 030DE  670e
    lea.l   $66ed0.l, a0                            ; 030E0  41f900066ed0
    move.l  (a0)+, d0                               ; 030E6  2018
    move.l  (a0)+, d1                               ; 030E8  2218
    move.l  (a0)+, d2                               ; 030EA  2418
    move.l  (a0)+, d3                               ; 030EC  2618
loc_030EE:
    lea.l   $140040.l, a0                           ; 030EE  41f900140040
    move.l  d0, (a0)+                               ; 030F4  20c0
    move.l  d1, (a0)+                               ; 030F6  20c1
    move.l  d2, (a0)+                               ; 030F8  20c2
    move.l  d3, (a0)+                               ; 030FA  20c3
loc_030FC:
    move.b  $ec96.w, d0                             ; 030FC  1038ec96
    bsr.w   sub_03338                               ; 03100  61000236
    bsr.w   sub_03314                               ; 03104  6100020e
    bsr.w   anima_paleta                            ; 03108  6100047c  Copia o proximo quadro de um ciclo de paleta.
    addq.l  #$1, $ff80.w                            ; 0310C  52b8ff80
    btst.b  #$0, $ec26.w                            ; 03110  08380000ec26
    bne.b   loc_03148                               ; 03116  6630
    move.b  $e014.w, d0                             ; 03118  1038e014
    addq.b  #$1, $e014.w                            ; 0311C  5238e014
    cmpi.b  #$3c, $e014.w                           ; 03120  0c38003ce014
    bcs.b   loc_03130                               ; 03126  6508
    clr.b   $e014.w                                 ; 03128  4238e014
    addq.w  #$1, $e010.w                            ; 0312C  5278e010
loc_03130:
    move.b  $e094.w, d0                             ; 03130  1038e094
    addq.b  #$1, $e094.w                            ; 03134  5238e094
    cmpi.b  #$3c, $e094.w                           ; 03138  0c38003ce094
    bcs.b   loc_03148                               ; 0313E  6508
    clr.b   $e094.w                                 ; 03140  4238e094
    addq.w  #$1, $e090.w                            ; 03144  5278e090
loc_03148:
    move.b  $ec96.w, d0                             ; 03148  1038ec96
    tst.b   $ec02.w                                 ; 0314C  4a38ec02
    bne.w   loc_03174                               ; 03150  66000022
    not.b   d0                                      ; 03154  4600
    btst.b  #$2, d0                                 ; 03156  08000002
    bne.w   loc_03246                               ; 0315A  660000ea
    btst.b  #$7, d0                                 ; 0315E  08000007
    bne.w   loc_0326C                               ; 03162  66000108
    andi.b  #$30, d0                                ; 03166  02000030
    bne.w   loc_0319A                               ; 0316A  6600002e
loc_0316E:
    movem.l (a7)+, d0-d7/a0-a6                      ; 0316E  4cdf7fff
    rte                                             ; 03172  4e73
loc_03174:
    btst.b  #$6, $ec26.w                            ; 03174  08380006ec26
    bne.b   loc_0316E                               ; 0317A  66f2
    move.b  #$f0, $ec99.w                           ; 0317C  11fc00f0ec99
    clr.b   $ec02.w                                 ; 03182  4238ec02
    btst.b  #$0, $ec26.w                            ; 03186  08380000ec26
    beq.b   loc_0316E                               ; 0318C  67e0
    pea.l   $64c.l                                  ; 0318E  48790000064c
    move.w  #$2300, -(a7)                           ; 03194  3f3c2300
    rte                                             ; 03198  4e73
loc_0319A:
    btst.b  #$0, $ec26.w                            ; 0319A  08380000ec26
    beq.w   loc_0316E                               ; 031A0  6700ffcc
    moveq   #$0, d7                                 ; 031A4  7e00
    tst.b   $ec1a.w                                 ; 031A6  4a38ec1a
    beq.b   loc_031B8                               ; 031AA  670c
    moveq   #$1, d7                                 ; 031AC  7e01
    btst.b  #$0, $ec1b.w                            ; 031AE  08380000ec1b
    bne.b   loc_031B8                               ; 031B4  6602
    moveq   #$2, d7                                 ; 031B6  7e02
loc_031B8:
    move.b  $ec00.w, d1                             ; 031B8  1238ec00
    sub.b   d7, d1                                  ; 031BC  9207
    bcs.w   loc_0316E                               ; 031BE  6500ffae
    move.b  d1, $ec00.w                             ; 031C2  11c1ec00
    btst.b  #$4, d0                                 ; 031C6  08000004
    bne.b   loc_031FE                               ; 031CA  6632
    btst.b  #$5, d0                                 ; 031CC  08000005
    beq.w   loc_0316E                               ; 031D0  6700ff9c
    move.b  #$3, $c43035.l                          ; 031D4  13fc000300c43035
    moveq   #$0, d0                                 ; 031DC  7000
    move.b  d0, $ec28.w                             ; 031DE  11c0ec28
    move.b  d0, $e018.w                             ; 031E2  11c0e018  frascos_p1
    move.b  d0, $e01a.w                             ; 031E6  11c0e01a
    move.b  #$1, $ec29.w                            ; 031EA  11fc0001ec29
    move.b  $ec19.w, $e098.w                        ; 031F0  11f8ec19e098  frascos_p2
    move.b  #$1, $e09a.w                            ; 031F6  11fc0001e09a
    bra.b   loc_03226                               ; 031FC  6028
loc_031FE:
    move.b  #$1, $c43035.l                          ; 031FE  13fc000100c43035
    move.b  #$1, $ec28.w                            ; 03206  11fc0001ec28
    move.b  $ec19.w, $e018.w                        ; 0320C  11f8ec19e018  frascos_p1
    move.b  #$1, $e01a.w                            ; 03212  11fc0001e01a
    moveq   #$0, d0                                 ; 03218  7000
    move.b  d0, $ec29.w                             ; 0321A  11c0ec29
    move.b  d0, $e098.w                             ; 0321E  11c0e098  frascos_p2
    move.b  d0, $e09a.w                             ; 03222  11c0e09a
loc_03226:
    move.b  d0, $ec26.w                             ; 03226  11c0ec26
    move.b  d0, $ec09.w                             ; 0322A  11c0ec09
    move.b  d0, $ec0a.w                             ; 0322E  11c0ec0a
    move.b  d0, $ec0d.w                             ; 03232  11c0ec0d
    move.b  d0, $ec0e.w                             ; 03236  11c0ec0e
    pea.l   $cea.l                                  ; 0323A  487900000cea
    move.w  #$2300, -(a7)                           ; 03240  3f3c2300
    rte                                             ; 03244  4e73
loc_03246:
    btst.b  #$2, $ec96.w                            ; 03246  08380002ec96
    beq.b   loc_03246                               ; 0324C  67f8
    moveq   #$7f, d0                                ; 0324E  707f
loc_03250:
    dbra    d0, loc_03250                           ; 03250  51c8fffe
    move.b  #$0, $ecfc.w                            ; 03254  11fc0000ecfc
    move.b  #$ff, $ec1e.w                           ; 0325A  11fc00ffec1e
    pea.l   $5978.l                                 ; 03260  487900005978
    move.w  #$2300, -(a7)                           ; 03266  3f3c2300
    rte                                             ; 0326A  4e73
loc_0326C:
    btst.b  #$7, $ec96.w                            ; 0326C  08380007ec96
    beq.b   loc_0326C                               ; 03272  67f8
    pea.l   $400.l                                  ; 03274  487900000400
    move.w  #$2300, -(a7)                           ; 0327A  3f3c2300
    rte                                             ; 0327E  4e73

; --------------------------------------------------------------------------------
sub_03280:
    movea.l $f002.w, a2                             ; 03280  2478f002
    lea.l   $f006.w, a3                             ; 03284  47f8f006
    tst.b   (a3)                                    ; 03288  4a13
    beq.b   loc_032B4                               ; 0328A  6728
loc_0328C:
    movea.l (a2)+, a1                               ; 0328C  225a
    movea.l (a2)+, a0                               ; 0328E  205a
    move.l  (a0)+, (a1)+                            ; 03290  22d8
    move.l  (a0)+, (a1)+                            ; 03292  22d8
    move.l  (a0)+, (a1)+                            ; 03294  22d8
    move.l  (a0)+, (a1)+                            ; 03296  22d8
    move.l  (a0)+, (a1)+                            ; 03298  22d8
    move.l  (a0)+, (a1)+                            ; 0329A  22d8
    move.l  (a0), (a1)                              ; 0329C  2290
    cmpa.l  #$fffff400, a2                          ; 0329E  b5fcfffff400
    bcs.b   loc_032AC                               ; 032A4  6506
    suba.l  #$200, a2                               ; 032A6  95fc00000200
loc_032AC:
    subq.b  #$1, (a3)                               ; 032AC  5313
    bne.b   loc_0328C                               ; 032AE  66dc
    move.l  a2, $f002.w                             ; 032B0  21caf002
loc_032B4:
    rts                                             ; 032B4  4e75

; --------------------------------------------------------------------------------
; Copia de toca_som usada pela interrupcao (som da ficha).
toca_som_na_interrupcao:
    tst.b   d0                                      ; 032B6  4a00
    beq.w   loc_0330A                               ; 032B8  67000050
    btst.b  #$0, $ec26.w                            ; 032BC  08380000ec26
    beq.b   loc_032CA                               ; 032C2  6706
    cmp.b   #$9c, d0                                ; 032C4  b03c009c
    bne.b   loc_03308                               ; 032C8  663e
loc_032CA:
    moveq   #$0, d1                                 ; 032CA  7200
    move.w  #$2700, sr                              ; 032CC  46fc2700
    movea.w $ec3e.w, a0                             ; 032D0  3078ec3e
    move.b  $ec3c.w, d1                             ; 032D4  1238ec3c
    move.w  #$2300, sr                              ; 032D8  46fc2300
    or.w    d1, d1                                  ; 032DC  8241
    beq.b   loc_03302                               ; 032DE  6722
    cmp.w   #$20, d1                                ; 032E0  b27c0020
    bne.b   loc_032EE                               ; 032E4  6608
    move.b  #$3, $1.l                               ; 032E6  13fc000300000001
loc_032EE:
    subq.w  #$1, d1                                 ; 032EE  5341
loc_032F0:
    cmp.b   (a0)+, d0                               ; 032F0  b018
    beq.b   loc_03308                               ; 032F2  6714
    cmpa.w  #$ec60, a0                              ; 032F4  b0fcec60
    bne.b   loc_032FE                               ; 032F8  6604
    movea.w #$ec40, a0                              ; 032FA  307cec40  ax_na_cauda_estado_04
loc_032FE:
    dbra    d1, loc_032F0                           ; 032FE  51c9fff0
loc_03302:
    move.b  d0, (a0)                                ; 03302  1080
    addq.b  #$1, $ec3c.w                            ; 03304  5238ec3c
loc_03308:
    rts                                             ; 03308  4e75
loc_0330A:
    move.b  d0, $ec3c.w                             ; 0330A  11c0ec3c
    move.b  d0, $ecfc.w                             ; 0330E  11c0ecfc
    rts                                             ; 03312  4e75

; --------------------------------------------------------------------------------
sub_03314:
    move.b  $ec3c.w, d0                             ; 03314  1038ec3c
    beq.b   loc_03308                               ; 03318  67ee
    movea.w $ec3e.w, a0                             ; 0331A  3078ec3e
    move.b  (a0)+, $ecfc.w                          ; 0331E  11d8ecfc
    cmpa.w  #$ec60, a0                              ; 03322  b0fcec60
    bne.b   loc_0332C                               ; 03326  6604
    movea.w #$ec40, a0                              ; 03328  307cec40  ax_na_cauda_estado_04
loc_0332C:
    move.w  a0, $ec3e.w                             ; 0332C  31c8ec3e
    subq.b  #$1, d0                                 ; 03330  5300
    move.b  d0, $ec3c.w                             ; 03332  11c0ec3c
    rts                                             ; 03336  4e75

; --------------------------------------------------------------------------------
sub_03338:
    cmpi.b  #$a, $ec00.w                            ; 03338  0c38000aec00
    bcs.b   loc_03344                               ; 0333E  6504
    clr.b   $ec00.w                                 ; 03340  4238ec00
loc_03344:
    not.b   d0                                      ; 03344  4600
    andi.b  #$b, d0                                 ; 03346  0200000b
    move.b  $ec03.w, d1                             ; 0334A  1238ec03
    move.b  d0, $ec03.w                             ; 0334E  11c0ec03
    not.b   d0                                      ; 03352  4600
    and.b   d1, d0                                  ; 03354  c001
    beq.b   loc_033A4                               ; 03356  674c
    btst.b  #$3, d0                                 ; 03358  08000003
    beq.b   loc_03364                               ; 0335C  6706
    moveq   #$1, d1                                 ; 0335E  7201
    bsr.w   sub_0348E                               ; 03360  6100012c
loc_03364:
    lea.l   $ec08.w, a0                             ; 03364  41f8ec08
    lea.l   $ec04.w, a1                             ; 03368  43f8ec04
    btst.b  #$0, d0                                 ; 0336C  08000000
    beq.b   loc_03380                               ; 03370  670e
    move.b  #$11, $c43035.l                         ; 03372  13fc001100c43035
    bsr.w   sub_0350A                               ; 0337A  6100018e
    bsr.b   sub_033B8                               ; 0337E  6138
loc_03380:
    move.b  $ec0c.w, d1                             ; 03380  1238ec0c
    cmp.b   (a0), d1                                ; 03384  b210
    beq.b   loc_03390                               ; 03386  6708
    lea.l   $ec0c.w, a0                             ; 03388  41f8ec0c
    lea.l   $ec06.w, a1                             ; 0338C  43f8ec06
loc_03390:
    btst.b  #$1, d0                                 ; 03390  08000001
    beq.b   loc_033A4                               ; 03394  670e
    move.b  #$11, $c43035.l                         ; 03396  13fc001100c43035
    bsr.w   sub_03518                               ; 0339E  61000178
    bsr.b   sub_033B8                               ; 033A2  6114
loc_033A4:
    lea.l   $ec04.w, a1                             ; 033A4  43f8ec04
    moveq   #$1, d1                                 ; 033A8  7201
    bsr.w   sub_034B8                               ; 033AA  6100010c
    lea.l   $ec06.w, a1                             ; 033AE  43f8ec06
    moveq   #$2, d1                                 ; 033B2  7202
    bra.w   sub_034B8                               ; 033B4  60000102

; --------------------------------------------------------------------------------
sub_033B8:
    moveq   #$0, d2                                 ; 033B8  7400
    move.b  (a0), d2                                ; 033BA  1410
    cmpi.b  #$14, d2                                ; 033BC  0c020014
    bge.b   loc_03426                               ; 033C0  6c64
    moveq   #$0, d1                                 ; 033C2  7200
    jmp     $33c8(pc, d2.l)                         ; 033C4  4efb2802
    dc.w    $601C,$6018,$6014,$6010,$600C,$6008,$6016,$601C; 033C8
    dc.w    $6024,$602C,$5201,$5201,$5201,$5201,$5201,$5201; 033D8
    dc.w    $616C,$6066,$4A28,$0001,$6622,$601A,$0C28,$0002; 033E8
    dc.w    $0001,$6C18,$6010,$0C28,$0003,$0001,$6C0E,$6006; 033F8
    dc.w    $4A28,$0001,$6610,$5228,$0001,$603E,$4228,$0001; 03408
    dc.w    $7201,$613A,$6034,$4228,$0001,$7203,$60F4   ; 03418
loc_03426:
    subi.b  #$14, d2                                ; 03426  04020014
    lea.l   $35e6(pc), a2                           ; 0342A  45fa01ba
    move.w  (a2, d2.w), d2                          ; 0342E  34322000
    lea.l   (a2, d2.w), a2                          ; 03432  45f22000
    moveq   #$0, d1                                 ; 03436  7200
    move.b  $2(a0), d1                              ; 03438  12280002
    addq.b  #$1, d1                                 ; 0343C  5201
    cmp.b   (a2), d1                                ; 0343E  b212
    lea.l   (a2, d1.w), a4                          ; 03440  49f21000
    blt.b   loc_03448                               ; 03444  6d02
    moveq   #$0, d1                                 ; 03446  7200
loc_03448:
    move.b  d1, $2(a0)                              ; 03448  11410002
    move.b  (a4), d1                                ; 0344C  1214
    beq.b   loc_03452                               ; 0344E  6702
    bsr.b   sub_03456                               ; 03450  6104
loc_03452:
    addq.b  #$1, (a1)                               ; 03452  5211
    rts                                             ; 03454  4e75

; --------------------------------------------------------------------------------
sub_03456:
    move.b  d1, $ec02.w                             ; 03456  11c1ec02
    move.b  d1, d2                                  ; 0345A  1401
    add.b   $ec00.w, d1                             ; 0345C  d238ec00
    cmpi.b  #$9, d1                                 ; 03460  0c010009
    bls.b   loc_03476                               ; 03464  6310
    moveq   #$9, d2                                 ; 03466  7409
    sub.b   $ec00.w, d2                             ; 03468  9438ec00
    move.b  #$9, $ec00.w                            ; 0346C  11fc0009ec00
    bra.w   loc_03526                               ; 03472  600000b2
loc_03476:
    move.b  d1, $ec00.w                             ; 03476  11c1ec00
    movem.w d0-d2/a0-a1, -(a7)                      ; 0347A  48a7e0c0
    move.b  #$9c, d0                                ; 0347E  103c009c
    bsr.w   toca_som_na_interrupcao                 ; 03482  6100fe32  Copia de toca_som usada pela interrupcao (som da ficha).
    movem.w (a7)+, d0-d2/a0-a1                      ; 03486  4c9f0307
    bra.w   loc_03526                               ; 0348A  6000009a

; --------------------------------------------------------------------------------
sub_0348E:
    move.b  d1, $ec02.w                             ; 0348E  11c1ec02
    add.b   $ec00.w, d1                             ; 03492  d238ec00
    cmpi.b  #$9, d1                                 ; 03496  0c010009
    bls.b   loc_034A4                               ; 0349A  6308
    move.b  #$9, $ec00.w                            ; 0349C  11fc0009ec00
    rts                                             ; 034A2  4e75
loc_034A4:
    move.b  d1, $ec00.w                             ; 034A4  11c1ec00
    bra.w   loc_03536                               ; 034A8  6000008c

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_034AC:
    move.b  #$9c, d0                                ; 034AC  103c009c
    bra.w   toca_som_na_interrupcao                 ; 034B0  6000fe04
    dc.w    $4E71,$4E71                                 ; 034B4

; --------------------------------------------------------------------------------
sub_034B8:
    move.b  (a1), d0                                ; 034B8  1011
    beq.b   loc_034D6                               ; 034BA  671a
    bmi.b   loc_034F8                               ; 034BC  6b3a
    tst.b   $1(a1)                                  ; 034BE  4a290001
    bne.b   loc_034D8                               ; 034C2  6614
    or.b    d1, $ec18.w                             ; 034C4  8338ec18  controle_de_video
    move.b  $ec18.w, $c40001.l                      ; 034C8  13f8ec1800c40001  controle_de_video
    move.b  #$6, $1(a1)                             ; 034D0  137c00060001
loc_034D6:
    rts                                             ; 034D6  4e75
loc_034D8:
    subq.b  #$1, $1(a1)                             ; 034D8  53290001
    bne.b   loc_034D6                               ; 034DC  66f8
    not.w   d1                                      ; 034DE  4641
    and.b   d1, $ec18.w                             ; 034E0  c338ec18  controle_de_video
    move.b  $ec18.w, $c40001.l                      ; 034E4  13f8ec1800c40001  controle_de_video
    move.b  #$6, $1(a1)                             ; 034EC  137c00060001
    bset.b  #$7, (a1)                               ; 034F2  08d10007
    rts                                             ; 034F6  4e75
loc_034F8:
    subq.b  #$1, $1(a1)                             ; 034F8  53290001
    bne.b   loc_034D6                               ; 034FC  66d8
    move.b  (a1), d1                                ; 034FE  1211
    andi.b  #$7f, d1                                ; 03500  0201007f
    subq.b  #$1, d1                                 ; 03504  5301
    move.b  d1, (a1)                                ; 03506  1281
    rts                                             ; 03508  4e75

; --------------------------------------------------------------------------------
sub_0350A:
    movem.l d0-d1/d3/a0-a1/a6, -(a7)                ; 0350A  48e7d0c2
    lea.l   $ff00.w, a6                             ; 0350E  4df8ff00
    addq.w  #$1, $10(a6)                            ; 03512  526e0010  x
    bra.b   loc_03542                               ; 03516  602a

; --------------------------------------------------------------------------------
sub_03518:
    movem.l d0-d1/d3/a0-a1/a6, -(a7)                ; 03518  48e7d0c2
    lea.l   $ff00.w, a6                             ; 0351C  4df8ff00
    addq.w  #$1, $12(a6)                            ; 03520  526e0012
    bra.b   loc_03542                               ; 03524  601c
loc_03526:
    movem.l d0-d1/d3/a0-a1/a6, -(a7)                ; 03526  48e7d0c2
    lea.l   $ff00.w, a6                             ; 0352A  4df8ff00
    ext.w   d2                                      ; 0352E  4882
    add.w   d2, $14(a6)                             ; 03530  d56e0014  z
    bra.b   loc_03542                               ; 03534  600c
loc_03536:
    movem.l d0-d1/d3/a0-a1/a6, -(a7)                ; 03536  48e7d0c2
    lea.l   $ff00.w, a6                             ; 0353A  4df8ff00
    addq.w  #$1, $16(a6)                            ; 0353E  526e0016
loc_03542:
    lea.l   $10(a6), a0                             ; 03542  41ee0010  x
    moveq   #$0, d0                                 ; 03546  7000
    move.w  #$37, d1                                ; 03548  323c0037
loc_0354C:
    tst.b   $0.l                                    ; 0354C  4a3900000000
    move.w  (a0)+, d3                               ; 03552  3618
    eor.w   d3, d0                                  ; 03554  b740
    lsr.w   #$1, d0                                 ; 03556  e248
    bcc.w   loc_03560                               ; 03558  64000006
    eori.w  #$8810, d0                              ; 0355C  0a408810
loc_03560:
    dbra    d1, loc_0354C                           ; 03560  51c9ffea
    move.w  d0, $e(a6)                              ; 03564  3d40000e
    move.l  $ff80.w, $0(a6)                         ; 03568  2d78ff800000  flags
    lea.l   $ff00.w, a0                             ; 0356E  41f8ff00
    lea.l   $ff80.w, a1                             ; 03572  43f8ff80
    move.w  #$1f, d0                                ; 03576  303c001f
loc_0357A:
    move.w  (a0)+, (a1)+                            ; 0357A  32d8
    dbra    d0, loc_0357A                           ; 0357C  51c8fffc
    movem.l (a7)+, d0-d1/d3/a0-a1/a6                ; 03580  4cdf430b
    rts                                             ; 03584  4e75

; --------------------------------------------------------------------------------
; Copia o proximo quadro de um ciclo de paleta.
anima_paleta:
    lea.l   $ee01.w, a0                             ; 03586  41f8ee01
    tst.b   (a0)+                                   ; 0358A  4a18
    beq.b   loc_035C6                               ; 0358C  6738
    move.w  (a0)+, d0                               ; 0358E  3018
    move.l  #$140000, d2                            ; 03590  243c00140000
loc_03596:
    tas.b   $3(a0)                                  ; 03596  4ae80003
    bne.b   loc_035BC                               ; 0359A  6620
    movea.l $4(a0), a1                              ; 0359C  22680004
    move.w  $8(a0), d2                              ; 035A0  34280008
    movea.l d2, a2                                  ; 035A4  2442
    move.w  $a(a0), d1                              ; 035A6  3228000a
loc_035AA:
    move.l  (a1), (a2)+                             ; 035AA  24d1
    move.l  $4(a1), (a2)+                           ; 035AC  24e90004
    move.l  $8(a1), (a2)+                           ; 035B0  24e90008
    move.l  $c(a1), (a2)+                           ; 035B4  24e9000c
    dbra    d1, loc_035AA                           ; 035B8  51c9fff0
loc_035BC:
    subq.w  #$1, (a0)                               ; 035BC  5350
    adda.w  #$c, a0                                 ; 035BE  d0fc000c
    dbra    d0, loc_03596                           ; 035C2  51c8ffd2
loc_035C6:
    rts                                             ; 035C6  4e75
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 035C8
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$100F,$7FFF,$000A; 035D8
    dc.w    $0011,$0016,$001C,$0021,$0600,$0100,$0101,$0104; 035E8
    dc.w    $0001,$0002,$0501,$0101,$0102,$0401,$0101,$0202; 035F8
    dc.w    $0102,$2030,$4050,$6070,$8090,$4E71,$4E71   ; 03608

; --------------------------------------------------------------------------------
; Poe o comando D0 na fila $EC40.
toca_som:
    tst.b   d0                                      ; 03616  4a00
    beq.w   loc_03674                               ; 03618  6700005a
    btst.b  #$0, $ec26.w                            ; 0361C  08380000ec26
    beq.b   loc_03634                               ; 03622  6710
    move.b  $ec1b.w, d1                             ; 03624  1238ec1b
    andi.b  #$2, d1                                 ; 03628  02010002
    beq.b   loc_03634                               ; 0362C  6706
    cmp.b   #$9c, d0                                ; 0362E  b03c009c
    bne.b   loc_03672                               ; 03632  663e
loc_03634:
    moveq   #$0, d1                                 ; 03634  7200
    move.w  #$2700, sr                              ; 03636  46fc2700
    movea.w $ec3e.w, a0                             ; 0363A  3078ec3e
    move.b  $ec3c.w, d1                             ; 0363E  1238ec3c
    move.w  #$2300, sr                              ; 03642  46fc2300
    or.w    d1, d1                                  ; 03646  8241
    beq.b   loc_0366C                               ; 03648  6722
    cmp.w   #$20, d1                                ; 0364A  b27c0020
    bne.b   loc_03658                               ; 0364E  6608
    move.b  #$3, $1.l                               ; 03650  13fc000300000001
loc_03658:
    subq.w  #$1, d1                                 ; 03658  5341
loc_0365A:
    cmp.b   (a0)+, d0                               ; 0365A  b018
    beq.b   loc_03672                               ; 0365C  6714
    cmpa.w  #$ec60, a0                              ; 0365E  b0fcec60
    bne.b   loc_03668                               ; 03662  6604
    movea.w #$ec40, a0                              ; 03664  307cec40  ax_na_cauda_estado_04
loc_03668:
    dbra    d1, loc_0365A                           ; 03668  51c9fff0
loc_0366C:
    move.b  d0, (a0)                                ; 0366C  1080
    addq.b  #$1, $ec3c.w                            ; 0366E  5238ec3c
loc_03672:
    rts                                             ; 03672  4e75
loc_03674:
    move.b  d0, $ec3c.w                             ; 03674  11c0ec3c
    move.b  d0, $fe0007.l                           ; 03678  13c000fe0007
    rts                                             ; 0367E  4e75

; --------------------------------------------------------------------------------
sub_03680:
    sub.w   d2, d0                                  ; 03680  9042
    beq.b   loc_036EA                               ; 03682  6766
    bmi.b   loc_036B6                               ; 03684  6b30
    sub.w   d3, d1                                  ; 03686  9243
    beq.b   loc_036AE                               ; 03688  6724
    bmi.b   loc_0369A                               ; 0368A  6b0e
    bsr.b   sub_03706                               ; 0368C  6178
    beq.b   loc_036AE                               ; 0368E  671e
    cmpi.w  #$80, d1                                ; 03690  0c410080
    beq.b   loc_036FE                               ; 03694  6768
    bra.w   sub_03730                               ; 03696  60000098
loc_0369A:
    neg.w   d1                                      ; 0369A  4441
    bsr.b   sub_03706                               ; 0369C  6168
    beq.b   loc_036AE                               ; 0369E  670e
    cmpi.w  #$80, d1                                ; 036A0  0c410080
    beq.b   loc_036F6                               ; 036A4  6750
    bsr.w   sub_03730                               ; 036A6  61000088
    neg.w   d1                                      ; 036AA  4441
    rts                                             ; 036AC  4e75
loc_036AE:
    move.w  #$100, d0                               ; 036AE  303c0100
    moveq   #$0, d1                                 ; 036B2  7200
    rts                                             ; 036B4  4e75
loc_036B6:
    neg.w   d0                                      ; 036B6  4440
    sub.w   d3, d1                                  ; 036B8  9243
    beq.b   loc_036E2                               ; 036BA  6726
    bmi.b   loc_036CE                               ; 036BC  6b10
    bsr.b   sub_03706                               ; 036BE  6146
    beq.b   loc_036E2                               ; 036C0  6720
    cmpi.w  #$80, d1                                ; 036C2  0c410080
    beq.b   loc_036FE                               ; 036C6  6736
    bsr.b   sub_03730                               ; 036C8  6166
    neg.w   d0                                      ; 036CA  4440
    rts                                             ; 036CC  4e75
loc_036CE:
    neg.w   d1                                      ; 036CE  4441
    bsr.b   sub_03706                               ; 036D0  6134
    beq.b   loc_036E2                               ; 036D2  670e
    cmpi.w  #$80, d1                                ; 036D4  0c410080
    beq.b   loc_036F6                               ; 036D8  671c
    bsr.b   sub_03730                               ; 036DA  6154
    neg.w   d0                                      ; 036DC  4440
    neg.w   d1                                      ; 036DE  4441
    rts                                             ; 036E0  4e75
loc_036E2:
    move.w  #$ff00, d0                              ; 036E2  303cff00
    moveq   #$0, d1                                 ; 036E6  7200
    rts                                             ; 036E8  4e75
loc_036EA:
    moveq   #$0, d0                                 ; 036EA  7000
    sub.w   d3, d1                                  ; 036EC  9243
    bmi.b   loc_036F6                               ; 036EE  6b06
    move.w  #$100, d1                               ; 036F0  323c0100
    rts                                             ; 036F4  4e75
loc_036F6:
    moveq   #$0, d0                                 ; 036F6  7000
    move.w  #$ff00, d1                              ; 036F8  323cff00
    rts                                             ; 036FC  4e75
loc_036FE:
    moveq   #$0, d0                                 ; 036FE  7000
    move.w  #$100, d1                               ; 03700  323c0100
    rts                                             ; 03704  4e75

; --------------------------------------------------------------------------------
sub_03706:
    cmp.w   d0, d1                                  ; 03706  b240
    beq.b   loc_03726                               ; 03708  671c
    bcc.b   loc_03716                               ; 0370A  640a
    ext.l   d1                                      ; 0370C  48c1
    rol.l   #$8, d1                                 ; 0370E  e199
    divu.w  d0, d1                                  ; 03710  82c0
    lsr.w   #$2, d1                                 ; 03712  e449
    rts                                             ; 03714  4e75
loc_03716:
    ext.l   d0                                      ; 03716  48c0
    rol.l   #$8, d0                                 ; 03718  e198
    divu.w  d1, d0                                  ; 0371A  80c1
    lsr.w   #$2, d0                                 ; 0371C  e448
    move.w  #$80, d1                                ; 0371E  323c0080
    sub.w   d0, d1                                  ; 03722  9240
    rts                                             ; 03724  4e75
loc_03726:
    moveq   #$40, d1                                ; 03726  7240
    rts                                             ; 03728  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_0372A:
    lea.l   $38de(pc), a0                           ; 0372A  41fa01b2
    bra.b   loc_03734                               ; 0372E  6004

; --------------------------------------------------------------------------------
sub_03730:
    lea.l   $385e(pc), a0                           ; 03730  41fa012c
loc_03734:
    cmpi.w  #$41, d1                                ; 03734  0c410041
    bcc.b   loc_03740                               ; 03738  6406
    subq.w  #$1, d1                                 ; 0373A  5341
    add.w   d1, d1                                  ; 0373C  d241
    bra.b   sub_0374E                               ; 0373E  600e
loc_03740:
    moveq   #$7f, d0                                ; 03740  707f
    sub.w   d1, d0                                  ; 03742  9041
    move.w  d0, d1                                  ; 03744  3200
    add.w   d1, d1                                  ; 03746  d241
    bsr.b   sub_0374E                               ; 03748  6104
    exg.l   d0, d1                                  ; 0374A  c141
    rts                                             ; 0374C  4e75

; --------------------------------------------------------------------------------
sub_0374E:
    ext.l   d1                                      ; 0374E  48c1
    adda.l  d1, a0                                  ; 03750  d1c1
    moveq   #$0, d0                                 ; 03752  7000
    moveq   #$0, d1                                 ; 03754  7200
    move.b  (a0)+, d1                               ; 03756  1218
    move.b  (a0), d0                                ; 03758  1010
    rts                                             ; 0375A  4e75

; --------------------------------------------------------------------------------
sub_0375C:
    sub.w   d2, d0                                  ; 0375C  9042
    beq.b   loc_037AE                               ; 0375E  674e
    bmi.b   loc_03782                               ; 03760  6b20
    sub.w   d3, d1                                  ; 03762  9243
    beq.b   loc_0377E                               ; 03764  6718
    bmi.b   loc_0376E                               ; 03766  6b06
    bsr.b   sub_03706                               ; 03768  619c
    beq.b   loc_0377E                               ; 0376A  6712
    rts                                             ; 0376C  4e75
loc_0376E:
    neg.w   d1                                      ; 0376E  4441
    bsr.b   sub_03706                               ; 03770  6194
    beq.b   loc_0377E                               ; 03772  670a
    move.w  #$200, d0                               ; 03774  303c0200
    sub.w   d1, d0                                  ; 03778  9041
    move.w  d0, d1                                  ; 0377A  3200
    rts                                             ; 0377C  4e75
loc_0377E:
    moveq   #$0, d1                                 ; 0377E  7200
    rts                                             ; 03780  4e75
loc_03782:
    neg.w   d0                                      ; 03782  4440
    sub.w   d3, d1                                  ; 03784  9243
    beq.b   loc_037A8                               ; 03786  6720
    bmi.b   loc_0379A                               ; 03788  6b10
    bsr.w   sub_03706                               ; 0378A  6100ff7a
    beq.b   loc_037A8                               ; 0378E  6718
    move.w  #$100, d0                               ; 03790  303c0100
    sub.w   d1, d0                                  ; 03794  9041
    move.w  d0, d1                                  ; 03796  3200
    rts                                             ; 03798  4e75
loc_0379A:
    neg.w   d1                                      ; 0379A  4441
    bsr.w   sub_03706                               ; 0379C  6100ff68
    beq.b   loc_037A8                               ; 037A0  6706
    addi.w  #$100, d1                               ; 037A2  06410100
    rts                                             ; 037A6  4e75
loc_037A8:
    move.w  #$100, d1                               ; 037A8  323c0100
    rts                                             ; 037AC  4e75
loc_037AE:
    sub.w   d3, d1                                  ; 037AE  9243
    bmi.b   loc_037B8                               ; 037B0  6b06
    move.w  #$80, d1                                ; 037B2  323c0080
    rts                                             ; 037B6  4e75
loc_037B8:
    move.w  #$180, d1                               ; 037B8  323c0180
    rts                                             ; 037BC  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_037BE:
    lea.l   $372a(pc), a0                           ; 037BE  41faff6a
    bra.b   loc_037C8                               ; 037C2  6004

; --------------------------------------------------------------------------------
; Tabela de seno.
seno_cosseno:
    lea.l   $3730(pc), a0                           ; 037C4  41faff6a
loc_037C8:
    btst.b  #$8, d1                                 ; 037C8  08010008
    bne.b   loc_03802                               ; 037CC  6634
    btst.b  #$7, d1                                 ; 037CE  08010007
    bne.b   loc_037E6                               ; 037D2  6612
    andi.w  #$7f, d1                                ; 037D4  0241007f
    beq.w   loc_037DE                               ; 037D8  67000004
    jmp     (a0)                                    ; 037DC  4ed0
loc_037DE:
    move.w  #$100, d0                               ; 037DE  303c0100
    moveq   #$0, d1                                 ; 037E2  7200
    rts                                             ; 037E4  4e75
loc_037E6:
    andi.w  #$7f, d1                                ; 037E6  0241007f
    beq.b   loc_037FA                               ; 037EA  670e
    move.w  #$80, d0                                ; 037EC  303c0080
    sub.w   d1, d0                                  ; 037F0  9041
    move.w  d0, d1                                  ; 037F2  3200
    jsr     (a0)                                    ; 037F4  4e90
    neg.w   d0                                      ; 037F6  4440
    rts                                             ; 037F8  4e75
loc_037FA:
    moveq   #$0, d0                                 ; 037FA  7000
    move.w  #$100, d1                               ; 037FC  323c0100
    rts                                             ; 03800  4e75
loc_03802:
    btst.b  #$7, d1                                 ; 03802  08010007
    bne.b   loc_0381E                               ; 03806  6616
    andi.w  #$7f, d1                                ; 03808  0241007f
    beq.b   loc_03816                               ; 0380C  6708
    jsr     (a0)                                    ; 0380E  4e90
    neg.w   d0                                      ; 03810  4440
    neg.w   d1                                      ; 03812  4441
    rts                                             ; 03814  4e75
loc_03816:
    move.w  #$ff00, d0                              ; 03816  303cff00
    moveq   #$0, d1                                 ; 0381A  7200
    rts                                             ; 0381C  4e75
loc_0381E:
    andi.w  #$7f, d1                                ; 0381E  0241007f
    beq.b   loc_03832                               ; 03822  670e
    move.w  #$80, d0                                ; 03824  303c0080
    sub.w   d1, d0                                  ; 03828  9041
    move.w  d0, d1                                  ; 0382A  3200
    jsr     (a0)                                    ; 0382C  4e90
    neg.w   d1                                      ; 0382E  4441
    rts                                             ; 03830  4e75
loc_03832:
    moveq   #$0, d0                                 ; 03832  7000
    move.w  #$ff00, d1                              ; 03834  323cff00
    rts                                             ; 03838  4e75
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 0383A
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 0384A
    dc.w    $4E71,$4E71,$03FF,$07FF,$0BFF,$0FFF,$13FF,$17FE; 0385A
    dc.w    $1BFE,$1FFE,$23FD,$27FC,$2BFC,$2FFB,$32FA,$36FA; 0386A
    dc.w    $3AF9,$3EF8,$41F7,$45F6,$48F5,$4CF4,$4FF3,$53F2; 0387A
    dc.w    $56F0,$59EF,$5DEE,$60ED,$63EB,$66EA,$69E9,$6CE7; 0388A
    dc.w    $6FE6,$72E4,$75E3,$78E2,$7AE0,$7DDF,$80DD,$82DC; 0389A
    dc.w    $85DA,$87D9,$8AD7,$8CD6,$8ED4,$91D2,$93D1,$95CF; 038AA
    dc.w    $97CE,$99CC,$9BCB,$9DC7,$9FC8,$A1C6,$A3C5,$A5C3; 038BA
    dc.w    $A6C2,$A8C0,$AABF,$ABBD,$ADBC,$AFBA,$B0B9,$B2B7; 038CA
    dc.w    $B3B6,$B5B5,$03FF,$06FF,$09FF,$0DFF,$10FF,$13FE; 038DA
    dc.w    $16FE,$19FE,$1CFD,$1FFD,$22FD,$25FC,$29FC,$2CFB; 038EA
    dc.w    $2FFB,$32FA,$35F9,$38F9,$3BF8,$3EF7,$41F7,$44F6; 038FA
    dc.w    $47F5,$4AF4,$4DF3,$50F2,$53F1,$56F0,$59EF,$5CEE; 0390A
    dc.w    $5FED,$62EC,$64EA,$67E9,$6AE8,$6DE7,$70E5,$73E4; 0391A
    dc.w    $75E2,$78E1,$7BDF,$7EDE,$80DC,$83DB,$86D9,$88D7; 0392A
    dc.w    $8BD6,$8ED4,$90D2,$93D0,$95CF,$98CD,$9ACB,$9DC9; 0393A
    dc.w    $9FC7,$A2C5,$A4C3,$A7C1,$A9BF,$ABBD,$AEBB,$B0B9; 0394A
    dc.w    $B2B7,$B4B4,$4E71                           ; 0395A
