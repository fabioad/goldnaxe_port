; ====================================================================================================
; Golden Axe (Sega System 16B) - Gilius Thunderhead montado: tres montarias
; ROM do 68000: $15930 a $17B87
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================
    dc.w    $0000,$03A7,$FFFF,$4E71,$4E71               ; 15930

; --------------------------------------------------------------------------------
sub_1593A:
    lea.l   $1598c(pc), a0                          ; 1593A  41fa0050
    move.l  a0, $2(a6)                              ; 1593E  2d480002  manipulador
    move.w  #$f40c, $52(a6)                         ; 15942  3d7cf40c0052
    move.b  #$23, $b(a6)                            ; 15948  1d7c0023000b  paleta
    move.b  #$1, $24(a6)                            ; 1594E  1d7c00010024  duracao_do_passo
    move.b  #$10, $73(a6)                           ; 15954  1d7c00100073  golpes_que_da
    move.b  #$30, $72(a6)                           ; 1595A  1d7c00300072  golpes_que_recebe
    bsr.w   sub_15EBA                               ; 15960  61000558
    jsr     libera_paleta                           ; 15964  4eb90000400e  Libera a linha de paleta do objeto.
    jsr     aloca_paleta                            ; 1596A  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    move.l  a6, -(a7)                               ; 15970  2f0e
    lea.l   $80(a6), a6                             ; 15972  4dee0080  objeto_acoplado
    jsr     libera_paleta                           ; 15976  4eb90000400e  Libera a linha de paleta do objeto.
    jsr     aloca_paleta                            ; 1597C  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    movea.l (a7)+, a6                               ; 15982  2c5f
    moveq   #$15, d0                                ; 15984  7015
    jmp     monta_cavaleiro                         ; 15986  4ef90000af12

; --------------------------------------------------------------------------------
sub_1598C:
    tst.b   $ec9f.w                                 ; 1598C  4a38ec9f  magia_em_curso
    beq.b   loc_159A0                               ; 15990  670e
    cmpi.b  #$3, $ec9f.w                            ; 15992  0c380003ec9f  magia_em_curso
    beq.b   loc_159A0                               ; 15998  6706
    jmp     desenha_base_centro                     ; 1599A  4ef9000041fa
loc_159A0:
    jsr     restaura_posicao                        ; 159A0  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    bclr.b  #$7, $d(a6)                             ; 159A6  08ae0007000d
    movea.w $38(a6), a5                             ; 159AC  3a6e0038  registro_de_ia
    tst.b   $79(a6)                                 ; 159B0  4a2e0079  golpe_recebido
    beq.b   loc_159CC                               ; 159B4  6716
    lea.l   $160ea(pc), a0                          ; 159B6  41fa0732  tabela_de_reacoes_gilius_na_cauda
    moveq   #$0, d0                                 ; 159BA  7000
    move.b  $79(a6), d0                             ; 159BC  102e0079  golpe_recebido
    subq.w  #$1, d0                                 ; 159C0  5340
    add.w   d0, d0                                  ; 159C2  d040
    add.w   d0, d0                                  ; 159C4  d040
    movea.l (a0, d0.w), a0                          ; 159C6  20700000
    jsr     (a0)                                    ; 159CA  4e90
loc_159CC:
    btst.b  #$3, $0(a6)                             ; 159CC  082e00030000  flags
    bne.b   loc_159F0                               ; 159D2  661c
    cmpi.b  #$13, $22(a6)                           ; 159D4  0c2e00130022  estado
    beq.b   loc_159F0                               ; 159DA  6714
    cmpi.w  #$1500, $54(a6)                         ; 159DC  0c6e15000054  altura_do_chao
    bcs.b   loc_159F0                               ; 159E2  650c
    cmpi.w  #$1400, $18(a6)                         ; 159E4  0c6e14000018  y
    bcs.b   loc_159F0                               ; 159EA  6504
    bsr.w   sub_15F9A                               ; 159EC  610005ac
loc_159F0:
    move.b  $1e(a5), d6                             ; 159F0  1c2d001e
    move.b  $20(a5), d7                             ; 159F4  1e2d0020
    not.b   d7                                      ; 159F8  4607
    and.b   d6, d7                                  ; 159FA  ce06
    lea.l   $1606a(pc), a0                          ; 159FC  41fa066c  tabela_de_estados_gilius_na_cauda
    moveq   #$0, d0                                 ; 15A00  7000
    move.b  $22(a6), d0                             ; 15A02  102e0022  estado
    add.w   d0, d0                                  ; 15A06  d040
    add.w   d0, d0                                  ; 15A08  d040
    movea.l (a0, d0.w), a0                          ; 15A0A  20700000
    jmp     (a0)                                    ; 15A0E  4ed0

; --------------------------------------------------------------------------------
sub_15A10:
    btst.b  #$0, d7                                 ; 15A10  08070000
    beq.b   loc_15A30                               ; 15A14  671a
    btst.b  #$4, $58(a6)                            ; 15A16  082e00040058  colisao
    beq.b   loc_15A30                               ; 15A1C  6712
    tst.b   $30(a5)                                 ; 15A1E  4a2d0030
    beq.b   loc_15A30                               ; 15A22  670c
    tst.b   $ec9f.w                                 ; 15A24  4a38ec9f  magia_em_curso
    bne.b   loc_15A30                               ; 15A28  6606
    jmp     magia_gilius                            ; 15A2A  4ef9000077c4
loc_15A30:
    move.w  #$1, ccr                                ; 15A30  44fc0001
    rts                                             ; 15A34  4e75
loc_15A36:
    move.b  #$0, $22(a6)                            ; 15A36  1d7c00000022  estado
    lea.l   $161e4(pc), a0                          ; 15A3C  41fa07a6  script_161E4
    move.l  a0, $28(a6)                             ; 15A40  2d480028  script
    clr.b   $23(a6)                                 ; 15A44  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 15A48  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 15A4E  7000
    move.w  d0, $40(a6)                             ; 15A50  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 15A54  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 15A58  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 15A5C  3d40004a  alvo_vel_z
    moveq   #$0, d6                                 ; 15A60  7c00
    moveq   #$0, d7                                 ; 15A62  7e00

; --------------------------------------------------------------------------------
gilius_na_cauda_estado_00:
    bsr.w   sub_15A10                               ; 15A64  6100ffaa
    bcc.w   loc_15E90                               ; 15A68  64000426
    btst.b  #$1, d7                                 ; 15A6C  08070001
    bne.w   gilius_na_cauda_estado_29               ; 15A70  6600036e
    btst.b  #$2, d7                                 ; 15A74  08070002
    beq.b   loc_15A84                               ; 15A78  670a
    btst.b  #$4, $58(a6)                            ; 15A7A  082e00040058  colisao
    bne.w   loc_15CC2                               ; 15A80  66000240
loc_15A84:
    andi.w  #$f0, d6                                ; 15A84  024600f0
    bne.w   loc_15A90                               ; 15A88  66000006
    bra.w   loc_1600A                               ; 15A8C  6000057c
loc_15A90:
    move.b  #$1, $22(a6)                            ; 15A90  1d7c00010022  estado
    clr.b   $23(a6)                                 ; 15A96  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 15A9A  1d7c00010024  duracao_do_passo

; --------------------------------------------------------------------------------
gilius_na_cauda_estado_01:
    bsr.w   sub_15A10                               ; 15AA0  6100ff6e
    bcc.w   loc_15E90                               ; 15AA4  640003ea
    tst.b   $2d(a5)                                 ; 15AA8  4a2d002d
    bne.w   loc_15BA6                               ; 15AAC  660000f8
    btst.b  #$1, d7                                 ; 15AB0  08070001
    bne.w   gilius_na_cauda_estado_29               ; 15AB4  6600032a
    btst.b  #$2, d7                                 ; 15AB8  08070002
    beq.b   loc_15AC8                               ; 15ABC  670a
    btst.b  #$4, $58(a6)                            ; 15ABE  082e00040058  colisao
    bne.w   loc_15CC2                               ; 15AC4  660001fc
loc_15AC8:
    moveq   #$20, d0                                ; 15AC8  7020
    move.w  d0, $42(a6)                             ; 15ACA  3d400042  acel_x
    move.w  d0, $48(a6)                             ; 15ACE  3d400048  acel_z
    andi.w  #$f0, d6                                ; 15AD2  024600f0
    bne.b   loc_15B02                               ; 15AD6  662a
    subq.b  #$1, $25(a6)                            ; 15AD8  532e0025
    beq.w   loc_15A36                               ; 15ADC  6700ff58
    moveq   #$0, d0                                 ; 15AE0  7000
    move.w  d0, $44(a6)                             ; 15AE2  3d400044  alvo_vel_x
    move.w  d0, $4a(a6)                             ; 15AE6  3d40004a  alvo_vel_z
    tst.w   $40(a6)                                 ; 15AEA  4a6e0040  vel_x
    bne.w   loc_1600A                               ; 15AEE  6600051a
    tst.w   $46(a6)                                 ; 15AF2  4a6e0046  vel_z
    bne.w   loc_1600A                               ; 15AF6  66000512
    addq.b  #$1, $24(a6)                            ; 15AFA  522e0024  duracao_do_passo
    bra.w   loc_1600A                               ; 15AFE  6000050a
loc_15B02:
    move.b  #$3c, $25(a6)                           ; 15B02  1d7c003c0025
    move.b  d6, d0                                  ; 15B08  1006
    andi.b  #$c0, d0                                ; 15B0A  020000c0
    beq.b   loc_15B46                               ; 15B0E  6736
    move.b  d6, d0                                  ; 15B10  1006
    andi.b  #$30, d0                                ; 15B12  02000030
    beq.b   loc_15B68                               ; 15B16  6750
    moveq   #$16, d0                                ; 15B18  7016
    move.w  d0, $42(a6)                             ; 15B1A  3d400042  acel_x
    move.w  d0, $48(a6)                             ; 15B1E  3d400048  acel_z
    move.w  #$fef0, $44(a6)                         ; 15B22  3d7cfef00044  alvo_vel_x
    move.w  #$110, $4a(a6)                          ; 15B28  3d7c0110004a  alvo_vel_z
    bset.b  #$4, $c(a6)                             ; 15B2E  08ee0004000c  direcao(b7)/costas(b4)
    btst.b  #$4, d6                                 ; 15B34  08060004
    bne.b   loc_15B78                               ; 15B38  663e
    neg.w   $4a(a6)                                 ; 15B3A  446e004a  alvo_vel_z
    bclr.b  #$4, $c(a6)                             ; 15B3E  08ae0004000c  direcao(b7)/costas(b4)
    bra.b   loc_15B78                               ; 15B44  6032
loc_15B46:
    clr.w   $44(a6)                                 ; 15B46  426e0044  alvo_vel_x
    move.w  #$180, $4a(a6)                          ; 15B4A  3d7c0180004a  alvo_vel_z
    bset.b  #$4, $c(a6)                             ; 15B50  08ee0004000c  direcao(b7)/costas(b4)
    btst.b  #$4, d6                                 ; 15B56  08060004
    bne.b   loc_15B8E                               ; 15B5A  6632
    neg.w   $4a(a6)                                 ; 15B5C  446e004a  alvo_vel_z
    bclr.b  #$4, $c(a6)                             ; 15B60  08ae0004000c  direcao(b7)/costas(b4)
    bra.b   loc_15B8E                               ; 15B66  6026
loc_15B68:
    bset.b  #$4, $c(a6)                             ; 15B68  08ee0004000c  direcao(b7)/costas(b4)
    clr.w   $4a(a6)                                 ; 15B6E  426e004a  alvo_vel_z
    move.w  #$fe80, $44(a6)                         ; 15B72  3d7cfe800044  alvo_vel_x
loc_15B78:
    bset.b  #$7, $c(a6)                             ; 15B78  08ee0007000c  direcao(b7)/costas(b4)
    btst.b  #$7, d6                                 ; 15B7E  08060007
    bne.b   loc_15B8E                               ; 15B82  660a
    neg.w   $44(a6)                                 ; 15B84  446e0044  alvo_vel_x
    bclr.b  #$7, $c(a6)                             ; 15B88  08ae0007000c  direcao(b7)/costas(b4)
loc_15B8E:
    lea.l   $161fe(pc), a0                          ; 15B8E  41fa066e  script_161FE
    btst.b  #$4, $c(a6)                             ; 15B92  082e0004000c  direcao(b7)/costas(b4)
    bne.b   loc_15B9E                               ; 15B98  6604
    lea.l   $16292(pc), a0                          ; 15B9A  41fa06f6  script_16292
loc_15B9E:
    move.l  a0, $28(a6)                             ; 15B9E  2d480028  script
    bra.w   loc_1600A                               ; 15BA2  60000466
loc_15BA6:
    move.b  #$2, $22(a6)                            ; 15BA6  1d7c00020022  estado
    moveq   #$0, d0                                 ; 15BAC  7000
    move.w  d0, $46(a6)                             ; 15BAE  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 15BB2  3d40004a  alvo_vel_z
    move.b  d0, $23(a6)                             ; 15BB6  1d400023  passo_do_script
    move.b  #$1, $24(a6)                            ; 15BBA  1d7c00010024  duracao_do_passo
    lea.l   $16326(pc), a0                          ; 15BC0  41fa0764  script_16326
    move.l  a0, $28(a6)                             ; 15BC4  2d480028  script

; --------------------------------------------------------------------------------
gilius_na_cauda_estado_02:
    bsr.w   sub_15A10                               ; 15BC8  6100fe46
    bcc.w   loc_15E90                               ; 15BCC  640002c2
    btst.b  #$1, d7                                 ; 15BD0  08070001
    bne.w   loc_15C48                               ; 15BD4  66000072
    btst.b  #$2, d7                                 ; 15BD8  08070002
    beq.b   loc_15BFA                               ; 15BDC  671c
    btst.b  #$4, $58(a6)                            ; 15BDE  082e00040058  colisao
    beq.b   loc_15BFA                               ; 15BE4  6714
    move.w  #$100, d0                               ; 15BE6  303c0100
    tst.w   $40(a6)                                 ; 15BEA  4a6e0040  vel_x
    bpl.b   loc_15BF2                               ; 15BEE  6a02
    neg.w   d0                                      ; 15BF0  4440
loc_15BF2:
    move.w  d0, $40(a6)                             ; 15BF2  3d400040  vel_x
    bra.w   loc_15CBA                               ; 15BF6  600000c2
loc_15BFA:
    move.b  $58(a6), d0                             ; 15BFA  102e0058  colisao
    andi.w  #$c0, d0                                ; 15BFE  024000c0
    bne.w   loc_15A36                               ; 15C02  6600fe32
    andi.w  #$f0, d6                                ; 15C06  024600f0
    move.w  #$80, $42(a6)                           ; 15C0A  3d7c00800042  acel_x
    cmpi.w  #$80, d6                                ; 15C10  0c460080
    beq.b   loc_15C38                               ; 15C14  6722
    cmpi.w  #$40, d6                                ; 15C16  0c460040
    beq.b   loc_15C28                               ; 15C1A  670c
    lea.l   $161fe(pc), a0                          ; 15C1C  41fa05e0  script_161FE
    move.l  a0, $28(a6)                             ; 15C20  2d480028  script
    bra.w   loc_15A90                               ; 15C24  6000fe6a
loc_15C28:
    bclr.b  #$7, $c(a6)                             ; 15C28  08ae0007000c  direcao(b7)/costas(b4)
    move.w  #$400, $44(a6)                          ; 15C2E  3d7c04000044  alvo_vel_x
    bra.w   loc_1600A                               ; 15C34  600003d4
loc_15C38:
    bset.b  #$7, $c(a6)                             ; 15C38  08ee0007000c  direcao(b7)/costas(b4)
    move.w  #$fc00, $44(a6)                         ; 15C3E  3d7cfc000044  alvo_vel_x
    bra.w   loc_1600A                               ; 15C44  600003c4
loc_15C48:
    move.b  #$3, $22(a6)                            ; 15C48  1d7c00030022  estado
    move.w  #$fd00, $4c(a6)                         ; 15C4E  3d7cfd00004c  vel_y
    clr.b   $23(a6)                                 ; 15C54  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 15C58  1d7c00010024  duracao_do_passo
    lea.l   $163ea(pc), a0                          ; 15C5E  41fa078a  script_163EA
    move.l  a0, $28(a6)                             ; 15C62  2d480028  script
    bclr.b  #$4, $58(a6)                            ; 15C66  08ae00040058  colisao
    clr.b   $25(a6)                                 ; 15C6C  422e0025

; --------------------------------------------------------------------------------
gilius_na_cauda_estado_03:
    btst.b  #$4, $58(a6)                            ; 15C70  082e00040058  colisao
    bne.b   loc_15CA2                               ; 15C76  662a
    tst.b   $25(a6)                                 ; 15C78  4a2e0025
    bne.b   loc_15C96                               ; 15C7C  6618
    move.b  $58(a6), d0                             ; 15C7E  102e0058  colisao
    andi.w  #$c0, d0                                ; 15C82  024000c0
    bne.b   loc_15C96                               ; 15C86  660e
    moveq   #$1, d5                                 ; 15C88  7a01
    move.l  a5, -(a7)                               ; 15C8A  2f0d
    moveq   #$0, d0                                 ; 15C8C  7000
    movea.l (a7)+, a5                               ; 15C8E  2a5f
    tst.b   d0                                      ; 15C90  4a00
    beq.w   loc_1600A                               ; 15C92  67000376
loc_15C96:
    clr.w   $40(a6)                                 ; 15C96  426e0040  vel_x
    clr.w   $44(a6)                                 ; 15C9A  426e0044  alvo_vel_x
    bra.w   loc_1600A                               ; 15C9E  6000036a
