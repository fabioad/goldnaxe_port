; ====================================================================================================
; Golden Axe (Sega System 16B) - Energia, barra de vida e dano recebido
; ROM do 68000: $0C660 a $0C923
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
sub_0C660:
    rts                                             ; 0C660  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_0C662:
    lea.l   $dc00.w, a6                             ; 0C662  4df8dc00
    tst.b   $0(a6)                                  ; 0C666  4a2e0000  flags
    bmi.b   loc_0C6A0                               ; 0C66A  6b34
    lea.l   $ccc6(pc), a1                           ; 0C66C  43fa0658
    moveq   #$3, d0                                 ; 0C670  7003
loc_0C672:
    movem.l d0/a1, -(a7)                            ; 0C672  48e78040
    bsr.b   sub_0C6A8                               ; 0C676  6130
    movem.l (a7)+, d0/a1                            ; 0C678  4cdf0201
    lea.l   $80(a6), a6                             ; 0C67C  4dee0080  objeto_acoplado
    addq.l  #$4, a1                                 ; 0C680  5889
    dbra    d0, loc_0C672                           ; 0C682  51c8ffee
    lea.l   $ccc6(pc), a1                           ; 0C686  43fa063e
    moveq   #$3, d0                                 ; 0C68A  7003
loc_0C68C:
    movem.l d0/a1, -(a7)                            ; 0C68C  48e78040
    bsr.b   sub_0C6A2                               ; 0C690  6110
    movem.l (a7)+, d0/a1                            ; 0C692  4cdf0201
    lea.l   $80(a6), a6                             ; 0C696  4dee0080  objeto_acoplado
    addq.l  #$4, a1                                 ; 0C69A  5889
    dbra    d0, loc_0C68C                           ; 0C69C  51c8ffee
loc_0C6A0:
    rts                                             ; 0C6A0  4e75

; --------------------------------------------------------------------------------
sub_0C6A2:
    lea.l   $c400.w, a0                             ; 0C6A2  41f8c400
    bra.b   loc_0C6AC                               ; 0C6A6  6004

; --------------------------------------------------------------------------------
sub_0C6A8:
    lea.l   $c000.w, a0                             ; 0C6A8  41f8c000  objetos
loc_0C6AC:
    move.w  a0, $38(a6)                             ; 0C6AC  3d480038  registro_de_ia
    move.l  (a1), $28(a6)                           ; 0C6B0  2d510028  script
    move.w  #$8000, $0(a6)                          ; 0C6B4  3d7c80000000  flags
    lea.l   $c6e0(pc), a0                           ; 0C6BA  41fa0024
    move.l  a0, $2(a6)                              ; 0C6BE  2d480002  manipulador
    move.b  #$3, $9(a6)                             ; 0C6C2  1d7c00030009  ordem_de_desenho
    move.b  #$3, $d(a6)                             ; 0C6C8  1d7c0003000d
    move.w  #$1, $6(a6)                             ; 0C6CE  3d7c00010006  quadro
    move.b  #$0, $b(a6)                             ; 0C6D4  1d7c0000000b  paleta
    jmp     aloca_paleta                            ; 0C6DA  4ef900003f6e

; --------------------------------------------------------------------------------
sub_0C6E0:
    movea.w $38(a6), a5                             ; 0C6E0  3a6e0038  registro_de_ia
    move.w  $28(a6), d0                             ; 0C6E4  302e0028  script
    move.w  $2a(a6), d1                             ; 0C6E8  322e002a
    move.w  (a5, d0.w), d0                          ; 0C6EC  30350000
    move.w  (a5, d1.w), d1                          ; 0C6F0  32351000
    move.w  d0, $10(a6)                             ; 0C6F4  3d400010  x
    move.w  $14(a5), $14(a6)                        ; 0C6F8  3d6d00140014  z
    move.w  d1, $18(a6)                             ; 0C6FE  3d410018  y
    move.w  $ec2a.w, d0                             ; 0C702  3038ec2a  contador_de_quadros
    ror.w   #$1, d0                                 ; 0C706  e258
    andi.w  #$7, d0                                 ; 0C708  02400007
    addi.w  #$0, d0                                 ; 0C70C  06400000
    move.b  d0, $b(a6)                              ; 0C710  1d40000b  paleta
    jsr     libera_paleta                           ; 0C714  4eb90000400e  Libera a linha de paleta do objeto.
    jsr     aloca_paleta                            ; 0C71A  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    jmp     desenha_base_centro                     ; 0C720  4ef9000041fa

