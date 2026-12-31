; ====================================================================================================
; Golden Axe (Sega System 16B) - Ax Battler montado: tres montarias
; ROM do 68000: $0E880 a $10C7D
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
sub_0E880:
    lea.l   $e8d2(pc), a0                           ; 0E880  41fa0050
    move.l  a0, $2(a6)                              ; 0E884  2d480002  manipulador
    move.w  #$f40c, $52(a6)                         ; 0E888  3d7cf40c0052
    move.b  #$23, $b(a6)                            ; 0E88E  1d7c0023000b  paleta
    move.b  #$1, $24(a6)                            ; 0E894  1d7c00010024  duracao_do_passo
    move.b  #$10, $73(a6)                           ; 0E89A  1d7c00100073  golpes_que_da
    move.b  #$30, $72(a6)                           ; 0E8A0  1d7c00300072  golpes_que_recebe
    bsr.w   sub_0EE00                               ; 0E8A6  61000558
    jsr     libera_paleta                           ; 0E8AA  4eb90000400e  Libera a linha de paleta do objeto.
    jsr     aloca_paleta                            ; 0E8B0  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    move.l  a6, -(a7)                               ; 0E8B6  2f0e
    lea.l   $80(a6), a6                             ; 0E8B8  4dee0080  objeto_acoplado
    jsr     libera_paleta                           ; 0E8BC  4eb90000400e  Libera a linha de paleta do objeto.
    jsr     aloca_paleta                            ; 0E8C2  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    movea.l (a7)+, a6                               ; 0E8C8  2c5f
    moveq   #$13, d0                                ; 0E8CA  7013
    jmp     monta_cavaleiro                         ; 0E8CC  4ef90000af12

; --------------------------------------------------------------------------------
sub_0E8D2:
    tst.b   $ec9f.w                                 ; 0E8D2  4a38ec9f  magia_em_curso
    beq.b   loc_0E8E6                               ; 0E8D6  670e
    cmpi.b  #$1, $ec9f.w                            ; 0E8D8  0c380001ec9f  magia_em_curso
    beq.b   loc_0E8E6                               ; 0E8DE  6706
    jmp     desenha_base_centro                     ; 0E8E0  4ef9000041fa
loc_0E8E6:
    jsr     restaura_posicao                        ; 0E8E6  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    bclr.b  #$7, $d(a6)                             ; 0E8EC  08ae0007000d
    movea.w $38(a6), a5                             ; 0E8F2  3a6e0038  registro_de_ia
    tst.b   $79(a6)                                 ; 0E8F6  4a2e0079  golpe_recebido
    beq.b   loc_0E912                               ; 0E8FA  6716
    lea.l   $f030(pc), a0                           ; 0E8FC  41fa0732  tabela_de_reacoes_ax_na_cauda
    moveq   #$0, d0                                 ; 0E900  7000
    move.b  $79(a6), d0                             ; 0E902  102e0079  golpe_recebido
    subq.w  #$1, d0                                 ; 0E906  5340
    add.w   d0, d0                                  ; 0E908  d040
    add.w   d0, d0                                  ; 0E90A  d040
    movea.l (a0, d0.w), a0                          ; 0E90C  20700000
    jsr     (a0)                                    ; 0E910  4e90
loc_0E912:
    btst.b  #$3, $0(a6)                             ; 0E912  082e00030000  flags
    bne.b   loc_0E936                               ; 0E918  661c
    cmpi.b  #$13, $22(a6)                           ; 0E91A  0c2e00130022  estado
    beq.b   loc_0E936                               ; 0E920  6714
    cmpi.w  #$1500, $54(a6)                         ; 0E922  0c6e15000054  altura_do_chao
    bcs.b   loc_0E936                               ; 0E928  650c
    cmpi.w  #$1400, $18(a6)                         ; 0E92A  0c6e14000018  y
    bcs.b   loc_0E936                               ; 0E930  6504
    bsr.w   sub_0EEE0                               ; 0E932  610005ac
loc_0E936:
    move.b  $1e(a5), d6                             ; 0E936  1c2d001e
    move.b  $20(a5), d7                             ; 0E93A  1e2d0020
    not.b   d7                                      ; 0E93E  4607
    and.b   d6, d7                                  ; 0E940  ce06
    lea.l   $efb0(pc), a0                           ; 0E942  41fa066c  tabela_de_estados_ax_na_cauda
    moveq   #$0, d0                                 ; 0E946  7000
    move.b  $22(a6), d0                             ; 0E948  102e0022  estado
    add.w   d0, d0                                  ; 0E94C  d040
    add.w   d0, d0                                  ; 0E94E  d040
    movea.l (a0, d0.w), a0                          ; 0E950  20700000
    jmp     (a0)                                    ; 0E954  4ed0

; --------------------------------------------------------------------------------
sub_0E956:
    btst.b  #$0, d7                                 ; 0E956  08070000
    beq.b   loc_0E976                               ; 0E95A  671a
    btst.b  #$4, $58(a6)                            ; 0E95C  082e00040058  colisao
    beq.b   loc_0E976                               ; 0E962  6712
    tst.b   $30(a5)                                 ; 0E964  4a2d0030
    beq.b   loc_0E976                               ; 0E968  670c
    tst.b   $ec9f.w                                 ; 0E96A  4a38ec9f  magia_em_curso
    bne.b   loc_0E976                               ; 0E96E  6606
    jmp     magia_ax                                ; 0E970  4ef9000077b8
loc_0E976:
    move.w  #$1, ccr                                ; 0E976  44fc0001
    rts                                             ; 0E97A  4e75
loc_0E97C:
    move.b  #$0, $22(a6)                            ; 0E97C  1d7c00000022  estado
    lea.l   $f12a(pc), a0                           ; 0E982  41fa07a6  script_0F12A
    move.l  a0, $28(a6)                             ; 0E986  2d480028  script
    clr.b   $23(a6)                                 ; 0E98A  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 0E98E  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 0E994  7000
    move.w  d0, $40(a6)                             ; 0E996  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 0E99A  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 0E99E  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 0E9A2  3d40004a  alvo_vel_z
    moveq   #$0, d6                                 ; 0E9A6  7c00
    moveq   #$0, d7                                 ; 0E9A8  7e00

; --------------------------------------------------------------------------------
ax_na_cauda_estado_00:
    bsr.w   sub_0E956                               ; 0E9AA  6100ffaa
    bcc.w   loc_0EDD6                               ; 0E9AE  64000426
    btst.b  #$1, d7                                 ; 0E9B2  08070001
    bne.w   ax_na_cauda_estado_29                   ; 0E9B6  6600036e
    btst.b  #$2, d7                                 ; 0E9BA  08070002
    beq.b   loc_0E9CA                               ; 0E9BE  670a
    btst.b  #$4, $58(a6)                            ; 0E9C0  082e00040058  colisao
    bne.w   loc_0EC08                               ; 0E9C6  66000240
loc_0E9CA:
    andi.w  #$f0, d6                                ; 0E9CA  024600f0
    bne.w   loc_0E9D6                               ; 0E9CE  66000006
    bra.w   loc_0EF50                               ; 0E9D2  6000057c
loc_0E9D6:
    move.b  #$1, $22(a6)                            ; 0E9D6  1d7c00010022  estado
    clr.b   $23(a6)                                 ; 0E9DC  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 0E9E0  1d7c00010024  duracao_do_passo

; --------------------------------------------------------------------------------
ax_na_cauda_estado_01:
    bsr.w   sub_0E956                               ; 0E9E6  6100ff6e
    bcc.w   loc_0EDD6                               ; 0E9EA  640003ea
    tst.b   $2d(a5)                                 ; 0E9EE  4a2d002d
    bne.w   loc_0EAEC                               ; 0E9F2  660000f8
    btst.b  #$1, d7                                 ; 0E9F6  08070001
    bne.w   ax_na_cauda_estado_29                   ; 0E9FA  6600032a
    btst.b  #$2, d7                                 ; 0E9FE  08070002
    beq.b   loc_0EA0E                               ; 0EA02  670a
    btst.b  #$4, $58(a6)                            ; 0EA04  082e00040058  colisao
    bne.w   loc_0EC08                               ; 0EA0A  660001fc
loc_0EA0E:
    moveq   #$20, d0                                ; 0EA0E  7020
    move.w  d0, $42(a6)                             ; 0EA10  3d400042  acel_x
    move.w  d0, $48(a6)                             ; 0EA14  3d400048  acel_z
    andi.w  #$f0, d6                                ; 0EA18  024600f0
    bne.b   loc_0EA48                               ; 0EA1C  662a
    subq.b  #$1, $25(a6)                            ; 0EA1E  532e0025
    beq.w   loc_0E97C                               ; 0EA22  6700ff58
    moveq   #$0, d0                                 ; 0EA26  7000
    move.w  d0, $44(a6)                             ; 0EA28  3d400044  alvo_vel_x
    move.w  d0, $4a(a6)                             ; 0EA2C  3d40004a  alvo_vel_z
    tst.w   $40(a6)                                 ; 0EA30  4a6e0040  vel_x
    bne.w   loc_0EF50                               ; 0EA34  6600051a
    tst.w   $46(a6)                                 ; 0EA38  4a6e0046  vel_z
    bne.w   loc_0EF50                               ; 0EA3C  66000512
    addq.b  #$1, $24(a6)                            ; 0EA40  522e0024  duracao_do_passo
    bra.w   loc_0EF50                               ; 0EA44  6000050a
loc_0EA48:
    move.b  #$3c, $25(a6)                           ; 0EA48  1d7c003c0025
    move.b  d6, d0                                  ; 0EA4E  1006
    andi.b  #$c0, d0                                ; 0EA50  020000c0
    beq.b   loc_0EA8C                               ; 0EA54  6736
    move.b  d6, d0                                  ; 0EA56  1006
    andi.b  #$30, d0                                ; 0EA58  02000030
    beq.b   loc_0EAAE                               ; 0EA5C  6750
    moveq   #$16, d0                                ; 0EA5E  7016
    move.w  d0, $42(a6)                             ; 0EA60  3d400042  acel_x
    move.w  d0, $48(a6)                             ; 0EA64  3d400048  acel_z
    move.w  #$fef0, $44(a6)                         ; 0EA68  3d7cfef00044  alvo_vel_x
    move.w  #$110, $4a(a6)                          ; 0EA6E  3d7c0110004a  alvo_vel_z
    bset.b  #$4, $c(a6)                             ; 0EA74  08ee0004000c  direcao(b7)/costas(b4)
    btst.b  #$4, d6                                 ; 0EA7A  08060004
    bne.b   loc_0EABE                               ; 0EA7E  663e
    neg.w   $4a(a6)                                 ; 0EA80  446e004a  alvo_vel_z
    bclr.b  #$4, $c(a6)                             ; 0EA84  08ae0004000c  direcao(b7)/costas(b4)
    bra.b   loc_0EABE                               ; 0EA8A  6032
loc_0EA8C:
    clr.w   $44(a6)                                 ; 0EA8C  426e0044  alvo_vel_x
    move.w  #$180, $4a(a6)                          ; 0EA90  3d7c0180004a  alvo_vel_z
    bset.b  #$4, $c(a6)                             ; 0EA96  08ee0004000c  direcao(b7)/costas(b4)
    btst.b  #$4, d6                                 ; 0EA9C  08060004
    bne.b   loc_0EAD4                               ; 0EAA0  6632
    neg.w   $4a(a6)                                 ; 0EAA2  446e004a  alvo_vel_z
    bclr.b  #$4, $c(a6)                             ; 0EAA6  08ae0004000c  direcao(b7)/costas(b4)
    bra.b   loc_0EAD4                               ; 0EAAC  6026
loc_0EAAE:
    bset.b  #$4, $c(a6)                             ; 0EAAE  08ee0004000c  direcao(b7)/costas(b4)
    clr.w   $4a(a6)                                 ; 0EAB4  426e004a  alvo_vel_z
    move.w  #$fe80, $44(a6)                         ; 0EAB8  3d7cfe800044  alvo_vel_x
loc_0EABE:
    bset.b  #$7, $c(a6)                             ; 0EABE  08ee0007000c  direcao(b7)/costas(b4)
    btst.b  #$7, d6                                 ; 0EAC4  08060007
    bne.b   loc_0EAD4                               ; 0EAC8  660a
    neg.w   $44(a6)                                 ; 0EACA  446e0044  alvo_vel_x
    bclr.b  #$7, $c(a6)                             ; 0EACE  08ae0007000c  direcao(b7)/costas(b4)
loc_0EAD4:
    lea.l   $f144(pc), a0                           ; 0EAD4  41fa066e  script_0F144
    btst.b  #$4, $c(a6)                             ; 0EAD8  082e0004000c  direcao(b7)/costas(b4)
    bne.b   loc_0EAE4                               ; 0EADE  6604
    lea.l   $f1d8(pc), a0                           ; 0EAE0  41fa06f6  script_0F1D8
loc_0EAE4:
    move.l  a0, $28(a6)                             ; 0EAE4  2d480028  script
    bra.w   loc_0EF50                               ; 0EAE8  60000466
loc_0EAEC:
    move.b  #$2, $22(a6)                            ; 0EAEC  1d7c00020022  estado
    moveq   #$0, d0                                 ; 0EAF2  7000
    move.w  d0, $46(a6)                             ; 0EAF4  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 0EAF8  3d40004a  alvo_vel_z
    move.b  d0, $23(a6)                             ; 0EAFC  1d400023  passo_do_script
    move.b  #$1, $24(a6)                            ; 0EB00  1d7c00010024  duracao_do_passo
    lea.l   $f26c(pc), a0                           ; 0EB06  41fa0764  script_0F26C
    move.l  a0, $28(a6)                             ; 0EB0A  2d480028  script

; --------------------------------------------------------------------------------
ax_na_cauda_estado_02:
    bsr.w   sub_0E956                               ; 0EB0E  6100fe46
    bcc.w   loc_0EDD6                               ; 0EB12  640002c2
    btst.b  #$1, d7                                 ; 0EB16  08070001
    bne.w   loc_0EB8E                               ; 0EB1A  66000072
    btst.b  #$2, d7                                 ; 0EB1E  08070002
    beq.b   loc_0EB40                               ; 0EB22  671c
    btst.b  #$4, $58(a6)                            ; 0EB24  082e00040058  colisao
    beq.b   loc_0EB40                               ; 0EB2A  6714
    move.w  #$100, d0                               ; 0EB2C  303c0100
    tst.w   $40(a6)                                 ; 0EB30  4a6e0040  vel_x
    bpl.b   loc_0EB38                               ; 0EB34  6a02
    neg.w   d0                                      ; 0EB36  4440
loc_0EB38:
    move.w  d0, $40(a6)                             ; 0EB38  3d400040  vel_x
    bra.w   loc_0EC00                               ; 0EB3C  600000c2
loc_0EB40:
    move.b  $58(a6), d0                             ; 0EB40  102e0058  colisao
    andi.w  #$c0, d0                                ; 0EB44  024000c0
    bne.w   loc_0E97C                               ; 0EB48  6600fe32
    andi.w  #$f0, d6                                ; 0EB4C  024600f0
    move.w  #$80, $42(a6)                           ; 0EB50  3d7c00800042  acel_x
    cmpi.w  #$80, d6                                ; 0EB56  0c460080
    beq.b   loc_0EB7E                               ; 0EB5A  6722
    cmpi.w  #$40, d6                                ; 0EB5C  0c460040
    beq.b   loc_0EB6E                               ; 0EB60  670c
    lea.l   $f144(pc), a0                           ; 0EB62  41fa05e0  script_0F144
    move.l  a0, $28(a6)                             ; 0EB66  2d480028  script
    bra.w   loc_0E9D6                               ; 0EB6A  6000fe6a
loc_0EB6E:
    bclr.b  #$7, $c(a6)                             ; 0EB6E  08ae0007000c  direcao(b7)/costas(b4)
    move.w  #$400, $44(a6)                          ; 0EB74  3d7c04000044  alvo_vel_x
    bra.w   loc_0EF50                               ; 0EB7A  600003d4
loc_0EB7E:
    bset.b  #$7, $c(a6)                             ; 0EB7E  08ee0007000c  direcao(b7)/costas(b4)
    move.w  #$fc00, $44(a6)                         ; 0EB84  3d7cfc000044  alvo_vel_x
    bra.w   loc_0EF50                               ; 0EB8A  600003c4
loc_0EB8E:
    move.b  #$3, $22(a6)                            ; 0EB8E  1d7c00030022  estado
    move.w  #$fd00, $4c(a6)                         ; 0EB94  3d7cfd00004c  vel_y
    clr.b   $23(a6)                                 ; 0EB9A  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 0EB9E  1d7c00010024  duracao_do_passo
    lea.l   $f330(pc), a0                           ; 0EBA4  41fa078a  script_0F330
    move.l  a0, $28(a6)                             ; 0EBA8  2d480028  script
    bclr.b  #$4, $58(a6)                            ; 0EBAC  08ae00040058  colisao
    clr.b   $25(a6)                                 ; 0EBB2  422e0025

; --------------------------------------------------------------------------------
ax_na_cauda_estado_03:
    btst.b  #$4, $58(a6)                            ; 0EBB6  082e00040058  colisao
    bne.b   loc_0EBE8                               ; 0EBBC  662a
    tst.b   $25(a6)                                 ; 0EBBE  4a2e0025
    bne.b   loc_0EBDC                               ; 0EBC2  6618
    move.b  $58(a6), d0                             ; 0EBC4  102e0058  colisao
    andi.w  #$c0, d0                                ; 0EBC8  024000c0
    bne.b   loc_0EBDC                               ; 0EBCC  660e
    moveq   #$1, d5                                 ; 0EBCE  7a01
    move.l  a5, -(a7)                               ; 0EBD0  2f0d
    moveq   #$0, d0                                 ; 0EBD2  7000
    movea.l (a7)+, a5                               ; 0EBD4  2a5f
    tst.b   d0                                      ; 0EBD6  4a00
    beq.w   loc_0EF50                               ; 0EBD8  67000376
