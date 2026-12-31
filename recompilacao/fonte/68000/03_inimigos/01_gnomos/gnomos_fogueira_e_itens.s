* Golden Axe (Sega System 16B): Gnomos ladroes, fogueira do acampamento, frascos e comida
* $17B88 a $18B27

cria_objeto_17B88:
    subq.w  #$1,$ed5a.w                                 ; 17B88 inimigos_vivos
    move.b  #$6c,$b(a6)                                 ; 17B8C paleta
    move.w  #$8000,$0.w(a6)                             ; 17B92 flags
    lea.l   fogueira(pc),a0                             ; 17B98 fogueira
    move.l  a0,$2(a6)                                   ; 17B9C manipulador
    lea.l   script_18AA6(pc),a0                         ; 17BA0 script_18AA6
    move.l  a0,$28(a6)                                  ; 17BA4 script
    move.w  #$f808,$52(a6)                              ; 17BA8
    subq.w  #$4,$14(a6)                                 ; 17BAE z
    move.b  #$1,$24(a6)                                 ; 17BB2 duracao_do_passo
    move.b  #$ff,$71(a6)                                ; 17BB8
    move.b  #$ff,$7b(a6)                                ; 17BBE vulnerabilidade
    move.b  #$0,$73(a6)                                 ; 17BC4 golpes_que_da
    move.b  #$20,$72(a6)                                ; 17BCA golpes_que_recebe
    jsr     sub_0C0DA.l                                 ; 17BD0
    move.w  d6,$14(a6)                                  ; 17BD6 z
    jsr     sub_0C174.l                                 ; 17BDA
    jmp     aloca_paleta.l                              ; 17BE0

* Manipulador de objeto.
fogueira:
    jsr     restaura_posicao.l                          ; 17BE6 Volta a posicao base antes do deslocamento do script.
    jsr     script_com_caixa_salvando.l                 ; 17BEC Salva a posicao base e cai em $BD66.
    jmp     desenha_base_centro.l                       ; 17BF2

sub_17BF8:
    bsr.w   sub_17E78                                   ; 17BF8
    move.b  d6,$22(a5)                                  ; 17BFC
    move.w  #$8000,$0.w(a5)                             ; 17C00
    lea.l   frasco_no_bonus(pc),a0                      ; 17C06 frasco_no_bonus
    move.l  a0,$2(a5)                                   ; 17C0A
    lea.l   script_1870A(pc),a0                         ; 17C0E script_1870A
    move.b  #$4a,$b(a5)                                 ; 17C12
    move.l  a0,$28(a5)                                  ; 17C18
    move.w  $2c(a4),$2c(a5)                             ; 17C1C
    add.w   d7,$2c(a5)                                  ; 17C22
    move.w  $30(a4),d0                                  ; 17C26
    addq.w  #$4,d0                                      ; 17C2A
    move.w  d0,$30(a5)                                  ; 17C2C
    move.w  $34(a4),$34(a5)                             ; 17C30
    clr.w   $26(a5)                                     ; 17C36
    move.w  a6,$38(a5)                                  ; 17C3A
    move.l  a6,-(a7)                                    ; 17C3E
    movea.l a5,a6                                       ; 17C40
    jsr     aloca_paleta.l                              ; 17C42 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    movea.l (a7)+,a6                                    ; 17C48
    lea.l   $80(a5),a5                                  ; 17C4A
    rts                                                 ; 17C4E

* Manipulador de objeto.
frasco_no_bonus:
    jsr     restaura_posicao.l                          ; 17C50 Volta a posicao base antes do deslocamento do script.
    movea.w $38(a6),a5                                  ; 17C56 registro_de_ia
    move.b  #$f0,d0                                     ; 17C5A
    tst.b   $22(a6)                                     ; 17C5E estado
    beq.b   loc_17C68                                   ; 17C62
    move.b  #$ff,d0                                     ; 17C64
loc_17C68:
    cmp.b   $3f(a5),d0                                  ; 17C68
    beq.w   loc_17EC6                                   ; 17C6C
    jsr     script_com_caixa_salvando.l                 ; 17C70 Salva a posicao base e cai em $BD66.
    jmp     desenha_base_centro.l                       ; 17C76

cria_objeto_17C7C:
    move.b  #$0,$65(a6)                                 ; 17C7C
    move.b  #$3d,$b(a6)                                 ; 17C82 paleta
    bsr.w   sub_17D30                                   ; 17C88
    move.b  #$0,$3f(a6)                                 ; 17C8C variante
    lea.l   $dc00.w,a5                                  ; 17C92
    cmpi.b  #$1,$ec28.w                                 ; 17C96
    bne.b   loc_17CCA                                   ; 17C9C
    tst.b   $e030.w                                     ; 17C9E nivel_da_magia
    beq.b   loc_17CCA                                   ; 17CA2
    lea.l   $c000.w,a4                                  ; 17CA4 objetos
    moveq   #$0,d6                                      ; 17CA8
    moveq   #-$1c,d7                                    ; 17CAA
    cmpi.b  #$2,$e030.w                                 ; 17CAC nivel_da_magia
    bcc.b   loc_17CB6                                   ; 17CB2
    moveq   #-$16,d7                                    ; 17CB4
loc_17CB6:
    bsr.w   sub_17BF8                                   ; 17CB6
    cmpi.b  #$2,$e030.w                                 ; 17CBA nivel_da_magia
    bcs.b   loc_17CCA                                   ; 17CC0
    moveq   #$0,d6                                      ; 17CC2
    moveq   #-$10,d7                                    ; 17CC4
    bsr.w   sub_17BF8                                   ; 17CC6
loc_17CCA:
    cmpi.b  #$1,$ec29.w                                 ; 17CCA
    bne.b   loc_17CFE                                   ; 17CD0
    tst.b   $e0b0.w                                     ; 17CD2
    beq.b   loc_17CFE                                   ; 17CD6
    lea.l   $c200.w,a4                                  ; 17CD8 objeto_jogador2
    moveq   #$1,d6                                      ; 17CDC
    moveq   #-$1a,d7                                    ; 17CDE
    cmpi.b  #$2,$e0b0.w                                 ; 17CE0
    bcc.b   loc_17CEA                                   ; 17CE6
    moveq   #-$14,d7                                    ; 17CE8
loc_17CEA:
    bsr.w   sub_17BF8                                   ; 17CEA
    cmpi.b  #$2,$e0b0.w                                 ; 17CEE
    bcs.b   loc_17CFE                                   ; 17CF4
    moveq   #$1,d6                                      ; 17CF6
    moveq   #-$e,d7                                     ; 17CF8
    bsr.w   sub_17BF8                                   ; 17CFA
loc_17CFE:
    rts                                                 ; 17CFE

cria_objeto_17D00:
    move.b  #$1,$65(a6)                                 ; 17D00
    move.b  #$3c,$b(a6)                                 ; 17D06 paleta
    bra.b   sub_17D30                                   ; 17D0C

cria_objeto_17D0E:
    move.b  #$0,$65(a6)                                 ; 17D0E
    move.b  #$3d,$b(a6)                                 ; 17D14 paleta
    bsr.b   sub_17D30                                   ; 17D1A
    move.b  #$1,$3c(a6)                                 ; 17D1C
    rts                                                 ; 17D22

cria_objeto_17D24:
    move.b  #$0,$65(a6)                                 ; 17D24
    move.b  #$3d,$b(a6)                                 ; 17D2A paleta

