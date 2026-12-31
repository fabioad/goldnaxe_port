; ====================================================================================================
; Golden Axe (Sega System 16B) - Magia de Ax Battler: explosoes, nuvens e pedras
; ROM do 68000: $07D32 a $082F7
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
magia_ax_nivel_6:
    move.b  #$18, $eca0.w                           ; 07D32  11fc0018eca0
    move.b  #$bb, d0                                ; 07D38  103c00bb
    moveq   #$4, d7                                 ; 07D3C  7e04
    bsr.b   sub_07D6A                               ; 07D3E  612a
    bra.b   loc_07D82                               ; 07D40  6040

; --------------------------------------------------------------------------------
magia_ax_nivel_5:
    move.b  #$10, $eca0.w                           ; 07D42  11fc0010eca0
    move.b  #$b8, d0                                ; 07D48  103c00b8
    moveq   #$3, d7                                 ; 07D4C  7e03
    bra.b   sub_07D6A                               ; 07D4E  601a

; --------------------------------------------------------------------------------
magia_ax_niveis_3_e_4:
    move.b  #$8, $eca0.w                            ; 07D50  11fc0008eca0
    move.b  #$b8, d0                                ; 07D56  103c00b8
    moveq   #$2, d7                                 ; 07D5A  7e02
    bra.b   sub_07D6A                               ; 07D5C  600c

; --------------------------------------------------------------------------------
magia_ax_niveis_1_e_2:
    move.b  #$4, $eca0.w                            ; 07D5E  11fc0004eca0
    move.b  #$b7, d0                                ; 07D64  103c00b7
    moveq   #$1, d7                                 ; 07D68  7e01

; --------------------------------------------------------------------------------
sub_07D6A:
    move.w  #$8000, $0(a6)                          ; 07D6A  3d7c80000000  flags
    lea.l   $7e6e(pc), a0                           ; 07D70  41fa00fc
    move.l  a0, $2(a6)                              ; 07D74  2d480002  manipulador
    move.w  d7, $7a(a6)                             ; 07D78  3d47007a
    jmp     toca_som                                ; 07D7C  4ef900003616
loc_07D82:
    moveq   #$0, d6                                 ; 07D82  7c00
    moveq   #$1, d5                                 ; 07D84  7a01
loc_07D86:
    lea.l   $80(a6), a6                             ; 07D86  4dee0080  objeto_acoplado
    lea.l   $7fa0(pc), a1                           ; 07D8A  43fa0214  magia_terra_nuvem_branca
    lea.l   $81d8(pc), a0                           ; 07D8E  41fa0448  script_081D8
    moveq   #$3e, d7                                ; 07D92  7e3e
    bsr.w   sub_07C66                               ; 07D94  6100fed0
    move.l  #$10001, $40(a6)                        ; 07D98  2d7c000100010040  vel_x
    bsr.w   sub_07E4E                               ; 07DA0  610000ac
    move.w  #$4000, $7c(a6)                         ; 07DA4  3d7c4000007c
    lea.l   $820c(pc), a0                           ; 07DAA  41fa0460
    move.l  a0, $38(a6)                             ; 07DAE  2d480038  registro_de_ia
    lea.l   $81f2(pc), a0                           ; 07DB2  41fa043e  script_081F2
    move.l  a0, $3c(a6)                             ; 07DB6  2d48003c
    move.w  $ed32.w, d0                             ; 07DBA  3038ed32  camera_x
    addi.w  #$a0, d0                                ; 07DBE  064000a0
    move.w  d0, $1c(a6)                             ; 07DC2  3d40001c
    move.w  d0, $10(a6)                             ; 07DC6  3d400010  x
    move.w  d0, $2c(a6)                             ; 07DCA  3d40002c  x_base
    jsr     sub_0C0EE                               ; 07DCE  4eb90000c0ee
    lea.l   $80(a6), a6                             ; 07DD4  4dee0080  objeto_acoplado
    addq.w  #$1, d6                                 ; 07DD8  5246
    lea.l   $7fa0(pc), a1                           ; 07DDA  43fa01c4  magia_terra_nuvem_branca
    lea.l   $824c(pc), a0                           ; 07DDE  41fa046c  script_0824C
    moveq   #$3f, d7                                ; 07DE2  7e3f
    move.l  #$20001, $40(a6)                        ; 07DE4  2d7c000200010040  vel_x
    bclr.b  #$7, $d(a6)                             ; 07DEC  08ae0007000d
    bsr.b   sub_07E3E                               ; 07DF2  614a
    move.w  #$4000, $7c(a6)                         ; 07DF4  3d7c4000007c
    lea.l   $8280(pc), a0                           ; 07DFA  41fa0484
    move.l  a0, $38(a6)                             ; 07DFE  2d480038  registro_de_ia
    lea.l   $8266(pc), a0                           ; 07E02  41fa0462  script_08266
    move.l  a0, $3c(a6)                             ; 07E06  2d48003c
    move.w  #$fff8, $4c(a6)                         ; 07E0A  3d7cfff8004c  vel_y
    lea.l   $80(a6), a6                             ; 07E10  4dee0080  objeto_acoplado
    addq.w  #$1, d6                                 ; 07E14  5246
    lea.l   $8060(pc), a1                           ; 07E16  43fa0248  magia_terra_nuvem_amarela
    lea.l   $82c0(pc), a0                           ; 07E1A  41fa04a4  script_082C0
    moveq   #$40, d7                                ; 07E1E  7e40
    move.l  #$10001, $40(a6)                        ; 07E20  2d7c000100010040  vel_x
    bsr.b   sub_07E3E                               ; 07E28  6114
    move.w  #$3000, $7c(a6)                         ; 07E2A  3d7c3000007c
    lea.l   $82da(pc), a0                           ; 07E30  41fa04a8  script_082DA
    move.l  a0, $3c(a6)                             ; 07E34  2d48003c
    dbra    d5, loc_07D86                           ; 07E38  51cdff4c
    rts                                             ; 07E3C  4e75

