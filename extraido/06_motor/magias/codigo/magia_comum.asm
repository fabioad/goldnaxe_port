; ====================================================================================================
; Golden Axe (Sega System 16B) - Magia: despacho por personagem e nivel, frascos e particulas
; ROM do 68000: $077B8 a $07D31
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
; Comeca a magia de Ax Battler.
magia_ax:
    lea.l   $7cde(pc), a1                           ; 077B8  43fa0524
    bra.b   loc_077C8                               ; 077BC  600a

; --------------------------------------------------------------------------------
; Comeca a magia de Tyris Flare.
magia_tyris:
    lea.l   $7cf6(pc), a1                           ; 077BE  43fa0536
    bra.b   loc_077C8                               ; 077C2  6004

; --------------------------------------------------------------------------------
; Comeca a magia de Gilius Thunderhead.
magia_gilius:
    lea.l   $7d1a(pc), a1                           ; 077C4  43fa0554
loc_077C8:
    tst.b   $ec9f.w                                 ; 077C8  4a38ec9f  magia_em_curso
    bne.w   loc_078BC                               ; 077CC  660000ee
    bsr.w   sub_0793E                               ; 077D0  6100016c
    exg.l   a2, a6                                  ; 077D4  c54e
    move.w  #$8000, $0(a6)                          ; 077D6  3d7c80000000  flags
    lea.l   $7912(pc), a0                           ; 077DC  41fa0134  dispara_magia
    move.l  a0, $2(a6)                              ; 077E0  2d480002  manipulador
    move.l  a1, $28(a6)                             ; 077E4  2d490028  script
    move.w  a2, $38(a6)                             ; 077E8  3d4a0038  registro_de_ia
    movea.w $38(a2), a0                             ; 077EC  306a0038
    move.b  $30(a0), $22(a6)                        ; 077F0  1d6800300022  estado
    lea.l   $80(a6), a6                             ; 077F6  4dee0080  objeto_acoplado
    moveq   #$0, d5                                 ; 077FA  7a00
    move.b  -$5e(a6), d5                            ; 077FC  1a2effa2
    move.w  d5, d0                                  ; 07800  3005
    move.l  #$400, d6                               ; 07802  2c3c00000400
    addq.w  #$1, d0                                 ; 07808  5240
    divu.w  d0, d6                                  ; 0780A  8cc0
    subq.w  #$1, d5                                 ; 0780C  5345
loc_0780E:
    move.w  #$8000, $0(a6)                          ; 0780E  3d7c80000000  flags
    lea.l   $78c2(pc), a0                           ; 07814  41fa00ac  frasco_da_magia
    move.l  a0, $2(a6)                              ; 07818  2d480002  manipulador
    move.b  #$4a, $b(a6)                            ; 0781C  1d7c004a000b  paleta
    lea.l   $7cc0(pc), a0                           ; 07822  41fa049c  script_07CC0
    move.l  a0, $28(a6)                             ; 07826  2d480028  script
    clr.b   $23(a6)                                 ; 0782A  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 0782E  1d7c00010024  duracao_do_passo
    move.b  d5, $22(a6)                             ; 07834  1d450022  estado
    lea.l   $7cb4(pc), a0                           ; 07838  41fa047a
    movea.w $38(a2), a1                             ; 0783C  326a0038
    moveq   #$0, d0                                 ; 07840  7000
    move.b  $37(a1), d0                             ; 07842  10290037
    add.w   d0, d0                                  ; 07846  d040
    add.w   d0, d0                                  ; 07848  d040
    adda.w  d0, a0                                  ; 0784A  d0c0
    move.w  (a0)+, d0                               ; 0784C  3018
    move.w  (a0), d1                                ; 0784E  3210
    btst.b  #$7, $c(a2)                             ; 07850  082a0007000c
    beq.b   loc_0785A                               ; 07856  6702
    neg.w   d0                                      ; 07858  4440
loc_0785A:
    move.w  $2c(a2), $2c(a6)                        ; 0785A  3d6a002c002c  x_base
    move.w  $30(a2), $30(a6)                        ; 07860  3d6a00300030  z_base
    move.w  $34(a2), $34(a6)                        ; 07866  3d6a00340034  y_base
    add.w   d0, $2c(a6)                             ; 0786C  d16e002c  x_base
    addq.w  #$1, $2c(a6)                            ; 07870  526e002c  x_base
    add.w   d1, $34(a6)                             ; 07874  d36e0034  y_base
    move.w  d5, d0                                  ; 07878  3005
    moveq   #$0, d1                                 ; 0787A  7200
