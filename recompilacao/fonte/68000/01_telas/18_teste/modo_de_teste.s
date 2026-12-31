* Golden Axe (Sega System 16B): Modo de teste e ajustes (servico)
* $05978 a $06A57

* Menu de servico.
modo_de_teste:
    move.b  #$ff,$ec1e.w                                ; 05978
    move.w  #$2700,sr                                   ; 0597E
    lea.l   $ff00.w,a7                                  ; 05982
    move.w  #$2300,sr                                   ; 05986
    moveq   #$0,d0                                      ; 0598A
    move.b  d0,$ecfc.w                                  ; 0598C
    bclr.b  #$6,$c40001.l                               ; 05990
    lea.l   $c000.w,a0                                  ; 05998 objetos
    move.w  #$5,d1                                      ; 0599C
loc_059A0:
    move.l  d0,(a0)+                                    ; 059A0
    dbra    d1,loc_059A0                                ; 059A2
    move.b  #$7,$c010.w                                 ; 059A6
    bset.b  #$5,$ec18.w                                 ; 059AC controle_de_video
    move.b  $ec18.w,$c40001.l                           ; 059B2 controle_de_video
loc_059BA:
    bsr.w   sub_05A5C                                   ; 059BA
    lea.l   $1101c4.l,a0                                ; 059BE
    lea.l   loc_064F5(pc),a1                            ; 059C4
    bsr.w   sub_06448                                   ; 059C8
    moveq   #$0,d0                                      ; 059CC
    move.b  $c010.w,d0                                  ; 059CE
    move.l  d0,d1                                       ; 059D2
    bra.b   loc_05A20                                   ; 059D4
loc_059D6:
    bsr.w   sub_05B16                                   ; 059D6
    lea.l   $c000.w,a0                                  ; 059DA objetos
    move.b  (a0),d0                                     ; 059DE
    not.b   d0                                          ; 059E0
    and.b   $8(a0),d0                                   ; 059E2
    btst.b  #$2,d0                                      ; 059E6
    bne.b   loc_05A38                                   ; 059EA
    btst.b  #$2,(a0)                                    ; 059EC
    bne.b   loc_059D6                                   ; 059F0
    move.b  $1(a0),d0                                   ; 059F2
    move.b  $9(a0),d1                                   ; 059F6
    not.b   d1                                          ; 059FA
    and.b   d0,d1                                       ; 059FC
    moveq   #$30,d2                                     ; 059FE
    and.b   d1,d2                                       ; 05A00
    beq.b   loc_059D6                                   ; 05A02
    moveq   #$1,d0                                      ; 05A04
    andi.b  #$10,d2                                     ; 05A06
    bne.b   loc_05A0E                                   ; 05A0A
    neg.b   d0                                          ; 05A0C
loc_05A0E:
    moveq   #$0,d1                                      ; 05A0E
    move.b  $c010.w,d1                                  ; 05A10
    add.b   $c010.w,d0                                  ; 05A14
    andi.b  #$7,d0                                      ; 05A18
    move.b  d0,$c010.w                                  ; 05A1C
loc_05A20:
    lea.l   $110344.l,a1                                ; 05A20
    lsl.w   #$8,d1                                      ; 05A26
    clr.w   -$4(a1,d1.w)                                ; 05A28
    lsl.w   #$8,d0                                      ; 05A2C
    move.w  #$a03e,-$4(a1,d0.w)                         ; 05A2E
    bra.w   loc_059D6                                   ; 05A34
loc_05A38:
    lea.l   loc_064B8(pc),a0                            ; 05A38
    moveq   #$0,d0                                      ; 05A3C
    move.b  $c010.w,d0                                  ; 05A3E
    add.w   d0,d0                                       ; 05A42
    adda.w  d0,a0                                       ; 05A44
    adda.w  (a0),a0                                     ; 05A46
    jsr     (a0)                                        ; 05A48
    move.b  $c010.w,d0                                  ; 05A4A
    addq.b  #$1,d0                                      ; 05A4E
    andi.b  #$7,d0                                      ; 05A50
    move.b  d0,$c010.w                                  ; 05A54
    bra.w   loc_059BA                                   ; 05A58

sub_05A5C:
    jsr     sub_03962.l                                 ; 05A5C
    jsr     sub_0399E.l                                 ; 05A62
    stop    #$2300                                      ; 05A68
    move.w  #$ffff,$200004.l                            ; 05A6C
    move.w  #$7777,$110e80.l                            ; 05A74
    move.w  #$0,$110e82.l                               ; 05A7C
    move.w  #$888,$140000.l                             ; 05A84
    move.w  #$fff,$140002.l                             ; 05A8C
    move.w  #$888,$140004.l                             ; 05A94
    move.w  #$0,$140006.l                               ; 05A9C
    move.w  #$888,$140010.l                             ; 05AA4
    move.w  #$ff0,$140012.l                             ; 05AAC
    move.w  #$888,$140014.l                             ; 05AB4
    move.w  #$0,$140016.l                               ; 05ABC
    move.w  #$888,$140020.l                             ; 05AC4
    move.w  #$ff,$140022.l                              ; 05ACC
    move.w  #$888,$140024.l                             ; 05AD4
    move.w  #$0,$140026.l                               ; 05ADC
    rts                                                 ; 05AE4

sub_05AE6:
    bsr.w   sub_05B16                                   ; 05AE6
    lea.l   $c000.w,a0                                  ; 05AEA objetos
    move.b  (a0),d0                                     ; 05AEE
    not.b   d0                                          ; 05AF0
    and.b   $8(a0),d0                                   ; 05AF2
    btst.b  #$2,d0                                      ; 05AF6
    beq.b   sub_05AE6                                   ; 05AFA
    rts                                                 ; 05AFC

sub_05AFE:
    bsr.w   sub_05B16                                   ; 05AFE
    lea.l   $c000.w,a0                                  ; 05B02 objetos
    move.b  (a0),d0                                     ; 05B06
    not.b   d0                                          ; 05B08
    and.b   $8(a0),d0                                   ; 05B0A
    andi.b  #$34,d0                                     ; 05B0E
    beq.b   sub_05AFE                                   ; 05B12
    rts                                                 ; 05B14

sub_05B16:
    stop    #$2300                                      ; 05B16
    lea.l   $c000.w,a0                                  ; 05B1A objetos
    move.l  (a0),$8(a0)                                 ; 05B1E
    move.w  $4(a0),$c(a0)                               ; 05B22
    lea.l   $c41001.l,a1                                ; 05B28
    bsr.b   sub_05B4E                                   ; 05B2E
    lea.l   $c41003.l,a1                                ; 05B30
    bsr.b   sub_05B4E                                   ; 05B36
    lea.l   $c41007.l,a1                                ; 05B38
    bsr.b   sub_05B4E                                   ; 05B3E
    lea.l   $c42003.l,a1                                ; 05B40
    bsr.b   sub_05B4E                                   ; 05B46
    lea.l   $c42001.l,a1                                ; 05B48