; --------------------------------------------------------------------------------
sub_07E3E:
    move.w  $90(a2), d0                             ; 07E3E  302a0090
    move.w  $94(a2), d1                             ; 07E42  322a0094
    move.w  $98(a2), d2                             ; 07E46  342a0098
    bsr.w   sub_07C42                               ; 07E4A  6100fdf6

; --------------------------------------------------------------------------------
sub_07E4E:
    tst.w   d5                                      ; 07E4E  4a45
    beq.b   loc_07E5C                               ; 07E50  670a
    move.b  #$80, $c(a6)                            ; 07E52  1d7c0080000c  direcao(b7)/costas(b4)
    neg.l   $40(a6)                                 ; 07E58  44ae0040  vel_x
loc_07E5C:
    rts                                             ; 07E5C  4e75

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_07E5E:
    clr.w   $0(a6)                                  ; 07E5E  426e0000  flags
    jsr     libera_paleta                           ; 07E62  4eb90000400e  Libera a linha de paleta do objeto.
    jmp     oculta_sprite                           ; 07E68  4ef900004400

; --------------------------------------------------------------------------------
sub_07E6E:
    addq.w  #$1, $7e(a6)                            ; 07E6E  526e007e
    cmpi.w  #$d2, $7e(a6)                           ; 07E72  0c6e00d2007e
    bcs.b   loc_07E88                               ; 07E78  650e
    clr.w   $0(a6)                                  ; 07E7A  426e0000  flags
    clr.b   $ec9f.w                                 ; 07E7E  4238ec9f  magia_em_curso
    clr.w   $ed48.w                                 ; 07E82  4278ed48
    rts                                             ; 07E86  4e75
loc_07E88:
    move.w  $ed48.w, $78(a6)                        ; 07E88  3d78ed480078
    move.w  $7a(a6), $ed48.w                        ; 07E8E  31ee007aed48
    btst.b  #$1, $ec2b.w                            ; 07E94  08380001ec2b  contador_de_quadros_baixo
    beq.b   loc_07EA0                               ; 07E9A  6704
    neg.w   $ed48.w                                 ; 07E9C  4478ed48
loc_07EA0:
    cmpi.w  #$4, $7a(a6)                            ; 07EA0  0c6e0004007a
    beq.b   loc_07EB0                               ; 07EA6  6708
    btst.b  #$0, $ec2b.w                            ; 07EA8  08380000ec2b  contador_de_quadros_baixo
    beq.b   loc_07EB2                               ; 07EAE  6702
loc_07EB0:
    rts                                             ; 07EB0  4e75
