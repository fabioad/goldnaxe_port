* Golden Axe (Sega System 16B): Apoio do cenario
* $020A4 a $020FB

sub_020A4:
    lea.l   loc_02D2C(pc),a0                            ; 020A4
loc_020A8:
    lea.l   $110000.l,a1                                ; 020A8
    move.w  (a0)+,d0                                    ; 020AE
    adda.w  d0,a1                                       ; 020B0
    move.w  (a0)+,d1                                    ; 020B2
    move.w  (a0)+,d2                                    ; 020B4
    move.w  (a0)+,d3                                    ; 020B6
loc_020B8:
    movea.l a1,a2                                       ; 020B8
    adda.w  #$80,a1                                     ; 020BA
    move.w  d3,d4                                       ; 020BE
loc_020C0:
    move.b  (a0)+,d1                                    ; 020C0
    move.w  d1,(a2)+                                    ; 020C2
    dbra    d4,loc_020C0                                ; 020C4
    dbra    d2,loc_020B8                                ; 020C8
    rts                                                 ; 020CC
    lea.l   loc_02CA8(pc),a0                            ; 020CE
    moveq   #$0,d0                                      ; 020D2
    move.b  $ed4a.w,d0                                  ; 020D4 fase
    add.w   d0,d0                                       ; 020D8
    add.w   d0,d0                                       ; 020DA
    movea.l (a0,d0.w),a0                                ; 020DC
    bsr.b   sub_020E4                                   ; 020E0
    nop                                                 ; 020E2

sub_020E4:
    lea.l   $110000.l,a1                                ; 020E4
    move.w  (a0)+,d0                                    ; 020EA
    adda.w  d0,a1                                       ; 020EC
    move.w  (a0)+,d1                                    ; 020EE
    move.w  (a0)+,d2                                    ; 020F0
loc_020F2:
    move.b  (a0)+,d1                                    ; 020F2
    move.w  d1,(a1)+                                    ; 020F4
    dbra    d2,loc_020F2                                ; 020F6
    rts                                                 ; 020FA