sub_17D30:
    clr.b   $3c(a6)                                     ; 17D30
    move.w  #$8019,$0.w(a6)                             ; 17D34 flags
    move.w  $74(a6),d0                                  ; 17D3A parametro_de_aparicao
    move.w  d0,d1                                       ; 17D3E
    andi.w  #$f000,d0                                   ; 17D40
    rol.w   #$4,d0                                      ; 17D44
    move.b  d0,$70(a6)                                  ; 17D46 energia
    andi.w  #$fff,d1                                    ; 17D4A
    move.w  d1,$26(a6)                                  ; 17D4E temporizador
    move.b  #$ff,$3f(a6)                                ; 17D52 variante
    lea.l   gnomo(pc),a0                                ; 17D58 gnomo
    move.l  a0,$2(a6)                                   ; 17D5C manipulador
    lea.l   script_1873A(pc),a0                         ; 17D60 script_1873A
    move.l  a0,$28(a6)                                  ; 17D64 script
    move.w  #$f808,$52(a6)                              ; 17D68
    move.b  #$1,$24(a6)                                 ; 17D6E duracao_do_passo
    move.b  #$ff,$71(a6)                                ; 17D74
    move.b  #$2,$7b(a6)                                 ; 17D7A vulnerabilidade
    move.b  #$0,$73(a6)                                 ; 17D80 golpes_que_da
    move.b  #$20,$72(a6)                                ; 17D86 golpes_que_recebe
    jsr     sub_0C174.l                                 ; 17D8C
    jsr     aloca_paleta.l                              ; 17D92 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    moveq   #$43,d0                                     ; 17D98
    jmp     toca_som.l                                  ; 17D9A

sub_17DA0:
    lea.l   $dc00.w,a5                                  ; 17DA0
    move.w  #$7,d0                                      ; 17DA4
loc_17DA8:
    tst.b   $0.w(a5)                                    ; 17DA8
    beq.b   loc_17DBC                                   ; 17DAC
    lea.l   $80(a5),a5                                  ; 17DAE
    dbra    d0,loc_17DA8                                ; 17DB2
    move.w  #$0,ccr                                     ; 17DB6
    rts                                                 ; 17DBA
loc_17DBC:
    bsr.w   sub_17E78                                   ; 17DBC
    move.w  #$8000,$0.w(a5)                             ; 17DC0
    lea.l   frasco_ou_comida(pc),a0                     ; 17DC6 frasco_ou_comida
    move.l  a0,$2(a5)                                   ; 17DCA
    lea.l   script_1870A(pc),a0                         ; 17DCE script_1870A
    move.b  #$4a,$b(a5)                                 ; 17DD2
    clr.b   $65(a5)                                     ; 17DD8
    tst.b   $65(a6)                                     ; 17DDC
    beq.b   loc_17DF2                                   ; 17DE0
    lea.l   script_18722(pc),a0                         ; 17DE2 script_18722
    move.b  #$7f,$b(a5)                                 ; 17DE6
    move.b  #$1,$65(a5)                                 ; 17DEC
loc_17DF2:
    move.l  a0,$28(a5)                                  ; 17DF2
    move.w  $10(a6),$2c(a5)                             ; 17DF6 x
    move.w  $14(a6),$30(a5)                             ; 17DFC z
    move.w  $18(a6),d0                                  ; 17E02 y
    subi.w  #$30,d0                                     ; 17E06
    move.w  d0,$34(a5)                                  ; 17E0A
    clr.w   $26(a5)                                     ; 17E0E
    move.w  #$fc04,$52(a5)                              ; 17E12
    move.w  #$ff80,d0                                   ; 17E18
    btst.b  #$7,$c(a6)                                  ; 17E1C direcao(b7)/costas(b4)
    bne.b   loc_17E26                                   ; 17E22
    neg.w   d0                                          ; 17E24
loc_17E26:
    move.w  d0,$40(a5)                                  ; 17E26
    move.w  d0,$44(a5)                                  ; 17E2A
    move.w  #$40,$46(a5)                                ; 17E2E
    move.w  #$20,$4a(a5)                                ; 17E34
    move.w  #$80,$42(a5)                                ; 17E3A
    move.w  #$80,$48(a5)                                ; 17E40
    move.w  #$fa00,$4c(a5)                              ; 17E46
    move.w  #$f800,$74(a5)                              ; 17E4C
    bset.b  #$3,$0.w(a5)                                ; 17E52
    move.b  #$5,$25(a5)                                 ; 17E58
    move.l  a6,-(a7)                                    ; 17E5E
    movea.l a5,a6                                       ; 17E60
    jsr     aloca_paleta.l                              ; 17E62 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    moveq   #-$5d,d0                                    ; 17E68
    jsr     toca_som.l                                  ; 17E6A Poe o comando D0 na fila $EC40.
    movea.l (a7)+,a6                                    ; 17E70
    move.w  #$1,ccr                                     ; 17E72
    rts                                                 ; 17E76

sub_17E78:
    movea.l a5,a0                                       ; 17E78
    move.w  #$1f,d0                                     ; 17E7A
    moveq   #$0,d1                                      ; 17E7E
    move.b  $8(a5),d2                                   ; 17E80
loc_17E84:
    move.l  d1,(a0)+                                    ; 17E84
    dbra    d0,loc_17E84                                ; 17E86
    move.b  d2,$8(a5)                                   ; 17E8A
    move.b  #$2,$9(a5)                                  ; 17E8E
    move.b  #$1,$d(a5)                                  ; 17E94
    rts                                                 ; 17E9A

* Manipulador de objeto.
frasco_ou_comida:
    jsr     restaura_posicao.l                          ; 17E9C Volta a posicao base antes do deslocamento do script.
    tst.w   $4c(a6)                                     ; 17EA2 vel_y
    bmi.b   loc_17EAE                                   ; 17EA6
    move.w  #$1,$26(a6)                                 ; 17EA8 temporizador
loc_17EAE:
    bclr.b  #$7,$d(a6)                                  ; 17EAE
    btst.b  #$3,$0.w(a6)                                ; 17EB4 flags
    bne.b   loc_17EDA                                   ; 17EBA
    move.w  $ed32.w,d0                                  ; 17EBC camera_x
    cmp.w   $10(a6),d0                                  ; 17EC0 x
    bcs.b   loc_17EDA                                   ; 17EC4
loc_17EC6:
    clr.b   $7b(a6)                                     ; 17EC6 vulnerabilidade
    clr.w   $0.w(a6)                                    ; 17ECA flags
    jsr     libera_paleta.l                             ; 17ECE Libera a linha de paleta do objeto.
    jmp     oculta_sprite.l                             ; 17ED4
loc_17EDA:
    btst.b  #$4,$58(a6)                                 ; 17EDA colisao
    beq.b   loc_17F18                                   ; 17EE0
    tst.b   $25(a6)                                     ; 17EE2
    beq.b   loc_17F18                                   ; 17EE6
    move.w  $74(a6),d0                                  ; 17EE8 parametro_de_aparicao
    asr.w   #$1,d0                                      ; 17EEC
    move.w  d0,$4c(a6)                                  ; 17EEE vel_y
    move.w  d0,$74(a6)                                  ; 17EF2 parametro_de_aparicao
    bclr.b  #$4,$58(a6)                                 ; 17EF6 colisao
    subq.b  #$1,$25(a6)                                 ; 17EFC
    bne.b   loc_17F18                                   ; 17F00
    moveq   #$0,d0                                      ; 17F02
    move.w  d0,$40(a6)                                  ; 17F04 vel_x
    move.w  d0,$44(a6)                                  ; 17F08 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 17F0C vel_z
    move.w  d0,$4a(a6)                                  ; 17F10 alvo_vel_z
    move.w  d0,$4c(a6)                                  ; 17F14 vel_y