loc_0EBDC:
    clr.w   $40(a6)                                 ; 0EBDC  426e0040  vel_x
    clr.w   $44(a6)                                 ; 0EBE0  426e0044  alvo_vel_x
    bra.w   loc_0EF50                               ; 0EBE4  6000036a
loc_0EBE8:
    move.b  #$80, d6                                ; 0EBE8  1c3c0080
    moveq   #$0, d7                                 ; 0EBEC  7e00
    btst.b  #$7, $c(a6)                             ; 0EBEE  082e0007000c  direcao(b7)/costas(b4)
    bne.w   loc_0E9D6                               ; 0EBF4  6600fde0
    move.b  #$40, d6                                ; 0EBF8  1c3c0040
    bra.w   loc_0E9D6                               ; 0EBFC  6000fdd8
loc_0EC00:
    move.b  #$5, $22(a6)                            ; 0EC00  1d7c00050022  estado
    bra.b   loc_0EC0E                               ; 0EC06  6006
loc_0EC08:
    move.b  #$4, $22(a6)                            ; 0EC08  1d7c00040022  estado
loc_0EC0E:
    lea.l   $f35a(pc), a0                           ; 0EC0E  41fa074a  script_0F35A
    move.l  a0, $28(a6)                             ; 0EC12  2d480028  script
    move.b  #$7, $24(a6)                            ; 0EC16  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 0EC1C  7000
    move.b  d0, $23(a6)                             ; 0EC1E  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 0EC22  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 0EC26  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 0EC2A  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 0EC2E  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 0EC32  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 0EC36  3d40004a  alvo_vel_z
    bclr.b  #$4, $58(a6)                            ; 0EC3A  08ae00040058  colisao

; --------------------------------------------------------------------------------
ax_na_cauda_estado_04:
    cmpi.b  #$1, $23(a6)                            ; 0EC40  0c2e00010023  passo_do_script
    bcs.w   loc_0EF50                               ; 0EC46  65000308
    bne.b   loc_0EC96                               ; 0EC4A  664a
    cmpi.b  #$1, $24(a6)                            ; 0EC4C  0c2e00010024  duracao_do_passo
    bne.w   loc_0EF50                               ; 0EC52  660002fc
    move.w  #$fa00, d0                              ; 0EC56  303cfa00
    cmpi.b  #$4, $22(a6)                            ; 0EC5A  0c2e00040022  estado
    beq.b   loc_0EC66                               ; 0EC60  6704
    move.w  #$f800, d0                              ; 0EC62  303cf800
loc_0EC66:
    move.w  d0, $4c(a6)                             ; 0EC66  3d40004c  vel_y
    andi.w  #$c0, d6                                ; 0EC6A  024600c0
    beq.w   loc_0EF50                               ; 0EC6E  670002e0
    move.w  #$ff00, d1                              ; 0EC72  323cff00
    bset.b  #$7, $c(a6)                             ; 0EC76  08ee0007000c  direcao(b7)/costas(b4)
    btst.b  #$7, d6                                 ; 0EC7C  08060007
    bne.b   loc_0EC8A                               ; 0EC80  6608
    bclr.b  #$7, $c(a6)                             ; 0EC82  08ae0007000c  direcao(b7)/costas(b4)
    neg.w   d1                                      ; 0EC88  4441
loc_0EC8A:
    move.w  d1, $40(a6)                             ; 0EC8A  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 0EC8E  3d410044  alvo_vel_x
    bra.w   loc_0EF50                               ; 0EC92  600002bc
loc_0EC96:
    btst.b  #$4, $58(a6)                            ; 0EC96  082e00040058  colisao
    bne.b   loc_0ECE8                               ; 0EC9C  664a
    move.b  #$ff, $24(a6)                           ; 0EC9E  1d7c00ff0024  duracao_do_passo
    move.b  #$2, $23(a6)                            ; 0ECA4  1d7c00020023  passo_do_script
    tst.b   $4c(a6)                                 ; 0ECAA  4a2e004c  vel_y
    bmi.b   loc_0ECB6                               ; 0ECAE  6b06
    move.b  #$3, $23(a6)                            ; 0ECB0  1d7c00030023  passo_do_script
loc_0ECB6:
    clr.w   $44(a6)                                 ; 0ECB6  426e0044  alvo_vel_x
    move.w  #$10, $42(a6)                           ; 0ECBA  3d7c00100042  acel_x
    andi.w  #$c0, d6                                ; 0ECC0  024600c0
    beq.w   loc_0EF50                               ; 0ECC4  6700028a
    move.w  #$ff00, d1                              ; 0ECC8  323cff00
    bset.b  #$7, $c(a6)                             ; 0ECCC  08ee0007000c  direcao(b7)/costas(b4)
    btst.b  #$7, d6                                 ; 0ECD2  08060007
    bne.b   loc_0ECE0                               ; 0ECD6  6608
    bclr.b  #$7, $c(a6)                             ; 0ECD8  08ae0007000c  direcao(b7)/costas(b4)
    neg.w   d1                                      ; 0ECDE  4441
loc_0ECE0:
    move.w  d1, $44(a6)                             ; 0ECE0  3d410044  alvo_vel_x
    bra.w   loc_0EF50                               ; 0ECE4  6000026a
loc_0ECE8:
    cmpi.b  #$4, $23(a6)                            ; 0ECE8  0c2e00040023  passo_do_script
    beq.b   loc_0ED18                               ; 0ECEE  6728
    move.b  #$4, $22(a6)                            ; 0ECF0  1d7c00040022  estado
    lea.l   $f35a(pc), a0                           ; 0ECF6  41fa0662  script_0F35A
    move.l  a0, $28(a6)                             ; 0ECFA  2d480028  script
    move.b  #$4, $23(a6)                            ; 0ECFE  1d7c00040023  passo_do_script
    move.b  #$7, $24(a6)                            ; 0ED04  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 0ED0A  7000
    move.w  d0, $40(a6)                             ; 0ED0C  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 0ED10  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 0ED14  3d400044  alvo_vel_x
loc_0ED18:
    cmpi.b  #$1, $24(a6)                            ; 0ED18  0c2e00010024  duracao_do_passo
    beq.w   loc_0E97C                               ; 0ED1E  6700fc5c
    bra.w   loc_0EF50                               ; 0ED22  6000022c

; --------------------------------------------------------------------------------
ax_na_cauda_estado_29:
    lea.l   $f060(pc), a1                           ; 0ED26  43fa0338  tabela_de_alcance_dos_golpes_ax_na_cauda
    jsr     jogador_escolhe_ataque                  ; 0ED2A  4eb90000a98e  Jogador: testa os inimigos e escolhe o golpe conforme distancia e estado do alvo.
    lea.l   $f07c(pc), a0                           ; 0ED30  41fa034a  tabela_de_golpes_ax_na_cauda
    add.w   d3, d3                                  ; 0ED34  d643
    add.w   d3, d3                                  ; 0ED36  d643
    movea.l (a0, d3.w), a0                          ; 0ED38  20703000
    jmp     (a0)                                    ; 0ED3C  4ed0

; --------------------------------------------------------------------------------
ax_na_cauda_golpe_0:
    move.b  #$16, $22(a6)                           ; 0ED3E  1d7c00160022  estado
    lea.l   $f2b6(pc), a0                           ; 0ED44  41fa0570  script_0F2B6
loc_0ED48:
    move.l  a0, $28(a6)                             ; 0ED48  2d480028  script
    move.b  #$1, $24(a6)                            ; 0ED4C  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 0ED52  7000
    move.b  d0, $23(a6)                             ; 0ED54  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 0ED58  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 0ED5C  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 0ED60  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 0ED64  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 0ED68  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 0ED6C  3d40004a  alvo_vel_z
    moveq   #$a2, d0                                ; 0ED70  70a2
    jsr     toca_som                                ; 0ED72  4eb900003616  Poe o comando D0 na fila $EC40.

; --------------------------------------------------------------------------------
ax_na_cauda_estado_20:
    tst.b   $23(a6)                                 ; 0ED78  4a2e0023  passo_do_script
    bne.b   loc_0EDB8                               ; 0ED7C  663a
    cmpi.b  #$2, $24(a6)                            ; 0ED7E  0c2e00020024  duracao_do_passo
    bcs.w   loc_0EF50                               ; 0ED84  650001ca
    beq.w   loc_0E97C                               ; 0ED88  6700fbf2
    bsr.w   sub_0E956                               ; 0ED8C  6100fbc8
    bcc.w   loc_0EDD6                               ; 0ED90  64000044
    btst.b  #$1, d7                                 ; 0ED94  08070001
    bne.w   ax_na_cauda_estado_29                   ; 0ED98  6600ff8c
    btst.b  #$2, d7                                 ; 0ED9C  08070002
    beq.b   loc_0EDAC                               ; 0EDA0  670a
    btst.b  #$4, $58(a6)                            ; 0EDA2  082e00040058  colisao
    bne.w   loc_0EC08                               ; 0EDA8  6600fe5e
loc_0EDAC:
    andi.w  #$f0, d6                                ; 0EDAC  024600f0
    bne.w   loc_0E9D6                               ; 0EDB0  6600fc24
    bra.w   loc_0EF50                               ; 0EDB4  6000019a
loc_0EDB8:
    cmpi.b  #$6, $23(a6)                            ; 0EDB8  0c2e00060023  passo_do_script
    bne.w   loc_0EF50                               ; 0EDBE  66000190
    cmpi.b  #$2, $24(a6)                            ; 0EDC2  0c2e00020024  duracao_do_passo
    bcc.w   loc_0EF50                               ; 0EDC8  64000186
    bchg.b  #$7, $c(a6)                             ; 0EDCC  086e0007000c  direcao(b7)/costas(b4)
    bra.w   loc_0EF50                               ; 0EDD2  6000017c
loc_0EDD6:
    move.b  #$1, $ec9f.w                            ; 0EDD6  11fc0001ec9f  magia_em_curso
    move.b  $ed09.w, $eca1.w                        ; 0EDDC  11f8ed09eca1
    move.b  #$1f, $22(a6)                           ; 0EDE2  1d7c001f0022  estado
    lea.l   $f0e0(pc), a0                           ; 0EDE8  41fa02f6  script_0F0E0
    bra.w   loc_0ED48                               ; 0EDEC  6000ff5a

; --------------------------------------------------------------------------------
ax_na_cauda_estado_31:
    tst.b   $ec9f.w                                 ; 0EDF0  4a38ec9f  magia_em_curso
    bne.w   loc_0EF50                               ; 0EDF4  6600015a
    clr.b   $30(a5)                                 ; 0EDF8  422d0030
    bra.w   loc_0E97C                               ; 0EDFC  6000fb7e

; --------------------------------------------------------------------------------
sub_0EE00:
    move.b  #$b, $22(a6)                            ; 0EE00  1d7c000b0022  estado
    lea.l   $f46e(pc), a0                           ; 0EE06  41fa0666  script_0F46E
    move.b  #$ff, $79(a6)                           ; 0EE0A  1d7c00ff0079  golpe_recebido
    clr.b   $7a(a6)                                 ; 0EE10  422e007a
    bra.b   loc_0EE3A                               ; 0EE14  6024

; --------------------------------------------------------------------------------
ax_na_cauda_reacao_00:
    moveq   #$95, d0                                ; 0EE16  7095
    jsr     toca_som                                ; 0EE18  4eb900003616  Poe o comando D0 na fila $EC40.
    jsr     sub_2B1B0                               ; 0EE1E  4eb90002b1b0
    jmp     sub_0D34A                               ; 0EE24  4ef90000d34a

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_0EE2A:
    move.b  #$6, $22(a6)                            ; 0EE2A  1d7c00060022  estado
    lea.l   $f404(pc), a0                           ; 0EE30  41fa05d2  script_0F404
    move.b  #$ff, $79(a6)                           ; 0EE34  1d7c00ff0079  golpe_recebido
loc_0EE3A:
    move.b  $79(a6), $7b(a6)                        ; 0EE3A  1d6e0079007b  golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                 ; 0EE40  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 0EE44  2d480028  script
    clr.b   $23(a6)                                 ; 0EE48  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 0EE4C  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 0EE52  7000
    move.w  d0, $40(a6)                             ; 0EE54  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 0EE58  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 0EE5C  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 0EE60  3d40004a  alvo_vel_z
    move.b  $7a(a6), d0                             ; 0EE64  102e007a
    jmp     desconta_energia                        ; 0EE68  4ef90000c726

; --------------------------------------------------------------------------------
ax_na_cauda_estado_06:
    tst.b   $23(a6)                                 ; 0EE6E  4a2e0023  passo_do_script
    bne.w   loc_0EF50                               ; 0EE72  660000dc
    cmpi.b  #$2, $24(a6)                            ; 0EE76  0c2e00020024  duracao_do_passo
    bne.w   loc_0EF50                               ; 0EE7C  660000d2
    clr.b   $7b(a6)                                 ; 0EE80  422e007b  vulnerabilidade
    bra.w   loc_0E97C                               ; 0EE84  6000faf6

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_0EE88:
    tst.b   $70(a6)                                 ; 0EE88  4a2e0070  energia
    beq.w   sub_0EEE0                               ; 0EE8C  67000052
    move.b  #$ff, $7b(a6)                           ; 0EE90  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 0EE96  422e0079  golpe_recebido
    move.b  #$12, $22(a6)                           ; 0EE9A  1d7c00120022  estado
    lea.l   $f4b8(pc), a0                           ; 0EEA0  41fa0616  script_0F4B8
    move.l  a0, $28(a6)                             ; 0EEA4  2d480028  script
    clr.b   $23(a6)                                 ; 0EEA8  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 0EEAC  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 0EEB2  7000
    move.w  d0, $40(a6)                             ; 0EEB4  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 0EEB8  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 0EEBC  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 0EEC0  3d40004a  alvo_vel_z
    rts                                             ; 0EEC4  4e75

; --------------------------------------------------------------------------------
ax_na_cauda_estado_18:
    tst.b   $23(a6)                                 ; 0EEC6  4a2e0023  passo_do_script
    bne.w   loc_0EF50                               ; 0EECA  66000084
    cmpi.b  #$2, $24(a6)                            ; 0EECE  0c2e00020024  duracao_do_passo
    bne.w   loc_0EF50                               ; 0EED4  6600007a
    clr.b   $7b(a6)                                 ; 0EED8  422e007b  vulnerabilidade
    bra.w   loc_0E97C                               ; 0EEDC  6000fa9e

; --------------------------------------------------------------------------------
sub_0EEE0:
    jsr     sub_0A824                               ; 0EEE0  4eb90000a824
    clr.b   $70(a6)                                 ; 0EEE6  422e0070  energia
    move.b  #$ff, $7b(a6)                           ; 0EEEA  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 0EEF0  422e0079  golpe_recebido
    move.b  #$13, $22(a6)                           ; 0EEF4  1d7c00130022  estado
    lea.l   $f4b8(pc), a0                           ; 0EEFA  41fa05bc  script_0F4B8
    move.l  a0, $28(a6)                             ; 0EEFE  2d480028  script
    clr.b   $23(a6)                                 ; 0EF02  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 0EF06  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 0EF0C  7000
    move.w  d0, $40(a6)                             ; 0EF0E  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 0EF12  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 0EF16  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 0EF1A  3d40004a  alvo_vel_z
    rts                                             ; 0EF1E  4e75

; --------------------------------------------------------------------------------
ax_na_cauda_estado_19:
    tst.b   $23(a6)                                 ; 0EF20  4a2e0023  passo_do_script
    bne.w   loc_0EF50                               ; 0EF24  6600002a
    cmpi.b  #$2, $24(a6)                            ; 0EF28  0c2e00020024  duracao_do_passo
    bne.w   loc_0EF50                               ; 0EF2E  66000020
    jsr     libera_paleta                           ; 0EF32  4eb90000400e  Libera a linha de paleta do objeto.
    clr.b   $7b(a6)                                 ; 0EF38  422e007b  vulnerabilidade
    movea.w $1c(a5), a0                             ; 0EF3C  306d001c
    bset.b  #$5, (a0)                               ; 0EF40  08d00005
    jsr     oculta_sprite                           ; 0EF44  4eb900004400  Marca o registro de sprite como escondido.
    clr.w   $0(a6)                                  ; 0EF4A  426e0000  flags
    rts                                             ; 0EF4E  4e75
loc_0EF50:
    jsr     acelera_x                               ; 0EF50  4eb9000045c4  Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z                               ; 0EF56  4eb9000045d8  Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade                               ; 0EF5C  4eb900004626  Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao                         ; 0EF62  4eb90000458e  Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     sub_0AF7A                               ; 0EF68  4eb90000af7a
    jsr     colisao_cenario                         ; 0EF6E  4eb90000c42c  Compara com o mapa de alturas.
    jsr     script_com_caixa_salvando               ; 0EF74  4eb90000bd54  Salva a posicao base e cai em $BD66.
    jsr     aplica_golpe                            ; 0EF7A  4eb90000ad26  Colisao golpe contra corpo; escreve +$79 no alvo.
    tst.b   d0                                      ; 0EF80  4a00
    beq.b   loc_0EF92                               ; 0EF82  670e
    cmpi.b  #$3, $22(a6)                            ; 0EF84  0c2e00030022  estado
    bne.b   loc_0EF92                               ; 0EF8A  6606
    move.b  #$1, $25(a6)                            ; 0EF8C  1d7c00010025
loc_0EF92:
    jmp     desenha_base_centro                     ; 0EF92  4ef9000041fa
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 0EF98
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 0EFA8

