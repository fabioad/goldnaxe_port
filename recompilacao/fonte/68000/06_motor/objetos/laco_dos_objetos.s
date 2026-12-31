* Golden Axe (Sega System 16B): Laco que chama o manipulador de cada objeto
* $03CC8 a $03F03

* 64 objetos de $80 bytes em $C000 e 16 de $40 em $E100.
laco_dos_objetos:
    bsr.w   sub_03A0A                                   ; 03CC8
    bsr.w   sub_039E4                                   ; 03CCC
    movea.w #$c000,a6                                   ; 03CD0
    clr.b   $ed09.w                                     ; 03CD4
loc_03CD8:
    tst.b   $0.w(a6)                                    ; 03CD8 flags
    bpl.b   loc_03CF8                                   ; 03CDC
    move.b  $ed50.w,d0                                  ; 03CDE
    beq.b   loc_03CEA                                   ; 03CE2
    cmp.b   $ed09.w,d0                                  ; 03CE4
    bne.b   loc_03CF2                                   ; 03CE8
loc_03CEA:
    movea.l $2(a6),a0                                   ; 03CEA manipulador
    jsr     (a0)                                        ; 03CEE
    bra.b   loc_03CF8                                   ; 03CF0
loc_03CF2:
    jsr     oculta_sprite.l                             ; 03CF2 Marca o registro de sprite como escondido.
loc_03CF8:
    lea.l   $80(a6),a6                                  ; 03CF8 objeto_acoplado
    addq.b  #$1,$ed09.w                                 ; 03CFC
    cmpi.b  #$40,$ed09.w                                ; 03D00
    bcs.b   loc_03CD8                                   ; 03D06
    bsr.w   sub_040E6                                   ; 03D08
    jsr     ia_distribui_vagas.l                        ; 03D0C Entrega as quatro vagas de ataque em $ED5C-$ED5F.
    movea.w #$e100,a6                                   ; 03D12
    clr.b   $ed09.w                                     ; 03D16
loc_03D1A:
    tst.b   $0.w(a6)                                    ; 03D1A flags
    bpl.b   loc_03D26                                   ; 03D1E
    movea.l $2(a6),a0                                   ; 03D20 manipulador
    jsr     (a0)                                        ; 03D24
loc_03D26:
    lea.l   $40(a6),a6                                  ; 03D26 vel_x
    addq.b  #$1,$ed09.w                                 ; 03D2A
    cmpi.b  #$10,$ed09.w                                ; 03D2E
    bcs.b   loc_03D1A                                   ; 03D34
    rts                                                 ; 03D36
    dc.w    $4E75                                       ; 03D38

sub_03D3A:
    move.w  $ed32.w,d0                                  ; 03D3A camera_x
    move.w  d0,$ed38.w                                  ; 03D3E
    subi.w  #$1000,d0                                   ; 03D42
    move.w  d0,d1                                       ; 03D46
    neg.w   d0                                          ; 03D48
    move.w  d0,$ed20.w                                  ; 03D4A
    cmpi.b  #$3,$ed4a.w                                 ; 03D4E fase
    bne.b   loc_03DA0                                   ; 03D54
    cmpi.w  #$1300,$ed32.w                              ; 03D56 camera_x
    bcc.b   loc_03D6C                                   ; 03D5C
    move.w  $ed32.w,$ecb0.w                             ; 03D5E camera_x
    move.w  #$100,$ecb4.w                               ; 03D64
    bra.b   loc_03DA0                                   ; 03D6A
loc_03D6C:
    move.w  #$4,d1                                      ; 03D6C
    add.w   $ecb4.w,d1                                  ; 03D70
    cmpi.w  #$600,d1                                    ; 03D74
    ble.b   loc_03D7E                                   ; 03D78
    move.w  #$600,d1                                    ; 03D7A
loc_03D7E:
    move.w  d1,$ecb4.w                                  ; 03D7E
    ext.l   d1                                          ; 03D82
    lsl.l   #$8,d1                                      ; 03D84
    add.l   $ecb0.w,d1                                  ; 03D86
    cmpi.l  #$14c00000,d1                               ; 03D8A
    bcs.b   loc_03D98                                   ; 03D90
    subi.l  #$2000000,d1                                ; 03D92
loc_03D98:
    move.l  d1,$ecb0.w                                  ; 03D98
    swap    d1                                          ; 03D9C
    bra.b   loc_03DAE                                   ; 03D9E
loc_03DA0:
    tst.b   $ed4a.w                                     ; 03DA0 fase
    bne.b   loc_03DAE                                   ; 03DA4
    mulu.w  #$3,d1                                      ; 03DA6
    divu.w  #$4,d1                                      ; 03DAA
loc_03DAE:
    neg.w   d1                                          ; 03DAE
    move.w  d1,$ed24.w                                  ; 03DB0
    move.w  $ed36.w,d0                                  ; 03DB4
    subi.w  #$1000,d0                                   ; 03DB8
    add.w   $ed48.w,d0                                  ; 03DBC
    move.w  d0,d1                                       ; 03DC0
    cmpi.b  #$3,$ed4a.w                                 ; 03DC2 fase
    bne.b   loc_03E04                                   ; 03DC8
    cmpi.w  #$1300,$ed32.w                              ; 03DCA camera_x
    bcc.b   loc_03DE0                                   ; 03DD0
    move.w  $ed36.w,$ecb6.w                             ; 03DD2
    move.w  #$ff00,$ecba.w                              ; 03DD8
    bra.b   loc_03E04                                   ; 03DDE