sub_05B4E:
    move.b  (a1),d0                                     ; 05B4E
    not.b   d0                                          ; 05B50
    move.b  (a1),d1                                     ; 05B52
    not.b   d1                                          ; 05B54
    move.b  (a1),d2                                     ; 05B56
    not.b   d2                                          ; 05B58
    and.b   d1,d0                                       ; 05B5A
    and.b   d2,d0                                       ; 05B5C
    move.b  d0,(a0)+                                    ; 05B5E
    rts                                                 ; 05B60
    jsr     sub_03962.l                                 ; 05B62
    stop    #$2300                                      ; 05B68
    lea.l   loc_066C4(pc),a3                            ; 05B6C
    lea.l   loc_065CC(pc),a1                            ; 05B70
    bsr.w   sub_0643E                                   ; 05B74
loc_05B78:
    bsr.w   sub_05B16                                   ; 05B78
    lea.l   $c000.w,a0                                  ; 05B7C objetos
    move.b  (a0),d0                                     ; 05B80
    not.b   d0                                          ; 05B82
    and.b   $8(a0),d0                                   ; 05B84
    btst.b  #$2,d0                                      ; 05B88
    beq.b   loc_05B90                                   ; 05B8C
    rts                                                 ; 05B8E
loc_05B90:
    lea.l   loc_068E2(pc),a3                            ; 05B90
    move.l  #$110000,d0                                 ; 05B94
    moveq   #$7,d1                                      ; 05B9A
    lea.l   $c003.w,a2                                  ; 05B9C
    bsr.b   sub_05BBE                                   ; 05BA0
    bsr.b   sub_05C02                                   ; 05BA2
    move.l  #$110000,d0                                 ; 05BA4
    subq.l  #$2,a3                                      ; 05BAA
    dc.w    $D07C,$0100                                 ; 05BAC add.w #$100, d0
    moveq   #$7,d1                                      ; 05BB0
    lea.l   $c004.w,a2                                  ; 05BB2
    bsr.b   sub_05BBE                                   ; 05BB6
    bsr.w   sub_05CA0                                   ; 05BB8
    bra.b   loc_05B78                                   ; 05BBC

sub_05BBE:
    add.w   (a3)+,d0                                    ; 05BBE
    movea.l d0,a0                                       ; 05BC0
    move.b  (a2),d0                                     ; 05BC2
loc_05BC4:
    ror.b   #$1,d0                                      ; 05BC4
    tst.b   d0                                          ; 05BC6
    bpl.b   loc_05BE2                                   ; 05BC8
    movea.l a0,a1                                       ; 05BCA
    move.w  #$a200,(a0)                                 ; 05BCC
    bsr.w   sub_06470                                   ; 05BD0
    move.w  #$a24f,(a0)                                 ; 05BD4
    bsr.w   sub_06470                                   ; 05BD8
    move.w  #$a24e,(a0)                                 ; 05BDC
    bra.b   loc_05BF8                                   ; 05BE0
loc_05BE2:
    movea.l a0,a1                                       ; 05BE2
    move.w  #$a24f,(a0)                                 ; 05BE4
    bsr.w   sub_06470                                   ; 05BE8
    move.w  #$a246,(a0)                                 ; 05BEC
    bsr.w   sub_06470                                   ; 05BF0
    move.w  #$a246,(a0)                                 ; 05BF4
loc_05BF8:
    lea.l   $8(a1),a0                                   ; 05BF8
    dbra    d1,loc_05BC4                                ; 05BFC
    rts                                                 ; 05C00

sub_05C02:
    lea.l   $1104d8.l,a0                                ; 05C02
    movea.l a0,a4                                       ; 05C08
    move.w  #$2,d6                                      ; 05C0A
loc_05C0E:
    move.w  #$10,d7                                     ; 05C0E
    movea.l a0,a1                                       ; 05C12
loc_05C14:
    clr.w   (a0)                                        ; 05C14
    bsr.w   sub_06470                                   ; 05C16
    dbra    d7,loc_05C14                                ; 05C1A
    lea.l   $80(a1),a0                                  ; 05C1E
    dbra    d6,loc_05C0E                                ; 05C22
    movea.l a4,a0                                       ; 05C26
    not.b   d0                                          ; 05C28
    bne.b   loc_05C3C                                   ; 05C2A
    move.w  #$200,d1                                    ; 05C2C
    lea.l   loc_065A0(pc),a1                            ; 05C30
    lea.l   $88(a0),a0                                  ; 05C34
    bra.w   sub_0644A                                   ; 05C38
loc_05C3C:
    not.b   d0                                          ; 05C3C
    move.w  d0,-(a7)                                    ; 05C3E
    lea.l   loc_065AA(pc),a1                            ; 05C40
    bsr.w   sub_06448                                   ; 05C44
    lea.l   $100(a4),a0                                 ; 05C48
    lea.l   loc_065AA(pc),a1                            ; 05C4C
    bsr.w   sub_06448                                   ; 05C50
    move.w  (a7)+,d0                                    ; 05C54
    lea.l   (a4),a0                                     ; 05C56
    lea.l   loc_065BC(pc),a1                            ; 05C58
    move.b  d0,d1                                       ; 05C5C
    bsr.b   sub_05C68                                   ; 05C5E
    lea.l   $100(a4),a0                                 ; 05C60
    move.b  d1,d0                                       ; 05C64
    rol.b   #$4,d0                                      ; 05C66

sub_05C68:
    lea.l   loc_065BC(pc),a1                            ; 05C68
    andi.w  #$f,d0                                      ; 05C6C
    adda.w  d0,a1                                       ; 05C70
    move.b  (a1),d2                                     ; 05C72
    move.b  d2,d3                                       ; 05C74
    andi.w  #$f,d3                                      ; 05C76
    beq.b   loc_05C82                                   ; 05C7A
    move.w  #$a053,$20(a0)                              ; 05C7C
loc_05C82:
    addi.w  #$a231,d3                                   ; 05C82
    move.w  d3,$10(a0)                                  ; 05C86
    rol.b   #$4,d2                                      ; 05C8A
    andi.w  #$f,d2                                      ; 05C8C
    beq.b   loc_05C98                                   ; 05C90
    move.w  #$a053,$c(a0)                               ; 05C92
loc_05C98:
    addi.w  #$a231,d2                                   ; 05C98
    move.w  d2,(a0)                                     ; 05C9C
    rts                                                 ; 05C9E

sub_05CA0:
    lea.l   loc_066C8(pc),a4                            ; 05CA0
    move.w  #$200,d1                                    ; 05CA4
    moveq   #$4,d7                                      ; 05CA8
