* Golden Axe (Sega System 16B): Energia, barra de vida e dano recebido
* $0C660 a $0C923

sub_0C660:
    rts                                                 ; 0C660
    lea.l   $dc00.w,a6                                  ; 0C662
    tst.b   $0.w(a6)                                    ; 0C666 flags
    bmi.b   loc_0C6A0                                   ; 0C66A
    lea.l   loc_0CCC6(pc),a1                            ; 0C66C
    moveq   #$3,d0                                      ; 0C670
loc_0C672:
    movem.l d0/a1,-(a7)                                 ; 0C672
    bsr.b   sub_0C6A8                                   ; 0C676
    movem.l (a7)+,d0/a1                                 ; 0C678
    lea.l   $80(a6),a6                                  ; 0C67C objeto_acoplado
    addq.l  #$4,a1                                      ; 0C680
    dbra    d0,loc_0C672                                ; 0C682
    lea.l   loc_0CCC6(pc),a1                            ; 0C686
    moveq   #$3,d0                                      ; 0C68A
loc_0C68C:
    movem.l d0/a1,-(a7)                                 ; 0C68C
    bsr.b   sub_0C6A2                                   ; 0C690
    movem.l (a7)+,d0/a1                                 ; 0C692
    lea.l   $80(a6),a6                                  ; 0C696 objeto_acoplado
    addq.l  #$4,a1                                      ; 0C69A
    dbra    d0,loc_0C68C                                ; 0C69C
loc_0C6A0:
    rts                                                 ; 0C6A0

sub_0C6A2:
    lea.l   $c400.w,a0                                  ; 0C6A2
    bra.b   loc_0C6AC                                   ; 0C6A6

sub_0C6A8:
    lea.l   $c000.w,a0                                  ; 0C6A8 objetos
loc_0C6AC:
    move.w  a0,$38(a6)                                  ; 0C6AC registro_de_ia
    move.l  (a1),$28(a6)                                ; 0C6B0 script
    move.w  #$8000,$0.w(a6)                             ; 0C6B4 flags
    lea.l   sub_0C6E0(pc),a0                            ; 0C6BA
    move.l  a0,$2(a6)                                   ; 0C6BE manipulador
    move.b  #$3,$9(a6)                                  ; 0C6C2 ordem_de_desenho
    move.b  #$3,$d(a6)                                  ; 0C6C8
    move.w  #$1,$6(a6)                                  ; 0C6CE quadro
    move.b  #$0,$b(a6)                                  ; 0C6D4 paleta
    jmp     aloca_paleta.l                              ; 0C6DA

sub_0C6E0:
    movea.w $38(a6),a5                                  ; 0C6E0 registro_de_ia
    move.w  $28(a6),d0                                  ; 0C6E4 script
    move.w  $2a(a6),d1                                  ; 0C6E8
    move.w  (a5,d0.w),d0                                ; 0C6EC
    move.w  (a5,d1.w),d1                                ; 0C6F0
    move.w  d0,$10(a6)                                  ; 0C6F4 x
    move.w  $14(a5),$14(a6)                             ; 0C6F8 z
    move.w  d1,$18(a6)                                  ; 0C6FE y
    move.w  $ec2a.w,d0                                  ; 0C702 contador_de_quadros
    ror.w   #$1,d0                                      ; 0C706
    andi.w  #$7,d0                                      ; 0C708
    addi.w  #$0,d0                                      ; 0C70C
    move.b  d0,$b(a6)                                   ; 0C710 paleta
    jsr     libera_paleta.l                             ; 0C714 Libera a linha de paleta do objeto.
    jsr     aloca_paleta.l                              ; 0C71A Procura ou carrega a paleta +$0B numa das linhas do hardware.
    jmp     desenha_base_centro.l                       ; 0C720

* Desconta D0 da energia +$70.
desconta_energia:
    move.b  $70(a6),d1                                  ; 0C726 energia
    sub.b   d0,d1                                       ; 0C72A
    bcc.b   loc_0C730                                   ; 0C72C
    moveq   #$0,d1                                      ; 0C72E
loc_0C730:
    move.b  d1,$70(a6)                                  ; 0C730 energia
    rts                                                 ; 0C734

sub_0C736:
    btst.b  #$6,$ec26.w                                 ; 0C736
    bne.b   loc_0C74E                                   ; 0C73C
    btst.b  #$0,$ec26.w                                 ; 0C73E
    beq.b   loc_0C750                                   ; 0C744
    cmpi.b  #$2,$eccd.w                                 ; 0C746 numero_da_demo
    bcs.b   loc_0C750                                   ; 0C74C
loc_0C74E:
    rts                                                 ; 0C74E