; --------------------------------------------------------------------------------
; Desconta D0 da energia +$70.
desconta_energia:
    move.b  $70(a6), d1                             ; 0C726  122e0070  energia
    sub.b   d0, d1                                  ; 0C72A  9200
    bcc.b   loc_0C730                               ; 0C72C  6402
    moveq   #$0, d1                                 ; 0C72E  7200
loc_0C730:
    move.b  d1, $70(a6)                             ; 0C730  1d410070  energia
    rts                                             ; 0C734  4e75

; --------------------------------------------------------------------------------
sub_0C736:
    btst.b  #$6, $ec26.w                            ; 0C736  08380006ec26
    bne.b   loc_0C74E                               ; 0C73C  6610
    btst.b  #$0, $ec26.w                            ; 0C73E  08380000ec26
    beq.b   loc_0C750                               ; 0C744  670a
    cmpi.b  #$2, $eccd.w                            ; 0C746  0c380002eccd  numero_da_demo
    bcs.b   loc_0C750                               ; 0C74C  6502
loc_0C74E:
    rts                                             ; 0C74E  4e75
loc_0C750:
    bsr.w   sub_0A668                               ; 0C750  6100df16
    bsr.w   sub_0A6AC                               ; 0C754  6100df56
    lea.l   $ec28.w, a0                             ; 0C758  41f8ec28
    lea.l   $c000.w, a6                             ; 0C75C  4df8c000  objetos
    lea.l   $e000.w, a5                             ; 0C760  4bf8e000  jogador1
    lea.l   $110cd2.l, a1                           ; 0C764  43f900110cd2
    lea.l   $110cca.l, a2                           ; 0C76A  45f900110cca
    moveq   #$fa, d0                                ; 0C770  70fa
    moveq   #$fe, d1                                ; 0C772  72fe
    bsr.b   sub_0C7B0                               ; 0C774  613a
    lea.l   $110044.l, a0                           ; 0C776  41f900110044
    lea.l   $ce72(pc), a1                           ; 0C77C  43fa06f4
    bsr.w   sub_0C8A6                               ; 0C780  61000124
    lea.l   $ec29.w, a0                             ; 0C784  41f8ec29
    lea.l   $c200.w, a6                             ; 0C788  4df8c200  objeto_jogador2
    lea.l   $e080.w, a5                             ; 0C78C  4bf8e080  jogador2
    lea.l   $110cda.l, a1                           ; 0C790  43f900110cda
    lea.l   $110ce0.l, a2                           ; 0C796  45f900110ce0
    moveq   #$6, d0                                 ; 0C79C  7006
    moveq   #$4, d1                                 ; 0C79E  7204
    bsr.b   sub_0C7B0                               ; 0C7A0  610e
    lea.l   $11005a.l, a0                           ; 0C7A2  41f90011005a
    lea.l   $ce7e(pc), a1                           ; 0C7A8  43fa06d4
    bra.w   sub_0C8A6                               ; 0C7AC  600000f8

; --------------------------------------------------------------------------------
sub_0C7B0:
    btst.b  #$0, (a0)                               ; 0C7B0  08100000
    bne.b   loc_0C7C8                               ; 0C7B4  6612
    btst.b  #$4, (a0)                               ; 0C7B6  08100004
    bne.b   loc_0C7C8                               ; 0C7BA  660c
    adda.w  d1, a1                                  ; 0C7BC  d2c1
    moveq   #$0, d1                                 ; 0C7BE  7200
    move.w  d1, (a1)                                ; 0C7C0  3281
    move.w  d1, $80(a1)                             ; 0C7C2  33410080
    rts                                             ; 0C7C6  4e75
