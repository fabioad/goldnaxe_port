* Golden Axe (Sega System 16B): Limpeza da memoria de video e carga das paletas de fase ($66E90)
* $03960 a $03CC7
    dc.w    $4E71                                       ; 03960

sub_03962:
    movea.l #$110000,a0                                 ; 03962
    move.w  #$3ff,d0                                    ; 03968
    moveq   #$0,d1                                      ; 0396C
loc_0396E:
    move.l  d1,(a0)+                                    ; 0396E
    dbra    d0,loc_0396E                                ; 03970
    rts                                                 ; 03974

sub_03976:
    lea.l   $110230.l,a0                                ; 03976
    moveq   #$0,d0                                      ; 0397C
    moveq   #$13,d1                                     ; 0397E

sub_03980:
    lea.l   $110030.l,a0                                ; 03980
    moveq   #$0,d0                                      ; 03986
    moveq   #$1b,d1                                     ; 03988
loc_0398A:
    movea.l a0,a1                                       ; 0398A
    moveq   #$13,d2                                     ; 0398C
loc_0398E:
    move.l  d0,(a1)+                                    ; 0398E
    dbra    d2,loc_0398E                                ; 03990
    lea.l   $80(a0),a0                                  ; 03994
    dbra    d1,loc_0398A                                ; 03998
    rts                                                 ; 0399C

sub_0399E:
    movea.l #$100000,a0                                 ; 0399E
    move.w  #$3fff,d0                                   ; 039A4
    moveq   #$0,d1                                      ; 039A8
loc_039AA:
    move.l  d1,(a0)+                                    ; 039AA
    dbra    d0,loc_039AA                                ; 039AC
    rts                                                 ; 039B0

sub_039B2:
    moveq   #$0,d0                                      ; 039B2
    jsr     espera_quadro.l                             ; 039B4 Espera a interrupcao de quadro.
    movea.l $ecc4.w,a0                                  ; 039BA
    movea.w #$f400,a1                                   ; 039BE
    move.w  #$4f,d0                                     ; 039C2
    moveq   #$0,d1                                      ; 039C6
loc_039C8:
    move.l  d1,(a0)                                     ; 039C8
    move.l  d1,$4(a0)                                   ; 039CA
    move.l  d1,(a1)                                     ; 039CE
    move.l  d1,$4(a1)                                   ; 039D0
    lea.l   $10(a0),a0                                  ; 039D4
    lea.l   $10(a1),a1                                  ; 039D8
    dbra    d0,loc_039C8                                ; 039DC
    move.w  #$ffff,(a0)                                 ; 039E0

sub_039E4:
    lea.l   $ea00.w,a0                                  ; 039E4
    dc.w    $203C,$FFFF,$FFFF                           ; 039E8 move.l #$ffffffff, d0
    move.w  #$3f,d1                                     ; 039EE
    bsr.b   sub_03A02                                   ; 039F2
    lea.l   $eb00.w,a0                                  ; 039F4
    dc.w    $203C,$FFFF,$FFFF                           ; 039F8 move.l #$ffffffff, d0
    move.w  #$3f,d1                                     ; 039FE

sub_03A02:
    move.l  d0,(a0)+                                    ; 03A02
    dbra    d1,sub_03A02                                ; 03A04
    rts                                                 ; 03A08

sub_03A0A:
    lea.l   $e604.w,a0                                  ; 03A0A
    move.w  a0,$e600.w                                  ; 03A0E
    move.l  #$ffffffff,(a0)                             ; 03A12
    move.w  #$ffff,$e602.w                              ; 03A18
    rts                                                 ; 03A1E
    lea.l   $8(a5),a0                                   ; 03A20
    lea.l   $ec36.w,a1                                  ; 03A24
    bra.w   loc_03A92                                   ; 03A28
    lea.l   $e000.w,a6                                  ; 03A2C jogador1
    btst.b  #$0,$ec26.w                                 ; 03A30
    beq.b   loc_03A3A                                   ; 03A36
    rts                                                 ; 03A38
loc_03A3A:
    lea.l   $ec28.w,a5                                  ; 03A3A
    lea.l   $e000.w,a6                                  ; 03A3E jogador1
    btst.b  #$0,(a5)                                    ; 03A42
    beq.b   loc_03A4A                                   ; 03A46
    bsr.b   sub_03A64                                   ; 03A48
