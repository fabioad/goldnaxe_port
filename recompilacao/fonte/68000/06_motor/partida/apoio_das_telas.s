* Golden Axe (Sega System 16B): Apoio das telas: limpeza, registradores de pagina e textos
* $01B9C a $01FA9

sub_01B9C:
    addq.w  #$1,$ec2a.w                                 ; 01B9C contador_de_quadros
    addq.b  #$1,$ec2d.w                                 ; 01BA0
    cmpi.b  #$3c,$ec2d.w                                ; 01BA4
    bcs.b   loc_01BDE                                   ; 01BAA
    addq.b  #$1,$ec2c.w                                 ; 01BAC
    clr.b   $ec2d.w                                     ; 01BB0
    btst.b  #$6,$ec26.w                                 ; 01BB4
    bne.b   loc_01BDE                                   ; 01BBA
    tst.w   $eca6.w                                     ; 01BBC
    beq.b   loc_01BDE                                   ; 01BC0
    moveq   #$1,d0                                      ; 01BC2
    moveq   #$0,d1                                      ; 01BC4
    move.b  $eca6.w,d2                                  ; 01BC6
    move.b  $eca7.w,d3                                  ; 01BCA
    move.w  #$0,ccr                                     ; 01BCE
    sbcd    d0,d3                                       ; 01BD2
    sbcd    d1,d2                                       ; 01BD4
    move.b  d2,$eca6.w                                  ; 01BD6
    move.b  d3,$eca7.w                                  ; 01BDA
loc_01BDE:
    tst.b   $eca5.w                                     ; 01BDE
    beq.b   loc_01C18                                   ; 01BE2
    cmpi.w  #$60,$eca6.w                                ; 01BE4
    bcs.b   loc_01BF2                                   ; 01BEA
    clr.b   $eca5.w                                     ; 01BEC
    bra.b   loc_01C18                                   ; 01BF0
loc_01BF2:
    move.w  $ec2a.w,d0                                  ; 01BF2 contador_de_quadros
    andi.w  #$3,d0                                      ; 01BF6
    bne.b   loc_01C18                                   ; 01BFA
    moveq   #$1,d0                                      ; 01BFC
    moveq   #$0,d1                                      ; 01BFE
    move.b  $eca6.w,d2                                  ; 01C00
    move.b  $eca7.w,d3                                  ; 01C04
    move.w  #$0,ccr                                     ; 01C08
    abcd    d0,d3                                       ; 01C0C
    abcd    d1,d2                                       ; 01C0E
    move.b  d2,$eca6.w                                  ; 01C10
    move.b  d3,$eca7.w                                  ; 01C14
loc_01C18:
    rts                                                 ; 01C18

sub_01C1A:
    lea.l   $e000.w,a0                                  ; 01C1A jogador1
    moveq   #$0,d0                                      ; 01C1E
    move.w  #$3f,d1                                     ; 01C20
    move.b  $e018.w,d2                                  ; 01C24 frascos_p1
    move.b  $e098.w,d3                                  ; 01C28 frascos_p2
loc_01C2C:
    move.l  d0,(a0)+                                    ; 01C2C
    dbra    d1,loc_01C2C                                ; 01C2E
    move.b  d2,$e018.w                                  ; 01C32 frascos_p1
    move.b  d3,$e098.w                                  ; 01C36 frascos_p2
    move.l  #$1100b4,$e008.w                            ; 01C3A
    move.l  #$1100ec,$e088.w                            ; 01C42
    rts                                                 ; 01C4A

sub_01C4C:
    moveq   #$0,d0                                      ; 01C4C
    moveq   #$0,d1                                      ; 01C4E
    moveq   #$2,d2                                      ; 01C50
    lea.l   $c000.w,a0                                  ; 01C52 objetos
    moveq   #$3f,d3                                     ; 01C56
loc_01C58:
    moveq   #$1f,d4                                     ; 01C58
    bsr.b   sub_01C88                                   ; 01C5A
    move.b  d1,-$78(a0)                                 ; 01C5C
    move.b  #$3,-$73(a0)                                ; 01C60
    move.b  d2,-$77(a0)                                 ; 01C66
    addq.w  #$1,d1                                      ; 01C6A
    dbra    d3,loc_01C58                                ; 01C6C
    lea.l   $e100.w,a0                                  ; 01C70 objetos_pequenos
    moveq   #$0,d1                                      ; 01C74
    moveq   #$f,d3                                      ; 01C76
loc_01C78:
    moveq   #$f,d4                                      ; 01C78
    bsr.b   sub_01C88                                   ; 01C7A
    move.b  d1,-$78(a0)                                 ; 01C7C
    addq.w  #$1,d1                                      ; 01C80
    dbra    d3,loc_01C78                                ; 01C82
    rts                                                 ; 01C86