loc_07EB2:
    lea.l   $80(a6), a5                             ; 07EB2  4bee0080  objeto_acoplado
    moveq   #$0, d6                                 ; 07EB6  7c00
    moveq   #$e, d2                                 ; 07EB8  740e
loc_07EBA:
    tst.w   $0(a5)                                  ; 07EBA  4a6d0000
    bpl.b   loc_07ECC                               ; 07EBE  6a0c
    addq.w  #$1, d6                                 ; 07EC0  5246
    lea.l   $80(a5), a5                             ; 07EC2  4bed0080
    dbra    d2, loc_07EBA                           ; 07EC6  51cafff2
    rts                                             ; 07ECA  4e75
loc_07ECC:
    cmpi.w  #$2, $7a(a6)                            ; 07ECC  0c6e0002007a
    bcs.b   loc_07EDC                               ; 07ED2  6508
    bne.b   loc_07EE8                               ; 07ED4  6612
    cmpi.w  #$9, d6                                 ; 07ED6  0c460009
    bcc.b   loc_07EE8                               ; 07EDA  640c
loc_07EDC:
    move.b  #$b9, d5                                ; 07EDC  1a3c00b9
    moveq   #$3a, d7                                ; 07EE0  7e3a
    lea.l   $81c4(pc), a0                           ; 07EE2  41fa02e0  script_081C4
    bra.b   loc_07EF2                               ; 07EE6  600a
loc_07EE8:
    move.b  #$ba, d5                                ; 07EE8  1a3c00ba
    moveq   #$3b, d7                                ; 07EEC  7e3b
    lea.l   $81ce(pc), a0                           ; 07EEE  41fa02de  script_081CE
loc_07EF2:
    exg.l   a5, a6                                  ; 07EF2  cb4e
    lea.l   $7f7a(pc), a1                           ; 07EF4  43fa0084  magia_terra_explosao
    bsr.w   sub_07C66                               ; 07EF8  6100fd6c
    move.w  $ed32.w, d0                             ; 07EFC  3038ed32  camera_x
    addi.w  #$a0, d0                                ; 07F00  064000a0
    move.w  d0, $10(a6)                             ; 07F04  3d400010  x
    jsr     aleatorio                               ; 07F08  4eb90000465a  Gerador pseudoaleatorio.
    move.w  d0, d7                                  ; 07F0E  3e00
    ext.w   d0                                      ; 07F10  4880
    add.w   d0, $10(a6)                             ; 07F12  d16e0010  x
    cmpa.w  #$d480, a6                              ; 07F16  bcfcd480
    beq.b   loc_07F22                               ; 07F1A  6706
    andi.w  #$3, d0                                 ; 07F1C  02400003
    bne.b   loc_07F2A                               ; 07F20  6608
loc_07F22:
    move.b  d5, d0                                  ; 07F22  1005
    jsr     toca_som                                ; 07F24  4eb900003616  Poe o comando D0 na fila $EC40.
loc_07F2A:
    jsr     sub_0C0EE                               ; 07F2A  4eb90000c0ee
    move.w  $14(a6), d6                             ; 07F30  3c2e0014  z
    lsr.w   #$8, d7                                 ; 07F34  e04f
    ext.w   d7                                      ; 07F36  4887
    add.w   d7, $14(a6)                             ; 07F38  df6e0014  z
loc_07F3C:
    bsr.w   sub_07AE8                               ; 07F3C  6100fbaa
    cmpi.b  #$21, d1                                ; 07F40  0c010021
    bcc.b   loc_07F58                               ; 07F44  6412
    move.w  #$8, d5                                 ; 07F46  3a3c0008
    cmp.w   $14(a6), d6                             ; 07F4A  bc6e0014  z
    bcc.b   loc_07F52                               ; 07F4E  6402
    neg.w   d5                                      ; 07F50  4445
loc_07F52:
    add.w   d5, $14(a6)                             ; 07F52  db6e0014  z
    bra.b   loc_07F3C                               ; 07F56  60e4
loc_07F58:
    lsl.w   #$3, d1                                 ; 07F58  e749
    addi.w  #$e00, d1                               ; 07F5A  06410e00
    move.w  d1, $18(a6)                             ; 07F5E  3d410018  y
    move.w  d1, $20(a6)                             ; 07F62  3d410020
    move.w  d1, $34(a6)                             ; 07F66  3d410034  y_base
    move.w  $14(a6), d0                             ; 07F6A  302e0014  z
    move.w  d0, $30(a6)                             ; 07F6E  3d400030  z_base
    move.w  d0, $1e(a6)                             ; 07F72  3d40001e
    exg.l   a5, a6                                  ; 07F76  cb4e
    rts                                             ; 07F78  4e75

