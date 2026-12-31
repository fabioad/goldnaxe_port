* Golden Axe (Sega System 16B): Placar, creditos, textos fixos e chave de protecao
* $06A58 a $07109

sub_06A58:
    lea.l   $ff00.w,a6                                  ; 06A58
    addq.w  #$1,$1a(a6)                                 ; 06A5C
    bsr.w   sub_06B56                                   ; 06A60
    move.w  $10(a4),d0                                  ; 06A64
    mulu.w  #$3c,d0                                     ; 06A68
    add.l   d0,$1e(a6)                                  ; 06A6C
    cmp.l   $22(a6),d0                                  ; 06A70 estado
    bcs.b   loc_06A7A                                   ; 06A74
    move.l  d0,$22(a6)                                  ; 06A76 estado
loc_06A7A:
    lea.l   loc_06F0E(pc),a0                            ; 06A7A
    lea.l   $26(a6),a1                                  ; 06A7E temporizador
    moveq   #$8,d1                                      ; 06A82
loc_06A84:
    cmp.l   (a0)+,d0                                    ; 06A84
    bcs.b   loc_06A8E                                   ; 06A86
    addq.w  #$2,a1                                      ; 06A88
    dbra    d1,loc_06A84                                ; 06A8A
loc_06A8E:
    addq.w  #$1,(a1)                                    ; 06A8E
    bsr.w   sub_06B30                                   ; 06A90
    move.w  d0,$e(a6)                                   ; 06A94
    bra.b   loc_06ADE                                   ; 06A98

sub_06A9A:
    bne.b   loc_06ABA                                   ; 06A9A
    tst.w   d0                                          ; 06A9C
    bne.b   loc_06AB4                                   ; 06A9E
    lea.l   $10(a6),a0                                  ; 06AA0 x
    moveq   #$0,d2                                      ; 06AA4
    move.w  #$1b,d1                                     ; 06AA6
loc_06AAA:
    or.l    (a0)+,d2                                    ; 06AAA
    dbra    d1,loc_06AAA                                ; 06AAC
    tst.l   d2                                          ; 06AB0
    beq.b   loc_06ABA                                   ; 06AB2
loc_06AB4:
    move.w  #$1,ccr                                     ; 06AB4
    rts                                                 ; 06AB8
loc_06ABA:
    move.w  #$0,ccr                                     ; 06ABA
    rts                                                 ; 06ABE

sub_06AC0:
    lea.l   $ff00.w,a5                                  ; 06AC0
    lea.l   $ff80.w,a6                                  ; 06AC4
    bsr.b   sub_06B30                                   ; 06AC8
    bsr.b   sub_06A9A                                   ; 06ACA
    bcs.b   loc_06AEC                                   ; 06ACC
    lea.l   $ff00.w,a6                                  ; 06ACE
    lea.l   $ff80.w,a5                                  ; 06AD2
    bsr.b   sub_06B30                                   ; 06AD6
    bsr.b   sub_06A9A                                   ; 06AD8
    bcs.b   loc_06AEC                                   ; 06ADA
    bra.b   sub_06AF8                                   ; 06ADC
loc_06ADE:
    lea.l   $ff00.w,a6                                  ; 06ADE
    lea.l   $ff80.w,a5                                  ; 06AE2
    move.l  $ff80.w,$0.w(a6)                            ; 06AE6 flags
loc_06AEC:
    move.w  #$1f,d0                                     ; 06AEC
loc_06AF0:
    move.l  (a6)+,(a5)+                                 ; 06AF0
    dbra    d0,loc_06AF0                                ; 06AF2
    rts                                                 ; 06AF6

sub_06AF8:
    clr.b   $ec00.w                                     ; 06AF8
    lea.l   $fc00.w,a0                                  ; 06AFC
    moveq   #$0,d0                                      ; 06B00
    move.w  #$7f,d1                                     ; 06B02
loc_06B06:
    move.l  d0,(a0)+                                    ; 06B06
    dbra    d1,loc_06B06                                ; 06B08
    lea.l   $ff00.w,a6                                  ; 06B0C
    movea.l a6,a0                                       ; 06B10
    moveq   #$0,d0                                      ; 06B12
    move.w  #$1f,d1                                     ; 06B14