loc_03A4A:
    clr.l   $4(a6)                                      ; 03A4A
    lea.l   $ec29.w,a5                                  ; 03A4E
    lea.l   $e080.w,a6                                  ; 03A52 jogador2
    btst.b  #$0,(a5)                                    ; 03A56
    beq.b   loc_03A5E                                   ; 03A5A
    bsr.b   sub_03A64                                   ; 03A5C
loc_03A5E:
    clr.l   $4(a6)                                      ; 03A5E
    rts                                                 ; 03A62

sub_03A64:
    movea.l $8(a6),a2                                   ; 03A64 numero_do_slot
    lea.l   $4(a6),a0                                   ; 03A68
    bsr.b   sub_03A8E                                   ; 03A6C
    move.l  (a0),d3                                     ; 03A6E
    bsr.w   sub_03AEA                                   ; 03A70
    lea.l   $ec10.w,a1                                  ; 03A74
    cmpm.l  (a0)+,(a1)+                                 ; 03A78
    bhi.b   loc_03A8A                                   ; 03A7A
    move.l  -(a0),-(a1)                                 ; 03A7C
    movea.l a1,a0                                       ; 03A7E
    lea.l   $1100d2.l,a2                                ; 03A80
    bsr.w   sub_03AEA                                   ; 03A86
loc_03A8A:
    lea.l   $10(a6),a0                                  ; 03A8A x

sub_03A8E:
    lea.l   $8(a6),a1                                   ; 03A8E numero_do_slot
loc_03A92:
    move.w  #$0,ccr                                     ; 03A92
    abcd    -(a1),-(a0)                                 ; 03A96
    abcd    -(a1),-(a0)                                 ; 03A98
    abcd    -(a1),-(a0)                                 ; 03A9A
    abcd    -(a1),-(a0)                                 ; 03A9C
    bcc.b   loc_03AA6                                   ; 03A9E
    move.l  #$99999999,(a0)                             ; 03AA0
loc_03AA6:
    rts                                                 ; 03AA6
    lea.l   $ec10.w,a0                                  ; 03AA8
    lea.l   $1100d2.l,a2                                ; 03AAC
    bra.b   sub_03AEA                                   ; 03AB2
    bsr.w   sub_03B72                                   ; 03AB4
    lea.l   $ec10.w,a0                                  ; 03AB8
    lea.l   $1100d2.l,a2                                ; 03ABC
    bsr.b   sub_03AEA                                   ; 03AC2
    lea.l   $0.w,a0                                     ; 03AC4
    btst.b  #$2,$ec26.w                                 ; 03AC8
    beq.b   sub_03AEA                                   ; 03ACE
    btst.b  #$1,$ec26.w                                 ; 03AD0
    bne.b   loc_03AE0                                   ; 03AD6
    bsr.b   sub_03AEA                                   ; 03AD8
    lea.l   $80.w,a0                                    ; 03ADA
    bra.b   sub_03AEA                                   ; 03ADE
loc_03AE0:
    lea.l   $80.w,a0                                    ; 03AE0
    bsr.b   sub_03AEA                                   ; 03AE4
    lea.l   $0.w,a0                                     ; 03AE6

sub_03AEA:
    moveq   #$7,d2                                      ; 03AEA
    move.l  (a0),d0                                     ; 03AEC
loc_03AEE:
    rol.l   #$4,d0                                      ; 03AEE
    move.b  d0,d1                                       ; 03AF0
    andi.b  #$f,d1                                      ; 03AF2
    bne.b   loc_03B0C                                   ; 03AF6
    addq.l  #$1,a2                                      ; 03AF8
    move.b  #$20,(a2)+                                  ; 03AFA
    dbra    d2,loc_03AEE                                ; 03AFE
    bra.b   loc_03B1A                                   ; 03B02
loc_03B04:
    rol.l   #$4,d0                                      ; 03B04
    move.b  d0,d1                                       ; 03B06
    andi.b  #$f,d1                                      ; 03B08
loc_03B0C:
    ori.b   #$30,d1                                     ; 03B0C
    addq.l  #$1,a2                                      ; 03B10
    move.b  d1,(a2)+                                    ; 03B12
    dbra    d2,loc_03B04                                ; 03B14
    rts                                                 ; 03B18