; --------------------------------------------------------------------------------
; Manipulador de objeto.
; Nenhuma referencia a esta rotina foi encontrada na ROM.
magia_terra_explosao:
    move.b  $23(a6), d0                             ; 07F7A  102e0023  passo_do_script
    cmpi.b  #$14, d0                                ; 07F7E  0c000014
    bcc.w   sub_07E5E                               ; 07F82  6400feda
    andi.w  #$fc, d0                                ; 07F86  024000fc
    lsr.b   #$1, d0                                 ; 07F8A  e208
    movea.l $28(a6), a0                             ; 07F8C  206e0028  script
    move.w  (a0, d0.w), $6(a6)                      ; 07F90  3d7000000006  quadro
    addq.b  #$1, $23(a6)                            ; 07F96  522e0023  passo_do_script
    jmp     desenha_base_centro                     ; 07F9A  4ef9000041fa

; --------------------------------------------------------------------------------
; Manipulador de objeto.
; Nenhuma referencia a esta rotina foi encontrada na ROM.
magia_terra_nuvem_branca:
    addq.w  #$1, $7e(a6)                            ; 07FA0  526e007e
    cmpi.w  #$d2, $7e(a6)                           ; 07FA4  0c6e00d2007e
    bcc.w   sub_07E5E                               ; 07FAA  6400feb2
    jsr     restaura_posicao                        ; 07FAE  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    move.w  #$e0, d0                                ; 07FB4  303c00e0
    btst.b  #$7, $d(a6)                             ; 07FB8  082e0007000d
    beq.b   loc_07FFE                               ; 07FBE  673e
    move.w  #$200, d0                               ; 07FC0  303c0200
    cmpi.w  #$2000, $7c(a6)                         ; 07FC4  0c6e2000007c
    bcc.b   loc_07FFE                               ; 07FCA  6432
    move.w  #$80, d0                                ; 07FCC  303c0080
    cmpi.w  #$1000, $7c(a6)                         ; 07FD0  0c6e1000007c
    bcc.b   loc_07FFE                               ; 07FD6  6426
    cmpa.w  #$d480, a6                              ; 07FD8  bcfcd480
    bne.b   loc_07FE2                               ; 07FDC  6604
    bsr.w   sub_080D6                               ; 07FDE  610000f6
loc_07FE2:
    move.w  #$fff0, $4c(a6)                         ; 07FE2  3d7cfff0004c  vel_y
    move.w  #$40, d0                                ; 07FE8  303c0040
    cmpi.w  #$800, $7c(a6)                          ; 07FEC  0c6e0800007c
    bcc.b   loc_07FFE                               ; 07FF2  640a
    move.w  #$ffe8, $4c(a6)                         ; 07FF4  3d7cffe8004c  vel_y
    move.w  #$10, d0                                ; 07FFA  303c0010
loc_07FFE:
    sub.w   d0, $7c(a6)                             ; 07FFE  916e007c
    bpl.b   loc_08008                               ; 08002  6a04
    clr.w   $7c(a6)                                 ; 08004  426e007c
loc_08008:
    cmpi.w  #$2000, $7c(a6)                         ; 08008  0c6e2000007c
    bcc.b   loc_08022                               ; 0800E  6412
    tas.b   $78(a6)                                 ; 08010  4aee0078
    bne.b   loc_08022                               ; 08014  660c
    move.l  $3c(a6), $28(a6)                        ; 08016  2d6e003c0028  script
    move.w  $42(a6), $40(a6)                        ; 0801C  3d6e00420040  acel_x; vel_x