loc_05CAA:
    lea.l   $110000.l,a0                                ; 05CAA
    move.b  $c004.w,d0                                  ; 05CB0
    movea.l a4,a1                                       ; 05CB4
    adda.w  (a4)+,a1                                    ; 05CB6
    adda.w  -$2(a1),a0                                  ; 05CB8
    and.w   (a4)+,d0                                    ; 05CBC
    move.b  (a4)+,d2                                    ; 05CBE
    lsr.b   d2,d0                                       ; 05CC0
    move.b  (a4)+,d2                                    ; 05CC2
    lsl.b   d2,d0                                       ; 05CC4
    adda.w  d0,a1                                       ; 05CC6
    bsr.w   sub_0644A                                   ; 05CC8
    dbra    d7,loc_05CAA                                ; 05CCC
    rts                                                 ; 05CD0
    jsr     sub_03962.l                                 ; 05CD2
    stop    #$2300                                      ; 05CD8
    move.b  #$40,$ecfc.w                                ; 05CDC
    lea.l   loc_06951(pc),a1                            ; 05CE2
    lea.l   loc_068E4(pc),a3                            ; 05CE6
    bsr.w   sub_0643E                                   ; 05CEA
    moveq   #$0,d0                                      ; 05CEE
    move.l  d0,d1                                       ; 05CF0
    move.b  d0,$c011.w                                  ; 05CF2
    move.b  #$0,$c012.w                                 ; 05CF6
    move.b  #$d,$c013.w                                 ; 05CFC
    move.b  #$35,$c014.w                                ; 05D02
    bsr.w   sub_05DFC                                   ; 05D08
loc_05D0C:
    bsr.w   sub_05B16                                   ; 05D0C
    lea.l   $c000.w,a0                                  ; 05D10 objetos
    move.b  (a0),d0                                     ; 05D14
    not.b   d0                                          ; 05D16
    and.b   $8(a0),d0                                   ; 05D18
    andi.b  #$4,d0                                      ; 05D1C
    beq.b   loc_05D2A                                   ; 05D20
    move.b  #$0,$ecfc.w                                 ; 05D22
    rts                                                 ; 05D28
loc_05D2A:
    lea.l   $c001.w,a0                                  ; 05D2A
    move.b  $0.w(a0),d0                                 ; 05D2E
    move.b  $8(a0),d1                                   ; 05D32
    not.b   d1                                          ; 05D36
    and.b   d0,d1                                       ; 05D38
    beq.w   loc_05D0C                                   ; 05D3A
    lea.l   loc_064A8(pc),a2                            ; 05D3E
    moveq   #$0,d0                                      ; 05D42
    move.w  d0,d2                                       ; 05D44
loc_05D46:
    btst.l  d0,d1                                       ; 05D46
    beq.b   loc_05D5C                                   ; 05D48
    move.w  d0,d2                                       ; 05D4A
    add.w   d2,d2                                       ; 05D4C
    movem.l d0-d1/a2,-(a7)                              ; 05D4E
    adda.w  d2,a2                                       ; 05D52
    adda.w  (a2),a2                                     ; 05D54
    jsr     (a2)                                        ; 05D56
    movem.l (a7)+,d0-d1/a2                              ; 05D58
loc_05D5C:
    addq.b  #$1,d0                                      ; 05D5C
    cmpi.b  #$8,d0                                      ; 05D5E
    bcc.w   loc_05D0C                                   ; 05D62
    bra.b   loc_05D46                                   ; 05D66
    move.b  #$ff,d5                                     ; 05D68
    bra.b   loc_05D72                                   ; 05D6C
    dc.w    $1A3C,$0001                                 ; 05D6E
loc_05D72:
    cmpi.b  #$1,$c011.w                                 ; 05D72
    beq.b   loc_05D98                                   ; 05D78
    bcc.b   loc_05DB6                                   ; 05D7A
    moveq   #$0,d7                                      ; 05D7C
    move.b  $c012.w,d6                                  ; 05D7E
    add.b   d5,d6                                       ; 05D82
    bpl.b   loc_05D8A                                   ; 05D84
    moveq   #$c,d6                                      ; 05D86
    bra.b   loc_05D92                                   ; 05D88
loc_05D8A:
    cmpi.b  #$d,d6                                      ; 05D8A
    bcs.b   loc_05D92                                   ; 05D8E
    move.b  d7,d6                                       ; 05D90
loc_05D92:
    move.b  d6,$c012.w                                  ; 05D92
    bra.b   loc_05DD2                                   ; 05D96
loc_05D98:
    moveq   #$d,d7                                      ; 05D98
    move.b  $c013.w,d6                                  ; 05D9A
    add.b   d5,d6                                       ; 05D9E
    cmp.b   d7,d6                                       ; 05DA0
    bcc.b   loc_05DA8                                   ; 05DA2
    moveq   #$34,d6                                     ; 05DA4
    bra.b   loc_05DB0                                   ; 05DA6
loc_05DA8:
    cmpi.b  #$35,d6                                     ; 05DA8
    bcs.b   loc_05DB0                                   ; 05DAC
    move.b  d7,d6                                       ; 05DAE
loc_05DB0:
    move.b  d6,$c013.w                                  ; 05DB0
    bra.b   loc_05DD2                                   ; 05DB4
loc_05DB6:
    moveq   #$35,d7                                     ; 05DB6
    move.b  $c014.w,d6                                  ; 05DB8
    add.b   d5,d6                                       ; 05DBC
    cmp.b   d7,d6                                       ; 05DBE
    bcc.b   loc_05DC6                                   ; 05DC0
    moveq   #$48,d6                                     ; 05DC2
    bra.b   loc_05DCE                                   ; 05DC4
loc_05DC6:
    cmpi.b  #$49,d6                                     ; 05DC6
    bcs.b   loc_05DCE                                   ; 05DCA
    move.b  d7,d6                                       ; 05DCC
loc_05DCE:
    move.b  d6,$c014.w                                  ; 05DCE
loc_05DD2:
    bra.w   loc_05E48                                   ; 05DD2
    move.b  #$ff,d0                                     ; 05DD6
    bra.b   loc_05DE0                                   ; 05DDA
    dc.w    $103C,$0001                                 ; 05DDC
loc_05DE0:
    moveq   #$0,d1                                      ; 05DE0
    move.b  $c011.w,d1                                  ; 05DE2
    add.b   $c011.w,d0                                  ; 05DE6
    bpl.b   loc_05DF0                                   ; 05DEA
    moveq   #$2,d0                                      ; 05DEC
    bra.b   loc_05DF8                                   ; 05DEE
loc_05DF0:
    cmpi.b  #$3,d0                                      ; 05DF0
    bcs.b   loc_05DF8                                   ; 05DF4
    moveq   #$0,d0                                      ; 05DF6
loc_05DF8:
    move.b  d0,$c011.w                                  ; 05DF8

sub_05DFC:
    lea.l   $11064c.l,a1                                ; 05DFC
    lsl.w   #$8,d1                                      ; 05E02
    clr.w   -$4(a1,d1.w)                                ; 05E04
    lsl.w   #$8,d0                                      ; 05E08
    move.w  #$a03e,-$4(a1,d0.w)                         ; 05E0A
    rts                                                 ; 05E10
    cmpi.b  #$1,$c011.w                                 ; 05E12
    beq.b   loc_05E22                                   ; 05E18
    bcc.b   loc_05E28                                   ; 05E1A
    move.b  $c012.w,d1                                  ; 05E1C
    bra.b   loc_05E2C                                   ; 05E20
loc_05E22:
    move.b  $c013.w,d1                                  ; 05E22
    bra.b   loc_05E2C                                   ; 05E26
loc_05E28:
    move.b  $c014.w,d1                                  ; 05E28
