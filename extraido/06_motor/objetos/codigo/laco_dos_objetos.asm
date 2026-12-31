; ====================================================================================================
; Golden Axe (Sega System 16B) - Laco que chama o manipulador de cada objeto
; ROM do 68000: $03CC8 a $03F03
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
; 64 objetos de $80 bytes em $C000 e 16 de $40 em $E100.
laco_dos_objetos:
    bsr.w   sub_03A0A                               ; 03CC8  6100fd40
    bsr.w   sub_039E4                               ; 03CCC  6100fd16
    movea.w #$c000, a6                              ; 03CD0  3c7cc000
    clr.b   $ed09.w                                 ; 03CD4  4238ed09
loc_03CD8:
    tst.b   $0(a6)                                  ; 03CD8  4a2e0000  flags
    bpl.b   loc_03CF8                               ; 03CDC  6a1a
    move.b  $ed50.w, d0                             ; 03CDE  1038ed50
    beq.b   loc_03CEA                               ; 03CE2  6706
    cmp.b   $ed09.w, d0                             ; 03CE4  b038ed09
    bne.b   loc_03CF2                               ; 03CE8  6608
loc_03CEA:
    movea.l $2(a6), a0                              ; 03CEA  206e0002  manipulador
    jsr     (a0)                                    ; 03CEE  4e90
    bra.b   loc_03CF8                               ; 03CF0  6006
loc_03CF2:
    jsr     oculta_sprite                           ; 03CF2  4eb900004400  Marca o registro de sprite como escondido.
loc_03CF8:
    lea.l   $80(a6), a6                             ; 03CF8  4dee0080  objeto_acoplado
    addq.b  #$1, $ed09.w                            ; 03CFC  5238ed09
    cmpi.b  #$40, $ed09.w                           ; 03D00  0c380040ed09
    bcs.b   loc_03CD8                               ; 03D06  65d0
    bsr.w   sub_040E6                               ; 03D08  610003dc
    jsr     ia_distribui_vagas                      ; 03D0C  4eb90000cadc  Entrega as quatro vagas de ataque em $ED5C-$ED5F.
    movea.w #$e100, a6                              ; 03D12  3c7ce100
    clr.b   $ed09.w                                 ; 03D16  4238ed09
loc_03D1A:
    tst.b   $0(a6)                                  ; 03D1A  4a2e0000  flags
    bpl.b   loc_03D26                               ; 03D1E  6a06
    movea.l $2(a6), a0                              ; 03D20  206e0002  manipulador
    jsr     (a0)                                    ; 03D24  4e90
loc_03D26:
    lea.l   $40(a6), a6                             ; 03D26  4dee0040  vel_x
    addq.b  #$1, $ed09.w                            ; 03D2A  5238ed09
    cmpi.b  #$10, $ed09.w                           ; 03D2E  0c380010ed09
    bcs.b   loc_03D1A                               ; 03D34  65e4
    rts                                             ; 03D36  4e75
    dc.w    $4E75                                       ; 03D38

; --------------------------------------------------------------------------------
sub_03D3A:
    move.w  $ed32.w, d0                             ; 03D3A  3038ed32  camera_x
    move.w  d0, $ed38.w                             ; 03D3E  31c0ed38
    subi.w  #$1000, d0                              ; 03D42  04401000
    move.w  d0, d1                                  ; 03D46  3200
    neg.w   d0                                      ; 03D48  4440
    move.w  d0, $ed20.w                             ; 03D4A  31c0ed20
    cmpi.b  #$3, $ed4a.w                            ; 03D4E  0c380003ed4a  fase
    bne.b   loc_03DA0                               ; 03D54  664a
    cmpi.w  #$1300, $ed32.w                         ; 03D56  0c781300ed32  camera_x
    bcc.b   loc_03D6C                               ; 03D5C  640e
    move.w  $ed32.w, $ecb0.w                        ; 03D5E  31f8ed32ecb0  camera_x
    move.w  #$100, $ecb4.w                          ; 03D64  31fc0100ecb4
    bra.b   loc_03DA0                               ; 03D6A  6034
loc_03D6C:
    move.w  #$4, d1                                 ; 03D6C  323c0004
    add.w   $ecb4.w, d1                             ; 03D70  d278ecb4
    cmpi.w  #$600, d1                               ; 03D74  0c410600
    ble.b   loc_03D7E                               ; 03D78  6f04
    move.w  #$600, d1                               ; 03D7A  323c0600