loc_0787C:
    add.w   d6, d1                                  ; 0787C  d246
    dbra    d0, loc_0787C                           ; 0787E  51c8fffc
    subi.w  #$200, d1                               ; 07882  04410200
    move.w  d1, $40(a6)                             ; 07886  3d410040  vel_x
    move.w  #$fb80, $4c(a6)                         ; 0788A  3d7cfb80004c  vel_y
    move.w  #$20, $4e(a6)                           ; 07890  3d7c0020004e
    move.w  #$600, $50(a6)                          ; 07896  3d7c06000050
    jsr     aloca_paleta                            ; 0789C  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    lea.l   $80(a6), a6                             ; 078A2  4dee0080  objeto_acoplado
    dbra    d5, loc_0780E                           ; 078A6  51cdff66
    move.b  #$98, d0                                ; 078AA  103c0098
    jsr     toca_som                                ; 078AE  4eb900003616  Poe o comando D0 na fila $EC40.
    exg.l   a2, a6                                  ; 078B4  c54e
    move.w  #$0, ccr                                ; 078B6  44fc0000
    rts                                             ; 078BA  4e75
loc_078BC:
    move.w  #$1, ccr                                ; 078BC  44fc0001
    rts                                             ; 078C0  4e75

; --------------------------------------------------------------------------------
; Frascos que sobem antes da magia.
frasco_da_magia:
    jsr     restaura_posicao                        ; 078C2  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    cmpi.b  #$2, $24(a6)                            ; 078C8  0c2e00020024  duracao_do_passo
    bne.b   loc_078F4                               ; 078CE  6624
    cmpi.b  #$1, $23(a6)                            ; 078D0  0c2e00010023  passo_do_script
    bcs.b   loc_078EE                               ; 078D6  6516
    bne.b   loc_078F4                               ; 078D8  661a
    clr.w   $50(a6)                                 ; 078DA  426e0050
    clr.w   $4e(a6)                                 ; 078DE  426e004e
    move.b  #$9e, d0                                ; 078E2  103c009e
    jsr     toca_som                                ; 078E6  4eb900003616  Poe o comando D0 na fila $EC40.
    bra.b   loc_078F4                               ; 078EC  6006
loc_078EE:
    move.b  #$1, $d401.w                            ; 078EE  11fc0001d401
loc_078F4:
    jsr     sub_045EC                               ; 078F4  4eb9000045ec
    jsr     integra_x                               ; 078FA  4eb900004594
    jsr     integra_y                               ; 07900  4eb9000045b0
    jsr     script_simples_salvando                 ; 07906  4eb90000be22  Salva a posicao base e cai em $BE34.
    jmp     desenha_base_centro                     ; 0790C  4ef9000041fa

; --------------------------------------------------------------------------------
; Escolhe a rotina de magia pelo nivel.
dispara_magia:
    tst.b   $1(a6)                                  ; 07912  4a2e0001
    bne.b   loc_0791A                               ; 07916  6602
    rts                                             ; 07918  4e75
loc_0791A:
    movea.l $28(a6), a1                             ; 0791A  226e0028  script
    moveq   #$0, d0                                 ; 0791E  7000
    move.b  $22(a6), d0                             ; 07920  102e0022  estado
    add.w   d0, d0                                  ; 07924  d040
    add.w   d0, d0                                  ; 07926  d040
    movea.l (a1, d0.w), a1                          ; 07928  22710000
    move.w  a6, -(a7)                               ; 0792C  3f0e
    movea.w $38(a6), a4                             ; 0792E  386e0038  registro_de_ia
    bsr.b   sub_0793E                               ; 07932  610a
    jsr     (a1)                                    ; 07934  4e91
    movea.w (a7)+, a6                               ; 07936  3c5f
    movea.l $2(a6), a0                              ; 07938  206e0002  manipulador
    jmp     (a0)                                    ; 0793C  4ed0

; --------------------------------------------------------------------------------
sub_0793E:
    lea.l   $d400.w, a2                             ; 0793E  45f8d400
    movea.w a2, a0                                  ; 07942  304a
    moveq   #$0, d2                                 ; 07944  7400
    moveq   #$f, d1                                 ; 07946  720f