loc_05E2C:
    clr.b   $ecfc.w                                     ; 05E2C
    stop    #$2300                                      ; 05E30
    stop    #$2300                                      ; 05E34
    lea.l   loc_06A0A(pc),a1                            ; 05E38
    andi.w  #$ff,d1                                     ; 05E3C
    move.b  (a1,d1.w),$ecfc.w                           ; 05E40
    rts                                                 ; 05E46
loc_05E48:
    sub.b   d7,d6                                       ; 05E48
    move.l  #$110000,d0                                 ; 05E4A
    move.w  loc_068E4.l,d0                              ; 05E50
    addi.w  #$14,d0                                     ; 05E56
    moveq   #$0,d2                                      ; 05E5A
    move.b  $c011.w,d2                                  ; 05E5C
    lsl.w   #$8,d2                                      ; 05E60
    add.w   d2,d0                                       ; 05E62
    movea.l d0,a0                                       ; 05E64
    lea.l   loc_068CA(pc),a1                            ; 05E66
    move.w  #$a000,d2                                   ; 05E6A
    move.b  d6,d0                                       ; 05E6E
    lsr.b   #$4,d0                                      ; 05E70
    bsr.b   sub_05E76                                   ; 05E72
    move.b  d6,d0                                       ; 05E74

sub_05E76:
    andi.w  #$f,d0                                      ; 05E76
    move.b  (a1,d0.w),d2                                ; 05E7A
    move.w  d2,(a0)                                     ; 05E7E
    bra.w   sub_06470                                   ; 05E80
    dc.w    $4EF9,$0000,$6B68                           ; 05E84
    jsr     sub_03962.l                                 ; 05E8A
    stop    #$2300                                      ; 05E90
    lea.l   $1101ca.l,a0                                ; 05E94
    lea.l   loc_064D1(pc),a1                            ; 05E9A
    bsr.w   sub_06448                                   ; 05E9E
    lea.l   $110b46.l,a0                                ; 05EA2
    lea.l   loc_06578(pc),a1                            ; 05EA8
    bsr.w   sub_06448                                   ; 05EAC
    clr.b   $c010.w                                     ; 05EB0
    bra.b   loc_05EF2                                   ; 05EB4
loc_05EB6:
    bsr.w   sub_05B16                                   ; 05EB6
    lea.l   $c000.w,a0                                  ; 05EBA objetos
    move.b  (a0),d0                                     ; 05EBE
    not.b   d0                                          ; 05EC0
    and.b   $8(a0),d0                                   ; 05EC2
    andi.b  #$4,d0                                      ; 05EC6
    bne.b   loc_05F14                                   ; 05ECA
    move.b  $1(a0),d0                                   ; 05ECC
    move.b  $9(a0),d1                                   ; 05ED0
    not.b   d1                                          ; 05ED4
    and.b   d0,d1                                       ; 05ED6
    moveq   #$30,d2                                     ; 05ED8
    and.b   d1,d2                                       ; 05EDA
    beq.b   loc_05EB6                                   ; 05EDC
    moveq   #$1,d0                                      ; 05EDE
    andi.b  #$10,d2                                     ; 05EE0
    bne.b   loc_05EEC                                   ; 05EE4
    clr.b   $c010.w                                     ; 05EE6
    bra.b   loc_05EF2                                   ; 05EEA
loc_05EEC:
    move.b  #$ff,$c010.w                                ; 05EEC
loc_05EF2:
    move.b  $c010.w,d1                                  ; 05EF2
    move.b  d1,d0                                       ; 05EF6
    not.b   d0                                          ; 05EF8
    move.b  d0,$c010.w                                  ; 05EFA
    lea.l   $1103d4.l,a1                                ; 05EFE
    lsl.w   #$8,d1                                      ; 05F04
    clr.w   -$4(a1,d1.w)                                ; 05F06
    lsl.w   #$8,d0                                      ; 05F0A
    move.w  #$a03e,-$4(a1,d0.w)                         ; 05F0C
    bra.b   loc_05EB6                                   ; 05F12
loc_05F14:
    tst.b   $c010.w                                     ; 05F14
    bne.b   loc_05F3E                                   ; 05F18
    jsr     sub_06AF8.l                                 ; 05F1A
    lea.l   $110550.l,a0                                ; 05F20
    lea.l   loc_064C8(pc),a1                            ; 05F26
    move.w  #$200,d1                                    ; 05F2A
    bsr.w   sub_0644A                                   ; 05F2E
    move.w  #$b4,d0                                     ; 05F32
loc_05F36:
    stop    #$2300                                      ; 05F36
    dbra    d0,loc_05F36                                ; 05F3A
loc_05F3E:
    move.b  #$6,$c010.w                                 ; 05F3E
    rts                                                 ; 05F44
    clr.b   $ec1e.w                                     ; 05F46
    lea.l   $ff00.w,a7                                  ; 05F4A
    move.w  #$2700,sr                                   ; 05F4E
    jmp     $45c.w                                      ; 05F52
    jsr     sub_03962.l                                 ; 05F56
    stop    #$2300                                      ; 05F5C
    lea.l   loc_0689E(pc),a1                            ; 05F60
    lea.l   loc_0689C(pc),a3                            ; 05F64
    bsr.w   sub_0643E                                   ; 05F68
    bsr.w   sub_06448                                   ; 05F6C
    lea.l   loc_068C2(pc),a2                            ; 05F70
    lea.l   $3f0.l,a3                                   ; 05F74
    lea.l   $3f8.l,a4                                   ; 05F7A
    movea.l a3,a1                                       ; 05F80
    moveq   #$0,d4                                      ; 05F82
    moveq   #$0,d5                                      ; 05F84
    lea.l   sub_05F92(pc),a6                            ; 05F86
    moveq   #$1,d6                                      ; 05F8A
loc_05F8C:
    movea.l (a2)+,a0                                    ; 05F8C
    bra.w   loc_06226                                   ; 05F8E

sub_05F92:
    cmp.w   (a1)+,d0                                    ; 05F92
    beq.w   loc_05FE2                                   ; 05F94
    bset.b  d5,d4                                       ; 05F98
    move.b  $c41001.l,d1                                ; 05F9A
    not.b   d1                                          ; 05FA0
    cmpi.b  #$28,d1                                     ; 05FA2
    bne.b   loc_05FE2                                   ; 05FA6
    move.b  $c41003.l,d1                                ; 05FA8
    not.b   d1                                          ; 05FAE
    cmpi.b  #$67,d1                                     ; 05FB0
    bne.b   loc_05FE2                                   ; 05FB4
    lea.l   $1104e2.l,a5                                ; 05FB6
    move.w  d5,d1                                       ; 05FBC
    lsl.w   #$7,d1                                      ; 05FBE
    adda.w  d1,a5                                       ; 05FC0
    moveq   #$3,d1                                      ; 05FC2
loc_05FC4:
    swap    d1                                          ; 05FC4
    rol.w   #$4,d0                                      ; 05FC6
    move.w  d0,d1                                       ; 05FC8
    andi.w  #$f,d1                                      ; 05FCA
    cmpi.w  #$a,d1                                      ; 05FCE
    bcs.b   loc_05FD6                                   ; 05FD2
    addq.w  #$7,d1                                      ; 05FD4