loc_17F18:
    tst.w   $26(a6)                                     ; 17F18 temporizador
    beq.b   loc_17F62                                   ; 17F1C
    btst.b  #$0,$ec28.w                                 ; 17F1E
    beq.b   loc_17F40                                   ; 17F24
    lea.l   $c000.w,a0                                  ; 17F26 objetos
    tst.b   $7b(a0)                                     ; 17F2A
    bmi.b   loc_17F40                                   ; 17F2E
    bsr.b   sub_17F8C                                   ; 17F30
    bcc.b   loc_17F40                                   ; 17F32
    moveq   #-$5c,d0                                    ; 17F34
    jsr     toca_som.l                                  ; 17F36 Poe o comando D0 na fila $EC40.
    bra.w   loc_17EC6                                   ; 17F3C
loc_17F40:
    btst.b  #$0,$ec29.w                                 ; 17F40
    beq.b   loc_17F62                                   ; 17F46
    lea.l   $c200.w,a0                                  ; 17F48 objeto_jogador2
    tst.b   $7b(a0)                                     ; 17F4C
    bmi.b   loc_17F62                                   ; 17F50
    bsr.b   sub_17F8C                                   ; 17F52
    bcc.b   loc_17F62                                   ; 17F54
    moveq   #-$5c,d0                                    ; 17F56
    jsr     toca_som.l                                  ; 17F58 Poe o comando D0 na fila $EC40.
    bra.w   loc_17EC6                                   ; 17F5E
loc_17F62:
    jsr     acelera_x.l                                 ; 17F62 Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z.l                                 ; 17F68 Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade.l                                 ; 17F6E Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao.l                           ; 17F74 Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario.l                           ; 17F7A Compara com o mapa de alturas.
    jsr     script_com_caixa_salvando.l                 ; 17F80 Salva a posicao base e cai em $BD66.
    jmp     desenha_base_centro.l                       ; 17F86

sub_17F8C:
    movea.w $38(a0),a1                                  ; 17F8C
    move.w  $2c(a0),d0                                  ; 17F90
    subi.w  #$10,d0                                     ; 17F94
    cmp.w   $2c(a6),d0                                  ; 17F98 x_base
    bcc.b   loc_1800E                                   ; 17F9C
    addi.w  #$20,d0                                     ; 17F9E
    cmp.w   $2c(a6),d0                                  ; 17FA2 x_base
    bcs.b   loc_1800E                                   ; 17FA6
    move.w  $30(a0),d0                                  ; 17FA8
    subq.w  #$6,d0                                      ; 17FAC
    cmp.w   $30(a6),d0                                  ; 17FAE z_base
    bcc.b   loc_1800E                                   ; 17FB2
    addi.w  #$c,d0                                      ; 17FB4
    cmp.w   $30(a6),d0                                  ; 17FB8 z_base
    bcs.b   loc_1800E                                   ; 17FBC
    move.w  $34(a0),d0                                  ; 17FBE
    cmp.w   $34(a6),d0                                  ; 17FC2 y_base
    bcs.b   loc_1800E                                   ; 17FC6
    subi.w  #$40,d0                                     ; 17FC8
    cmp.w   $34(a6),d0                                  ; 17FCC y_base
    bcc.b   loc_1800E                                   ; 17FD0
    tst.b   $65(a6)                                     ; 17FD2
    beq.b   loc_17FF4                                   ; 17FD6
    move.b  #$e,$33(a1)                                 ; 17FD8
    addi.b  #$10,$70(a0)                                ; 17FDE
    move.b  $ec9e.w,d0                                  ; 17FE4
    cmp.b   $70(a0),d0                                  ; 17FE8
    bcc.b   loc_18008                                   ; 17FEC
    move.b  d0,$70(a0)                                  ; 17FEE
    bra.b   loc_18008                                   ; 17FF2
loc_17FF4:
    move.b  $30(a1),d0                                  ; 17FF4
    cmp.b   $31(a1),d0                                  ; 17FF8
    bcc.b   loc_18008                                   ; 17FFC
    addq.b  #$1,$30(a1)                                 ; 17FFE
    move.b  #$e,$32(a1)                                 ; 18002
loc_18008:
    move.w  #$1,ccr                                     ; 18008
    rts                                                 ; 1800C
loc_1800E:
    move.w  #$0,ccr                                     ; 1800E
    rts                                                 ; 18012

* Manipulador de objeto.
gnomo:
    tst.b   $eccc.w                                     ; 18014
    beq.b   loc_18020                                   ; 18018
    jmp     sub_0A83A.l                                 ; 1801A
loc_18020:
    tst.b   $ec9f.w                                     ; 18020 magia_em_curso
    beq.b   loc_1802C                                   ; 18024
    jmp     sub_0A8A0.l                                 ; 18026
loc_1802C:
    jsr     restaura_posicao.l                          ; 1802C Volta a posicao base antes do deslocamento do script.
    bclr.b  #$7,$d(a6)                                  ; 18032
    tst.b   $79(a6)                                     ; 18038 golpe_recebido
    beq.b   loc_18048                                   ; 1803C
    tst.b   $70(a6)                                     ; 1803E energia
    beq.b   loc_18048                                   ; 18042
    bsr.w   gnomo_estado_06                             ; 18044
loc_18048:
    btst.b  #$3,$0.w(a6)                                ; 18048 flags
    bne.b   loc_18080                                   ; 1804E
    cmpi.b  #$d,$22(a6)                                 ; 18050 estado
    beq.b   loc_18068                                   ; 18056
    cmpi.w  #$1500,$54(a6)                              ; 18058 altura_do_chao
    bcs.b   loc_18080                                   ; 1805E
    cmpi.w  #$1400,$18(a6)                              ; 18060 y
    bcs.b   loc_18080                                   ; 18066
loc_18068:
    subq.w  #$1,$ed5a.w                                 ; 18068 inimigos_vivos
    clr.b   $7b(a6)                                     ; 1806C vulnerabilidade
    clr.w   $0.w(a6)                                    ; 18070 flags
    jsr     libera_paleta.l                             ; 18074 Libera a linha de paleta do objeto.
    jmp     oculta_sprite.l                             ; 1807A
loc_18080:
    subq.w  #$1,$26(a6)                                 ; 18080 temporizador
    bcc.b   loc_1808A                                   ; 18084
    addq.w  #$1,$26(a6)                                 ; 18086 temporizador
loc_1808A:
    moveq   #$0,d6                                      ; 1808A
    moveq   #$0,d7                                      ; 1808C
    movea.w $38(a6),a4                                  ; 1808E registro_de_ia
    lea.l   tabela_de_estados_gnomo(pc),a0              ; 18092 tabela_de_estados_gnomo
    moveq   #$0,d0                                      ; 18096
    move.b  $22(a6),d0                                  ; 18098 estado
    add.w   d0,d0                                       ; 1809C
    add.w   d0,d0                                       ; 1809E
    movea.l (a0,d0.w),a0                                ; 180A0
    jmp     (a0)                                        ; 180A4
