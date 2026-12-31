* Golden Axe (Sega System 16B): Magia de Ax Battler: explosoes, nuvens e pedras
* $07D32 a $082F7

magia_ax_nivel_6:
    move.b  #$18,$eca0.w                                ; 07D32
    move.b  #$bb,d0                                     ; 07D38
    moveq   #$4,d7                                      ; 07D3C
    bsr.b   sub_07D6A                                   ; 07D3E
    bra.b   loc_07D82                                   ; 07D40

magia_ax_nivel_5:
    move.b  #$10,$eca0.w                                ; 07D42
    move.b  #$b8,d0                                     ; 07D48
    moveq   #$3,d7                                      ; 07D4C
    bra.b   sub_07D6A                                   ; 07D4E

magia_ax_niveis_3_e_4:
    move.b  #$8,$eca0.w                                 ; 07D50
    move.b  #$b8,d0                                     ; 07D56
    moveq   #$2,d7                                      ; 07D5A
    bra.b   sub_07D6A                                   ; 07D5C

magia_ax_niveis_1_e_2:
    move.b  #$4,$eca0.w                                 ; 07D5E
    move.b  #$b7,d0                                     ; 07D64
    moveq   #$1,d7                                      ; 07D68

sub_07D6A:
    move.w  #$8000,$0.w(a6)                             ; 07D6A flags
    lea.l   sub_07E6E(pc),a0                            ; 07D70
    move.l  a0,$2(a6)                                   ; 07D74 manipulador
    move.w  d7,$7a(a6)                                  ; 07D78
    jmp     toca_som.l                                  ; 07D7C
loc_07D82:
    moveq   #$0,d6                                      ; 07D82
    moveq   #$1,d5                                      ; 07D84
loc_07D86:
    lea.l   $80(a6),a6                                  ; 07D86 objeto_acoplado
    lea.l   magia_terra_nuvem_branca(pc),a1             ; 07D8A magia_terra_nuvem_branca
    lea.l   script_081D8(pc),a0                         ; 07D8E script_081D8
    moveq   #$3e,d7                                     ; 07D92
    bsr.w   sub_07C66                                   ; 07D94
    move.l  #$10001,$40(a6)                             ; 07D98 vel_x
    bsr.w   sub_07E4E                                   ; 07DA0
    move.w  #$4000,$7c(a6)                              ; 07DA4
    lea.l   loc_0820C(pc),a0                            ; 07DAA
    move.l  a0,$38(a6)                                  ; 07DAE registro_de_ia
    lea.l   script_081F2(pc),a0                         ; 07DB2 script_081F2
    move.l  a0,$3c(a6)                                  ; 07DB6
    move.w  $ed32.w,d0                                  ; 07DBA camera_x
    addi.w  #$a0,d0                                     ; 07DBE
    move.w  d0,$1c(a6)                                  ; 07DC2
    move.w  d0,$10(a6)                                  ; 07DC6 x
    move.w  d0,$2c(a6)                                  ; 07DCA x_base
    jsr     sub_0C0EE.l                                 ; 07DCE
    lea.l   $80(a6),a6                                  ; 07DD4 objeto_acoplado
    addq.w  #$1,d6                                      ; 07DD8
    lea.l   magia_terra_nuvem_branca(pc),a1             ; 07DDA magia_terra_nuvem_branca
    lea.l   script_0824C(pc),a0                         ; 07DDE script_0824C
    moveq   #$3f,d7                                     ; 07DE2
    move.l  #$20001,$40(a6)                             ; 07DE4 vel_x
    bclr.b  #$7,$d(a6)                                  ; 07DEC
    bsr.b   sub_07E3E                                   ; 07DF2
    move.w  #$4000,$7c(a6)                              ; 07DF4
    lea.l   loc_08280(pc),a0                            ; 07DFA
    move.l  a0,$38(a6)                                  ; 07DFE registro_de_ia
    lea.l   script_08266(pc),a0                         ; 07E02 script_08266
    move.l  a0,$3c(a6)                                  ; 07E06
    move.w  #$fff8,$4c(a6)                              ; 07E0A vel_y
    lea.l   $80(a6),a6                                  ; 07E10 objeto_acoplado
    addq.w  #$1,d6                                      ; 07E14
    lea.l   magia_terra_nuvem_amarela(pc),a1            ; 07E16 magia_terra_nuvem_amarela
    lea.l   script_082C0(pc),a0                         ; 07E1A script_082C0
    moveq   #$40,d7                                     ; 07E1E
    move.l  #$10001,$40(a6)                             ; 07E20 vel_x
    bsr.b   sub_07E3E                                   ; 07E28
    move.w  #$3000,$7c(a6)                              ; 07E2A
    lea.l   script_082DA(pc),a0                         ; 07E30 script_082DA
    move.l  a0,$3c(a6)                                  ; 07E34
    dbra    d5,loc_07D86                                ; 07E38
    rts                                                 ; 07E3C