loc_05FD6:
    addi.w  #$30,d1                                     ; 05FD6
    move.w  d1,(a5)+                                    ; 05FDA
    swap    d1                                          ; 05FDC
    dbra    d1,loc_05FC4                                ; 05FDE
loc_05FE2:
    addq.w  #$1,d5                                      ; 05FE2
    dbra    d6,loc_05F8C                                ; 05FE4
    move.l  #$110000,d0                                 ; 05FE8
    move.w  loc_0689C.l,d0                              ; 05FEE
    addi.w  #$28c,d0                                    ; 05FF4
    movea.l d0,a0                                       ; 05FF8
    moveq   #$1,d2                                      ; 05FFA
    lea.l   loc_06004(pc),a6                            ; 05FFC
    bra.w   loc_06254                                   ; 06000
loc_06004:
    dc.w    $6100,$0192,$4EB9,$0000,$3962,$47FA,$07A7,$4BFA; 06004
    dc.w    $0778,$7E00,$6100,$0130,$6100,$013A,$DAFC,$0006; 06014
    dc.w    $0800,$0002,$6624,$9AFC,$0006,$7800,$49FA,$0006; 06024
    dc.w    $6100,$0178,$7401,$6100,$0194,$6100,$010A,$43FA; 06034
    dc.w    $0773,$6100,$0400,$6100,$014C,$4EB9,$0000,$3962; 06044
    dc.w    $7E01,$6100,$00F2,$6100,$00FC,$DAFC,$0006,$0800; 06054
    dc.w    $0002,$6618,$9AFC,$0006,$7800,$49FA,$0006,$6100; 06064
    dc.w    $013A,$7401,$6100,$0156,$6100,$011A,$4EB9,$0000; 06074
    dc.w    $3962,$6100,$00C2,$6100,$00CC,$DAFC,$0006,$0800; 06084
    dc.w    $0002,$6618,$9AFC,$0006,$7800,$49FA,$0006,$6100; 06094
    dc.w    $010A,$7401,$6100,$0126,$6100,$00EA,$4EB9,$0000; 060A4
    dc.w    $3962,$7E02,$6100,$0090,$6100,$009A,$DAFC,$0006; 060B4
    dc.w    $0800,$0002,$6676,$9AFC,$0006,$41F9,$0014,$0010; 060C4
    dc.w    $43FA,$0924,$7006,$20D1,$20E9,$0004,$20E9,$0008; 060D4
    dc.w    $20E9,$000C,$51C8,$FFF0,$7800,$49FA,$0032,$45F8; 060E4
    dc.w    $C000,$47F9,$0010,$1000,$3A3C,$0FFF,$26DA,$51CD; 060F4
    dc.w    $FFFC,$13FC,$00FF,$0011,$0000,$11FC,$00FF,$ECD4; 06104
    dc.w    $6100,$0098,$4238,$ECD4,$4239,$0011,$0000,$45F8; 06114
    dc.w    $C000,$47F9,$0010,$1000,$3A3C,$0FFF,$24DB,$51CD; 06124
    dc.w    $FFFC,$7401,$6100,$0096,$6100,$0054,$11FC,$0000; 06134
    dc.w    $C010,$6000,$F902,$41F9,$0011,$02C6,$43FA,$0652; 06144
    dc.w    $6000,$02F2,$224B,$6100,$02EC,$2649,$43FA,$0711; 06154
    dc.w    $6100,$02E2,$6100,$F994,$41F9,$0011,$0846,$7200; 06164
    dc.w    $7413,$7809,$3602,$2248,$3081,$6100,$02F0,$51CB; 06174
    dc.w    $FFF8,$2049,$6100,$02F4,$51CC,$FFEA,$4E75,$43FA; 06184
    dc.w    $06CC,$6004,$43FA,$06EE,$6100,$F8CA,$41F9,$0011; 06194
    dc.w    $0846,$6100,$02A0,$6000,$F93A,$46FC,$2700,$7A00; 061A4
    dc.w    $205D,$321D,$4DFA,$0006,$6000,$0022,$5245,$5248; 061B4
    dc.w    $4DFA,$0006,$6000,$0016,$5245,$4ED4,$41F9,$0011; 061C4
    dc.w    $055A,$4DFA,$0006,$6000,$0078,$4E75,$363C,$00FF; 061D4
    dc.w    $2248,$3401,$3003,$E948,$8043,$1280,$5200,$5449; 061E4
    dc.w    $51CA,$FFF8,$2248,$3401,$3003,$E948,$8043,$5300; 061F4
    dc.w    $5549,$5200,$5449,$B011,$56CA,$FFF8,$6700,$0004; 06204
    dc.w    $0BC4,$7000,$3401,$2248,$1280,$5449,$51CA,$FFFA; 06214
    dc.w    $4ED6                                       ; 06224
loc_06226:
    moveq   #$0,d0                                      ; 06226
    move.l  #$3ffff,d1                                  ; 06228
loc_0622E:
    cmpa.l  a3,a0                                       ; 0622E
    bcs.w   loc_06240                                   ; 06230
    cmpa.l  a4,a0                                       ; 06234
    bcc.w   loc_06240                                   ; 06236
    addq.w  #$2,a0                                      ; 0623A
    bra.w   loc_0624E                                   ; 0623C
loc_06240:
    move.w  (a0)+,d3                                    ; 06240
    eor.w   d3,d0                                       ; 06242
    lsr.w   #$1,d0                                      ; 06244
    bcc.w   loc_0624E                                   ; 06246
    eori.w  #$8810,d0                                   ; 0624A
loc_0624E:
    subq.l  #$1,d1                                      ; 0624E
    bcc.b   loc_0622E                                   ; 06250
    jmp     (a6)                                        ; 06252
loc_06254:
    ror.w   #$1,d4                                      ; 06254
    bcs.b   loc_06288                                   ; 06256
    bsr.w   sub_06264                                   ; 06258
loc_0625C:
    addq.w  #$1,d3                                      ; 0625C
    dbra    d2,loc_06254                                ; 0625E
    jmp     (a6)                                        ; 06262

sub_06264:
    movea.l a0,a1                                       ; 06264
    move.w  #$a247,(a0)                                 ; 06266
    bsr.w   sub_06470                                   ; 0626A
    move.w  #$a24f,(a0)                                 ; 0626E
    bsr.w   sub_06470                                   ; 06272
    move.w  #$a24f,(a0)                                 ; 06276
    bsr.w   sub_06470                                   ; 0627A
    move.w  #$a244,(a0)                                 ; 0627E
    movea.l a1,a0                                       ; 06282
    bra.w   sub_0647E                                   ; 06284