loc_180A6:
    tst.w   $26(a6)                                     ; 180A6 temporizador
    beq.w   loc_18520                                   ; 180AA
    tst.b   $70(a6)                                     ; 180AE energia
    beq.w   loc_18520                                   ; 180B2
    move.b  #$2,$7b(a6)                                 ; 180B6 vulnerabilidade
    move.b  #$0,$22(a6)                                 ; 180BC estado
    lea.l   script_1873A(pc),a0                         ; 180C2 script_1873A
    move.l  a0,$28(a6)                                  ; 180C6 script
    clr.b   $23(a6)                                     ; 180CA passo_do_script
    move.b  #$1,$24(a6)                                 ; 180CE duracao_do_passo
    moveq   #$0,d0                                      ; 180D4
    move.w  d0,$40(a6)                                  ; 180D6 vel_x
    move.w  d0,$44(a6)                                  ; 180DA alvo_vel_x
    move.w  d0,$46(a6)                                  ; 180DE vel_z
    move.w  d0,$4a(a6)                                  ; 180E2 alvo_vel_z
    dc.w    $0C2E,$FFFF,$003F                           ; 180E6 cmpi.b #$ff, $3f(a6)  variante
    bne.b   loc_1810E                                   ; 180EC
    bsr.w   sub_18322                                   ; 180EE
    andi.w  #$7f,d1                                     ; 180F2
    addi.w  #$10,d1                                     ; 180F6
    move.b  d1,$25(a6)                                  ; 180FA
    cmpi.b  #$7f,d1                                     ; 180FE
    bcs.b   gnomo_estado_00                             ; 18102
    moveq   #$42,d0                                     ; 18104
    jsr     toca_som.l                                  ; 18106 Poe o comando D0 na fila $EC40.
    bra.b   gnomo_estado_00                             ; 1810C
loc_1810E:
    move.b  #$3c,$25(a6)                                ; 1810E
    lea.l   $c000.w,a3                                  ; 18114 objetos
    move.b  #$f0,d0                                     ; 18118
    cmpi.b  #$80,$3f(a6)                                ; 1811C variante
    beq.b   loc_18132                                   ; 18122
    lea.l   $c200.w,a3                                  ; 18124 objeto_jogador2
    move.b  #$ff,d0                                     ; 18128
    move.b  #$2,$ecc0.w                                 ; 1812C bonus_dos_gnomos
loc_18132:
    move.b  d0,$3f(a6)                                  ; 18132 variante
    movea.w $38(a3),a4                                  ; 18136
    tst.b   $30(a4)                                     ; 1813A
    beq.b   gnomo_estado_00                             ; 1813E
    addq.b  #$1,$70(a6)                                 ; 18140 energia
    subq.b  #$1,$30(a4)                                 ; 18144
    beq.b   loc_18152                                   ; 18148
    addq.b  #$1,$70(a6)                                 ; 1814A energia
    subq.b  #$1,$30(a4)                                 ; 1814E
loc_18152:
    moveq   #-$5d,d0                                    ; 18152
    jsr     toca_som.l                                  ; 18154 Poe o comando D0 na fila $EC40.

gnomo_estado_00:
    subq.b  #$1,$25(a6)                                 ; 1815A
    bcc.w   gnomo_estado_14                             ; 1815E
    move.b  #$1,$22(a6)                                 ; 18162 estado
    clr.b   $23(a6)                                     ; 18168 passo_do_script
    move.b  #$1,$24(a6)                                 ; 1816C duracao_do_passo
    move.w  #$80,d0                                     ; 18172
    move.w  d0,$42(a6)                                  ; 18176 acel_x
    move.w  d0,$48(a6)                                  ; 1817A acel_z
    jsr     sub_181EC.l                                 ; 1817E

gnomo_estado_01:
    subq.b  #$1,$25(a6)                                 ; 18184
    bcs.w   loc_180A6                                   ; 18188
    move.b  $58(a6),d0                                  ; 1818C colisao
    andi.w  #$c0,d0                                     ; 18190
    beq.b   loc_181A0                                   ; 18194
    cmpi.w  #$41,$66(a6)                                ; 18196 altura_do_degrau
    bcs.w   loc_18346                                   ; 1819C
loc_181A0:
    tst.b   $3c(a6)                                     ; 181A0
    beq.w   gnomo_estado_14                             ; 181A4
    cmpi.b  #$1,$ec28.w                                 ; 181A8
    bne.b   loc_181CA                                   ; 181AE
    move.w  $c030.w,d0                                  ; 181B0
    sub.w   $30(a6),d0                                  ; 181B4 z_base
    bcc.b   loc_181BC                                   ; 181B8
    neg.w   d0                                          ; 181BA
loc_181BC:
    cmpi.w  #$3,d0                                      ; 181BC
    bcc.b   loc_181CA                                   ; 181C0
    clr.w   $4a(a6)                                     ; 181C2 alvo_vel_z
    bra.w   gnomo_estado_14                             ; 181C6
loc_181CA:
    cmpi.b  #$1,$ec29.w                                 ; 181CA
    bne.b   loc_181E8                                   ; 181D0
    move.w  $c230.w,d0                                  ; 181D2
    sub.w   $30(a6),d0                                  ; 181D6 z_base
    bcc.b   loc_181DE                                   ; 181DA
    neg.w   d0                                          ; 181DC
loc_181DE:
    cmpi.w  #$3,d0                                      ; 181DE
    bcc.b   loc_181E8                                   ; 181E2
    clr.w   $4a(a6)                                     ; 181E4 alvo_vel_z
loc_181E8:
    bra.w   gnomo_estado_14                             ; 181E8

sub_181EC:
    dc.w    $0C2E,$FFFF,$003F                           ; 181EC cmpi.b #$ff, $3f(a6)  variante
    beq.w   loc_1829A                                   ; 181F2
    move.b  #$3c,$25(a6)                                ; 181F6
    tst.b   $3f(a6)                                     ; 181FC variante
    beq.b   loc_1822A                                   ; 18200
    move.b  #$ff,$3f(a6)                                ; 18202 variante
    move.b  #$2,$ecc0.w                                 ; 18208 bonus_dos_gnomos
    cmpi.b  #$1,$ec29.w                                 ; 1820E
    bne.w   loc_1829A                                   ; 18214
    lea.l   $c200.w,a3                                  ; 18218 objeto_jogador2
    move.b  #$f8,$3f(a6)                                ; 1821C variante
    move.b  #$1,$ecc0.w                                 ; 18222 bonus_dos_gnomos
    bra.b   loc_1823C                                   ; 18228
loc_1822A:
    cmpi.b  #$1,$ec28.w                                 ; 1822A
    bne.b   loc_1825C                                   ; 18230
    lea.l   $c000.w,a3                                  ; 18232 objetos
    move.b  #$80,$3f(a6)                                ; 18236 variante
loc_1823C:
    move.b  #$20,$25(a6)                                ; 1823C
    move.w  $2c(a3),d0                                  ; 18242
    sub.w   $2c(a6),d0                                  ; 18246 x_base
    lsl.w   #$3,d0                                      ; 1824A
    move.w  $30(a3),d1                                  ; 1824C
    addq.w  #$2,d1                                      ; 18250
    sub.w   $30(a6),d1                                  ; 18252 z_base
    lsl.w   #$3,d1                                      ; 18256
    bra.w   loc_182E8                                   ; 18258
loc_1825C:
    cmpi.b  #$1,$ec29.w                                 ; 1825C
    bne.b   loc_1828E                                   ; 18262
    move.b  #$f8,$3f(a6)                                ; 18264 variante
    lea.l   $c200.w,a3                                  ; 1826A objeto_jogador2
    move.b  #$40,$25(a6)                                ; 1826E
    move.w  $2c(a3),d0                                  ; 18274
    sub.w   $2c(a6),d0                                  ; 18278 x_base
    lsl.w   #$2,d0                                      ; 1827C
    move.w  $30(a3),d1                                  ; 1827E
    addq.w  #$2,d1                                      ; 18282
    sub.w   $30(a6),d1                                  ; 18284 z_base
    lsl.w   #$2,d1                                      ; 18288
    bra.w   loc_182E8                                   ; 1828A
loc_1828E:
    move.b  #$ff,$3f(a6)                                ; 1828E variante
    move.b  #$2,$ecc0.w                                 ; 18294 bonus_dos_gnomos