loc_07948:
    move.w  #$1f, d0                                ; 07948  303c001f
    move.b  $8(a0), d3                              ; 0794C  16280008
loc_07950:
    move.l  d2, (a0)+                               ; 07950  20c2
    dbra    d0, loc_07950                           ; 07952  51c8fffc
    move.b  d3, -$78(a0)                            ; 07956  1143ff88
    move.b  #$81, -$73(a0)                          ; 0795A  117c0081ff8d
    move.b  #$2, -$77(a0)                           ; 07960  117c0002ff89
    dbra    d1, loc_07948                           ; 07966  51c9ffe0
    rts                                             ; 0796A  4e75

; --------------------------------------------------------------------------------
sub_0796C:
    move.w  $58(a6), d1                             ; 0796C  322e0058  colisao
    sub.w   d0, $58(a6)                             ; 07970  916e0058  colisao
    cmp.w   d2, d1                                  ; 07974  b242
    blt.b   loc_07998                               ; 07976  6d20
    cmp.w   d3, d1                                  ; 07978  b243
    bgt.b   loc_07998                               ; 0797A  6e1c
    jsr     seno_cosseno                            ; 0797C  4eb9000037c4  Tabela de seno.
    muls.w  $56(a6), d1                             ; 07982  c3ee0056
    asr.l   #$8, d1                                 ; 07986  e081
    add.w   d4, d1                                  ; 07988  d244
    move.w  d1, $18(a6)                             ; 0798A  3d410018  y
    jsr     integra_x                               ; 0798E  4eb900004594
    move.w  #$4, ccr                                ; 07994  44fc0004
loc_07998:
    rts                                             ; 07998  4e75

; --------------------------------------------------------------------------------
sub_0799A:
    add.w   $ed32.w, d1                             ; 0799A  d278ed32  camera_x
    move.w  d1, $64(a6)                             ; 0799E  3d410064  espera
    move.w  d3, $66(a6)                             ; 079A2  3d430066  altura_do_degrau
    bsr.b   sub_079D6                               ; 079A6  612e
    sub.w   d0, d4                                  ; 079A8  9840
    move.w  d4, $56(a6)                             ; 079AA  3d440056
    move.w  d0, $68(a6)                             ; 079AE  3d400068  caixa
    rts                                             ; 079B2  4e75

; --------------------------------------------------------------------------------
sub_079B4:
    move.w  $1e(a4), d3                             ; 079B4  362c001e
    move.w  $20(a4), d4                             ; 079B8  382c0020
    add.w   $ed32.w, d1                             ; 079BC  d278ed32  camera_x
    move.w  d1, d2                                  ; 079C0  3401
    bsr.b   sub_079E6                               ; 079C2  6122
    move.w  d0, $20(a6)                             ; 079C4  3d400020
    move.w  d0, $18(a6)                             ; 079C8  3d400018  y
    move.w  d0, $6e(a6)                             ; 079CC  3d40006e
    move.w  d0, $34(a6)                             ; 079D0  3d400034  y_base
    rts                                             ; 079D4  4e75

; --------------------------------------------------------------------------------
sub_079D6:
    move.w  d4, $20(a6)                             ; 079D6  3d440020
    move.w  d4, $18(a6)                             ; 079DA  3d440018  y
    move.w  d4, $6e(a6)                             ; 079DE  3d44006e
    move.w  d4, $34(a6)                             ; 079E2  3d440034  y_base

; --------------------------------------------------------------------------------
sub_079E6:
    move.w  d2, $1c(a6)                             ; 079E6  3d42001c
    move.w  d2, $10(a6)                             ; 079EA  3d420010  x
    move.w  d2, $6a(a6)                             ; 079EE  3d42006a
    move.w  d2, $2c(a6)                             ; 079F2  3d42002c  x_base
    move.w  d3, $1e(a6)                             ; 079F6  3d43001e
    move.w  d3, $14(a6)                             ; 079FA  3d430014  z
    move.w  d3, $6c(a6)                             ; 079FE  3d43006c
    move.w  d3, $30(a6)                             ; 07A02  3d430030  z_base
    add.w   $ed28.w, d0                             ; 07A06  d078ed28
    sub.w   $ecfa.w, d0                             ; 07A0A  9078ecfa
    subi.w  #$1000, d3                              ; 07A0E  04431000
    move.w  d3, d2                                  ; 07A12  3403
    asr.w   #$2, d2                                 ; 07A14  e442
    sub.w   d2, d3                                  ; 07A16  9642
    sub.w   d3, d0                                  ; 07A18  9043
    addi.w  #$1000, d0                              ; 07A1A  06401000
    rts                                             ; 07A1E  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_07A20:
    move.b  $22(a6), d1                             ; 07A20  122e0022  estado
    andi.w  #$7, d1                                 ; 07A24  02410007
    beq.b   loc_07A4E                               ; 07A28  6724
    subq.w  #$1, d1                                 ; 07A2A  5341
