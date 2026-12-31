; ====================================================================================================
; Golden Axe (Sega System 16B) - Letreiro de luzes feito de sprites com zoom
; ROM do 68000: $007E2 a $00941
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
; 64 sprites em grade 8x8; cada letra e um mapa de bits de 8 bytes em $2C50.
tela_letreiro_luzes:
    moveq   #$0, d0                                 ; 007E2  7000
    move.w  d0, $ec2a.w                             ; 007E4  31c0ec2a  contador_de_quadros
    move.b  d0, $ec2c.w                             ; 007E8  11c0ec2c
    move.b  d0, $ec2d.w                             ; 007EC  11c0ec2d
    move.w  #$c51, $ec24.w                          ; 007F0  31fc0c51ec24
    bsr.w   sub_00868                               ; 007F6  61000070
    move.w  #$5f6c, $140000.l                       ; 007FA  33fc5f6c00140000
    bset.b  #$5, $ec18.w                            ; 00802  08f80005ec18  controle_de_video
    moveq   #$0, d0                                 ; 00808  7000
    jsr     espera_quadro                           ; 0080A  4eb900003c90  Espera a interrupcao de quadro.
loc_00810:
    addq.w  #$1, $ec2a.w                            ; 00810  5278ec2a  contador_de_quadros
    addq.b  #$1, $ec2d.w                            ; 00814  5238ec2d
    cmpi.b  #$1e, $ec2d.w                           ; 00818  0c38001eec2d
    bcs.b   loc_00828                               ; 0081E  6508
    addq.b  #$1, $ec2c.w                            ; 00820  5238ec2c
    clr.b   $ec2d.w                                 ; 00824  4238ec2d
loc_00828:
    lea.l   $2c50(pc), a0                           ; 00828  41fa2426
    moveq   #$0, d0                                 ; 0082C  7000
    move.b  $ec2c.w, d0                             ; 0082E  1038ec2c
    divu.w  #$b, d0                                 ; 00832  80fc000b
    swap    d0                                      ; 00836  4840
    add.w   d0, d0                                  ; 00838  d040
    add.w   d0, d0                                  ; 0083A  d040
    add.w   d0, d0                                  ; 0083C  d040
    adda.w  d0, a0                                  ; 0083E  d0c0
    move.l  a0, $c028.w                             ; 00840  21c8c028
    jsr     sub_03F04                               ; 00844  4eb900003f04
    bsr.w   sub_01E7C                               ; 0084A  61001630
    jsr     laco_dos_objetos                        ; 0084E  4eb900003cc8  64 objetos de $80 bytes em $C000 e 16 de $40 em $E100.
    moveq   #$0, d0                                 ; 00854  7000
    jsr     espera_quadro                           ; 00856  4eb900003c90  Espera a interrupcao de quadro.
    cmpi.w  #$2b2, $ec2a.w                          ; 0085C  0c7802b2ec2a  contador_de_quadros
    bcs.b   loc_00810                               ; 00862  65ac
    bra.w   sub_00650                               ; 00864  6000fdea

; --------------------------------------------------------------------------------
sub_00868:
    lea.l   $c000.w, a6                             ; 00868  4df8c000  objetos
    move.w  #$3f, d0                                ; 0086C  303c003f
loc_00870:
    move.w  d0, -(a7)                               ; 00870  3f00
    move.w  #$8000, $0(a6)                          ; 00872  3d7c80000000  flags
    lea.l   $8da(pc), a0                            ; 00878  41fa0060
    move.l  a0, $2(a6)                              ; 0087C  2d480002  manipulador
    move.w  #$63, $6(a6)                            ; 00880  3d7c00630006  quadro
    move.b  #$13, $b(a6)                            ; 00886  1d7c0013000b  paleta
    move.b  #$2, $d(a6)                             ; 0088C  1d7c0002000d
    move.w  #$10f4, d0                              ; 00892  303c10f4
    move.w  #$f58, d1                               ; 00896  323c0f58
    moveq   #$0, d2                                 ; 0089A  7400
    move.b  $8(a6), d2                              ; 0089C  142e0008  numero_do_slot
    move.w  d2, d3                                  ; 008A0  3602
    andi.w  #$7, d2                                 ; 008A2  02420007
    mulu.w  #$18, d2                                ; 008A6  c4fc0018
    sub.w   d2, d0                                  ; 008AA  9042
    move.w  d0, $10(a6)                             ; 008AC  3d400010  x
    move.w  #$1100, $14(a6)                         ; 008B0  3d7c11000014  z
    lsr.w   #$3, d3                                 ; 008B6  e64b
    mulu.w  #$18, d3                                ; 008B8  c6fc0018
    add.w   d3, d1                                  ; 008BC  d243
    move.w  d1, $18(a6)                             ; 008BE  3d410018  y
    move.b  #$3f, $e(a6)                            ; 008C2  1d7c003f000e
    jsr     aloca_paleta                            ; 008C8  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    lea.l   $80(a6), a6                             ; 008CE  4dee0080  objeto_acoplado
    move.w  (a7)+, d0                               ; 008D2  301f
    dbra    d0, loc_00870                           ; 008D4  51c8ff9a
    rts                                             ; 008D8  4e75

; --------------------------------------------------------------------------------
; Aumenta ou diminui o zoom da luz conforme o bit da letra atual.
luz_do_letreiro:
    movea.l $c028.w, a0                             ; 008DA  2078c028
    moveq   #$0, d0                                 ; 008DE  7000
    move.b  $8(a6), d0                              ; 008E0  102e0008  numero_do_slot
    move.w  d0, d1                                  ; 008E4  3200
    lsr.w   #$3, d0                                 ; 008E6  e648
    adda.w  d0, a0                                  ; 008E8  d0c0
    andi.w  #$7, d1                                 ; 008EA  02410007
    btst.l  d1, (a0)                                ; 008EE  0310
    beq.b   loc_00904                               ; 008F0  6712
    subq.b  #$2, $e(a6)                             ; 008F2  552e000e
    cmpi.b  #$16, $e(a6)                            ; 008F6  0c2e0016000e
    bcc.b   loc_00916                               ; 008FC  6418
    move.b  #$15, $e(a6)                            ; 008FE  1d7c0015000e
loc_00904:
    addq.b  #$2, $e(a6)                             ; 00904  542e000e
    cmpi.b  #$40, $e(a6)                            ; 00908  0c2e0040000e
    bcs.b   loc_00916                               ; 0090E  6506
    move.b  #$3f, $e(a6)                            ; 00910  1d7c003f000e
loc_00916:
    move.w  #$63, $6(a6)                            ; 00916  3d7c00630006  quadro
    btst.b  #$5, $e(a6)                             ; 0091C  082e0005000e
    bne.b   loc_0092A                               ; 00922  6606
    move.w  #$62, $6(a6)                            ; 00924  3d7c00620006  quadro
loc_0092A:
    move.w  $10(a6), $2c(a6)                        ; 0092A  3d6e0010002c  x; x_base
    move.w  $14(a6), $30(a6)                        ; 00930  3d6e00140030  z; z_base
    move.w  $18(a6), $34(a6)                        ; 00936  3d6e00180034  y; y_base
    jmp     desenha_centro                          ; 0093C  4ef9000042c6