tabela_de_estados_ax_na_cauda:            ; 0EFB0
    dc.l    ax_na_cauda_estado_00                       ; [00] $0E9AA
    dc.l    ax_na_cauda_estado_01                       ; [01] $0E9E6
    dc.l    ax_na_cauda_estado_02                       ; [02] $0EB0E
    dc.l    ax_na_cauda_estado_03                       ; [03] $0EBB6
    dc.l    ax_na_cauda_estado_04                       ; [04] $0EC40
    dc.l    ax_na_cauda_estado_04                       ; [05] $0EC40
    dc.l    ax_na_cauda_estado_06                       ; [06] $0EE6E
    dc.l    ax_na_cauda_estado_06                       ; [07] $0EE6E
    dc.l    ax_na_cauda_estado_06                       ; [08] $0EE6E
    dc.l    ax_na_cauda_estado_06                       ; [09] $0EE6E
    dc.l    ax_na_cauda_estado_06                       ; [10] $0EE6E
    dc.l    ax_na_cauda_estado_06                       ; [11] $0EE6E
    dc.l    ax_na_cauda_estado_06                       ; [12] $0EE6E
    dc.l    ax_na_cauda_estado_06                       ; [13] $0EE6E
    dc.l    ax_na_cauda_estado_06                       ; [14] $0EE6E
    dc.l    ax_na_cauda_estado_06                       ; [15] $0EE6E
    dc.l    ax_na_cauda_estado_06                       ; [16] $0EE6E
    dc.l    ax_na_cauda_estado_06                       ; [17] $0EE6E
    dc.l    ax_na_cauda_estado_18                       ; [18] $0EEC6
    dc.l    ax_na_cauda_estado_19                       ; [19] $0EF20
    dc.l    ax_na_cauda_estado_20                       ; [20] $0ED78
    dc.l    ax_na_cauda_estado_20                       ; [21] $0ED78
    dc.l    ax_na_cauda_estado_20                       ; [22] $0ED78
    dc.l    ax_na_cauda_estado_20                       ; [23] $0ED78
    dc.l    ax_na_cauda_estado_20                       ; [24] $0ED78
    dc.l    ax_na_cauda_estado_20                       ; [25] $0ED78
    dc.l    ax_na_cauda_estado_20                       ; [26] $0ED78
    dc.l    ax_na_cauda_estado_20                       ; [27] $0ED78
    dc.l    ax_na_cauda_estado_20                       ; [28] $0ED78
    dc.l    ax_na_cauda_estado_29                       ; [29] $0ED26
    dc.l    ax_na_cauda_estado_29                       ; [30] $0ED26
    dc.l    ax_na_cauda_estado_31                       ; [31] $0EDF0

tabela_de_reacoes_ax_na_cauda:            ; 0F030
    dc.l    ax_na_cauda_reacao_00                       ; [00] $0EE16
    dc.l    ax_na_cauda_reacao_00                       ; [01] $0EE16
    dc.l    ax_na_cauda_reacao_00                       ; [02] $0EE16
    dc.l    ax_na_cauda_reacao_00                       ; [03] $0EE16
    dc.l    ax_na_cauda_reacao_00                       ; [04] $0EE16
    dc.l    ax_na_cauda_reacao_00                       ; [05] $0EE16
    dc.l    ax_na_cauda_reacao_00                       ; [06] $0EE16
    dc.l    ax_na_cauda_reacao_00                       ; [07] $0EE16
    dc.l    ax_na_cauda_reacao_00                       ; [08] $0EE16
    dc.l    ax_na_cauda_reacao_00                       ; [09] $0EE16
    dc.l    ax_na_cauda_reacao_00                       ; [10] $0EE16
    dc.l    ax_na_cauda_reacao_00                       ; [11] $0EE16
tabela_de_alcance_dos_golpes_ax_na_cauda:            ; 0F060
    dc.l    script_0F2B6                                ; [00] $0F2B6
    dc.l    script_0F2B6                                ; [01] $0F2B6
    dc.l    script_0F2B6                                ; [02] $0F2B6
    dc.l    script_0F2B6                                ; [03] $0F2B6
    dc.l    script_0F2B6                                ; [04] $0F2B6
    dc.l    script_0F2B6                                ; [05] $0F2B6
    dc.l    script_0F2B6                                ; [06] $0F2B6
tabela_de_golpes_ax_na_cauda:            ; 0F07C
    dc.l    ax_na_cauda_golpe_0                         ; [00] $0ED3E
    dc.l    ax_na_cauda_golpe_0                         ; [01] $0ED3E
    dc.l    ax_na_cauda_golpe_0                         ; [02] $0ED3E
    dc.l    ax_na_cauda_golpe_0                         ; [03] $0ED3E
    dc.l    ax_na_cauda_golpe_0                         ; [04] $0ED3E
    dc.l    ax_na_cauda_golpe_0                         ; [05] $0ED3E
    dc.l    ax_na_cauda_golpe_0                         ; [06] $0ED3E
    dc.w    $0000,$0000,$0100,$0000,$FF00,$0000,$0000,$0000; 0F098
    dc.w    $0000,$FF00,$00B5,$FF4B,$FF4B,$FF4B,$0000,$0000; 0F0A8
    dc.w    $0000,$0100,$00B5,$00B5,$FF4B,$00B5,$0000,$0000; 0F0B8
    dc.w    $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000; 0F0C8
    dc.w    $0000,$00FF,$0000,$0000                     ; 0F0D8

script_0F0E0:                    ; 0F0E0  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur 255  flags 1  dx   -4  dy    0  quadro  203   caixa [4, 4, 40, 40]
    ; dur   6  flags 1  dx   -4  dy    0  quadro  203   caixa [4, 4, 40, 40]
    ; dur 255  flags 1  dx   -4  dy    0  quadro  203   caixa [4, 4, 40, 40]
    ; dur 255  flags 1  dx   -4  dy    0  quadro  203   caixa [4, 4, 40, 40]
    dc.b    $FF,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB
    dc.b    $06,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB
    dc.b    $FF,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB
    dc.b    $FF,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB
    dc.w    $843B,$FD00,$843A,$FF00,$843B,$FD00,$843B,$FD00; 0F112
    dc.w    $0000,$00FF,$0000,$0000                     ; 0F122

script_0F12A:                    ; 0F12A  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur   1  flags 1  dx   -8  dy    0  quadro  191   caixa [-4, 20, -60, 0]
    dc.b    $01,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BF
    dc.w    $811B,$0FF8,$0000,$00FF,$0000,$0000         ; 0F138

script_0F144:                    ; 0F144  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx  -10  dy    6  quadro  181   caixa [-2, 22, -66, -6]
    ; dur   6  flags 1  dx   -7  dy    5  quadro  182   caixa [-5, 19, -65, -5]
    ; dur   6  flags 1  dx   -6  dy    2  quadro  183   caixa [-6, 18, -62, -2]
    ; dur   6  flags 1  dx   -7  dy    0  quadro  184   caixa [-5, 19, -60, 0]
    dc.b    $06,$01,$FF,$F6,$00,$06,$FE,$16,$BE,$FA,$00,$B5
    dc.b    $06,$01,$FF,$F9,$00,$05,$FB,$13,$BF,$FB,$00,$B6
    dc.b    $06,$01,$FF,$FA,$00,$02,$FA,$12,$C2,$FE,$00,$B7
    dc.b    $06,$01,$FF,$F9,$00,$00,$FB,$13,$C4,$00,$00,$B8
    dc.w    $8116,$0AF4,$8116,$08F6,$8116,$08F9,$8116,$08FB; 0F176
    dc.w    $0000,$00FF,$0000,$0000                     ; 0F186

script_0F18E:                    ; 0F18E  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx   -7  dy    0  quadro  184   caixa [-5, 19, -60, 0]
    ; dur   6  flags 1  dx   -6  dy    2  quadro  183   caixa [-6, 18, -62, -2]
    ; dur   6  flags 1  dx   -7  dy    5  quadro  182   caixa [-5, 19, -65, -5]
    ; dur   6  flags 1  dx  -10  dy    6  quadro  181   caixa [-2, 22, -66, -6]
    dc.b    $06,$01,$FF,$F9,$00,$00,$FB,$13,$C4,$00,$00,$B8
    dc.b    $06,$01,$FF,$FA,$00,$02,$FA,$12,$C2,$FE,$00,$B7
    dc.b    $06,$01,$FF,$F9,$00,$05,$FB,$13,$BF,$FB,$00,$B6
    dc.b    $06,$01,$FF,$F6,$00,$06,$FE,$16,$BE,$FA,$00,$B5
    dc.w    $8116,$08FB,$8116,$08F9,$8116,$08F6,$8116,$0AF4; 0F1C0
    dc.w    $0000,$00FF,$0000,$0000                     ; 0F1D0

script_0F1D8:                    ; 0F1D8  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx   -5  dy    3  quadro  185   caixa [-7, 17, -63, -3]
    ; dur   6  flags 1  dx   -7  dy    4  quadro  186   caixa [-5, 19, -64, -4]
    ; dur   6  flags 1  dx   -3  dy    4  quadro  187   caixa [-9, 15, -64, -4]
    ; dur   6  flags 1  dx   -6  dy    4  quadro  188   caixa [-6, 18, -64, -4]
    dc.b    $06,$01,$FF,$FB,$00,$03,$F9,$11,$C1,$FD,$00,$B9
    dc.b    $06,$01,$FF,$F9,$00,$04,$FB,$13,$C0,$FC,$00,$BA
    dc.b    $06,$01,$FF,$FD,$00,$04,$F7,$0F,$C0,$FC,$00,$BB
    dc.b    $06,$01,$FF,$FA,$00,$04,$FA,$12,$C0,$FC,$00,$BC
    dc.w    $8117,$0AF2,$8117,$0DF2,$8117,$0AF1,$8117,$0CF2; 0F20A
    dc.w    $0000,$00FF,$0000,$0000                     ; 0F21A

script_0F222:                    ; 0F222  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx   -6  dy    4  quadro  188   caixa [-6, 18, -64, -4]
    ; dur   6  flags 1  dx   -3  dy    4  quadro  187   caixa [-9, 15, -64, -4]
    ; dur   6  flags 1  dx   -7  dy    4  quadro  186   caixa [-5, 19, -64, -4]
    ; dur   6  flags 1  dx   -5  dy    3  quadro  185   caixa [-7, 17, -63, -3]
    dc.b    $06,$01,$FF,$FA,$00,$04,$FA,$12,$C0,$FC,$00,$BC
    dc.b    $06,$01,$FF,$FD,$00,$04,$F7,$0F,$C0,$FC,$00,$BB
    dc.b    $06,$01,$FF,$F9,$00,$04,$FB,$13,$C0,$FC,$00,$BA
    dc.b    $06,$01,$FF,$FB,$00,$03,$F9,$11,$C1,$FD,$00,$B9
    dc.w    $8117,$0CF2,$8117,$0AF1,$8117,$0DF2,$8117,$0AF2; 0F254
    dc.w    $0000,$00FF,$0000,$0000                     ; 0F264

script_0F26C:                    ; 0F26C  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   4  flags 1  dx   -8  dy    0  quadro  189   caixa [-4, 20, -60, 0]
    ; dur   4  flags 1  dx   -8  dy    0  quadro  194   caixa [-4, 20, -60, 0]
    ; dur   4  flags 1  dx   -8  dy    0  quadro  190   caixa [-4, 20, -60, 0]
    ; dur   4  flags 1  dx   -8  dy    0  quadro  195   caixa [-4, 20, -60, 0]
    dc.b    $04,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BD
    dc.b    $04,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$C2
    dc.b    $04,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BE
    dc.b    $04,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$C3
    dc.w    $8118,$14F5,$8118,$13F4,$8118,$13F5,$8118,$13F4; 0F29E
    dc.w    $0508,$0005,$F828,$F8FE                     ; 0F2AE

script_0F2B6:                    ; 0F2B6  script de 12 bytes por passo, 7 passos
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
    dc.w    $811B,$0FF8,$811C,$12F3,$011C,$03F3,$811D,$F2F8; 0F30C
    dc.w    $011B,$E5F8,$011B,$E5F8,$011B,$F1F8,$0504,$0000; 0F31C
    dc.w    $102E,$E0F8                                 ; 0F32C

script_0F330:                    ; 0F330  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur 255  flags 1  dx  -20  dy    0  quadro  202   caixa [8, 32, -60, 0]
    ; dur   8  flags 1  dx    0  dy   12  quadro  200   caixa [-12, 12, -72, -12]
    dc.b    $FF,$01,$FF,$EC,$00,$00,$08,$20,$C4,$00,$00,$CA
    dc.b    $08,$01,$00,$00,$00,$0C,$F4,$0C,$B8,$F4,$00,$C8
    dc.w    $811A,$17FC,$8119,$02F2,$0000,$00FF,$0000,$0000; 0F34A

script_0F35A:                    ; 0F35A  script de 12 bytes por passo, 5 passos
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
    dc.w    $8119,$02F2,$8119,$02F2,$8119,$FCE7,$8119,$FCE7; 0F398
    dc.w    $8119,$02F2,$0401,$0000,$000C,$F40C,$B8F4,$00C8; 0F3A8
    dc.w    $0201,$0000,$000C,$F40C,$B8F4,$00C8,$3C01,$0000; 0F3B8
    dc.w    $000C,$F40C,$B8F4,$00C8,$3C01,$FFEC,$0000,$0820; 0F3C8
    dc.w    $C400,$00CA,$0801,$0000,$000C,$F40C,$B8F4,$00C8; 0F3D8
    dc.w    $8119,$02F2,$8119,$02F2,$8119,$02F2,$811A,$17FC; 0F3E8
    dc.w    $8119,$02F2,$0000,$00FF,$0000,$0000         ; 0F3F8

script_0F404:                    ; 0F404  script de 12 bytes por passo, 6 passos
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
    dc.w    $8000,$0000,$811B,$0FF3,$8000,$0FF0,$8000,$0FF0; 0F44E
    dc.w    $8000,$0000,$8000,$0000,$0000,$00FF,$0000,$0000; 0F45E

script_0F46E:                    ; 0F46E  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur  10  flags 1  dx  -10  dy    6  quadro  181   caixa [-2, 22, -66, -6]
    ; dur   8  flags 1  dx   -4  dy    0  quadro  203   caixa [4, 4, 40, 40]
    ; dur   8  flags 1  dx   -4  dy    0  quadro  203   caixa [4, 4, 40, 40]
    ; dur   8  flags 1  dx   -4  dy    0  quadro  203   caixa [4, 4, 40, 40]
    dc.b    $0A,$01,$FF,$F6,$00,$06,$FE,$16,$BE,$FA,$00,$B5
    dc.b    $08,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB
    dc.b    $08,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB
    dc.b    $08,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB
    dc.w    $8116,$08F1,$811E,$0000,$811F,$0B00,$8120,$0C00; 0F4A0
    dc.w    $0000,$00FF,$0000,$0000                     ; 0F4B0

script_0F4B8:                    ; 0F4B8  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur  12  flags 1  dx   -4  dy    0  quadro  203   caixa [4, 4, 40, 40]
    dc.b    $0C,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB
    dc.w    $FFFF,$4E71,$4E71                           ; 0F4C6

; --------------------------------------------------------------------------------
sub_0F4CC:
    lea.l   $f51e(pc), a0                           ; 0F4CC  41fa0050  ax_battler_no_dragao_azul
    move.l  a0, $2(a6)                              ; 0F4D0  2d480002  manipulador
    move.w  #$f40c, $52(a6)                         ; 0F4D4  3d7cf40c0052
    move.b  #$43, $b(a6)                            ; 0F4DA  1d7c0043000b  paleta
    move.b  #$1, $24(a6)                            ; 0F4E0  1d7c00010024  duracao_do_passo
    move.b  #$10, $73(a6)                           ; 0F4E6  1d7c00100073  golpes_que_da
    move.b  #$30, $72(a6)                           ; 0F4EC  1d7c00300072  golpes_que_recebe
    bsr.w   sub_0FA46                               ; 0F4F2  61000552
    jsr     libera_paleta                           ; 0F4F6  4eb90000400e  Libera a linha de paleta do objeto.
    jsr     aloca_paleta                            ; 0F4FC  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    move.l  a6, -(a7)                               ; 0F502  2f0e
    lea.l   $80(a6), a6                             ; 0F504  4dee0080  objeto_acoplado
    jsr     libera_paleta                           ; 0F508  4eb90000400e  Libera a linha de paleta do objeto.
    jsr     aloca_paleta                            ; 0F50E  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    movea.l (a7)+, a6                               ; 0F514  2c5f
    moveq   #$13, d0                                ; 0F516  7013
    jmp     monta_cavaleiro                         ; 0F518  4ef90000af12

; --------------------------------------------------------------------------------
; Manipulador de objeto.
ax_battler_no_dragao_azul:
    tst.b   $ec9f.w                                 ; 0F51E  4a38ec9f  magia_em_curso
    beq.b   loc_0F532                               ; 0F522  670e
    cmpi.b  #$1, $ec9f.w                            ; 0F524  0c380001ec9f  magia_em_curso
    beq.b   loc_0F532                               ; 0F52A  6706
    jmp     desenha_base_centro                     ; 0F52C  4ef9000041fa
loc_0F532:
    jsr     restaura_posicao                        ; 0F532  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    bclr.b  #$7, $d(a6)                             ; 0F538  08ae0007000d
    movea.w $38(a6), a5                             ; 0F53E  3a6e0038  registro_de_ia
    tst.b   $79(a6)                                 ; 0F542  4a2e0079  golpe_recebido
    beq.b   loc_0F55E                               ; 0F546  6716
    lea.l   $fc76(pc), a0                           ; 0F548  41fa072c  tabela_de_reacoes_ax_no_azul
    moveq   #$0, d0                                 ; 0F54C  7000
    move.b  $79(a6), d0                             ; 0F54E  102e0079  golpe_recebido
    subq.w  #$1, d0                                 ; 0F552  5340
    add.w   d0, d0                                  ; 0F554  d040
    add.w   d0, d0                                  ; 0F556  d040
    movea.l (a0, d0.w), a0                          ; 0F558  20700000
    jsr     (a0)                                    ; 0F55C  4e90