loc_08022:
    move.b  $7c(a6), $e(a6)                         ; 08022  1d6e007c000e
    jsr     integra_y                               ; 08028  4eb9000045b0
    jsr     script_simples_salvando                 ; 0802E  4eb90000be22  Salva a posicao base e cai em $BE34.
    move.w  $40(a6), d0                             ; 08034  302e0040  vel_x
    add.w   d0, $10(a6)                             ; 08038  d16e0010  x
    movea.l $38(a6), a0                             ; 0803C  206e0038  registro_de_ia
    move.b  $e(a6), d0                              ; 08040  102e000e
    andi.w  #$3f, d0                                ; 08044  0240003f
    move.b  (a0, d0.w), d0                          ; 08048  10300000
    ext.w   d0                                      ; 0804C  4880
    add.w   d0, $18(a6)                             ; 0804E  d16e0018  y
    move.w  $d478.w, d0                             ; 08052  3038d478
    add.w   d0, $18(a6)                             ; 08056  d16e0018  y
    jmp     desenha_lado                            ; 0805A  4ef90000426a

; --------------------------------------------------------------------------------
; Manipulador de objeto.
; Nenhuma referencia a esta rotina foi encontrada na ROM.
magia_terra_nuvem_amarela:
    addq.w  #$1, $7e(a6)                            ; 08060  526e007e
    cmpi.w  #$d2, $7e(a6)                           ; 08064  0c6e00d2007e
    bcc.w   sub_07E5E                               ; 0806A  6400fdf2
    jsr     restaura_posicao                        ; 0806E  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    move.w  #$80, d0                                ; 08074  303c0080
    cmpi.w  #$2000, $7c(a6)                         ; 08078  0c6e2000007c
    bcc.b   loc_08090                               ; 0807E  6410
    move.w  #$30, d0                                ; 08080  303c0030
    cmpi.w  #$1000, $7c(a6)                         ; 08084  0c6e1000007c
    bcc.b   loc_08090                               ; 0808A  6404
    move.w  #$28, d0                                ; 0808C  303c0028
loc_08090:
    sub.w   d0, $7c(a6)                             ; 08090  916e007c
    bpl.b   loc_0809A                               ; 08094  6a04
    clr.w   $7c(a6)                                 ; 08096  426e007c
loc_0809A:
    cmpi.w  #$2000, $7c(a6)                         ; 0809A  0c6e2000007c
    bcc.b   loc_080B4                               ; 080A0  6412
    tas.b   $78(a6)                                 ; 080A2  4aee0078
    bne.b   loc_080B4                               ; 080A6  660c
    move.l  $3c(a6), $28(a6)                        ; 080A8  2d6e003c0028  script
    move.w  $42(a6), $40(a6)                        ; 080AE  3d6e00420040  acel_x; vel_x
loc_080B4:
    move.b  $7c(a6), $e(a6)                         ; 080B4  1d6e007c000e
    jsr     script_simples_salvando                 ; 080BA  4eb90000be22  Salva a posicao base e cai em $BE34.
    move.w  $40(a6), d0                             ; 080C0  302e0040  vel_x
    add.w   d0, $10(a6)                             ; 080C4  d16e0010  x
    move.w  $d478.w, d0                             ; 080C8  3038d478
    add.w   d0, $18(a6)                             ; 080CC  d16e0018  y
    jmp     desenha_lado                            ; 080D0  4ef90000426a

; --------------------------------------------------------------------------------
sub_080D6:
    lea.l   $d780.w, a5                             ; 080D6  4bf8d780
    moveq   #$0, d6                                 ; 080DA  7c00
    moveq   #$8, d2                                 ; 080DC  7408
loc_080DE:
    tst.w   $0(a5)                                  ; 080DE  4a6d0000
    bpl.b   loc_080F0                               ; 080E2  6a0c
    addq.w  #$1, d6                                 ; 080E4  5246
    lea.l   $80(a5), a5                             ; 080E6  4bed0080
    dbra    d2, loc_080DE                           ; 080EA  51cafff2
    rts                                             ; 080EE  4e75
loc_080F0:
    exg.l   a5, a6                                  ; 080F0  cb4e
    jsr     aleatorio                               ; 080F2  4eb90000465a  Gerador pseudoaleatorio.
    andi.w  #$7, d0                                 ; 080F8  02400007
    bne.w   loc_081A2                               ; 080FC  660000a4
    cmpa.w  #$d780, a6                              ; 08100  bcfcd780
    beq.b   loc_0810C                               ; 08104  6706
    btst.b  #$0, d1                                 ; 08106  08010000
    bne.b   loc_08116                               ; 0810A  660a
loc_0810C:
    move.b  #$bd, d0                                ; 0810C  103c00bd
    jsr     toca_som                                ; 08110  4eb900003616  Poe o comando D0 na fila $EC40.