loc_07A2C:
    lea.l   -$80(a6), a0                            ; 07A2C  41eeff80
    btst.b  #$3, $0(a0)                             ; 07A30  082800030000
    bne.b   loc_07A3E                               ; 07A36  6606
loc_07A38:
    dbra    d1, loc_07A2C                           ; 07A38  51c9fff2
    rts                                             ; 07A3C  4e75
loc_07A3E:
    move.w  $14(a0), d0                             ; 07A3E  30280014
    sub.w   $14(a6), d0                             ; 07A42  906e0014  z
    bcc.b   loc_07A4A                               ; 07A46  6402
    neg.w   d0                                      ; 07A48  4440
loc_07A4A:
    cmp.w   d2, d0                                  ; 07A4A  b042
    bcs.b   loc_07A38                               ; 07A4C  65ea
loc_07A4E:
    rts                                             ; 07A4E  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_07A50:
    move.w  $10(a6), d0                             ; 07A50  302e0010  x
    bsr.w   sub_07ADE                               ; 07A54  61000088
loc_07A58:
    sub.b   d2, d1                                  ; 07A58  9202
    bls.b   loc_07A66                               ; 07A5A  630a
    adda.w  #$40, a0                                ; 07A5C  d0fc0040
    bsr.w   sub_07B0E                               ; 07A60  610000ac
    bra.b   loc_07A58                               ; 07A64  60f2
loc_07A66:
    neg.b   d1                                      ; 07A66  4401
    rts                                             ; 07A68  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_07A6A:
    move.w  $10(a6), d0                             ; 07A6A  302e0010  x
    bsr.b   sub_07ADE                               ; 07A6E  616e
loc_07A70:
    sub.b   d2, d1                                  ; 07A70  9202
    bls.b   loc_07A66                               ; 07A72  63f2
    suba.w  #$40, a0                                ; 07A74  90fc0040
    bsr.w   sub_07B0E                               ; 07A78  61000094
    bra.b   loc_07A70                               ; 07A7C  60f2

; --------------------------------------------------------------------------------
sub_07A7E:
    move.w  $14(a6), d0                             ; 07A7E  302e0014  z
    andi.w  #$fff8, d0                              ; 07A82  0240fff8
    bsr.b   sub_07AD2                               ; 07A86  614a
loc_07A88:
    sub.b   d2, d1                                  ; 07A88  9202
    bcc.b   loc_07A8E                               ; 07A8A  6402
    neg.b   d1                                      ; 07A8C  4401
loc_07A8E:
    cmpi.b  #$b, d1                                 ; 07A8E  0c01000b
    bcs.b   loc_07A9A                               ; 07A92  6506
    subi.w  #$ff8, d0                               ; 07A94  04400ff8
    rts                                             ; 07A98  4e75
loc_07A9A:
    subq.w  #$1, a0                                 ; 07A9A  5348
    subq.w  #$8, d0                                 ; 07A9C  5140
    bsr.w   sub_07B0E                               ; 07A9E  6100006e
    bra.b   loc_07A88                               ; 07AA2  60e4

; --------------------------------------------------------------------------------
sub_07AA4:
    move.w  $14(a6), d0                             ; 07AA4  302e0014  z
    andi.w  #$fff8, d0                              ; 07AA8  0240fff8
    bsr.b   sub_07AD2                               ; 07AAC  6124
loc_07AAE:
    sub.b   d2, d1                                  ; 07AAE  9202
    bcc.b   loc_07AB4                               ; 07AB0  6402
    neg.b   d1                                      ; 07AB2  4401