loc_0F55E:
    btst.b  #$3, $0(a6)                             ; 0F55E  082e00030000  flags
    bne.b   loc_0F582                               ; 0F564  661c
    cmpi.b  #$13, $22(a6)                           ; 0F566  0c2e00130022  estado
    beq.b   loc_0F582                               ; 0F56C  6714
    cmpi.w  #$1500, $54(a6)                         ; 0F56E  0c6e15000054  altura_do_chao
    bcs.b   loc_0F582                               ; 0F574  650c
    cmpi.w  #$1400, $18(a6)                         ; 0F576  0c6e14000018  y
    bcs.b   loc_0F582                               ; 0F57C  6504
    bsr.w   sub_0FB26                               ; 0F57E  610005a6
loc_0F582:
    move.b  $1e(a5), d6                             ; 0F582  1c2d001e
    move.b  $20(a5), d7                             ; 0F586  1e2d0020
    not.b   d7                                      ; 0F58A  4607
    and.b   d6, d7                                  ; 0F58C  ce06
    lea.l   $fbf6(pc), a0                           ; 0F58E  41fa0666  tabela_de_estados_ax_no_azul
    moveq   #$0, d0                                 ; 0F592  7000
    move.b  $22(a6), d0                             ; 0F594  102e0022  estado
    add.w   d0, d0                                  ; 0F598  d040
    add.w   d0, d0                                  ; 0F59A  d040
    movea.l (a0, d0.w), a0                          ; 0F59C  20700000
    jmp     (a0)                                    ; 0F5A0  4ed0

; --------------------------------------------------------------------------------
sub_0F5A2:
    btst.b  #$0, d7                                 ; 0F5A2  08070000
    beq.b   loc_0F5C2                               ; 0F5A6  671a
    btst.b  #$4, $58(a6)                            ; 0F5A8  082e00040058  colisao
    beq.b   loc_0F5C2                               ; 0F5AE  6712
    tst.b   $30(a5)                                 ; 0F5B0  4a2d0030
    beq.b   loc_0F5C2                               ; 0F5B4  670c
    tst.b   $ec9f.w                                 ; 0F5B6  4a38ec9f  magia_em_curso
    bne.b   loc_0F5C2                               ; 0F5BA  6606
    jmp     magia_ax                                ; 0F5BC  4ef9000077b8
loc_0F5C2:
    move.w  #$1, ccr                                ; 0F5C2  44fc0001
    rts                                             ; 0F5C6  4e75
loc_0F5C8:
    move.b  #$0, $22(a6)                            ; 0F5C8  1d7c00000022  estado
    lea.l   $fd70(pc), a0                           ; 0F5CE  41fa07a0  script_0FD70
    move.l  a0, $28(a6)                             ; 0F5D2  2d480028  script
    clr.b   $23(a6)                                 ; 0F5D6  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 0F5DA  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 0F5E0  7000
    move.w  d0, $40(a6)                             ; 0F5E2  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 0F5E6  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 0F5EA  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 0F5EE  3d40004a  alvo_vel_z
    moveq   #$0, d6                                 ; 0F5F2  7c00
    moveq   #$0, d7                                 ; 0F5F4  7e00

; --------------------------------------------------------------------------------
ax_no_azul_estado_00:
    bsr.w   sub_0F5A2                               ; 0F5F6  6100ffaa
    bcc.w   loc_0FA1C                               ; 0F5FA  64000420
    btst.b  #$1, d7                                 ; 0F5FE  08070001
    bne.w   ax_no_azul_estado_29                    ; 0F602  6600036e
    btst.b  #$2, d7                                 ; 0F606  08070002
    beq.b   loc_0F616                               ; 0F60A  670a
    btst.b  #$4, $58(a6)                            ; 0F60C  082e00040058  colisao
    bne.w   loc_0F854                               ; 0F612  66000240
loc_0F616:
    andi.w  #$f0, d6                                ; 0F616  024600f0
    bne.w   loc_0F622                               ; 0F61A  66000006
    bra.w   loc_0FB96                               ; 0F61E  60000576
loc_0F622:
    move.b  #$1, $22(a6)                            ; 0F622  1d7c00010022  estado
    clr.b   $23(a6)                                 ; 0F628  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 0F62C  1d7c00010024  duracao_do_passo

; --------------------------------------------------------------------------------
ax_no_azul_estado_01:
    bsr.w   sub_0F5A2                               ; 0F632  6100ff6e
    bcc.w   loc_0FA1C                               ; 0F636  640003e4
    tst.b   $2d(a5)                                 ; 0F63A  4a2d002d
    bne.w   loc_0F738                               ; 0F63E  660000f8
    btst.b  #$1, d7                                 ; 0F642  08070001
    bne.w   ax_no_azul_estado_29                    ; 0F646  6600032a
    btst.b  #$2, d7                                 ; 0F64A  08070002
    beq.b   loc_0F65A                               ; 0F64E  670a
    btst.b  #$4, $58(a6)                            ; 0F650  082e00040058  colisao
    bne.w   loc_0F854                               ; 0F656  660001fc
loc_0F65A:
    moveq   #$20, d0                                ; 0F65A  7020
    move.w  d0, $42(a6)                             ; 0F65C  3d400042  acel_x
    move.w  d0, $48(a6)                             ; 0F660  3d400048  acel_z
    andi.w  #$f0, d6                                ; 0F664  024600f0
    bne.b   loc_0F694                               ; 0F668  662a
    subq.b  #$1, $25(a6)                            ; 0F66A  532e0025
    beq.w   loc_0F5C8                               ; 0F66E  6700ff58
    moveq   #$0, d0                                 ; 0F672  7000
    move.w  d0, $44(a6)                             ; 0F674  3d400044  alvo_vel_x
    move.w  d0, $4a(a6)                             ; 0F678  3d40004a  alvo_vel_z
    tst.w   $40(a6)                                 ; 0F67C  4a6e0040  vel_x
    bne.w   loc_0FB96                               ; 0F680  66000514
    tst.w   $46(a6)                                 ; 0F684  4a6e0046  vel_z
    bne.w   loc_0FB96                               ; 0F688  6600050c
    addq.b  #$1, $24(a6)                            ; 0F68C  522e0024  duracao_do_passo
    bra.w   loc_0FB96                               ; 0F690  60000504
loc_0F694:
    move.b  #$3c, $25(a6)                           ; 0F694  1d7c003c0025
    move.b  d6, d0                                  ; 0F69A  1006
    andi.b  #$c0, d0                                ; 0F69C  020000c0
    beq.b   loc_0F6D8                               ; 0F6A0  6736
    move.b  d6, d0                                  ; 0F6A2  1006
    andi.b  #$30, d0                                ; 0F6A4  02000030
    beq.b   loc_0F6FA                               ; 0F6A8  6750
    moveq   #$16, d0                                ; 0F6AA  7016
    move.w  d0, $42(a6)                             ; 0F6AC  3d400042  acel_x
    move.w  d0, $48(a6)                             ; 0F6B0  3d400048  acel_z
    move.w  #$fef0, $44(a6)                         ; 0F6B4  3d7cfef00044  alvo_vel_x
    move.w  #$110, $4a(a6)                          ; 0F6BA  3d7c0110004a  alvo_vel_z
    bset.b  #$4, $c(a6)                             ; 0F6C0  08ee0004000c  direcao(b7)/costas(b4)
    btst.b  #$4, d6                                 ; 0F6C6  08060004
    bne.b   loc_0F70A                               ; 0F6CA  663e
    neg.w   $4a(a6)                                 ; 0F6CC  446e004a  alvo_vel_z
    bclr.b  #$4, $c(a6)                             ; 0F6D0  08ae0004000c  direcao(b7)/costas(b4)
    bra.b   loc_0F70A                               ; 0F6D6  6032
loc_0F6D8:
    clr.w   $44(a6)                                 ; 0F6D8  426e0044  alvo_vel_x
    move.w  #$180, $4a(a6)                          ; 0F6DC  3d7c0180004a  alvo_vel_z
    bset.b  #$4, $c(a6)                             ; 0F6E2  08ee0004000c  direcao(b7)/costas(b4)
    btst.b  #$4, d6                                 ; 0F6E8  08060004
    bne.b   loc_0F720                               ; 0F6EC  6632
    neg.w   $4a(a6)                                 ; 0F6EE  446e004a  alvo_vel_z
    bclr.b  #$4, $c(a6)                             ; 0F6F2  08ae0004000c  direcao(b7)/costas(b4)
    bra.b   loc_0F720                               ; 0F6F8  6026
loc_0F6FA:
    bset.b  #$4, $c(a6)                             ; 0F6FA  08ee0004000c  direcao(b7)/costas(b4)
    clr.w   $4a(a6)                                 ; 0F700  426e004a  alvo_vel_z
    move.w  #$fe80, $44(a6)                         ; 0F704  3d7cfe800044  alvo_vel_x
loc_0F70A:
    bset.b  #$7, $c(a6)                             ; 0F70A  08ee0007000c  direcao(b7)/costas(b4)
    btst.b  #$7, d6                                 ; 0F710  08060007
    bne.b   loc_0F720                               ; 0F714  660a
    neg.w   $44(a6)                                 ; 0F716  446e0044  alvo_vel_x
    bclr.b  #$7, $c(a6)                             ; 0F71A  08ae0007000c  direcao(b7)/costas(b4)
loc_0F720:
    lea.l   $fd8a(pc), a0                           ; 0F720  41fa0668  script_0FD8A
    btst.b  #$4, $c(a6)                             ; 0F724  082e0004000c  direcao(b7)/costas(b4)
    bne.b   loc_0F730                               ; 0F72A  6604
    lea.l   $fdd4(pc), a0                           ; 0F72C  41fa06a6  script_0FDD4
loc_0F730:
    move.l  a0, $28(a6)                             ; 0F730  2d480028  script
    bra.w   loc_0FB96                               ; 0F734  60000460
loc_0F738:
    move.b  #$2, $22(a6)                            ; 0F738  1d7c00020022  estado
    moveq   #$0, d0                                 ; 0F73E  7000
    move.w  d0, $46(a6)                             ; 0F740  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 0F744  3d40004a  alvo_vel_z
    move.b  d0, $23(a6)                             ; 0F748  1d400023  passo_do_script
    move.b  #$1, $24(a6)                            ; 0F74C  1d7c00010024  duracao_do_passo
    lea.l   $fe1e(pc), a0                           ; 0F752  41fa06ca  script_0FE1E
    move.l  a0, $28(a6)                             ; 0F756  2d480028  script

; --------------------------------------------------------------------------------
ax_no_azul_estado_02:
    bsr.w   sub_0F5A2                               ; 0F75A  6100fe46
    bcc.w   loc_0FA1C                               ; 0F75E  640002bc
    btst.b  #$1, d7                                 ; 0F762  08070001
    bne.w   loc_0F7DA                               ; 0F766  66000072
    btst.b  #$2, d7                                 ; 0F76A  08070002
    beq.b   loc_0F78C                               ; 0F76E  671c
    btst.b  #$4, $58(a6)                            ; 0F770  082e00040058  colisao
    beq.b   loc_0F78C                               ; 0F776  6714
    move.w  #$100, d0                               ; 0F778  303c0100
    tst.w   $40(a6)                                 ; 0F77C  4a6e0040  vel_x
    bpl.b   loc_0F784                               ; 0F780  6a02
    neg.w   d0                                      ; 0F782  4440
loc_0F784:
    move.w  d0, $40(a6)                             ; 0F784  3d400040  vel_x
    bra.w   loc_0F84C                               ; 0F788  600000c2
loc_0F78C:
    move.b  $58(a6), d0                             ; 0F78C  102e0058  colisao
    andi.w  #$c0, d0                                ; 0F790  024000c0
    bne.w   loc_0F5C8                               ; 0F794  6600fe32
    andi.w  #$f0, d6                                ; 0F798  024600f0
    move.w  #$80, $42(a6)                           ; 0F79C  3d7c00800042  acel_x
    cmpi.w  #$80, d6                                ; 0F7A2  0c460080
    beq.b   loc_0F7CA                               ; 0F7A6  6722
    cmpi.w  #$40, d6                                ; 0F7A8  0c460040
    beq.b   loc_0F7BA                               ; 0F7AC  670c
    lea.l   $fd8a(pc), a0                           ; 0F7AE  41fa05da  script_0FD8A
    move.l  a0, $28(a6)                             ; 0F7B2  2d480028  script
    bra.w   loc_0F622                               ; 0F7B6  6000fe6a
loc_0F7BA:
    bclr.b  #$7, $c(a6)                             ; 0F7BA  08ae0007000c  direcao(b7)/costas(b4)
    move.w  #$400, $44(a6)                          ; 0F7C0  3d7c04000044  alvo_vel_x
    bra.w   loc_0FB96                               ; 0F7C6  600003ce
loc_0F7CA:
    bset.b  #$7, $c(a6)                             ; 0F7CA  08ee0007000c  direcao(b7)/costas(b4)
    move.w  #$fc00, $44(a6)                         ; 0F7D0  3d7cfc000044  alvo_vel_x
    bra.w   loc_0FB96                               ; 0F7D6  600003be
loc_0F7DA:
    move.b  #$3, $22(a6)                            ; 0F7DA  1d7c00030022  estado
    move.w  #$fd00, $4c(a6)                         ; 0F7E0  3d7cfd00004c  vel_y
    clr.b   $23(a6)                                 ; 0F7E6  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 0F7EA  1d7c00010024  duracao_do_passo
    lea.l   $ff54(pc), a0                           ; 0F7F0  41fa0762  script_0FF54
    move.l  a0, $28(a6)                             ; 0F7F4  2d480028  script
    bclr.b  #$4, $58(a6)                            ; 0F7F8  08ae00040058  colisao
    clr.b   $25(a6)                                 ; 0F7FE  422e0025

; --------------------------------------------------------------------------------
ax_no_azul_estado_03:
    btst.b  #$4, $58(a6)                            ; 0F802  082e00040058  colisao
    bne.b   loc_0F834                               ; 0F808  662a
    tst.b   $25(a6)                                 ; 0F80A  4a2e0025
    bne.b   loc_0F828                               ; 0F80E  6618
    move.b  $58(a6), d0                             ; 0F810  102e0058  colisao
    andi.w  #$c0, d0                                ; 0F814  024000c0
    bne.b   loc_0F828                               ; 0F818  660e
    moveq   #$1, d5                                 ; 0F81A  7a01
    move.l  a5, -(a7)                               ; 0F81C  2f0d
    moveq   #$0, d0                                 ; 0F81E  7000
    movea.l (a7)+, a5                               ; 0F820  2a5f
    tst.b   d0                                      ; 0F822  4a00
    beq.w   loc_0FB96                               ; 0F824  67000370
loc_0F828:
    clr.w   $40(a6)                                 ; 0F828  426e0040  vel_x
    clr.w   $44(a6)                                 ; 0F82C  426e0044  alvo_vel_x
    bra.w   loc_0FB96                               ; 0F830  60000364
loc_0F834:
    move.b  #$80, d6                                ; 0F834  1c3c0080
    moveq   #$0, d7                                 ; 0F838  7e00
    btst.b  #$7, $c(a6)                             ; 0F83A  082e0007000c  direcao(b7)/costas(b4)
    bne.w   loc_0F622                               ; 0F840  6600fde0
    move.b  #$40, d6                                ; 0F844  1c3c0040
    bra.w   loc_0F622                               ; 0F848  6000fdd8
loc_0F84C:
    move.b  #$5, $22(a6)                            ; 0F84C  1d7c00050022  estado
    bra.b   loc_0F85A                               ; 0F852  6006
loc_0F854:
    move.b  #$4, $22(a6)                            ; 0F854  1d7c00040022  estado
loc_0F85A:
    lea.l   $ff6e(pc), a0                           ; 0F85A  41fa0712  script_0FF6E
    move.l  a0, $28(a6)                             ; 0F85E  2d480028  script
    move.b  #$7, $24(a6)                            ; 0F862  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 0F868  7000
    move.b  d0, $23(a6)                             ; 0F86A  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 0F86E  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 0F872  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 0F876  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 0F87A  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 0F87E  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 0F882  3d40004a  alvo_vel_z
    bclr.b  #$4, $58(a6)                            ; 0F886  08ae00040058  colisao

; --------------------------------------------------------------------------------
ax_no_azul_estado_04:
    cmpi.b  #$1, $23(a6)                            ; 0F88C  0c2e00010023  passo_do_script
    bcs.w   loc_0FB96                               ; 0F892  65000302
    bne.b   loc_0F8E2                               ; 0F896  664a
    cmpi.b  #$1, $24(a6)                            ; 0F898  0c2e00010024  duracao_do_passo
    bne.w   loc_0FB96                               ; 0F89E  660002f6
    move.w  #$fa00, d0                              ; 0F8A2  303cfa00
    cmpi.b  #$4, $22(a6)                            ; 0F8A6  0c2e00040022  estado
    beq.b   loc_0F8B2                               ; 0F8AC  6704
    move.w  #$f800, d0                              ; 0F8AE  303cf800
loc_0F8B2:
    move.w  d0, $4c(a6)                             ; 0F8B2  3d40004c  vel_y
    andi.w  #$c0, d6                                ; 0F8B6  024600c0
    beq.w   loc_0FB96                               ; 0F8BA  670002da
    move.w  #$ff00, d1                              ; 0F8BE  323cff00
    bset.b  #$7, $c(a6)                             ; 0F8C2  08ee0007000c  direcao(b7)/costas(b4)
    btst.b  #$7, d6                                 ; 0F8C8  08060007
    bne.b   loc_0F8D6                               ; 0F8CC  6608
    bclr.b  #$7, $c(a6)                             ; 0F8CE  08ae0007000c  direcao(b7)/costas(b4)
    neg.w   d1                                      ; 0F8D4  4441