loc_08116:
    lea.l   $8c04(pc), a1                           ; 08116  43fa0aec  magia_terra_pedra_a
    moveq   #$41, d7                                ; 0811A  7e41
    move.b  #$1f, $e(a6)                            ; 0811C  1d7c001f000e
    move.w  $10(a5), d2                             ; 08122  342d0010
    move.w  $14(a5), d3                             ; 08126  362d0014
    move.w  $18(a5), d4                             ; 0812A  382d0018
    addq.w  #$2, d3                                 ; 0812E  5443
    subi.w  #$40, d4                                ; 08130  04440040
    movem.w d2-d4, -(a7)                            ; 08134  48a73800
    bsr.w   sub_07C42                               ; 08138  6100fb08
    movem.w (a7)+, d2-d4                            ; 0813C  4c9f001c
    move.l  $ec14.w, d1                             ; 08140  2238ec14
    move.w  #$db, $6(a6)                            ; 08144  3d7c00db0006  quadro
    btst.b  #$c, d1                                 ; 0814A  0801000c
    beq.b   loc_08156                               ; 0814E  6706
    move.w  #$dc, $6(a6)                            ; 08150  3d7c00dc0006  quadro
loc_08156:
    btst.b  #$d, d1                                 ; 08156  0801000d
    beq.b   loc_08162                               ; 0815A  6706
    bset.b  #$0, $0(a6)                             ; 0815C  08ee00000000  flags
loc_08162:
    move.l  d1, d0                                  ; 08162  2001
    ror.w   #$4, d1                                 ; 08164  e859
    swap    d0                                      ; 08166  4840
    andi.w  #$1ff, d1                               ; 08168  024101ff
    subi.w  #$60, d1                                ; 0816C  04410060
    andi.w  #$ff, d0                                ; 08170  024000ff
    subi.w  #$40, d0                                ; 08174  04400040
    jsr     sub_0799A                               ; 08178  4eb90000799a
    clr.w   $58(a6)                                 ; 0817E  426e0058  colisao
    tst.w   d4                                      ; 08182  4a44
    bpl.b   loc_08194                               ; 08184  6a0e
    move.w  #$80, $58(a6)                           ; 08186  3d7c00800058  colisao
    lea.l   $8c16(pc), a0                           ; 0818C  41fa0a88  magia_terra_pedra_b
    move.l  a0, $2(a6)                              ; 08190  2d480002  manipulador
loc_08194:
    move.w  $64(a6), d2                             ; 08194  342e0064  espera
    sub.w   $2c(a6), d2                             ; 08198  946e002c  x_base
    asl.w   #$3, d2                                 ; 0819C  e742
    move.w  d2, $40(a6)                             ; 0819E  3d420040  vel_x
loc_081A2:
    exg.l   a5, a6                                  ; 081A2  cb4e
    rts                                             ; 081A4  4e75
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 081A6
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71   ; 081B6

script_081C4:                    ; 081C4  script de 2 bytes por passo, 5 passos
    ; dur   4  flags 0  dx    0  dy    0  quadro  378
    ; dur   4  flags 0  dx    0  dy    0  quadro  379
    ; dur   4  flags 0  dx    0  dy    0  quadro  380
    ; dur   4  flags 0  dx    0  dy    0  quadro  381
    ; dur   4  flags 0  dx    0  dy    0  quadro  382
    dc.b    $01,$7A
    dc.b    $01,$7B
    dc.b    $01,$7C
    dc.b    $01,$7D
    dc.b    $01,$7E

script_081CE:                    ; 081CE  script de 2 bytes por passo, 5 passos
    ; dur   4  flags 0  dx    0  dy    0  quadro  383
    ; dur   4  flags 0  dx    0  dy    0  quadro  384
    ; dur   4  flags 0  dx    0  dy    0  quadro  385
    ; dur   4  flags 0  dx    0  dy    0  quadro  386
    ; dur   4  flags 0  dx    0  dy    0  quadro  387
    dc.b    $01,$7F
    dc.b    $01,$80
    dc.b    $01,$81
    dc.b    $01,$82
    dc.b    $01,$83