loc_15CA2:
    move.b  #$80, d6                                ; 15CA2  1c3c0080
    moveq   #$0, d7                                 ; 15CA6  7e00
    btst.b  #$7, $c(a6)                             ; 15CA8  082e0007000c  direcao(b7)/costas(b4)
    bne.w   loc_15A90                               ; 15CAE  6600fde0
    move.b  #$40, d6                                ; 15CB2  1c3c0040
    bra.w   loc_15A90                               ; 15CB6  6000fdd8
loc_15CBA:
    move.b  #$5, $22(a6)                            ; 15CBA  1d7c00050022  estado
    bra.b   loc_15CC8                               ; 15CC0  6006
loc_15CC2:
    move.b  #$4, $22(a6)                            ; 15CC2  1d7c00040022  estado
loc_15CC8:
    lea.l   $16414(pc), a0                          ; 15CC8  41fa074a  script_16414
    move.l  a0, $28(a6)                             ; 15CCC  2d480028  script
    move.b  #$7, $24(a6)                            ; 15CD0  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 15CD6  7000
    move.b  d0, $23(a6)                             ; 15CD8  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 15CDC  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 15CE0  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 15CE4  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 15CE8  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 15CEC  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 15CF0  3d40004a  alvo_vel_z
    bclr.b  #$4, $58(a6)                            ; 15CF4  08ae00040058  colisao

; --------------------------------------------------------------------------------
gilius_na_cauda_estado_04:
    cmpi.b  #$1, $23(a6)                            ; 15CFA  0c2e00010023  passo_do_script
    bcs.w   loc_1600A                               ; 15D00  65000308
    bne.b   loc_15D50                               ; 15D04  664a
    cmpi.b  #$1, $24(a6)                            ; 15D06  0c2e00010024  duracao_do_passo
    bne.w   loc_1600A                               ; 15D0C  660002fc
    move.w  #$fa00, d0                              ; 15D10  303cfa00
    cmpi.b  #$4, $22(a6)                            ; 15D14  0c2e00040022  estado
    beq.b   loc_15D20                               ; 15D1A  6704
    move.w  #$f800, d0                              ; 15D1C  303cf800
loc_15D20:
    move.w  d0, $4c(a6)                             ; 15D20  3d40004c  vel_y
    andi.w  #$c0, d6                                ; 15D24  024600c0
    beq.w   loc_1600A                               ; 15D28  670002e0
    move.w  #$ff00, d1                              ; 15D2C  323cff00
    bset.b  #$7, $c(a6)                             ; 15D30  08ee0007000c  direcao(b7)/costas(b4)
    btst.b  #$7, d6                                 ; 15D36  08060007
    bne.b   loc_15D44                               ; 15D3A  6608
    bclr.b  #$7, $c(a6)                             ; 15D3C  08ae0007000c  direcao(b7)/costas(b4)
    neg.w   d1                                      ; 15D42  4441
loc_15D44:
    move.w  d1, $40(a6)                             ; 15D44  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 15D48  3d410044  alvo_vel_x
    bra.w   loc_1600A                               ; 15D4C  600002bc
loc_15D50:
    btst.b  #$4, $58(a6)                            ; 15D50  082e00040058  colisao
    bne.b   loc_15DA2                               ; 15D56  664a
    move.b  #$ff, $24(a6)                           ; 15D58  1d7c00ff0024  duracao_do_passo
    move.b  #$2, $23(a6)                            ; 15D5E  1d7c00020023  passo_do_script
    tst.b   $4c(a6)                                 ; 15D64  4a2e004c  vel_y
    bmi.b   loc_15D70                               ; 15D68  6b06
    move.b  #$3, $23(a6)                            ; 15D6A  1d7c00030023  passo_do_script
loc_15D70:
    clr.w   $44(a6)                                 ; 15D70  426e0044  alvo_vel_x
    move.w  #$10, $42(a6)                           ; 15D74  3d7c00100042  acel_x
    andi.w  #$c0, d6                                ; 15D7A  024600c0
    beq.w   loc_1600A                               ; 15D7E  6700028a
    move.w  #$ff00, d1                              ; 15D82  323cff00
    bset.b  #$7, $c(a6)                             ; 15D86  08ee0007000c  direcao(b7)/costas(b4)
    btst.b  #$7, d6                                 ; 15D8C  08060007
    bne.b   loc_15D9A                               ; 15D90  6608
    bclr.b  #$7, $c(a6)                             ; 15D92  08ae0007000c  direcao(b7)/costas(b4)
    neg.w   d1                                      ; 15D98  4441
loc_15D9A:
    move.w  d1, $44(a6)                             ; 15D9A  3d410044  alvo_vel_x
    bra.w   loc_1600A                               ; 15D9E  6000026a
loc_15DA2:
    cmpi.b  #$4, $23(a6)                            ; 15DA2  0c2e00040023  passo_do_script
    beq.b   loc_15DD2                               ; 15DA8  6728
    move.b  #$4, $22(a6)                            ; 15DAA  1d7c00040022  estado
    lea.l   $16414(pc), a0                          ; 15DB0  41fa0662  script_16414
    move.l  a0, $28(a6)                             ; 15DB4  2d480028  script
    move.b  #$4, $23(a6)                            ; 15DB8  1d7c00040023  passo_do_script
    move.b  #$7, $24(a6)                            ; 15DBE  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 15DC4  7000
    move.w  d0, $40(a6)                             ; 15DC6  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 15DCA  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 15DCE  3d400044  alvo_vel_x
loc_15DD2:
    cmpi.b  #$1, $24(a6)                            ; 15DD2  0c2e00010024  duracao_do_passo
    beq.w   loc_15A36                               ; 15DD8  6700fc5c
    bra.w   loc_1600A                               ; 15DDC  6000022c

; --------------------------------------------------------------------------------
gilius_na_cauda_estado_29:
    lea.l   $1611a(pc), a1                          ; 15DE0  43fa0338  tabela_de_alcance_dos_golpes_gilius_na_cauda
    jsr     jogador_escolhe_ataque                  ; 15DE4  4eb90000a98e  Jogador: testa os inimigos e escolhe o golpe conforme distancia e estado do alvo.
    lea.l   $16136(pc), a0                          ; 15DEA  41fa034a  tabela_de_golpes_gilius_na_cauda
    add.w   d3, d3                                  ; 15DEE  d643
    add.w   d3, d3                                  ; 15DF0  d643
    movea.l (a0, d3.w), a0                          ; 15DF2  20703000
    jmp     (a0)                                    ; 15DF6  4ed0

; --------------------------------------------------------------------------------
gilius_na_cauda_golpe_0:
    move.b  #$16, $22(a6)                           ; 15DF8  1d7c00160022  estado
    lea.l   $16370(pc), a0                          ; 15DFE  41fa0570  script_16370
loc_15E02:
    move.l  a0, $28(a6)                             ; 15E02  2d480028  script
    move.b  #$1, $24(a6)                            ; 15E06  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 15E0C  7000
    move.b  d0, $23(a6)                             ; 15E0E  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 15E12  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 15E16  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 15E1A  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 15E1E  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 15E22  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 15E26  3d40004a  alvo_vel_z
    moveq   #$a2, d0                                ; 15E2A  70a2
    jsr     toca_som                                ; 15E2C  4eb900003616  Poe o comando D0 na fila $EC40.

; --------------------------------------------------------------------------------
gilius_na_cauda_estado_20:
    tst.b   $23(a6)                                 ; 15E32  4a2e0023  passo_do_script
    bne.b   loc_15E72                               ; 15E36  663a
    cmpi.b  #$2, $24(a6)                            ; 15E38  0c2e00020024  duracao_do_passo
    bcs.w   loc_1600A                               ; 15E3E  650001ca
    beq.w   loc_15A36                               ; 15E42  6700fbf2
    bsr.w   sub_15A10                               ; 15E46  6100fbc8
    bcc.w   loc_15E90                               ; 15E4A  64000044
    btst.b  #$1, d7                                 ; 15E4E  08070001
    bne.w   gilius_na_cauda_estado_29               ; 15E52  6600ff8c
    btst.b  #$2, d7                                 ; 15E56  08070002
    beq.b   loc_15E66                               ; 15E5A  670a
    btst.b  #$4, $58(a6)                            ; 15E5C  082e00040058  colisao
    bne.w   loc_15CC2                               ; 15E62  6600fe5e
loc_15E66:
    andi.w  #$f0, d6                                ; 15E66  024600f0
    bne.w   loc_15A90                               ; 15E6A  6600fc24
    bra.w   loc_1600A                               ; 15E6E  6000019a
loc_15E72:
    cmpi.b  #$6, $23(a6)                            ; 15E72  0c2e00060023  passo_do_script
    bne.w   loc_1600A                               ; 15E78  66000190
    cmpi.b  #$2, $24(a6)                            ; 15E7C  0c2e00020024  duracao_do_passo
    bcc.w   loc_1600A                               ; 15E82  64000186
    bchg.b  #$7, $c(a6)                             ; 15E86  086e0007000c  direcao(b7)/costas(b4)
    bra.w   loc_1600A                               ; 15E8C  6000017c
loc_15E90:
    move.b  #$3, $ec9f.w                            ; 15E90  11fc0003ec9f  magia_em_curso
    move.b  $ed09.w, $eca1.w                        ; 15E96  11f8ed09eca1
    move.b  #$1f, $22(a6)                           ; 15E9C  1d7c001f0022  estado
    lea.l   $1619a(pc), a0                          ; 15EA2  41fa02f6  script_1619A
    bra.w   loc_15E02                               ; 15EA6  6000ff5a

; --------------------------------------------------------------------------------
gilius_na_cauda_estado_31:
    tst.b   $ec9f.w                                 ; 15EAA  4a38ec9f  magia_em_curso
    bne.w   loc_1600A                               ; 15EAE  6600015a
    clr.b   $30(a5)                                 ; 15EB2  422d0030
    bra.w   loc_15A36                               ; 15EB6  6000fb7e

; --------------------------------------------------------------------------------
sub_15EBA:
    move.b  #$b, $22(a6)                            ; 15EBA  1d7c000b0022  estado
    lea.l   $164d8(pc), a0                          ; 15EC0  41fa0616  script_164D8
    move.b  #$ff, $79(a6)                           ; 15EC4  1d7c00ff0079  golpe_recebido
    clr.b   $7a(a6)                                 ; 15ECA  422e007a
    bra.b   loc_15EF4                               ; 15ECE  6024

; --------------------------------------------------------------------------------
gilius_na_cauda_reacao_00:
    moveq   #$95, d0                                ; 15ED0  7095
    jsr     toca_som                                ; 15ED2  4eb900003616  Poe o comando D0 na fila $EC40.
    jsr     sub_2B1B0                               ; 15ED8  4eb90002b1b0
    jmp     sub_1440C                               ; 15EDE  4ef90001440c

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_15EE4:
    move.b  #$6, $22(a6)                            ; 15EE4  1d7c00060022  estado
    lea.l   $1646e(pc), a0                          ; 15EEA  41fa0582  script_1646E
    move.b  #$ff, $79(a6)                           ; 15EEE  1d7c00ff0079  golpe_recebido
loc_15EF4:
    move.b  $79(a6), $7b(a6)                        ; 15EF4  1d6e0079007b  golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                 ; 15EFA  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 15EFE  2d480028  script
    clr.b   $23(a6)                                 ; 15F02  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 15F06  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 15F0C  7000
    move.w  d0, $40(a6)                             ; 15F0E  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 15F12  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 15F16  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 15F1A  3d40004a  alvo_vel_z
    move.b  $7a(a6), d0                             ; 15F1E  102e007a
    jmp     desconta_energia                        ; 15F22  4ef90000c726

; --------------------------------------------------------------------------------
gilius_na_cauda_estado_06:
    tst.b   $23(a6)                                 ; 15F28  4a2e0023  passo_do_script
    bne.w   loc_1600A                               ; 15F2C  660000dc
    cmpi.b  #$2, $24(a6)                            ; 15F30  0c2e00020024  duracao_do_passo
    bne.w   loc_1600A                               ; 15F36  660000d2
    clr.b   $7b(a6)                                 ; 15F3A  422e007b  vulnerabilidade
    bra.w   loc_15A36                               ; 15F3E  6000faf6

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_15F42:
    tst.b   $70(a6)                                 ; 15F42  4a2e0070  energia
    beq.w   sub_15F9A                               ; 15F46  67000052
    move.b  #$ff, $7b(a6)                           ; 15F4A  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 15F50  422e0079  golpe_recebido
    move.b  #$12, $22(a6)                           ; 15F54  1d7c00120022  estado
    lea.l   $16512(pc), a0                          ; 15F5A  41fa05b6  script_16512
    move.l  a0, $28(a6)                             ; 15F5E  2d480028  script
    clr.b   $23(a6)                                 ; 15F62  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 15F66  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 15F6C  7000
    move.w  d0, $40(a6)                             ; 15F6E  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 15F72  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 15F76  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 15F7A  3d40004a  alvo_vel_z
    rts                                             ; 15F7E  4e75

; --------------------------------------------------------------------------------
gilius_na_cauda_estado_18:
    tst.b   $23(a6)                                 ; 15F80  4a2e0023  passo_do_script
    bne.w   loc_1600A                               ; 15F84  66000084
    cmpi.b  #$2, $24(a6)                            ; 15F88  0c2e00020024  duracao_do_passo
    bne.w   loc_1600A                               ; 15F8E  6600007a
    clr.b   $7b(a6)                                 ; 15F92  422e007b  vulnerabilidade
    bra.w   loc_15A36                               ; 15F96  6000fa9e

; --------------------------------------------------------------------------------
sub_15F9A:
    jsr     sub_0A824                               ; 15F9A  4eb90000a824
    clr.b   $70(a6)                                 ; 15FA0  422e0070  energia
    move.b  #$ff, $7b(a6)                           ; 15FA4  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 15FAA  422e0079  golpe_recebido
    move.b  #$13, $22(a6)                           ; 15FAE  1d7c00130022  estado
    lea.l   $16512(pc), a0                          ; 15FB4  41fa055c  script_16512
    move.l  a0, $28(a6)                             ; 15FB8  2d480028  script
    clr.b   $23(a6)                                 ; 15FBC  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 15FC0  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 15FC6  7000
    move.w  d0, $40(a6)                             ; 15FC8  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 15FCC  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 15FD0  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 15FD4  3d40004a  alvo_vel_z
    rts                                             ; 15FD8  4e75

; --------------------------------------------------------------------------------
gilius_na_cauda_estado_19:
    tst.b   $23(a6)                                 ; 15FDA  4a2e0023  passo_do_script
    bne.w   loc_1600A                               ; 15FDE  6600002a
    cmpi.b  #$2, $24(a6)                            ; 15FE2  0c2e00020024  duracao_do_passo
    bne.w   loc_1600A                               ; 15FE8  66000020
    jsr     libera_paleta                           ; 15FEC  4eb90000400e  Libera a linha de paleta do objeto.
    clr.b   $7b(a6)                                 ; 15FF2  422e007b  vulnerabilidade
    movea.w $1c(a5), a0                             ; 15FF6  306d001c
    bset.b  #$5, (a0)                               ; 15FFA  08d00005
    jsr     oculta_sprite                           ; 15FFE  4eb900004400  Marca o registro de sprite como escondido.
    clr.w   $0(a6)                                  ; 16004  426e0000  flags
    rts                                             ; 16008  4e75
loc_1600A:
    jsr     acelera_x                               ; 1600A  4eb9000045c4  Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z                               ; 16010  4eb9000045d8  Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade                               ; 16016  4eb900004626  Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao                         ; 1601C  4eb90000458e  Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     sub_0AF7A                               ; 16022  4eb90000af7a
    jsr     colisao_cenario                         ; 16028  4eb90000c42c  Compara com o mapa de alturas.
    jsr     script_com_caixa_salvando               ; 1602E  4eb90000bd54  Salva a posicao base e cai em $BD66.
    jsr     aplica_golpe                            ; 16034  4eb90000ad26  Colisao golpe contra corpo; escreve +$79 no alvo.
    tst.b   d0                                      ; 1603A  4a00
    beq.b   loc_1604C                               ; 1603C  670e
    cmpi.b  #$3, $22(a6)                            ; 1603E  0c2e00030022  estado
    bne.b   loc_1604C                               ; 16044  6606
    move.b  #$1, $25(a6)                            ; 16046  1d7c00010025
loc_1604C:
    jmp     desenha_base_centro                     ; 1604C  4ef9000041fa
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 16052
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 16062

tabela_de_estados_gilius_na_cauda:            ; 1606A
    dc.l    gilius_na_cauda_estado_00                   ; [00] $15A64
    dc.l    gilius_na_cauda_estado_01                   ; [01] $15AA0
    dc.l    gilius_na_cauda_estado_02                   ; [02] $15BC8
    dc.l    gilius_na_cauda_estado_03                   ; [03] $15C70
    dc.l    gilius_na_cauda_estado_04                   ; [04] $15CFA
    dc.l    gilius_na_cauda_estado_04                   ; [05] $15CFA
    dc.l    gilius_na_cauda_estado_06                   ; [06] $15F28
    dc.l    gilius_na_cauda_estado_06                   ; [07] $15F28
    dc.l    gilius_na_cauda_estado_06                   ; [08] $15F28
    dc.l    gilius_na_cauda_estado_06                   ; [09] $15F28
    dc.l    gilius_na_cauda_estado_06                   ; [10] $15F28
    dc.l    gilius_na_cauda_estado_06                   ; [11] $15F28
    dc.l    gilius_na_cauda_estado_06                   ; [12] $15F28
    dc.l    gilius_na_cauda_estado_06                   ; [13] $15F28
    dc.l    gilius_na_cauda_estado_06                   ; [14] $15F28
    dc.l    gilius_na_cauda_estado_06                   ; [15] $15F28
    dc.l    gilius_na_cauda_estado_06                   ; [16] $15F28
    dc.l    gilius_na_cauda_estado_06                   ; [17] $15F28
    dc.l    gilius_na_cauda_estado_18                   ; [18] $15F80
    dc.l    gilius_na_cauda_estado_19                   ; [19] $15FDA
    dc.l    gilius_na_cauda_estado_20                   ; [20] $15E32
    dc.l    gilius_na_cauda_estado_20                   ; [21] $15E32
    dc.l    gilius_na_cauda_estado_20                   ; [22] $15E32
    dc.l    gilius_na_cauda_estado_20                   ; [23] $15E32
    dc.l    gilius_na_cauda_estado_20                   ; [24] $15E32
    dc.l    gilius_na_cauda_estado_20                   ; [25] $15E32
    dc.l    gilius_na_cauda_estado_20                   ; [26] $15E32
    dc.l    gilius_na_cauda_estado_20                   ; [27] $15E32
    dc.l    gilius_na_cauda_estado_20                   ; [28] $15E32
    dc.l    gilius_na_cauda_estado_29                   ; [29] $15DE0
    dc.l    gilius_na_cauda_estado_29                   ; [30] $15DE0
    dc.l    gilius_na_cauda_estado_31                   ; [31] $15EAA