loc_03D7E:
    move.w  d1, $ecb4.w                             ; 03D7E  31c1ecb4
    ext.l   d1                                      ; 03D82  48c1
    lsl.l   #$8, d1                                 ; 03D84  e189
    add.l   $ecb0.w, d1                             ; 03D86  d2b8ecb0
    cmpi.l  #$14c00000, d1                          ; 03D8A  0c8114c00000
    bcs.b   loc_03D98                               ; 03D90  6506
    subi.l  #$2000000, d1                           ; 03D92  048102000000
loc_03D98:
    move.l  d1, $ecb0.w                             ; 03D98  21c1ecb0
    swap    d1                                      ; 03D9C  4841
    bra.b   loc_03DAE                               ; 03D9E  600e
loc_03DA0:
    tst.b   $ed4a.w                                 ; 03DA0  4a38ed4a  fase
    bne.b   loc_03DAE                               ; 03DA4  6608
    mulu.w  #$3, d1                                 ; 03DA6  c2fc0003
    divu.w  #$4, d1                                 ; 03DAA  82fc0004
loc_03DAE:
    neg.w   d1                                      ; 03DAE  4441
    move.w  d1, $ed24.w                             ; 03DB0  31c1ed24
    move.w  $ed36.w, d0                             ; 03DB4  3038ed36
    subi.w  #$1000, d0                              ; 03DB8  04401000
    add.w   $ed48.w, d0                             ; 03DBC  d078ed48
    move.w  d0, d1                                  ; 03DC0  3200
    cmpi.b  #$3, $ed4a.w                            ; 03DC2  0c380003ed4a  fase
    bne.b   loc_03E04                               ; 03DC8  663a
    cmpi.w  #$1300, $ed32.w                         ; 03DCA  0c781300ed32  camera_x
    bcc.b   loc_03DE0                               ; 03DD0  640e
    move.w  $ed36.w, $ecb6.w                        ; 03DD2  31f8ed36ecb6
    move.w  #$ff00, $ecba.w                         ; 03DD8  31fcff00ecba
    bra.b   loc_03E04                               ; 03DDE  6024
loc_03DE0:
    move.w  #$ffff, d1                              ; 03DE0  323cffff
    add.w   $ecba.w, d1                             ; 03DE4  d278ecba
    cmp.w   #$fe80, d1                              ; 03DE8  b27cfe80
    bge.b   loc_03DF2                               ; 03DEC  6c04
    move.w  #$fe80, d1                              ; 03DEE  323cfe80
loc_03DF2:
    move.w  d1, $ecba.w                             ; 03DF2  31c1ecba
    ext.l   d1                                      ; 03DF6  48c1
    lsl.l   #$8, d1                                 ; 03DF8  e189
    add.l   $ecb6.w, d1                             ; 03DFA  d2b8ecb6
    move.l  d1, $ecb6.w                             ; 03DFE  21c1ecb6
    swap    d1                                      ; 03E02  4841
loc_03E04:
    move.w  d0, $ed28.w                             ; 03E04  31c0ed28
    move.w  d1, $ed2c.w                             ; 03E08  31c1ed2c
    lea.l   $478a(pc), a0                           ; 03E0C  41fa097c
    move.w  $ece0.w, d0                             ; 03E10  3038ece0
    add.w   $ed20.w, d0                             ; 03E14  d078ed20
    addi.w  #$c0, d0                                ; 03E18  064000c0
    move.w  d0, d1                                  ; 03E1C  3200
    andi.w  #$1ff, d1                               ; 03E1E  024101ff
    move.w  d1, $ece2.w                             ; 03E22  31c1ece2
    ror.w   #$8, d0                                 ; 03E26  e058
    andi.w  #$6, d0                                 ; 03E28  02400006
    move.w  (a0, d0.w), d1                          ; 03E2C  32300000
    move.w  $ece6.w, d0                             ; 03E30  3038ece6
    add.w   $ed28.w, d0                             ; 03E34  d078ed28
    btst.b  #$8, d0                                 ; 03E38  08000008
    beq.b   loc_03E40                               ; 03E3C  6702
    ror.w   #$8, d1                                 ; 03E3E  e059