loc_06B18:
    move.l  d0,(a0)+                                    ; 06B18
    dbra    d1,loc_06B18                                ; 06B1A
    move.l  d0,$ff80.w                                  ; 06B1E
    move.w  #$ffff,$3a(a6)                              ; 06B22
    bsr.b   sub_06B30                                   ; 06B28
    move.w  d0,$e(a6)                                   ; 06B2A
    bra.b   loc_06ADE                                   ; 06B2E

sub_06B30:
    lea.l   $10(a6),a0                                  ; 06B30 x
    bsr.b   sub_06B3C                                   ; 06B34
    cmp.w   $e(a6),d0                                   ; 06B36
    rts                                                 ; 06B3A

sub_06B3C:
    moveq   #$0,d0                                      ; 06B3C
    move.w  #$37,d1                                     ; 06B3E
loc_06B42:
    move.w  (a0)+,d3                                    ; 06B42
    eor.w   d3,d0                                       ; 06B44
    lsr.w   #$1,d0                                      ; 06B46
    bcc.w   loc_06B50                                   ; 06B48
    eori.w  #$8810,d0                                   ; 06B4C
loc_06B50:
    dbra    d1,loc_06B42                                ; 06B50
    rts                                                 ; 06B54

sub_06B56:
    lea.l   $fc00.w,a0                                  ; 06B56
    lea.l   $ff3c.w,a1                                  ; 06B5A
    moveq   #$8,d0                                      ; 06B5E
loc_06B60:
    move.w  (a0)+,(a1)+                                 ; 06B60
    dbra    d0,loc_06B60                                ; 06B62
    rts                                                 ; 06B66
    bsr.w   sub_06EC8                                   ; 06B68
    bsr.w   sub_06ED6                                   ; 06B6C
    move.w  #$ffff,$200004.l                            ; 06B70
    move.w  #$888,$140000.l                             ; 06B78
    move.w  #$fff,$140002.l                             ; 06B80
    move.w  #$888,$140004.l                             ; 06B88
    move.w  #$0,$140006.l                               ; 06B90
    move.w  #$888,$140010.l                             ; 06B98
    move.w  #$ff0,$140012.l                             ; 06BA0
    move.w  #$888,$140014.l                             ; 06BA8
    move.w  #$0,$140016.l                               ; 06BB0
    move.w  #$888,$140020.l                             ; 06BB8
    move.w  #$ff,$140022.l                              ; 06BC0
    move.w  #$888,$140024.l                             ; 06BC8
    move.w  #$0,$140026.l                               ; 06BD0
    lea.l   $ff00.w,a6                                  ; 06BD8
    bsr.w   sub_06E88                                   ; 06BDC
    move.b  #$ff,$c(a6)                                 ; 06BE0 direcao(b7)/costas(b4)
    move.l  $ff80.w,$0.w(a6)                            ; 06BE6 flags
loc_06BEC:
    bsr.w   sub_06E9C                                   ; 06BEC
    lea.l   loc_06F32(pc),a1                            ; 06BF0
    bsr.w   sub_06E54                                   ; 06BF4
    bsr.w   sub_06C5A                                   ; 06BF8
loc_06BFC:
    bsr.w   sub_06C26                                   ; 06BFC
    beq.b   loc_06BFC                                   ; 06C00
    andi.b  #$4,d1                                      ; 06C02
    bne.b   loc_06C24                                   ; 06C06
    bsr.w   sub_06E9C                                   ; 06C08
    lea.l   loc_07032(pc),a1                            ; 06C0C
    bsr.w   sub_06E54                                   ; 06C10
    bsr.w   sub_06C46                                   ; 06C14
loc_06C18:
    bsr.w   sub_06C26                                   ; 06C18
    beq.b   loc_06C18                                   ; 06C1C
    andi.b  #$4,d1                                      ; 06C1E
    beq.b   loc_06BEC                                   ; 06C22
loc_06C24:
    rts                                                 ; 06C24

sub_06C26:
    stop    #$2300                                      ; 06C26
    move.b  $c(a6),d1                                   ; 06C2A direcao(b7)/costas(b4)
    move.b  d1,$d(a6)                                   ; 06C2E
    move.b  $c41001.l,d0                                ; 06C32
    move.b  d0,$c(a6)                                   ; 06C38 direcao(b7)/costas(b4)
    not.b   d1                                          ; 06C3C
    and.b   d0,d1                                       ; 06C3E
    andi.b  #$34,d1                                     ; 06C40
    rts                                                 ; 06C44