loc_0C750:
    bsr.w   sub_0A668                                   ; 0C750
    bsr.w   sub_0A6AC                                   ; 0C754
    lea.l   $ec28.w,a0                                  ; 0C758
    lea.l   $c000.w,a6                                  ; 0C75C objetos
    lea.l   $e000.w,a5                                  ; 0C760 jogador1
    lea.l   $110cd2.l,a1                                ; 0C764
    lea.l   $110cca.l,a2                                ; 0C76A
    moveq   #-$6,d0                                     ; 0C770
    moveq   #-$2,d1                                     ; 0C772
    bsr.b   sub_0C7B0                                   ; 0C774
    lea.l   $110044.l,a0                                ; 0C776
    lea.l   loc_0CE72(pc),a1                            ; 0C77C
    bsr.w   sub_0C8A6                                   ; 0C780
    lea.l   $ec29.w,a0                                  ; 0C784
    lea.l   $c200.w,a6                                  ; 0C788 objeto_jogador2
    lea.l   $e080.w,a5                                  ; 0C78C jogador2
    lea.l   $110cda.l,a1                                ; 0C790
    lea.l   $110ce0.l,a2                                ; 0C796
    moveq   #$6,d0                                      ; 0C79C
    moveq   #$4,d1                                      ; 0C79E
    bsr.b   sub_0C7B0                                   ; 0C7A0
    lea.l   $11005a.l,a0                                ; 0C7A2
    lea.l   loc_0CE7E(pc),a1                            ; 0C7A8
    bra.w   sub_0C8A6                                   ; 0C7AC

sub_0C7B0:
    btst.b  #$0,(a0)                                    ; 0C7B0
    bne.b   loc_0C7C8                                   ; 0C7B4
    btst.b  #$4,(a0)                                    ; 0C7B6
    bne.b   loc_0C7C8                                   ; 0C7BA
    adda.w  d1,a1                                       ; 0C7BC
    moveq   #$0,d1                                      ; 0C7BE
    move.w  d1,(a1)                                     ; 0C7C0
    move.w  d1,$80(a1)                                  ; 0C7C2
    rts                                                 ; 0C7C6
loc_0C7C8:
    move.w  a0,-(a7)                                    ; 0C7C8
    lea.l   loc_0CE1A(pc),a0                            ; 0C7CA
    moveq   #$0,d2                                      ; 0C7CE
    move.b  $37(a5),d2                                  ; 0C7D0
    add.w   d2,d2                                       ; 0C7D4
    add.w   d2,d2                                       ; 0C7D6
    add.w   d2,d2                                       ; 0C7D8
    adda.w  d2,a0                                       ; 0C7DA
    moveq   #$0,d2                                      ; 0C7DC
    tst.w   d1                                          ; 0C7DE
    bmi.b   loc_0C7E6                                   ; 0C7E0
    move.w  #$200,d2                                    ; 0C7E2
loc_0C7E6:
    move.w  (a0)+,d3                                    ; 0C7E6
    add.w   d2,d3                                       ; 0C7E8
    move.w  d3,(a1)                                     ; 0C7EA
    move.w  (a0)+,d3                                    ; 0C7EC
    add.w   d2,d3                                       ; 0C7EE
    move.w  d3,$2(a1)                                   ; 0C7F0
    move.w  (a0)+,d3                                    ; 0C7F4
    add.w   d2,d3                                       ; 0C7F6
    move.w  d3,$80(a1)                                  ; 0C7F8
    move.w  (a0)+,d3                                    ; 0C7FC
    add.w   d2,d3                                       ; 0C7FE
    move.w  d3,$82(a1)                                  ; 0C800
    lea.l   loc_0CE32(pc),a0                            ; 0C804
    adda.w  d1,a1                                       ; 0C808
    moveq   #$0,d2                                      ; 0C80A
    move.b  $18(a5),d2                                  ; 0C80C
    cmpi.b  #$6,d2                                      ; 0C810
    bcs.b   loc_0C818                                   ; 0C814
    moveq   #$6,d2                                      ; 0C816
loc_0C818:
    add.w   d2,d2                                       ; 0C818
    add.w   d2,d2                                       ; 0C81A
    adda.w  d2,a0                                       ; 0C81C
    move.w  (a0)+,(a1)                                  ; 0C81E
    move.w  (a0)+,$80(a1)                               ; 0C820
    movea.w (a7)+,a0                                    ; 0C824
    btst.b  #$0,(a0)                                    ; 0C826
    bne.b   loc_0C82E                                   ; 0C82A
    rts                                                 ; 0C82C
loc_0C82E:
    lea.l   loc_0CE02(pc),a0                            ; 0C82E
    tst.b   $33(a5)                                     ; 0C832
    beq.b   loc_0C848                                   ; 0C836
    subq.b  #$1,$33(a5)                                 ; 0C838
    btst.b  #$1,$33(a5)                                 ; 0C83C
    bne.b   loc_0C848                                   ; 0C842
    lea.l   loc_0CE0E(pc),a0                            ; 0C844