loc_03E40:
    andi.w  #$ff, d0                                ; 03E40  024000ff
    move.w  d0, $ece8.w                             ; 03E44  31c0ece8
    move.w  d1, $ecf4.w                             ; 03E48  31c1ecf4
    lea.l   $4792(pc), a0                           ; 03E4C  41fa0944
    move.w  $ece0.w, d0                             ; 03E50  3038ece0
    add.w   $ed24.w, d0                             ; 03E54  d078ed24
    addi.w  #$c0, d0                                ; 03E58  064000c0
    move.w  d0, d1                                  ; 03E5C  3200
    andi.w  #$1ff, d1                               ; 03E5E  024101ff
    move.w  d1, $ece4.w                             ; 03E62  31c1ece4
    ror.w   #$8, d0                                 ; 03E66  e058
    andi.w  #$6, d0                                 ; 03E68  02400006
    move.w  (a0, d0.w), d1                          ; 03E6C  32300000
    move.w  $ece6.w, d0                             ; 03E70  3038ece6
    add.w   $ed2c.w, d0                             ; 03E74  d078ed2c
    btst.b  #$8, d0                                 ; 03E78  08000008
    beq.b   loc_03E80                               ; 03E7C  6702
    ror.w   #$8, d1                                 ; 03E7E  e059
loc_03E80:
    andi.w  #$ff, d0                                ; 03E80  024000ff
    move.w  d0, $ecea.w                             ; 03E84  31c0ecea
    move.w  d1, $ecf6.w                             ; 03E88  31c1ecf6
    rts                                             ; 03E8C  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_03E8E:
    swap    d0                                      ; 03E8E  4840
loc_03E90:
    swap    d0                                      ; 03E90  4840
    move.w  d0, d2                                  ; 03E92  3400
loc_03E94:
    move.b  d1, (a0)                                ; 03E94  1081
    addq.l  #$2, a0                                 ; 03E96  5488
    dbra    d2, loc_03E94                           ; 03E98  51cafffa
    move.w  d0, d2                                  ; 03E9C  3400
    addq.w  #$1, d2                                 ; 03E9E  5242
    add.w   d2, d2                                  ; 03EA0  d442
    suba.w  d2, a0                                  ; 03EA2  90c2
    lea.l   $80(a0), a0                             ; 03EA4  41e80080
    swap    d0                                      ; 03EA8  4840
    dbra    d0, loc_03E90                           ; 03EAA  51c8ffe4
    rts                                             ; 03EAE  4e75

; --------------------------------------------------------------------------------
sub_03EB0:
    move.b  (a0)+, (a1)+                            ; 03EB0  12d8
    addq.l  #$1, a1                                 ; 03EB2  5289
    dbra    d0, sub_03EB0                           ; 03EB4  51c8fffa
    rts                                             ; 03EB8  4e75

; --------------------------------------------------------------------------------
sub_03EBA:
    clr.b   (a1)                                    ; 03EBA  4211
    addq.l  #$2, a1                                 ; 03EBC  5489
    dbra    d0, sub_03EBA                           ; 03EBE  51c8fffa
    rts                                             ; 03EC2  4e75

; --------------------------------------------------------------------------------
sub_03EC4:
    cmpi.b  #$1, $ec28.w                            ; 03EC4  0c380001ec28
    bne.b   loc_03EFE                               ; 03ECA  6632
    cmpi.b  #$1, $ec29.w                            ; 03ECC  0c380001ec29
    bne.b   loc_03EFE                               ; 03ED2  662a
    subq.b  #$1, $ec99.w                            ; 03ED4  5338ec99
    beq.b   sub_03EE2                               ; 03ED8  6708
    bcc.b   sub_03F04                               ; 03EDA  6428
    clr.b   $ec99.w                                 ; 03EDC  4238ec99
    rts                                             ; 03EE0  4e75

; --------------------------------------------------------------------------------
sub_03EE2:
    lea.l   $110000.l, a1                           ; 03EE2  43f900110000
    adda.w  $ec24.w, a1                             ; 03EE8  d2f8ec24
    lea.l   (a1), a0                                ; 03EEC  41d1
    moveq   #$0, d0                                 ; 03EEE  7000
    moveq   #$8, d1                                 ; 03EF0  7208
loc_03EF2:
    move.b  d0, (a0)                                ; 03EF2  1080
    lea.l   $2(a0), a0                              ; 03EF4  41e80002
    dbra    d1, loc_03EF2                           ; 03EF8  51c9fff8
    rts                                             ; 03EFC  4e75
loc_03EFE:
    move.b  #$78, $ec99.w                           ; 03EFE  11fc0078ec99