loc_03B1A:
    move.b  #$30,d1                                     ; 03B1A
    subq.l  #$1,a2                                      ; 03B1E
    move.b  d1,(a2)+                                    ; 03B20
    rts                                                 ; 03B22
    btst.b  #$0,$ec26.w                                 ; 03B24
    bne.b   loc_03B2E                                   ; 03B2A
    rts                                                 ; 03B2C
loc_03B2E:
    move.w  #$ad30,d0                                   ; 03B2E
    lea.l   $11024c.l,a1                                ; 03B32
    move.w  #$5,d2                                      ; 03B38
loc_03B3C:
    move.w  #$b,d1                                      ; 03B3C
loc_03B40:
    move.w  d0,(a1)+                                    ; 03B40
    addq.w  #$1,d0                                      ; 03B42
    dbra    d1,loc_03B40                                ; 03B44
    lea.l   $68(a1),a1                                  ; 03B48
    dbra    d2,loc_03B3C                                ; 03B4C
    rts                                                 ; 03B50
    lea.l   loc_046EA(pc),a0                            ; 03B52
    moveq   #$0,d0                                      ; 03B56
    move.b  $ed4a.w,d0                                  ; 03B58 fase
    lsl.w   #$5,d0                                      ; 03B5C
    adda.w  d0,a0                                       ; 03B5E
    lea.l   $140040.l,a1                                ; 03B60
    move.w  #$7,d0                                      ; 03B66
loc_03B6A:
    move.l  (a0)+,(a1)+                                 ; 03B6A
    dbra    d0,loc_03B6A                                ; 03B6C
    rts                                                 ; 03B70

sub_03B72:
    btst.b  #$0,$ec26.w                                 ; 03B72
    beq.b   loc_03B7C                                   ; 03B78
    rts                                                 ; 03B7A
loc_03B7C:
    move.b  $ec28.w,d0                                  ; 03B7C
    btst.b  #$0,d0                                      ; 03B80
    beq.b   loc_03B96                                   ; 03B84
    andi.b  #$14,d0                                     ; 03B86
    bne.b   loc_03B96                                   ; 03B8A
    lea.l   $e000.w,a5                                  ; 03B8C jogador1
    move.w  #$a400,d3                                   ; 03B90
    bsr.b   sub_03BAE                                   ; 03B94
loc_03B96:
    move.b  $ec29.w,d0                                  ; 03B96
    btst.b  #$0,d0                                      ; 03B9A
    beq.b   loc_03BBA                                   ; 03B9E
    andi.b  #$14,d0                                     ; 03BA0
    bne.b   loc_03BBA                                   ; 03BA4
    lea.l   $e080.w,a5                                  ; 03BA6 jogador2
    move.w  #$a600,d3                                   ; 03BAA

sub_03BAE:
    movea.l $8(a5),a0                                   ; 03BAE
    adda.w  #$80,a0                                     ; 03BB2
    bsr.b   sub_03BBC                                   ; 03BB6
    bra.b   loc_03BD2                                   ; 03BB8
loc_03BBA:
    rts                                                 ; 03BBA

sub_03BBC:
    lea.l   (a0),a1                                     ; 03BBC
    move.w  #$6,d0                                      ; 03BBE
    move.w  #$a000,d1                                   ; 03BC2
loc_03BC6:
    move.w  d1,(a1)+                                    ; 03BC6
    move.w  d1,$7e(a1)                                  ; 03BC8
    dbra    d0,loc_03BC6                                ; 03BCC
    rts                                                 ; 03BD0
loc_03BD2:
    moveq   #$0,d4                                      ; 03BD2
    move.b  $18(a5),d4                                  ; 03BD4
    beq.b   loc_03BBA                                   ; 03BD8
    subq.b  #$1,d4                                      ; 03BDA
    andi.w  #$3,d2                                      ; 03BDC
    lea.l   loc_046BE(pc),a1                            ; 03BE0
    subq.w  #$2,d2                                      ; 03BE4
    beq.b   loc_03BF6                                   ; 03BE6
    bcc.b   loc_03BEE                                   ; 03BE8
    moveq   #$0,d2                                      ; 03BEA
    bra.b   loc_03BF6                                   ; 03BEC
loc_03BEE:
    addi.w  #$400,d3                                    ; 03BEE
    add.b   $ed4a.w,d2                                  ; 03BF2 fase
