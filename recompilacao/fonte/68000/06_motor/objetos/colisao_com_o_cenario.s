* Golden Axe (Sega System 16B): Colisao com o mapa de alturas do cenario
* $0C42C a $0C65F

* Compara com o mapa de alturas.
colisao_cenario:
    move.b  $58(a6),$5a(a6)                             ; 0C42C colisao
    move.b  $5b(a6),$58(a6)                             ; 0C432 colisao
    move.w  $54(a6),$56(a6)                             ; 0C438 altura_do_chao
    clr.w   $66(a6)                                     ; 0C43E altura_do_degrau
loc_0C442:
    move.b  $52(a6),d0                                  ; 0C442
    ext.w   d0                                          ; 0C446
    add.w   $1c(a6),d0                                  ; 0C448
    move.b  $53(a6),d2                                  ; 0C44C
    ext.w   d2                                          ; 0C450
    add.w   $1c(a6),d2                                  ; 0C452
    move.w  $14(a6),d1                                  ; 0C456 z
    bsr.b   sub_0C4B2                                   ; 0C45A
    cmp.w   $18(a6),d1                                  ; 0C45C y
    bhi.w   colisao_paredes                             ; 0C460
    cmp.w   $56(a6),d1                                  ; 0C464
    bcc.w   colisao_paredes                             ; 0C468
    move.w  $14(a6),d0                                  ; 0C46C z
    cmp.w   $1e(a6),d0                                  ; 0C470
    bcs.b   loc_0C494                                   ; 0C474
    andi.w  #$fff8,d0                                   ; 0C476
    subq.w  #$1,d0                                      ; 0C47A
    move.w  d0,$14(a6)                                  ; 0C47C z
    clr.w   $46(a6)                                     ; 0C480 vel_z
    bset.b  #$2,$58(a6)                                 ; 0C484 colisao
    bra.b   loc_0C442                                   ; 0C48A
    bset.b  #$6,$58(a6)                                 ; 0C48C colisao
    bra.b   colisao_paredes                             ; 0C492
loc_0C494:
    andi.w  #$fff8,d0                                   ; 0C494
    addq.w  #$8,d0                                      ; 0C498
    move.w  d0,$14(a6)                                  ; 0C49A z
    clr.w   $46(a6)                                     ; 0C49E vel_z
    bset.b  #$3,$58(a6)                                 ; 0C4A2 colisao
    bra.b   loc_0C442                                   ; 0C4A8
    bset.b  #$3,$58(a6)                                 ; 0C4AA colisao
    bra.b   colisao_paredes                             ; 0C4B0

sub_0C4B2:
    lea.l   $10c000.l,a0                                ; 0C4B2
    movea.l a0,a1                                       ; 0C4B8
    subi.w  #$1000,d0                                   ; 0C4BA
    andi.w  #$3ff8,d0                                   ; 0C4BE
    lsl.w   #$3,d0                                      ; 0C4C2
    subi.w  #$1000,d2                                   ; 0C4C4
    andi.w  #$3ff8,d2                                   ; 0C4C8
    lsl.w   #$3,d2                                      ; 0C4CC
    subi.w  #$f80,d1                                    ; 0C4CE
    andi.w  #$1f8,d1                                    ; 0C4D2
    lsr.w   #$3,d1                                      ; 0C4D6
    adda.w  d0,a0                                       ; 0C4D8
    adda.w  d1,a0                                       ; 0C4DA
    adda.w  d1,a1                                       ; 0C4DC
    adda.w  d2,a1                                       ; 0C4DE
    move.w  #$ff,d1                                     ; 0C4E0
loc_0C4E4:
    cmp.b   (a0),d1                                     ; 0C4E4
    bcs.b   loc_0C4EA                                   ; 0C4E6
    move.b  (a0),d1                                     ; 0C4E8
loc_0C4EA:
    cmpa.l  a0,a1                                       ; 0C4EA
    beq.b   loc_0C4F4                                   ; 0C4EC
    adda.w  #$40,a0                                     ; 0C4EE
    bra.b   loc_0C4E4                                   ; 0C4F2
loc_0C4F4:
    lsl.w   #$3,d1                                      ; 0C4F4
    addi.w  #$e00,d1                                    ; 0C4F6
    rts                                                 ; 0C4FA

* Para em X quando o degrau e alto.
colisao_paredes:
    move.b  $52(a6),d0                                  ; 0C4FC
    ext.w   d0                                          ; 0C500
    add.w   $10(a6),d0                                  ; 0C502 x
    move.b  $53(a6),d2                                  ; 0C506
    ext.w   d2                                          ; 0C50A
    add.w   $10(a6),d2                                  ; 0C50C x
    move.w  $14(a6),d1                                  ; 0C510 z
    bsr.b   sub_0C4B2                                   ; 0C514
    cmp.w   $18(a6),d1                                  ; 0C516 y
    bhi.b   loc_0C594                                   ; 0C51A
    cmp.w   $56(a6),d1                                  ; 0C51C
    bcc.b   loc_0C586                                   ; 0C520
    move.w  $56(a6),d0                                  ; 0C522
    sub.w   d1,d0                                       ; 0C526
    move.w  d0,$66(a6)                                  ; 0C528 altura_do_degrau
    move.w  $10(a6),d0                                  ; 0C52C x
    cmp.w   $1c(a6),d0                                  ; 0C530
    bcs.b   loc_0C55E                                   ; 0C534
    move.b  $52(a6),d1                                  ; 0C536
    ext.w   d1                                          ; 0C53A
    add.w   d0,d1                                       ; 0C53C
    andi.w  #$7,d1                                      ; 0C53E
    addq.w  #$1,d1                                      ; 0C542
    sub.w   d1,d0                                       ; 0C544
    move.w  d0,$10(a6)                                  ; 0C546 x
    clr.w   $40(a6)                                     ; 0C54A vel_x
    bset.b  #$6,$58(a6)                                 ; 0C54E colisao
    bra.b   colisao_paredes                             ; 0C554
    bset.b  #$6,$58(a6)                                 ; 0C556 colisao
    bra.b   loc_0C586                                   ; 0C55C