loc_1829A:
    jsr     sub_0C0DA.l                                 ; 1829A
    move.w  $ed32.w,d1                                  ; 182A0 camera_x
    addi.w  #$a0,d1                                     ; 182A4
    move.w  $10(a6),d2                                  ; 182A8 x
    move.w  $14(a6),d3                                  ; 182AC z
    move.w  #$30,d0                                     ; 182B0
    cmp.w   d2,d1                                       ; 182B4
    bcc.b   loc_182BA                                   ; 182B6
    neg.w   d0                                          ; 182B8
loc_182BA:
    add.w   d2,d0                                       ; 182BA
    bsr.w   sub_18322                                   ; 182BC
    move.w  (a0)+,d4                                    ; 182C0
    andi.w  #$f,d1                                      ; 182C2
    andi.w  #$f,d4                                      ; 182C6
    addi.w  #$10,d4                                     ; 182CA
    move.b  d4,$25(a6)                                  ; 182CE
    cmp.w   d3,d6                                       ; 182D2
    bcc.b   loc_182D8                                   ; 182D4
    neg.w   d1                                          ; 182D6
loc_182D8:
    add.w   d3,d1                                       ; 182D8
    jsr     sub_03680.l                                 ; 182DA
    add.w   d0,d0                                       ; 182E0
    add.w   d0,d0                                       ; 182E2
    add.w   d1,d1                                       ; 182E4
    add.w   d1,d1                                       ; 182E6
loc_182E8:
    bset.b  #$7,$c(a6)                                  ; 182E8 direcao(b7)/costas(b4)
    move.w  d0,$44(a6)                                  ; 182EE alvo_vel_x
    bmi.b   loc_182FA                                   ; 182F2
    bclr.b  #$7,$c(a6)                                  ; 182F4 direcao(b7)/costas(b4)
loc_182FA:
    lea.l   script_18842(pc),a0                         ; 182FA script_18842
    tst.b   $70(a6)                                     ; 182FE energia
    bne.b   loc_18308                                   ; 18302
    lea.l   script_188AE(pc),a0                         ; 18304 script_188AE
loc_18308:
    move.w  d1,$4a(a6)                                  ; 18308 alvo_vel_z
    bmi.b   loc_1831C                                   ; 1830C
    lea.l   script_1876A(pc),a0                         ; 1830E script_1876A
    tst.b   $70(a6)                                     ; 18312 energia
    bne.b   loc_1831C                                   ; 18316
    lea.l   script_187D6(pc),a0                         ; 18318 script_187D6
loc_1831C:
    move.l  a0,$28(a6)                                  ; 1831C script
    rts                                                 ; 18320

sub_18322:
    lea.l   loc_04000.l,a0                              ; 18322
    moveq   #$0,d1                                      ; 18328
    move.b  $ed09.w,d1                                  ; 1832A
    add.w   $ec2a.w,d1                                  ; 1832E contador_de_quadros
    add.w   d1,d1                                       ; 18332
    andi.w  #$7ffe,d1                                   ; 18334
    adda.w  d1,a0                                       ; 18338
    move.w  (a0)+,d1                                    ; 1833A
    rts                                                 ; 1833C

gnomo_estado_02:
    move.b  #$5,$22(a6)                                 ; 1833E estado
    bra.b   loc_1834C                                   ; 18344
loc_18346:
    move.b  #$4,$22(a6)                                 ; 18346 estado
loc_1834C:
    lea.l   script_1891A(pc),a0                         ; 1834C script_1891A
    tst.b   $70(a6)                                     ; 18350 energia
    bne.b   loc_1835A                                   ; 18354
    lea.l   script_18962(pc),a0                         ; 18356 script_18962
loc_1835A:
    move.l  a0,$28(a6)                                  ; 1835A script
    move.b  #$7,$24(a6)                                 ; 1835E duracao_do_passo
    moveq   #$0,d0                                      ; 18364
    move.b  d0,$23(a6)                                  ; 18366 passo_do_script
    move.w  d0,$40(a6)                                  ; 1836A vel_x
    move.w  d0,$42(a6)                                  ; 1836E acel_x
    move.w  d0,$44(a6)                                  ; 18372 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 18376 vel_z
    move.w  d0,$4a(a6)                                  ; 1837A alvo_vel_z
    move.w  #$10,$42(a6)                                ; 1837E acel_x
    bclr.b  #$4,$58(a6)                                 ; 18384 colisao

gnomo_estado_04:
    cmpi.b  #$1,$23(a6)                                 ; 1838A passo_do_script
    bcs.w   gnomo_estado_14                             ; 18390
    bne.b   loc_183AC                                   ; 18394
    cmpi.b  #$1,$24(a6)                                 ; 18396 duracao_do_passo
    bne.w   gnomo_estado_14                             ; 1839C
    move.w  #$fa00,$4c(a6)                              ; 183A0 vel_y
    bclr.b  #$4,$58(a6)                                 ; 183A6 colisao
loc_183AC:
    btst.b  #$4,$58(a6)                                 ; 183AC colisao
    bne.b   loc_183E2                                   ; 183B2
    move.b  #$ff,$24(a6)                                ; 183B4 duracao_do_passo
    move.b  #$2,$23(a6)                                 ; 183BA passo_do_script
    tst.b   $4c(a6)                                     ; 183C0 vel_y
    bmi.b   loc_183CC                                   ; 183C4
    move.b  #$3,$23(a6)                                 ; 183C6 passo_do_script
loc_183CC:
    move.w  #$ff00,d1                                   ; 183CC
    btst.b  #$7,$c(a6)                                  ; 183D0 direcao(b7)/costas(b4)
    bne.b   loc_183DA                                   ; 183D6
    neg.w   d1                                          ; 183D8
loc_183DA:
    move.w  d1,$44(a6)                                  ; 183DA alvo_vel_x
    bra.w   gnomo_estado_14                             ; 183DE
loc_183E2:
    cmpi.b  #$4,$23(a6)                                 ; 183E2 passo_do_script
    beq.b   loc_1841C                                   ; 183E8
    move.b  #$4,$22(a6)                                 ; 183EA estado
    lea.l   script_1891A(pc),a0                         ; 183F0 script_1891A
    tst.b   $70(a6)                                     ; 183F4 energia
    bne.b   loc_183FE                                   ; 183F8
    lea.l   script_18962(pc),a0                         ; 183FA script_18962
loc_183FE:
    move.l  a0,$28(a6)                                  ; 183FE script
    move.b  #$4,$23(a6)                                 ; 18402 passo_do_script
    move.b  #$7,$24(a6)                                 ; 18408 duracao_do_passo
    moveq   #$0,d0                                      ; 1840E
    move.w  d0,$40(a6)                                  ; 18410 vel_x
    move.w  d0,$42(a6)                                  ; 18414 acel_x
    move.w  d0,$44(a6)                                  ; 18418 alvo_vel_x
loc_1841C:
    cmpi.b  #$1,$24(a6)                                 ; 1841C duracao_do_passo
    bne.w   gnomo_estado_14                             ; 18422
    cmpi.b  #$4,$22(a6)                                 ; 18426 estado
    beq.w   loc_180A6                                   ; 1842C
    bra.w   loc_18520                                   ; 18430

gnomo_estado_06:
    move.b  #$1,$eca5.w                                 ; 18434
    move.b  #$ff,$79(a6)                                ; 1843A golpe_recebido
    move.b  #$a,$22(a6)                                 ; 18440 estado
    lea.l   script_189AA(pc),a0                         ; 18446 script_189AA
    tst.b   $70(a6)                                     ; 1844A energia
    bne.b   loc_18454                                   ; 1844E
    lea.l   script_189F2(pc),a0                         ; 18450 script_189F2