loc_0F8D6:
    move.w  d1, $40(a6)                             ; 0F8D6  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 0F8DA  3d410044  alvo_vel_x
    bra.w   loc_0FB96                               ; 0F8DE  600002b6
loc_0F8E2:
    btst.b  #$4, $58(a6)                            ; 0F8E2  082e00040058  colisao
    bne.b   loc_0F934                               ; 0F8E8  664a
    move.b  #$ff, $24(a6)                           ; 0F8EA  1d7c00ff0024  duracao_do_passo
    move.b  #$2, $23(a6)                            ; 0F8F0  1d7c00020023  passo_do_script
    tst.b   $4c(a6)                                 ; 0F8F6  4a2e004c  vel_y
    bmi.b   loc_0F902                               ; 0F8FA  6b06
    move.b  #$3, $23(a6)                            ; 0F8FC  1d7c00030023  passo_do_script
loc_0F902:
    clr.w   $44(a6)                                 ; 0F902  426e0044  alvo_vel_x
    move.w  #$10, $42(a6)                           ; 0F906  3d7c00100042  acel_x
    andi.w  #$c0, d6                                ; 0F90C  024600c0
    beq.w   loc_0FB96                               ; 0F910  67000284
    move.w  #$ff00, d1                              ; 0F914  323cff00
    bset.b  #$7, $c(a6)                             ; 0F918  08ee0007000c  direcao(b7)/costas(b4)
    btst.b  #$7, d6                                 ; 0F91E  08060007
    bne.b   loc_0F92C                               ; 0F922  6608
    bclr.b  #$7, $c(a6)                             ; 0F924  08ae0007000c  direcao(b7)/costas(b4)
    neg.w   d1                                      ; 0F92A  4441
loc_0F92C:
    move.w  d1, $44(a6)                             ; 0F92C  3d410044  alvo_vel_x
    bra.w   loc_0FB96                               ; 0F930  60000264
loc_0F934:
    cmpi.b  #$4, $23(a6)                            ; 0F934  0c2e00040023  passo_do_script
    beq.b   loc_0F964                               ; 0F93A  6728
    move.b  #$4, $22(a6)                            ; 0F93C  1d7c00040022  estado
    lea.l   $ff6e(pc), a0                           ; 0F942  41fa062a  script_0FF6E
    move.l  a0, $28(a6)                             ; 0F946  2d480028  script
    move.b  #$4, $23(a6)                            ; 0F94A  1d7c00040023  passo_do_script
    move.b  #$7, $24(a6)                            ; 0F950  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 0F956  7000
    move.w  d0, $40(a6)                             ; 0F958  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 0F95C  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 0F960  3d400044  alvo_vel_x
loc_0F964:
    cmpi.b  #$1, $24(a6)                            ; 0F964  0c2e00010024  duracao_do_passo
    beq.w   loc_0F5C8                               ; 0F96A  6700fc5c
    bra.w   loc_0FB96                               ; 0F96E  60000226

; --------------------------------------------------------------------------------
ax_no_azul_estado_29:
    lea.l   $fca6(pc), a1                           ; 0F972  43fa0332  tabela_de_alcance_dos_golpes_ax_no_azul
    jsr     jogador_escolhe_ataque                  ; 0F976  4eb90000a98e  Jogador: testa os inimigos e escolhe o golpe conforme distancia e estado do alvo.
    lea.l   $fcc2(pc), a0                           ; 0F97C  41fa0344  tabela_de_golpes_ax_no_azul
    add.w   d3, d3                                  ; 0F980  d643
    add.w   d3, d3                                  ; 0F982  d643
    movea.l (a0, d3.w), a0                          ; 0F984  20703000
    jmp     (a0)                                    ; 0F988  4ed0

; --------------------------------------------------------------------------------
ax_no_azul_golpe_0:
    move.b  #$16, $22(a6)                           ; 0F98A  1d7c00160022  estado
    lea.l   $fe68(pc), a0                           ; 0F990  41fa04d6  script_0FE68
loc_0F994:
    move.l  a0, $28(a6)                             ; 0F994  2d480028  script
    move.b  #$1, $24(a6)                            ; 0F998  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 0F99E  7000
    move.b  d0, $23(a6)                             ; 0F9A0  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 0F9A4  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 0F9A8  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 0F9AC  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 0F9B0  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 0F9B4  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 0F9B8  3d40004a  alvo_vel_z

; --------------------------------------------------------------------------------
ax_no_azul_estado_20:
    tst.b   $23(a6)                                 ; 0F9BC  4a2e0023  passo_do_script
    bne.w   loc_0F9FE                               ; 0F9C0  6600003c
    cmpi.b  #$2, $24(a6)                            ; 0F9C4  0c2e00020024  duracao_do_passo
    bcs.w   loc_0FB96                               ; 0F9CA  650001ca
    beq.w   loc_0F5C8                               ; 0F9CE  6700fbf8
    bsr.w   sub_0F5A2                               ; 0F9D2  6100fbce
    bcc.w   loc_0FA1C                               ; 0F9D6  64000044
    btst.b  #$1, d7                                 ; 0F9DA  08070001
    bne.w   ax_no_azul_estado_29                    ; 0F9DE  6600ff92
    btst.b  #$2, d7                                 ; 0F9E2  08070002
    beq.b   loc_0F9F2                               ; 0F9E6  670a
    btst.b  #$4, $58(a6)                            ; 0F9E8  082e00040058  colisao
    bne.w   loc_0F854                               ; 0F9EE  6600fe64
loc_0F9F2:
    andi.w  #$f0, d6                                ; 0F9F2  024600f0
    bne.w   loc_0F622                               ; 0F9F6  6600fc2a
    bra.w   loc_0FB96                               ; 0F9FA  6000019a
loc_0F9FE:
    cmpi.b  #$3, $23(a6)                            ; 0F9FE  0c2e00030023  passo_do_script
    bne.w   loc_0FB96                               ; 0FA04  66000190
    cmpi.b  #$1, $24(a6)                            ; 0FA08  0c2e00010024  duracao_do_passo
    bne.w   loc_0FB96                               ; 0FA0E  66000186
    jsr     sub_2EC90                               ; 0FA12  4eb90002ec90
    bra.w   loc_0FB96                               ; 0FA18  6000017c
loc_0FA1C:
    move.b  #$1, $ec9f.w                            ; 0FA1C  11fc0001ec9f  magia_em_curso
    move.b  $ed09.w, $eca1.w                        ; 0FA22  11f8ed09eca1
    move.b  #$1f, $22(a6)                           ; 0FA28  1d7c001f0022  estado
    lea.l   $fd26(pc), a0                           ; 0FA2E  41fa02f6  script_0FD26
    bra.w   loc_0F994                               ; 0FA32  6000ff60

; --------------------------------------------------------------------------------
ax_no_azul_estado_31:
    tst.b   $ec9f.w                                 ; 0FA36  4a38ec9f  magia_em_curso
    bne.w   loc_0FB96                               ; 0FA3A  6600015a
    clr.b   $30(a5)                                 ; 0FA3E  422d0030
    bra.w   loc_0F5C8                               ; 0FA42  6000fb84

; --------------------------------------------------------------------------------
sub_0FA46:
    move.b  #$b, $22(a6)                            ; 0FA46  1d7c000b0022  estado
    lea.l   $1001c(pc), a0                          ; 0FA4C  41fa05ce  script_1001C
    move.b  #$ff, $79(a6)                           ; 0FA50  1d7c00ff0079  golpe_recebido
    clr.b   $7a(a6)                                 ; 0FA56  422e007a
    bra.b   loc_0FA80                               ; 0FA5A  6024

; --------------------------------------------------------------------------------
ax_no_azul_reacao_00:
    moveq   #$95, d0                                ; 0FA5C  7095
    jsr     toca_som                                ; 0FA5E  4eb900003616  Poe o comando D0 na fila $EC40.
    jsr     sub_2E498                               ; 0FA64  4eb90002e498
    jmp     sub_0D34A                               ; 0FA6A  4ef90000d34a

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_0FA70:
    move.b  #$6, $22(a6)                            ; 0FA70  1d7c00060022  estado
    lea.l   $ffc8(pc), a0                           ; 0FA76  41fa0550  script_0FFC8
    move.b  #$ff, $79(a6)                           ; 0FA7A  1d7c00ff0079  golpe_recebido
loc_0FA80:
    move.b  $79(a6), $7b(a6)                        ; 0FA80  1d6e0079007b  golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                 ; 0FA86  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 0FA8A  2d480028  script
    clr.b   $23(a6)                                 ; 0FA8E  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 0FA92  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 0FA98  7000
    move.w  d0, $40(a6)                             ; 0FA9A  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 0FA9E  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 0FAA2  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 0FAA6  3d40004a  alvo_vel_z
    move.b  $7a(a6), d0                             ; 0FAAA  102e007a
    jmp     desconta_energia                        ; 0FAAE  4ef90000c726

; --------------------------------------------------------------------------------
ax_no_azul_estado_06:
    tst.b   $23(a6)                                 ; 0FAB4  4a2e0023  passo_do_script
    bne.w   loc_0FB96                               ; 0FAB8  660000dc
    cmpi.b  #$2, $24(a6)                            ; 0FABC  0c2e00020024  duracao_do_passo
    bne.w   loc_0FB96                               ; 0FAC2  660000d2
    clr.b   $7b(a6)                                 ; 0FAC6  422e007b  vulnerabilidade
    bra.w   loc_0F5C8                               ; 0FACA  6000fafc

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_0FACE:
    tst.b   $70(a6)                                 ; 0FACE  4a2e0070  energia
    beq.w   sub_0FB26                               ; 0FAD2  67000052
    move.b  #$ff, $7b(a6)                           ; 0FAD6  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 0FADC  422e0079  golpe_recebido
    move.b  #$12, $22(a6)                           ; 0FAE0  1d7c00120022  estado
    lea.l   $10066(pc), a0                          ; 0FAE6  41fa057e  script_10066
    move.l  a0, $28(a6)                             ; 0FAEA  2d480028  script
    clr.b   $23(a6)                                 ; 0FAEE  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 0FAF2  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 0FAF8  7000
    move.w  d0, $40(a6)                             ; 0FAFA  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 0FAFE  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 0FB02  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 0FB06  3d40004a  alvo_vel_z
    rts                                             ; 0FB0A  4e75

; --------------------------------------------------------------------------------
ax_no_azul_estado_18:
    tst.b   $23(a6)                                 ; 0FB0C  4a2e0023  passo_do_script
    bne.w   loc_0FB96                               ; 0FB10  66000084
    cmpi.b  #$2, $24(a6)                            ; 0FB14  0c2e00020024  duracao_do_passo
    bne.w   loc_0FB96                               ; 0FB1A  6600007a
    clr.b   $7b(a6)                                 ; 0FB1E  422e007b  vulnerabilidade
    bra.w   loc_0F5C8                               ; 0FB22  6000faa4

; --------------------------------------------------------------------------------
sub_0FB26:
    jsr     sub_0A824                               ; 0FB26  4eb90000a824
    clr.b   $70(a6)                                 ; 0FB2C  422e0070  energia
    move.b  #$ff, $7b(a6)                           ; 0FB30  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 0FB36  422e0079  golpe_recebido
    move.b  #$13, $22(a6)                           ; 0FB3A  1d7c00130022  estado
    lea.l   $10066(pc), a0                          ; 0FB40  41fa0524  script_10066
    move.l  a0, $28(a6)                             ; 0FB44  2d480028  script
    clr.b   $23(a6)                                 ; 0FB48  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 0FB4C  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 0FB52  7000
    move.w  d0, $40(a6)                             ; 0FB54  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 0FB58  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 0FB5C  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 0FB60  3d40004a  alvo_vel_z
    rts                                             ; 0FB64  4e75

; --------------------------------------------------------------------------------
ax_no_azul_estado_19:
    tst.b   $23(a6)                                 ; 0FB66  4a2e0023  passo_do_script
    bne.w   loc_0FB96                               ; 0FB6A  6600002a
    cmpi.b  #$2, $24(a6)                            ; 0FB6E  0c2e00020024  duracao_do_passo
    bne.w   loc_0FB96                               ; 0FB74  66000020
    jsr     libera_paleta                           ; 0FB78  4eb90000400e  Libera a linha de paleta do objeto.
    clr.b   $7b(a6)                                 ; 0FB7E  422e007b  vulnerabilidade
    movea.w $1c(a5), a0                             ; 0FB82  306d001c
    bset.b  #$5, (a0)                               ; 0FB86  08d00005
    jsr     oculta_sprite                           ; 0FB8A  4eb900004400  Marca o registro de sprite como escondido.
    clr.w   $0(a6)                                  ; 0FB90  426e0000  flags
    rts                                             ; 0FB94  4e75
loc_0FB96:
    jsr     acelera_x                               ; 0FB96  4eb9000045c4  Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z                               ; 0FB9C  4eb9000045d8  Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade                               ; 0FBA2  4eb900004626  Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao                         ; 0FBA8  4eb90000458e  Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     sub_0AF7A                               ; 0FBAE  4eb90000af7a
    jsr     colisao_cenario                         ; 0FBB4  4eb90000c42c  Compara com o mapa de alturas.
    jsr     script_com_caixa_salvando               ; 0FBBA  4eb90000bd54  Salva a posicao base e cai em $BD66.
    jsr     aplica_golpe                            ; 0FBC0  4eb90000ad26  Colisao golpe contra corpo; escreve +$79 no alvo.
    tst.b   d0                                      ; 0FBC6  4a00
    beq.b   loc_0FBD8                               ; 0FBC8  670e
    cmpi.b  #$3, $22(a6)                            ; 0FBCA  0c2e00030022  estado
    bne.b   loc_0FBD8                               ; 0FBD0  6606
    move.b  #$1, $25(a6)                            ; 0FBD2  1d7c00010025
loc_0FBD8:
    jmp     desenha_base_centro                     ; 0FBD8  4ef9000041fa
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 0FBDE
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 0FBEE

tabela_de_estados_ax_no_azul:            ; 0FBF6
    dc.l    ax_no_azul_estado_00                        ; [00] $0F5F6
    dc.l    ax_no_azul_estado_01                        ; [01] $0F632
    dc.l    ax_no_azul_estado_02                        ; [02] $0F75A
    dc.l    ax_no_azul_estado_03                        ; [03] $0F802
    dc.l    ax_no_azul_estado_04                        ; [04] $0F88C
    dc.l    ax_no_azul_estado_04                        ; [05] $0F88C
    dc.l    ax_no_azul_estado_06                        ; [06] $0FAB4
    dc.l    ax_no_azul_estado_06                        ; [07] $0FAB4
    dc.l    ax_no_azul_estado_06                        ; [08] $0FAB4
    dc.l    ax_no_azul_estado_06                        ; [09] $0FAB4
    dc.l    ax_no_azul_estado_06                        ; [10] $0FAB4
    dc.l    ax_no_azul_estado_06                        ; [11] $0FAB4
    dc.l    ax_no_azul_estado_06                        ; [12] $0FAB4
    dc.l    ax_no_azul_estado_06                        ; [13] $0FAB4
    dc.l    ax_no_azul_estado_06                        ; [14] $0FAB4
    dc.l    ax_no_azul_estado_06                        ; [15] $0FAB4
    dc.l    ax_no_azul_estado_06                        ; [16] $0FAB4
    dc.l    ax_no_azul_estado_06                        ; [17] $0FAB4
    dc.l    ax_no_azul_estado_18                        ; [18] $0FB0C
    dc.l    ax_no_azul_estado_19                        ; [19] $0FB66
    dc.l    ax_no_azul_estado_20                        ; [20] $0F9BC
    dc.l    ax_no_azul_estado_20                        ; [21] $0F9BC
    dc.l    ax_no_azul_estado_20                        ; [22] $0F9BC
    dc.l    ax_no_azul_estado_20                        ; [23] $0F9BC
    dc.l    ax_no_azul_estado_20                        ; [24] $0F9BC
    dc.l    ax_no_azul_estado_20                        ; [25] $0F9BC
    dc.l    ax_no_azul_estado_20                        ; [26] $0F9BC
    dc.l    ax_no_azul_estado_20                        ; [27] $0F9BC
    dc.l    ax_no_azul_estado_20                        ; [28] $0F9BC
    dc.l    ax_no_azul_estado_29                        ; [29] $0F972
    dc.l    ax_no_azul_estado_29                        ; [30] $0F972
    dc.l    ax_no_azul_estado_31                        ; [31] $0FA36

tabela_de_reacoes_ax_no_azul:            ; 0FC76
    dc.l    ax_no_azul_reacao_00                        ; [00] $0FA5C
    dc.l    ax_no_azul_reacao_00                        ; [01] $0FA5C
    dc.l    ax_no_azul_reacao_00                        ; [02] $0FA5C
    dc.l    ax_no_azul_reacao_00                        ; [03] $0FA5C
    dc.l    ax_no_azul_reacao_00                        ; [04] $0FA5C
    dc.l    ax_no_azul_reacao_00                        ; [05] $0FA5C
    dc.l    ax_no_azul_reacao_00                        ; [06] $0FA5C
    dc.l    ax_no_azul_reacao_00                        ; [07] $0FA5C
    dc.l    ax_no_azul_reacao_00                        ; [08] $0FA5C
    dc.l    ax_no_azul_reacao_00                        ; [09] $0FA5C
    dc.l    ax_no_azul_reacao_00                        ; [10] $0FA5C
    dc.l    ax_no_azul_reacao_00                        ; [11] $0FA5C