sub_01C88:
    move.l  d0,(a0)+                                    ; 01C88
    dbra    d4,sub_01C88                                ; 01C8A
    rts                                                 ; 01C8E

sub_01C90:
    moveq   #$0,d0                                      ; 01C90
    move.b  d0,$e01e.w                                  ; 01C92
    move.b  d0,$e020.w                                  ; 01C96
    move.b  d0,$e01f.w                                  ; 01C9A
    move.b  d0,$e02a.w                                  ; 01C9E
    move.b  d0,$e02b.w                                  ; 01CA2
    move.b  d0,$e02c.w                                  ; 01CA6
    move.b  d0,$e02d.w                                  ; 01CAA
    move.b  d0,$e09e.w                                  ; 01CAE
    move.b  d0,$e0a0.w                                  ; 01CB2
    move.b  d0,$e09f.w                                  ; 01CB6
    move.b  d0,$e0aa.w                                  ; 01CBA
    move.b  d0,$e0ab.w                                  ; 01CBE
    move.b  d0,$e0ac.w                                  ; 01CC2
    move.b  d0,$e0ad.w                                  ; 01CC6
    rts                                                 ; 01CCA

sub_01CCC:
    move.b  $e01e.w,$e020.w                             ; 01CCC
    move.b  $e09e.w,$e0a0.w                             ; 01CD2
    move.b  $e01f.w,$e01e.w                             ; 01CD8
    move.b  $e09f.w,$e09e.w                             ; 01CDE
    move.b  $ecd0.w,d0                                  ; 01CE4
    move.b  $ecd1.w,d1                                  ; 01CE8
    btst.b  #$0,$ec26.w                                 ; 01CEC
    beq.w   loc_01D3E                                   ; 01CF2
    cmpi.b  #$2,$eccd.w                                 ; 01CF6 numero_da_demo
    bcs.b   loc_01D16                                   ; 01CFC
    move.b  #$40,d0                                     ; 01CFE
    moveq   #$0,d1                                      ; 01D02
    cmpi.w  #$3c,$ec2a.w                                ; 01D04 contador_de_quadros
    bcs.w   loc_01D42                                   ; 01D0A
    move.b  #$1,d0                                      ; 01D0E
    bra.w   loc_01D42                                   ; 01D12
loc_01D16:
    lea.l   loc_54000.l,a0                              ; 01D16
    tst.b   $eccd.w                                     ; 01D1C numero_da_demo
    beq.b   loc_01D26                                   ; 01D20
    adda.w  #$1000,a0                                   ; 01D22
loc_01D26:
    move.w  $ec2a.w,d2                                  ; 01D26 contador_de_quadros
    add.w   d2,d2                                       ; 01D2A
    adda.w  d2,a0                                       ; 01D2C
    tst.b   $eca4.w                                     ; 01D2E
    beq.b   loc_01D3A                                   ; 01D32
    move.b  d0,(a0)+                                    ; 01D34
    move.b  d1,(a0)+                                    ; 01D36
    bra.b   loc_01D3E                                   ; 01D38
loc_01D3A:
    move.b  (a0)+,d0                                    ; 01D3A
    move.b  (a0)+,d1                                    ; 01D3C
loc_01D3E:
    not.b   d0                                          ; 01D3E
    not.b   d1                                          ; 01D40
loc_01D42:
    btst.b  #$6,$ec26.w                                 ; 01D42
    beq.b   loc_01D8E                                   ; 01D48
    moveq   #$0,d0                                      ; 01D4A
    moveq   #$0,d1                                      ; 01D4C
    cmpi.w  #$5a,$ec2a.w                                ; 01D4E contador_de_quadros
    bcs.b   loc_01D8E                                   ; 01D54
    cmpi.w  #$b4,$ec2a.w                                ; 01D56 contador_de_quadros
    beq.b   loc_01D7E                                   ; 01D5C
    bcc.b   loc_01D8E                                   ; 01D5E
    move.w  #$40,d0                                     ; 01D60
    move.w  #$40,d1                                     ; 01D64
    cmpi.w  #$96,$ec2a.w                                ; 01D68 contador_de_quadros
    bne.b   loc_01D8E                                   ; 01D6E
    move.b  #$1,$e02d.w                                 ; 01D70
    move.b  #$1,$e0ad.w                                 ; 01D76
    bra.b   loc_01D8E                                   ; 01D7C
loc_01D7E:
    clr.b   $e02d.w                                     ; 01D7E
    clr.b   $e0ad.w                                     ; 01D82
    move.w  #$60,d0                                     ; 01D86
    move.w  #$60,d1                                     ; 01D8A
loc_01D8E:
    tst.b   $eccc.w                                     ; 01D8E
    beq.b   loc_01D98                                   ; 01D92
    moveq   #$0,d0                                      ; 01D94
    moveq   #$0,d1                                      ; 01D96