tabela_de_reacoes_gilius_na_cauda:            ; 160EA
    dc.l    gilius_na_cauda_reacao_00                   ; [00] $15ED0
    dc.l    gilius_na_cauda_reacao_00                   ; [01] $15ED0
    dc.l    gilius_na_cauda_reacao_00                   ; [02] $15ED0
    dc.l    gilius_na_cauda_reacao_00                   ; [03] $15ED0
    dc.l    gilius_na_cauda_reacao_00                   ; [04] $15ED0
    dc.l    gilius_na_cauda_reacao_00                   ; [05] $15ED0
    dc.l    gilius_na_cauda_reacao_00                   ; [06] $15ED0
    dc.l    gilius_na_cauda_reacao_00                   ; [07] $15ED0
    dc.l    gilius_na_cauda_reacao_00                   ; [08] $15ED0
    dc.l    gilius_na_cauda_reacao_00                   ; [09] $15ED0
    dc.l    gilius_na_cauda_reacao_00                   ; [10] $15ED0
    dc.l    gilius_na_cauda_reacao_00                   ; [11] $15ED0
tabela_de_alcance_dos_golpes_gilius_na_cauda:            ; 1611A
    dc.l    script_16370                                ; [00] $16370
    dc.l    script_16370                                ; [01] $16370
    dc.l    script_16370                                ; [02] $16370
    dc.l    script_16370                                ; [03] $16370
    dc.l    script_16370                                ; [04] $16370
    dc.l    script_16370                                ; [05] $16370
    dc.l    script_16370                                ; [06] $16370
tabela_de_golpes_gilius_na_cauda:            ; 16136
    dc.l    gilius_na_cauda_golpe_0                     ; [00] $15DF8
    dc.l    gilius_na_cauda_golpe_0                     ; [01] $15DF8
    dc.l    gilius_na_cauda_golpe_0                     ; [02] $15DF8
    dc.l    gilius_na_cauda_golpe_0                     ; [03] $15DF8
    dc.l    gilius_na_cauda_golpe_0                     ; [04] $15DF8
    dc.l    gilius_na_cauda_golpe_0                     ; [05] $15DF8
    dc.l    gilius_na_cauda_golpe_0                     ; [06] $15DF8
    dc.w    $0000,$0000,$0100,$0000,$FF00,$0000,$0000,$0000; 16152
    dc.w    $0000,$FF00,$00B5,$FF4B,$FF4B,$FF4B,$0000,$0000; 16162
    dc.w    $0000,$0100,$00B5,$00B5,$FF4B,$00B5,$0000,$0000; 16172
    dc.w    $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000; 16182
    dc.w    $0000,$00FF,$0000,$0000                     ; 16192

script_1619A:                    ; 1619A  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur 255  flags 1  dx   -4  dy    0  quadro  203   caixa [4, 4, 40, 40]
    ; dur   6  flags 1  dx   -4  dy    0  quadro  203   caixa [4, 4, 40, 40]
    ; dur 255  flags 1  dx   -4  dy    0  quadro  203   caixa [4, 4, 40, 40]
    ; dur 255  flags 1  dx   -4  dy    0  quadro  203   caixa [4, 4, 40, 40]
    dc.b    $FF,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB
    dc.b    $06,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB
    dc.b    $FF,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB
    dc.b    $FF,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB
    dc.w    $843D,$0D00,$843C,$0A00,$843D,$0D00,$843D,$0D00; 161CC
    dc.w    $0000,$00FF,$0000,$0000                     ; 161DC

script_161E4:                    ; 161E4  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur   1  flags 1  dx   -8  dy    0  quadro  191   caixa [-4, 20, -60, 0]
    dc.b    $01,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BF
    dc.w    $83B0,$12F2,$0000,$00FF,$0000,$0000         ; 161F2

script_161FE:                    ; 161FE  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx  -10  dy    6  quadro  181   caixa [-2, 22, -66, -6]
    ; dur   6  flags 1  dx   -7  dy    5  quadro  182   caixa [-5, 19, -65, -5]
    ; dur   6  flags 1  dx   -6  dy    2  quadro  183   caixa [-6, 18, -62, -2]
    ; dur   6  flags 1  dx   -7  dy    0  quadro  184   caixa [-5, 19, -60, 0]
    dc.b    $06,$01,$FF,$F6,$00,$06,$FE,$16,$BE,$FA,$00,$B5
    dc.b    $06,$01,$FF,$F9,$00,$05,$FB,$13,$BF,$FB,$00,$B6
    dc.b    $06,$01,$FF,$FA,$00,$02,$FA,$12,$C2,$FE,$00,$B7
    dc.b    $06,$01,$FF,$F9,$00,$00,$FB,$13,$C4,$00,$00,$B8
    dc.w    $83AE,$12ED,$83AE,$10EF,$83AE,$10F2,$83AE,$10F4; 16230
    dc.w    $0000,$00FF,$0000,$0000                     ; 16240

script_16248:                    ; 16248  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx   -7  dy    0  quadro  184   caixa [-5, 19, -60, 0]
    ; dur   6  flags 1  dx   -6  dy    2  quadro  183   caixa [-6, 18, -62, -2]
    ; dur   6  flags 1  dx   -7  dy    5  quadro  182   caixa [-5, 19, -65, -5]
    ; dur   6  flags 1  dx  -10  dy    6  quadro  181   caixa [-2, 22, -66, -6]
    dc.b    $06,$01,$FF,$F9,$00,$00,$FB,$13,$C4,$00,$00,$B8
    dc.b    $06,$01,$FF,$FA,$00,$02,$FA,$12,$C2,$FE,$00,$B7
    dc.b    $06,$01,$FF,$F9,$00,$05,$FB,$13,$BF,$FB,$00,$B6
    dc.b    $06,$01,$FF,$F6,$00,$06,$FE,$16,$BE,$FA,$00,$B5
    dc.w    $83AE,$10F4,$83AE,$10F2,$83AE,$10EF,$83AE,$12ED; 1627A
    dc.w    $0000,$00FF,$0000,$0000                     ; 1628A

script_16292:                    ; 16292  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx   -5  dy    3  quadro  185   caixa [-7, 17, -63, -3]
    ; dur   6  flags 1  dx   -7  dy    4  quadro  186   caixa [-5, 19, -64, -4]
    ; dur   6  flags 1  dx   -3  dy    4  quadro  187   caixa [-9, 15, -64, -4]
    ; dur   6  flags 1  dx   -6  dy    4  quadro  188   caixa [-6, 18, -64, -4]
    dc.b    $06,$01,$FF,$FB,$00,$03,$F9,$11,$C1,$FD,$00,$B9
    dc.b    $06,$01,$FF,$F9,$00,$04,$FB,$13,$C0,$FC,$00,$BA
    dc.b    $06,$01,$FF,$FD,$00,$04,$F7,$0F,$C0,$FC,$00,$BB
    dc.b    $06,$01,$FF,$FA,$00,$04,$FA,$12,$C0,$FC,$00,$BC
    dc.w    $83AF,$04F0,$83AF,$06F0,$83AF,$02EF,$83AF,$05F0; 162C4
    dc.w    $0000,$00FF,$0000,$0000                     ; 162D4

script_162DC:                    ; 162DC  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx   -6  dy    4  quadro  188   caixa [-6, 18, -64, -4]
    ; dur   6  flags 1  dx   -3  dy    4  quadro  187   caixa [-9, 15, -64, -4]
    ; dur   6  flags 1  dx   -7  dy    4  quadro  186   caixa [-5, 19, -64, -4]
    ; dur   6  flags 1  dx   -5  dy    3  quadro  185   caixa [-7, 17, -63, -3]
    dc.b    $06,$01,$FF,$FA,$00,$04,$FA,$12,$C0,$FC,$00,$BC
    dc.b    $06,$01,$FF,$FD,$00,$04,$F7,$0F,$C0,$FC,$00,$BB
    dc.b    $06,$01,$FF,$F9,$00,$04,$FB,$13,$C0,$FC,$00,$BA
    dc.b    $06,$01,$FF,$FB,$00,$03,$F9,$11,$C1,$FD,$00,$B9
    dc.w    $83AF,$05F0,$83AF,$02EF,$83AF,$06F0,$83AF,$04F0; 1630E
    dc.w    $0000,$00FF,$0000,$0000                     ; 1631E

script_16326:                    ; 16326  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   4  flags 1  dx   -8  dy    0  quadro  189   caixa [-4, 20, -60, 0]
    ; dur   4  flags 1  dx   -8  dy    0  quadro  194   caixa [-4, 20, -60, 0]
    ; dur   4  flags 1  dx   -8  dy    0  quadro  190   caixa [-4, 20, -60, 0]
    ; dur   4  flags 1  dx   -8  dy    0  quadro  195   caixa [-4, 20, -60, 0]
    dc.b    $04,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BD
    dc.b    $04,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$C2
    dc.b    $04,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BE
    dc.b    $04,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$C3
    dc.w    $83B0,$11F3,$83B0,$12F2,$83B0,$11F3,$83B0,$12F2; 16358
    dc.w    $0508,$0005,$F828,$F8FE                     ; 16368

script_16370:                    ; 16370  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur   8  flags 1  dx   -8  dy    0  quadro  191   caixa [-4, 20, -60, 0]
    ; dur   4  flags 1  dx  -14  dy    0  quadro  196   caixa [2, 26, -60, 0]
    ; dur   4  flags 1  dx   -6  dy    0  quadro  197   caixa [-6, 18, -60, 0]
    ; dur   4  flags 1  dx    8  dy    0  quadro  198   caixa [-20, 4, -60, 0]
    ; dur   1  flags 1  dx   20  dy    0  quadro  199   caixa [-32, -8, -60, 0]
    ; dur   3  flags 1  dx   20  dy    0  quadro  199   caixa [-32, -8, -60, 0]
    ; dur   4  flags 0  dx    8  dy    0  quadro  191   caixa [-20, 4, -60, 0]
    dc.b    $08,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BF
    dc.b    $04,$01,$FF,$F2,$00,$00,$02,$1A,$C4,$00,$00,$C4
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$00,$C5
    dc.b    $04,$01,$00,$08,$00,$00,$EC,$04,$C4,$00,$00,$C6
    dc.b    $01,$01,$00,$14,$00,$00,$E0,$F8,$C4,$00,$00,$C7
    dc.b    $03,$01,$00,$14,$00,$00,$E0,$F8,$C4,$00,$00,$C7
    dc.b    $04,$00,$00,$08,$00,$00,$EC,$04,$C4,$00,$00,$BF
    dc.w    $83B0,$12F2,$83B0,$0DF1,$03AF,$08F1,$83AF,$F2F2; 163C6
    dc.w    $03B0,$E2F2,$03B0,$E2F2,$03B0,$EEF2,$0504,$0000; 163D6
    dc.w    $102E,$E0F8                                 ; 163E6

script_163EA:                    ; 163EA  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur 255  flags 1  dx  -20  dy    0  quadro  202   caixa [8, 32, -60, 0]
    ; dur   8  flags 1  dx    0  dy   12  quadro  200   caixa [-12, 12, -72, -12]
    dc.b    $FF,$01,$FF,$EC,$00,$00,$08,$20,$C4,$00,$00,$CA
    dc.b    $08,$01,$00,$00,$00,$0C,$F4,$0C,$B8,$F4,$00,$C8
    dc.w    $83B1,$13F1,$83B1,$06E5,$0000,$00FF,$0000,$0000; 16404

script_16414:                    ; 16414  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur   4  flags 1  dx    0  dy    0  quadro  200   caixa [-12, 12, -60, 0]
    ; dur   2  flags 1  dx    0  dy    0  quadro  200   caixa [-12, 12, -60, 0]
    ; dur  60  flags 1  dx    6  dy    4  quadro  201   caixa [-18, 6, -64, -4]
    ; dur  60  flags 1  dx    6  dy    4  quadro  201   caixa [-18, 6, -64, -4]
    ; dur   2  flags 1  dx    0  dy    0  quadro  200   caixa [-12, 12, -60, 0]
    dc.b    $04,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$00,$C8
    dc.b    $02,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$00,$C8
    dc.b    $3C,$01,$00,$06,$00,$04,$EE,$06,$C0,$FC,$00,$C9
    dc.b    $3C,$01,$00,$06,$00,$04,$EE,$06,$C0,$FC,$00,$C9
    dc.b    $02,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$00,$C8
    dc.w    $83B1,$06E5,$83B1,$06E5,$83B1,$00DA,$83B1,$00DA; 16452
    dc.w    $83B1,$06E5,$0000,$00FF,$0000,$0000         ; 16462

script_1646E:                    ; 1646E  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur  30  flags 1  dx   -8  dy    0  quadro  191   caixa [8, 8, 40, 40]
    ; dur   4  flags 1  dx   -8  dy    0  quadro  191   caixa [8, 8, 40, 40]
    ; dur   4  flags 1  dx   -8  dy    0  quadro  192   caixa [8, 8, 40, 40]
    ; dur   4  flags 1  dx   -8  dy    0  quadro  193   caixa [8, 8, 40, 40]
    ; dur   8  flags 1  dx   -8  dy    0  quadro  193   caixa [8, 8, 40, 40]
    ; dur  12  flags 1  dx   -8  dy    0  quadro  192   caixa [8, 8, 40, 40]
    dc.b    $1E,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$BF
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$BF
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C0
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C1
    dc.b    $08,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C1
    dc.b    $0C,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C0
    dc.w    $8000,$0000,$83B0,$12F2,$8000,$0FF0,$8000,$0FF0; 164B8
    dc.w    $8000,$0000,$8000,$0000,$0000,$00FF,$0000,$0000; 164C8

script_164D8:                    ; 164D8  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur  10  flags 1  dx  -10  dy    6  quadro  181   caixa [-2, 22, -66, -6]
    ; dur  12  flags 1  dx   -4  dy    0  quadro  203   caixa [4, 4, 40, 40]
    ; dur  12  flags 1  dx   -4  dy    0  quadro  203   caixa [4, 4, 40, 40]
    dc.b    $0A,$01,$FF,$F6,$00,$06,$FE,$16,$BE,$FA,$00,$B5
    dc.b    $0C,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB
    dc.b    $0C,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB
    dc.w    $83AE,$12ED,$83B2,$FD00,$83B3,$0300,$0000,$00FF; 164FE
    dc.w    $0000,$0000                                 ; 1650E

script_16512:                    ; 16512  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur  12  flags 1  dx   -4  dy    0  quadro  203   caixa [4, 4, 40, 40]
    dc.b    $0C,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB
    dc.w    $FFFF,$4E71,$4E71                           ; 16520

; --------------------------------------------------------------------------------
sub_16526:
    lea.l   $16578(pc), a0                          ; 16526  41fa0050  gilius_no_dragao_azul
    move.l  a0, $2(a6)                              ; 1652A  2d480002  manipulador
    move.w  #$f40c, $52(a6)                         ; 1652E  3d7cf40c0052
    move.b  #$43, $b(a6)                            ; 16534  1d7c0043000b  paleta
    move.b  #$1, $24(a6)                            ; 1653A  1d7c00010024  duracao_do_passo
    move.b  #$10, $73(a6)                           ; 16540  1d7c00100073  golpes_que_da
    move.b  #$30, $72(a6)                           ; 16546  1d7c00300072  golpes_que_recebe
    bsr.w   sub_16AA0                               ; 1654C  61000552
    jsr     libera_paleta                           ; 16550  4eb90000400e  Libera a linha de paleta do objeto.
    jsr     aloca_paleta                            ; 16556  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    move.l  a6, -(a7)                               ; 1655C  2f0e
    lea.l   $80(a6), a6                             ; 1655E  4dee0080  objeto_acoplado
    jsr     libera_paleta                           ; 16562  4eb90000400e  Libera a linha de paleta do objeto.
    jsr     aloca_paleta                            ; 16568  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    movea.l (a7)+, a6                               ; 1656E  2c5f
    moveq   #$15, d0                                ; 16570  7015
    jmp     monta_cavaleiro                         ; 16572  4ef90000af12

; --------------------------------------------------------------------------------
; Manipulador de objeto.
gilius_no_dragao_azul:
    tst.b   $ec9f.w                                 ; 16578  4a38ec9f  magia_em_curso
    beq.b   loc_1658C                               ; 1657C  670e
    cmpi.b  #$3, $ec9f.w                            ; 1657E  0c380003ec9f  magia_em_curso
    beq.b   loc_1658C                               ; 16584  6706
    jmp     desenha_base_centro                     ; 16586  4ef9000041fa