loc_18454:
    move.b  $79(a6),$7b(a6)                             ; 18454 golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                     ; 1845A golpe_recebido
    move.l  a0,$28(a6)                                  ; 1845E script
    moveq   #$44,d0                                     ; 18462
    jsr     toca_som.l                                  ; 18464 Poe o comando D0 na fila $EC40.
    clr.b   $23(a6)                                     ; 1846A passo_do_script
    move.b  #$1,$24(a6)                                 ; 1846E duracao_do_passo
    moveq   #$0,d0                                      ; 18474
    move.w  d0,$46(a6)                                  ; 18476 vel_z
    move.w  d0,$4a(a6)                                  ; 1847A alvo_vel_z
    move.w  #$ff00,d1                                   ; 1847E
    btst.b  #$7,$c(a6)                                  ; 18482 direcao(b7)/costas(b4)
    beq.b   loc_1848C                                   ; 18488
    neg.w   d1                                          ; 1848A
loc_1848C:
    move.w  #$fc00,$4c(a6)                              ; 1848C vel_y
    move.w  d1,$40(a6)                                  ; 18492 vel_x
    move.w  d1,$44(a6)                                  ; 18496 alvo_vel_x
    bclr.b  #$4,$58(a6)                                 ; 1849A colisao
    tst.b   $70(a6)                                     ; 184A0 energia
    beq.b   loc_184B4                                   ; 184A4
    bsr.w   sub_17DA0                                   ; 184A6
    bcc.b   loc_184B4                                   ; 184AA
    moveq   #$1,d0                                      ; 184AC
    jmp     desconta_energia.l                          ; 184AE
loc_184B4:
    rts                                                 ; 184B4

gnomo_estado_10:
    btst.b  #$4,$58(a6)                                 ; 184B6 colisao
    beq.w   gnomo_estado_14                             ; 184BC
    move.b  #$ff,$7b(a6)                                ; 184C0 vulnerabilidade
    clr.b   $79(a6)                                     ; 184C6 golpe_recebido
    move.b  #$b,$22(a6)                                 ; 184CA estado
    lea.l   script_18A3A(pc),a0                         ; 184D0 script_18A3A
    tst.b   $70(a6)                                     ; 184D4 energia
    bne.b   loc_184DE                                   ; 184D8
    lea.l   script_18A8E(pc),a0                         ; 184DA script_18A8E
loc_184DE:
    move.l  a0,$28(a6)                                  ; 184DE script
    clr.b   $23(a6)                                     ; 184E2 passo_do_script
    move.b  #$1,$24(a6)                                 ; 184E6 duracao_do_passo
    moveq   #$0,d0                                      ; 184EC
    move.w  d0,$40(a6)                                  ; 184EE vel_x
    move.w  d0,$44(a6)                                  ; 184F2 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 184F6 vel_z
    move.w  d0,$4a(a6)                                  ; 184FA alvo_vel_z
    moveq   #-$69,d0                                    ; 184FE
    jmp     toca_som.l                                  ; 18500

gnomo_estado_11:
    tst.b   $23(a6)                                     ; 18506 passo_do_script
    bne.w   gnomo_estado_14                             ; 1850A
    cmpi.b  #$2,$24(a6)                                 ; 1850E duracao_do_passo
    bne.w   gnomo_estado_14                             ; 18514
    clr.b   $7b(a6)                                     ; 18518 vulnerabilidade
    bra.w   loc_180A6                                   ; 1851C
loc_18520:
    move.b  #$ff,$7b(a6)                                ; 18520 vulnerabilidade
    clr.b   $79(a6)                                     ; 18526 golpe_recebido
    move.b  #$d,$22(a6)                                 ; 1852A estado
    clr.b   $23(a6)                                     ; 18530 passo_do_script
    move.b  #$1,$24(a6)                                 ; 18534 duracao_do_passo
    clr.b   $3c(a6)                                     ; 1853A
    move.w  #$80,d0                                     ; 1853E
    move.w  #$80,$42(a6)                                ; 18542 acel_x
    move.w  #$400,$48(a6)                               ; 18548 acel_z

gnomo_estado_13:
    jsr     sub_0C0DA.l                                 ; 1854E
    moveq   #$8,d0                                      ; 18554
    sub.w   $14(a6),d6                                  ; 18556 z
    bcc.b   loc_18560                                   ; 1855A
    neg.w   d6                                          ; 1855C
    moveq   #$4,d0                                      ; 1855E
loc_18560:
    cmpi.w  #$8,d6                                      ; 18560
    bcc.b   loc_18568                                   ; 18564
    moveq   #$0,d0                                      ; 18566
loc_18568:
    bset.b  #$1,d0                                      ; 18568
    move.w  $ed32.w,d6                                  ; 1856C camera_x
    cmpi.w  #$1200,d6                                   ; 18570
    bcs.b   loc_18586                                   ; 18574
    cmpi.w  #$12c0,d6                                   ; 18576
    bcc.b   loc_1858E                                   ; 1857A
    addi.w  #$a0,d6                                     ; 1857C
    sub.w   $10(a6),d6                                  ; 18580 x
    bcc.b   loc_1858E                                   ; 18584
loc_18586:
    bset.b  #$0,d0                                      ; 18586
    bclr.b  #$1,d0                                      ; 1858A
loc_1858E:
    move.w  d0,d6                                       ; 1858E
    lea.l   loc_18656(pc),a0                            ; 18590
    andi.w  #$f,d6                                      ; 18594
    add.w   d6,d6                                       ; 18598
    add.w   d6,d6                                       ; 1859A
    adda.w  d6,a0                                       ; 1859C
    move.w  (a0)+,d1                                    ; 1859E
    add.w   d1,d1                                       ; 185A0
    move.w  d1,$44(a6)                                  ; 185A2 alvo_vel_x
    move.w  (a0)+,d1                                    ; 185A6
    add.w   d1,d1                                       ; 185A8
    move.w  d1,$4a(a6)                                  ; 185AA alvo_vel_z
    lea.l   script_18842(pc),a0                         ; 185AE script_18842
    tst.b   $70(a6)                                     ; 185B2 energia
    bne.b   loc_185BC                                   ; 185B6
    lea.l   script_188AE(pc),a0                         ; 185B8 script_188AE
loc_185BC:
    btst.b  #$2,d0                                      ; 185BC
    bne.b   loc_185E4                                   ; 185C0
    lea.l   script_1876A(pc),a0                         ; 185C2 script_1876A
    tst.b   $70(a6)                                     ; 185C6 energia
    bne.b   loc_185D0                                   ; 185CA
    lea.l   script_187D6(pc),a0                         ; 185CC script_187D6
loc_185D0:
    btst.b  #$3,d0                                      ; 185D0
    bne.b   loc_185E4                                   ; 185D4
    lea.l   script_1876A(pc),a0                         ; 185D6 script_1876A
    tst.b   $70(a6)                                     ; 185DA energia
    bne.b   loc_185E4                                   ; 185DE
    lea.l   script_187D6(pc),a0                         ; 185E0 script_187D6
loc_185E4:
    move.l  a0,$28(a6)                                  ; 185E4 script
    bset.b  #$7,$c(a6)                                  ; 185E8 direcao(b7)/costas(b4)
    btst.b  #$1,d0                                      ; 185EE
    bne.b   loc_185FA                                   ; 185F2
    bclr.b  #$7,$c(a6)                                  ; 185F4 direcao(b7)/costas(b4)