loc_03DE0:
    move.w  #$ffff,d1                                   ; 03DE0
    add.w   $ecba.w,d1                                  ; 03DE4
    dc.w    $B27C,$FE80                                 ; 03DE8 cmp.w #$fe80, d1
    bge.b   loc_03DF2                                   ; 03DEC
    move.w  #$fe80,d1                                   ; 03DEE
loc_03DF2:
    move.w  d1,$ecba.w                                  ; 03DF2
    ext.l   d1                                          ; 03DF6
    lsl.l   #$8,d1                                      ; 03DF8
    add.l   $ecb6.w,d1                                  ; 03DFA
    move.l  d1,$ecb6.w                                  ; 03DFE
    swap    d1                                          ; 03E02
loc_03E04:
    move.w  d0,$ed28.w                                  ; 03E04
    move.w  d1,$ed2c.w                                  ; 03E08
    lea.l   loc_0478A(pc),a0                            ; 03E0C
    move.w  $ece0.w,d0                                  ; 03E10
    add.w   $ed20.w,d0                                  ; 03E14
    addi.w  #$c0,d0                                     ; 03E18
    move.w  d0,d1                                       ; 03E1C
    andi.w  #$1ff,d1                                    ; 03E1E
    move.w  d1,$ece2.w                                  ; 03E22
    ror.w   #$8,d0                                      ; 03E26
    andi.w  #$6,d0                                      ; 03E28
    move.w  (a0,d0.w),d1                                ; 03E2C
    move.w  $ece6.w,d0                                  ; 03E30
    add.w   $ed28.w,d0                                  ; 03E34
    btst.b  #$8,d0                                      ; 03E38
    beq.b   loc_03E40                                   ; 03E3C
    ror.w   #$8,d1                                      ; 03E3E
loc_03E40:
    andi.w  #$ff,d0                                     ; 03E40
    move.w  d0,$ece8.w                                  ; 03E44
    move.w  d1,$ecf4.w                                  ; 03E48
    lea.l   loc_04792(pc),a0                            ; 03E4C
    move.w  $ece0.w,d0                                  ; 03E50
    add.w   $ed24.w,d0                                  ; 03E54
    addi.w  #$c0,d0                                     ; 03E58
    move.w  d0,d1                                       ; 03E5C
    andi.w  #$1ff,d1                                    ; 03E5E
    move.w  d1,$ece4.w                                  ; 03E62
    ror.w   #$8,d0                                      ; 03E66
    andi.w  #$6,d0                                      ; 03E68
    move.w  (a0,d0.w),d1                                ; 03E6C
    move.w  $ece6.w,d0                                  ; 03E70
    add.w   $ed2c.w,d0                                  ; 03E74
    btst.b  #$8,d0                                      ; 03E78
    beq.b   loc_03E80                                   ; 03E7C
    ror.w   #$8,d1                                      ; 03E7E
loc_03E80:
    andi.w  #$ff,d0                                     ; 03E80
    move.w  d0,$ecea.w                                  ; 03E84
    move.w  d1,$ecf6.w                                  ; 03E88
    rts                                                 ; 03E8C
    swap    d0                                          ; 03E8E
loc_03E90:
    swap    d0                                          ; 03E90
    move.w  d0,d2                                       ; 03E92
loc_03E94:
    move.b  d1,(a0)                                     ; 03E94
    addq.l  #$2,a0                                      ; 03E96
    dbra    d2,loc_03E94                                ; 03E98
    move.w  d0,d2                                       ; 03E9C
    addq.w  #$1,d2                                      ; 03E9E
    add.w   d2,d2                                       ; 03EA0
    suba.w  d2,a0                                       ; 03EA2
    lea.l   $80(a0),a0                                  ; 03EA4
    swap    d0                                          ; 03EA8
    dbra    d0,loc_03E90                                ; 03EAA
    rts                                                 ; 03EAE

sub_03EB0:
    move.b  (a0)+,(a1)+                                 ; 03EB0
    addq.l  #$1,a1                                      ; 03EB2
    dbra    d0,sub_03EB0                                ; 03EB4
    rts                                                 ; 03EB8

sub_03EBA:
    clr.b   (a1)                                        ; 03EBA
    addq.l  #$2,a1                                      ; 03EBC
    dbra    d0,sub_03EBA                                ; 03EBE
    rts                                                 ; 03EC2

sub_03EC4:
    cmpi.b  #$1,$ec28.w                                 ; 03EC4
    bne.b   loc_03EFE                                   ; 03ECA
    cmpi.b  #$1,$ec29.w                                 ; 03ECC
    bne.b   loc_03EFE                                   ; 03ED2
    subq.b  #$1,$ec99.w                                 ; 03ED4
    beq.b   sub_03EE2                                   ; 03ED8
    bcc.b   sub_03F04                                   ; 03EDA
    clr.b   $ec99.w                                     ; 03EDC
    rts                                                 ; 03EE0

sub_03EE2:
    lea.l   $110000.l,a1                                ; 03EE2
    adda.w  $ec24.w,a1                                  ; 03EE8
    lea.l   (a1),a0                                     ; 03EEC
    moveq   #$0,d0                                      ; 03EEE
    moveq   #$8,d1                                      ; 03EF0
loc_03EF2:
    move.b  d0,(a0)                                     ; 03EF2
    lea.l   $2(a0),a0                                   ; 03EF4
    dbra    d1,loc_03EF2                                ; 03EF8
    rts                                                 ; 03EFC
loc_03EFE:
    move.b  #$78,$ec99.w                                ; 03EFE