loc_1658C:
    jsr     restaura_posicao                        ; 1658C  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    bclr.b  #$7, $d(a6)                             ; 16592  08ae0007000d
    movea.w $38(a6), a5                             ; 16598  3a6e0038  registro_de_ia
    tst.b   $79(a6)                                 ; 1659C  4a2e0079  golpe_recebido
    beq.b   loc_165B8                               ; 165A0  6716
    lea.l   $16cd0(pc), a0                          ; 165A2  41fa072c  tabela_de_reacoes_gilius_no_azul
    moveq   #$0, d0                                 ; 165A6  7000
    move.b  $79(a6), d0                             ; 165A8  102e0079  golpe_recebido
    subq.w  #$1, d0                                 ; 165AC  5340
    add.w   d0, d0                                  ; 165AE  d040
    add.w   d0, d0                                  ; 165B0  d040
    movea.l (a0, d0.w), a0                          ; 165B2  20700000
    jsr     (a0)                                    ; 165B6  4e90
loc_165B8:
    btst.b  #$3, $0(a6)                             ; 165B8  082e00030000  flags
    bne.b   loc_165DC                               ; 165BE  661c
    cmpi.b  #$13, $22(a6)                           ; 165C0  0c2e00130022  estado
    beq.b   loc_165DC                               ; 165C6  6714
    cmpi.w  #$1500, $54(a6)                         ; 165C8  0c6e15000054  altura_do_chao
    bcs.b   loc_165DC                               ; 165CE  650c
    cmpi.w  #$1400, $18(a6)                         ; 165D0  0c6e14000018  y
    bcs.b   loc_165DC                               ; 165D6  6504
    bsr.w   sub_16B80                               ; 165D8  610005a6
loc_165DC:
    move.b  $1e(a5), d6                             ; 165DC  1c2d001e
    move.b  $20(a5), d7                             ; 165E0  1e2d0020
    not.b   d7                                      ; 165E4  4607
    and.b   d6, d7                                  ; 165E6  ce06
    lea.l   $16c50(pc), a0                          ; 165E8  41fa0666  tabela_de_estados_gilius_no_azul
    moveq   #$0, d0                                 ; 165EC  7000
    move.b  $22(a6), d0                             ; 165EE  102e0022  estado
    add.w   d0, d0                                  ; 165F2  d040
    add.w   d0, d0                                  ; 165F4  d040
    movea.l (a0, d0.w), a0                          ; 165F6  20700000
    jmp     (a0)                                    ; 165FA  4ed0

; --------------------------------------------------------------------------------
sub_165FC:
    btst.b  #$0, d7                                 ; 165FC  08070000
    beq.b   loc_1661C                               ; 16600  671a
    btst.b  #$4, $58(a6)                            ; 16602  082e00040058  colisao
    beq.b   loc_1661C                               ; 16608  6712
    tst.b   $30(a5)                                 ; 1660A  4a2d0030
    beq.b   loc_1661C                               ; 1660E  670c
    tst.b   $ec9f.w                                 ; 16610  4a38ec9f  magia_em_curso
    bne.b   loc_1661C                               ; 16614  6606
    jmp     magia_gilius                            ; 16616  4ef9000077c4
loc_1661C:
    move.w  #$1, ccr                                ; 1661C  44fc0001
    rts                                             ; 16620  4e75
loc_16622:
    move.b  #$0, $22(a6)                            ; 16622  1d7c00000022  estado
    lea.l   $16dca(pc), a0                          ; 16628  41fa07a0  script_16DCA
    move.l  a0, $28(a6)                             ; 1662C  2d480028  script
    clr.b   $23(a6)                                 ; 16630  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 16634  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 1663A  7000
    move.w  d0, $40(a6)                             ; 1663C  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 16640  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 16644  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 16648  3d40004a  alvo_vel_z
    moveq   #$0, d6                                 ; 1664C  7c00
    moveq   #$0, d7                                 ; 1664E  7e00

; --------------------------------------------------------------------------------
gilius_no_azul_estado_00:
    bsr.w   sub_165FC                               ; 16650  6100ffaa
    bcc.w   loc_16A76                               ; 16654  64000420
    btst.b  #$1, d7                                 ; 16658  08070001
    bne.w   gilius_no_azul_estado_29                ; 1665C  6600036e
    btst.b  #$2, d7                                 ; 16660  08070002
    beq.b   loc_16670                               ; 16664  670a
    btst.b  #$4, $58(a6)                            ; 16666  082e00040058  colisao
    bne.w   loc_168AE                               ; 1666C  66000240
loc_16670:
    andi.w  #$f0, d6                                ; 16670  024600f0
    bne.w   loc_1667C                               ; 16674  66000006
    bra.w   loc_16BF0                               ; 16678  60000576
loc_1667C:
    move.b  #$1, $22(a6)                            ; 1667C  1d7c00010022  estado
    clr.b   $23(a6)                                 ; 16682  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 16686  1d7c00010024  duracao_do_passo

; --------------------------------------------------------------------------------
gilius_no_azul_estado_01:
    bsr.w   sub_165FC                               ; 1668C  6100ff6e
    bcc.w   loc_16A76                               ; 16690  640003e4
    tst.b   $2d(a5)                                 ; 16694  4a2d002d
    bne.w   loc_16792                               ; 16698  660000f8
    btst.b  #$1, d7                                 ; 1669C  08070001
    bne.w   gilius_no_azul_estado_29                ; 166A0  6600032a
    btst.b  #$2, d7                                 ; 166A4  08070002
    beq.b   loc_166B4                               ; 166A8  670a
    btst.b  #$4, $58(a6)                            ; 166AA  082e00040058  colisao
    bne.w   loc_168AE                               ; 166B0  660001fc
loc_166B4:
    moveq   #$20, d0                                ; 166B4  7020
    move.w  d0, $42(a6)                             ; 166B6  3d400042  acel_x
    move.w  d0, $48(a6)                             ; 166BA  3d400048  acel_z
    andi.w  #$f0, d6                                ; 166BE  024600f0
    bne.b   loc_166EE                               ; 166C2  662a
    subq.b  #$1, $25(a6)                            ; 166C4  532e0025
    beq.w   loc_16622                               ; 166C8  6700ff58
    moveq   #$0, d0                                 ; 166CC  7000
    move.w  d0, $44(a6)                             ; 166CE  3d400044  alvo_vel_x
    move.w  d0, $4a(a6)                             ; 166D2  3d40004a  alvo_vel_z
    tst.w   $40(a6)                                 ; 166D6  4a6e0040  vel_x
    bne.w   loc_16BF0                               ; 166DA  66000514
    tst.w   $46(a6)                                 ; 166DE  4a6e0046  vel_z
    bne.w   loc_16BF0                               ; 166E2  6600050c
    addq.b  #$1, $24(a6)                            ; 166E6  522e0024  duracao_do_passo
    bra.w   loc_16BF0                               ; 166EA  60000504
loc_166EE:
    move.b  #$3c, $25(a6)                           ; 166EE  1d7c003c0025
    move.b  d6, d0                                  ; 166F4  1006
    andi.b  #$c0, d0                                ; 166F6  020000c0
    beq.b   loc_16732                               ; 166FA  6736
    move.b  d6, d0                                  ; 166FC  1006
    andi.b  #$30, d0                                ; 166FE  02000030
    beq.b   loc_16754                               ; 16702  6750
    moveq   #$16, d0                                ; 16704  7016
    move.w  d0, $42(a6)                             ; 16706  3d400042  acel_x
    move.w  d0, $48(a6)                             ; 1670A  3d400048  acel_z
    move.w  #$fef0, $44(a6)                         ; 1670E  3d7cfef00044  alvo_vel_x
    move.w  #$110, $4a(a6)                          ; 16714  3d7c0110004a  alvo_vel_z
    bset.b  #$4, $c(a6)                             ; 1671A  08ee0004000c  direcao(b7)/costas(b4)
    btst.b  #$4, d6                                 ; 16720  08060004
    bne.b   loc_16764                               ; 16724  663e
    neg.w   $4a(a6)                                 ; 16726  446e004a  alvo_vel_z
    bclr.b  #$4, $c(a6)                             ; 1672A  08ae0004000c  direcao(b7)/costas(b4)
    bra.b   loc_16764                               ; 16730  6032
loc_16732:
    clr.w   $44(a6)                                 ; 16732  426e0044  alvo_vel_x
    move.w  #$180, $4a(a6)                          ; 16736  3d7c0180004a  alvo_vel_z
    bset.b  #$4, $c(a6)                             ; 1673C  08ee0004000c  direcao(b7)/costas(b4)
    btst.b  #$4, d6                                 ; 16742  08060004
    bne.b   loc_1677A                               ; 16746  6632
    neg.w   $4a(a6)                                 ; 16748  446e004a  alvo_vel_z
    bclr.b  #$4, $c(a6)                             ; 1674C  08ae0004000c  direcao(b7)/costas(b4)
    bra.b   loc_1677A                               ; 16752  6026
loc_16754:
    bset.b  #$4, $c(a6)                             ; 16754  08ee0004000c  direcao(b7)/costas(b4)
    clr.w   $4a(a6)                                 ; 1675A  426e004a  alvo_vel_z
    move.w  #$fe80, $44(a6)                         ; 1675E  3d7cfe800044  alvo_vel_x
loc_16764:
    bset.b  #$7, $c(a6)                             ; 16764  08ee0007000c  direcao(b7)/costas(b4)
    btst.b  #$7, d6                                 ; 1676A  08060007
    bne.b   loc_1677A                               ; 1676E  660a
    neg.w   $44(a6)                                 ; 16770  446e0044  alvo_vel_x
    bclr.b  #$7, $c(a6)                             ; 16774  08ae0007000c  direcao(b7)/costas(b4)
loc_1677A:
    lea.l   $16de4(pc), a0                          ; 1677A  41fa0668  script_16DE4
    btst.b  #$4, $c(a6)                             ; 1677E  082e0004000c  direcao(b7)/costas(b4)
    bne.b   loc_1678A                               ; 16784  6604
    lea.l   $16e2e(pc), a0                          ; 16786  41fa06a6  script_16E2E
loc_1678A:
    move.l  a0, $28(a6)                             ; 1678A  2d480028  script
    bra.w   loc_16BF0                               ; 1678E  60000460
loc_16792:
    move.b  #$2, $22(a6)                            ; 16792  1d7c00020022  estado
    moveq   #$0, d0                                 ; 16798  7000
    move.w  d0, $46(a6)                             ; 1679A  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1679E  3d40004a  alvo_vel_z
    move.b  d0, $23(a6)                             ; 167A2  1d400023  passo_do_script
    move.b  #$1, $24(a6)                            ; 167A6  1d7c00010024  duracao_do_passo
    lea.l   $16e78(pc), a0                          ; 167AC  41fa06ca  script_16E78
    move.l  a0, $28(a6)                             ; 167B0  2d480028  script

; --------------------------------------------------------------------------------
gilius_no_azul_estado_02:
    bsr.w   sub_165FC                               ; 167B4  6100fe46
    bcc.w   loc_16A76                               ; 167B8  640002bc
    btst.b  #$1, d7                                 ; 167BC  08070001
    bne.w   loc_16834                               ; 167C0  66000072
    btst.b  #$2, d7                                 ; 167C4  08070002
    beq.b   loc_167E6                               ; 167C8  671c
    btst.b  #$4, $58(a6)                            ; 167CA  082e00040058  colisao
    beq.b   loc_167E6                               ; 167D0  6714
    move.w  #$100, d0                               ; 167D2  303c0100
    tst.w   $40(a6)                                 ; 167D6  4a6e0040  vel_x
    bpl.b   loc_167DE                               ; 167DA  6a02
    neg.w   d0                                      ; 167DC  4440
loc_167DE:
    move.w  d0, $40(a6)                             ; 167DE  3d400040  vel_x
    bra.w   loc_168A6                               ; 167E2  600000c2
loc_167E6:
    move.b  $58(a6), d0                             ; 167E6  102e0058  colisao
    andi.w  #$c0, d0                                ; 167EA  024000c0
    bne.w   loc_16622                               ; 167EE  6600fe32
    andi.w  #$f0, d6                                ; 167F2  024600f0
    move.w  #$80, $42(a6)                           ; 167F6  3d7c00800042  acel_x
    cmpi.w  #$80, d6                                ; 167FC  0c460080
    beq.b   loc_16824                               ; 16800  6722
    cmpi.w  #$40, d6                                ; 16802  0c460040
    beq.b   loc_16814                               ; 16806  670c
    lea.l   $16de4(pc), a0                          ; 16808  41fa05da  script_16DE4
    move.l  a0, $28(a6)                             ; 1680C  2d480028  script
    bra.w   loc_1667C                               ; 16810  6000fe6a
loc_16814:
    bclr.b  #$7, $c(a6)                             ; 16814  08ae0007000c  direcao(b7)/costas(b4)
    move.w  #$400, $44(a6)                          ; 1681A  3d7c04000044  alvo_vel_x
    bra.w   loc_16BF0                               ; 16820  600003ce
loc_16824:
    bset.b  #$7, $c(a6)                             ; 16824  08ee0007000c  direcao(b7)/costas(b4)
    move.w  #$fc00, $44(a6)                         ; 1682A  3d7cfc000044  alvo_vel_x
    bra.w   loc_16BF0                               ; 16830  600003be
loc_16834:
    move.b  #$3, $22(a6)                            ; 16834  1d7c00030022  estado
    move.w  #$fd00, $4c(a6)                         ; 1683A  3d7cfd00004c  vel_y
    clr.b   $23(a6)                                 ; 16840  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 16844  1d7c00010024  duracao_do_passo
    lea.l   $16f3c(pc), a0                          ; 1684A  41fa06f0  script_16F3C
    move.l  a0, $28(a6)                             ; 1684E  2d480028  script
    bclr.b  #$4, $58(a6)                            ; 16852  08ae00040058  colisao
    clr.b   $25(a6)                                 ; 16858  422e0025

; --------------------------------------------------------------------------------
gilius_no_azul_estado_03:
    btst.b  #$4, $58(a6)                            ; 1685C  082e00040058  colisao
    bne.b   loc_1688E                               ; 16862  662a
    tst.b   $25(a6)                                 ; 16864  4a2e0025
    bne.b   loc_16882                               ; 16868  6618
    move.b  $58(a6), d0                             ; 1686A  102e0058  colisao
    andi.w  #$c0, d0                                ; 1686E  024000c0
    bne.b   loc_16882                               ; 16872  660e
    moveq   #$1, d5                                 ; 16874  7a01
    move.l  a5, -(a7)                               ; 16876  2f0d
    moveq   #$0, d0                                 ; 16878  7000
    movea.l (a7)+, a5                               ; 1687A  2a5f
    tst.b   d0                                      ; 1687C  4a00
    beq.w   loc_16BF0                               ; 1687E  67000370
loc_16882:
    clr.w   $40(a6)                                 ; 16882  426e0040  vel_x
    clr.w   $44(a6)                                 ; 16886  426e0044  alvo_vel_x
    bra.w   loc_16BF0                               ; 1688A  60000364
loc_1688E:
    move.b  #$80, d6                                ; 1688E  1c3c0080
    moveq   #$0, d7                                 ; 16892  7e00
    btst.b  #$7, $c(a6)                             ; 16894  082e0007000c  direcao(b7)/costas(b4)
    bne.w   loc_1667C                               ; 1689A  6600fde0
    move.b  #$40, d6                                ; 1689E  1c3c0040
    bra.w   loc_1667C                               ; 168A2  6000fdd8
loc_168A6:
    move.b  #$5, $22(a6)                            ; 168A6  1d7c00050022  estado
    bra.b   loc_168B4                               ; 168AC  6006
loc_168AE:
    move.b  #$4, $22(a6)                            ; 168AE  1d7c00040022  estado
loc_168B4:
    lea.l   $16f56(pc), a0                          ; 168B4  41fa06a0  script_16F56
    move.l  a0, $28(a6)                             ; 168B8  2d480028  script
    move.b  #$7, $24(a6)                            ; 168BC  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 168C2  7000
    move.b  d0, $23(a6)                             ; 168C4  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 168C8  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 168CC  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 168D0  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 168D4  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 168D8  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 168DC  3d40004a  alvo_vel_z
    bclr.b  #$4, $58(a6)                            ; 168E0  08ae00040058  colisao

; --------------------------------------------------------------------------------
gilius_no_azul_estado_04:
    cmpi.b  #$1, $23(a6)                            ; 168E6  0c2e00010023  passo_do_script
    bcs.w   loc_16BF0                               ; 168EC  65000302
    bne.b   loc_1693C                               ; 168F0  664a
    cmpi.b  #$1, $24(a6)                            ; 168F2  0c2e00010024  duracao_do_passo
    bne.w   loc_16BF0                               ; 168F8  660002f6
    move.w  #$fa00, d0                              ; 168FC  303cfa00
    cmpi.b  #$4, $22(a6)                            ; 16900  0c2e00040022  estado
    beq.b   loc_1690C                               ; 16906  6704
    move.w  #$f800, d0                              ; 16908  303cf800
loc_1690C:
    move.w  d0, $4c(a6)                             ; 1690C  3d40004c  vel_y
    andi.w  #$c0, d6                                ; 16910  024600c0
    beq.w   loc_16BF0                               ; 16914  670002da
    move.w  #$ff00, d1                              ; 16918  323cff00
    bset.b  #$7, $c(a6)                             ; 1691C  08ee0007000c  direcao(b7)/costas(b4)
    btst.b  #$7, d6                                 ; 16922  08060007
    bne.b   loc_16930                               ; 16926  6608
    bclr.b  #$7, $c(a6)                             ; 16928  08ae0007000c  direcao(b7)/costas(b4)
    neg.w   d1                                      ; 1692E  4441
loc_16930:
    move.w  d1, $40(a6)                             ; 16930  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 16934  3d410044  alvo_vel_x
    bra.w   loc_16BF0                               ; 16938  600002b6
