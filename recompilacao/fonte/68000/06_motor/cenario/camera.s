* Golden Axe (Sega System 16B): Camera: rolagem, limites e trechos travados
* $0BF42 a $0C0D9

* Rolagem e trechos travados.
camera:
    btst.b  #$6,$ec26.w                                 ; 0BF42
    bne.b   loc_0BF56                                   ; 0BF48
    tst.b   $ecc9.w                                     ; 0BF4A magia_pedida
    bne.b   loc_0BF56                                   ; 0BF4E
    tst.b   $ec9f.w                                     ; 0BF50 magia_em_curso
    beq.b   loc_0BF5C                                   ; 0BF54
loc_0BF56:
    jmp     sub_03D3A.l                                 ; 0BF56
loc_0BF5C:
    move.w  $ed32.w,d0                                  ; 0BF5C camera_x
    cmpi.w  #$14c0,d0                                   ; 0BF60
    beq.b   loc_0BF7E                                   ; 0BF64
    cmpi.w  #$1460,d0                                   ; 0BF66
    bcs.b   loc_0BF7E                                   ; 0BF6A
    addq.w  #$1,d0                                      ; 0BF6C
    cmpi.b  #$1,$ed4a.w                                 ; 0BF6E fase
    bne.b   loc_0BF9C                                   ; 0BF74
    cmpi.w  #$14a0,d0                                   ; 0BF76
    bcs.b   loc_0BF7E                                   ; 0BF7A
    bra.b   loc_0BF9C                                   ; 0BF7C
loc_0BF7E:
    move.w  $c02c.w,d0                                  ; 0BF7E
    move.w  $c22c.w,d1                                  ; 0BF82
    move.w  $ed32.w,d2                                  ; 0BF86 camera_x
    bsr.w   sub_0C094                                   ; 0BF8A
    subi.w  #$a0,d0                                     ; 0BF8E
    cmpi.w  #$1000,d0                                   ; 0BF92
    bcc.b   loc_0BF9C                                   ; 0BF96
    move.w  #$1000,d0                                   ; 0BF98
loc_0BF9C:
    move.w  $ed32.w,d1                                  ; 0BF9C camera_x
    cmp.w   d1,d0                                       ; 0BFA0
    bcc.b   loc_0BFA6                                   ; 0BFA2
    move.w  d1,d0                                       ; 0BFA4
loc_0BFA6:
    bsr.w   sub_0C0BE                                   ; 0BFA6
    move.w  d1,d0                                       ; 0BFAA
    bsr.w   sub_0C36E                                   ; 0BFAC
    cmp.w   d1,d0                                       ; 0BFB0
    bcs.b   loc_0BFE4                                   ; 0BFB2
    cmp.w   $ed32.w,d1                                  ; 0BFB4 camera_x
    bhi.b   loc_0BFE2                                   ; 0BFB8
    tst.w   $ed5a.w                                     ; 0BFBA inimigos_vivos
    bne.b   loc_0BFE2                                   ; 0BFBE
    cmpi.w  #$14c0,d1                                   ; 0BFC0
    bcs.b   loc_0BFCC                                   ; 0BFC4
    move.w  #$14c0,d1                                   ; 0BFC6
    bra.b   loc_0BFE2                                   ; 0BFCA
loc_0BFCC:
    addq.b  #$1,$ed44.w                                 ; 0BFCC
    move.w  #$41,d2                                     ; 0BFD0
    tst.w   $ec9a.w                                     ; 0BFD4
    beq.b   loc_0BFDE                                   ; 0BFD8
    move.w  #$40,d2                                     ; 0BFDA
loc_0BFDE:
    move.w  d2,$ec9a.w                                  ; 0BFDE
loc_0BFE2:
    move.w  d1,d0                                       ; 0BFE2
loc_0BFE4:
    move.w  d0,d1                                       ; 0BFE4
    cmpi.w  #$14c0,d1                                   ; 0BFE6
    bne.b   loc_0C024                                   ; 0BFEA
    tst.w   $ed5a.w                                     ; 0BFEC inimigos_vivos
    bne.b   loc_0C024                                   ; 0BFF0
    cmpi.w  #$3c,$ed52.w                                ; 0BFF2
    bcs.b   loc_0C00E                                   ; 0BFF8
    lea.l   $c000.w,a6                                  ; 0BFFA objetos
    move.b  $1(a6),$e039.w                              ; 0BFFE
    lea.l   $c200.w,a6                                  ; 0C004 objeto_jogador2
    move.b  $1(a6),$e0b9.w                              ; 0C008