sub_07E3E:
    move.w  $90(a2),d0                                  ; 07E3E
    move.w  $94(a2),d1                                  ; 07E42
    move.w  $98(a2),d2                                  ; 07E46
    bsr.w   sub_07C42                                   ; 07E4A

sub_07E4E:
    tst.w   d5                                          ; 07E4E
    beq.b   loc_07E5C                                   ; 07E50
    move.b  #$80,$c(a6)                                 ; 07E52 direcao(b7)/costas(b4)
    neg.l   $40(a6)                                     ; 07E58 vel_x
loc_07E5C:
    rts                                                 ; 07E5C

sub_07E5E:
    clr.w   $0.w(a6)                                    ; 07E5E flags
    jsr     libera_paleta.l                             ; 07E62 Libera a linha de paleta do objeto.
    jmp     oculta_sprite.l                             ; 07E68

sub_07E6E:
    addq.w  #$1,$7e(a6)                                 ; 07E6E
    cmpi.w  #$d2,$7e(a6)                                ; 07E72
    bcs.b   loc_07E88                                   ; 07E78
    clr.w   $0.w(a6)                                    ; 07E7A flags
    clr.b   $ec9f.w                                     ; 07E7E magia_em_curso
    clr.w   $ed48.w                                     ; 07E82
    rts                                                 ; 07E86
loc_07E88:
    move.w  $ed48.w,$78(a6)                             ; 07E88
    move.w  $7a(a6),$ed48.w                             ; 07E8E
    btst.b  #$1,$ec2b.w                                 ; 07E94 contador_de_quadros_baixo
    beq.b   loc_07EA0                                   ; 07E9A
    neg.w   $ed48.w                                     ; 07E9C
loc_07EA0:
    cmpi.w  #$4,$7a(a6)                                 ; 07EA0
    beq.b   loc_07EB0                                   ; 07EA6
    btst.b  #$0,$ec2b.w                                 ; 07EA8 contador_de_quadros_baixo
    beq.b   loc_07EB2                                   ; 07EAE
loc_07EB0:
    rts                                                 ; 07EB0
loc_07EB2:
    lea.l   $80(a6),a5                                  ; 07EB2 objeto_acoplado
    moveq   #$0,d6                                      ; 07EB6
    moveq   #$e,d2                                      ; 07EB8
loc_07EBA:
    tst.w   $0.w(a5)                                    ; 07EBA
    bpl.b   loc_07ECC                                   ; 07EBE
    addq.w  #$1,d6                                      ; 07EC0
    lea.l   $80(a5),a5                                  ; 07EC2
    dbra    d2,loc_07EBA                                ; 07EC6
    rts                                                 ; 07ECA
loc_07ECC:
    cmpi.w  #$2,$7a(a6)                                 ; 07ECC
    bcs.b   loc_07EDC                                   ; 07ED2
    bne.b   loc_07EE8                                   ; 07ED4
    cmpi.w  #$9,d6                                      ; 07ED6
    bcc.b   loc_07EE8                                   ; 07EDA
loc_07EDC:
    move.b  #$b9,d5                                     ; 07EDC
    moveq   #$3a,d7                                     ; 07EE0
    lea.l   script_081C4(pc),a0                         ; 07EE2 script_081C4
    bra.b   loc_07EF2                                   ; 07EE6
loc_07EE8:
    move.b  #$ba,d5                                     ; 07EE8
    moveq   #$3b,d7                                     ; 07EEC
    lea.l   script_081CE(pc),a0                         ; 07EEE script_081CE