loc_1693C:
    btst.b  #$4, $58(a6)                            ; 1693C  082e00040058  colisao
    bne.b   loc_1698E                               ; 16942  664a
    move.b  #$ff, $24(a6)                           ; 16944  1d7c00ff0024  duracao_do_passo
    move.b  #$2, $23(a6)                            ; 1694A  1d7c00020023  passo_do_script
    tst.b   $4c(a6)                                 ; 16950  4a2e004c  vel_y
    bmi.b   loc_1695C                               ; 16954  6b06
    move.b  #$3, $23(a6)                            ; 16956  1d7c00030023  passo_do_script
loc_1695C:
    clr.w   $44(a6)                                 ; 1695C  426e0044  alvo_vel_x
    move.w  #$10, $42(a6)                           ; 16960  3d7c00100042  acel_x
    andi.w  #$c0, d6                                ; 16966  024600c0
    beq.w   loc_16BF0                               ; 1696A  67000284
    move.w  #$ff00, d1                              ; 1696E  323cff00
    bset.b  #$7, $c(a6)                             ; 16972  08ee0007000c  direcao(b7)/costas(b4)
    btst.b  #$7, d6                                 ; 16978  08060007
    bne.b   loc_16986                               ; 1697C  6608
    bclr.b  #$7, $c(a6)                             ; 1697E  08ae0007000c  direcao(b7)/costas(b4)
    neg.w   d1                                      ; 16984  4441
loc_16986:
    move.w  d1, $44(a6)                             ; 16986  3d410044  alvo_vel_x
    bra.w   loc_16BF0                               ; 1698A  60000264
loc_1698E:
    cmpi.b  #$4, $23(a6)                            ; 1698E  0c2e00040023  passo_do_script
    beq.b   loc_169BE                               ; 16994  6728
    move.b  #$4, $22(a6)                            ; 16996  1d7c00040022  estado
    lea.l   $16f56(pc), a0                          ; 1699C  41fa05b8  script_16F56
    move.l  a0, $28(a6)                             ; 169A0  2d480028  script
    move.b  #$4, $23(a6)                            ; 169A4  1d7c00040023  passo_do_script
    move.b  #$7, $24(a6)                            ; 169AA  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 169B0  7000
    move.w  d0, $40(a6)                             ; 169B2  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 169B6  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 169BA  3d400044  alvo_vel_x
loc_169BE:
    cmpi.b  #$1, $24(a6)                            ; 169BE  0c2e00010024  duracao_do_passo
    beq.w   loc_16622                               ; 169C4  6700fc5c
    bra.w   loc_16BF0                               ; 169C8  60000226

; --------------------------------------------------------------------------------
gilius_no_azul_estado_29:
    lea.l   $16d00(pc), a1                          ; 169CC  43fa0332  tabela_de_alcance_dos_golpes_gilius_no_azul
    jsr     jogador_escolhe_ataque                  ; 169D0  4eb90000a98e  Jogador: testa os inimigos e escolhe o golpe conforme distancia e estado do alvo.
    lea.l   $16d1c(pc), a0                          ; 169D6  41fa0344  tabela_de_golpes_gilius_no_azul
    add.w   d3, d3                                  ; 169DA  d643
    add.w   d3, d3                                  ; 169DC  d643
    movea.l (a0, d3.w), a0                          ; 169DE  20703000
    jmp     (a0)                                    ; 169E2  4ed0

; --------------------------------------------------------------------------------
gilius_no_azul_golpe_0:
    move.b  #$16, $22(a6)                           ; 169E4  1d7c00160022  estado
    lea.l   $16ec2(pc), a0                          ; 169EA  41fa04d6  script_16EC2
loc_169EE:
    move.l  a0, $28(a6)                             ; 169EE  2d480028  script
    move.b  #$1, $24(a6)                            ; 169F2  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 169F8  7000
    move.b  d0, $23(a6)                             ; 169FA  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 169FE  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 16A02  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 16A06  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 16A0A  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 16A0E  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 16A12  3d40004a  alvo_vel_z

; --------------------------------------------------------------------------------
gilius_no_azul_estado_20:
    tst.b   $23(a6)                                 ; 16A16  4a2e0023  passo_do_script
    bne.w   loc_16A58                               ; 16A1A  6600003c
    cmpi.b  #$2, $24(a6)                            ; 16A1E  0c2e00020024  duracao_do_passo
    bcs.w   loc_16BF0                               ; 16A24  650001ca
    beq.w   loc_16622                               ; 16A28  6700fbf8
    bsr.w   sub_165FC                               ; 16A2C  6100fbce
    bcc.w   loc_16A76                               ; 16A30  64000044
    btst.b  #$1, d7                                 ; 16A34  08070001
    bne.w   gilius_no_azul_estado_29                ; 16A38  6600ff92
    btst.b  #$2, d7                                 ; 16A3C  08070002
    beq.b   loc_16A4C                               ; 16A40  670a
    btst.b  #$4, $58(a6)                            ; 16A42  082e00040058  colisao
    bne.w   loc_168AE                               ; 16A48  6600fe64
loc_16A4C:
    andi.w  #$f0, d6                                ; 16A4C  024600f0
    bne.w   loc_1667C                               ; 16A50  6600fc2a
    bra.w   loc_16BF0                               ; 16A54  6000019a
loc_16A58:
    cmpi.b  #$3, $23(a6)                            ; 16A58  0c2e00030023  passo_do_script
    bne.w   loc_16BF0                               ; 16A5E  66000190
    cmpi.b  #$1, $24(a6)                            ; 16A62  0c2e00010024  duracao_do_passo
    bne.w   loc_16BF0                               ; 16A68  66000186
    jsr     sub_2EC90                               ; 16A6C  4eb90002ec90
    bra.w   loc_16BF0                               ; 16A72  6000017c
loc_16A76:
    move.b  #$3, $ec9f.w                            ; 16A76  11fc0003ec9f  magia_em_curso
    move.b  $ed09.w, $eca1.w                        ; 16A7C  11f8ed09eca1
    move.b  #$1f, $22(a6)                           ; 16A82  1d7c001f0022  estado
    lea.l   $16d80(pc), a0                          ; 16A88  41fa02f6  script_16D80
    bra.w   loc_169EE                               ; 16A8C  6000ff60

; --------------------------------------------------------------------------------
gilius_no_azul_estado_31:
    tst.b   $ec9f.w                                 ; 16A90  4a38ec9f  magia_em_curso
    bne.w   loc_16BF0                               ; 16A94  6600015a
    clr.b   $30(a5)                                 ; 16A98  422d0030
    bra.w   loc_16622                               ; 16A9C  6000fb84

; --------------------------------------------------------------------------------
sub_16AA0:
    move.b  #$b, $22(a6)                            ; 16AA0  1d7c000b0022  estado
    lea.l   $17004(pc), a0                          ; 16AA6  41fa055c  script_17004
    move.b  #$ff, $79(a6)                           ; 16AAA  1d7c00ff0079  golpe_recebido
    clr.b   $7a(a6)                                 ; 16AB0  422e007a
    bra.b   loc_16ADA                               ; 16AB4  6024

; --------------------------------------------------------------------------------
gilius_no_azul_reacao_00:
    moveq   #$95, d0                                ; 16AB6  7095
    jsr     toca_som                                ; 16AB8  4eb900003616  Poe o comando D0 na fila $EC40.
    jsr     sub_2E498                               ; 16ABE  4eb90002e498
    jmp     sub_1440C                               ; 16AC4  4ef90001440c

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_16ACA:
    move.b  #$6, $22(a6)                            ; 16ACA  1d7c00060022  estado
    lea.l   $16fb0(pc), a0                          ; 16AD0  41fa04de  script_16FB0
    move.b  #$ff, $79(a6)                           ; 16AD4  1d7c00ff0079  golpe_recebido
loc_16ADA:
    move.b  $79(a6), $7b(a6)                        ; 16ADA  1d6e0079007b  golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                 ; 16AE0  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 16AE4  2d480028  script
    clr.b   $23(a6)                                 ; 16AE8  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 16AEC  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 16AF2  7000
    move.w  d0, $40(a6)                             ; 16AF4  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 16AF8  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 16AFC  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 16B00  3d40004a  alvo_vel_z
    move.b  $7a(a6), d0                             ; 16B04  102e007a
    jmp     desconta_energia                        ; 16B08  4ef90000c726

; --------------------------------------------------------------------------------
gilius_no_azul_estado_06:
    tst.b   $23(a6)                                 ; 16B0E  4a2e0023  passo_do_script
    bne.w   loc_16BF0                               ; 16B12  660000dc
    cmpi.b  #$2, $24(a6)                            ; 16B16  0c2e00020024  duracao_do_passo
    bne.w   loc_16BF0                               ; 16B1C  660000d2
    clr.b   $7b(a6)                                 ; 16B20  422e007b  vulnerabilidade
    bra.w   loc_16622                               ; 16B24  6000fafc

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_16B28:
    tst.b   $70(a6)                                 ; 16B28  4a2e0070  energia
    beq.w   sub_16B80                               ; 16B2C  67000052
    move.b  #$ff, $7b(a6)                           ; 16B30  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 16B36  422e0079  golpe_recebido
    move.b  #$12, $22(a6)                           ; 16B3A  1d7c00120022  estado
    lea.l   $1703e(pc), a0                          ; 16B40  41fa04fc  script_1703E
    move.l  a0, $28(a6)                             ; 16B44  2d480028  script
    clr.b   $23(a6)                                 ; 16B48  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 16B4C  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 16B52  7000
    move.w  d0, $40(a6)                             ; 16B54  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 16B58  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 16B5C  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 16B60  3d40004a  alvo_vel_z
    rts                                             ; 16B64  4e75

; --------------------------------------------------------------------------------
gilius_no_azul_estado_18:
    tst.b   $23(a6)                                 ; 16B66  4a2e0023  passo_do_script
    bne.w   loc_16BF0                               ; 16B6A  66000084
    cmpi.b  #$2, $24(a6)                            ; 16B6E  0c2e00020024  duracao_do_passo
    bne.w   loc_16BF0                               ; 16B74  6600007a
    clr.b   $7b(a6)                                 ; 16B78  422e007b  vulnerabilidade
    bra.w   loc_16622                               ; 16B7C  6000faa4

; --------------------------------------------------------------------------------
sub_16B80:
    jsr     sub_0A824                               ; 16B80  4eb90000a824
    clr.b   $70(a6)                                 ; 16B86  422e0070  energia
    move.b  #$ff, $7b(a6)                           ; 16B8A  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 16B90  422e0079  golpe_recebido
    move.b  #$13, $22(a6)                           ; 16B94  1d7c00130022  estado
    lea.l   $1703e(pc), a0                          ; 16B9A  41fa04a2  script_1703E
    move.l  a0, $28(a6)                             ; 16B9E  2d480028  script
    clr.b   $23(a6)                                 ; 16BA2  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 16BA6  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 16BAC  7000
    move.w  d0, $40(a6)                             ; 16BAE  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 16BB2  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 16BB6  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 16BBA  3d40004a  alvo_vel_z
    rts                                             ; 16BBE  4e75

; --------------------------------------------------------------------------------
gilius_no_azul_estado_19:
    tst.b   $23(a6)                                 ; 16BC0  4a2e0023  passo_do_script
    bne.w   loc_16BF0                               ; 16BC4  6600002a
    cmpi.b  #$2, $24(a6)                            ; 16BC8  0c2e00020024  duracao_do_passo
    bne.w   loc_16BF0                               ; 16BCE  66000020
    jsr     libera_paleta                           ; 16BD2  4eb90000400e  Libera a linha de paleta do objeto.
    clr.b   $7b(a6)                                 ; 16BD8  422e007b  vulnerabilidade
    movea.w $1c(a5), a0                             ; 16BDC  306d001c
    bset.b  #$5, (a0)                               ; 16BE0  08d00005
    jsr     oculta_sprite                           ; 16BE4  4eb900004400  Marca o registro de sprite como escondido.
    clr.w   $0(a6)                                  ; 16BEA  426e0000  flags
    rts                                             ; 16BEE  4e75
loc_16BF0:
    jsr     acelera_x                               ; 16BF0  4eb9000045c4  Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z                               ; 16BF6  4eb9000045d8  Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade                               ; 16BFC  4eb900004626  Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao                         ; 16C02  4eb90000458e  Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     sub_0AF7A                               ; 16C08  4eb90000af7a
    jsr     colisao_cenario                         ; 16C0E  4eb90000c42c  Compara com o mapa de alturas.
    jsr     script_com_caixa_salvando               ; 16C14  4eb90000bd54  Salva a posicao base e cai em $BD66.
    jsr     aplica_golpe                            ; 16C1A  4eb90000ad26  Colisao golpe contra corpo; escreve +$79 no alvo.
    tst.b   d0                                      ; 16C20  4a00
    beq.b   loc_16C32                               ; 16C22  670e
    cmpi.b  #$3, $22(a6)                            ; 16C24  0c2e00030022  estado
    bne.b   loc_16C32                               ; 16C2A  6606
    move.b  #$1, $25(a6)                            ; 16C2C  1d7c00010025
loc_16C32:
    jmp     desenha_base_centro                     ; 16C32  4ef9000041fa
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 16C38
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 16C48

tabela_de_estados_gilius_no_azul:            ; 16C50
    dc.l    gilius_no_azul_estado_00                    ; [00] $16650
    dc.l    gilius_no_azul_estado_01                    ; [01] $1668C
    dc.l    gilius_no_azul_estado_02                    ; [02] $167B4
    dc.l    gilius_no_azul_estado_03                    ; [03] $1685C
    dc.l    gilius_no_azul_estado_04                    ; [04] $168E6
    dc.l    gilius_no_azul_estado_04                    ; [05] $168E6
    dc.l    gilius_no_azul_estado_06                    ; [06] $16B0E
    dc.l    gilius_no_azul_estado_06                    ; [07] $16B0E
    dc.l    gilius_no_azul_estado_06                    ; [08] $16B0E
    dc.l    gilius_no_azul_estado_06                    ; [09] $16B0E
    dc.l    gilius_no_azul_estado_06                    ; [10] $16B0E
    dc.l    gilius_no_azul_estado_06                    ; [11] $16B0E
    dc.l    gilius_no_azul_estado_06                    ; [12] $16B0E
    dc.l    gilius_no_azul_estado_06                    ; [13] $16B0E
    dc.l    gilius_no_azul_estado_06                    ; [14] $16B0E
    dc.l    gilius_no_azul_estado_06                    ; [15] $16B0E
    dc.l    gilius_no_azul_estado_06                    ; [16] $16B0E
    dc.l    gilius_no_azul_estado_06                    ; [17] $16B0E
    dc.l    gilius_no_azul_estado_18                    ; [18] $16B66
    dc.l    gilius_no_azul_estado_19                    ; [19] $16BC0
    dc.l    gilius_no_azul_estado_20                    ; [20] $16A16
    dc.l    gilius_no_azul_estado_20                    ; [21] $16A16
    dc.l    gilius_no_azul_estado_20                    ; [22] $16A16
    dc.l    gilius_no_azul_estado_20                    ; [23] $16A16
    dc.l    gilius_no_azul_estado_20                    ; [24] $16A16
    dc.l    gilius_no_azul_estado_20                    ; [25] $16A16
    dc.l    gilius_no_azul_estado_20                    ; [26] $16A16
    dc.l    gilius_no_azul_estado_20                    ; [27] $16A16
    dc.l    gilius_no_azul_estado_20                    ; [28] $16A16
    dc.l    gilius_no_azul_estado_29                    ; [29] $169CC
    dc.l    gilius_no_azul_estado_29                    ; [30] $169CC
    dc.l    gilius_no_azul_estado_31                    ; [31] $16A90

tabela_de_reacoes_gilius_no_azul:            ; 16CD0
    dc.l    gilius_no_azul_reacao_00                    ; [00] $16AB6
    dc.l    gilius_no_azul_reacao_00                    ; [01] $16AB6
    dc.l    gilius_no_azul_reacao_00                    ; [02] $16AB6
    dc.l    gilius_no_azul_reacao_00                    ; [03] $16AB6
    dc.l    gilius_no_azul_reacao_00                    ; [04] $16AB6
    dc.l    gilius_no_azul_reacao_00                    ; [05] $16AB6
    dc.l    gilius_no_azul_reacao_00                    ; [06] $16AB6
    dc.l    gilius_no_azul_reacao_00                    ; [07] $16AB6
    dc.l    gilius_no_azul_reacao_00                    ; [08] $16AB6
    dc.l    gilius_no_azul_reacao_00                    ; [09] $16AB6
    dc.l    gilius_no_azul_reacao_00                    ; [10] $16AB6
    dc.l    gilius_no_azul_reacao_00                    ; [11] $16AB6
tabela_de_alcance_dos_golpes_gilius_no_azul:            ; 16D00
    dc.l    script_16EC2                                ; [00] $16EC2
    dc.l    script_16EC2                                ; [01] $16EC2
    dc.l    script_16EC2                                ; [02] $16EC2
    dc.l    script_16EC2                                ; [03] $16EC2
    dc.l    script_16EC2                                ; [04] $16EC2
    dc.l    script_16EC2                                ; [05] $16EC2
    dc.l    script_16EC2                                ; [06] $16EC2