loc_03BF6:
    lsl.w   #$2,d2                                      ; 03BF6
    adda.w  d2,a1                                       ; 03BF8
    move.b  (a1)+,d3                                    ; 03BFA
    move.w  d3,(a0)+                                    ; 03BFC
    move.b  (a1)+,d3                                    ; 03BFE
    move.w  d3,(a0)+                                    ; 03C00
    move.b  (a1)+,d3                                    ; 03C02
    move.w  d3,$7c(a0)                                  ; 03C04
    move.b  (a1)+,d3                                    ; 03C08
    move.w  d3,$7e(a0)                                  ; 03C0A
    move.w  #$ac7c,(a0)+                                ; 03C0E
    move.w  #$ac7d,(a0)+                                ; 03C12
    move.w  #$ac7e,$7c(a0)                              ; 03C16
    move.w  #$ac7f,$7e(a0)                              ; 03C1C
    moveq   #$0,d5                                      ; 03C22
    move.w  #$ac00,d3                                   ; 03C24
    lea.l   loc_046D6(pc),a1                            ; 03C28
    move.b  #$64,d0                                     ; 03C2C
    bsr.b   sub_03C3C                                   ; 03C30
    move.b  #$a,d0                                      ; 03C32
    bsr.b   sub_03C3C                                   ; 03C36
    move.b  d4,d1                                       ; 03C38
    bra.b   loc_03C4E                                   ; 03C3A

sub_03C3C:
    moveq   #$0,d1                                      ; 03C3C
    sub.b   d0,d4                                       ; 03C3E
    bcc.b   loc_03C48                                   ; 03C40
    tst.b   d5                                          ; 03C42
    bne.b   loc_03C4E                                   ; 03C44
    bra.b   loc_03C60                                   ; 03C46
loc_03C48:
    addq.b  #$1,d1                                      ; 03C48
    sub.b   d0,d4                                       ; 03C4A
    bcc.b   loc_03C48                                   ; 03C4C
loc_03C4E:
    move.b  #$ff,d5                                     ; 03C4E
    move.b  (a1,d1.w),d3                                ; 03C52
    move.w  d3,(a0)+                                    ; 03C56
    move.b  $a(a1,d1.w),d3                              ; 03C58
    move.w  d3,$7e(a0)                                  ; 03C5C
loc_03C60:
    add.b   d0,d4                                       ; 03C60
    rts                                                 ; 03C62

sub_03C64:
    movea.l #$140000,a0                                 ; 03C64
    movea.l #$66e90,a1                                  ; 03C6A
    bsr.b   sub_03C84                                   ; 03C70
    movea.l #$66e90,a1                                  ; 03C72
    move.b  $ec95.w,d0                                  ; 03C78 banco_de_tiles
    andi.w  #$3,d0                                      ; 03C7C
    ror.w   #$6,d0                                      ; 03C80
    adda.w  d0,a1                                       ; 03C82

sub_03C84:
    move.w  #$ff,d0                                     ; 03C84
loc_03C88:
    move.l  (a1)+,(a0)+                                 ; 03C88
    dbra    d0,loc_03C88                                ; 03C8A
    rts                                                 ; 03C8E

* Espera a interrupcao de quadro.
espera_quadro:
    clr.l   $ecd8.w                                     ; 03C90
    clr.l   $ecdc.w                                     ; 03C94
    clr.b   $ec1c.w                                     ; 03C98 quadro_pronto
loc_03C9C:
    tst.b   $ec1c.w                                     ; 03C9C quadro_pronto
    beq.b   loc_03C9C                                   ; 03CA0
loc_03CA2:
    cmpi.w  #$48c,$ecd8.w                               ; 03CA2
    bne.b   loc_03CA2                                   ; 03CA8
    cmpi.w  #$159d,$ecda.w                              ; 03CAA
    bne.b   loc_03CA2                                   ; 03CB0
    cmpi.w  #$26ae,$ecdc.w                              ; 03CB2
    bne.b   loc_03CA2                                   ; 03CB8
    cmpi.w  #$37bf,$ecde.w                              ; 03CBA
    bne.b   loc_03CA2                                   ; 03CC0
    dbra    d0,espera_quadro                            ; 03CC2
    rts                                                 ; 03CC6