loc_07EF2:
    exg     a5,a6                                       ; 07EF2
    lea.l   magia_terra_explosao(pc),a1                 ; 07EF4 magia_terra_explosao
    bsr.w   sub_07C66                                   ; 07EF8
    move.w  $ed32.w,d0                                  ; 07EFC camera_x
    addi.w  #$a0,d0                                     ; 07F00
    move.w  d0,$10(a6)                                  ; 07F04 x
    jsr     aleatorio.l                                 ; 07F08 Gerador pseudoaleatorio.
    move.w  d0,d7                                       ; 07F0E
    ext.w   d0                                          ; 07F10
    add.w   d0,$10(a6)                                  ; 07F12 x
    cmpa.w  #$d480,a6                                   ; 07F16
    beq.b   loc_07F22                                   ; 07F1A
    andi.w  #$3,d0                                      ; 07F1C
    bne.b   loc_07F2A                                   ; 07F20
loc_07F22:
    move.b  d5,d0                                       ; 07F22
    jsr     toca_som.l                                  ; 07F24 Poe o comando D0 na fila $EC40.
loc_07F2A:
    jsr     sub_0C0EE.l                                 ; 07F2A
    move.w  $14(a6),d6                                  ; 07F30 z
    lsr.w   #$8,d7                                      ; 07F34
    ext.w   d7                                          ; 07F36
    add.w   d7,$14(a6)                                  ; 07F38 z
loc_07F3C:
    bsr.w   sub_07AE8                                   ; 07F3C
    cmpi.b  #$21,d1                                     ; 07F40
    bcc.b   loc_07F58                                   ; 07F44
    move.w  #$8,d5                                      ; 07F46
    cmp.w   $14(a6),d6                                  ; 07F4A z
    bcc.b   loc_07F52                                   ; 07F4E
    neg.w   d5                                          ; 07F50
loc_07F52:
    add.w   d5,$14(a6)                                  ; 07F52 z
    bra.b   loc_07F3C                                   ; 07F56
loc_07F58:
    lsl.w   #$3,d1                                      ; 07F58
    addi.w  #$e00,d1                                    ; 07F5A
    move.w  d1,$18(a6)                                  ; 07F5E y
    move.w  d1,$20(a6)                                  ; 07F62
    move.w  d1,$34(a6)                                  ; 07F66 y_base
    move.w  $14(a6),d0                                  ; 07F6A z
    move.w  d0,$30(a6)                                  ; 07F6E z_base
    move.w  d0,$1e(a6)                                  ; 07F72
    exg     a5,a6                                       ; 07F76
    rts                                                 ; 07F78

* Manipulador de objeto.
magia_terra_explosao:
    move.b  $23(a6),d0                                  ; 07F7A passo_do_script
    cmpi.b  #$14,d0                                     ; 07F7E
    bcc.w   sub_07E5E                                   ; 07F82
    andi.w  #$fc,d0                                     ; 07F86
    lsr.b   #$1,d0                                      ; 07F8A
    movea.l $28(a6),a0                                  ; 07F8C script
    move.w  (a0,d0.w),$6(a6)                            ; 07F90 quadro
    addq.b  #$1,$23(a6)                                 ; 07F96 passo_do_script
    jmp     desenha_base_centro.l                       ; 07F9A

* Manipulador de objeto.
magia_terra_nuvem_branca:
    addq.w  #$1,$7e(a6)                                 ; 07FA0
    cmpi.w  #$d2,$7e(a6)                                ; 07FA4
    bcc.w   sub_07E5E                                   ; 07FAA
    jsr     restaura_posicao.l                          ; 07FAE Volta a posicao base antes do deslocamento do script.
    move.w  #$e0,d0                                     ; 07FB4
    btst.b  #$7,$d(a6)                                  ; 07FB8
    beq.b   loc_07FFE                                   ; 07FBE
    move.w  #$200,d0                                    ; 07FC0
    cmpi.w  #$2000,$7c(a6)                              ; 07FC4
    bcc.b   loc_07FFE                                   ; 07FCA
    move.w  #$80,d0                                     ; 07FCC
    cmpi.w  #$1000,$7c(a6)                              ; 07FD0
    bcc.b   loc_07FFE                                   ; 07FD6
    cmpa.w  #$d480,a6                                   ; 07FD8
    bne.b   loc_07FE2                                   ; 07FDC
    bsr.w   sub_080D6                                   ; 07FDE