loc_07AB4:
    cmpi.b  #$b, d1                                 ; 07AB4  0c01000b
    bcs.b   loc_07AC0                               ; 07AB8  6506
loc_07ABA:
    subi.w  #$1009, d0                              ; 07ABA  04401009
    rts                                             ; 07ABE  4e75
loc_07AC0:
    add.b   d2, d1                                  ; 07AC0  d202
    cmpi.b  #$e0, d1                                ; 07AC2  0c0100e0
    bcc.b   loc_07ABA                               ; 07AC6  64f2
    addq.w  #$1, a0                                 ; 07AC8  5248
    addq.w  #$8, d0                                 ; 07ACA  5040
    bsr.w   sub_07B0E                               ; 07ACC  61000040
    bra.b   loc_07AAE                               ; 07AD0  60dc

; --------------------------------------------------------------------------------
sub_07AD2:
    move.b  (a0), d2                                ; 07AD2  1410
    move.b  $58(a6), d4                             ; 07AD4  182e0058  colisao
    andi.b  #$c0, d4                                ; 07AD8  020400c0
    bne.b   sub_07AE8                               ; 07ADC  660a

; --------------------------------------------------------------------------------
sub_07ADE:
    move.w  $18(a6), d2                             ; 07ADE  342e0018  y
    subi.w  #$e00, d2                               ; 07AE2  04420e00
    lsr.w   #$3, d2                                 ; 07AE6  e64a

; --------------------------------------------------------------------------------
sub_07AE8:
    lea.l   $10c000.l, a0                           ; 07AE8  41f90010c000
    move.w  $14(a6), d1                             ; 07AEE  322e0014  z
    subi.w  #$f80, d1                               ; 07AF2  04410f80
    andi.w  #$1f8, d1                               ; 07AF6  024101f8
    lsr.w   #$3, d1                                 ; 07AFA  e649
    adda.w  d1, a0                                  ; 07AFC  d0c1
    move.w  $10(a6), d1                             ; 07AFE  322e0010  x
    subi.w  #$1000, d1                              ; 07B02  04411000
    andi.w  #$3ff8, d1                              ; 07B06  02413ff8
    lsl.w   #$3, d1                                 ; 07B0A  e749
    adda.w  d1, a0                                  ; 07B0C  d0c1

; --------------------------------------------------------------------------------
sub_07B0E:
    move.w  #$ff, d1                                ; 07B0E  323c00ff
    cmp.b   (a0), d1                                ; 07B12  b210
    bcs.b   loc_07B18                               ; 07B14  6502
    move.b  (a0), d1                                ; 07B16  1210
loc_07B18:
    rts                                             ; 07B18  4e75

; --------------------------------------------------------------------------------
sub_07B1A:
    bsr.b   sub_07B3A                               ; 07B1A  611e
    bsr.w   sub_07C06                               ; 07B1C  610000e8
    bsr.w   sub_07BC8                               ; 07B20  610000a6
    bsr.w   sub_07B8A                               ; 07B24  61000064
    bra.b   loc_07B4C                               ; 07B28  6022

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_07B2A:
    bsr.b   sub_07B3A                               ; 07B2A  610e
    bsr.w   sub_07B8A                               ; 07B2C  6100005c
    bsr.w   sub_07BC8                               ; 07B30  61000096
    bsr.w   sub_07C06                               ; 07B34  610000d0
    bra.b   loc_07B4C                               ; 07B38  6012

; --------------------------------------------------------------------------------
sub_07B3A:
    move.l  (a7)+, d0                               ; 07B3A  201f
    move.w  $52(a6), -(a7)                          ; 07B3C  3f2e0052
    move.w  $54(a6), -(a7)                          ; 07B40  3f2e0054  altura_do_chao
    move.w  $56(a6), -(a7)                          ; 07B44  3f2e0056
    move.l  d0, -(a7)                               ; 07B48  2f00
    rts                                             ; 07B4A  4e75