sub_06C46:
    lea.l   $11035e.l,a0                                ; 06C46
    lea.l   $26(a6),a5                                  ; 06C4C temporizador
    move.w  #$9,d7                                      ; 06C50
    bsr.w   sub_06CD4                                   ; 06C54
    rts                                                 ; 06C58

sub_06C5A:
    move.w  $14(a6),d0                                  ; 06C5A z
    add.w   $16(a6),d0                                  ; 06C5E
    add.w   $1c(a6),d0                                  ; 06C62
    move.w  d0,$18(a6)                                  ; 06C66 y
    move.l  $1e(a6),d0                                  ; 06C6A
    move.w  $1a(a6),d1                                  ; 06C6E
    bsr.w   sub_06E24                                   ; 06C72
    move.l  d0,$4(a6)                                   ; 06C76
    lea.l   $11025e.l,a0                                ; 06C7A
    lea.l   $10(a6),a5                                  ; 06C80 x
    moveq   #$5,d7                                      ; 06C84
    bsr.b   sub_06CC8                                   ; 06C86
    lea.l   $110852.l,a0                                ; 06C88
    move.l  $0.w(a6),d0                                 ; 06C8E flags
    bsr.b   sub_06CA4                                   ; 06C92
    move.l  $1e(a6),d0                                  ; 06C94
    bsr.b   sub_06CA4                                   ; 06C98
    move.l  $22(a6),d0                                  ; 06C9A estado
    bsr.b   sub_06CA4                                   ; 06C9E
    move.l  $4(a6),d0                                   ; 06CA0

sub_06CA4:
    movea.l a0,a1                                       ; 06CA4
    bsr.w   sub_06CF0                                   ; 06CA6
    movea.l a1,a0                                       ; 06CAA
    bsr.w   sub_06E7C                                   ; 06CAC
    bra.w   sub_06E7C                                   ; 06CB0

sub_06CB4:
    bsr.b   sub_06CDC                                   ; 06CB4
    bsr.w   sub_06E7C                                   ; 06CB6
    bsr.w   sub_06E7C                                   ; 06CBA
    bsr.w   sub_06E7C                                   ; 06CBE
    dbra    d7,sub_06CB4                                ; 06CC2
    rts                                                 ; 06CC6

sub_06CC8:
    bsr.b   sub_06CDC                                   ; 06CC8
    bsr.w   sub_06E7C                                   ; 06CCA
    dbra    d7,sub_06CC8                                ; 06CCE
    rts                                                 ; 06CD2

sub_06CD4:
    bsr.b   sub_06CDC                                   ; 06CD4
    dbra    d7,sub_06CD4                                ; 06CD6
    rts                                                 ; 06CDA

sub_06CDC:
    move.w  (a5)+,d1                                    ; 06CDC
    bsr.w   sub_06DA0                                   ; 06CDE
    move.l  d1,d0                                       ; 06CE2
    movea.l a0,a1                                       ; 06CE4
    bsr.w   sub_06D68                                   ; 06CE6
    movea.l a1,a0                                       ; 06CEA
    bra.w   sub_06E7C                                   ; 06CEC

sub_06CF0:
    move.w  d0,d1                                       ; 06CF0
    andi.l  #$f,d1                                      ; 06CF2
    lsr.l   #$4,d0                                      ; 06CF8
    divu.w  #$34bc,d0                                   ; 06CFA
    move.w  d0,d4                                       ; 06CFE
    clr.w   d0                                          ; 06D00
    swap    d0                                          ; 06D02
    lsl.l   #$4,d0                                      ; 06D04
    add.l   d1,d0                                       ; 06D06
    divu.w  #$e10,d0                                    ; 06D08
    move.w  d0,d5                                       ; 06D0C
    clr.w   d0                                          ; 06D0E
    swap    d0                                          ; 06D10
    divu.w  #$3c,d0                                     ; 06D12
    move.w  d0,d6                                       ; 06D16
    swap    d0                                          ; 06D18
    move.w  d0,d7                                       ; 06D1A
    move.w  d4,d1                                       ; 06D1C
    bsr.w   sub_06DA0                                   ; 06D1E
    move.l  d1,d4                                       ; 06D22
    move.w  d5,d1                                       ; 06D24
    bsr.w   sub_06DA0                                   ; 06D26
    move.l  d1,d5                                       ; 06D2A
    move.w  d6,d1                                       ; 06D2C
    bsr.w   sub_06DA0                                   ; 06D2E
    move.l  d1,d6                                       ; 06D32
    move.w  d7,d1                                       ; 06D34
    bsr.w   sub_06DA0                                   ; 06D36
    move.l  d1,d7                                       ; 06D3A
    move.l  d4,d0                                       ; 06D3C
    bsr.w   sub_06D68                                   ; 06D3E
    bsr.w   sub_06E74                                   ; 06D42
    move.w  d5,d0                                       ; 06D46
    bsr.b   sub_06D4C                                   ; 06D48
    move.w  d6,d0                                       ; 06D4A