tabela_de_alcance_dos_golpes_ax_no_azul:            ; 0FCA6
    dc.l    script_0FE68                                ; [00] $0FE68
    dc.l    script_0FE68                                ; [01] $0FE68
    dc.l    script_0FE68                                ; [02] $0FE68
    dc.l    script_0FE68                                ; [03] $0FE68
    dc.l    script_0FE68                                ; [04] $0FE68
    dc.l    script_0FE68                                ; [05] $0FE68
    dc.l    script_0FE68                                ; [06] $0FE68
tabela_de_golpes_ax_no_azul:            ; 0FCC2
    dc.l    ax_no_azul_golpe_0                          ; [00] $0F98A
    dc.l    ax_no_azul_golpe_0                          ; [01] $0F98A
    dc.l    ax_no_azul_golpe_0                          ; [02] $0F98A
    dc.l    ax_no_azul_golpe_0                          ; [03] $0F98A
    dc.l    ax_no_azul_golpe_0                          ; [04] $0F98A
    dc.l    ax_no_azul_golpe_0                          ; [05] $0F98A
    dc.l    ax_no_azul_golpe_0                          ; [06] $0F98A
    dc.w    $0000,$0000,$0100,$0000,$FF00,$0000,$0000,$0000; 0FCDE
    dc.w    $0000,$FF00,$00B5,$FF4B,$FF4B,$FF4B,$0000,$0000; 0FCEE
    dc.w    $0000,$0100,$00B5,$00B5,$FF4B,$00B5,$0000,$0000; 0FCFE
    dc.w    $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000; 0FD0E
    dc.w    $0000,$00FF,$0000,$0000                     ; 0FD1E

script_0FD26:                    ; 0FD26  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur 255  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    ; dur   6  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    ; dur 255  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    ; dur 255  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    dc.b    $FF,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.b    $06,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.b    $FF,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.b    $FF,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.w    $843B,$F400,$843A,$F600,$843B,$F400,$843B,$F400; 0FD58
    dc.w    $0000,$00FF,$0000,$0000                     ; 0FD68

script_0FD70:                    ; 0FD70  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur   6  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    dc.b    $06,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.w    $811B,$0EEE,$0000,$00FF,$0000,$0000         ; 0FD7E

script_0FD8A:                    ; 0FD8A  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx   10  dy   11  quadro  613   caixa [-22, 2, -71, -11]
    ; dur   6  flags 1  dx    9  dy   12  quadro  614   caixa [-21, 3, -72, -12]
    ; dur   6  flags 1  dx    6  dy    2  quadro  615   caixa [-18, 6, -62, -2]
    ; dur   6  flags 1  dx    7  dy    3  quadro  616   caixa [-19, 5, -63, -3]
    dc.b    $06,$01,$00,$0A,$00,$0B,$EA,$02,$B9,$F5,$02,$65
    dc.b    $06,$01,$00,$09,$00,$0C,$EB,$03,$B8,$F4,$02,$66
    dc.b    $06,$01,$00,$06,$00,$02,$EE,$06,$C2,$FE,$02,$67
    dc.b    $06,$01,$00,$07,$00,$03,$ED,$05,$C1,$FD,$02,$68
    dc.w    $8116,$FAE8,$8116,$FBE8,$8116,$FEF1,$8116,$FDF1; 0FDBC
    dc.w    $0000,$00FF,$0000,$0000                     ; 0FDCC

script_0FDD4:                    ; 0FDD4  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx   -5  dy    0  quadro  617   caixa [-7, 17, -60, 0]
    ; dur   6  flags 1  dx   -6  dy    5  quadro  618   caixa [-6, 18, -65, -5]
    ; dur   6  flags 1  dx    4  dy    3  quadro  619   caixa [-16, 8, -63, -3]
    ; dur   6  flags 1  dx   -4  dy    3  quadro  620   caixa [-8, 16, -63, -3]
    dc.b    $06,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$69
    dc.b    $06,$01,$FF,$FA,$00,$05,$FA,$12,$BF,$FB,$02,$6A
    dc.b    $06,$01,$00,$04,$00,$03,$F0,$08,$C1,$FD,$02,$6B
    dc.b    $06,$01,$FF,$FC,$00,$03,$F8,$10,$C1,$FD,$02,$6C
    dc.w    $8117,$0EF0,$8117,$0FEC,$8117,$05ED,$8117,$0DEE; 0FE06
    dc.w    $0000,$00FF,$0000,$0000                     ; 0FE16

script_0FE1E:                    ; 0FE1E  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   4  flags 1  dx    2  dy    0  quadro  621   caixa [-14, 10, -60, 0]
    ; dur   4  flags 1  dx   -5  dy    0  quadro  622   caixa [-7, 17, -60, 0]
    ; dur   4  flags 1  dx   -2  dy   -2  quadro  623   caixa [-10, 14, -58, 2]
    ; dur   4  flags 1  dx   -5  dy   -2  quadro  624   caixa [-7, 17, -58, 2]
    dc.b    $04,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$6D
    dc.b    $04,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$6E
    dc.b    $04,$01,$FF,$FE,$FF,$FE,$F6,$0E,$C6,$02,$02,$6F
    dc.b    $04,$01,$FF,$FB,$FF,$FE,$F9,$11,$C6,$02,$02,$70
    dc.w    $8118,$07EC,$8118,$0EEA,$8118,$0BEE,$8118,$0EEC; 0FE50
    dc.w    $0508,$0005,$3060,$E8FE                     ; 0FE60

script_0FE68:                    ; 0FE68  script de 12 bytes por passo, 7 passos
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
    dc.w    $811B,$0EEE,$811B,$0EEE,$811B,$0BEE,$811B,$0BED; 0FEBE
    dc.w    $811B,$0BEF,$811B,$0BEF,$811B,$0EEE         ; 0FECE

script_0FEDA:                    ; 0FEDA  script de 12 bytes por passo, 7 passos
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
    dc.w    $811B,$0FF8,$811C,$12F3,$011C,$03F3,$811D,$F2F8; 0FF30
    dc.w    $011B,$E5F8,$011B,$E5F8,$011B,$F1F8,$0504,$0000; 0FF40
    dc.w    $0034,$D0F0                                 ; 0FF50

script_0FF54:                    ; 0FF54  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur 255  flags 1  dx    0  dy   -4  quadro  636   caixa [-12, 12, -56, 4]
    dc.b    $FF,$01,$00,$00,$FF,$FC,$F4,$0C,$C8,$04,$02,$7C
    dc.w    $811A,$09F0,$0000,$00FF,$0000,$0000         ; 0FF62

script_0FF6E:                    ; 0FF6E  script de 12 bytes por passo, 5 passos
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
    dc.w    $8119,$F5E8,$8119,$F5E8,$8119,$F5E8,$8119,$FFE6; 0FFAC
    dc.w    $8119,$F5E8,$0000,$00FF,$0000,$0000         ; 0FFBC

script_0FFC8:                    ; 0FFC8  script de 12 bytes por passo, 6 passos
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
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 10012

script_1001C:                    ; 1001C  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur  10  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    ; dur   8  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    ; dur   8  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    ; dur   8  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    dc.b    $0A,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.w    $811B,$0EEE,$811E,$F800,$811F,$0000,$8120,$0000; 1004E
    dc.w    $0000,$00FF,$0000,$0000                     ; 1005E

script_10066:                    ; 10066  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur   8  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.w    $FFFF,$4E71,$4E71                           ; 10074

; --------------------------------------------------------------------------------
sub_1007A:
    lea.l   $100cc(pc), a0                          ; 1007A  41fa0050
    move.l  a0, $2(a6)                              ; 1007E  2d480002  manipulador
    move.w  #$f40c, $52(a6)                         ; 10082  3d7cf40c0052
    move.b  #$44, $b(a6)                            ; 10088  1d7c0044000b  paleta
    move.b  #$1, $24(a6)                            ; 1008E  1d7c00010024  duracao_do_passo
    move.b  #$10, $73(a6)                           ; 10094  1d7c00100073  golpes_que_da
    move.b  #$30, $72(a6)                           ; 1009A  1d7c00300072  golpes_que_recebe
    bsr.w   sub_105FE                               ; 100A0  6100055c
    jsr     libera_paleta                           ; 100A4  4eb90000400e  Libera a linha de paleta do objeto.
    jsr     aloca_paleta                            ; 100AA  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    move.l  a6, -(a7)                               ; 100B0  2f0e
    lea.l   $80(a6), a6                             ; 100B2  4dee0080  objeto_acoplado
    jsr     libera_paleta                           ; 100B6  4eb90000400e  Libera a linha de paleta do objeto.
    jsr     aloca_paleta                            ; 100BC  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    movea.l (a7)+, a6                               ; 100C2  2c5f
    moveq   #$13, d0                                ; 100C4  7013
    jmp     monta_cavaleiro                         ; 100C6  4ef90000af12

; --------------------------------------------------------------------------------
sub_100CC:
    tst.b   $ec9f.w                                 ; 100CC  4a38ec9f  magia_em_curso
    beq.b   loc_100E0                               ; 100D0  670e
    cmpi.b  #$1, $ec9f.w                            ; 100D2  0c380001ec9f  magia_em_curso
    beq.b   loc_100E0                               ; 100D8  6706
    jmp     desenha_base_centro                     ; 100DA  4ef9000041fa
loc_100E0:
    jsr     restaura_posicao                        ; 100E0  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    bclr.b  #$7, $d(a6)                             ; 100E6  08ae0007000d
    movea.w $38(a6), a5                             ; 100EC  3a6e0038  registro_de_ia
    tst.b   $79(a6)                                 ; 100F0  4a2e0079  golpe_recebido
    beq.b   loc_1010C                               ; 100F4  6716
    lea.l   $1082e(pc), a0                          ; 100F6  41fa0736  tabela_de_reacoes_ax_no_vermelho
    moveq   #$0, d0                                 ; 100FA  7000
    move.b  $79(a6), d0                             ; 100FC  102e0079  golpe_recebido
    subq.w  #$1, d0                                 ; 10100  5340
    add.w   d0, d0                                  ; 10102  d040
    add.w   d0, d0                                  ; 10104  d040
    movea.l (a0, d0.w), a0                          ; 10106  20700000
    jsr     (a0)                                    ; 1010A  4e90
loc_1010C:
    btst.b  #$3, $0(a6)                             ; 1010C  082e00030000  flags
    bne.b   loc_10130                               ; 10112  661c
    cmpi.b  #$13, $22(a6)                           ; 10114  0c2e00130022  estado
    beq.b   loc_10130                               ; 1011A  6714
    cmpi.w  #$1500, $54(a6)                         ; 1011C  0c6e15000054  altura_do_chao
    bcs.b   loc_10130                               ; 10122  650c
    cmpi.w  #$1400, $18(a6)                         ; 10124  0c6e14000018  y
    bcs.b   loc_10130                               ; 1012A  6504
    bsr.w   sub_106DE                               ; 1012C  610005b0
loc_10130:
    move.b  $1e(a5), d6                             ; 10130  1c2d001e
    move.b  $20(a5), d7                             ; 10134  1e2d0020
    not.b   d7                                      ; 10138  4607
    and.b   d6, d7                                  ; 1013A  ce06
    lea.l   $107ae(pc), a0                          ; 1013C  41fa0670  tabela_de_estados_ax_no_vermelho
    moveq   #$0, d0                                 ; 10140  7000
    move.b  $22(a6), d0                             ; 10142  102e0022  estado
    add.w   d0, d0                                  ; 10146  d040
    add.w   d0, d0                                  ; 10148  d040
    movea.l (a0, d0.w), a0                          ; 1014A  20700000
    jmp     (a0)                                    ; 1014E  4ed0

; --------------------------------------------------------------------------------
sub_10150:
    btst.b  #$0, d7                                 ; 10150  08070000
    beq.b   loc_10170                               ; 10154  671a
    btst.b  #$4, $58(a6)                            ; 10156  082e00040058  colisao
    beq.b   loc_10170                               ; 1015C  6712
    tst.b   $30(a5)                                 ; 1015E  4a2d0030
    beq.b   loc_10170                               ; 10162  670c
    tst.b   $ec9f.w                                 ; 10164  4a38ec9f  magia_em_curso
    bne.b   loc_10170                               ; 10168  6606
    jmp     magia_ax                                ; 1016A  4ef9000077b8
loc_10170:
    move.w  #$1, ccr                                ; 10170  44fc0001
    rts                                             ; 10174  4e75
loc_10176:
    move.b  #$0, $22(a6)                            ; 10176  1d7c00000022  estado
    lea.l   $10928(pc), a0                          ; 1017C  41fa07aa  script_10928
    move.l  a0, $28(a6)                             ; 10180  2d480028  script
    clr.b   $23(a6)                                 ; 10184  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 10188  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 1018E  7000
    move.w  d0, $40(a6)                             ; 10190  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 10194  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 10198  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1019C  3d40004a  alvo_vel_z
    moveq   #$0, d6                                 ; 101A0  7c00
    moveq   #$0, d7                                 ; 101A2  7e00

; --------------------------------------------------------------------------------
ax_no_vermelho_estado_00:
    bsr.w   sub_10150                               ; 101A4  6100ffaa
    bcc.w   loc_105D4                               ; 101A8  6400042a
    btst.b  #$1, d7                                 ; 101AC  08070001
    bne.w   ax_no_vermelho_estado_29                ; 101B0  6600036e
    btst.b  #$2, d7                                 ; 101B4  08070002
    beq.b   loc_101C4                               ; 101B8  670a
    btst.b  #$4, $58(a6)                            ; 101BA  082e00040058  colisao
    bne.w   loc_10402                               ; 101C0  66000240
loc_101C4:
    andi.w  #$f0, d6                                ; 101C4  024600f0
    bne.w   loc_101D0                               ; 101C8  66000006
    bra.w   loc_1074E                               ; 101CC  60000580
loc_101D0:
    move.b  #$1, $22(a6)                            ; 101D0  1d7c00010022  estado
    clr.b   $23(a6)                                 ; 101D6  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 101DA  1d7c00010024  duracao_do_passo

; --------------------------------------------------------------------------------
ax_no_vermelho_estado_01:
    bsr.w   sub_10150                               ; 101E0  6100ff6e
    bcc.w   loc_105D4                               ; 101E4  640003ee
    tst.b   $2d(a5)                                 ; 101E8  4a2d002d
    bne.w   loc_102E6                               ; 101EC  660000f8
    btst.b  #$1, d7                                 ; 101F0  08070001
    bne.w   ax_no_vermelho_estado_29                ; 101F4  6600032a
    btst.b  #$2, d7                                 ; 101F8  08070002
    beq.b   loc_10208                               ; 101FC  670a
    btst.b  #$4, $58(a6)                            ; 101FE  082e00040058  colisao
    bne.w   loc_10402                               ; 10204  660001fc
loc_10208:
    moveq   #$20, d0                                ; 10208  7020
    move.w  d0, $42(a6)                             ; 1020A  3d400042  acel_x
    move.w  d0, $48(a6)                             ; 1020E  3d400048  acel_z
    andi.w  #$f0, d6                                ; 10212  024600f0
    bne.b   loc_10242                               ; 10216  662a
    subq.b  #$1, $25(a6)                            ; 10218  532e0025
    beq.w   loc_10176                               ; 1021C  6700ff58
    moveq   #$0, d0                                 ; 10220  7000
    move.w  d0, $44(a6)                             ; 10222  3d400044  alvo_vel_x
    move.w  d0, $4a(a6)                             ; 10226  3d40004a  alvo_vel_z
    tst.w   $40(a6)                                 ; 1022A  4a6e0040  vel_x
    bne.w   loc_1074E                               ; 1022E  6600051e
    tst.w   $46(a6)                                 ; 10232  4a6e0046  vel_z
    bne.w   loc_1074E                               ; 10236  66000516
    addq.b  #$1, $24(a6)                            ; 1023A  522e0024  duracao_do_passo
    bra.w   loc_1074E                               ; 1023E  6000050e
loc_10242:
    move.b  #$3c, $25(a6)                           ; 10242  1d7c003c0025
    move.b  d6, d0                                  ; 10248  1006
    andi.b  #$c0, d0                                ; 1024A  020000c0
    beq.b   loc_10286                               ; 1024E  6736
    move.b  d6, d0                                  ; 10250  1006
    andi.b  #$30, d0                                ; 10252  02000030
    beq.b   loc_102A8                               ; 10256  6750
    moveq   #$16, d0                                ; 10258  7016
    move.w  d0, $42(a6)                             ; 1025A  3d400042  acel_x
    move.w  d0, $48(a6)                             ; 1025E  3d400048  acel_z
    move.w  #$fef0, $44(a6)                         ; 10262  3d7cfef00044  alvo_vel_x
    move.w  #$110, $4a(a6)                          ; 10268  3d7c0110004a  alvo_vel_z
    bset.b  #$4, $c(a6)                             ; 1026E  08ee0004000c  direcao(b7)/costas(b4)
    btst.b  #$4, d6                                 ; 10274  08060004
    bne.b   loc_102B8                               ; 10278  663e
    neg.w   $4a(a6)                                 ; 1027A  446e004a  alvo_vel_z
    bclr.b  #$4, $c(a6)                             ; 1027E  08ae0004000c  direcao(b7)/costas(b4)
    bra.b   loc_102B8                               ; 10284  6032
loc_10286:
    clr.w   $44(a6)                                 ; 10286  426e0044  alvo_vel_x
    move.w  #$180, $4a(a6)                          ; 1028A  3d7c0180004a  alvo_vel_z
    bset.b  #$4, $c(a6)                             ; 10290  08ee0004000c  direcao(b7)/costas(b4)
    btst.b  #$4, d6                                 ; 10296  08060004
    bne.b   loc_102CE                               ; 1029A  6632
    neg.w   $4a(a6)                                 ; 1029C  446e004a  alvo_vel_z
    bclr.b  #$4, $c(a6)                             ; 102A0  08ae0004000c  direcao(b7)/costas(b4)
    bra.b   loc_102CE                               ; 102A6  6026