loc_185FA:
    move.b  $58(a6),d0                                  ; 185FA colisao
    andi.w  #$c0,d0                                     ; 185FE
    beq.b   gnomo_estado_14                             ; 18602
    cmpi.w  #$41,$66(a6)                                ; 18604 altura_do_degrau
    bcs.w   gnomo_estado_02                             ; 1860A

gnomo_estado_14:
    jsr     acelera_x.l                                 ; 1860E Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z.l                                 ; 18614 Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade.l                                 ; 1861A Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao.l                           ; 18620 Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario.l                           ; 18626 Compara com o mapa de alturas.
    jsr     script_com_caixa_salvando.l                 ; 1862C Salva a posicao base e cai em $BD66.
    jsr     toca_som_do_golpe.l                         ; 18632 Toca +$3E no segundo passo do script.
    jmp     desenha_base_centro.l                       ; 18638
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 1863E
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 1864E
loc_18656:
    dc.w    $0000,$0000,$0400,$0000,$FC00,$0000,$0000,$0000; 18656
    dc.w    $0000,$FC00,$02D4,$FD2C,$FD2C,$FD2C,$0000,$0000; 18666
    dc.w    $0000,$0400,$02D4,$02D4,$FD2C,$02D4,$0000,$0000; 18676
    dc.w    $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000; 18686
tabela_de_estados_gnomo:
    dc.l    gnomo_estado_00
    dc.l    gnomo_estado_01
    dc.l    gnomo_estado_02
    dc.l    gnomo_estado_02
    dc.l    gnomo_estado_04
    dc.l    gnomo_estado_04
    dc.l    gnomo_estado_06
    dc.l    gnomo_estado_06
    dc.l    gnomo_estado_06
    dc.l    gnomo_estado_06
    dc.l    gnomo_estado_10
    dc.l    gnomo_estado_11
    dc.l    gnomo_estado_06
    dc.l    gnomo_estado_13
    dc.l    gnomo_estado_14
    dc.l    gnomo_estado_14
    dc.l    gnomo_estado_06
    dc.l    gnomo_estado_06
    dc.l    gnomo_estado_06
    dc.l    gnomo_estado_06
    dc.l    gnomo_estado_06
    dc.l    gnomo_estado_06
    dc.l    gnomo_estado_06
    dc.l    gnomo_estado_06
    dc.l    gnomo_estado_06
    dc.l    gnomo_estado_02
    dc.l    gnomo_estado_02
    dc.w    $0000,$00FF,$0000,$0000                     ; 18702
