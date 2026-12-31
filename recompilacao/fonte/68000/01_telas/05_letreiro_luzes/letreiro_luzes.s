* Golden Axe (Sega System 16B): Letreiro de luzes feito de sprites com zoom
* $007E2 a $00941

* 64 sprites em grade 8x8; cada letra e um mapa de bits de 8 bytes em $2C50.
tela_letreiro_luzes:
    moveq   #$0,d0                                      ; 007E2
    move.w  d0,$ec2a.w                                  ; 007E4 contador_de_quadros
    move.b  d0,$ec2c.w                                  ; 007E8
    move.b  d0,$ec2d.w                                  ; 007EC
    move.w  #$c51,$ec24.w                               ; 007F0
    bsr.w   sub_00868                                   ; 007F6
    move.w  #$5f6c,$140000.l                            ; 007FA
    bset.b  #$5,$ec18.w                                 ; 00802 controle_de_video
    moveq   #$0,d0                                      ; 00808
    jsr     espera_quadro.l                             ; 0080A Espera a interrupcao de quadro.
loc_00810:
    addq.w  #$1,$ec2a.w                                 ; 00810 contador_de_quadros
    addq.b  #$1,$ec2d.w                                 ; 00814
    cmpi.b  #$1e,$ec2d.w                                ; 00818
    bcs.b   loc_00828                                   ; 0081E
    addq.b  #$1,$ec2c.w                                 ; 00820
    clr.b   $ec2d.w                                     ; 00824
loc_00828:
    lea.l   loc_02C50(pc),a0                            ; 00828
    moveq   #$0,d0                                      ; 0082C
    move.b  $ec2c.w,d0                                  ; 0082E
    divu.w  #$b,d0                                      ; 00832
    swap    d0                                          ; 00836
    add.w   d0,d0                                       ; 00838
    add.w   d0,d0                                       ; 0083A
    add.w   d0,d0                                       ; 0083C
    adda.w  d0,a0                                       ; 0083E
    move.l  a0,$c028.w                                  ; 00840
    jsr     sub_03F04.l                                 ; 00844
    bsr.w   sub_01E7C                                   ; 0084A
    jsr     laco_dos_objetos.l                          ; 0084E 64 objetos de $80 bytes em $C000 e 16 de $40 em $E100.
    moveq   #$0,d0                                      ; 00854
    jsr     espera_quadro.l                             ; 00856 Espera a interrupcao de quadro.
    cmpi.w  #$2b2,$ec2a.w                               ; 0085C contador_de_quadros
    bcs.b   loc_00810                                   ; 00862
    bra.w   sub_00650                                   ; 00864

sub_00868:
    lea.l   $c000.w,a6                                  ; 00868 objetos
    move.w  #$3f,d0                                     ; 0086C
loc_00870:
    move.w  d0,-(a7)                                    ; 00870
    move.w  #$8000,$0.w(a6)                             ; 00872 flags
    lea.l   luz_do_letreiro(pc),a0                      ; 00878
    move.l  a0,$2(a6)                                   ; 0087C manipulador
    move.w  #$63,$6(a6)                                 ; 00880 quadro
    move.b  #$13,$b(a6)                                 ; 00886 paleta
    move.b  #$2,$d(a6)                                  ; 0088C
    move.w  #$10f4,d0                                   ; 00892
    move.w  #$f58,d1                                    ; 00896
    moveq   #$0,d2                                      ; 0089A
    move.b  $8(a6),d2                                   ; 0089C numero_do_slot
    move.w  d2,d3                                       ; 008A0
    andi.w  #$7,d2                                      ; 008A2
    mulu.w  #$18,d2                                     ; 008A6
    sub.w   d2,d0                                       ; 008AA
    move.w  d0,$10(a6)                                  ; 008AC x
    move.w  #$1100,$14(a6)                              ; 008B0 z
    lsr.w   #$3,d3                                      ; 008B6
    mulu.w  #$18,d3                                     ; 008B8
    add.w   d3,d1                                       ; 008BC
    move.w  d1,$18(a6)                                  ; 008BE y
    move.b  #$3f,$e(a6)                                 ; 008C2
    jsr     aloca_paleta.l                              ; 008C8 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    lea.l   $80(a6),a6                                  ; 008CE objeto_acoplado
    move.w  (a7)+,d0                                    ; 008D2
    dbra    d0,loc_00870                                ; 008D4
    rts                                                 ; 008D8

* Aumenta ou diminui o zoom da luz conforme o bit da letra atual.
luz_do_letreiro:
    movea.l $c028.w,a0                                  ; 008DA
    moveq   #$0,d0                                      ; 008DE
    move.b  $8(a6),d0                                   ; 008E0 numero_do_slot
    move.w  d0,d1                                       ; 008E4
    lsr.w   #$3,d0                                      ; 008E6
    adda.w  d0,a0                                       ; 008E8
    andi.w  #$7,d1                                      ; 008EA
    btst.l  d1,(a0)                                     ; 008EE
    beq.b   loc_00904                                   ; 008F0
    subq.b  #$2,$e(a6)                                  ; 008F2
    cmpi.b  #$16,$e(a6)                                 ; 008F6
    bcc.b   loc_00916                                   ; 008FC
    move.b  #$15,$e(a6)                                 ; 008FE
loc_00904:
    addq.b  #$2,$e(a6)                                  ; 00904
    cmpi.b  #$40,$e(a6)                                 ; 00908
    bcs.b   loc_00916                                   ; 0090E
    move.b  #$3f,$e(a6)                                 ; 00910
loc_00916:
    move.w  #$63,$6(a6)                                 ; 00916 quadro
    btst.b  #$5,$e(a6)                                  ; 0091C
    bne.b   loc_0092A                                   ; 00922
    move.w  #$62,$6(a6)                                 ; 00924 quadro
loc_0092A:
    move.w  $10(a6),$2c(a6)                             ; 0092A x; x_base
    move.w  $14(a6),$30(a6)                             ; 00930 z; z_base
    move.w  $18(a6),$34(a6)                             ; 00936 y; y_base
    jmp     desenha_centro.l                            ; 0093C