loc_0C7C8:
    move.w  a0, -(a7)                               ; 0C7C8  3f08
    lea.l   $ce1a(pc), a0                           ; 0C7CA  41fa064e
    moveq   #$0, d2                                 ; 0C7CE  7400
    move.b  $37(a5), d2                             ; 0C7D0  142d0037
    add.w   d2, d2                                  ; 0C7D4  d442
    add.w   d2, d2                                  ; 0C7D6  d442
    add.w   d2, d2                                  ; 0C7D8  d442
    adda.w  d2, a0                                  ; 0C7DA  d0c2
    moveq   #$0, d2                                 ; 0C7DC  7400
    tst.w   d1                                      ; 0C7DE  4a41
    bmi.b   loc_0C7E6                               ; 0C7E0  6b04
    move.w  #$200, d2                               ; 0C7E2  343c0200
loc_0C7E6:
    move.w  (a0)+, d3                               ; 0C7E6  3618
    add.w   d2, d3                                  ; 0C7E8  d642
    move.w  d3, (a1)                                ; 0C7EA  3283
    move.w  (a0)+, d3                               ; 0C7EC  3618
    add.w   d2, d3                                  ; 0C7EE  d642
    move.w  d3, $2(a1)                              ; 0C7F0  33430002
    move.w  (a0)+, d3                               ; 0C7F4  3618
    add.w   d2, d3                                  ; 0C7F6  d642
    move.w  d3, $80(a1)                             ; 0C7F8  33430080
    move.w  (a0)+, d3                               ; 0C7FC  3618
    add.w   d2, d3                                  ; 0C7FE  d642
    move.w  d3, $82(a1)                             ; 0C800  33430082
    lea.l   $ce32(pc), a0                           ; 0C804  41fa062c
    adda.w  d1, a1                                  ; 0C808  d2c1
    moveq   #$0, d2                                 ; 0C80A  7400
    move.b  $18(a5), d2                             ; 0C80C  142d0018
    cmpi.b  #$6, d2                                 ; 0C810  0c020006
    bcs.b   loc_0C818                               ; 0C814  6502
    moveq   #$6, d2                                 ; 0C816  7406
loc_0C818:
    add.w   d2, d2                                  ; 0C818  d442
    add.w   d2, d2                                  ; 0C81A  d442
    adda.w  d2, a0                                  ; 0C81C  d0c2
    move.w  (a0)+, (a1)                             ; 0C81E  3298
    move.w  (a0)+, $80(a1)                          ; 0C820  33580080
    movea.w (a7)+, a0                               ; 0C824  305f
    btst.b  #$0, (a0)                               ; 0C826  08100000
    bne.b   loc_0C82E                               ; 0C82A  6602
    rts                                             ; 0C82C  4e75
loc_0C82E:
    lea.l   $ce02(pc), a0                           ; 0C82E  41fa05d2
    tst.b   $33(a5)                                 ; 0C832  4a2d0033
    beq.b   loc_0C848                               ; 0C836  6710
    subq.b  #$1, $33(a5)                            ; 0C838  532d0033
    btst.b  #$1, $33(a5)                            ; 0C83C  082d00010033
    bne.b   loc_0C848                               ; 0C842  6604
    lea.l   $ce0e(pc), a0                           ; 0C844  41fa05c8
loc_0C848:
    moveq   #$0, d1                                 ; 0C848  7200
    move.b  $70(a6), d1                             ; 0C84A  122e0070  energia
    addi.w  #$f, d1                                 ; 0C84E  0641000f
    andi.w  #$1f0, d1                               ; 0C852  024101f0
    lsr.w   #$4, d1                                 ; 0C856  e849
    cmpi.b  #$6, d1                                 ; 0C858  0c010006
    bcs.b   loc_0C860                               ; 0C85C  6502
    moveq   #$5, d1                                 ; 0C85E  7205
loc_0C860:
    moveq   #$5, d2                                 ; 0C860  7405
    sub.w   d1, d2                                  ; 0C862  9441
    bra.b   loc_0C888                               ; 0C864  6022
loc_0C866:
    move.w  (a0), (a2)                              ; 0C866  3490
    move.w  $2(a0), $2(a2)                          ; 0C868  356800020002
    move.w  $4(a0), $4(a2)                          ; 0C86E  356800040004
    move.w  $6(a0), $80(a2)                         ; 0C874  356800060080
    move.w  $8(a0), $82(a2)                         ; 0C87A  356800080082
    move.w  $a(a0), $84(a2)                         ; 0C880  3568000a0084
    adda.w  d0, a2                                  ; 0C886  d4c0