script_1870A:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $01,$01,$00,$00,$00,$00,$F8,$08,$F0,$00,$02,$05     ; dur 1 dx 0 dy 0 quadro 517
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 18718
script_18722:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $01,$01,$00,$00,$00,$00,$F8,$08,$F0,$00,$04,$13     ; dur 1 dx 0 dy 0 quadro 1043
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 18730
script_1873A:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $0F,$01,$FF,$FC,$00,$01,$FA,$0E,$D7,$FF,$01,$FD     ; dur 15 dx -4 dy 1 quadro 509
    dc.b    $0F,$01,$00,$00,$00,$01,$F6,$0A,$D7,$FF,$01,$FE     ; dur 15 dx 0 dy 1 quadro 510
    dc.b    $3C,$01,$FF,$FC,$00,$01,$FA,$0E,$D7,$FF,$01,$FD     ; dur 60 dx -4 dy 1 quadro 509
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 18760
script_1876A:
* script de 12 bytes por passo, 8 passos
    dc.w    8
    dc.b    $02,$01,$FF,$FE,$FF,$FF,$FA,$0A,$D9,$01,$01,$EA     ; dur 2 dx -2 dy -1 quadro 490
    dc.b    $02,$01,$FF,$FE,$00,$00,$FA,$0A,$D8,$00,$01,$EB     ; dur 2 dx -2 dy 0 quadro 491
    dc.b    $02,$01,$FF,$FE,$FF,$FF,$FA,$0A,$D9,$01,$01,$EC     ; dur 2 dx -2 dy -1 quadro 492
    dc.b    $04,$01,$FF,$FF,$FF,$FD,$F9,$09,$DB,$03,$01,$ED     ; dur 4 dx -1 dy -3 quadro 493
    dc.b    $02,$01,$FF,$FE,$FF,$FF,$FA,$0A,$D9,$01,$01,$EC     ; dur 2 dx -2 dy -1 quadro 492
    dc.b    $02,$01,$FF,$FE,$00,$00,$FA,$0A,$D8,$00,$01,$EB     ; dur 2 dx -2 dy 0 quadro 491
    dc.b    $02,$01,$FF,$FE,$FF,$FF,$FA,$0A,$D9,$01,$01,$EA     ; dur 2 dx -2 dy -1 quadro 490
    dc.b    $04,$01,$FF,$FE,$FF,$FD,$FA,$0A,$DB,$03,$01,$E9     ; dur 4 dx -2 dy -3 quadro 489
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 187CC
script_187D6:
* script de 12 bytes por passo, 8 passos
    dc.w    8
    dc.b    $02,$01,$FF,$FE,$FF,$FF,$FA,$0A,$D9,$01,$01,$EF     ; dur 2 dx -2 dy -1 quadro 495
    dc.b    $02,$01,$FF,$FE,$00,$00,$FA,$0A,$D8,$00,$01,$F0     ; dur 2 dx -2 dy 0 quadro 496
    dc.b    $02,$01,$FF,$FE,$FF,$FF,$FA,$0A,$D9,$01,$01,$F1     ; dur 2 dx -2 dy -1 quadro 497
    dc.b    $04,$01,$FF,$FF,$FF,$FD,$F9,$09,$DB,$03,$01,$F2     ; dur 4 dx -1 dy -3 quadro 498
    dc.b    $02,$01,$FF,$FE,$FF,$FF,$FA,$0A,$D9,$01,$01,$F1     ; dur 2 dx -2 dy -1 quadro 497
    dc.b    $02,$01,$FF,$FE,$00,$00,$FA,$0A,$D8,$00,$01,$F0     ; dur 2 dx -2 dy 0 quadro 496
    dc.b    $02,$01,$FF,$FE,$FF,$FF,$FA,$0A,$D9,$01,$01,$EF     ; dur 2 dx -2 dy -1 quadro 495
    dc.b    $04,$01,$FF,$FE,$FF,$FD,$FA,$0A,$DB,$03,$01,$EE     ; dur 4 dx -2 dy -3 quadro 494
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 18838
script_18842:
* script de 12 bytes por passo, 8 passos
    dc.w    8
    dc.b    $02,$01,$FF,$FB,$FF,$FF,$FD,$0D,$D9,$01,$01,$F4     ; dur 2 dx -5 dy -1 quadro 500
    dc.b    $02,$01,$FF,$FB,$00,$01,$FD,$0D,$D7,$FF,$01,$F5     ; dur 2 dx -5 dy 1 quadro 501
    dc.b    $02,$01,$FF,$FC,$FF,$FE,$FC,$0C,$DA,$02,$01,$F6     ; dur 2 dx -4 dy -2 quadro 502
    dc.b    $04,$01,$FF,$FD,$FF,$FE,$FB,$0B,$DA,$02,$01,$F7     ; dur 4 dx -3 dy -2 quadro 503
    dc.b    $02,$01,$FF,$FC,$FF,$FE,$FC,$0C,$DA,$02,$01,$F6     ; dur 2 dx -4 dy -2 quadro 502
    dc.b    $02,$01,$FF,$FB,$00,$01,$FD,$0D,$D7,$FF,$01,$F5     ; dur 2 dx -5 dy 1 quadro 501
    dc.b    $02,$01,$FF,$FB,$FF,$FF,$FD,$0D,$D9,$01,$01,$F4     ; dur 2 dx -5 dy -1 quadro 500
    dc.b    $04,$01,$FF,$FD,$FF,$FE,$FB,$0B,$DA,$02,$01,$F3     ; dur 4 dx -3 dy -2 quadro 499
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 188A4
script_188AE:
* script de 12 bytes por passo, 8 passos
    dc.w    8
    dc.b    $02,$01,$FF,$FB,$FF,$FF,$FD,$0D,$D9,$01,$01,$F9     ; dur 2 dx -5 dy -1 quadro 505
    dc.b    $02,$01,$FF,$FB,$00,$01,$FD,$0D,$D7,$FF,$01,$FA     ; dur 2 dx -5 dy 1 quadro 506
    dc.b    $02,$01,$FF,$FC,$FF,$FE,$FC,$0C,$DA,$02,$01,$FB     ; dur 2 dx -4 dy -2 quadro 507
    dc.b    $04,$01,$FF,$FD,$FF,$FE,$FB,$0B,$DA,$02,$01,$FC     ; dur 4 dx -3 dy -2 quadro 508
    dc.b    $02,$01,$FF,$FC,$FF,$FE,$FC,$0C,$DA,$02,$01,$FB     ; dur 2 dx -4 dy -2 quadro 507
    dc.b    $02,$01,$FF,$FB,$00,$01,$FD,$0D,$D7,$FF,$01,$FA     ; dur 2 dx -5 dy 1 quadro 506
    dc.b    $02,$01,$FF,$FB,$FF,$FF,$FD,$0D,$D9,$01,$01,$F9     ; dur 2 dx -5 dy -1 quadro 505
    dc.b    $04,$01,$FF,$FD,$FF,$FE,$FB,$0B,$DA,$02,$01,$F8     ; dur 4 dx -3 dy -2 quadro 504
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 18910
script_1891A:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $08,$01,$FF,$FE,$00,$00,$FA,$0A,$D8,$00,$01,$EB     ; dur 8 dx -2 dy 0 quadro 491
    dc.b    $04,$01,$FF,$FE,$00,$00,$FA,$0A,$D8,$00,$01,$EB     ; dur 4 dx -2 dy 0 quadro 491
    dc.b    $3C,$01,$FF,$FF,$FF,$FD,$F9,$09,$DB,$03,$01,$ED     ; dur 60 dx -1 dy -3 quadro 493
    dc.b    $3C,$01,$FF,$FF,$FF,$FD,$F9,$09,$DB,$03,$01,$ED     ; dur 60 dx -1 dy -3 quadro 493
    dc.b    $08,$01,$FF,$FE,$00,$00,$FA,$0A,$D8,$00,$01,$EB     ; dur 8 dx -2 dy 0 quadro 491
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 18958
script_18962:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $08,$01,$FF,$FE,$00,$00,$FA,$0A,$D8,$00,$01,$F0     ; dur 8 dx -2 dy 0 quadro 496
    dc.b    $04,$01,$FF,$FE,$00,$00,$FA,$0A,$D8,$00,$01,$F0     ; dur 4 dx -2 dy 0 quadro 496
    dc.b    $3C,$01,$FF,$FF,$FF,$FD,$F9,$09,$DB,$03,$01,$F2     ; dur 60 dx -1 dy -3 quadro 498
    dc.b    $3C,$01,$FF,$FF,$FF,$FD,$F9,$09,$DB,$03,$01,$F2     ; dur 60 dx -1 dy -3 quadro 498
    dc.b    $08,$01,$FF,$FE,$00,$00,$FA,$0A,$D8,$00,$01,$F0     ; dur 8 dx -2 dy 0 quadro 496
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 189A0
script_189AA:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $04,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$01     ; dur 4 dx 0 dy 0 quadro 513
    dc.b    $08,$01,$00,$00,$00,$00,$00,$00,$00,$00,$01,$FF     ; dur 8 dx 0 dy 0 quadro 511
    dc.b    $10,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$00     ; dur 16 dx 0 dy 0 quadro 512
    dc.b    $FF,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$01     ; dur 255 dx 0 dy 0 quadro 513
    dc.b    $FF,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$01     ; dur 255 dx 0 dy 0 quadro 513
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 189E8
script_189F2:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $04,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$04     ; dur 4 dx 0 dy 0 quadro 516
    dc.b    $08,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$02     ; dur 8 dx 0 dy 0 quadro 514
    dc.b    $10,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$03     ; dur 16 dx 0 dy 0 quadro 515
    dc.b    $FF,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$04     ; dur 255 dx 0 dy 0 quadro 516
    dc.b    $FF,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$04     ; dur 255 dx 0 dy 0 quadro 516
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 18A30
script_18A3A:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $08,$01,$FF,$FC,$00,$01,$FA,$0E,$D7,$FF,$01,$FD     ; dur 8 dx -4 dy 1 quadro 509
    dc.b    $04,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$01     ; dur 4 dx 0 dy 0 quadro 513
    dc.b    $04,$01,$FF,$FC,$00,$01,$FA,$0E,$D7,$FF,$01,$FD     ; dur 4 dx -4 dy 1 quadro 509
    dc.b    $04,$01,$00,$00,$00,$01,$F6,$0A,$D7,$FF,$01,$FE     ; dur 4 dx 0 dy 1 quadro 510
    dc.b    $04,$01,$FF,$FC,$00,$01,$FA,$0E,$D7,$FF,$01,$FD     ; dur 4 dx -4 dy 1 quadro 509
    dc.b    $04,$01,$00,$00,$00,$01,$F6,$0A,$D7,$FF,$01,$FE     ; dur 4 dx 0 dy 1 quadro 510
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 18A84
script_18A8E:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $04,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$04     ; dur 4 dx 0 dy 0 quadro 516
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 18A9C
script_18AA6:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $08,$00,$00,$00,$00,$03,$00,$00,$FD,$FD,$02,$49     ; dur 8 dx 0 dy 3 quadro 585
    dc.b    $08,$00,$00,$00,$00,$03,$00,$00,$FD,$FD,$02,$4A     ; dur 8 dx 0 dy 3 quadro 586
    dc.b    $08,$00,$00,$00,$00,$03,$00,$00,$FD,$FD,$02,$4B     ; dur 8 dx 0 dy 3 quadro 587
    dc.w    $FFFF,$4E71,$4E71                           ; 18ACC

sub_18AD2:
    move.b  #$1b,$b(a6)                                 ; 18AD2 paleta
    move.b  #$0,$3f(a6)                                 ; 18AD8 variante
    bsr.w   sub_18B72                                   ; 18ADE
    move.b  #$5,$79(a6)                                 ; 18AE2 golpe_recebido
    moveq   #$20,d0                                     ; 18AE8
    jmp     cria_arma.l                                 ; 18AEA

sub_18AF0:
    move.b  #$18,$b(a6)                                 ; 18AF0 paleta
    move.b  #$1,$3f(a6)                                 ; 18AF6 variante
    bsr.b   sub_18B72                                   ; 18AFC
    move.b  #$5,$79(a6)                                 ; 18AFE golpe_recebido
    moveq   #$20,d0                                     ; 18B04
    jmp     cria_arma.l                                 ; 18B06

sub_18B0C:
    move.b  #$1d,$b(a6)                                 ; 18B0C paleta
    move.b  #$2,$3f(a6)                                 ; 18B12 variante
    bsr.b   sub_18B72                                   ; 18B18
    move.b  #$5,$79(a6)                                 ; 18B1A golpe_recebido
    moveq   #$20,d0                                     ; 18B20
    jmp     cria_arma.l                                 ; 18B22