loc_07FE2:
    move.w  #$fff0,$4c(a6)                              ; 07FE2 vel_y
    move.w  #$40,d0                                     ; 07FE8
    cmpi.w  #$800,$7c(a6)                               ; 07FEC
    bcc.b   loc_07FFE                                   ; 07FF2
    move.w  #$ffe8,$4c(a6)                              ; 07FF4 vel_y
    move.w  #$10,d0                                     ; 07FFA
loc_07FFE:
    sub.w   d0,$7c(a6)                                  ; 07FFE
    bpl.b   loc_08008                                   ; 08002
    clr.w   $7c(a6)                                     ; 08004
loc_08008:
    cmpi.w  #$2000,$7c(a6)                              ; 08008
    bcc.b   loc_08022                                   ; 0800E
    tas.b   $78(a6)                                     ; 08010
    bne.b   loc_08022                                   ; 08014
    move.l  $3c(a6),$28(a6)                             ; 08016 script
    move.w  $42(a6),$40(a6)                             ; 0801C acel_x; vel_x
loc_08022:
    move.b  $7c(a6),$e(a6)                              ; 08022
    jsr     integra_y.l                                 ; 08028
    jsr     script_simples_salvando.l                   ; 0802E Salva a posicao base e cai em $BE34.
    move.w  $40(a6),d0                                  ; 08034 vel_x
    add.w   d0,$10(a6)                                  ; 08038 x
    movea.l $38(a6),a0                                  ; 0803C registro_de_ia
    move.b  $e(a6),d0                                   ; 08040
    andi.w  #$3f,d0                                     ; 08044
    move.b  (a0,d0.w),d0                                ; 08048
    ext.w   d0                                          ; 0804C
    add.w   d0,$18(a6)                                  ; 0804E y
    move.w  $d478.w,d0                                  ; 08052
    add.w   d0,$18(a6)                                  ; 08056 y
    jmp     desenha_lado.l                              ; 0805A

* Manipulador de objeto.
magia_terra_nuvem_amarela:
    addq.w  #$1,$7e(a6)                                 ; 08060
    cmpi.w  #$d2,$7e(a6)                                ; 08064
    bcc.w   sub_07E5E                                   ; 0806A
    jsr     restaura_posicao.l                          ; 0806E Volta a posicao base antes do deslocamento do script.
    move.w  #$80,d0                                     ; 08074
    cmpi.w  #$2000,$7c(a6)                              ; 08078
    bcc.b   loc_08090                                   ; 0807E
    move.w  #$30,d0                                     ; 08080
    cmpi.w  #$1000,$7c(a6)                              ; 08084
    bcc.b   loc_08090                                   ; 0808A
    move.w  #$28,d0                                     ; 0808C
loc_08090:
    sub.w   d0,$7c(a6)                                  ; 08090
    bpl.b   loc_0809A                                   ; 08094
    clr.w   $7c(a6)                                     ; 08096
loc_0809A:
    cmpi.w  #$2000,$7c(a6)                              ; 0809A
    bcc.b   loc_080B4                                   ; 080A0
    tas.b   $78(a6)                                     ; 080A2
    bne.b   loc_080B4                                   ; 080A6
    move.l  $3c(a6),$28(a6)                             ; 080A8 script
    move.w  $42(a6),$40(a6)                             ; 080AE acel_x; vel_x
loc_080B4:
    move.b  $7c(a6),$e(a6)                              ; 080B4
    jsr     script_simples_salvando.l                   ; 080BA Salva a posicao base e cai em $BE34.
    move.w  $40(a6),d0                                  ; 080C0 vel_x
    add.w   d0,$10(a6)                                  ; 080C4 x
    move.w  $d478.w,d0                                  ; 080C8
    add.w   d0,$18(a6)                                  ; 080CC y
    jmp     desenha_lado.l                              ; 080D0

sub_080D6:
    lea.l   $d780.w,a5                                  ; 080D6
    moveq   #$0,d6                                      ; 080DA
    moveq   #$8,d2                                      ; 080DC
loc_080DE:
    tst.w   $0.w(a5)                                    ; 080DE
    bpl.b   loc_080F0                                   ; 080E2
    addq.w  #$1,d6                                      ; 080E4
    lea.l   $80(a5),a5                                  ; 080E6
    dbra    d2,loc_080DE                                ; 080EA
    rts                                                 ; 080EE