loc_0C55E:
    move.b  $53(a6),d1                                  ; 0C55E
    ext.w   d1                                          ; 0C562
    add.w   d0,d1                                       ; 0C564
    andi.w  #$7,d1                                      ; 0C566
    subq.w  #$8,d1                                      ; 0C56A
    sub.w   d1,d0                                       ; 0C56C
    move.w  d0,$10(a6)                                  ; 0C56E x
    clr.w   $40(a6)                                     ; 0C572 vel_x
    bset.b  #$7,$58(a6)                                 ; 0C576 colisao
    bra.w   colisao_paredes                             ; 0C57C
    dc.w    $08EE,$0007,$0058                           ; 0C580
loc_0C586:
    move.w  d1,$18(a6)                                  ; 0C586 y
    bset.b  #$4,$58(a6)                                 ; 0C58A colisao
    clr.w   $4c(a6)                                     ; 0C590 vel_y
loc_0C594:
    move.w  d1,$54(a6)                                  ; 0C594 altura_do_chao
    rts                                                 ; 0C598
    lea.l   $100000.l,a0                                ; 0C59A
    lea.l   $108000.l,a1                                ; 0C5A0
    moveq   #$0,d0                                      ; 0C5A6
    move.b  $ed4a.w,d0                                  ; 0C5A8 fase
    mulu.w  #$6000,d0                                   ; 0C5AC
    andi.w  #$7000,d0                                   ; 0C5B0
    moveq   #$0,d1                                      ; 0C5B4
    move.w  #$17ff,d2                                   ; 0C5B6
loc_0C5BA:
    move.l  d1,(a0,d0.w)                                ; 0C5BA
    move.l  d1,(a1,d0.w)                                ; 0C5BE
    addq.w  #$4,d0                                      ; 0C5C2
    andi.w  #$7ffc,d0                                   ; 0C5C4
    dbra    d2,loc_0C5BA                                ; 0C5C8
    rts                                                 ; 0C5CC
    lea.l   loc_0CCE6.l,a0                              ; 0C5CE
    moveq   #$0,d0                                      ; 0C5D4
    move.b  $ed4a.w,d0                                  ; 0C5D6 fase
    add.w   d0,d0                                       ; 0C5DA
    add.w   d0,d0                                       ; 0C5DC
    movea.l (a0,d0.w),a0                                ; 0C5DE
    lea.l   $100000.l,a2                                ; 0C5E2
    movea.l a2,a1                                       ; 0C5E8
    moveq   #$3,d5                                      ; 0C5EA
loc_0C5EC:
    movea.l a2,a1                                       ; 0C5EC
    moveq   #$3f,d4                                     ; 0C5EE
loc_0C5F0:
    moveq   #$f,d3                                      ; 0C5F0
    moveq   #$0,d2                                      ; 0C5F2
loc_0C5F4:
    bsr.b   sub_0C62A                                   ; 0C5F4
    bcs.b   loc_0C604                                   ; 0C5F6
    addi.w  #$80,d1                                     ; 0C5F8
    andi.w  #$1ffe,d1                                   ; 0C5FC
    move.w  d0,(a1,d1.w)                                ; 0C600
loc_0C604:
    addi.w  #$100,d2                                    ; 0C604
    bsr.b   sub_0C62A                                   ; 0C608
    addi.w  #$80,d2                                     ; 0C60A
    dbra    d3,loc_0C5F4                                ; 0C60E
    addq.w  #$2,a1                                      ; 0C612
    dbra    d4,loc_0C5F0                                ; 0C614
    move.l  a2,d0                                       ; 0C618
    addi.w  #$2000,d0                                   ; 0C61A
    andi.w  #$7000,d0                                   ; 0C61E
    movea.l d0,a2                                       ; 0C622
    dbra    d5,loc_0C5EC                                ; 0C624
    rts                                                 ; 0C628

sub_0C62A:
    moveq   #$0,d0                                      ; 0C62A
    move.b  (a0)+,d0                                    ; 0C62C
    lsl.w   #$3,d0                                      ; 0C62E
    addi.w  #$e00,d0                                    ; 0C630
    cmpi.w  #$1000,d0                                   ; 0C634
    bcs.b   loc_0C65E                                   ; 0C638
    move.w  d0,d1                                       ; 0C63A
    lsr.b   #$4,d0                                      ; 0C63C
    andi.w  #$f,d0                                      ; 0C63E
    cmpi.w  #$a,d0                                      ; 0C642
    bcs.b   loc_0C64A                                   ; 0C646
    addq.w  #$7,d0                                      ; 0C648
loc_0C64A:
    addi.w  #$30,d0                                     ; 0C64A
    lsl.w   #$4,d1                                      ; 0C64E
    add.w   d2,d1                                       ; 0C650
    andi.w  #$1ffe,d1                                   ; 0C652
    move.w  d0,(a1,d1.w)                                ; 0C656
    move.w  #$0,ccr                                     ; 0C65A
loc_0C65E:
    rts                                                 ; 0C65E