sub_06D4C:
    ror.w   #$4,d0                                      ; 06D4C
    bsr.b   sub_06D58                                   ; 06D4E
    rol.w   #$4,d0                                      ; 06D50
    bsr.b   sub_06D58                                   ; 06D52
    bra.w   sub_06E74                                   ; 06D54

sub_06D58:
    move.w  d0,d1                                       ; 06D58
    andi.w  #$f,d1                                      ; 06D5A
    addi.w  #$9230,d1                                   ; 06D5E
    move.w  d1,(a0)                                     ; 06D62
    bra.w   sub_06E74                                   ; 06D64

sub_06D68:
    moveq   #$7,d2                                      ; 06D68
loc_06D6A:
    rol.l   #$4,d0                                      ; 06D6A
    move.w  d0,d1                                       ; 06D6C
    andi.w  #$f,d1                                      ; 06D6E
    bne.b   loc_06D90                                   ; 06D72
    bsr.w   sub_06E74                                   ; 06D74
    dbra    d2,loc_06D6A                                ; 06D78
    bsr.w   sub_06E78                                   ; 06D7C
    move.w  #$9230,(a0)                                 ; 06D80
    bra.w   sub_06E74                                   ; 06D84
loc_06D88:
    rol.l   #$4,d0                                      ; 06D88
    move.w  d0,d1                                       ; 06D8A
    andi.w  #$f,d1                                      ; 06D8C
loc_06D90:
    addi.w  #$9230,d1                                   ; 06D90
    move.w  d1,(a0)                                     ; 06D94
    bsr.w   sub_06E74                                   ; 06D96
    dbra    d2,loc_06D88                                ; 06D9A
    rts                                                 ; 06D9E

sub_06DA0:
    moveq   #$0,d0                                      ; 06DA0
    move.w  d1,d0                                       ; 06DA2
    moveq   #$0,d1                                      ; 06DA4
    move.w  #$4,d2                                      ; 06DA6
    move.l  #$2710,d3                                   ; 06DAA
loc_06DB0:
    divu.w  d3,d0                                       ; 06DB0
    lsl.l   #$4,d1                                      ; 06DB2
    add.w   d0,d1                                       ; 06DB4
    clr.w   d0                                          ; 06DB6
    swap    d0                                          ; 06DB8
    divu.w  #$a,d3                                      ; 06DBA
    dbra    d2,loc_06DB0                                ; 06DBE
    rts                                                 ; 06DC2
    moveq   #$1,d1                                      ; 06DC4
    moveq   #$0,d6                                      ; 06DC6
    moveq   #$7,d7                                      ; 06DC8
loc_06DCA:
    move.w  d0,d2                                       ; 06DCA
    ror.l   #$4,d0                                      ; 06DCC
    andi.w  #$f,d2                                      ; 06DCE
    bsr.w   sub_06E0C                                   ; 06DD2
    add.l   d4,d6                                       ; 06DD6
    moveq   #$a,d2                                      ; 06DD8
    bsr.w   sub_06E0C                                   ; 06DDA
    move.l  d4,d1                                       ; 06DDE
    dbra    d7,loc_06DCA                                ; 06DE0
    rts                                                 ; 06DE4
    move.l  #$989680,d1                                 ; 06DE6
    moveq   #$0,d6                                      ; 06DEC
    moveq   #$7,d5                                      ; 06DEE
loc_06DF0:
    bsr.w   sub_06E3E                                   ; 06DF0
    rol.l   #$4,d6                                      ; 06DF4
    add.l   d0,d6                                       ; 06DF6
    move.l  d2,d4                                       ; 06DF8
    move.l  d1,d0                                       ; 06DFA
    moveq   #$a,d1                                      ; 06DFC
    bsr.w   sub_06E3E                                   ; 06DFE
    move.l  d0,d1                                       ; 06E02
    move.l  d4,d0                                       ; 06E04
    dbra    d5,loc_06DF0                                ; 06E06
    rts                                                 ; 06E0A