loc_06288:
    movea.l a0,a1                                       ; 06288
    move.w  #$a242,(a0)                                 ; 0628A
    bsr.w   sub_06470                                   ; 0628E
    move.w  #$a241,(a0)                                 ; 06292
    bsr.w   sub_06470                                   ; 06296
    move.w  #$a244,(a0)                                 ; 0629A
    bsr.w   sub_06470                                   ; 0629E
    move.w  #$a220,(a0)                                 ; 062A2
    movea.l a1,a0                                       ; 062A6
    bsr.w   sub_0647E                                   ; 062A8
    bra.b   loc_0625C                                   ; 062AC
    jsr     sub_03962.l                                 ; 062AE
    stop    #$2300                                      ; 062B4
    lea.l   loc_068E8(pc),a1                            ; 062B8
    lea.l   loc_068DA(pc),a3                            ; 062BC
    bsr.w   sub_0643E                                   ; 062C0
loc_062C4:
    bsr.w   sub_05B16                                   ; 062C4
    move.l  #$110000,d0                                 ; 062C8
    lea.l   $c000.w,a2                                  ; 062CE objetos
    lea.l   loc_068DC(pc),a3                            ; 062D2
    move.w  #$18,d0                                     ; 062D6
    moveq   #$5,d1                                      ; 062DA
    bsr.b   sub_06306                                   ; 062DC
    move.w  #$10,d0                                     ; 062DE
    moveq   #$7,d1                                      ; 062E2
    bsr.b   sub_06306                                   ; 062E4
    subq.l  #$2,a3                                      ; 062E6
    move.w  #$20,d0                                     ; 062E8
    moveq   #$7,d1                                      ; 062EC
    bsr.b   sub_06306                                   ; 062EE
    lea.l   $c000.w,a0                                  ; 062F0 objetos
    move.b  (a0),d0                                     ; 062F4
    not.b   d0                                          ; 062F6
    and.b   $8(a0),d0                                   ; 062F8
    andi.b  #$4,d0                                      ; 062FC
    beq.w   loc_062C4                                   ; 06300
    rts                                                 ; 06304

sub_06306:
    add.w   (a3)+,d0                                    ; 06306
    movea.l d0,a0                                       ; 06308
    move.b  (a2)+,d0                                    ; 0630A
loc_0630C:
    ror.b   #$1,d0                                      ; 0630C
    tst.b   d0                                          ; 0630E
    bpl.b   loc_06322                                   ; 06310
    movea.l a0,a1                                       ; 06312
    move.w  #$a24f,(a0)                                 ; 06314
    bsr.w   sub_06470                                   ; 06318
    move.w  #$a24e,(a0)                                 ; 0631C
    bra.b   loc_06330                                   ; 06320
loc_06322:
    movea.l a0,a1                                       ; 06322
    move.w  #$a200,(a0)                                 ; 06324
    bsr.w   sub_06470                                   ; 06328
    move.w  #$a200,(a0)                                 ; 0632C
loc_06330:
    movea.l a1,a0                                       ; 06330
    bsr.w   sub_0647E                                   ; 06332
    dbra    d1,loc_0630C                                ; 06336
    rts                                                 ; 0633A
    jsr     sub_03962.l                                 ; 0633C
    stop    #$2300                                      ; 06342
    bsr.w   sub_06390                                   ; 06346
    bsr.w   sub_06352                                   ; 0634A
    bra.w   sub_05AE6                                   ; 0634E

sub_06352:
    move.w  #$8220,d2                                   ; 06352
    lea.l   $1000b2.l,a0                                ; 06356
    bsr.b   sub_06384                                   ; 0635C
    lea.l   $100d32.l,a0                                ; 0635E
    bsr.b   sub_06384                                   ; 06364
    lea.l   $1000b2.l,a0                                ; 06366
    bsr.b   sub_06374                                   ; 0636C
    lea.l   $1000fc.l,a0                                ; 0636E

sub_06374:
    move.w  #$19,d1                                     ; 06374
loc_06378:
    move.w  d2,(a0)                                     ; 06378
    lea.l   $80(a0),a0                                  ; 0637A
    dbra    d1,loc_06378                                ; 0637E
    rts                                                 ; 06382

sub_06384:
    move.w  #$25,d1                                     ; 06384
loc_06388:
    move.w  d2,(a0)+                                    ; 06388
    dbra    d1,loc_06388                                ; 0638A
    rts                                                 ; 0638E

sub_06390:
    lea.l   loc_0698A(pc),a1                            ; 06390
    lea.l   loc_06986(pc),a3                            ; 06394
    bsr.w   sub_0643E                                   ; 06398
    bsr.b   sub_06412                                   ; 0639C
    move.w  #$7777,$110e80.l                            ; 0639E
    clr.w   $110e82.l                                   ; 063A6
    lea.l   $10023a.l,a1                                ; 063AC
    move.w  #$8200,d7                                   ; 063B2
    move.w  #$3,d6                                      ; 063B6
loc_063BA:
    bsr.b   sub_063C6                                   ; 063BA
    lea.l   $280(a1),a1                                 ; 063BC
    dbra    d6,loc_063BA                                ; 063C0
    rts                                                 ; 063C4

sub_063C6:
    movea.l a1,a0                                       ; 063C6
    move.w  #$9,d5                                      ; 063C8
loc_063CC:
    move.w  d7,(a0)                                     ; 063CC
    move.w  d7,$80(a0)                                  ; 063CE
    move.w  d7,$100(a0)                                 ; 063D2
    move.w  d7,$180(a0)                                 ; 063D6
    move.w  d7,$200(a0)                                 ; 063DA
    move.w  d7,$2(a0)                                   ; 063DE
    move.w  d7,$82(a0)                                  ; 063E2
    move.w  d7,$102(a0)                                 ; 063E6
    move.w  d7,$182(a0)                                 ; 063EA
    move.w  d7,$202(a0)                                 ; 063EE
    move.w  d7,$4(a0)                                   ; 063F2
    move.w  d7,$84(a0)                                  ; 063F6
    move.w  d7,$104(a0)                                 ; 063FA
    move.w  d7,$184(a0)                                 ; 063FE
    move.w  d7,$204(a0)                                 ; 06402
    addq.l  #$6,a0                                      ; 06406
    addi.w  #$40,d7                                     ; 06408
    dbra    d5,loc_063CC                                ; 0640C
    rts                                                 ; 06410

sub_06412:
    lea.l   $140080.l,a0                                ; 06412
    lea.l   loc_069AA(pc),a1                            ; 06418
    move.w  #$27,d5                                     ; 0641C
loc_06420:
    bsr.b   sub_06428                                   ; 06420
    dbra    d5,loc_06420                                ; 06422
    rts                                                 ; 06426

sub_06428:
    moveq   #$7,d6                                      ; 06428
    move.w  (a1)+,d7                                    ; 0642A
loc_0642C:
    move.w  d7,(a0)+                                    ; 0642C
    dbra    d6,loc_0642C                                ; 0642E
    rts                                                 ; 06432

sub_06434:
    move.b  (a0)+,(a1)+                                 ; 06434
    addq.l  #$1,a1                                      ; 06436
    dbra    d0,sub_06434                                ; 06438
    rts                                                 ; 0643C

sub_0643E:
    move.l  #$110000,d0                                 ; 0643E
    move.w  (a3)+,d0                                    ; 06444
    movea.l d0,a0                                       ; 06446

