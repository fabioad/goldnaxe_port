* Golden Axe (Sega System 16B): Alocacao das 16 linhas de paleta de sprite e piscada
* $03F04 a $040C3

sub_03F04:
    bsr.b   sub_03EE2                                   ; 03F04
    tst.b   $ec1a.w                                     ; 03F06
    beq.w   loc_03F3E                                   ; 03F0A
    tst.b   $ec00.w                                     ; 03F0E
    bne.b   loc_03F16                                   ; 03F12
    rts                                                 ; 03F14
loc_03F16:
    lea.l   loc_047BA(pc),a0                            ; 03F16
    moveq   #$5,d0                                      ; 03F1A
    bsr.b   sub_03EB0                                   ; 03F1C
    addq.w  #$1,a0                                      ; 03F1E
    move.b  $ec00.w,d2                                  ; 03F20
    cmpi.b  #$2,d2                                      ; 03F24
    bcs.b   loc_03F30                                   ; 03F28
    subq.w  #$1,a0                                      ; 03F2A
    moveq   #$0,d0                                      ; 03F2C
    bsr.b   sub_03EB0                                   ; 03F2E
loc_03F30:
    moveq   #$0,d0                                      ; 03F30
    bsr.w   sub_03EB0                                   ; 03F32
    dc.w    $D43C,$0030                                 ; 03F36 add.b #$30, d2
    move.b  d2,(a1)                                     ; 03F3A
    rts                                                 ; 03F3C
loc_03F3E:
    lea.l   loc_047C2(pc),a0                            ; 03F3E
    moveq   #$8,d0                                      ; 03F42
    bra.w   sub_03EB0                                   ; 03F44

sub_03F48:
    lea.l   $f000.w,a0                                  ; 03F48
    lea.l   loc_047B2(pc),a1                            ; 03F4C
    move.l  (a1)+,(a0)+                                 ; 03F50
    move.l  (a1),(a0)                                   ; 03F52
    lea.l   $f040.w,a0                                  ; 03F54
    moveq   #$f,d0                                      ; 03F58
loc_03F5A:
    clr.l   (a0)+                                       ; 03F5A
    dbra    d0,loc_03F5A                                ; 03F5C
    moveq   #$5f,d0                                     ; 03F60
loc_03F62:
    move.l  #$ffffffff,(a0)+                            ; 03F62
    dbra    d0,loc_03F62                                ; 03F68
    rts                                                 ; 03F6C

* Procura ou carrega a paleta +$0B numa das linhas do hardware.
aloca_paleta:
    lea.l   $f100.w,a0                                  ; 03F6E
    moveq   #$0,d0                                      ; 03F72
    move.b  $b(a6),d0                                   ; 03F74 paleta
    moveq   #$0,d1                                      ; 03F78
    move.b  (a0,d0.w),d1                                ; 03F7A
    cmpi.w  #$3f,d1                                     ; 03F7E
    bcs.b   sub_03FAC                                   ; 03F82
    move.b  $f000.w,d1                                  ; 03F84
    cmpi.w  #$3f,d1                                     ; 03F88
    bcc.b   loc_03F94                                   ; 03F8C
    addq.b  #$1,$f000.w                                 ; 03F8E
    bra.b   loc_03FA6                                   ; 03F92
loc_03F94:
    move.b  $f001.w,d1                                  ; 03F94
    bmi.b   loc_03FA0                                   ; 03F98
    bsr.b   sub_03FAC                                   ; 03F9A
    bra.w   loc_0402C                                   ; 03F9C
loc_03FA0:
    clr.b   $a(a6)                                      ; 03FA0
    rts                                                 ; 03FA4
loc_03FA6:
    bsr.b   sub_03FAC                                   ; 03FA6
    bra.w   loc_0402C                                   ; 03FA8

sub_03FAC:
    move.b  d1,$a(a6)                                   ; 03FAC
    move.b  d1,(a0,d0.w)                                ; 03FB0
    lsl.w   #$1,d1                                      ; 03FB4
    lea.l   $f080.w,a1                                  ; 03FB6
    move.w  (a1,d1.w),d2                                ; 03FBA
    bmi.b   loc_03FCA                                   ; 03FBE
    cmp.w   d0,d2                                       ; 03FC0
    beq.b   loc_03FCA                                   ; 03FC2
    move.b  #$ff,(a0,d2.w)                              ; 03FC4
loc_03FCA:
    move.w  d0,(a1,d1.w)                                ; 03FCA
    lsr.w   #$1,d1                                      ; 03FCE
    lea.l   $f040.w,a0                                  ; 03FD0
    addq.b  #$1,(a0,d1.w)                               ; 03FD4
    cmp.b   $f001.w,d1                                  ; 03FD8
    beq.b   loc_03FE0                                   ; 03FDC
    rts                                                 ; 03FDE