loc_102A8:
    bset.b  #$4, $c(a6)                             ; 102A8  08ee0004000c  direcao(b7)/costas(b4)
    clr.w   $4a(a6)                                 ; 102AE  426e004a  alvo_vel_z
    move.w  #$fe80, $44(a6)                         ; 102B2  3d7cfe800044  alvo_vel_x
loc_102B8:
    bset.b  #$7, $c(a6)                             ; 102B8  08ee0007000c  direcao(b7)/costas(b4)
    btst.b  #$7, d6                                 ; 102BE  08060007
    bne.b   loc_102CE                               ; 102C2  660a
    neg.w   $44(a6)                                 ; 102C4  446e0044  alvo_vel_x
    bclr.b  #$7, $c(a6)                             ; 102C8  08ae0007000c  direcao(b7)/costas(b4)
loc_102CE:
    lea.l   $10942(pc), a0                          ; 102CE  41fa0672  script_10942
    btst.b  #$4, $c(a6)                             ; 102D2  082e0004000c  direcao(b7)/costas(b4)
    bne.b   loc_102DE                               ; 102D8  6604
    lea.l   $1098c(pc), a0                          ; 102DA  41fa06b0  script_1098C
loc_102DE:
    move.l  a0, $28(a6)                             ; 102DE  2d480028  script
    bra.w   loc_1074E                               ; 102E2  6000046a
loc_102E6:
    move.b  #$2, $22(a6)                            ; 102E6  1d7c00020022  estado
    moveq   #$0, d0                                 ; 102EC  7000
    move.w  d0, $46(a6)                             ; 102EE  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 102F2  3d40004a  alvo_vel_z
    move.b  d0, $23(a6)                             ; 102F6  1d400023  passo_do_script
    move.b  #$1, $24(a6)                            ; 102FA  1d7c00010024  duracao_do_passo
    lea.l   $109d6(pc), a0                          ; 10300  41fa06d4  script_109D6
    move.l  a0, $28(a6)                             ; 10304  2d480028  script

; --------------------------------------------------------------------------------
ax_no_vermelho_estado_02:
    bsr.w   sub_10150                               ; 10308  6100fe46
    bcc.w   loc_105D4                               ; 1030C  640002c6
    btst.b  #$1, d7                                 ; 10310  08070001
    bne.w   loc_10388                               ; 10314  66000072
    btst.b  #$2, d7                                 ; 10318  08070002
    beq.b   loc_1033A                               ; 1031C  671c
    btst.b  #$4, $58(a6)                            ; 1031E  082e00040058  colisao
    beq.b   loc_1033A                               ; 10324  6714
    move.w  #$100, d0                               ; 10326  303c0100
    tst.w   $40(a6)                                 ; 1032A  4a6e0040  vel_x
    bpl.b   loc_10332                               ; 1032E  6a02
    neg.w   d0                                      ; 10330  4440
loc_10332:
    move.w  d0, $40(a6)                             ; 10332  3d400040  vel_x
    bra.w   loc_103FA                               ; 10336  600000c2
loc_1033A:
    move.b  $58(a6), d0                             ; 1033A  102e0058  colisao
    andi.w  #$c0, d0                                ; 1033E  024000c0
    bne.w   loc_10176                               ; 10342  6600fe32
    andi.w  #$f0, d6                                ; 10346  024600f0
    move.w  #$80, $42(a6)                           ; 1034A  3d7c00800042  acel_x
    cmpi.w  #$80, d6                                ; 10350  0c460080
    beq.b   loc_10378                               ; 10354  6722
    cmpi.w  #$40, d6                                ; 10356  0c460040
    beq.b   loc_10368                               ; 1035A  670c
    lea.l   $10942(pc), a0                          ; 1035C  41fa05e4  script_10942
    move.l  a0, $28(a6)                             ; 10360  2d480028  script
    bra.w   loc_101D0                               ; 10364  6000fe6a
loc_10368:
    bclr.b  #$7, $c(a6)                             ; 10368  08ae0007000c  direcao(b7)/costas(b4)
    move.w  #$400, $44(a6)                          ; 1036E  3d7c04000044  alvo_vel_x
    bra.w   loc_1074E                               ; 10374  600003d8
loc_10378:
    bset.b  #$7, $c(a6)                             ; 10378  08ee0007000c  direcao(b7)/costas(b4)
    move.w  #$fc00, $44(a6)                         ; 1037E  3d7cfc000044  alvo_vel_x
    bra.w   loc_1074E                               ; 10384  600003c8
loc_10388:
    move.b  #$3, $22(a6)                            ; 10388  1d7c00030022  estado
    move.w  #$fd00, $4c(a6)                         ; 1038E  3d7cfd00004c  vel_y
    clr.b   $23(a6)                                 ; 10394  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 10398  1d7c00010024  duracao_do_passo
    lea.l   $10b0c(pc), a0                          ; 1039E  41fa076c  script_10B0C
    move.l  a0, $28(a6)                             ; 103A2  2d480028  script
    bclr.b  #$4, $58(a6)                            ; 103A6  08ae00040058  colisao
    clr.b   $25(a6)                                 ; 103AC  422e0025

; --------------------------------------------------------------------------------
ax_no_vermelho_estado_03:
    btst.b  #$4, $58(a6)                            ; 103B0  082e00040058  colisao
    bne.b   loc_103E2                               ; 103B6  662a
    tst.b   $25(a6)                                 ; 103B8  4a2e0025
    bne.b   loc_103D6                               ; 103BC  6618
    move.b  $58(a6), d0                             ; 103BE  102e0058  colisao
    andi.w  #$c0, d0                                ; 103C2  024000c0
    bne.b   loc_103D6                               ; 103C6  660e
    moveq   #$1, d5                                 ; 103C8  7a01
    move.l  a5, -(a7)                               ; 103CA  2f0d
    moveq   #$0, d0                                 ; 103CC  7000
    movea.l (a7)+, a5                               ; 103CE  2a5f
    tst.b   d0                                      ; 103D0  4a00
    beq.w   loc_1074E                               ; 103D2  6700037a
loc_103D6:
    clr.w   $40(a6)                                 ; 103D6  426e0040  vel_x
    clr.w   $44(a6)                                 ; 103DA  426e0044  alvo_vel_x
    bra.w   loc_1074E                               ; 103DE  6000036e
loc_103E2:
    move.b  #$80, d6                                ; 103E2  1c3c0080
    moveq   #$0, d7                                 ; 103E6  7e00
    btst.b  #$7, $c(a6)                             ; 103E8  082e0007000c  direcao(b7)/costas(b4)
    bne.w   loc_101D0                               ; 103EE  6600fde0
    move.b  #$40, d6                                ; 103F2  1c3c0040
    bra.w   loc_101D0                               ; 103F6  6000fdd8
loc_103FA:
    move.b  #$5, $22(a6)                            ; 103FA  1d7c00050022  estado
    bra.b   loc_10408                               ; 10400  6006
loc_10402:
    move.b  #$4, $22(a6)                            ; 10402  1d7c00040022  estado
loc_10408:
    lea.l   $10b26(pc), a0                          ; 10408  41fa071c  script_10B26
    move.l  a0, $28(a6)                             ; 1040C  2d480028  script
    move.b  #$7, $24(a6)                            ; 10410  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 10416  7000
    move.b  d0, $23(a6)                             ; 10418  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 1041C  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 10420  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 10424  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 10428  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 1042C  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 10430  3d40004a  alvo_vel_z
    bclr.b  #$4, $58(a6)                            ; 10434  08ae00040058  colisao

; --------------------------------------------------------------------------------
ax_no_vermelho_estado_04:
    cmpi.b  #$1, $23(a6)                            ; 1043A  0c2e00010023  passo_do_script
    bcs.w   loc_1074E                               ; 10440  6500030c
    bne.b   loc_10490                               ; 10444  664a
    cmpi.b  #$1, $24(a6)                            ; 10446  0c2e00010024  duracao_do_passo
    bne.w   loc_1074E                               ; 1044C  66000300
    move.w  #$fa00, d0                              ; 10450  303cfa00
    cmpi.b  #$4, $22(a6)                            ; 10454  0c2e00040022  estado
    beq.b   loc_10460                               ; 1045A  6704
    move.w  #$f800, d0                              ; 1045C  303cf800
loc_10460:
    move.w  d0, $4c(a6)                             ; 10460  3d40004c  vel_y
    andi.w  #$c0, d6                                ; 10464  024600c0
    beq.w   loc_1074E                               ; 10468  670002e4
    move.w  #$ff00, d1                              ; 1046C  323cff00
    bset.b  #$7, $c(a6)                             ; 10470  08ee0007000c  direcao(b7)/costas(b4)
    btst.b  #$7, d6                                 ; 10476  08060007
    bne.b   loc_10484                               ; 1047A  6608
    bclr.b  #$7, $c(a6)                             ; 1047C  08ae0007000c  direcao(b7)/costas(b4)
    neg.w   d1                                      ; 10482  4441
loc_10484:
    move.w  d1, $40(a6)                             ; 10484  3d410040  vel_x
    move.w  d1, $44(a6)                             ; 10488  3d410044  alvo_vel_x
    bra.w   loc_1074E                               ; 1048C  600002c0
loc_10490:
    btst.b  #$4, $58(a6)                            ; 10490  082e00040058  colisao
    bne.b   loc_104E2                               ; 10496  664a
    move.b  #$ff, $24(a6)                           ; 10498  1d7c00ff0024  duracao_do_passo
    move.b  #$2, $23(a6)                            ; 1049E  1d7c00020023  passo_do_script
    tst.b   $4c(a6)                                 ; 104A4  4a2e004c  vel_y
    bmi.b   loc_104B0                               ; 104A8  6b06
    move.b  #$3, $23(a6)                            ; 104AA  1d7c00030023  passo_do_script
loc_104B0:
    clr.w   $44(a6)                                 ; 104B0  426e0044  alvo_vel_x
    move.w  #$10, $42(a6)                           ; 104B4  3d7c00100042  acel_x
    andi.w  #$c0, d6                                ; 104BA  024600c0
    beq.w   loc_1074E                               ; 104BE  6700028e
    move.w  #$ff00, d1                              ; 104C2  323cff00
    bset.b  #$7, $c(a6)                             ; 104C6  08ee0007000c  direcao(b7)/costas(b4)
    btst.b  #$7, d6                                 ; 104CC  08060007
    bne.b   loc_104DA                               ; 104D0  6608
    bclr.b  #$7, $c(a6)                             ; 104D2  08ae0007000c  direcao(b7)/costas(b4)
    neg.w   d1                                      ; 104D8  4441
loc_104DA:
    move.w  d1, $44(a6)                             ; 104DA  3d410044  alvo_vel_x
    bra.w   loc_1074E                               ; 104DE  6000026e
loc_104E2:
    cmpi.b  #$4, $23(a6)                            ; 104E2  0c2e00040023  passo_do_script
    beq.b   loc_10512                               ; 104E8  6728
    move.b  #$4, $22(a6)                            ; 104EA  1d7c00040022  estado
    lea.l   $10b26(pc), a0                          ; 104F0  41fa0634  script_10B26
    move.l  a0, $28(a6)                             ; 104F4  2d480028  script
    move.b  #$4, $23(a6)                            ; 104F8  1d7c00040023  passo_do_script
    move.b  #$7, $24(a6)                            ; 104FE  1d7c00070024  duracao_do_passo
    moveq   #$0, d0                                 ; 10504  7000
    move.w  d0, $40(a6)                             ; 10506  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 1050A  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 1050E  3d400044  alvo_vel_x
loc_10512:
    cmpi.b  #$1, $24(a6)                            ; 10512  0c2e00010024  duracao_do_passo
    beq.w   loc_10176                               ; 10518  6700fc5c
    bra.w   loc_1074E                               ; 1051C  60000230

; --------------------------------------------------------------------------------
ax_no_vermelho_estado_29:
    lea.l   $1085e(pc), a1                          ; 10520  43fa033c  tabela_de_alcance_dos_golpes_ax_no_vermelho
    jsr     jogador_escolhe_ataque                  ; 10524  4eb90000a98e  Jogador: testa os inimigos e escolhe o golpe conforme distancia e estado do alvo.
    lea.l   $1087a(pc), a0                          ; 1052A  41fa034e  tabela_de_golpes_ax_no_vermelho
    add.w   d3, d3                                  ; 1052E  d643
    add.w   d3, d3                                  ; 10530  d643
    movea.l (a0, d3.w), a0                          ; 10532  20703000
    jmp     (a0)                                    ; 10536  4ed0

; --------------------------------------------------------------------------------
ax_no_vermelho_golpe_0:
    move.b  #$16, $22(a6)                           ; 10538  1d7c00160022  estado
    lea.l   $10a20(pc), a0                          ; 1053E  41fa04e0  script_10A20
loc_10542:
    move.l  a0, $28(a6)                             ; 10542  2d480028  script
    move.b  #$1, $24(a6)                            ; 10546  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 1054C  7000
    move.b  d0, $23(a6)                             ; 1054E  1d400023  passo_do_script
    move.w  d0, $40(a6)                             ; 10552  3d400040  vel_x
    move.w  d0, $42(a6)                             ; 10556  3d400042  acel_x
    move.w  d0, $44(a6)                             ; 1055A  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1055E  3d400046  vel_z
    move.w  d0, $48(a6)                             ; 10562  3d400048  acel_z
    move.w  d0, $4a(a6)                             ; 10566  3d40004a  alvo_vel_z

; --------------------------------------------------------------------------------
ax_no_vermelho_estado_20:
    tst.b   $23(a6)                                 ; 1056A  4a2e0023  passo_do_script
    bne.w   loc_105AC                               ; 1056E  6600003c
    cmpi.b  #$2, $24(a6)                            ; 10572  0c2e00020024  duracao_do_passo
    bcs.w   loc_1074E                               ; 10578  650001d4
    beq.w   loc_10176                               ; 1057C  6700fbf8
    bsr.w   sub_10150                               ; 10580  6100fbce
    bcc.w   loc_105D4                               ; 10584  6400004e
    btst.b  #$1, d7                                 ; 10588  08070001
    bne.w   ax_no_vermelho_estado_29                ; 1058C  6600ff92
    btst.b  #$2, d7                                 ; 10590  08070002
    beq.b   loc_105A0                               ; 10594  670a
    btst.b  #$4, $58(a6)                            ; 10596  082e00040058  colisao
    bne.w   loc_10402                               ; 1059C  6600fe64
loc_105A0:
    andi.w  #$f0, d6                                ; 105A0  024600f0
    bne.w   loc_101D0                               ; 105A4  6600fc2a
    bra.w   loc_1074E                               ; 105A8  600001a4
loc_105AC:
    cmpi.b  #$3, $23(a6)                            ; 105AC  0c2e00030023  passo_do_script
    bne.w   loc_1074E                               ; 105B2  6600019a
    cmpi.b  #$1, $24(a6)                            ; 105B6  0c2e00010024  duracao_do_passo
    bne.w   loc_1074E                               ; 105BC  66000190
    jsr     sub_32058                               ; 105C0  4eb900032058
    bcc.w   loc_1074E                               ; 105C6  64000186
    move.b  #$5, $23(a6)                            ; 105CA  1d7c00050023  passo_do_script
    bra.w   loc_1074E                               ; 105D0  6000017c
loc_105D4:
    move.b  #$1, $ec9f.w                            ; 105D4  11fc0001ec9f  magia_em_curso
    move.b  $ed09.w, $eca1.w                        ; 105DA  11f8ed09eca1
    move.b  #$1f, $22(a6)                           ; 105E0  1d7c001f0022  estado
    lea.l   $108de(pc), a0                          ; 105E6  41fa02f6  script_108DE
    bra.w   loc_10542                               ; 105EA  6000ff56

; --------------------------------------------------------------------------------
ax_no_vermelho_estado_31:
    tst.b   $ec9f.w                                 ; 105EE  4a38ec9f  magia_em_curso
    bne.w   loc_1074E                               ; 105F2  6600015a
    clr.b   $30(a5)                                 ; 105F6  422d0030
    bra.w   loc_10176                               ; 105FA  6000fb7a

; --------------------------------------------------------------------------------
sub_105FE:
    move.b  #$b, $22(a6)                            ; 105FE  1d7c000b0022  estado
    lea.l   $10bd4(pc), a0                          ; 10604  41fa05ce  script_10BD4
    move.b  #$ff, $79(a6)                           ; 10608  1d7c00ff0079  golpe_recebido
    clr.b   $7a(a6)                                 ; 1060E  422e007a
    bra.b   loc_10638                               ; 10612  6024

; --------------------------------------------------------------------------------
ax_no_vermelho_reacao_00:
    moveq   #$95, d0                                ; 10614  7095
    jsr     toca_som                                ; 10616  4eb900003616  Poe o comando D0 na fila $EC40.
    jsr     sub_3185C                               ; 1061C  4eb90003185c
    jmp     sub_0D34A                               ; 10622  4ef90000d34a

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_10628:
    move.b  #$6, $22(a6)                            ; 10628  1d7c00060022  estado
    lea.l   $10b80(pc), a0                          ; 1062E  41fa0550  script_10B80
    move.b  #$ff, $79(a6)                           ; 10632  1d7c00ff0079  golpe_recebido
loc_10638:
    move.b  $79(a6), $7b(a6)                        ; 10638  1d6e0079007b  golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                 ; 1063E  422e0079  golpe_recebido
    move.l  a0, $28(a6)                             ; 10642  2d480028  script
    clr.b   $23(a6)                                 ; 10646  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 1064A  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 10650  7000
    move.w  d0, $40(a6)                             ; 10652  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 10656  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 1065A  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 1065E  3d40004a  alvo_vel_z
    move.b  $7a(a6), d0                             ; 10662  102e007a
    jmp     desconta_energia                        ; 10666  4ef90000c726

