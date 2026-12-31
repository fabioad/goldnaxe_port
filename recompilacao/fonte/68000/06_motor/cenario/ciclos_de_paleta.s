* Golden Axe (Sega System 16B): Ciclos de paleta (agua, fogo) da fase
* $37D36 a $37E03

* Tres ciclos por fase, indice em $67E90.
ciclos_de_paleta:
    lea.l   $ee00.w,a0                                  ; 37D36
    lea.l   loc_67E8C.l,a1                              ; 37D3A
    moveq   #$0,d1                                      ; 37D40
    move.b  (a0)+,d1                                    ; 37D42
loc_37D44:
    addq.w  #$4,a1                                      ; 37D44
    dbra    d1,loc_37D44                                ; 37D46
    tst.b   (a0)+                                       ; 37D4A
    bmi.b   loc_37D58                                   ; 37D4C
    move.w  $ed3c.w,d0                                  ; 37D4E
    cmp.w   (a1),d0                                     ; 37D52
    bcc.b   loc_37DA8                                   ; 37D54
    rts                                                 ; 37D56
loc_37D58:
    move.w  (a0)+,d0                                    ; 37D58
    move.w  d0,d2                                       ; 37D5A
    adda.w  $2(a1),a1                                   ; 37D5C
    addq.w  #$4,a1                                      ; 37D60
loc_37D62:
    tst.w   (a0)                                        ; 37D62
    bpl.b   loc_37D9A                                   ; 37D64
    clr.w   d1                                          ; 37D66
    move.b  $2(a0),d1                                   ; 37D68
    cmpi.b  #$7,d1                                      ; 37D6C
    bcs.b   loc_37D80                                   ; 37D70
    subq.w  #$1,d2                                      ; 37D72
    bpl.b   loc_37D9A                                   ; 37D74
    clr.b   $ee01.w                                     ; 37D76
    addq.b  #$1,$ee00.w                                 ; 37D7A
    rts                                                 ; 37D7E
loc_37D80:
    addq.b  #$1,$2(a0)                                  ; 37D80
    clr.b   $3(a0)                                      ; 37D84
    movea.l a1,a2                                       ; 37D88
loc_37D8A:
    adda.w  #$12,a1                                     ; 37D8A
    dbra    d1,loc_37D8A                                ; 37D8E
    move.w  (a1)+,(a0)                                  ; 37D92
    move.l  a1,$4(a0)                                   ; 37D94
    movea.l a2,a1                                       ; 37D98
loc_37D9A:
    adda.w  #$c,a0                                      ; 37D9A
    lea.l   $94(a1),a1                                  ; 37D9E
    dbra    d0,loc_37D62                                ; 37DA2
    rts                                                 ; 37DA6
loc_37DA8:
    cmpi.w  #$14c0,$ed32.w                              ; 37DA8 camera_x
    bne.b   loc_37DB8                                   ; 37DAE
    tst.b   $ecc0.w                                     ; 37DB0 bonus_dos_gnomos
    bne.b   loc_37DB8                                   ; 37DB4
    rts                                                 ; 37DB6
loc_37DB8:
    move.b  #$ff,-$1(a0)                                ; 37DB8
    adda.w  $2(a1),a1                                   ; 37DBE
    move.w  -$2(a1),d0                                  ; 37DC2
    move.w  d0,(a0)+                                    ; 37DC6
loc_37DC8:
    lea.l   $94(a1),a2                                  ; 37DC8
    clr.w   $2(a0)                                      ; 37DCC
    move.w  (a1)+,$8(a0)                                ; 37DD0
    move.w  (a1)+,$a(a0)                                ; 37DD4
    move.w  (a1)+,(a0)                                  ; 37DD8
    move.l  a1,$4(a0)                                   ; 37DDA
    adda.w  #$c,a0                                      ; 37DDE
    movea.l a2,a1                                       ; 37DE2
    dbra    d0,loc_37DC8                                ; 37DE4
    rts                                                 ; 37DE8
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 37DEA
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71               ; 37DFA