loc_07B4C:
    move.w  $52(a6), d0                             ; 07B4C  302e0052
    add.w   $64(a6), d0                             ; 07B50  d06e0064  espera
    move.w  d0, $10(a6)                             ; 07B54  3d400010  x
    move.w  d0, $2c(a6)                             ; 07B58  3d40002c  x_base
    move.w  $54(a6), d0                             ; 07B5C  302e0054  altura_do_chao
    add.w   $66(a6), d0                             ; 07B60  d06e0066  altura_do_degrau
    move.w  d0, $14(a6)                             ; 07B64  3d400014  z
    move.w  d0, $30(a6)                             ; 07B68  3d400030  z_base
    move.w  $56(a6), d0                             ; 07B6C  302e0056
    add.w   $68(a6), d0                             ; 07B70  d06e0068  caixa
    move.w  d0, $18(a6)                             ; 07B74  3d400018  y
    move.w  d0, $34(a6)                             ; 07B78  3d400034  y_base
    move.w  (a7)+, $56(a6)                          ; 07B7C  3d5f0056
    move.w  (a7)+, $54(a6)                          ; 07B80  3d5f0054  altura_do_chao
    move.w  (a7)+, $52(a6)                          ; 07B84  3d5f0052
    rts                                             ; 07B88  4e75

; --------------------------------------------------------------------------------
sub_07B8A:
    move.w  $5e(a6), d1                             ; 07B8A  322e005e
    add.w   $58(a6), d1                             ; 07B8E  d26e0058  colisao
    move.w  d1, $58(a6)                             ; 07B92  3d410058  colisao
    jsr     seno_cosseno                            ; 07B96  4eb9000037c4  Tabela de seno.
    move.w  d0, d6                                  ; 07B9C  3c00
    move.w  d1, d7                                  ; 07B9E  3e01
    move.w  $54(a6), d3                             ; 07BA0  362e0054  altura_do_chao
    move.w  $56(a6), d4                             ; 07BA4  382e0056
    muls.w  d3, d0                                  ; 07BA8  c1c3
    muls.w  d4, d1                                  ; 07BAA  c3c4
    sub.l   d1, d0                                  ; 07BAC  9081
    asr.l   #$8, d0                                 ; 07BAE  e080
    move.w  d0, $54(a6)                             ; 07BB0  3d400054  altura_do_chao
    move.w  d6, d0                                  ; 07BB4  3006
    move.w  d7, d1                                  ; 07BB6  3207
    muls.w  d4, d0                                  ; 07BB8  c1c4
    muls.w  d3, d1                                  ; 07BBA  c3c3
    add.l   d1, d0                                  ; 07BBC  d081
    asr.l   #$8, d0                                 ; 07BBE  e080
    neg.w   d0                                      ; 07BC0  4440
    move.w  d0, $56(a6)                             ; 07BC2  3d400056
    rts                                             ; 07BC6  4e75

; --------------------------------------------------------------------------------
sub_07BC8:
    move.w  $60(a6), d1                             ; 07BC8  322e0060
    add.w   $5a(a6), d1                             ; 07BCC  d26e005a
    move.w  d1, $5a(a6)                             ; 07BD0  3d41005a
    jsr     seno_cosseno                            ; 07BD4  4eb9000037c4  Tabela de seno.
    move.w  d0, d6                                  ; 07BDA  3c00
    move.w  d1, d7                                  ; 07BDC  3e01
    move.w  $52(a6), d2                             ; 07BDE  342e0052
    move.w  $56(a6), d4                             ; 07BE2  382e0056
    muls.w  d2, d0                                  ; 07BE6  c1c2
    muls.w  d4, d1                                  ; 07BE8  c3c4
    add.l   d1, d0                                  ; 07BEA  d081
    asr.l   #$8, d0                                 ; 07BEC  e080
    move.w  d0, $52(a6)                             ; 07BEE  3d400052
    move.w  d6, d0                                  ; 07BF2  3006
    move.w  d7, d1                                  ; 07BF4  3207
    muls.w  d4, d0                                  ; 07BF6  c1c4
    muls.w  d2, d1                                  ; 07BF8  c3c2
    sub.l   d1, d0                                  ; 07BFA  9081
    asr.l   #$8, d0                                 ; 07BFC  e080
    neg.w   d0                                      ; 07BFE  4440
    move.w  d0, $56(a6)                             ; 07C00  3d400056
    rts                                             ; 07C04  4e75