loc_0C888:
    dbra    d1, loc_0C866                           ; 0C888  51c9ffdc
    moveq   #$0, d1                                 ; 0C88C  7200
    bra.b   loc_0C8A0                               ; 0C88E  6010
loc_0C890:
    move.l  d1, (a2)                                ; 0C890  2481
    move.w  d1, $4(a2)                              ; 0C892  35410004
    move.l  d1, $80(a2)                             ; 0C896  25410080
    move.w  d1, $84(a2)                             ; 0C89A  35410084
    adda.w  d0, a2                                  ; 0C89E  d4c0
loc_0C8A0:
    dbra    d2, loc_0C890                           ; 0C8A0  51caffee
    rts                                             ; 0C8A4  4e75

; --------------------------------------------------------------------------------
sub_0C8A6:
    moveq   #$0, d7                                 ; 0C8A6  7e00
    move.b  $30(a5), d7                             ; 0C8A8  1e2d0030
    beq.w   loc_0C90C                               ; 0C8AC  6700005e
    moveq   #$0, d0                                 ; 0C8B0  7000
    move.b  $37(a5), d0                             ; 0C8B2  102d0037
    add.w   d0, d0                                  ; 0C8B6  d040
    add.w   d0, d0                                  ; 0C8B8  d040
    movea.l (a1, d0.w), a1                          ; 0C8BA  22710000
    move.w  #$400, d0                               ; 0C8BE  303c0400
    movea.l a0, a2                                  ; 0C8C2  2448
    moveq   #$9, d2                                 ; 0C8C4  7409
loc_0C8C6:
    move.b  (a1)+, d0                               ; 0C8C6  1019
    move.w  d0, (a2)+                               ; 0C8C8  34c0
    dbra    d2, loc_0C8C6                           ; 0C8CA  51cafffa
    lea.l   $80(a0), a0                             ; 0C8CE  41e80080
    moveq   #$14, d0                                ; 0C8D2  7014
    subq.w  #$1, d7                                 ; 0C8D4  5347
    mulu.w  d7, d0                                  ; 0C8D6  c0c7
    adda.w  d0, a1                                  ; 0C8D8  d2c0
    move.w  #$400, d0                               ; 0C8DA  303c0400
    tst.b   $32(a5)                                 ; 0C8DE  4a2d0032
    beq.b   loc_0C8F4                               ; 0C8E2  6710
    subq.b  #$1, $32(a5)                            ; 0C8E4  532d0032
    btst.b  #$1, $32(a5)                            ; 0C8E8  082d00010032
    bne.b   loc_0C8F4                               ; 0C8EE  6604
    move.w  #$e00, d0                               ; 0C8F0  303c0e00
loc_0C8F4:
    moveq   #$1, d1                                 ; 0C8F4  7201
loc_0C8F6:
    movea.l a0, a2                                  ; 0C8F6  2448
    moveq   #$9, d2                                 ; 0C8F8  7409
loc_0C8FA:
    move.b  (a1)+, d0                               ; 0C8FA  1019
    move.w  d0, (a2)+                               ; 0C8FC  34c0
    dbra    d2, loc_0C8FA                           ; 0C8FE  51cafffa
    lea.l   $80(a0), a0                             ; 0C902  41e80080
    dbra    d1, loc_0C8F6                           ; 0C906  51c9ffee
    rts                                             ; 0C90A  4e75
loc_0C90C:
    moveq   #$0, d0                                 ; 0C90C  7000
    moveq   #$2, d1                                 ; 0C90E  7202
loc_0C910:
    movea.l a0, a2                                  ; 0C910  2448
    moveq   #$9, d2                                 ; 0C912  7409
loc_0C914:
    move.w  d0, (a2)+                               ; 0C914  34c0
    dbra    d2, loc_0C914                           ; 0C916  51cafffc
    lea.l   $80(a0), a0                             ; 0C91A  41e80080
    dbra    d1, loc_0C910                           ; 0C91E  51c9fff0
    rts                                             ; 0C922  4e75