loc_03FE0:
    lea.l   $1(a0,d1.w),a0                              ; 03FE0
    move.w  d1,d0                                       ; 03FE4
    move.w  #$3e,d1                                     ; 03FE6
    bra.b   loc_03FF2                                   ; 03FEA
loc_03FEC:
    addq.w  #$1,d0                                      ; 03FEC
    tst.b   (a0)+                                       ; 03FEE
    beq.b   loc_04008                                   ; 03FF0
loc_03FF2:
    dc.w    $B07C,$003E                                 ; 03FF2 cmp.w #$3e, d0
    dbeq    d1,loc_03FEC                                ; 03FF6
    bne.b   loc_04006                                   ; 03FFA
    lea.l   $f040.w,a0                                  ; 03FFC
loc_04000:
    moveq   #-$1,d0                                     ; 04000
    dbra    d1,loc_03FEC                                ; 04002
loc_04006:
    moveq   #-$1,d0                                     ; 04006
loc_04008:
    move.b  d0,$f001.w                                  ; 04008
    rts                                                 ; 0400C

* Libera a linha de paleta do objeto.
libera_paleta:
    lea.l   $f040.w,a0                                  ; 0400E
    moveq   #$0,d0                                      ; 04012
    move.b  $a(a6),d0                                   ; 04014
    subq.b  #$1,(a0,d0.w)                               ; 04018
    bne.b   loc_04024                                   ; 0401C
    tst.b   $f001.w                                     ; 0401E
    bmi.b   loc_04026                                   ; 04022
loc_04024:
    rts                                                 ; 04024
loc_04026:
    move.b  d0,$f001.w                                  ; 04026
    rts                                                 ; 0402A
loc_0402C:
    moveq   #$0,d0                                      ; 0402C
    move.w  #$2700,sr                                   ; 0402E
    move.b  $f006.w,d0                                  ; 04032
    movea.l $f002.w,a0                                  ; 04036
    move.w  #$2300,sr                                   ; 0403A
    cmpi.b  #$3f,d0                                     ; 0403E
    bcc.b   loc_0408C                                   ; 04042
    lsl.w   #$3,d0                                      ; 04044
    lea.l   (a0,d0.w),a0                                ; 04046
    cmpa.l  #$fffff400,a0                               ; 0404A
    bcs.b   loc_04058                                   ; 04050
    suba.l  #$200,a0                                    ; 04052
loc_04058:
    moveq   #$0,d0                                      ; 04058
    move.b  $a(a6),d0                                   ; 0405A
    lsl.w   #$5,d0                                      ; 0405E
    lea.l   $140800.l,a1                                ; 04060
    lea.l   $2(a1,d0.w),a1                              ; 04066
    move.l  a1,(a0)+                                    ; 0406A
    moveq   #$0,d0                                      ; 0406C
    move.b  $b(a6),d0                                   ; 0406E paleta
    move.w  d0,d1                                       ; 04072
    lsl.w   #$3,d0                                      ; 04074
    sub.w   d1,d0                                       ; 04076
    lsl.w   #$2,d0                                      ; 04078
    lea.l   loc_37E04.l,a1                              ; 0407A
    lea.l   (a1,d0.w),a1                                ; 04080
    move.l  a1,(a0)                                     ; 04084
    lea.l   $f006.w,a0                                  ; 04086
    addq.b  #$1,(a0)                                    ; 0408A
loc_0408C:
    rts                                                 ; 0408C
    movea.l $f002.w,a2                                  ; 0408E
    lea.l   $f006.w,a3                                  ; 04092
    tst.b   (a3)                                        ; 04096
    beq.b   loc_040C2                                   ; 04098
loc_0409A:
    movea.l (a2)+,a1                                    ; 0409A
    movea.l (a2)+,a0                                    ; 0409C
    move.l  (a0)+,(a1)+                                 ; 0409E
    move.l  (a0)+,(a1)+                                 ; 040A0
    move.l  (a0)+,(a1)+                                 ; 040A2
    move.l  (a0)+,(a1)+                                 ; 040A4
    move.l  (a0)+,(a1)+                                 ; 040A6
    move.l  (a0)+,(a1)+                                 ; 040A8
    move.l  (a0),(a1)                                   ; 040AA
    cmpa.l  #$fffff400,a2                               ; 040AC
    bcs.b   loc_040BA                                   ; 040B2
    suba.l  #$200,a2                                    ; 040B4
loc_040BA:
    subq.b  #$1,(a3)                                    ; 040BA
    bne.b   loc_0409A                                   ; 040BC
    move.l  a2,$f002.w                                  ; 040BE
loc_040C2:
    rts                                                 ; 040C2
