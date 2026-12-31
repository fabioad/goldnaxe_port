; ====================================================================================================
; Golden Axe (Sega System 16B) - Ciclos de paleta (agua, fogo) da fase
; ROM do 68000: $37D36 a $37E03
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
; Tres ciclos por fase, indice em $67E90.
ciclos_de_paleta:
    lea.l   $ee00.w, a0                             ; 37D36  41f8ee00
    lea.l   $67e8c.l, a1                            ; 37D3A  43f900067e8c
    moveq   #$0, d1                                 ; 37D40  7200
    move.b  (a0)+, d1                               ; 37D42  1218
loc_37D44:
    addq.w  #$4, a1                                 ; 37D44  5849
    dbra    d1, loc_37D44                           ; 37D46  51c9fffc
    tst.b   (a0)+                                   ; 37D4A  4a18
    bmi.b   loc_37D58                               ; 37D4C  6b0a
    move.w  $ed3c.w, d0                             ; 37D4E  3038ed3c
    cmp.w   (a1), d0                                ; 37D52  b051
    bcc.b   loc_37DA8                               ; 37D54  6452
    rts                                             ; 37D56  4e75
loc_37D58:
    move.w  (a0)+, d0                               ; 37D58  3018
    move.w  d0, d2                                  ; 37D5A  3400
    adda.w  $2(a1), a1                              ; 37D5C  d2e90002
    addq.w  #$4, a1                                 ; 37D60  5849
loc_37D62:
    tst.w   (a0)                                    ; 37D62  4a50
    bpl.b   loc_37D9A                               ; 37D64  6a34
    clr.w   d1                                      ; 37D66  4241
    move.b  $2(a0), d1                              ; 37D68  12280002
    cmpi.b  #$7, d1                                 ; 37D6C  0c010007
    bcs.b   loc_37D80                               ; 37D70  650e
    subq.w  #$1, d2                                 ; 37D72  5342
    bpl.b   loc_37D9A                               ; 37D74  6a24
    clr.b   $ee01.w                                 ; 37D76  4238ee01
    addq.b  #$1, $ee00.w                            ; 37D7A  5238ee00
    rts                                             ; 37D7E  4e75
loc_37D80:
    addq.b  #$1, $2(a0)                             ; 37D80  52280002
    clr.b   $3(a0)                                  ; 37D84  42280003
    movea.l a1, a2                                  ; 37D88  2449
loc_37D8A:
    adda.w  #$12, a1                                ; 37D8A  d2fc0012
    dbra    d1, loc_37D8A                           ; 37D8E  51c9fffa
    move.w  (a1)+, (a0)                             ; 37D92  3099
    move.l  a1, $4(a0)                              ; 37D94  21490004
    movea.l a2, a1                                  ; 37D98  224a
loc_37D9A:
    adda.w  #$c, a0                                 ; 37D9A  d0fc000c
    lea.l   $94(a1), a1                             ; 37D9E  43e90094
    dbra    d0, loc_37D62                           ; 37DA2  51c8ffbe
    rts                                             ; 37DA6  4e75
loc_37DA8:
    cmpi.w  #$14c0, $ed32.w                         ; 37DA8  0c7814c0ed32  camera_x
    bne.b   loc_37DB8                               ; 37DAE  6608
    tst.b   $ecc0.w                                 ; 37DB0  4a38ecc0  bonus_dos_gnomos
    bne.b   loc_37DB8                               ; 37DB4  6602
    rts                                             ; 37DB6  4e75
loc_37DB8:
    move.b  #$ff, -$1(a0)                           ; 37DB8  117c00ffffff
    adda.w  $2(a1), a1                              ; 37DBE  d2e90002
    move.w  -$2(a1), d0                             ; 37DC2  3029fffe
    move.w  d0, (a0)+                               ; 37DC6  30c0
loc_37DC8:
    lea.l   $94(a1), a2                             ; 37DC8  45e90094
    clr.w   $2(a0)                                  ; 37DCC  42680002
    move.w  (a1)+, $8(a0)                           ; 37DD0  31590008
    move.w  (a1)+, $a(a0)                           ; 37DD4  3159000a
    move.w  (a1)+, (a0)                             ; 37DD8  3099
    move.l  a1, $4(a0)                              ; 37DDA  21490004
    adda.w  #$c, a0                                 ; 37DDE  d0fc000c
    movea.l a2, a1                                  ; 37DE2  224a
    dbra    d0, loc_37DC8                           ; 37DE4  51c8ffe2
    rts                                             ; 37DE8  4e75
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 37DEA
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71               ; 37DFA