script_081D8:                    ; 081D8  script de 8 bytes por passo, 3 passos
    dc.w    3
    ; dur   5  flags 0  dx    0  dy    0  quadro  212
    ; dur   5  flags 0  dx    0  dy    0  quadro  210
    ; dur   5  flags 0  dx    0  dy    0  quadro  211
    dc.b    $05,$00,$00,$00,$00,$00,$00,$D4
    dc.b    $05,$00,$00,$00,$00,$00,$00,$D2
    dc.b    $05,$00,$00,$00,$00,$00,$00,$D3

script_081F2:                    ; 081F2  script de 8 bytes por passo, 3 passos
    dc.w    3
    ; dur   5  flags 0  dx    0  dy    0  quadro  597
    ; dur   5  flags 0  dx    0  dy    0  quadro  595
    ; dur   5  flags 0  dx    0  dy    0  quadro  596
    dc.b    $05,$00,$00,$00,$00,$00,$02,$55
    dc.b    $05,$00,$00,$00,$00,$00,$02,$53
    dc.b    $05,$00,$00,$00,$00,$00,$02,$54
    dc.w    $BABC,$BDBF,$C1C3,$C5C6,$C8C9,$CBCC,$CDCF,$D0D0; 0820C
    dc.w    $D1D2,$D3D4,$D5D6,$D6D7,$D8D8,$D9DA,$DBDC,$DBDC; 0821C
    dc.w    $DCDC,$DDDE,$DFDF,$E0E0,$E0E1,$E1E2,$E3E3,$E4E5; 0822C
    dc.w    $E6E6,$E7E7,$E8E8,$E9E9,$EAE9,$EAEA,$EBEB,$ECEC; 0823C

script_0824C:                    ; 0824C  script de 8 bytes por passo, 3 passos
    dc.w    3
    ; dur   4  flags 0  dx    0  dy    0  quadro  215
    ; dur   4  flags 0  dx    0  dy    0  quadro  213
    ; dur   4  flags 0  dx    0  dy    0  quadro  214
    dc.b    $04,$00,$00,$00,$00,$00,$00,$D7
    dc.b    $04,$00,$00,$00,$00,$00,$00,$D5
    dc.b    $04,$00,$00,$00,$00,$00,$00,$D6

script_08266:                    ; 08266  script de 8 bytes por passo, 3 passos
    dc.w    3
    ; dur   4  flags 0  dx    0  dy    0  quadro  600
    ; dur   4  flags 0  dx    0  dy    0  quadro  598
    ; dur   4  flags 0  dx    0  dy    0  quadro  599
    dc.b    $04,$00,$00,$00,$00,$00,$02,$58
    dc.b    $04,$00,$00,$00,$00,$00,$02,$56
    dc.b    $04,$00,$00,$00,$00,$00,$02,$57
    dc.w    $E9E9,$EBEB,$ECEC,$ECED,$EDED,$EEEE,$EEEE,$EFEF; 08280
    dc.w    $EFF0,$F1F1,$F1F1,$F1F1,$F3F3,$F3F2,$F2F3,$F4F4; 08290
    dc.w    $F3F3,$F4F4,$F3F5,$F5F4,$F4F5,$F5F6,$F5F5,$F6F6; 082A0
    dc.w    $F6F6,$F6F5,$F7F7,$F7F7,$F7F6,$F6F6,$F6F6,$F6F6; 082B0

script_082C0:                    ; 082C0  script de 8 bytes por passo, 3 passos
    dc.w    3
    ; dur   5  flags 0  dx    0  dy    0  quadro  218
    ; dur   5  flags 0  dx    0  dy    0  quadro  216
    ; dur   5  flags 0  dx    0  dy    0  quadro  217
    dc.b    $05,$00,$00,$00,$00,$00,$00,$DA
    dc.b    $05,$00,$00,$00,$00,$00,$00,$D8
    dc.b    $05,$00,$00,$00,$00,$00,$00,$D9

script_082DA:                    ; 082DA  script de 8 bytes por passo, 3 passos
    dc.w    3
    ; dur   5  flags 0  dx    0  dy    0  quadro  603
    ; dur   5  flags 0  dx    0  dy    0  quadro  601
    ; dur   5  flags 0  dx    0  dy    0  quadro  602
    dc.b    $05,$00,$00,$00,$00,$00,$02,$5B
    dc.b    $05,$00,$00,$00,$00,$00,$02,$59
    dc.b    $05,$00,$00,$00,$00,$00,$02,$5A
    dc.w    $4E71,$4E71                                 ; 082F4