loc_01D98:
    tst.b   $eccb.w                                     ; 01D98
    beq.b   loc_01DC6                                   ; 01D9C
    moveq   #$0,d0                                      ; 01D9E
    moveq   #$0,d1                                      ; 01DA0
    tst.b   $eccb.w                                     ; 01DA2
    bpl.b   loc_01DC6                                   ; 01DA6
    move.w  #$a0,d0                                     ; 01DA8
    move.w  #$60,d1                                     ; 01DAC
    cmpi.b  #$10,$ecca.w                                ; 01DB0
    bne.b   loc_01DC6                                   ; 01DB6
    move.b  #$10,$eccb.w                                ; 01DB8
    move.w  #$50,d0                                     ; 01DBE
    move.w  #$90,d1                                     ; 01DC2
loc_01DC6:
    move.b  d0,$e01f.w                                  ; 01DC6
    move.b  d1,$e09f.w                                  ; 01DCA
    andi.b  #$6,d0                                      ; 01DCE
    cmpi.b  #$6,d0                                      ; 01DD2
    bne.b   loc_01DDC                                   ; 01DD6
    or.b    d0,$e01e.w                                  ; 01DD8
loc_01DDC:
    andi.b  #$6,d1                                      ; 01DDC
    cmpi.b  #$6,d1                                      ; 01DE0
    bne.b   loc_01DEA                                   ; 01DE4
    or.b    d1,$e09e.w                                  ; 01DE6
loc_01DEA:
    move.l  a0,-(a7)                                    ; 01DEA
    lea.l   $e000.w,a0                                  ; 01DEC jogador1
    bsr.b   sub_01DFC                                   ; 01DF0
    lea.l   $e080.w,a0                                  ; 01DF2 jogador2
    bsr.b   sub_01DFC                                   ; 01DF6
    movea.l (a7)+,a0                                    ; 01DF8
    rts                                                 ; 01DFA

sub_01DFC:
    btst.b  #$6,$ec26.w                                 ; 01DFC
    bne.b   loc_01E5A                                   ; 01E02
    move.b  $1e(a0),d0                                  ; 01E04
    andi.b  #$f0,d0                                     ; 01E08
    clr.b   $2d(a0)                                     ; 01E0C
    addq.b  #$1,$2c(a0)                                 ; 01E10
    cmpi.b  #$1,$2a(a0)                                 ; 01E14
    beq.b   loc_01E3A                                   ; 01E1A
    bcc.b   loc_01E5C                                   ; 01E1C
    move.b  $20(a0),d2                                  ; 01E1E
    andi.b  #$f0,d2                                     ; 01E22
    bne.b   loc_01E5A                                   ; 01E26
    cmpi.b  #$80,d0                                     ; 01E28
    beq.b   loc_01E34                                   ; 01E2C
    cmpi.b  #$40,d0                                     ; 01E2E
    bne.b   loc_01E5A                                   ; 01E32
loc_01E34:
    move.b  d0,$2b(a0)                                  ; 01E34
    bra.b   loc_01E52                                   ; 01E38
loc_01E3A:
    tst.b   d0                                          ; 01E3A
    beq.b   loc_01E52                                   ; 01E3C
    cmp.b   $2b(a0),d0                                  ; 01E3E
    bne.b   loc_01E4C                                   ; 01E42
    cmpi.b  #$f,$2c(a0)                                 ; 01E44
    bcs.b   loc_01E5A                                   ; 01E4A
loc_01E4C:
    clr.b   $2a(a0)                                     ; 01E4C
    rts                                                 ; 01E50
loc_01E52:
    addq.b  #$1,$2a(a0)                                 ; 01E52
    clr.b   $2c(a0)                                     ; 01E56
loc_01E5A:
    rts                                                 ; 01E5A
loc_01E5C:
    cmp.b   $2b(a0),d0                                  ; 01E5C
    bne.b   loc_01E6E                                   ; 01E60
    clr.b   $2a(a0)                                     ; 01E62
    move.b  #$1,$2d(a0)                                 ; 01E66
    rts                                                 ; 01E6C
loc_01E6E:
    tst.b   d0                                          ; 01E6E
    bne.b   loc_01E4C                                   ; 01E70
    cmpi.b  #$f,$2c(a0)                                 ; 01E72
    bcc.b   loc_01E4C                                   ; 01E78
    rts                                                 ; 01E7A