loc_0C00E:
    addq.w  #$1,$ed52.w                                 ; 0C00E
    cmpi.w  #$78,$ed52.w                                ; 0C012
    bcs.b   loc_0C024                                   ; 0C018
    bset.b  #$5,$ec26.w                                 ; 0C01A
    clr.w   $ed52.w                                     ; 0C020
loc_0C024:
    move.w  d1,$ed32.w                                  ; 0C024 camera_x
    moveq   #$0,d0                                      ; 0C028
    move.b  $ed4a.w,d0                                  ; 0C02A fase
    ror.w   #$4,d0                                      ; 0C02E
    add.w   d1,d0                                       ; 0C030
    move.w  d0,$ed3c.w                                  ; 0C032
    move.w  #$1000,d6                                   ; 0C036
    move.w  #$1120,d7                                   ; 0C03A
    jsr     limites_do_chao.l                           ; 0C03E Z minimo e maximo do trecho.
    move.w  $c030.w,d0                                  ; 0C044
    subi.w  #$1000,d0                                   ; 0C048
    move.w  d0,d2                                       ; 0C04C
    asr.w   #$2,d2                                      ; 0C04E
    sub.w   d2,d0                                       ; 0C050
    add.w   $c054.w,d0                                  ; 0C052
    move.w  $c230.w,d1                                  ; 0C056
    subi.w  #$1000,d1                                   ; 0C05A
    move.w  d1,d2                                       ; 0C05E
    asr.w   #$2,d2                                      ; 0C060
    sub.w   d2,d1                                       ; 0C062
    add.w   $c254.w,d1                                  ; 0C064
    move.w  $ed36.w,d2                                  ; 0C068
    addi.w  #$a0,d2                                     ; 0C06C
    bsr.w   sub_0C094                                   ; 0C070
    subi.w  #$a0,d0                                     ; 0C074
    cmp.w   d6,d0                                       ; 0C078
    bcc.b   loc_0C07E                                   ; 0C07A
    move.w  d6,d0                                       ; 0C07C
loc_0C07E:
    cmp.w   d7,d0                                       ; 0C07E
    bcs.b   loc_0C084                                   ; 0C080
    move.w  d7,d0                                       ; 0C082
loc_0C084:
    move.w  $ed36.w,d1                                  ; 0C084
    bsr.b   sub_0C0BE                                   ; 0C088
    move.w  d1,$ed36.w                                  ; 0C08A
    jmp     sub_03D3A.l                                 ; 0C08E

sub_0C094:
    moveq   #$0,d3                                      ; 0C094
    btst.b  #$0,$ec28.w                                 ; 0C096
    bne.b   loc_0C0A2                                   ; 0C09C
    move.w  d1,d0                                       ; 0C09E
    addq.w  #$1,d3                                      ; 0C0A0
loc_0C0A2:
    btst.b  #$0,$ec29.w                                 ; 0C0A2
    bne.b   loc_0C0AE                                   ; 0C0A8
    move.w  d0,d1                                       ; 0C0AA
    addq.w  #$1,d3                                      ; 0C0AC
loc_0C0AE:
    cmpi.w  #$2,d3                                      ; 0C0AE
    beq.b   loc_0C0BA                                   ; 0C0B2
    add.w   d1,d0                                       ; 0C0B4
    asr.w   #$1,d0                                      ; 0C0B6
    rts                                                 ; 0C0B8
loc_0C0BA:
    move.w  d2,d0                                       ; 0C0BA
    rts                                                 ; 0C0BC

sub_0C0BE:
    move.w  d0,d2                                       ; 0C0BE
    sub.w   d1,d2                                       ; 0C0C0
    addq.w  #$1,d2                                      ; 0C0C2
    bpl.b   loc_0C0CA                                   ; 0C0C4
    moveq   #$0,d2                                      ; 0C0C6
    bra.b   loc_0C0D4                                   ; 0C0C8
loc_0C0CA:
    cmpi.w  #$2,d2                                      ; 0C0CA
    bls.b   loc_0C0D4                                   ; 0C0CE
    move.w  #$2,d2                                      ; 0C0D0
loc_0C0D4:
    subq.w  #$1,d2                                      ; 0C0D4
    add.w   d2,d1                                       ; 0C0D6
    rts                                                 ; 0C0D8