; --------------------------------------------------------------------------------
sub_07C06:
    move.w  $62(a6), d1                             ; 07C06  322e0062
    add.w   $5c(a6), d1                             ; 07C0A  d26e005c
    move.w  d1, $5c(a6)                             ; 07C0E  3d41005c
    jsr     seno_cosseno                            ; 07C12  4eb9000037c4  Tabela de seno.
    move.w  d0, d6                                  ; 07C18  3c00
    move.w  d1, d7                                  ; 07C1A  3e01
    move.w  $52(a6), d2                             ; 07C1C  342e0052
    move.w  $54(a6), d3                             ; 07C20  362e0054  altura_do_chao
    muls.w  d2, d0                                  ; 07C24  c1c2
    muls.w  d3, d1                                  ; 07C26  c3c3
    sub.l   d1, d0                                  ; 07C28  9081
    asr.l   #$8, d0                                 ; 07C2A  e080
    move.w  d0, $52(a6)                             ; 07C2C  3d400052
    move.w  d6, d0                                  ; 07C30  3006
    move.w  d7, d1                                  ; 07C32  3207
    muls.w  d3, d0                                  ; 07C34  c1c3
    muls.w  d2, d1                                  ; 07C36  c3c2
    add.l   d1, d0                                  ; 07C38  d081
    asr.l   #$8, d0                                 ; 07C3A  e080
    move.w  d0, $54(a6)                             ; 07C3C  3d400054  altura_do_chao
    rts                                             ; 07C40  4e75

; --------------------------------------------------------------------------------
sub_07C42:
    move.w  d0, $1c(a6)                             ; 07C42  3d40001c
    move.w  d0, $10(a6)                             ; 07C46  3d400010  x
    move.w  d0, $2c(a6)                             ; 07C4A  3d40002c  x_base
    move.w  d1, $1e(a6)                             ; 07C4E  3d41001e
    move.w  d1, $14(a6)                             ; 07C52  3d410014  z
    move.w  d1, $30(a6)                             ; 07C56  3d410030  z_base
    move.w  d2, $20(a6)                             ; 07C5A  3d420020
    move.w  d2, $18(a6)                             ; 07C5E  3d420018  y
    move.w  d2, $34(a6)                             ; 07C62  3d420034  y_base

; --------------------------------------------------------------------------------
sub_07C66:
    move.w  #$8000, $0(a6)                          ; 07C66  3d7c80000000  flags
    move.l  a1, $2(a6)                              ; 07C6C  2d490002  manipulador
    move.l  a0, $28(a6)                             ; 07C70  2d480028  script
    move.b  d6, $22(a6)                             ; 07C74  1d460022  estado
    move.b  d7, $b(a6)                              ; 07C78  1d47000b  paleta
    clr.b   $23(a6)                                 ; 07C7C  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 07C80  1d7c00010024  duracao_do_passo
    movem.l a0-a1, -(a7)                            ; 07C86  48e700c0
    jsr     aloca_paleta                            ; 07C8A  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    movem.l (a7)+, a0-a1                            ; 07C90  4cdf0300
    rts                                             ; 07C94  4e75
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 07C96
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$000F; 07CA6
    dc.w    $FFDC,$000D,$FFDF,$FFF3,$FFEC               ; 07CB6

script_07CC0:                    ; 07CC0  script de 8 bytes por passo, 4 passos
    dc.w    4
    ; dur   4  flags 0  dx    0  dy    0  quadro 1045
    ; dur  32  flags 0  dx    0  dy    0  quadro  517
    ; dur   8  flags 0  dx    0  dy    0  quadro  517
    ; dur   4  flags 0  dx    0  dy    0  quadro 1044
    dc.b    $04,$00,$00,$00,$00,$00,$04,$15
    dc.b    $20,$00,$00,$00,$00,$00,$02,$05
    dc.b    $08,$00,$00,$00,$00,$00,$02,$05
    dc.b    $04,$00,$00,$00,$00,$00,$04,$14
    dc.w    $0000,$7D5E,$0000,$7D5E,$0000,$7D50,$0000,$7D50; 07CE2
    dc.w    $0000,$7D42,$0000,$7D32,$0000,$82F8,$0000,$82F8; 07CF2
    dc.w    $0000,$82F8,$0000,$82F8,$0000,$8466,$0000,$8480; 07D02
    dc.w    $0000,$85C6,$0000,$8526,$0000,$86A6,$0000,$92EC; 07D12
    dc.w    $0000,$94E2,$0000,$94E2,$0000,$936E,$4E71,$4E71; 07D22