sub_01E7C:
    lea.l   $110000.l,a1                                ; 01E7C
    adda.w  $ec22.w,a1                                  ; 01E82
    btst.b  #$0,$ec20.w                                 ; 01E86
    beq.b   loc_01F02                                   ; 01E8C
    tst.b   $ec1a.w                                     ; 01E8E
    beq.b   loc_01EC6                                   ; 01E92
    move.b  $ec1b.w,d0                                  ; 01E94
    not.b   d0                                          ; 01E98
    andi.b  #$1,d0                                      ; 01E9A
    beq.b   loc_01EBC                                   ; 01E9E
    btst.b  #$1,$ec20.w                                 ; 01EA0
    beq.b   loc_01EF4                                   ; 01EA6
    cmpi.b  #$1,$ec00.w                                 ; 01EA8
    blt.b   loc_01ED8                                   ; 01EAE
    beq.b   loc_01EE6                                   ; 01EB0
    cmpi.b  #$4,$ec00.w                                 ; 01EB2
    blt.b   loc_01ECE                                   ; 01EB8
    bra.b   loc_01EC6                                   ; 01EBA
loc_01EBC:
    move.b  $ec00.w,d0                                  ; 01EBC
    beq.b   loc_01ED8                                   ; 01EC0
    subq.b  #$1,d0                                      ; 01EC2
    beq.b   loc_01ECE                                   ; 01EC4
loc_01EC6:
    lea.l   loc_02BDC(pc),a0                            ; 01EC6
    bra.w   loc_01ED2                                   ; 01ECA
loc_01ECE:
    lea.l   loc_02BC9(pc),a0                            ; 01ECE
loc_01ED2:
    moveq   #$12,d0                                     ; 01ED2
    bra.w   sub_03EB0                                   ; 01ED4
loc_01ED8:
    lea.l   $8(a1),a1                                   ; 01ED8
    lea.l   loc_02B9C(pc),a0                            ; 01EDC
    moveq   #$a,d0                                      ; 01EE0
    bra.w   sub_03EB0                                   ; 01EE2
loc_01EE6:
    lea.l   loc_02BA9(pc),a0                            ; 01EE6
    lea.l   $2(a1),a1                                   ; 01EEA
    moveq   #$f,d0                                      ; 01EEE
    bra.w   sub_03EB0                                   ; 01EF0
loc_01EF4:
    lea.l   loc_02BB9(pc),a0                            ; 01EF4
    lea.l   $2(a1),a1                                   ; 01EF8
    moveq   #$f,d0                                      ; 01EFC
    bra.w   sub_03EB0                                   ; 01EFE
loc_01F02:
    moveq   #$12,d0                                     ; 01F02
    jmp     sub_03EBA.l                                 ; 01F04

sub_01F0A:
    andi.b  #$f,d0                                      ; 01F0A
    cmpi.b  #$f,d0                                      ; 01F0E
    bne.b   loc_01F16                                   ; 01F12
    moveq   #$0,d0                                      ; 01F14
loc_01F16:
    add.w   d0,d0                                       ; 01F16
    rts                                                 ; 01F18

sub_01F1A:
    lea.l   $110ad0.l,a1                                ; 01F1A
    move.w  #$8efb,d0                                   ; 01F20
    moveq   #$8,d1                                      ; 01F24
loc_01F26:
    move.w  d0,(a1)+                                    ; 01F26
    addq.w  #$1,d0                                      ; 01F28
    dbra    d1,loc_01F26                                ; 01F2A
    rts                                                 ; 01F2E

sub_01F30:
    lea.l   loc_02BF3(pc),a0                            ; 01F30
    movea.l #$110751,a1                                 ; 01F34
    moveq   #$8,d0                                      ; 01F3A
    jmp     sub_03EB0.l                                 ; 01F3C
    lea.l   loc_02C00(pc),a0                            ; 01F42
    movea.l #$110751,a1                                 ; 01F46
    moveq   #$7,d0                                      ; 01F4C
    jmp     sub_03EB0.l                                 ; 01F4E
    lea.l   loc_02C08(pc),a0                            ; 01F54
    movea.l #$110755,a1                                 ; 01F58
    moveq   #$4,d0                                      ; 01F5E
    jmp     sub_03EB0.l                                 ; 01F60
    lea.l   loc_02C3E(pc),a0                            ; 01F66
    movea.l #$110d6b,a1                                 ; 01F6A
    moveq   #$8,d0                                      ; 01F70
    jmp     sub_03EB0.l                                 ; 01F72
    movea.l #$110755,a1                                 ; 01F78
    moveq   #$4,d0                                      ; 01F7E
    jmp     sub_03EBA.l                                 ; 01F80
    lea.l   loc_02A60(pc),a0                            ; 01F86
    bra.w   imprime_texto                               ; 01F8A
    lea.l   loc_02A6A(pc),a0                            ; 01F8E
    bra.w   imprime_texto                               ; 01F92
    lea.l   loc_02A7A(pc),a0                            ; 01F96
    bra.w   imprime_texto                               ; 01F9A

sub_01F9E:
    lea.l   loc_02A8A(pc),a0                            ; 01F9E
    bra.w   imprime_texto                               ; 01FA2
    dc.w    $41FA,$0AF2                                 ; 01FA6