tabela_de_golpes_gilius_no_azul:            ; 16D1C
    dc.l    gilius_no_azul_golpe_0                      ; [00] $169E4
    dc.l    gilius_no_azul_golpe_0                      ; [01] $169E4
    dc.l    gilius_no_azul_golpe_0                      ; [02] $169E4
    dc.l    gilius_no_azul_golpe_0                      ; [03] $169E4
    dc.l    gilius_no_azul_golpe_0                      ; [04] $169E4
    dc.l    gilius_no_azul_golpe_0                      ; [05] $169E4
    dc.l    gilius_no_azul_golpe_0                      ; [06] $169E4
    dc.w    $0000,$0000,$0100,$0000,$FF00,$0000,$0000,$0000; 16D38
    dc.w    $0000,$FF00,$00B5,$FF4B,$FF4B,$FF4B,$0000,$0000; 16D48
    dc.w    $0000,$0100,$00B5,$00B5,$FF4B,$00B5,$0000,$0000; 16D58
    dc.w    $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000; 16D68
    dc.w    $0000,$00FF,$0000,$0000                     ; 16D78

script_16D80:                    ; 16D80  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur 255  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    ; dur   6  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    ; dur 255  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    ; dur 255  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    dc.b    $FF,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.b    $06,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.b    $FF,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.b    $FF,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.w    $843D,$0400,$843C,$0100,$843D,$0400,$843D,$0400; 16DB2
    dc.w    $0000,$00FF,$0000,$0000                     ; 16DC2

script_16DCA:                    ; 16DCA  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur   6  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    dc.b    $06,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.w    $83B0,$0DE8,$0000,$00FF,$0000,$0000         ; 16DD8

script_16DE4:                    ; 16DE4  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx   10  dy   11  quadro  613   caixa [-22, 2, -71, -11]
    ; dur   6  flags 1  dx    9  dy   12  quadro  614   caixa [-21, 3, -72, -12]
    ; dur   6  flags 1  dx    6  dy    2  quadro  615   caixa [-18, 6, -62, -2]
    ; dur   6  flags 1  dx    7  dy    3  quadro  616   caixa [-19, 5, -63, -3]
    dc.b    $06,$01,$00,$0A,$00,$0B,$EA,$02,$B9,$F5,$02,$65
    dc.b    $06,$01,$00,$09,$00,$0C,$EB,$03,$B8,$F4,$02,$66
    dc.b    $06,$01,$00,$06,$00,$02,$EE,$06,$C2,$FE,$02,$67
    dc.b    $06,$01,$00,$07,$00,$03,$ED,$05,$C1,$FD,$02,$68
    dc.w    $83AE,$03E3,$83AE,$04E3,$83AE,$07EC,$83AE,$06EC; 16E16
    dc.w    $0000,$00FF,$0000,$0000                     ; 16E26

script_16E2E:                    ; 16E2E  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx   -5  dy    0  quadro  617   caixa [-7, 17, -60, 0]
    ; dur   6  flags 1  dx   -6  dy    5  quadro  618   caixa [-6, 18, -65, -5]
    ; dur   6  flags 1  dx    4  dy    3  quadro  619   caixa [-16, 8, -63, -3]
    ; dur   6  flags 1  dx   -4  dy    3  quadro  620   caixa [-8, 16, -63, -3]
    dc.b    $06,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$69
    dc.b    $06,$01,$FF,$FA,$00,$05,$FA,$12,$BF,$FB,$02,$6A
    dc.b    $06,$01,$00,$04,$00,$03,$F0,$08,$C1,$FD,$02,$6B
    dc.b    $06,$01,$FF,$FC,$00,$03,$F8,$10,$C1,$FD,$02,$6C
    dc.w    $83AF,$06EE,$83AF,$07EA,$83AF,$FDEB,$83AF,$05EC; 16E60
    dc.w    $0000,$00FF,$0000,$0000                     ; 16E70

script_16E78:                    ; 16E78  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   4  flags 1  dx    2  dy    0  quadro  621   caixa [-14, 10, -60, 0]
    ; dur   4  flags 1  dx   -5  dy    0  quadro  622   caixa [-7, 17, -60, 0]
    ; dur   4  flags 1  dx   -2  dy   -2  quadro  623   caixa [-10, 14, -58, 2]
    ; dur   4  flags 1  dx   -5  dy   -2  quadro  624   caixa [-7, 17, -58, 2]
    dc.b    $04,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$6D
    dc.b    $04,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$6E
    dc.b    $04,$01,$FF,$FE,$FF,$FE,$F6,$0E,$C6,$02,$02,$6F
    dc.b    $04,$01,$FF,$FB,$FF,$FE,$F9,$11,$C6,$02,$02,$70
    dc.w    $83B0,$05E8,$83B0,$0CE6,$83B0,$09EA,$83B0,$0CE8; 16EAA
    dc.w    $0508,$0005,$3060,$E8FE                     ; 16EBA

script_16EC2:                    ; 16EC2  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur   8  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    ; dur   4  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    ; dur   4  flags 1  dx   -4  dy    0  quadro  629   caixa [-8, 16, -60, 0]
    ; dur   4  flags 1  dx   -4  dy    0  quadro  630   caixa [-8, 16, -60, 0]
    ; dur   4  flags 1  dx   -2  dy    0  quadro  631   caixa [-10, 14, -60, 0]
    ; dur  26  flags 1  dx   -2  dy    0  quadro  631   caixa [-10, 14, -60, 0]
    ; dur   2  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    dc.b    $08,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.b    $04,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$75
    dc.b    $04,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$76
    dc.b    $04,$01,$FF,$FE,$00,$00,$F6,$0E,$C4,$00,$02,$77
    dc.b    $1A,$01,$FF,$FE,$00,$00,$F6,$0E,$C4,$00,$02,$77
    dc.b    $02,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.w    $83B0,$0DE8,$83B0,$0DE8,$83B0,$0AE8,$83B0,$0AE7; 16F18
    dc.w    $83B0,$0AE9,$83B0,$0AE9,$83B0,$0DE8,$0504,$0000; 16F28
    dc.w    $0034,$D0F0                                 ; 16F38

script_16F3C:                    ; 16F3C  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur 255  flags 1  dx    0  dy   -4  quadro  636   caixa [-12, 12, -56, 4]
    dc.b    $FF,$01,$00,$00,$FF,$FC,$F4,$0C,$C8,$04,$02,$7C
    dc.w    $83B0,$07EC,$0000,$00FF,$0000,$0000         ; 16F4A

script_16F56:                    ; 16F56  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur   2  flags 1  dx   13  dy    0  quadro  634   caixa [-25, -1, -60, 0]
    ; dur   2  flags 1  dx   13  dy    0  quadro  634   caixa [-25, -1, -60, 0]
    ; dur  60  flags 1  dx   13  dy    0  quadro  634   caixa [-25, -1, -60, 0]
    ; dur  60  flags 1  dx    2  dy    0  quadro  635   caixa [-14, 10, -60, 0]
    ; dur   2  flags 1  dx   13  dy    0  quadro  634   caixa [-25, -1, -60, 0]
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A
    dc.b    $3C,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A
    dc.b    $3C,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$7B
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A
    dc.w    $83B1,$FADC,$83B1,$FADC,$83B1,$FADC,$83B1,$05D8; 16F94
    dc.w    $83B1,$FADC,$0000,$00FF,$0000,$0000         ; 16FA4

script_16FB0:                    ; 16FB0  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur  30  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    ; dur   4  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    ; dur   4  flags 1  dx   -4  dy    0  quadro  632   caixa [-8, 16, -60, 0]
    ; dur   4  flags 1  dx   -6  dy    0  quadro  633   caixa [-6, 18, -60, 0]
    ; dur   8  flags 1  dx   -6  dy    0  quadro  633   caixa [-6, 18, -60, 0]
    ; dur  12  flags 1  dx   -4  dy    0  quadro  632   caixa [-8, 16, -60, 0]
    dc.b    $1E,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.b    $04,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$78
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$79
    dc.b    $08,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$79
    dc.b    $0C,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$78
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 16FFA

script_17004:                    ; 17004  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur  10  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    ; dur  12  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    ; dur  12  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    dc.b    $0A,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.b    $0C,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.b    $0C,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.w    $83B0,$0DE8,$83B2,$F200,$83B3,$EE00,$0000,$00FF; 1702A
    dc.w    $0000,$0000                                 ; 1703A

script_1703E:                    ; 1703E  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur   8  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.w    $FFFF,$4E71,$4E71                           ; 1704C

; --------------------------------------------------------------------------------
sub_17052:
    lea.l   $170a4(pc), a0                          ; 17052  41fa0050
    move.l  a0, $2(a6)                              ; 17056  2d480002  manipulador
    move.w  #$f40c, $52(a6)                         ; 1705A  3d7cf40c0052
    move.b  #$44, $b(a6)                            ; 17060  1d7c0044000b  paleta
    move.b  #$1, $24(a6)                            ; 17066  1d7c00010024  duracao_do_passo
    move.b  #$10, $73(a6)                           ; 1706C  1d7c00100073  golpes_que_da
    move.b  #$30, $72(a6)                           ; 17072  1d7c00300072  golpes_que_recebe
    bsr.w   sub_175D6                               ; 17078  6100055c
    jsr     libera_paleta                           ; 1707C  4eb90000400e  Libera a linha de paleta do objeto.
    jsr     aloca_paleta                            ; 17082  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    move.l  a6, -(a7)                               ; 17088  2f0e
    lea.l   $80(a6), a6                             ; 1708A  4dee0080  objeto_acoplado
    jsr     libera_paleta                           ; 1708E  4eb90000400e  Libera a linha de paleta do objeto.
    jsr     aloca_paleta                            ; 17094  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    movea.l (a7)+, a6                               ; 1709A  2c5f
    moveq   #$15, d0                                ; 1709C  7015
    jmp     monta_cavaleiro                         ; 1709E  4ef90000af12

; --------------------------------------------------------------------------------
sub_170A4:
    tst.b   $ec9f.w                                 ; 170A4  4a38ec9f  magia_em_curso
    beq.b   loc_170B8                               ; 170A8  670e
    cmpi.b  #$3, $ec9f.w                            ; 170AA  0c380003ec9f  magia_em_curso
    beq.b   loc_170B8                               ; 170B0  6706
    jmp     desenha_base_centro                     ; 170B2  4ef9000041fa
loc_170B8:
    jsr     restaura_posicao                        ; 170B8  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    bclr.b  #$7, $d(a6)                             ; 170BE  08ae0007000d
    movea.w $38(a6), a5                             ; 170C4  3a6e0038  registro_de_ia
    tst.b   $79(a6)                                 ; 170C8  4a2e0079  golpe_recebido
    beq.b   loc_170E4                               ; 170CC  6716
    lea.l   $17806(pc), a0                          ; 170CE  41fa0736  tabela_de_reacoes_gilius_no_vermelho
    moveq   #$0, d0                                 ; 170D2  7000
    move.b  $79(a6), d0                             ; 170D4  102e0079  golpe_recebido
    subq.w  #$1, d0                                 ; 170D8  5340
    add.w   d0, d0                                  ; 170DA  d040
    add.w   d0, d0                                  ; 170DC  d040
    movea.l (a0, d0.w), a0                          ; 170DE  20700000
    jsr     (a0)                                    ; 170E2  4e90
loc_170E4:
    btst.b  #$3, $0(a6)                             ; 170E4  082e00030000  flags
    bne.b   loc_17108                               ; 170EA  661c
    cmpi.b  #$13, $22(a6)                           ; 170EC  0c2e00130022  estado
    beq.b   loc_17108                               ; 170F2  6714
    cmpi.w  #$1500, $54(a6)                         ; 170F4  0c6e15000054  altura_do_chao
    bcs.b   loc_17108                               ; 170FA  650c
    cmpi.w  #$1400, $18(a6)                         ; 170FC  0c6e14000018  y
    bcs.b   loc_17108                               ; 17102  6504
    bsr.w   sub_176B6                               ; 17104  610005b0
loc_17108:
    move.b  $1e(a5), d6                             ; 17108  1c2d001e
    move.b  $20(a5), d7                             ; 1710C  1e2d0020
    not.b   d7                                      ; 17110  4607
    and.b   d6, d7                                  ; 17112  ce06
    lea.l   $17786(pc), a0                          ; 17114  41fa0670  tabela_de_estados_gilius_no_vermelho
    moveq   #$0, d0                                 ; 17118  7000
    move.b  $22(a6), d0                             ; 1711A  102e0022  estado
    add.w   d0, d0                                  ; 1711E  d040
    add.w   d0, d0                                  ; 17120  d040
    movea.l (a0, d0.w), a0                          ; 17122  20700000
    jmp     (a0)                                    ; 17126  4ed0

; --------------------------------------------------------------------------------
sub_17128:
    btst.b  #$0, d7                                 ; 17128  08070000
    beq.b   loc_17148                               ; 1712C  671a
    btst.b  #$4, $58(a6)                            ; 1712E  082e00040058  colisao
    beq.b   loc_17148                               ; 17134  6712
    tst.b   $30(a5)                                 ; 17136  4a2d0030
    beq.b   loc_17148                               ; 1713A  670c
    tst.b   $ec9f.w                                 ; 1713C  4a38ec9f  magia_em_curso
    bne.b   loc_17148                               ; 17140  6606
    jmp     magia_gilius                            ; 17142  4ef9000077c4
loc_17148:
    move.w  #$1, ccr                                ; 17148  44fc0001
    rts                                             ; 1714C  4e75
loc_1714E:
    move.b  #$0, $22(a6)                            ; 1714E  1d7c00000022  estado
    lea.l   $17900(pc), a0                          ; 17154  41fa07aa  script_17900
    move.l  a0, $28(a6)                             ; 17158  2d480028  script
    clr.b   $23(a6)                                 ; 1715C  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 17160  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 17166  7000
    move.w  d0, $40(a6)                             ; 17168  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 1716C  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 17170  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 17174  3d40004a  alvo_vel_z
    moveq   #$0, d6                                 ; 17178  7c00
    moveq   #$0, d7                                 ; 1717A  7e00

; --------------------------------------------------------------------------------
gilius_no_vermelho_estado_00:
    bsr.w   sub_17128                               ; 1717C  6100ffaa
    bcc.w   loc_175AC                               ; 17180  6400042a
    btst.b  #$1, d7                                 ; 17184  08070001
    bne.w   gilius_no_vermelho_estado_29            ; 17188  6600036e
    btst.b  #$2, d7                                 ; 1718C  08070002
    beq.b   loc_1719C                               ; 17190  670a
    btst.b  #$4, $58(a6)                            ; 17192  082e00040058  colisao
    bne.w   loc_173DA                               ; 17198  66000240
loc_1719C:
    andi.w  #$f0, d6                                ; 1719C  024600f0
    bne.w   loc_171A8                               ; 171A0  66000006
    bra.w   loc_17726                               ; 171A4  60000580
loc_171A8:
    move.b  #$1, $22(a6)                            ; 171A8  1d7c00010022  estado
    clr.b   $23(a6)                                 ; 171AE  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 171B2  1d7c00010024  duracao_do_passo

; --------------------------------------------------------------------------------
gilius_no_vermelho_estado_01:
    bsr.w   sub_17128                               ; 171B8  6100ff6e
    bcc.w   loc_175AC                               ; 171BC  640003ee
    tst.b   $2d(a5)                                 ; 171C0  4a2d002d
    bne.w   loc_172BE                               ; 171C4  660000f8
    btst.b  #$1, d7                                 ; 171C8  08070001
    bne.w   gilius_no_vermelho_estado_29            ; 171CC  6600032a
    btst.b  #$2, d7                                 ; 171D0  08070002
    beq.b   loc_171E0                               ; 171D4  670a
    btst.b  #$4, $58(a6)                            ; 171D6  082e00040058  colisao
    bne.w   loc_173DA                               ; 171DC  660001fc
loc_171E0:
    moveq   #$20, d0                                ; 171E0  7020
    move.w  d0, $42(a6)                             ; 171E2  3d400042  acel_x
    move.w  d0, $48(a6)                             ; 171E6  3d400048  acel_z
    andi.w  #$f0, d6                                ; 171EA  024600f0
    bne.b   loc_1721A                               ; 171EE  662a
    subq.b  #$1, $25(a6)                            ; 171F0  532e0025
    beq.w   loc_1714E                               ; 171F4  6700ff58
    moveq   #$0, d0                                 ; 171F8  7000
    move.w  d0, $44(a6)                             ; 171FA  3d400044  alvo_vel_x
    move.w  d0, $4a(a6)                             ; 171FE  3d40004a  alvo_vel_z
    tst.w   $40(a6)                                 ; 17202  4a6e0040  vel_x
    bne.w   loc_17726                               ; 17206  6600051e
    tst.w   $46(a6)                                 ; 1720A  4a6e0046  vel_z
    bne.w   loc_17726                               ; 1720E  66000516
    addq.b  #$1, $24(a6)                            ; 17212  522e0024  duracao_do_passo
    bra.w   loc_17726                               ; 17216  6000050e
loc_1721A:
    move.b  #$3c, $25(a6)                           ; 1721A  1d7c003c0025
    move.b  d6, d0                                  ; 17220  1006
    andi.b  #$c0, d0                                ; 17222  020000c0
    beq.b   loc_1725E                               ; 17226  6736
    move.b  d6, d0                                  ; 17228  1006
    andi.b  #$30, d0                                ; 1722A  02000030
    beq.b   loc_17280                               ; 1722E  6750
    moveq   #$16, d0                                ; 17230  7016
    move.w  d0, $42(a6)                             ; 17232  3d400042  acel_x
    move.w  d0, $48(a6)                             ; 17236  3d400048  acel_z
    move.w  #$fef0, $44(a6)                         ; 1723A  3d7cfef00044  alvo_vel_x
    move.w  #$110, $4a(a6)                          ; 17240  3d7c0110004a  alvo_vel_z
    bset.b  #$4, $c(a6)                             ; 17246  08ee0004000c  direcao(b7)/costas(b4)
    btst.b  #$4, d6                                 ; 1724C  08060004
    bne.b   loc_17290                               ; 17250  663e
    neg.w   $4a(a6)                                 ; 17252  446e004a  alvo_vel_z
    bclr.b  #$4, $c(a6)                             ; 17256  08ae0004000c  direcao(b7)/costas(b4)
    bra.b   loc_17290                               ; 1725C  6032