sub_06E0C:
    move.w  d1,d4                                       ; 06E0C
    mulu.w  d2,d4                                       ; 06E0E
    move.l  d4,d5                                       ; 06E10
    move.l  d1,d4                                       ; 06E12
    swap    d4                                          ; 06E14
    mulu.w  d2,d4                                       ; 06E16
    moveq   #$0,d3                                      ; 06E18
    swap    d4                                          ; 06E1A
    move.w  d4,d3                                       ; 06E1C
    clr.w   d4                                          ; 06E1E
    add.l   d5,d4                                       ; 06E20
    rts                                                 ; 06E22

sub_06E24:
    tst.w   d1                                          ; 06E24
    beq.b   loc_06E3C                                   ; 06E26
    move.w  d0,d2                                       ; 06E28
    clr.w   d0                                          ; 06E2A
    swap    d0                                          ; 06E2C
    divu.w  d1,d0                                       ; 06E2E
    move.w  d0,d3                                       ; 06E30
    move.w  d2,d0                                       ; 06E32
    divu.w  d1,d0                                       ; 06E34
    swap    d0                                          ; 06E36
    move.w  d3,d0                                       ; 06E38
    swap    d0                                          ; 06E3A
loc_06E3C:
    rts                                                 ; 06E3C

sub_06E3E:
    moveq   #$0,d2                                      ; 06E3E
    moveq   #$1f,d3                                     ; 06E40
loc_06E42:
    add.l   d0,d0                                       ; 06E42
    addx.l  d2,d2                                       ; 06E44
    cmp.l   d1,d2                                       ; 06E46
    bcs.b   loc_06E4E                                   ; 06E48
    sub.l   d1,d2                                       ; 06E4A
    addq.w  #$1,d0                                      ; 06E4C
loc_06E4E:
    dbra    d3,loc_06E42                                ; 06E4E
    rts                                                 ; 06E52

sub_06E54:
    lea.l   $110141.l,a0                                ; 06E54
loc_06E5A:
    movea.l a0,a2                                       ; 06E5A
loc_06E5C:
    move.b  (a1)+,d0                                    ; 06E5C
    beq.b   loc_06E6C                                   ; 06E5E
    dc.w    $0C00,$FFFF                                 ; 06E60 cmpi.b #$ff, d0
    beq.b   loc_06E72                                   ; 06E64
    move.b  d0,(a0)                                     ; 06E66
    bsr.b   sub_06E74                                   ; 06E68
    bra.b   loc_06E5C                                   ; 06E6A
loc_06E6C:
    movea.l a2,a0                                       ; 06E6C
    bsr.b   sub_06E7C                                   ; 06E6E
    bra.b   loc_06E5A                                   ; 06E70
loc_06E72:
    rts                                                 ; 06E72

sub_06E74:
    addq.w  #$2,a0                                      ; 06E74
    rts                                                 ; 06E76

sub_06E78:
    subq.w  #$2,a0                                      ; 06E78
    rts                                                 ; 06E7A

sub_06E7C:
    adda.w  #$80,a0                                     ; 06E7C
    rts                                                 ; 06E80
    suba.w  #$80,a0                                     ; 06E82
    rts                                                 ; 06E86

sub_06E88:
    lea.l   $110cc0.l,a0                                ; 06E88
    move.w  #$9200,d0                                   ; 06E8E
    move.w  #$17,d1                                     ; 06E92
    move.w  #$1,d2                                      ; 06E96
    bra.b   loc_06EAE                                   ; 06E9A

sub_06E9C:
    lea.l   $110140.l,a0                                ; 06E9C
    move.w  #$9000,d0                                   ; 06EA2
    move.w  #$17,d1                                     ; 06EA6
    move.w  #$16,d2                                     ; 06EAA
loc_06EAE:
    movea.l a0,a1                                       ; 06EAE
    move.w  d1,d3                                       ; 06EB0
loc_06EB2:
    move.w  d0,(a0)                                     ; 06EB2
    bsr.w   sub_06E74                                   ; 06EB4
    dbra    d3,loc_06EB2                                ; 06EB8
    movea.l a1,a0                                       ; 06EBC
    bsr.w   sub_06E7C                                   ; 06EBE
    dbra    d2,loc_06EAE                                ; 06EC2
    rts                                                 ; 06EC6