; --------------------------------------------------------------------------------
ax_no_vermelho_estado_06:
    tst.b   $23(a6)                                 ; 1066C  4a2e0023  passo_do_script
    bne.w   loc_1074E                               ; 10670  660000dc
    cmpi.b  #$2, $24(a6)                            ; 10674  0c2e00020024  duracao_do_passo
    bne.w   loc_1074E                               ; 1067A  660000d2
    clr.b   $7b(a6)                                 ; 1067E  422e007b  vulnerabilidade
    bra.w   loc_10176                               ; 10682  6000faf2

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_10686:
    tst.b   $70(a6)                                 ; 10686  4a2e0070  energia
    beq.w   sub_106DE                               ; 1068A  67000052
    move.b  #$ff, $7b(a6)                           ; 1068E  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 10694  422e0079  golpe_recebido
    move.b  #$12, $22(a6)                           ; 10698  1d7c00120022  estado
    lea.l   $10c1e(pc), a0                          ; 1069E  41fa057e  script_10C1E
    move.l  a0, $28(a6)                             ; 106A2  2d480028  script
    clr.b   $23(a6)                                 ; 106A6  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 106AA  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 106B0  7000
    move.w  d0, $40(a6)                             ; 106B2  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 106B6  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 106BA  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 106BE  3d40004a  alvo_vel_z
    rts                                             ; 106C2  4e75

; --------------------------------------------------------------------------------
ax_no_vermelho_estado_18:
    tst.b   $23(a6)                                 ; 106C4  4a2e0023  passo_do_script
    bne.w   loc_1074E                               ; 106C8  66000084
    cmpi.b  #$2, $24(a6)                            ; 106CC  0c2e00020024  duracao_do_passo
    bne.w   loc_1074E                               ; 106D2  6600007a
    clr.b   $7b(a6)                                 ; 106D6  422e007b  vulnerabilidade
    bra.w   loc_10176                               ; 106DA  6000fa9a

; --------------------------------------------------------------------------------
sub_106DE:
    jsr     sub_0A824                               ; 106DE  4eb90000a824
    clr.b   $70(a6)                                 ; 106E4  422e0070  energia
    move.b  #$ff, $7b(a6)                           ; 106E8  1d7c00ff007b  vulnerabilidade
    clr.b   $79(a6)                                 ; 106EE  422e0079  golpe_recebido
    move.b  #$13, $22(a6)                           ; 106F2  1d7c00130022  estado
    lea.l   $10c1e(pc), a0                          ; 106F8  41fa0524  script_10C1E
    move.l  a0, $28(a6)                             ; 106FC  2d480028  script
    clr.b   $23(a6)                                 ; 10700  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 10704  1d7c00010024  duracao_do_passo
    moveq   #$0, d0                                 ; 1070A  7000
    move.w  d0, $40(a6)                             ; 1070C  3d400040  vel_x
    move.w  d0, $44(a6)                             ; 10710  3d400044  alvo_vel_x
    move.w  d0, $46(a6)                             ; 10714  3d400046  vel_z
    move.w  d0, $4a(a6)                             ; 10718  3d40004a  alvo_vel_z
    rts                                             ; 1071C  4e75

; --------------------------------------------------------------------------------
ax_no_vermelho_estado_19:
    tst.b   $23(a6)                                 ; 1071E  4a2e0023  passo_do_script
    bne.w   loc_1074E                               ; 10722  6600002a
    cmpi.b  #$2, $24(a6)                            ; 10726  0c2e00020024  duracao_do_passo
    bne.w   loc_1074E                               ; 1072C  66000020
    jsr     libera_paleta                           ; 10730  4eb90000400e  Libera a linha de paleta do objeto.
    clr.b   $7b(a6)                                 ; 10736  422e007b  vulnerabilidade
    movea.w $1c(a5), a0                             ; 1073A  306d001c
    bset.b  #$5, (a0)                               ; 1073E  08d00005
    jsr     oculta_sprite                           ; 10742  4eb900004400  Marca o registro de sprite como escondido.
    clr.w   $0(a6)                                  ; 10748  426e0000  flags
    rts                                             ; 1074C  4e75
loc_1074E:
    jsr     acelera_x                               ; 1074E  4eb9000045c4  Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z                               ; 10754  4eb9000045d8  Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade                               ; 1075A  4eb900004626  Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao                         ; 10760  4eb90000458e  Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     sub_0AF7A                               ; 10766  4eb90000af7a
    jsr     colisao_cenario                         ; 1076C  4eb90000c42c  Compara com o mapa de alturas.
    jsr     script_com_caixa_salvando               ; 10772  4eb90000bd54  Salva a posicao base e cai em $BD66.
    jsr     aplica_golpe                            ; 10778  4eb90000ad26  Colisao golpe contra corpo; escreve +$79 no alvo.
    tst.b   d0                                      ; 1077E  4a00
    beq.b   loc_10790                               ; 10780  670e
    cmpi.b  #$3, $22(a6)                            ; 10782  0c2e00030022  estado
    bne.b   loc_10790                               ; 10788  6606
    move.b  #$1, $25(a6)                            ; 1078A  1d7c00010025
loc_10790:
    jmp     desenha_base_centro                     ; 10790  4ef9000041fa
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 10796
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 107A6

tabela_de_estados_ax_no_vermelho:            ; 107AE
    dc.l    ax_no_vermelho_estado_00                    ; [00] $101A4
    dc.l    ax_no_vermelho_estado_01                    ; [01] $101E0
    dc.l    ax_no_vermelho_estado_02                    ; [02] $10308
    dc.l    ax_no_vermelho_estado_03                    ; [03] $103B0
    dc.l    ax_no_vermelho_estado_04                    ; [04] $1043A
    dc.l    ax_no_vermelho_estado_04                    ; [05] $1043A
    dc.l    ax_no_vermelho_estado_06                    ; [06] $1066C
    dc.l    ax_no_vermelho_estado_06                    ; [07] $1066C
    dc.l    ax_no_vermelho_estado_06                    ; [08] $1066C
    dc.l    ax_no_vermelho_estado_06                    ; [09] $1066C
    dc.l    ax_no_vermelho_estado_06                    ; [10] $1066C
    dc.l    ax_no_vermelho_estado_06                    ; [11] $1066C
    dc.l    ax_no_vermelho_estado_06                    ; [12] $1066C
    dc.l    ax_no_vermelho_estado_06                    ; [13] $1066C
    dc.l    ax_no_vermelho_estado_06                    ; [14] $1066C
    dc.l    ax_no_vermelho_estado_06                    ; [15] $1066C
    dc.l    ax_no_vermelho_estado_06                    ; [16] $1066C
    dc.l    ax_no_vermelho_estado_06                    ; [17] $1066C
    dc.l    ax_no_vermelho_estado_18                    ; [18] $106C4
    dc.l    ax_no_vermelho_estado_19                    ; [19] $1071E
    dc.l    ax_no_vermelho_estado_20                    ; [20] $1056A
    dc.l    ax_no_vermelho_estado_20                    ; [21] $1056A
    dc.l    ax_no_vermelho_estado_20                    ; [22] $1056A
    dc.l    ax_no_vermelho_estado_20                    ; [23] $1056A
    dc.l    ax_no_vermelho_estado_20                    ; [24] $1056A
    dc.l    ax_no_vermelho_estado_20                    ; [25] $1056A
    dc.l    ax_no_vermelho_estado_20                    ; [26] $1056A
    dc.l    ax_no_vermelho_estado_20                    ; [27] $1056A
    dc.l    ax_no_vermelho_estado_20                    ; [28] $1056A
    dc.l    ax_no_vermelho_estado_29                    ; [29] $10520
    dc.l    ax_no_vermelho_estado_29                    ; [30] $10520
    dc.l    ax_no_vermelho_estado_31                    ; [31] $105EE

tabela_de_reacoes_ax_no_vermelho:            ; 1082E
    dc.l    ax_no_vermelho_reacao_00                    ; [00] $10614
    dc.l    ax_no_vermelho_reacao_00                    ; [01] $10614
    dc.l    ax_no_vermelho_reacao_00                    ; [02] $10614
    dc.l    ax_no_vermelho_reacao_00                    ; [03] $10614
    dc.l    ax_no_vermelho_reacao_00                    ; [04] $10614
    dc.l    ax_no_vermelho_reacao_00                    ; [05] $10614
    dc.l    ax_no_vermelho_reacao_00                    ; [06] $10614
    dc.l    ax_no_vermelho_reacao_00                    ; [07] $10614
    dc.l    ax_no_vermelho_reacao_00                    ; [08] $10614
    dc.l    ax_no_vermelho_reacao_00                    ; [09] $10614
    dc.l    ax_no_vermelho_reacao_00                    ; [10] $10614
    dc.l    ax_no_vermelho_reacao_00                    ; [11] $10614
tabela_de_alcance_dos_golpes_ax_no_vermelho:            ; 1085E
    dc.l    script_10A20                                ; [00] $10A20
    dc.l    script_10A20                                ; [01] $10A20
    dc.l    script_10A20                                ; [02] $10A20
    dc.l    script_10A20                                ; [03] $10A20
    dc.l    script_10A20                                ; [04] $10A20
    dc.l    script_10A20                                ; [05] $10A20
    dc.l    script_10A20                                ; [06] $10A20
tabela_de_golpes_ax_no_vermelho:            ; 1087A
    dc.l    ax_no_vermelho_golpe_0                      ; [00] $10538
    dc.l    ax_no_vermelho_golpe_0                      ; [01] $10538
    dc.l    ax_no_vermelho_golpe_0                      ; [02] $10538
    dc.l    ax_no_vermelho_golpe_0                      ; [03] $10538
    dc.l    ax_no_vermelho_golpe_0                      ; [04] $10538
    dc.l    ax_no_vermelho_golpe_0                      ; [05] $10538
    dc.l    ax_no_vermelho_golpe_0                      ; [06] $10538
    dc.w    $0000,$0000,$0100,$0000,$FF00,$0000,$0000,$0000; 10896
    dc.w    $0000,$FF00,$00B5,$FF4B,$FF4B,$FF4B,$0000,$0000; 108A6
    dc.w    $0000,$0100,$00B5,$00B5,$FF4B,$00B5,$0000,$0000; 108B6
    dc.w    $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000; 108C6
    dc.w    $0000,$00FF,$0000,$0000                     ; 108D6

script_108DE:                    ; 108DE  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur 255  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    ; dur   6  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    ; dur 255  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    ; dur 255  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    dc.b    $FF,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.b    $06,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.b    $FF,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.b    $FF,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.w    $843B,$F400,$843A,$F600,$843B,$F400,$843B,$F400; 10910
    dc.w    $0000,$00FF,$0000,$0000                     ; 10920

script_10928:                    ; 10928  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur   6  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    dc.b    $06,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.w    $811B,$0EEE,$0000,$00FF,$0000,$0000         ; 10936

script_10942:                    ; 10942  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx   10  dy   11  quadro  613   caixa [-22, 2, -71, -11]
    ; dur   6  flags 1  dx    9  dy   12  quadro  614   caixa [-21, 3, -72, -12]
    ; dur   6  flags 1  dx    6  dy    2  quadro  615   caixa [-18, 6, -62, -2]
    ; dur   6  flags 1  dx    7  dy    3  quadro  616   caixa [-19, 5, -63, -3]
    dc.b    $06,$01,$00,$0A,$00,$0B,$EA,$02,$B9,$F5,$02,$65
    dc.b    $06,$01,$00,$09,$00,$0C,$EB,$03,$B8,$F4,$02,$66
    dc.b    $06,$01,$00,$06,$00,$02,$EE,$06,$C2,$FE,$02,$67
    dc.b    $06,$01,$00,$07,$00,$03,$ED,$05,$C1,$FD,$02,$68
    dc.w    $8116,$FAE8,$8116,$FBE8,$8116,$FEF1,$8116,$FDF1; 10974
    dc.w    $0000,$00FF,$0000,$0000                     ; 10984

script_1098C:                    ; 1098C  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   6  flags 1  dx   -5  dy    0  quadro  617   caixa [-7, 17, -60, 0]
    ; dur   6  flags 1  dx   -6  dy    5  quadro  618   caixa [-6, 18, -65, -5]
    ; dur   6  flags 1  dx    4  dy    3  quadro  619   caixa [-16, 8, -63, -3]
    ; dur   6  flags 1  dx   -4  dy    3  quadro  620   caixa [-8, 16, -63, -3]
    dc.b    $06,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$69
    dc.b    $06,$01,$FF,$FA,$00,$05,$FA,$12,$BF,$FB,$02,$6A
    dc.b    $06,$01,$00,$04,$00,$03,$F0,$08,$C1,$FD,$02,$6B
    dc.b    $06,$01,$FF,$FC,$00,$03,$F8,$10,$C1,$FD,$02,$6C
    dc.w    $8117,$0EF0,$8117,$0FEC,$8117,$05ED,$8117,$0DEE; 109BE
    dc.w    $0000,$00FF,$0000,$0000                     ; 109CE

script_109D6:                    ; 109D6  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur   4  flags 1  dx    2  dy    0  quadro  621   caixa [-14, 10, -60, 0]
    ; dur   4  flags 1  dx   -5  dy    0  quadro  622   caixa [-7, 17, -60, 0]
    ; dur   4  flags 1  dx   -2  dy   -2  quadro  623   caixa [-10, 14, -58, 2]
    ; dur   4  flags 1  dx   -5  dy   -2  quadro  624   caixa [-7, 17, -58, 2]
    dc.b    $04,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$6D
    dc.b    $04,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$6E
    dc.b    $04,$01,$FF,$FE,$FF,$FE,$F6,$0E,$C6,$02,$02,$6F
    dc.b    $04,$01,$FF,$FB,$FF,$FE,$F9,$11,$C6,$02,$02,$70
    dc.w    $8118,$07EC,$8118,$0EEA,$8118,$0BEE,$8118,$0EEC; 10A08
    dc.w    $0000,$00FF,$0000,$0000                     ; 10A18

script_10A20:                    ; 10A20  script de 12 bytes por passo, 7 passos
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
    dc.w    $811B,$0EEE,$811B,$0EEE,$811B,$08EF,$811B,$04F0; 10A76
    dc.w    $811B,$FFF0,$811B,$04F0,$811B,$08EF         ; 10A86

script_10A92:                    ; 10A92  script de 12 bytes por passo, 7 passos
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
    dc.w    $811B,$0FF8,$811C,$12F3,$011C,$03F3,$811D,$F2F8; 10AE8
    dc.w    $011B,$E5F8,$011B,$E5F8,$011B,$F1F8,$0504,$0000; 10AF8
    dc.w    $0034,$D0F0                                 ; 10B08

script_10B0C:                    ; 10B0C  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur 255  flags 1  dx    0  dy   -4  quadro  636   caixa [-12, 12, -56, 4]
    dc.b    $FF,$01,$00,$00,$FF,$FC,$F4,$0C,$C8,$04,$02,$7C
    dc.w    $811A,$09F0,$0000,$00FF,$0000,$0000         ; 10B1A

script_10B26:                    ; 10B26  script de 12 bytes por passo, 5 passos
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
    dc.w    $8119,$F5E8,$8119,$F5E8,$8119,$F5E8,$8119,$FFE6; 10B64
    dc.w    $8119,$F5E8,$0000,$00FF,$0000,$0000         ; 10B74

script_10B80:                    ; 10B80  script de 12 bytes por passo, 6 passos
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
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 10BCA

script_10BD4:                    ; 10BD4  script de 12 bytes por passo, 4 passos
    dc.w    4
    ; dur  10  flags 1  dx   -6  dy    0  quadro  625   caixa [-6, 18, -60, 0]
    ; dur   8  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    ; dur   8  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    ; dur   8  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    dc.b    $0A,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.w    $811B,$0EEE,$811E,$F800,$811F,$0000,$8120,$0000; 10C06
    dc.w    $0000,$00FF,$0000,$0000                     ; 10C16

script_10C1E:                    ; 10C1E  script de 12 bytes por passo, 1 passos
    dc.w    1
    ; dur   8  flags 1  dx    5  dy    0  quadro  637   caixa [-5, -5, 40, 40]
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D
    dc.w    $FFFF,$4E71,$4E71                           ; 10C2C

; --------------------------------------------------------------------------------
sub_10C32:
    move.b  #$14, $b(a6)                            ; 10C32  1d7c0014000b  paleta
    clr.b   $1(a6)                                  ; 10C38  422e0001
    lea.l   $10ce4(pc), a0                          ; 10C3C  41fa00a6  tyris_flare
    move.l  a0, $2(a6)                              ; 10C40  2d480002  manipulador
    move.b  #$0, $71(a6)                            ; 10C44  1d7c00000071
    move.w  #$f808, $52(a6)                         ; 10C4A  3d7cf8080052
    move.b  #$7f, $73(a6)                           ; 10C50  1d7c007f0073  golpes_que_da
    move.b  #$7f, $72(a6)                           ; 10C56  1d7c007f0072  golpes_que_recebe
    bsr.w   tyris_reacao_04                         ; 10C5C  610007bc
    jsr     aloca_paleta                            ; 10C60  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    bsr.b   tyris_flare                             ; 10C66  617c
    move.l  a6, -(a7)                               ; 10C68  2f0e
    lea.l   $80(a6), a6                             ; 10C6A  4dee0080  objeto_acoplado
    jsr     libera_paleta                           ; 10C6E  4eb90000400e  Libera a linha de paleta do objeto.
    movea.l (a7)+, a6                               ; 10C74  2c5f
    moveq   #$16, d0                                ; 10C76  7016
    jmp     cria_arma                               ; 10C78  4ef90000aeb0