loc_1725E:
    clr.w   $44(a6)                                 ; 1725E  426e0044  alvo_vel_x
    move.w  #$180, $4a(a6)                          ; 17262  3d7c0180004a  alvo_vel_z
    bset.b  #$4, $c(a6)                             ; 17268  08ee0004000c  direcao(b7)/costas(b4)
    btst.b  #$4, d6                                 ; 1726E  08060004
    bne.b   loc_172A6                               ; 17272  6632
    neg.w   $4a(a6)                                 ; 17274  446e004a  alvo_vel_z
    bclr.b  #$4, $c(a6)                             ; 17278  08ae0004000c  direcao(b7)/costas(b4)
    bra.b   loc_172A6                               ; 1727E  6026
loc_17280:
    bset.b  #$4, $c(a6)                             ; 17280  08ee0004000c  direcao(b7)/costas(b4)
    clr.w   $4a(a6)                                 ; 17286  426e004a  alvo_vel_z
    move.w  #$fe80, $44(a6)                         ; 1728A  3d7cfe800044  alvo_vel_x
loc_17290:
    bset.b  #$7, $c(a6)                             ; 17290  08ee0007000c  direcao(b7)/costas(b4)
    btst.b  #$7, d6                                 ; 17296  08060007
    bne.b   loc_172A6                               ; 1729A  660a
    neg.w   $44(a6)                                 ; 1729C  446e0044  alvo_vel_x
    bclr.b  #$7, $c(a6)                             ; 172A0  08ae0007000c  direcao(b7)/costas(b4)
loc_172A6:
    lea.l   $1791a(pc), a0                          ; 172A6  41fa0672  script_1791A
    btst.b  #$4, $c(a6)                             ; 172AA  082e0004000c  direcao(b7)/costas(b4)
    bne.b   loc_172B6                               ; 172B0  6604
    lea.l   $17964(pc), a0                          ; 172B2  41fa06b0  script_17964
loc_172B6:
    move.l  a0, $28(a6)                             ; 172B6  2d480028  script
    bra.w   loc_17726                               ; 172BA  6000046a
loc_172BE:
    move.b  #$2, $22(a6)                            ; 172BE  1d7c00020022  estado
    moveq   #$0, d0                                 ; 172C4  7000
    move.w  d0, $46(a6)                             ; 172C6  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 172CA  3d40004a  alvo_vel_z
    move.b  d0, $23(a6)                             ; 172CE  1d400023  passo_do_script
    move.b  #$1, $24(a6)                            ; 172D2  1d7c00010024  duracao_do_passo
    lea.l   $179ae(pc), a0                          ; 172D8  41fa06d4  script_179AE
    move.l  a0, $28(a6)                             ; 172DC  2d480028  script

; --------------------------------------------------------------------------------
gilius_no_vermelho_estado_02:
    bsr.w   sub_17128                               ; 172E0  6100fe46
    bcc.w   loc_175AC                               ; 172E4  640002c6
    btst.b  #$1, d7                                 ; 172E8  08070001
    bne.w   loc_17360                               ; 172EC  66000072
    btst.b  #$2, d7                                 ; 172F0  08070002
    beq.b   loc_17312                               ; 172F4  671c
    btst.b  #$4, $58(a6)                            ; 172F6  082e00040058  colisao
    beq.b   loc_17312                               ; 172FC  6714
    move.w  #$100, d0                               ; 172FE  303c0100
    tst.w   $40(a6)                                 ; 17302  4a6e0040  vel_x
    bpl.b   loc_1730A                               ; 17306  6a02
    neg.w   d0                                      ; 17308  4440
loc_1730A:
    move.w  d0, $40(a6)                             ; 1730A  3d400040  vel_x
    bra.w   loc_173D2                               ; 1730E  600000c2
loc_17312:
    move.b  $58(a6), d0                             ; 17312  102e0058  colisao
    andi.w  #$c0, d0                                ; 17316  024000c0
    bne.w   loc_1714E                               ; 1731A  6600fe32
    andi.w  #$f0, d6                                ; 1731E  024600f0
    move.w  #$80, $42(a6)                           ; 17322  3d7c00800042  acel_x
    cmpi.w  #$80, d6                                ; 17328  0c460080
    beq.b   loc_17350                               ; 1732C  6722
    cmpi.w  #$40, d6                                ; 1732E  0c460040
    beq.b   loc_17340                               ; 17332  670c
    lea.l   $1791a(pc), a0                          ; 17334  41fa05e4  script_1791A
    move.l  a0, $28(a6)                             ; 17338  2d480028  script
    bra.w   loc_171A8                               ; 1733C  6000fe6a
loc_17340:
    bclr.b  #$7, $c(a6)                             ; 17340  08ae0007000c  direcao(b7)/costas(b4)
    move.w  #$400, $44(a6)                          ; 17346  3d7c04000044  alvo_vel_x
    bra.w   loc_17726                               ; 1734C  600003d8
loc_17350:
    bset.b  #$7, $c(a6)                             ; 17350  08ee0007000c  direcao(b7)/costas(b4)
    move.w  #$fc00, $44(a6)                         ; 17356  3d7cfc000044  alvo_vel_x
    bra.w   loc_17726                               ; 1735C  600003c8
loc_17360:
    move.b  #$3, $22(a6)                            ; 17360  1d7c00030022  estado
    move.w  #$fd00, $4c(a6)                         ; 17366  3d7cfd00004c  vel_y
    clr.b   $23(a6)                                 ; 1736C  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 17370  1d7c00010024  duracao_do_passo
    lea.l   $17a72(pc), a0                          ; 17376  41fa06fa  script_17A72
    move.l  a0, $28(a6)                             ; 1737A  2d480028  script
    bclr.b  #$4, $58(a6)                            ; 1737E  08ae00040058  colisao
    clr.b   $25(a6)                                 ; 17384  422e0025

; --------------------------------------------------------------------------------
gilius_no_vermelho_estado_03:
    btst.b  #$4, $58(a6)                            ; 17388  082e00040058  colisao
    bne.b   loc_173BA                               ; 1738E  662a
    tst.b   $25(a6)                                 ; 17390  4a2e0025
    bne.b   loc_173AE                               ; 17394  6618
    move.b  $58(a6), d0                             ; 17396  102e0058  colisao
    andi.w  #$c0, d0                                ; 1739A  024000c0
    bne.b   loc_173AE                               ; 1739E  660e
    moveq   #$1, d5                                 ; 173A0  7a01
    move.l  a5, -(a7)                               ; 173A2  2f0d
    moveq   #$0, d0                                 ; 173A4  7000
    movea.l (a7)+, a5                               ; 173A6  2a5f
    tst.b   d0                                      ; 173A8  4a00
    beq.w   loc_17726                               ; 173AA  6700037a
loc_173AE:
    clr.w   $40(a6)                                 ; 173AE  426e0040  vel_x
    clr.w   $44(a6)                                 ; 173B2  426e0044  alvo_vel_x
    bra.w   loc_17726                               ; 173B6  6000036e
loc_173BA:
    move.b  #$80, d6                                ; 173BA  1c3c0080
    moveq   #$0, d7                                 ; 173BE  7e00
    btst.b  #$7, $c(a6)                             ; 173C0  082e0007000c  direcao(b7)/costas(b4)
    bne.w   loc_171A8                               ; 173C6  6600fde0
    move.b  #$40, d6                                ; 173CA  1c3c0040
    bra.w   loc_171A8                               ; 173CE  6000fdd8
loc_173D2:
    move.b  #$5, $22(a6)                            ; 173D2  1d7c00050022  estado
    bra.b   loc_173E0                               ; 173D8  6006
loc_173DA:
    move.b  #$4, $22(a6)                            ; 173DA  1d7c00040022  estado
loc_173E0:
    lea.l   $17a8c(pc), a0                          ; 173E0  41fa06aa  script_17A8C
    move.l  a0, $28(a6)                             ; 173E4  2d480028  script
    move.b  #$7, $24(a6)                            ; 173E8  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 173EE  7000
    move.b  d0, $23(a6)                             ; 173F0  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 173F4  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 173F8  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 173FC  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 17400  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 17404  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 17408  3d40004a  alvo_vel_z
    bclr.b  #$4, $58(a6)                            ; 1740C  08ae00040058  colisao

; --------------------------------------------------------------------------------
gilius_no_vermelho_estado_04:
    cmpi.b  #$1, $23(a6)                            ; 17412  0c2e00010023  passo_do_script
    bcs.w   loc_17726                               ; 17418  6500030c
    bne.b   loc_17468                               ; 1741C  664a
    cmpi.b  #$1, $24(a6)                            ; 1741E  0c2e00010024  duracao_do_passo
    bne.w   loc_17726                               ; 17424  66000300
    move.w  #$fa00, d0                              ; 17428  303cfa00
    cmpi.b  #$4, $22(a6)                            ; 1742C  0c2e00040022  estado
    beq.b   loc_17438                               ; 17432  6704
    move.w  #$f800, d0                              ; 17434  303cf800
loc_17438:
    move.w  d0, $4c(a6)                             ; 17438  3d40004c  vel_y
    andi.w  #$c0, d6                                ; 1743C  024600c0
    beq.w   loc_17726                               ; 17440  670002e4
    move.w  #$ff00, d1                              ; 17444  323cff00
    bset.b  #$7, $c(a6)                             ; 17448  08ee0007000c  direcao(b7)/costas(b4)
    btst.b  #$7, d6                                 ; 1744E  08060007
    bne.b   loc_1745C                               ; 17452  6608
    bclr.b  #$7, $c(a6)                             ; 17454  08ae0007000c  direcao(b7)/costas(b4)
    neg.w   d1                                      ; 1745A  4441
loc_1745C:
    move.w  d1, $40(a6)                             ; 1745C  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 17460  3d410044  alvo_vel_x
    bra.w   loc_17726                               ; 17464  600002c0
loc_17468:
    btst.b  #$4, $58(a6)                            ; 17468  082e00040058  colisao
    bne.b   loc_174BA                               ; 1746E  664a
    move.b  #$ff, $24(a6)                           ; 17470  1d7c00ff0024  duracao_do_passo
    move.b  #$2, $23(a6)                            ; 17476  1d7c00020023  passo_do_script
    tst.b   $4c(a6)                                 ; 1747C  4a2e004c  vel_y
    bmi.b   loc_17488                               ; 17480  6b06
    move.b  #$3, $23(a6)                            ; 17482  1d7c00030023  passo_do_script
loc_17488:
    clr.w   $44(a6)                                 ; 17488  426e0044  alvo_vel_x
    move.w  #$10, $42(a6)                           ; 1748C  3d7c00100042  acel_x
    andi.w  #$c0, d6                                ; 17492  024600c0
    beq.w   loc_17726                               ; 17496  6700028e
    move.w  #$ff00, d1                              ; 1749A  323cff00
    bset.b  #$7, $c(a6)                             ; 1749E  08ee0007000c  direcao(b7)/costas(b4)
    btst.b  #$7, d6                                 ; 174A4  08060007
    bne.b   loc_174B2                               ; 174A8  6608
    bclr.b  #$7, $c(a6)                             ; 174AA  08ae0007000c  direcao(b7)/costas(b4)
    neg.w   d1                                      ; 174B0  4441
loc_174B2:
    move.w  d1, $44(a6)                             ; 174B2  3d410044  alvo_vel_x
    bra.w   loc_17726                               ; 174B6  6000026e
loc_174BA:
    cmpi.b  #$4, $23(a6)                            ; 174BA  0c2e00040023  passo_do_script
    beq.b   loc_174EA                               ; 174C0  6728
    move.b  #$4, $22(a6)                            ; 174C2  1d7c00040022  estado
    lea.l   $17a8c(pc), a0                          ; 174C8  41fa05c2  script_17A8C
    move.l  a0, $28(a6)                             ; 174CC  2d480028  script
    move.b  #$4, $23(a6)                            ; 174D0  1d7c00040023  passo_do_script
    move.b  #$7, $24(a6)                            ; 174D6  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 174DC  7000
    move.w  d0, $40(a6)                             ; 174DE  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 174E2  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 174E6  3d400044  alvo_vel_x
loc_174EA:
    cmpi.b  #$1, $24(a6)                            ; 174EA  0c2e00010024  duracao_do_passo
    beq.w   loc_1714E                               ; 174F0  6700fc5c
    bra.w   loc_17726                               ; 174F4  60000230

; --------------------------------------------------------------------------------
gilius_no_vermelho_estado_29:
    lea.l   $17836(pc), a1                          ; 174F8  43fa033c  tabela_de_alcance_dos_golpes_gilius_no_vermelho
    jsr     jogador_escolhe_ataque                  ; 174FC  4eb90000a98e  Jogador: testa os inimigos e escolhe o golpe conforme distancia e estado do alvo.
    lea.l   $17852(pc), a0                          ; 17502  41fa034e  tabela_de_golpes_gilius_no_vermelho
    add.w   d3, d3                                  ; 17506  d643
    add.w   d3, d3                                  ; 17508  d643
    movea.l (a0, d3.w), a0                          ; 1750A  20703000
    jmp     (a0)                                    ; 1750E  4ed0

; --------------------------------------------------------------------------------
gilius_no_vermelho_golpe_0:
    move.b  #$16, $22(a6)                           ; 17510  1d7c00160022  estado
    lea.l   $179f8(pc), a0                          ; 17516  41fa04e0  script_179F8
loc_1751A:
    move.l  a0, $28(a6)                             ; 1751A  2d480028  script
    move.b  #$1, $24(a6)                            ; 1751E  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 17524  7000
    move.b  d0, $23(a6)                             ; 17526  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 1752A  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 1752E  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 17532  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 17536  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 1753A  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 1753E  3d40004a  alvo_vel_z

; --------------------------------------------------------------------------------
gilius_no_vermelho_estado_20:
    tst.b   $23(a6)                                 ; 17542  4a2e0023  passo_do_script
    bne.w   loc_17584                               ; 17546  6600003c
    cmpi.b  #$2, $24(a6)                            ; 1754A  0c2e00020024  duracao_do_passo
    bcs.w   loc_17726                               ; 17550  650001d4
    beq.w   loc_1714E                               ; 17554  6700fbf8
    bsr.w   sub_17128                               ; 17558  6100fbce
    bcc.w   loc_175AC                               ; 1755C  6400004e
    btst.b  #$1, d7                                 ; 17560  08070001
    bne.w   gilius_no_vermelho_estado_29            ; 17564  6600ff92
    btst.b  #$2, d7                                 ; 17568  08070002
    beq.b   loc_17578                               ; 1756C  670a
    btst.b  #$4, $58(a6)                            ; 1756E  082e00040058  colisao
    bne.w   loc_173DA                               ; 17574  6600fe64
loc_17578:
    andi.w  #$f0, d6                                ; 17578  024600f0
    bne.w   loc_171A8                               ; 1757C  6600fc2a
    bra.w   loc_17726                               ; 17580  600001a4
loc_17584:
    cmpi.b  #$3, $23(a6)                            ; 17584  0c2e00030023  passo_do_script
    bne.w   loc_17726                               ; 1758A  6600019a
    cmpi.b  #$1, $24(a6)                            ; 1758E  0c2e00010024  duracao_do_passo
    bne.w   loc_17726                               ; 17594  66000190
    jsr     sub_32058                               ; 17598  4eb900032058
    bcc.w   loc_17726                               ; 1759E  64000186
    move.b  #$5, $23(a6)                            ; 175A2  1d7c00050023  passo_do_script
    bra.w   loc_17726                               ; 175A8  6000017c
loc_175AC:
    move.b  #$3, $ec9f.w                            ; 175AC  11fc0003ec9f  magia_em_curso
    move.b  $ed09.w, $eca1.w                        ; 175B2  11f8ed09eca1
    move.b  #$1f, $22(a6)                           ; 175B8  1d7c001f0022  estado
    lea.l   $178b6(pc), a0                          ; 175BE  41fa02f6  script_178B6
    bra.w   loc_1751A                               ; 175C2  6000ff56

; --------------------------------------------------------------------------------
gilius_no_vermelho_estado_31:
    tst.b   $ec9f.w                                 ; 175C6  4a38ec9f  magia_em_curso
    bne.w   loc_17726                               ; 175CA  6600015a
    clr.b   $30(a5)                                 ; 175CE  422d0030
    bra.w   loc_1714E                               ; 175D2  6000fb7a

; --------------------------------------------------------------------------------
sub_175D6:
    move.b  #$b, $22(a6)                            ; 175D6  1d7c000b0022  estado
    lea.l   $17b3a(pc), a0                          ; 175DC  41fa055c  script_17B3A
    move.b  #$ff, $79(a6)                           ; 175E0  1d7c00ff0079  golpe_recebido
    clr.b   $7a(a6)                                 ; 175E6  422e007a
    bra.b   loc_17610                               ; 175EA  6024

; --------------------------------------------------------------------------------
gilius_no_vermelho_reacao_00:
    moveq   #$95, d0                                ; 175EC  7095
    jsr     toca_som                                ; 175EE  4eb900003616  Poe o comando D0 na fila $EC40.
    jsr     sub_3185C                               ; 175F4  4eb90003185c
    jmp     sub_1440C                               ; 175FA  4ef90001440c

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_17600:
    move.b  #$6, $22(a6)                            ; 17600  1d7c00060022  estado
    lea.l   $17ae6(pc), a0                          ; 17606  41fa04de  script_17AE6
    move.b  #$ff, $79(a6)                           ; 1760A  1d7c00ff0079  golpe_recebido