sub_06448:
    clr.w   d1                                          ; 06448

sub_0644A:
    move.w  #$a000,d0                                   ; 0644A
    add.w   d1,d0                                       ; 0644E
loc_06450:
    movea.l a0,a2                                       ; 06450
loc_06452:
    move.b  (a1)+,d0                                    ; 06452
    beq.b   loc_06468                                   ; 06454
    dc.w    $0C00,$FFFF                                 ; 06456 cmpi.b #$ff, d0
    beq.b   sub_0643E                                   ; 0645A
    dc.w    $0C00,$FFFE                                 ; 0645C cmpi.b #$fe, d0
    beq.b   loc_0646E                                   ; 06460
    move.w  d0,(a0)                                     ; 06462
    bsr.b   sub_06470                                   ; 06464
    bra.b   loc_06452                                   ; 06466
loc_06468:
    movea.l a2,a0                                       ; 06468
    bsr.b   sub_0647E                                   ; 0646A
    bra.b   loc_06450                                   ; 0646C
loc_0646E:
    rts                                                 ; 0646E

sub_06470:
    addq.w  #$2,a0                                      ; 06470
    rts                                                 ; 06472
    subq.w  #$2,a0                                      ; 06474
    rts                                                 ; 06476
    suba.w  #$80,a0                                     ; 06478
    rts                                                 ; 0647C

sub_0647E:
    adda.w  #$80,a0                                     ; 0647E
    rts                                                 ; 06482
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 06484
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 06494
    dc.w    $4E71,$4E71                                 ; 064A4
loc_064A8:
    dc.w    $F96A,$F968,$F966,$F87A,$F92C,$F924,$F8BA,$F8B2; 064A8
loc_064B8:
    dc.w    $FA9E,$FDF4,$F816,$FE7E,$F6A2,$F9C2,$F9C6,$FA80; 064B8
loc_064C8:
    dc.b    'COMPLETE'                                  ; 064C8
    dc.b    $FE                                         ; 064D0
loc_064D1:
    dc.b    'BACKUP RAM CLEAR'                          ; 064D1
    dc.b    $00                                         ; 064E1
    dc.w    $0020,$2020,$2020,$4E4F,$0000,$2020,$2020,$2059; 064E2
    dc.w    $4553                                       ; 064F2
    dc.b    $FE                                         ; 064F4
loc_064F5:
    dc.b    '     TEST PROGRAM'                         ; 064F5
    dc.w    $0000                                       ; 06506
    dc.b    $00                                         ; 06508
    dc.b    'MEMORY TEST'                               ; 06509
    dc.w    $0000                                       ; 06514
    dc.b    'INPUT TEST'                                ; 06516
    dc.w    $0000                                       ; 06520
    dc.b    'SOUND TEST'                                ; 06522
    dc.w    $0000                                       ; 0652C
    dc.b    'C.R.T.TEST'                                ; 0652E
    dc.w    $0000                                       ; 06538
    dc.b    'DIP SWITCH ASSIGNMENTS'                    ; 0653A
    dc.w    $0000                                       ; 06550
    dc.b    'BOOKKEEPING'                               ; 06552
    dc.b    $00                                         ; 0655D
    dc.b    $00                                         ; 0655E
    dc.b    'BACKUP RAM CLEAR'                          ; 0655F
    dc.b    $00                                         ; 0656F
    dc.w    $0045,$5849,$5400,$0000                     ; 06570
loc_06578:
    dc.b    '   SELECT BY STICK'                        ; 06578
    dc.w    $0000                                       ; 0658A
    dc.b    '   PUSH TEST BUTTON'                       ; 0658C
    dc.b    $FE                                         ; 0659F
loc_065A0:
    dc.b    'FREE PLAY'                                 ; 065A0
    dc.b    $FE                                         ; 065A9
loc_065AA:
    dc.b    '  COIN    CREDIT '                         ; 065AA
    dc.b    $FE                                         ; 065BB
loc_065BC:
    dc.w    $0001,$0203,$0405,$1020,$3012,$5332,$4534,$1200; 065BC
loc_065CC:
    dc.b    'DIP SWITCH ASSIGNMENTS'                    ; 065CC
    dc.w    $0000,$3120,$2020,$3220,$2020,$3320,$2020,$3420; 065E2
    dc.w    $2020,$3520,$2020,$3620,$2020,$3720,$2020,$38FF; 065F2
    dc.w    $5357,$2E31,$0000,$5357,$2E32,$0000         ; 06602
    dc.b    '.1 1234  COIN 1'                           ; 0660E
    dc.b    $00                                         ; 0661D
    dc.b    $00                                         ; 0661E
    dc.b    '.1 5678  COIN 2'                           ; 0661F
    dc.w    $0000                                       ; 0662E
    dc.b    '.2 1     START CREDIT'                     ; 06630
    dc.b    $00                                         ; 06645
    dc.b    $00                                         ; 06646
    dc.b    '.2 2     ADVERTISE SOUND'                  ; 06647
    dc.b    $00                                         ; 0665F
    dc.b    $00                                         ; 06660
    dc.b    '.2 34    NUMBER OF PLAYER'                 ; 06661
    dc.w    $2853,$2900                                 ; 0667A
    dc.b    $00                                         ; 0667E
    dc.b    '.2 56    PLAYER METER'                     ; 0667F
    dc.w    $0000                                       ; 06694
    dc.b    '.2 3456  GAME DIFFICULTY'                  ; 06696
    dc.w    $0000                                       ; 066AE
    dc.b    $00                                         ; 066B0
    dc.b    '.2 78    NOT USED'                         ; 066B1
    dc.w    $FE00                                       ; 066C2
loc_066C4:
    dc.w    $0142,$02B4                                 ; 066C4