loc_080F0:
    exg     a5,a6                                       ; 080F0
    jsr     aleatorio.l                                 ; 080F2 Gerador pseudoaleatorio.
    andi.w  #$7,d0                                      ; 080F8
    bne.w   loc_081A2                                   ; 080FC
    cmpa.w  #$d780,a6                                   ; 08100
    beq.b   loc_0810C                                   ; 08104
    btst.b  #$0,d1                                      ; 08106
    bne.b   loc_08116                                   ; 0810A
loc_0810C:
    move.b  #$bd,d0                                     ; 0810C
    jsr     toca_som.l                                  ; 08110 Poe o comando D0 na fila $EC40.
loc_08116:
    lea.l   magia_terra_pedra_a(pc),a1                  ; 08116 magia_terra_pedra_a
    moveq   #$41,d7                                     ; 0811A
    move.b  #$1f,$e(a6)                                 ; 0811C
    move.w  $10(a5),d2                                  ; 08122
    move.w  $14(a5),d3                                  ; 08126
    move.w  $18(a5),d4                                  ; 0812A
    addq.w  #$2,d3                                      ; 0812E
    subi.w  #$40,d4                                     ; 08130
    movem.w d2-d4,-(a7)                                 ; 08134
    bsr.w   sub_07C42                                   ; 08138
    movem.w (a7)+,d2-d4                                 ; 0813C
    move.l  $ec14.w,d1                                  ; 08140
    move.w  #$db,$6(a6)                                 ; 08144 quadro
    btst.b  #$c,d1                                      ; 0814A
    beq.b   loc_08156                                   ; 0814E
    move.w  #$dc,$6(a6)                                 ; 08150 quadro
loc_08156:
    btst.b  #$d,d1                                      ; 08156
    beq.b   loc_08162                                   ; 0815A
    bset.b  #$0,$0.w(a6)                                ; 0815C flags
loc_08162:
    move.l  d1,d0                                       ; 08162
    ror.w   #$4,d1                                      ; 08164
    swap    d0                                          ; 08166
    andi.w  #$1ff,d1                                    ; 08168
    subi.w  #$60,d1                                     ; 0816C
    andi.w  #$ff,d0                                     ; 08170
    subi.w  #$40,d0                                     ; 08174
    jsr     sub_0799A.l                                 ; 08178
    clr.w   $58(a6)                                     ; 0817E colisao
    tst.w   d4                                          ; 08182
    bpl.b   loc_08194                                   ; 08184
    move.w  #$80,$58(a6)                                ; 08186 colisao
    lea.l   magia_terra_pedra_b(pc),a0                  ; 0818C magia_terra_pedra_b
    move.l  a0,$2(a6)                                   ; 08190 manipulador
loc_08194:
    move.w  $64(a6),d2                                  ; 08194 espera
    sub.w   $2c(a6),d2                                  ; 08198 x_base
    asl.w   #$3,d2                                      ; 0819C
    move.w  d2,$40(a6)                                  ; 0819E vel_x
loc_081A2:
    exg     a5,a6                                       ; 081A2
    rts                                                 ; 081A4
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 081A6
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71   ; 081B6
script_081C4:
* script de 2 bytes por passo, 5 passos
    dc.b    $01,$7A                                             ; dur 4 dx 0 dy 0 quadro 378
    dc.b    $01,$7B                                             ; dur 4 dx 0 dy 0 quadro 379
    dc.b    $01,$7C                                             ; dur 4 dx 0 dy 0 quadro 380
    dc.b    $01,$7D                                             ; dur 4 dx 0 dy 0 quadro 381
    dc.b    $01,$7E                                             ; dur 4 dx 0 dy 0 quadro 382
script_081CE:
* script de 2 bytes por passo, 5 passos
    dc.b    $01,$7F                                             ; dur 4 dx 0 dy 0 quadro 383
    dc.b    $01,$80                                             ; dur 4 dx 0 dy 0 quadro 384
    dc.b    $01,$81                                             ; dur 4 dx 0 dy 0 quadro 385
    dc.b    $01,$82                                             ; dur 4 dx 0 dy 0 quadro 386
    dc.b    $01,$83                                             ; dur 4 dx 0 dy 0 quadro 387
