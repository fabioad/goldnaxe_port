* Golden Axe (Sega System 16B): Partida da maquina e laco da sequencia de atracao
* $00400 a $0070F

* Ponto de entrada depois do reset.
partida:
    bra.w   loc_0040E                                   ; 00400

sub_00404:
    bra.w   loc_02F60                                   ; 00404

sub_00408:
    bra.w   loc_0040C                                   ; 00408
loc_0040C:
    rte                                                 ; 0040C
loc_0040E:
    lea.l   $ff00.w,a7                                  ; 0040E
    move.w  #$2700,sr                                   ; 00412
    nop                                                 ; 00416
    nop                                                 ; 00418
    nop                                                 ; 0041A
    moveq   #$0,d0                                      ; 0041C
    move.l  d0,d1                                       ; 0041E
    move.l  d0,d2                                       ; 00420
    move.l  d0,d3                                       ; 00422
    move.l  d0,d4                                       ; 00424
    move.l  d0,d5                                       ; 00426
    move.l  d0,d6                                       ; 00428
    move.l  d0,d7                                       ; 0042A
    movea.l d0,a0                                       ; 0042C
    movea.l d0,a1                                       ; 0042E
    movea.l d0,a2                                       ; 00430
    movea.l d0,a3                                       ; 00432
    movea.l d0,a4                                       ; 00434
    movea.l d0,a5                                       ; 00436
    movea.l d0,a6                                       ; 00438
    nop                                                 ; 0043A
    nop                                                 ; 0043C
    nop                                                 ; 0043E
    nop                                                 ; 00440
    nop                                                 ; 00442
    nop                                                 ; 00444
    move.b  #$80,$c43007.l                              ; 00446
    move.b  #$80,$c40001.l                              ; 0044E
    nop                                                 ; 00456
    nop                                                 ; 00458
    nop                                                 ; 0045A
    lea.l   $c000.w,a0                                  ; 0045C objetos
    move.w  #$eff,d0                                    ; 00460
    move.b  $ec00.w,d1                                  ; 00464
loc_00468:
    clr.l   (a0)+                                       ; 00468
    dbra    d0,loc_00468                                ; 0046A
    move.b  d1,$ec00.w                                  ; 0046E
    nop                                                 ; 00472
    nop                                                 ; 00474
    nop                                                 ; 00476
    lea.l   $ff00.w,a7                                  ; 00478
    move.w  #$2700,sr                                   ; 0047C
    jsr     sub_06AC0.l                                 ; 00480
    jsr     sub_04D76.l                                 ; 00486
    move.b  #$80,$ec18.w                                ; 0048C controle_de_video
    move.b  #$ff,$ec94.w                                ; 00492
    clr.b   $ec3c.w                                     ; 00498
    move.w  #$ec40,$ec3e.w                              ; 0049C
    move.b  $c42003.l,d0                                ; 004A2
    move.b  d0,$ec1a.w                                  ; 004A8
    not.b   d0                                          ; 004AC
    move.w  d0,d1                                       ; 004AE
    bsr.w   sub_01F0A                                   ; 004B0
    move.b  d0,$ec08.w                                  ; 004B4
    move.w  d1,d0                                       ; 004B8
    lsr.w   #$4,d0                                      ; 004BA
    bsr.w   sub_01F0A                                   ; 004BC
    move.b  d0,$ec0c.w                                  ; 004C0
    move.b  $c42001.l,d0                                ; 004C4
    move.b  $c41001.l,d1                                ; 004CA
    andi.b  #$30,d1                                     ; 004D0
    beq.b   loc_004DA                                   ; 004D4
    ori.b   #$c0,d0                                     ; 004D6