loc_0C848:
    moveq   #$0,d1                                      ; 0C848
    move.b  $70(a6),d1                                  ; 0C84A energia
    addi.w  #$f,d1                                      ; 0C84E
    andi.w  #$1f0,d1                                    ; 0C852
    lsr.w   #$4,d1                                      ; 0C856
    cmpi.b  #$6,d1                                      ; 0C858
    bcs.b   loc_0C860                                   ; 0C85C
    moveq   #$5,d1                                      ; 0C85E
loc_0C860:
    moveq   #$5,d2                                      ; 0C860
    sub.w   d1,d2                                       ; 0C862
    bra.b   loc_0C888                                   ; 0C864
loc_0C866:
    move.w  (a0),(a2)                                   ; 0C866
    move.w  $2(a0),$2(a2)                               ; 0C868
    move.w  $4(a0),$4(a2)                               ; 0C86E
    move.w  $6(a0),$80(a2)                              ; 0C874
    move.w  $8(a0),$82(a2)                              ; 0C87A
    move.w  $a(a0),$84(a2)                              ; 0C880
    adda.w  d0,a2                                       ; 0C886
loc_0C888:
    dbra    d1,loc_0C866                                ; 0C888
    moveq   #$0,d1                                      ; 0C88C
    bra.b   loc_0C8A0                                   ; 0C88E
loc_0C890:
    move.l  d1,(a2)                                     ; 0C890
    move.w  d1,$4(a2)                                   ; 0C892
    move.l  d1,$80(a2)                                  ; 0C896
    move.w  d1,$84(a2)                                  ; 0C89A
    adda.w  d0,a2                                       ; 0C89E
loc_0C8A0:
    dbra    d2,loc_0C890                                ; 0C8A0
    rts                                                 ; 0C8A4

sub_0C8A6:
    moveq   #$0,d7                                      ; 0C8A6
    move.b  $30(a5),d7                                  ; 0C8A8
    beq.w   loc_0C90C                                   ; 0C8AC
    moveq   #$0,d0                                      ; 0C8B0
    move.b  $37(a5),d0                                  ; 0C8B2
    add.w   d0,d0                                       ; 0C8B6
    add.w   d0,d0                                       ; 0C8B8
    movea.l (a1,d0.w),a1                                ; 0C8BA
    move.w  #$400,d0                                    ; 0C8BE
    movea.l a0,a2                                       ; 0C8C2
    moveq   #$9,d2                                      ; 0C8C4
loc_0C8C6:
    move.b  (a1)+,d0                                    ; 0C8C6
    move.w  d0,(a2)+                                    ; 0C8C8
    dbra    d2,loc_0C8C6                                ; 0C8CA
    lea.l   $80(a0),a0                                  ; 0C8CE
    moveq   #$14,d0                                     ; 0C8D2
    subq.w  #$1,d7                                      ; 0C8D4
    mulu.w  d7,d0                                       ; 0C8D6
    adda.w  d0,a1                                       ; 0C8D8
    move.w  #$400,d0                                    ; 0C8DA
    tst.b   $32(a5)                                     ; 0C8DE
    beq.b   loc_0C8F4                                   ; 0C8E2
    subq.b  #$1,$32(a5)                                 ; 0C8E4
    btst.b  #$1,$32(a5)                                 ; 0C8E8
    bne.b   loc_0C8F4                                   ; 0C8EE
    move.w  #$e00,d0                                    ; 0C8F0
loc_0C8F4:
    moveq   #$1,d1                                      ; 0C8F4
loc_0C8F6:
    movea.l a0,a2                                       ; 0C8F6
    moveq   #$9,d2                                      ; 0C8F8
loc_0C8FA:
    move.b  (a1)+,d0                                    ; 0C8FA
    move.w  d0,(a2)+                                    ; 0C8FC
    dbra    d2,loc_0C8FA                                ; 0C8FE
    lea.l   $80(a0),a0                                  ; 0C902
    dbra    d1,loc_0C8F6                                ; 0C906
    rts                                                 ; 0C90A
loc_0C90C:
    moveq   #$0,d0                                      ; 0C90C
    moveq   #$2,d1                                      ; 0C90E
loc_0C910:
    movea.l a0,a2                                       ; 0C910
    moveq   #$9,d2                                      ; 0C912
loc_0C914:
    move.w  d0,(a2)+                                    ; 0C914
    dbra    d2,loc_0C914                                ; 0C916
    lea.l   $80(a0),a0                                  ; 0C91A
    dbra    d1,loc_0C910                                ; 0C91E
    rts                                                 ; 0C922