script_081D8:
* script de 8 bytes por passo, 3 passos
    dc.w    3
    dc.b    $05,$00,$00,$00,$00,$00,$00,$D4                     ; dur 5 dx 0 dy 0 quadro 212
    dc.b    $05,$00,$00,$00,$00,$00,$00,$D2                     ; dur 5 dx 0 dy 0 quadro 210
    dc.b    $05,$00,$00,$00,$00,$00,$00,$D3                     ; dur 5 dx 0 dy 0 quadro 211
script_081F2:
* script de 8 bytes por passo, 3 passos
    dc.w    3
    dc.b    $05,$00,$00,$00,$00,$00,$02,$55                     ; dur 5 dx 0 dy 0 quadro 597
    dc.b    $05,$00,$00,$00,$00,$00,$02,$53                     ; dur 5 dx 0 dy 0 quadro 595
    dc.b    $05,$00,$00,$00,$00,$00,$02,$54                     ; dur 5 dx 0 dy 0 quadro 596
loc_0820C:
    dc.w    $BABC,$BDBF,$C1C3,$C5C6,$C8C9,$CBCC,$CDCF,$D0D0; 0820C
    dc.w    $D1D2,$D3D4,$D5D6,$D6D7,$D8D8,$D9DA,$DBDC,$DBDC; 0821C
    dc.w    $DCDC,$DDDE,$DFDF,$E0E0,$E0E1,$E1E2,$E3E3,$E4E5; 0822C
    dc.w    $E6E6,$E7E7,$E8E8,$E9E9,$EAE9,$EAEA,$EBEB,$ECEC; 0823C
script_0824C:
* script de 8 bytes por passo, 3 passos
    dc.w    3
    dc.b    $04,$00,$00,$00,$00,$00,$00,$D7                     ; dur 4 dx 0 dy 0 quadro 215
    dc.b    $04,$00,$00,$00,$00,$00,$00,$D5                     ; dur 4 dx 0 dy 0 quadro 213
    dc.b    $04,$00,$00,$00,$00,$00,$00,$D6                     ; dur 4 dx 0 dy 0 quadro 214
script_08266:
* script de 8 bytes por passo, 3 passos
    dc.w    3
    dc.b    $04,$00,$00,$00,$00,$00,$02,$58                     ; dur 4 dx 0 dy 0 quadro 600
    dc.b    $04,$00,$00,$00,$00,$00,$02,$56                     ; dur 4 dx 0 dy 0 quadro 598
    dc.b    $04,$00,$00,$00,$00,$00,$02,$57                     ; dur 4 dx 0 dy 0 quadro 599
loc_08280:
    dc.w    $E9E9,$EBEB,$ECEC,$ECED,$EDED,$EEEE,$EEEE,$EFEF; 08280
    dc.w    $EFF0,$F1F1,$F1F1,$F1F1,$F3F3,$F3F2,$F2F3,$F4F4; 08290
    dc.w    $F3F3,$F4F4,$F3F5,$F5F4,$F4F5,$F5F6,$F5F5,$F6F6; 082A0
    dc.w    $F6F6,$F6F5,$F7F7,$F7F7,$F7F6,$F6F6,$F6F6,$F6F6; 082B0
script_082C0:
* script de 8 bytes por passo, 3 passos
    dc.w    3
    dc.b    $05,$00,$00,$00,$00,$00,$00,$DA                     ; dur 5 dx 0 dy 0 quadro 218
    dc.b    $05,$00,$00,$00,$00,$00,$00,$D8                     ; dur 5 dx 0 dy 0 quadro 216
    dc.b    $05,$00,$00,$00,$00,$00,$00,$D9                     ; dur 5 dx 0 dy 0 quadro 217
script_082DA:
* script de 8 bytes por passo, 3 passos
    dc.w    3
    dc.b    $05,$00,$00,$00,$00,$00,$02,$5B                     ; dur 5 dx 0 dy 0 quadro 603
    dc.b    $05,$00,$00,$00,$00,$00,$02,$59                     ; dur 5 dx 0 dy 0 quadro 601
    dc.b    $05,$00,$00,$00,$00,$00,$02,$5A                     ; dur 5 dx 0 dy 0 quadro 602
    dc.w    $4E71,$4E71                                 ; 082F4