loc_066C8:
    dc.w    $0020,$0001,$0001,$0020,$0002,$0102,$0024,$000C; 066C8
    dc.w    $0201,$0028,$0030,$0401,$002C,$003C,$0203,$06F6; 066D8
    dc.w    $31FE,$32FE,$07F2,$4F46,$46FE,$204F,$4EFE,$08F6; 066E8
    dc.w    $32FE,$31FE,$33FE,$35FE,$09F6,$33FE,$32FE,$34FE; 066F8
    dc.w    $35FE,$0AEA                                 ; 06708
    dc.b    ' NORMAL'                                   ; 0670C
    dc.b    $FE                                         ; 06713
    dc.b    ' HARDER'                                   ; 06714
    dc.b    $FE                                         ; 0671B
    dc.b    ' EASIER'                                   ; 0671C
    dc.b    $FE                                         ; 06723
    dc.w    $2A2A,$2A2A,$2A2A,$2AFE                     ; 06724
    dc.b    '   HARD'                                   ; 0672C
    dc.b    $FE                                         ; 06733
    dc.b    'HARDEST'                                   ; 06734
    dc.b    $FE                                         ; 0673B
    dc.w    $2A2A,$2A2A,$2A2A,$2AFE,$2A2A,$2A2A,$2A2A,$2AFE; 0673C
    dc.b    '   EASY'                                   ; 0674C
    dc.b    $FE                                         ; 06753
    dc.w    $2A2A,$2A2A,$2A2A,$2AFE                     ; 06754
    dc.b    'EASIEST'                                   ; 0675C
    dc.b    $FE                                         ; 06763
    dc.w    $2A2A,$2A2A,$2A2A,$2AFE,$2A2A,$2A2A,$2A2A,$2AFE; 06764
    dc.w    $2A2A,$2A2A,$2A2A,$2AFE,$2A2A,$2A2A,$2A2A,$2AFE; 06774
    dc.b    'SPECIAL'                                   ; 06784
    dc.b    $FE                                         ; 0678B
    dc.w    $0011,$0000,$07FF,$0010,$0000,$7FFF,$0014,$0000; 0678C
    dc.w    $07FF,$FFFF,$C000,$1FFF                     ; 0679C
    dc.b    '    MEMORY TEST'                           ; 067A4
    dc.b    $00                                         ; 067B3
    dc.w    $0000                                       ; 067B4
    dc.b    $FE                                         ; 067B6
    dc.b    '   FIX VIDEO RAM '                         ; 067B7
    dc.w    $0000,$2020,$2020,$2048,$3135,$0020,$2020,$2020; 067C8
    dc.w    $4831,$3600,$0000,$0000                     ; 067D8
    dc.b    $FE                                         ; 067E0
    dc.b    ' SCROLL VIDEO RAM'                         ; 067E1
    dc.w    $0000,$2020,$2020,$2048,$3133,$0020,$2020,$2020; 067F2
    dc.w    $4A31,$3300,$0000,$0000                     ; 06802
    dc.b    $FE                                         ; 0680A
    dc.b    '     COLOR RAM   '                         ; 0680B
    dc.w    $0000,$2020,$2020,$204A,$2039,$0020,$2020,$2020; 0681C
    dc.w    $4A31,$3000,$0000,$0000                     ; 0682C
    dc.b    $FE                                         ; 06834
    dc.b    '    SCRATCH RAM   '                        ; 06835
    dc.b    $00                                         ; 06847
    dc.w    $0020,$2020,$2020,$4520,$3900,$2020,$2020,$2045; 06848
    dc.w    $3130,$0000,$0000,$00FE                     ; 06858
    dc.b    ' PUSH TEST TO EXIT'                        ; 06860
    dc.b    $FE                                         ; 06872
    dc.b    ' PUSH START TO TEST'                       ; 06873
    dc.w    $0000                                       ; 06886
    dc.b    ' PUSH TEST TO NEXT'                        ; 06888
    dc.w    $FE00                                       ; 0689A
loc_0689C:
    dc.b    $02                                         ; 0689C
    dc.b    'N'                                         ; 0689D
loc_0689E:
    dc.b    'MEMORY TEST'                               ; 0689E
    dc.b    $00                                         ; 068A9
    dc.w    $0000                                       ; 068AA
    dc.b    ' ROM TEST'                                 ; 068AC
    dc.b    $00                                         ; 068B5
    dc.w    $00FE,$2041,$2031,$0020,$4120,$32FE         ; 068B6
loc_068C2:
    dc.w    $0000,$0000,$0000,$0000                     ; 068C2
loc_068CA:
    dc.b    '0123456789ABCDEF'                          ; 068CA
loc_068DA:
    dc.w    $014E                                       ; 068DA
loc_068DC:
    dc.w    $0248,$06C8,$05D8                           ; 068DC
loc_068E2:
    dc.w    $02BE                                       ; 068E2
loc_068E4:
    dc.w    $064C                                       ; 068E4
    dc.b    $01                                         ; 068E6
    dc.b    'N'                                         ; 068E7
loc_068E8:
    dc.b    'INPUT TEST'                                ; 068E8
    dc.b    $FF                                         ; 068F2
    dc.b    'COIN 1'                                    ; 068F3
    dc.b    $00                                         ; 068F9
    dc.b    'COIN 2'                                    ; 068FA
    dc.w    $0054,$4553,$5400                           ; 06900
    dc.b    'SERVICE'                                   ; 06906
    dc.b    $00                                         ; 0690D
    dc.b    '1P START'                                  ; 0690E
    dc.b    $00                                         ; 06916
    dc.b    '2P START'                                  ; 06917
    dc.b    $FF                                         ; 0691F
    dc.w    $4D41,$4749,$4300                           ; 06920
    dc.b    'ATTACK'                                    ; 06926
    dc.w    $004A,$554D,$5000,$0044,$4F57,$4E00,$5550,$0052; 0692C
    dc.w    $4947,$4854,$004C,$4546,$54FF,$3150,$2020,$2020; 0693C
    dc.w    $2020,$3250                                 ; 0694C
    dc.b    $FE                                         ; 06950
loc_06951:
    dc.b    'B.G.M. NO.00'                              ; 06951
    dc.b    $00                                         ; 0695D
    dc.b    $00                                         ; 0695E
    dc.b    'EFECT  NO.00'                              ; 0695F
    dc.b    $00                                         ; 0696B
    dc.b    $00                                         ; 0696C
    dc.b    'VOICE  NO.00'                              ; 0696D
    dc.b    $FF                                         ; 06979
    dc.b    'SOUND TEST'                                ; 0697A
    dc.w    $FE00                                       ; 06984
loc_06986:
    dc.w    $00CE                                       ; 06986
    dc.b    $0D                                         ; 06988
    dc.b    'D'                                         ; 06989
loc_0698A:
    dc.b    'C.R.T.TEST'                                ; 0698A
    dc.b    $FF                                         ; 06994
    dc.b    'C.R.T.POSITION CHECK'                      ; 06995
    dc.b    $FE                                         ; 069A9
loc_069AA:
    dc.w    $0666,$0777,$0888,$0999,$0AAA,$0BBB,$0CCC,$0DDD; 069AA
    dc.w    $0EEE,$0FFF,$0006,$0007,$0008,$0009,$000A,$000B; 069BA
    dc.w    $000C,$000D,$000E,$000F,$0060,$0070,$0080,$0090; 069CA
    dc.w    $00A0,$00B0,$00C0,$00D0,$00E0,$00F0,$0600,$0700; 069DA
    dc.w    $0800,$0900,$0A00,$0B00,$0C00,$0D00,$0E00,$0F00; 069EA
    dc.w    $0000,$000F,$00F0,$00FF,$0F00,$0F0F,$0FF0,$0FFF; 069FA
loc_06A0A:
    dc.w    $C0C1,$C2C3,$C4C5,$C6C7,$C8C9,$CACB,$CC90,$9192; 06A0A
    dc.w    $9394,$9596,$9798,$999C,$9E9F,$A0A1,$A2A3,$A4A5; 06A1A
    dc.w    $A6A7,$A8A9,$AAB0,$B1B2,$B3B4,$B5B6,$B7B8,$B9BA; 06A2A
    dc.w    $BBBC,$BDBE                                 ; 06A3A
    dc.b    $BF                                         ; 06A3E
    dc.b    'ABCDEFGHIJKLMNOPQRST'                      ; 06A3F
    dc.b    $00                                         ; 06A53
    dc.w    $4E71,$4E71                                 ; 06A54