sub_06EC8:
    lea.l   $110000.l,a0                                ; 06EC8
    moveq   #$0,d0                                      ; 06ECE
    move.w  #$3ff,d1                                    ; 06ED0
    bra.b   loc_06EE2                                   ; 06ED4

sub_06ED6:
    lea.l   $100000.l,a0                                ; 06ED6
    moveq   #$0,d0                                      ; 06EDC
    move.w  #$3fff,d1                                   ; 06EDE
loc_06EE2:
    move.l  d0,(a0)+                                    ; 06EE2
    dbra    d1,loc_06EE2                                ; 06EE4
    rts                                                 ; 06EE8
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 06EEA
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 06EFA
    dc.w    $4E71,$4E71                                 ; 06F0A
loc_06F0E:
    dc.w    $0000,$0E10,$0000,$1C20,$0000,$2328,$0000,$2A30; 06F0E
    dc.w    $0000,$3138,$0000,$3840,$0000,$3F48,$0000,$4650; 06F1E
    dc.w    $0000,$5460                                 ; 06F2E
loc_06F32:
    dc.b    '       BOOKKEEPING'                        ; 06F32
    dc.w    $0000                                       ; 06F44
    dc.b    'COIN CHUTE 1'                              ; 06F46
    dc.w    $0000                                       ; 06F52
    dc.b    'COIN CHUTE 2'                              ; 06F54
    dc.w    $0000                                       ; 06F60
    dc.b    'COIN CREDITS'                              ; 06F62
    dc.w    $0000                                       ; 06F6E
    dc.b    'SERVICE CREDITS'                           ; 06F70
    dc.b    $00                                         ; 06F7F
    dc.b    $00                                         ; 06F80
    dc.b    'TOTAL CREDITS'                             ; 06F81
    dc.w    $0000                                       ; 06F8E
    dc.b    'NUMBER OF GAMES'                           ; 06F90
    dc.b    $00                                         ; 06F9F
    dc.b    $00                                         ; 06FA0
    dc.b    'TOTAL TIME       H  M  S'                  ; 06FA1
    dc.b    $00                                         ; 06FB9
    dc.b    $00                                         ; 06FBA
    dc.b    'GAME TIME        H  M  S'                  ; 06FBB
    dc.b    $00                                         ; 06FD3
    dc.b    $00                                         ; 06FD4
    dc.b    'LONGEST TIME     H  M  S'                  ; 06FD5
    dc.b    $00                                         ; 06FED
    dc.b    $00                                         ; 06FEE
    dc.b    'AVERAGE TIME     H  M  S'                  ; 06FEF
    dc.b    $00                                         ; 07007
    dc.w    $0000                                       ; 07008
    dc.b    '   PUSH START BUTTON'                      ; 0700A
    dc.b    $00                                         ; 0701E
    dc.b    '      TO CONTINUE.'                        ; 0701F
    dc.b    $FF                                         ; 07031
loc_07032:
    dc.b    '       BOOKKEEPING'                        ; 07032
    dc.w    $0000                                       ; 07044
    dc.b    '       TIME REPORT'                        ; 07046
    dc.w    $0000,$2030,$2730,$3022,$2054,$4F20,$2031,$2730; 07058
    dc.w    $3022,$0020,$3127,$3030,$2220,$544F,$2020,$3227; 07068
    dc.w    $3030,$2200,$2032,$2730,$3022,$2054,$4F20,$2032; 07078
    dc.w    $2733,$3022,$0020,$3227,$3330,$2220,$544F,$2020; 07088
    dc.w    $3327,$3030,$2200,$2033,$2730,$3022,$2054,$4F20; 07098
    dc.w    $2033,$2733,$3022,$0020,$3327,$3330,$2220,$544F; 070A8
    dc.w    $2020,$3427,$3030,$2200,$2034,$2730,$3022,$2054; 070B8
    dc.w    $4F20,$2034,$2733,$3022,$0020,$3427,$3330,$2220; 070C8
    dc.w    $544F,$2020,$3527,$3030,$2200,$2035,$2730,$3022; 070D8
    dc.w    $2054,$4F20,$2036,$2730,$3022               ; 070E8
    dc.b    $00                                         ; 070F2
    dc.b    '  OVER     6'                              ; 070F3
    dc.b    $27                                         ; 070FF
    dc.w    $3030,$2200,$00FF,$4E71,$4E71               ; 07100