loc_17610:
    move.b  $79(a6), $7b(a6)                        ; 17610  1d6e0079007b  golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                 ; 17616  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 1761A  2d480028  script
    clr.b   $23(a6)                                 ; 1761E  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 17622  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 17628  7000
    move.w  d0, $40(a6)                             ; 1762A  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 1762E  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 17632  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 17636  3d40004a  alvo_vel_z
    move.b  $7a(a6), d0                             ; 1763A  102e007a
    jmp     desconta_energia                        ; 1763E  4ef90000c726

; --------------------------------------------------------------------------------
gilius_no_vermelho_estado_06:
    tst.b   $23(a6)                                 ; 17644  4a2e0023  passo_do_script
    bne.w   loc_17726                               ; 17648  660000dc
    cmpi.b  #$2, $24(a6)                            ; 1764C  0c2e00020024  duracao_do_passo
    bne.w   loc_17726                               ; 17652  660000d2
    clr.b   $7b(a6)                                 ; 17656  422e007b  vulnerabilidade
    bra.w   loc_1714E                               ; 1765A  6000faf2

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_1765E:
    tst.b   $70(a6)                                 ; 1765E  4a2e0070  energia
    beq.w   sub_176B6                               ; 17662  67000052
    move.b  #$ff, $7b(a6)                           ; 17666  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 1766C  422e0079  golpe_recebido
    move.b  #$12, $22(a6)                           ; 17670  1d7c00120022  estado
    lea.l   $17b74(pc), a0                          ; 17676  41fa04fc  script_17B74
    move.l  a0, $28(a6)                             ; 1767A  2d480028  script
    clr.b   $23(a6)                                 ; 1767E  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 17682  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 17688  7000
    move.w  d0, $40(a6)                             ; 1768A  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 1768E  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 17692  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 17696  3d40004a  alvo_vel_z
    rts                                             ; 1769A  4e75

; --------------------------------------------------------------------------------
gilius_no_vermelho_estado_18:
    tst.b   $23(a6)                                 ; 1769C  4a2e0023  passo_do_script
    bne.w   loc_17726                               ; 176A0  66000084
    cmpi.b  #$2, $24(a6)                            ; 176A4  0c2e00020024  duracao_do_passo
    bne.w   loc_17726                               ; 176AA  6600007a
    clr.b   $7b(a6)                                 ; 176AE  422e007b  vulnerabilidade
    bra.w   loc_1714E                               ; 176B2  6000fa9a

; --------------------------------------------------------------------------------
sub_176B6:
    jsr     sub_0A824                               ; 176B6  4eb90000a824
    clr.b   $70(a6)                                 ; 176BC  422e0070  energia
    move.b  #$ff, $7b(a6)                           ; 176C0  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 176C6  422e0079  golpe_recebido
    move.b  #$13, $22(a6)                           ; 176CA  1d7c00130022  estado
    lea.l   $17b74(pc), a0                          ; 176D0  41fa04a2  script_17B74
    move.l  a0, $28(a6)                             ; 176D4  2d480028  script
    clr.b   $23(a6)                                 ; 176D8  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 176DC  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 176E2  7000
    move.w  d0, $40(a6)                             ; 176E4  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 176E8  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 176EC  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 176F0  3d40004a  alvo_vel_z
    rts                                             ; 176F4  4e75

; --------------------------------------------------------------------------------
gilius_no_vermelho_estado_19:
    tst.b   $23(a6)                                 ; 176F6  4a2e0023  passo_do_script
    bne.w   loc_17726                               ; 176FA  6600002a
    cmpi.b  #$2, $24(a6)                            ; 176FE  0c2e00020024  duracao_do_passo
    bne.w   loc_17726                               ; 17704  66000020
    jsr     libera_paleta                           ; 17708  4eb90000400e  Libera a linha de paleta do objeto.
    clr.b   $7b(a6)                                 ; 1770E  422e007b  vulnerabilidade
    movea.w $1c(a5), a0                             ; 17712  306d001c
    bset.b  #$5, (a0)                               ; 17716  08d00005
    jsr     oculta_sprite                           ; 1771A  4eb900004400  Marca o registro de sprite como escondido.
    clr.w   $0(a6)                                  ; 17720  426e0000  flags
    rts                                             ; 17724  4e75
loc_17726:
    jsr     acelera_x                               ; 17726  4eb9000045c4  Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z                               ; 1772C  4eb9000045d8  Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade                               ; 17732  4eb900004626  Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao                         ; 17738  4eb90000458e  Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     sub_0AF7A                               ; 1773E  4eb90000af7a
    jsr     colisao_cenario                         ; 17744  4eb90000c42c  Compara com o mapa de alturas.
    jsr     script_com_caixa_salvando               ; 1774A  4eb90000bd54  Salva a posicao base e cai em $BD66.
    jsr     aplica_golpe                            ; 17750  4eb90000ad26  Colisao golpe contra corpo; escreve +$79 no alvo.
    tst.b   d0                                      ; 17756  4a00
    beq.b   loc_17768                               ; 17758  670e
    cmpi.b  #$3, $22(a6)                            ; 1775A  0c2e00030022  estado
    bne.b   loc_17768                               ; 17760  6606
    move.b  #$1, $25(a6)                            ; 17762  1d7c00010025
loc_17768:
    jmp     desenha_base_centro                     ; 17768  4ef9000041fa
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 1776E
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 1777E

tabela_de_estados_gilius_no_vermelho:            ; 17786
    dc.l    gilius_no_vermelho_estado_00                ; [00] $1717C
    dc.l    gilius_no_vermelho_estado_01                ; [01] $171B8
    dc.l    gilius_no_vermelho_estado_02                ; [02] $172E0
    dc.l    gilius_no_vermelho_estado_03                ; [03] $17388
    dc.l    gilius_no_vermelho_estado_04                ; [04] $17412
    dc.l    gilius_no_vermelho_estado_04                ; [05] $17412
    dc.l    gilius_no_vermelho_estado_06                ; [06] $17644
    dc.l    gilius_no_vermelho_estado_06                ; [07] $17644
    dc.l    gilius_no_vermelho_estado_06                ; [08] $17644
    dc.l    gilius_no_vermelho_estado_06                ; [09] $17644
    dc.l    gilius_no_vermelho_estado_06                ; [10] $17644
    dc.l    gilius_no_vermelho_estado_06                ; [11] $17644
    dc.l    gilius_no_vermelho_estado_06                ; [12] $17644
    dc.l    gilius_no_vermelho_estado_06                ; [13] $17644
    dc.l    gilius_no_vermelho_estado_06                ; [14] $17644
    dc.l    gilius_no_vermelho_estado_06                ; [15] $17644
    dc.l    gilius_no_vermelho_estado_06                ; [16] $17644
    dc.l    gilius_no_vermelho_estado_06                ; [17] $17644
    dc.l    gilius_no_vermelho_estado_18                ; [18] $1769C
    dc.l    gilius_no_vermelho_estado_19                ; [19] $176F6
    dc.l    gilius_no_vermelho_estado_20                ; [20] $17542
    dc.l    gilius_no_vermelho_estado_20                ; [21] $17542
    dc.l    gilius_no_vermelho_estado_20                ; [22] $17542
    dc.l    gilius_no_vermelho_estado_20                ; [23] $17542
    dc.l    gilius_no_vermelho_estado_20                ; [24] $17542
    dc.l    gilius_no_vermelho_estado_20                ; [25] $17542
    dc.l    gilius_no_vermelho_estado_20                ; [26] $17542
    dc.l    gilius_no_vermelho_estado_20                ; [27] $17542
    dc.l    gilius_no_vermelho_estado_20                ; [28] $17542
    dc.l    gilius_no_vermelho_estado_29                ; [29] $174F8
    dc.l    gilius_no_vermelho_estado_29                ; [30] $174F8
    dc.l    gilius_no_vermelho_estado_31                ; [31] $175C6

tabela_de_reacoes_gilius_no_vermelho:            ; 17806
    dc.l    gilius_no_vermelho_reacao_00                ; [00] $175EC
    dc.l    gilius_no_vermelho_reacao_00                ; [01] $175EC
    dc.l    gilius_no_vermelho_reacao_00                ; [02] $175EC
    dc.l    gilius_no_vermelho_reacao_00                ; [03] $175EC
    dc.l    gilius_no_vermelho_reacao_00                ; [04] $175EC
    dc.l    gilius_no_vermelho_reacao_00                ; [05] $175EC
    dc.l    gilius_no_vermelho_reacao_00                ; [06] $175EC
    dc.l    gilius_no_vermelho_reacao_00                ; [07] $175EC
    dc.l    gilius_no_vermelho_reacao_00                ; [08] $175EC
    dc.l    gilius_no_vermelho_reacao_00                ; [09] $175EC
    dc.l    gilius_no_vermelho_reacao_00                ; [10] $175EC
    dc.l    gilius_no_vermelho_reacao_00                ; [11] $175EC
tabela_de_alcance_dos_golpes_gilius_no_vermelho:            ; 17836
    dc.l    script_179F8                                ; [00] $179F8
    dc.l    script_179F8                                ; [01] $179F8
    dc.l    script_179F8                                ; [02] $179F8
    dc.l    script_179F8                                ; [03] $179F8
    dc.l    script_179F8                                ; [04] $179F8
    dc.l    script_179F8                                ; [05] $179F8
    dc.l    script_179F8                                ; [06] $179F8
tabela_de_golpes_gilius_no_vermelho:            ; 17852
    dc.l    gilius_no_vermelho_golpe_0                  ; [00] $17510
    dc.l    gilius_no_vermelho_golpe_0                  ; [01] $17510
    dc.l    gilius_no_vermelho_golpe_0                  ; [02] $17510
    dc.l    gilius_no_vermelho_golpe_0                  ; [03] $17510
    dc.l    gilius_no_vermelho_golpe_0                  ; [04] $17510
    dc.l    gilius_no_vermelho_golpe_0                  ; [05] $17510
    dc.l    gilius_no_vermelho_golpe_0                  ; [06] $17510
    dc.w    $0000,$0000,$0100,$0000,$FF00,$0000,$0000,$0000; 1786E
    dc.w    $0000,$FF00,$00B5,$FF4B,$FF4B,$FF4B,$0000,$0000; 1787E
    dc.w    $0000,$0100,$00B5,$00B5,$FF4B,$00B5,$0000,$0000; 1788E
    dc.w    $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000; 1789E
    dc.w    $0000,$00FF,$0000,$0000                     ; 178AE

script_178B6:                    ; 178B6  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur 255  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    ; dur   6  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    ; dur 255  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    ; dur 255  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    dc.b    $FF,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.b    $06,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.b    $FF,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.b    $FF,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.w    $843D,$0400,$843C,$0100,$843D,$0400,$843D,$0400; 178E8
    dc.w    $0000,$00FF,$0000,$0000                     ; 178F8

script_17900:                    ; 17900  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur   6  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    dc.b    $06,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.w    $83B0,$0DE8,$0000,$00FF,$0000,$0000         ; 1790E

script_1791A:                    ; 1791A  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx   10  dy   11  quadro  613   caixa [-22, 2, -71, -11]
    ; dur   6  flags 1  dx    9  dy   12  quadro  614   caixa [-21, 3, -72, -12]
    ; dur   6  flags 1  dx    6  dy    2  quadro  615   caixa [-18, 6, -62, -2]
    ; dur   6  flags 1  dx    7  dy    3  quadro  616   caixa [-19, 5, -63, -3]
    dc.b    $06,$01,$00,$0A,$00,$0B,$EA,$02,$B9,$F5,$02,$65
    dc.b    $06,$01,$00,$09,$00,$0C,$EB,$03,$B8,$F4,$02,$66
    dc.b    $06,$01,$00,$06,$00,$02,$EE,$06,$C2,$FE,$02,$67
    dc.b    $06,$01,$00,$07,$00,$03,$ED,$05,$C1,$FD,$02,$68
    dc.w    $83AE,$03E3,$83AE,$04E3,$83AE,$07EC,$83AE,$06EC; 1794C
    dc.w    $0000,$00FF,$0000,$0000                     ; 1795C

script_17964:                    ; 17964  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx   -5  dy    0  quadro  617   caixa [-7, 17, -60, 0]
    ; dur   6  flags 1  dx   -6  dy    5  quadro  618   caixa [-6, 18, -65, -5]
    ; dur   6  flags 1  dx    4  dy    3  quadro  619   caixa [-16, 8, -63, -3]
    ; dur   6  flags 1  dx   -4  dy    3  quadro  620   caixa [-8, 16, -63, -3]
    dc.b    $06,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$69
    dc.b    $06,$01,$FF,$FA,$00,$05,$FA,$12,$BF,$FB,$02,$6A
    dc.b    $06,$01,$00,$04,$00,$03,$F0,$08,$C1,$FD,$02,$6B
    dc.b    $06,$01,$FF,$FC,$00,$03,$F8,$10,$C1,$FD,$02,$6C
    dc.w    $83AF,$06EE,$83AF,$07EA,$83AF,$FDEB,$83AF,$05EC; 17996
    dc.w    $0000,$00FF,$0000,$0000                     ; 179A6

script_179AE:                    ; 179AE  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   4  flags 1  dx    2  dy    0  quadro  621   caixa [-14, 10, -60, 0]
    ; dur   4  flags 1  dx   -5  dy    0  quadro  622   caixa [-7, 17, -60, 0]
    ; dur   4  flags 1  dx   -2  dy   -2  quadro  623   caixa [-10, 14, -58, 2]
    ; dur   4  flags 1  dx   -5  dy   -2  quadro  624   caixa [-7, 17, -58, 2]
    dc.b    $04,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$6D
    dc.b    $04,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$6E
    dc.b    $04,$01,$FF,$FE,$FF,$FE,$F6,$0E,$C6,$02,$02,$6F
    dc.b    $04,$01,$FF,$FB,$FF,$FE,$F9,$11,$C6,$02,$02,$70
    dc.w    $83B0,$05E8,$83B0,$0CE6,$83B0,$09EA,$83B0,$0CE8; 179E0
    dc.w    $0000,$00FF,$0000,$0000                     ; 179F0

script_179F8:                    ; 179F8  script de 12 bytes por passo, 7 passos
    dc.w    7
    ; dur  30  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    ; dur   4  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    ; dur   4  flags 1  dx    0  dy    0  quadro  626   caixa [-12, 12, -60, 0]
    ; dur   8  flags 1  dx    4  dy    0  quadro  627   caixa [-16, 8, -60, 0]
    ; dur   8  flags 1  dx    8  dy    0  quadro  628   caixa [-20, 4, -60, 0]
    ; dur  16  flags 1  dx    4  dy    0  quadro  627   caixa [-16, 8, -60, 0]
    ; dur   4  flags 1  dx    0  dy    0  quadro  626   caixa [-12, 12, -60, 0]
    dc.b    $1E,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.b    $04,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$02,$72
    dc.b    $08,$01,$00,$04,$00,$00,$F0,$08,$C4,$00,$02,$73
    dc.b    $08,$01,$00,$08,$00,$00,$EC,$04,$C4,$00,$02,$74
    dc.b    $10,$01,$00,$04,$00,$00,$F0,$08,$C4,$00,$02,$73
    dc.b    $04,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$02,$72
    dc.w    $83B0,$0DE8,$83B0,$0DE8,$83B0,$07E9,$83B0,$03EA; 17A4E
    dc.w    $83B0,$FEEA,$83B0,$03EA,$83B0,$07E9,$0504,$0000; 17A5E
    dc.w    $0034,$D0F0                                 ; 17A6E

script_17A72:                    ; 17A72  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur 255  flags 1  dx    0  dy   -4  quadro  636   caixa [-12, 12, -56, 4]
    dc.b    $FF,$01,$00,$00,$FF,$FC,$F4,$0C,$C8,$04,$02,$7C
    dc.w    $83B0,$07EC,$0000,$00FF,$0000,$0000         ; 17A80

script_17A8C:                    ; 17A8C  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur   2  flags 1  dx   13  dy    0  quadro  634   caixa [-25, -1, -60, 0]
    ; dur   2  flags 1  dx   13  dy    0  quadro  634   caixa [-25, -1, -60, 0]
    ; dur  60  flags 1  dx   13  dy    0  quadro  634   caixa [-25, -1, -60, 0]
    ; dur  60  flags 1  dx    2  dy    0  quadro  635   caixa [-14, 10, -60, 0]
    ; dur   2  flags 1  dx   13  dy    0  quadro  634   caixa [-25, -1, -60, 0]
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A
    dc.b    $3C,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A
    dc.b    $3C,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$7B
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A
    dc.w    $83B1,$FADC,$83B1,$FADC,$83B1,$FADC,$83B1,$05D8; 17ACA
    dc.w    $83B1,$FADC,$0000,$00FF,$0000,$0000         ; 17ADA

script_17AE6:                    ; 17AE6  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur  30  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    ; dur   4  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    ; dur   4  flags 1  dx   -4  dy    0  quadro  632   caixa [-8, 16, -60, 0]
    ; dur   4  flags 1  dx   -6  dy    0  quadro  633   caixa [-6, 18, -60, 0]
    ; dur   8  flags 1  dx   -6  dy    0  quadro  633   caixa [-6, 18, -60, 0]
    ; dur  12  flags 1  dx   -4  dy    0  quadro  632   caixa [-8, 16, -60, 0]
    dc.b    $1E,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.b    $04,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$78
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$79
    dc.b    $08,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$79
    dc.b    $0C,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$78
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 17B30

script_17B3A:                    ; 17B3A  script de 12 bytes por passo, 3 passos
    dc.w    3
    ; dur  10  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    ; dur  12  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    ; dur  12  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    dc.b    $0A,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.b    $0C,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.b    $0C,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.w    $83B0,$0DE8,$83B2,$F200,$83B3,$EE00,$0000,$00FF; 17B60
    dc.w    $0000,$0000                                 ; 17B70

script_17B74:                    ; 17B74  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur   8  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.w    $FFFF,$4E71,$4E71                           ; 17B82