loc_004DA:
    move.b  d0,$ec1b.w                                  ; 004DA
    not.b   d0                                          ; 004DE
    move.b  d0,d1                                       ; 004E0
    move.b  d0,d2                                       ; 004E2
    ror.b   #$4,d1                                      ; 004E4
    andi.w  #$f,d1                                      ; 004E6
    andi.w  #$f,d2                                      ; 004EA
    move.b  #$1f,$c43035.l                              ; 004EE
    move.b  #$13,$c43035.l                              ; 004F6
    move.b  d1,$c43035.l                                ; 004FE
    move.b  d2,$c43035.l                                ; 00504
    moveq   #$1,d1                                      ; 0050A
    btst.b  #$0,d0                                      ; 0050C
    beq.b   loc_00514                                   ; 00510
    moveq   #$2,d1                                      ; 00512
loc_00514:
    move.b  d1,$ec98.w                                  ; 00514
    move.w  d0,d1                                       ; 00518
    andi.w  #$c,d1                                      ; 0051A
    ror.w   #$2,d1                                      ; 0051E
    lea.l   loc_02C48(pc),a0                            ; 00520
    move.b  (a0,d1.w),$ec19.w                           ; 00524
    move.w  d0,d1                                       ; 0052A
    andi.w  #$30,d1                                     ; 0052C
    ror.w   #$4,d1                                      ; 00530
    lea.l   loc_02C4C(pc),a0                            ; 00532
    move.b  (a0,d1.w),$ec9e.w                           ; 00536
    move.w  #$0,$ece0.w                                 ; 0053C
    move.w  #$0,$ece6.w                                 ; 00542
    move.w  #$fff9,$ecf8.w                              ; 00548
    move.w  #$0,$ecfa.w                                 ; 0054E
    move.l  #$110e80,$ecec.w                            ; 00554
    move.l  #$110e82,$ecf0.w                            ; 0055C
    jsr     sub_03F48.l                                 ; 00564
    jsr     sub_039E4.l                                 ; 0056A
    jsr     sub_03A0A.l                                 ; 00570
    move.l  #$1100b4,$e008.w                            ; 00576
    move.l  #$1100ec,$e088.w                            ; 0057E
    move.l  #$200000,$ecc4.w                            ; 00586
    lea.l   $ff00.w,a7                                  ; 0058E
    move.w  #$2300,sr                                   ; 00592
    clr.b   $ec3c.w                                     ; 00596
    move.w  #$ec40,$ec3e.w                              ; 0059A
    move.b  #$1f,$c43035.l                              ; 005A0
    jsr     sub_03962.l                                 ; 005A8
    jsr     sub_0399E.l                                 ; 005AE
    jsr     sub_039B2.l                                 ; 005B4
    jsr     sub_03C64.l                                 ; 005BA
    jsr     sub_03F48.l                                 ; 005C0
    lea.l   loc_0D33A.l,a0                              ; 005C6
    move.w  (a0),d0                                     ; 005CC
    lea.l   loc_0D341.l,a0                              ; 005CE
    btst.l  d0,(a0)                                     ; 005D4
    beq.w   laco_da_atracao                             ; 005D6
    bsr.w   sub_00608                                   ; 005DA
    bset.b  #$5,$ec18.w                                 ; 005DE controle_de_video
    moveq   #$0,d0                                      ; 005E4
    jsr     espera_quadro.l                             ; 005E6 Espera a interrupcao de quadro.
    move.w  #$3c,d0                                     ; 005EC
    jsr     espera_quadro.l                             ; 005F0 Espera a interrupcao de quadro.
    bclr.b  #$5,$ec18.w                                 ; 005F6 controle_de_video
    moveq   #$0,d0                                      ; 005FC
    jsr     espera_quadro.l                             ; 005FE Espera a interrupcao de quadro.
    bra.w   laco_da_atracao                             ; 00604

sub_00608:
    lea.l   loc_02E18(pc),a1                            ; 00608
    lea.l   $110030.l,a2                                ; 0060C
loc_00612:
    movea.l a2,a0                                       ; 00612
loc_00614:
    move.b  (a1)+,d0                                    ; 00614
    bmi.b   loc_0061C                                   ; 00616
    move.w  d0,(a0)+                                    ; 00618
    bra.b   loc_00614                                   ; 0061A
loc_0061C:
    cmpi.b  #$f1,d0                                     ; 0061C
    beq.b   loc_00634                                   ; 00620
    cmpi.b  #$f3,d0                                     ; 00622
    beq.b   loc_0063C                                   ; 00626
    cmpi.b  #$f2,d0                                     ; 00628
    beq.b   loc_00636                                   ; 0062C
    cmpi.b  #$f4,d0                                     ; 0062E
    beq.b   loc_00646                                   ; 00632
loc_00634:
    rts                                                 ; 00634
loc_00636:
    lea.l   $80(a2),a2                                  ; 00636
    bra.b   loc_00612                                   ; 0063A
loc_0063C:
    moveq   #$0,d1                                      ; 0063C
    move.b  (a1)+,d1                                    ; 0063E
    add.w   d1,d1                                       ; 00640
    adda.w  d1,a0                                       ; 00642
    bra.b   loc_00614                                   ; 00644
loc_00646:
    move.b  (a1)+,d0                                    ; 00646
    lsl.w   #$8,d0                                      ; 00648
    bra.b   loc_00614                                   ; 0064A

* Percorre a tabela $2AAA e chama a proxima tela da atracao.
laco_da_atracao:
    clr.b   $ec31.w                                     ; 0064C

sub_00650:
    lea.l   $ff00.w,a7                                  ; 00650
    move.w  #$2300,sr                                   ; 00654
    move.b  #$1f,$c43035.l                              ; 00658
    move.b  #$1,$ec26.w                                 ; 00660
    move.b  #$1,$ec95.w                                 ; 00666 banco_de_tiles
    bclr.b  #$5,$ec18.w                                 ; 0066C controle_de_video
    moveq   #$0,d0                                      ; 00672
    jsr     espera_quadro.l                             ; 00674 Espera a interrupcao de quadro.
    clr.b   $ec3c.w                                     ; 0067A
    move.w  #$ec40,$ec3e.w                              ; 0067E
    jsr     sub_03962.l                                 ; 00684
    jsr     sub_0399E.l                                 ; 0068A
    jsr     sub_039B2.l                                 ; 00690
    jsr     sub_03C64.l                                 ; 00696
    jsr     sub_03F48.l                                 ; 0069C
    bsr.w   sub_01C4C                                   ; 006A2
    jsr     sub_039E4.l                                 ; 006A6
    jsr     sub_03A0A.l                                 ; 006AC
    move.w  #$947,$ec22.w                               ; 006B2
    move.w  #$a51,$ec24.w                               ; 006B8
    lea.l   loc_006C2(pc),a0                            ; 006BE
loc_006C2:
    moveq   #$0,d0                                      ; 006C2
    addq.b  #$4,$ec31.w                                 ; 006C4
loc_006C8:
    lea.l   loc_0D33A.l,a0                              ; 006C8
    move.w  (a0),d0                                     ; 006CE
    lea.l   loc_02AAA(pc),a0                            ; 006D0
    add.w   d0,d0                                       ; 006D4
    add.w   d0,d0                                       ; 006D6
    movea.l (a0,d0.w),a0                                ; 006D8
    moveq   #$0,d0                                      ; 006DC
    move.b  $ec31.w,d0                                  ; 006DE
    tst.w   (a0,d0.w)                                   ; 006E2
    bpl.b   loc_006EE                                   ; 006E6
    clr.b   $ec31.w                                     ; 006E8
    bra.b   loc_006C8                                   ; 006EC
loc_006EE:
    movea.l (a0,d0.w),a0                                ; 006EE
    jmp     (a0)                                        ; 006F2
    bsr.w   sub_01CCC                                   ; 006F4
    move.b  $e01e.w,d0                                  ; 006F8
    cmpi.b  #$7,d0                                      ; 006FC
    bne.b   loc_0070E                                   ; 00700
    move.b  $e09e.w,d0                                  ; 00702
    cmpi.b  #$7,d0                                      ; 00706
    beq.w   tela_letreiro_luzes                         ; 0070A
loc_0070E:
    jmp     (a0)                                        ; 0070E
