* Golden Axe (Sega System 16B): Gilius Thunderhead montado: tres montarias
* $15930 a $17B87
    dc.w    $0000,$03A7,$FFFF,$4E71,$4E71               ; 15930

sub_1593A:
    lea.l   sub_1598C(pc),a0                            ; 1593A
    move.l  a0,$2(a6)                                   ; 1593E manipulador
    move.w  #$f40c,$52(a6)                              ; 15942
    move.b  #$23,$b(a6)                                 ; 15948 paleta
    move.b  #$1,$24(a6)                                 ; 1594E duracao_do_passo
    move.b  #$10,$73(a6)                                ; 15954 golpes_que_da
    move.b  #$30,$72(a6)                                ; 1595A golpes_que_recebe
    bsr.w   sub_15EBA                                   ; 15960
    jsr     libera_paleta.l                             ; 15964 Libera a linha de paleta do objeto.
    jsr     aloca_paleta.l                              ; 1596A Procura ou carrega a paleta +$0B numa das linhas do hardware.
    move.l  a6,-(a7)                                    ; 15970
    lea.l   $80(a6),a6                                  ; 15972 objeto_acoplado
    jsr     libera_paleta.l                             ; 15976 Libera a linha de paleta do objeto.
    jsr     aloca_paleta.l                              ; 1597C Procura ou carrega a paleta +$0B numa das linhas do hardware.
    movea.l (a7)+,a6                                    ; 15982
    moveq   #$15,d0                                     ; 15984
    jmp     monta_cavaleiro.l                           ; 15986

sub_1598C:
    tst.b   $ec9f.w                                     ; 1598C magia_em_curso
    beq.b   loc_159A0                                   ; 15990
    cmpi.b  #$3,$ec9f.w                                 ; 15992 magia_em_curso
    beq.b   loc_159A0                                   ; 15998
    jmp     desenha_base_centro.l                       ; 1599A
loc_159A0:
    jsr     restaura_posicao.l                          ; 159A0 Volta a posicao base antes do deslocamento do script.
    bclr.b  #$7,$d(a6)                                  ; 159A6
    movea.w $38(a6),a5                                  ; 159AC registro_de_ia
    tst.b   $79(a6)                                     ; 159B0 golpe_recebido
    beq.b   loc_159CC                                   ; 159B4
    lea.l   tabela_de_reacoes_gilius_na_cauda(pc),a0    ; 159B6 tabela_de_reacoes_gilius_na_cauda
    moveq   #$0,d0                                      ; 159BA
    move.b  $79(a6),d0                                  ; 159BC golpe_recebido
    subq.w  #$1,d0                                      ; 159C0
    add.w   d0,d0                                       ; 159C2
    add.w   d0,d0                                       ; 159C4
    movea.l (a0,d0.w),a0                                ; 159C6
    jsr     (a0)                                        ; 159CA
loc_159CC:
    btst.b  #$3,$0.w(a6)                                ; 159CC flags
    bne.b   loc_159F0                                   ; 159D2
    cmpi.b  #$13,$22(a6)                                ; 159D4 estado
    beq.b   loc_159F0                                   ; 159DA
    cmpi.w  #$1500,$54(a6)                              ; 159DC altura_do_chao
    bcs.b   loc_159F0                                   ; 159E2
    cmpi.w  #$1400,$18(a6)                              ; 159E4 y
    bcs.b   loc_159F0                                   ; 159EA
    bsr.w   sub_15F9A                                   ; 159EC
loc_159F0:
    move.b  $1e(a5),d6                                  ; 159F0
    move.b  $20(a5),d7                                  ; 159F4
    not.b   d7                                          ; 159F8
    and.b   d6,d7                                       ; 159FA
    lea.l   tabela_de_estados_gilius_na_cauda(pc),a0    ; 159FC tabela_de_estados_gilius_na_cauda
    moveq   #$0,d0                                      ; 15A00
    move.b  $22(a6),d0                                  ; 15A02 estado
    add.w   d0,d0                                       ; 15A06
    add.w   d0,d0                                       ; 15A08
    movea.l (a0,d0.w),a0                                ; 15A0A
    jmp     (a0)                                        ; 15A0E

sub_15A10:
    btst.b  #$0,d7                                      ; 15A10
    beq.b   loc_15A30                                   ; 15A14
    btst.b  #$4,$58(a6)                                 ; 15A16 colisao
    beq.b   loc_15A30                                   ; 15A1C
    tst.b   $30(a5)                                     ; 15A1E
    beq.b   loc_15A30                                   ; 15A22
    tst.b   $ec9f.w                                     ; 15A24 magia_em_curso
    bne.b   loc_15A30                                   ; 15A28
    jmp     magia_gilius.l                              ; 15A2A
loc_15A30:
    move.w  #$1,ccr                                     ; 15A30
    rts                                                 ; 15A34
loc_15A36:
    move.b  #$0,$22(a6)                                 ; 15A36 estado
    lea.l   script_161E4(pc),a0                         ; 15A3C script_161E4
    move.l  a0,$28(a6)                                  ; 15A40 script
    clr.b   $23(a6)                                     ; 15A44 passo_do_script
    move.b  #$1,$24(a6)                                 ; 15A48 duracao_do_passo
    moveq   #$0,d0                                      ; 15A4E
    move.w  d0,$40(a6)                                  ; 15A50 vel_x
    move.w  d0,$44(a6)                                  ; 15A54 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 15A58 vel_z
    move.w  d0,$4a(a6)                                  ; 15A5C alvo_vel_z
    moveq   #$0,d6                                      ; 15A60
    moveq   #$0,d7                                      ; 15A62

gilius_na_cauda_estado_00:
    bsr.w   sub_15A10                                   ; 15A64
    bcc.w   loc_15E90                                   ; 15A68
    btst.b  #$1,d7                                      ; 15A6C
    bne.w   gilius_na_cauda_estado_29                   ; 15A70
    btst.b  #$2,d7                                      ; 15A74
    beq.b   loc_15A84                                   ; 15A78
    btst.b  #$4,$58(a6)                                 ; 15A7A colisao
    bne.w   loc_15CC2                                   ; 15A80
loc_15A84:
    andi.w  #$f0,d6                                     ; 15A84
    bne.w   loc_15A90                                   ; 15A88
    bra.w   loc_1600A                                   ; 15A8C
loc_15A90:
    move.b  #$1,$22(a6)                                 ; 15A90 estado
    clr.b   $23(a6)                                     ; 15A96 passo_do_script
    move.b  #$1,$24(a6)                                 ; 15A9A duracao_do_passo

gilius_na_cauda_estado_01:
    bsr.w   sub_15A10                                   ; 15AA0
    bcc.w   loc_15E90                                   ; 15AA4
    tst.b   $2d(a5)                                     ; 15AA8
    bne.w   loc_15BA6                                   ; 15AAC
    btst.b  #$1,d7                                      ; 15AB0
    bne.w   gilius_na_cauda_estado_29                   ; 15AB4
    btst.b  #$2,d7                                      ; 15AB8
    beq.b   loc_15AC8                                   ; 15ABC
    btst.b  #$4,$58(a6)                                 ; 15ABE colisao
    bne.w   loc_15CC2                                   ; 15AC4
loc_15AC8:
    moveq   #$20,d0                                     ; 15AC8
    move.w  d0,$42(a6)                                  ; 15ACA acel_x
    move.w  d0,$48(a6)                                  ; 15ACE acel_z
    andi.w  #$f0,d6                                     ; 15AD2
    bne.b   loc_15B02                                   ; 15AD6
    subq.b  #$1,$25(a6)                                 ; 15AD8
    beq.w   loc_15A36                                   ; 15ADC
    moveq   #$0,d0                                      ; 15AE0
    move.w  d0,$44(a6)                                  ; 15AE2 alvo_vel_x
    move.w  d0,$4a(a6)                                  ; 15AE6 alvo_vel_z
    tst.w   $40(a6)                                     ; 15AEA vel_x
    bne.w   loc_1600A                                   ; 15AEE
    tst.w   $46(a6)                                     ; 15AF2 vel_z
    bne.w   loc_1600A                                   ; 15AF6
    addq.b  #$1,$24(a6)                                 ; 15AFA duracao_do_passo
    bra.w   loc_1600A                                   ; 15AFE
loc_15B02:
    move.b  #$3c,$25(a6)                                ; 15B02
    move.b  d6,d0                                       ; 15B08
    andi.b  #$c0,d0                                     ; 15B0A
    beq.b   loc_15B46                                   ; 15B0E
    move.b  d6,d0                                       ; 15B10
    andi.b  #$30,d0                                     ; 15B12
    beq.b   loc_15B68                                   ; 15B16
    moveq   #$16,d0                                     ; 15B18
    move.w  d0,$42(a6)                                  ; 15B1A acel_x
    move.w  d0,$48(a6)                                  ; 15B1E acel_z
    move.w  #$fef0,$44(a6)                              ; 15B22 alvo_vel_x
    move.w  #$110,$4a(a6)                               ; 15B28 alvo_vel_z
    bset.b  #$4,$c(a6)                                  ; 15B2E direcao(b7)/costas(b4)
    btst.b  #$4,d6                                      ; 15B34
    bne.b   loc_15B78                                   ; 15B38
    neg.w   $4a(a6)                                     ; 15B3A alvo_vel_z
    bclr.b  #$4,$c(a6)                                  ; 15B3E direcao(b7)/costas(b4)
    bra.b   loc_15B78                                   ; 15B44
loc_15B46:
    clr.w   $44(a6)                                     ; 15B46 alvo_vel_x
    move.w  #$180,$4a(a6)                               ; 15B4A alvo_vel_z
    bset.b  #$4,$c(a6)                                  ; 15B50 direcao(b7)/costas(b4)
    btst.b  #$4,d6                                      ; 15B56
    bne.b   loc_15B8E                                   ; 15B5A
    neg.w   $4a(a6)                                     ; 15B5C alvo_vel_z
    bclr.b  #$4,$c(a6)                                  ; 15B60 direcao(b7)/costas(b4)
    bra.b   loc_15B8E                                   ; 15B66
loc_15B68:
    bset.b  #$4,$c(a6)                                  ; 15B68 direcao(b7)/costas(b4)
    clr.w   $4a(a6)                                     ; 15B6E alvo_vel_z
    move.w  #$fe80,$44(a6)                              ; 15B72 alvo_vel_x
loc_15B78:
    bset.b  #$7,$c(a6)                                  ; 15B78 direcao(b7)/costas(b4)
    btst.b  #$7,d6                                      ; 15B7E
    bne.b   loc_15B8E                                   ; 15B82
    neg.w   $44(a6)                                     ; 15B84 alvo_vel_x
    bclr.b  #$7,$c(a6)                                  ; 15B88 direcao(b7)/costas(b4)
loc_15B8E:
    lea.l   script_161FE(pc),a0                         ; 15B8E script_161FE
    btst.b  #$4,$c(a6)                                  ; 15B92 direcao(b7)/costas(b4)
    bne.b   loc_15B9E                                   ; 15B98
    lea.l   script_16292(pc),a0                         ; 15B9A script_16292
loc_15B9E:
    move.l  a0,$28(a6)                                  ; 15B9E script
    bra.w   loc_1600A                                   ; 15BA2
loc_15BA6:
    move.b  #$2,$22(a6)                                 ; 15BA6 estado
    moveq   #$0,d0                                      ; 15BAC
    move.w  d0,$46(a6)                                  ; 15BAE vel_z
    move.w  d0,$4a(a6)                                  ; 15BB2 alvo_vel_z
    move.b  d0,$23(a6)                                  ; 15BB6 passo_do_script
    move.b  #$1,$24(a6)                                 ; 15BBA duracao_do_passo
    lea.l   script_16326(pc),a0                         ; 15BC0 script_16326
    move.l  a0,$28(a6)                                  ; 15BC4 script

gilius_na_cauda_estado_02:
    bsr.w   sub_15A10                                   ; 15BC8
    bcc.w   loc_15E90                                   ; 15BCC
    btst.b  #$1,d7                                      ; 15BD0
    bne.w   loc_15C48                                   ; 15BD4
    btst.b  #$2,d7                                      ; 15BD8
    beq.b   loc_15BFA                                   ; 15BDC
    btst.b  #$4,$58(a6)                                 ; 15BDE colisao
    beq.b   loc_15BFA                                   ; 15BE4
    move.w  #$100,d0                                    ; 15BE6
    tst.w   $40(a6)                                     ; 15BEA vel_x
    bpl.b   loc_15BF2                                   ; 15BEE
    neg.w   d0                                          ; 15BF0
loc_15BF2:
    move.w  d0,$40(a6)                                  ; 15BF2 vel_x
    bra.w   loc_15CBA                                   ; 15BF6
loc_15BFA:
    move.b  $58(a6),d0                                  ; 15BFA colisao
    andi.w  #$c0,d0                                     ; 15BFE
    bne.w   loc_15A36                                   ; 15C02
    andi.w  #$f0,d6                                     ; 15C06
    move.w  #$80,$42(a6)                                ; 15C0A acel_x
    cmpi.w  #$80,d6                                     ; 15C10
    beq.b   loc_15C38                                   ; 15C14
    cmpi.w  #$40,d6                                     ; 15C16
    beq.b   loc_15C28                                   ; 15C1A
    lea.l   script_161FE(pc),a0                         ; 15C1C script_161FE
    move.l  a0,$28(a6)                                  ; 15C20 script
    bra.w   loc_15A90                                   ; 15C24
loc_15C28:
    bclr.b  #$7,$c(a6)                                  ; 15C28 direcao(b7)/costas(b4)
    move.w  #$400,$44(a6)                               ; 15C2E alvo_vel_x
    bra.w   loc_1600A                                   ; 15C34
loc_15C38:
    bset.b  #$7,$c(a6)                                  ; 15C38 direcao(b7)/costas(b4)
    move.w  #$fc00,$44(a6)                              ; 15C3E alvo_vel_x
    bra.w   loc_1600A                                   ; 15C44
loc_15C48:
    move.b  #$3,$22(a6)                                 ; 15C48 estado
    move.w  #$fd00,$4c(a6)                              ; 15C4E vel_y
    clr.b   $23(a6)                                     ; 15C54 passo_do_script
    move.b  #$1,$24(a6)                                 ; 15C58 duracao_do_passo
    lea.l   script_163EA(pc),a0                         ; 15C5E script_163EA
    move.l  a0,$28(a6)                                  ; 15C62 script
    bclr.b  #$4,$58(a6)                                 ; 15C66 colisao
    clr.b   $25(a6)                                     ; 15C6C

gilius_na_cauda_estado_03:
    btst.b  #$4,$58(a6)                                 ; 15C70 colisao
    bne.b   loc_15CA2                                   ; 15C76
    tst.b   $25(a6)                                     ; 15C78
    bne.b   loc_15C96                                   ; 15C7C
    move.b  $58(a6),d0                                  ; 15C7E colisao
    andi.w  #$c0,d0                                     ; 15C82
    bne.b   loc_15C96                                   ; 15C86
    moveq   #$1,d5                                      ; 15C88
    move.l  a5,-(a7)                                    ; 15C8A
    moveq   #$0,d0                                      ; 15C8C
    movea.l (a7)+,a5                                    ; 15C8E
    tst.b   d0                                          ; 15C90
    beq.w   loc_1600A                                   ; 15C92
loc_15C96:
    clr.w   $40(a6)                                     ; 15C96 vel_x
    clr.w   $44(a6)                                     ; 15C9A alvo_vel_x
    bra.w   loc_1600A                                   ; 15C9E
loc_15CA2:
    move.b  #$80,d6                                     ; 15CA2
    moveq   #$0,d7                                      ; 15CA6
    btst.b  #$7,$c(a6)                                  ; 15CA8 direcao(b7)/costas(b4)
    bne.w   loc_15A90                                   ; 15CAE
    move.b  #$40,d6                                     ; 15CB2
    bra.w   loc_15A90                                   ; 15CB6
loc_15CBA:
    move.b  #$5,$22(a6)                                 ; 15CBA estado
    bra.b   loc_15CC8                                   ; 15CC0
loc_15CC2:
    move.b  #$4,$22(a6)                                 ; 15CC2 estado
loc_15CC8:
    lea.l   script_16414(pc),a0                         ; 15CC8 script_16414
    move.l  a0,$28(a6)                                  ; 15CCC script
    move.b  #$7,$24(a6)                                 ; 15CD0 duracao_do_passo
    moveq   #$0,d0                                      ; 15CD6
    move.b  d0,$23(a6)                                  ; 15CD8 passo_do_script
    move.w  d0,$40(a6)                                  ; 15CDC vel_x
    move.w  d0,$42(a6)                                  ; 15CE0 acel_x
    move.w  d0,$44(a6)                                  ; 15CE4 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 15CE8 vel_z
    move.w  d0,$48(a6)                                  ; 15CEC acel_z
    move.w  d0,$4a(a6)                                  ; 15CF0 alvo_vel_z
    bclr.b  #$4,$58(a6)                                 ; 15CF4 colisao

gilius_na_cauda_estado_04:
    cmpi.b  #$1,$23(a6)                                 ; 15CFA passo_do_script
    bcs.w   loc_1600A                                   ; 15D00
    bne.b   loc_15D50                                   ; 15D04
    cmpi.b  #$1,$24(a6)                                 ; 15D06 duracao_do_passo
    bne.w   loc_1600A                                   ; 15D0C
    move.w  #$fa00,d0                                   ; 15D10
    cmpi.b  #$4,$22(a6)                                 ; 15D14 estado
    beq.b   loc_15D20                                   ; 15D1A
    move.w  #$f800,d0                                   ; 15D1C
loc_15D20:
    move.w  d0,$4c(a6)                                  ; 15D20 vel_y
    andi.w  #$c0,d6                                     ; 15D24
    beq.w   loc_1600A                                   ; 15D28
    move.w  #$ff00,d1                                   ; 15D2C
    bset.b  #$7,$c(a6)                                  ; 15D30 direcao(b7)/costas(b4)
    btst.b  #$7,d6                                      ; 15D36
    bne.b   loc_15D44                                   ; 15D3A
    bclr.b  #$7,$c(a6)                                  ; 15D3C direcao(b7)/costas(b4)
    neg.w   d1                                          ; 15D42
loc_15D44:
    move.w  d1,$40(a6)                                  ; 15D44 vel_x
    move.w  d1,$44(a6)                                  ; 15D48 alvo_vel_x
    bra.w   loc_1600A                                   ; 15D4C
loc_15D50:
    btst.b  #$4,$58(a6)                                 ; 15D50 colisao
    bne.b   loc_15DA2                                   ; 15D56
    move.b  #$ff,$24(a6)                                ; 15D58 duracao_do_passo
    move.b  #$2,$23(a6)                                 ; 15D5E passo_do_script
    tst.b   $4c(a6)                                     ; 15D64 vel_y
    bmi.b   loc_15D70                                   ; 15D68
    move.b  #$3,$23(a6)                                 ; 15D6A passo_do_script
loc_15D70:
    clr.w   $44(a6)                                     ; 15D70 alvo_vel_x
    move.w  #$10,$42(a6)                                ; 15D74 acel_x
    andi.w  #$c0,d6                                     ; 15D7A
    beq.w   loc_1600A                                   ; 15D7E
    move.w  #$ff00,d1                                   ; 15D82
    bset.b  #$7,$c(a6)                                  ; 15D86 direcao(b7)/costas(b4)
    btst.b  #$7,d6                                      ; 15D8C
    bne.b   loc_15D9A                                   ; 15D90
    bclr.b  #$7,$c(a6)                                  ; 15D92 direcao(b7)/costas(b4)
    neg.w   d1                                          ; 15D98
loc_15D9A:
    move.w  d1,$44(a6)                                  ; 15D9A alvo_vel_x
    bra.w   loc_1600A                                   ; 15D9E
loc_15DA2:
    cmpi.b  #$4,$23(a6)                                 ; 15DA2 passo_do_script
    beq.b   loc_15DD2                                   ; 15DA8
    move.b  #$4,$22(a6)                                 ; 15DAA estado
    lea.l   script_16414(pc),a0                         ; 15DB0 script_16414
    move.l  a0,$28(a6)                                  ; 15DB4 script
    move.b  #$4,$23(a6)                                 ; 15DB8 passo_do_script
    move.b  #$7,$24(a6)                                 ; 15DBE duracao_do_passo
    moveq   #$0,d0                                      ; 15DC4
    move.w  d0,$40(a6)                                  ; 15DC6 vel_x
    move.w  d0,$42(a6)                                  ; 15DCA acel_x
    move.w  d0,$44(a6)                                  ; 15DCE alvo_vel_x
loc_15DD2:
    cmpi.b  #$1,$24(a6)                                 ; 15DD2 duracao_do_passo
    beq.w   loc_15A36                                   ; 15DD8
    bra.w   loc_1600A                                   ; 15DDC

gilius_na_cauda_estado_29:
    lea.l   tabela_de_alcance_dos_golpes_gilius_na_cauda(pc),a1; 15DE0 tabela_de_alcance_dos_golpes_gilius_na_cauda
    jsr     jogador_escolhe_ataque.l                    ; 15DE4 Jogador: testa os inimigos e escolhe o golpe conforme distancia e estado do alvo.
    lea.l   tabela_de_golpes_gilius_na_cauda(pc),a0     ; 15DEA tabela_de_golpes_gilius_na_cauda
    add.w   d3,d3                                       ; 15DEE
    add.w   d3,d3                                       ; 15DF0
    movea.l (a0,d3.w),a0                                ; 15DF2
    jmp     (a0)                                        ; 15DF6

gilius_na_cauda_golpe_0:
    move.b  #$16,$22(a6)                                ; 15DF8 estado
    lea.l   script_16370(pc),a0                         ; 15DFE script_16370
loc_15E02:
    move.l  a0,$28(a6)                                  ; 15E02 script
    move.b  #$1,$24(a6)                                 ; 15E06 duracao_do_passo
    moveq   #$0,d0                                      ; 15E0C
    move.b  d0,$23(a6)                                  ; 15E0E passo_do_script
    move.w  d0,$40(a6)                                  ; 15E12 vel_x
    move.w  d0,$42(a6)                                  ; 15E16 acel_x
    move.w  d0,$44(a6)                                  ; 15E1A alvo_vel_x
    move.w  d0,$46(a6)                                  ; 15E1E vel_z
    move.w  d0,$48(a6)                                  ; 15E22 acel_z
    move.w  d0,$4a(a6)                                  ; 15E26 alvo_vel_z
    moveq   #-$5e,d0                                    ; 15E2A
    jsr     toca_som.l                                  ; 15E2C Poe o comando D0 na fila $EC40.

gilius_na_cauda_estado_20:
    tst.b   $23(a6)                                     ; 15E32 passo_do_script
    bne.b   loc_15E72                                   ; 15E36
    cmpi.b  #$2,$24(a6)                                 ; 15E38 duracao_do_passo
    bcs.w   loc_1600A                                   ; 15E3E
    beq.w   loc_15A36                                   ; 15E42
    bsr.w   sub_15A10                                   ; 15E46
    bcc.w   loc_15E90                                   ; 15E4A
    btst.b  #$1,d7                                      ; 15E4E
    bne.w   gilius_na_cauda_estado_29                   ; 15E52
    btst.b  #$2,d7                                      ; 15E56
    beq.b   loc_15E66                                   ; 15E5A
    btst.b  #$4,$58(a6)                                 ; 15E5C colisao
    bne.w   loc_15CC2                                   ; 15E62
loc_15E66:
    andi.w  #$f0,d6                                     ; 15E66
    bne.w   loc_15A90                                   ; 15E6A
    bra.w   loc_1600A                                   ; 15E6E
loc_15E72:
    cmpi.b  #$6,$23(a6)                                 ; 15E72 passo_do_script
    bne.w   loc_1600A                                   ; 15E78
    cmpi.b  #$2,$24(a6)                                 ; 15E7C duracao_do_passo
    bcc.w   loc_1600A                                   ; 15E82
    bchg.b  #$7,$c(a6)                                  ; 15E86 direcao(b7)/costas(b4)
    bra.w   loc_1600A                                   ; 15E8C
loc_15E90:
    move.b  #$3,$ec9f.w                                 ; 15E90 magia_em_curso
    move.b  $ed09.w,$eca1.w                             ; 15E96
    move.b  #$1f,$22(a6)                                ; 15E9C estado
    lea.l   script_1619A(pc),a0                         ; 15EA2 script_1619A
    bra.w   loc_15E02                                   ; 15EA6

gilius_na_cauda_estado_31:
    tst.b   $ec9f.w                                     ; 15EAA magia_em_curso
    bne.w   loc_1600A                                   ; 15EAE
    clr.b   $30(a5)                                     ; 15EB2
    bra.w   loc_15A36                                   ; 15EB6

sub_15EBA:
    move.b  #$b,$22(a6)                                 ; 15EBA estado
    lea.l   script_164D8(pc),a0                         ; 15EC0 script_164D8
    move.b  #$ff,$79(a6)                                ; 15EC4 golpe_recebido
    clr.b   $7a(a6)                                     ; 15ECA
    bra.b   loc_15EF4                                   ; 15ECE

gilius_na_cauda_reacao_00:
    moveq   #-$6b,d0                                    ; 15ED0
    jsr     toca_som.l                                  ; 15ED2 Poe o comando D0 na fila $EC40.
    jsr     sub_2B1B0.l                                 ; 15ED8
    jmp     sub_1440C.l                                 ; 15EDE
    move.b  #$6,$22(a6)                                 ; 15EE4 estado
    lea.l   script_1646E(pc),a0                         ; 15EEA script_1646E
    move.b  #$ff,$79(a6)                                ; 15EEE golpe_recebido
loc_15EF4:
    move.b  $79(a6),$7b(a6)                             ; 15EF4 golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                     ; 15EFA golpe_recebido
    move.l  a0,$28(a6)                                  ; 15EFE script
    clr.b   $23(a6)                                     ; 15F02 passo_do_script
    move.b  #$1,$24(a6)                                 ; 15F06 duracao_do_passo
    moveq   #$0,d0                                      ; 15F0C
    move.w  d0,$40(a6)                                  ; 15F0E vel_x
    move.w  d0,$44(a6)                                  ; 15F12 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 15F16 vel_z
    move.w  d0,$4a(a6)                                  ; 15F1A alvo_vel_z
    move.b  $7a(a6),d0                                  ; 15F1E
    jmp     desconta_energia.l                          ; 15F22

gilius_na_cauda_estado_06:
    tst.b   $23(a6)                                     ; 15F28 passo_do_script
    bne.w   loc_1600A                                   ; 15F2C
    cmpi.b  #$2,$24(a6)                                 ; 15F30 duracao_do_passo
    bne.w   loc_1600A                                   ; 15F36
    clr.b   $7b(a6)                                     ; 15F3A vulnerabilidade
    bra.w   loc_15A36                                   ; 15F3E
    tst.b   $70(a6)                                     ; 15F42 energia
    beq.w   sub_15F9A                                   ; 15F46
    move.b  #$ff,$7b(a6)                                ; 15F4A vulnerabilidade
    clr.b   $79(a6)                                     ; 15F50 golpe_recebido
    move.b  #$12,$22(a6)                                ; 15F54 estado
    lea.l   script_16512(pc),a0                         ; 15F5A script_16512
    move.l  a0,$28(a6)                                  ; 15F5E script
    clr.b   $23(a6)                                     ; 15F62 passo_do_script
    move.b  #$1,$24(a6)                                 ; 15F66 duracao_do_passo
    moveq   #$0,d0                                      ; 15F6C
    move.w  d0,$40(a6)                                  ; 15F6E vel_x
    move.w  d0,$44(a6)                                  ; 15F72 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 15F76 vel_z
    move.w  d0,$4a(a6)                                  ; 15F7A alvo_vel_z
    rts                                                 ; 15F7E

gilius_na_cauda_estado_18:
    tst.b   $23(a6)                                     ; 15F80 passo_do_script
    bne.w   loc_1600A                                   ; 15F84
    cmpi.b  #$2,$24(a6)                                 ; 15F88 duracao_do_passo
    bne.w   loc_1600A                                   ; 15F8E
    clr.b   $7b(a6)                                     ; 15F92 vulnerabilidade
    bra.w   loc_15A36                                   ; 15F96

sub_15F9A:
    jsr     sub_0A824.l                                 ; 15F9A
    clr.b   $70(a6)                                     ; 15FA0 energia
    move.b  #$ff,$7b(a6)                                ; 15FA4 vulnerabilidade
    clr.b   $79(a6)                                     ; 15FAA golpe_recebido
    move.b  #$13,$22(a6)                                ; 15FAE estado
    lea.l   script_16512(pc),a0                         ; 15FB4 script_16512
    move.l  a0,$28(a6)                                  ; 15FB8 script
    clr.b   $23(a6)                                     ; 15FBC passo_do_script
    move.b  #$1,$24(a6)                                 ; 15FC0 duracao_do_passo
    moveq   #$0,d0                                      ; 15FC6
    move.w  d0,$40(a6)                                  ; 15FC8 vel_x
    move.w  d0,$44(a6)                                  ; 15FCC alvo_vel_x
    move.w  d0,$46(a6)                                  ; 15FD0 vel_z
    move.w  d0,$4a(a6)                                  ; 15FD4 alvo_vel_z
    rts                                                 ; 15FD8

gilius_na_cauda_estado_19:
    tst.b   $23(a6)                                     ; 15FDA passo_do_script
    bne.w   loc_1600A                                   ; 15FDE
    cmpi.b  #$2,$24(a6)                                 ; 15FE2 duracao_do_passo
    bne.w   loc_1600A                                   ; 15FE8
    jsr     libera_paleta.l                             ; 15FEC Libera a linha de paleta do objeto.
    clr.b   $7b(a6)                                     ; 15FF2 vulnerabilidade
    movea.w $1c(a5),a0                                  ; 15FF6
    bset.b  #$5,(a0)                                    ; 15FFA
    jsr     oculta_sprite.l                             ; 15FFE Marca o registro de sprite como escondido.
    clr.w   $0.w(a6)                                    ; 16004 flags
    rts                                                 ; 16008
loc_1600A:
    jsr     acelera_x.l                                 ; 1600A Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z.l                                 ; 16010 Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade.l                                 ; 16016 Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao.l                           ; 1601C Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     sub_0AF7A.l                                 ; 16022
    jsr     colisao_cenario.l                           ; 16028 Compara com o mapa de alturas.
    jsr     script_com_caixa_salvando.l                 ; 1602E Salva a posicao base e cai em $BD66.
    jsr     aplica_golpe.l                              ; 16034 Colisao golpe contra corpo; escreve +$79 no alvo.
    tst.b   d0                                          ; 1603A
    beq.b   loc_1604C                                   ; 1603C
    cmpi.b  #$3,$22(a6)                                 ; 1603E estado
    bne.b   loc_1604C                                   ; 16044
    move.b  #$1,$25(a6)                                 ; 16046
loc_1604C:
    jmp     desenha_base_centro.l                       ; 1604C
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 16052
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 16062
tabela_de_estados_gilius_na_cauda:
    dc.l    gilius_na_cauda_estado_00
    dc.l    gilius_na_cauda_estado_01
    dc.l    gilius_na_cauda_estado_02
    dc.l    gilius_na_cauda_estado_03
    dc.l    gilius_na_cauda_estado_04
    dc.l    gilius_na_cauda_estado_04
    dc.l    gilius_na_cauda_estado_06
    dc.l    gilius_na_cauda_estado_06
    dc.l    gilius_na_cauda_estado_06
    dc.l    gilius_na_cauda_estado_06
    dc.l    gilius_na_cauda_estado_06
    dc.l    gilius_na_cauda_estado_06
    dc.l    gilius_na_cauda_estado_06
    dc.l    gilius_na_cauda_estado_06
    dc.l    gilius_na_cauda_estado_06
    dc.l    gilius_na_cauda_estado_06
    dc.l    gilius_na_cauda_estado_06
    dc.l    gilius_na_cauda_estado_06
    dc.l    gilius_na_cauda_estado_18
    dc.l    gilius_na_cauda_estado_19
    dc.l    gilius_na_cauda_estado_20
    dc.l    gilius_na_cauda_estado_20
    dc.l    gilius_na_cauda_estado_20
    dc.l    gilius_na_cauda_estado_20
    dc.l    gilius_na_cauda_estado_20
    dc.l    gilius_na_cauda_estado_20
    dc.l    gilius_na_cauda_estado_20
    dc.l    gilius_na_cauda_estado_20
    dc.l    gilius_na_cauda_estado_20
    dc.l    gilius_na_cauda_estado_29
    dc.l    gilius_na_cauda_estado_29
    dc.l    gilius_na_cauda_estado_31
tabela_de_reacoes_gilius_na_cauda:
    dc.l    gilius_na_cauda_reacao_00
    dc.l    gilius_na_cauda_reacao_00
    dc.l    gilius_na_cauda_reacao_00
    dc.l    gilius_na_cauda_reacao_00
    dc.l    gilius_na_cauda_reacao_00
    dc.l    gilius_na_cauda_reacao_00
    dc.l    gilius_na_cauda_reacao_00
    dc.l    gilius_na_cauda_reacao_00
    dc.l    gilius_na_cauda_reacao_00
    dc.l    gilius_na_cauda_reacao_00
    dc.l    gilius_na_cauda_reacao_00
    dc.l    gilius_na_cauda_reacao_00
tabela_de_alcance_dos_golpes_gilius_na_cauda:
    dc.w    $0001,$6370,$0001,$6370,$0001,$6370,$0001,$6370; 1611A
    dc.w    $0001,$6370,$0001,$6370,$0001,$6370         ; 1612A
tabela_de_golpes_gilius_na_cauda:
    dc.l    gilius_na_cauda_golpe_0
    dc.l    gilius_na_cauda_golpe_0
    dc.l    gilius_na_cauda_golpe_0
    dc.l    gilius_na_cauda_golpe_0
    dc.l    gilius_na_cauda_golpe_0
    dc.l    gilius_na_cauda_golpe_0
    dc.l    gilius_na_cauda_golpe_0
    dc.w    $0000,$0000,$0100,$0000,$FF00,$0000,$0000,$0000; 16152
    dc.w    $0000,$FF00,$00B5,$FF4B,$FF4B,$FF4B,$0000,$0000; 16162
    dc.w    $0000,$0100,$00B5,$00B5,$FF4B,$00B5,$0000,$0000; 16172
    dc.w    $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000; 16182
    dc.w    $0000,$00FF,$0000,$0000                     ; 16192
script_1619A:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $FF,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB     ; dur 255 dx -4 dy 0 quadro 203
    dc.b    $06,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB     ; dur 6 dx -4 dy 0 quadro 203
    dc.b    $FF,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB     ; dur 255 dx -4 dy 0 quadro 203
    dc.b    $FF,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB     ; dur 255 dx -4 dy 0 quadro 203
    dc.w    $843D,$0D00,$843C,$0A00,$843D,$0D00,$843D,$0D00; 161CC
    dc.w    $0000,$00FF,$0000,$0000                     ; 161DC
script_161E4:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $01,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BF     ; dur 1 dx -8 dy 0 quadro 191
    dc.w    $83B0,$12F2,$0000,$00FF,$0000,$0000         ; 161F2
script_161FE:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$FF,$F6,$00,$06,$FE,$16,$BE,$FA,$00,$B5     ; dur 6 dx -10 dy 6 quadro 181
    dc.b    $06,$01,$FF,$F9,$00,$05,$FB,$13,$BF,$FB,$00,$B6     ; dur 6 dx -7 dy 5 quadro 182
    dc.b    $06,$01,$FF,$FA,$00,$02,$FA,$12,$C2,$FE,$00,$B7     ; dur 6 dx -6 dy 2 quadro 183
    dc.b    $06,$01,$FF,$F9,$00,$00,$FB,$13,$C4,$00,$00,$B8     ; dur 6 dx -7 dy 0 quadro 184
    dc.w    $83AE,$12ED,$83AE,$10EF,$83AE,$10F2,$83AE,$10F4; 16230
    dc.w    $0000,$00FF,$0000,$0000                     ; 16240
script_16248:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$FF,$F9,$00,$00,$FB,$13,$C4,$00,$00,$B8     ; dur 6 dx -7 dy 0 quadro 184
    dc.b    $06,$01,$FF,$FA,$00,$02,$FA,$12,$C2,$FE,$00,$B7     ; dur 6 dx -6 dy 2 quadro 183
    dc.b    $06,$01,$FF,$F9,$00,$05,$FB,$13,$BF,$FB,$00,$B6     ; dur 6 dx -7 dy 5 quadro 182
    dc.b    $06,$01,$FF,$F6,$00,$06,$FE,$16,$BE,$FA,$00,$B5     ; dur 6 dx -10 dy 6 quadro 181
    dc.w    $83AE,$10F4,$83AE,$10F2,$83AE,$10EF,$83AE,$12ED; 1627A
    dc.w    $0000,$00FF,$0000,$0000                     ; 1628A
script_16292:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$FF,$FB,$00,$03,$F9,$11,$C1,$FD,$00,$B9     ; dur 6 dx -5 dy 3 quadro 185
    dc.b    $06,$01,$FF,$F9,$00,$04,$FB,$13,$C0,$FC,$00,$BA     ; dur 6 dx -7 dy 4 quadro 186
    dc.b    $06,$01,$FF,$FD,$00,$04,$F7,$0F,$C0,$FC,$00,$BB     ; dur 6 dx -3 dy 4 quadro 187
    dc.b    $06,$01,$FF,$FA,$00,$04,$FA,$12,$C0,$FC,$00,$BC     ; dur 6 dx -6 dy 4 quadro 188
    dc.w    $83AF,$04F0,$83AF,$06F0,$83AF,$02EF,$83AF,$05F0; 162C4
    dc.w    $0000,$00FF,$0000,$0000                     ; 162D4
script_162DC:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$FF,$FA,$00,$04,$FA,$12,$C0,$FC,$00,$BC     ; dur 6 dx -6 dy 4 quadro 188
    dc.b    $06,$01,$FF,$FD,$00,$04,$F7,$0F,$C0,$FC,$00,$BB     ; dur 6 dx -3 dy 4 quadro 187
    dc.b    $06,$01,$FF,$F9,$00,$04,$FB,$13,$C0,$FC,$00,$BA     ; dur 6 dx -7 dy 4 quadro 186
    dc.b    $06,$01,$FF,$FB,$00,$03,$F9,$11,$C1,$FD,$00,$B9     ; dur 6 dx -5 dy 3 quadro 185
    dc.w    $83AF,$05F0,$83AF,$02EF,$83AF,$06F0,$83AF,$04F0; 1630E
    dc.w    $0000,$00FF,$0000,$0000                     ; 1631E
script_16326:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $04,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BD     ; dur 4 dx -8 dy 0 quadro 189
    dc.b    $04,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$C2     ; dur 4 dx -8 dy 0 quadro 194
    dc.b    $04,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BE     ; dur 4 dx -8 dy 0 quadro 190
    dc.b    $04,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$C3     ; dur 4 dx -8 dy 0 quadro 195
    dc.w    $83B0,$11F3,$83B0,$12F2,$83B0,$11F3,$83B0,$12F2; 16358
    dc.w    $0508,$0005,$F828,$F8FE                     ; 16368
script_16370:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $08,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BF     ; dur 8 dx -8 dy 0 quadro 191
    dc.b    $04,$01,$FF,$F2,$00,$00,$02,$1A,$C4,$00,$00,$C4     ; dur 4 dx -14 dy 0 quadro 196
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$00,$C5     ; dur 4 dx -6 dy 0 quadro 197
    dc.b    $04,$01,$00,$08,$00,$00,$EC,$04,$C4,$00,$00,$C6     ; dur 4 dx 8 dy 0 quadro 198
    dc.b    $01,$01,$00,$14,$00,$00,$E0,$F8,$C4,$00,$00,$C7     ; dur 1 dx 20 dy 0 quadro 199
    dc.b    $03,$01,$00,$14,$00,$00,$E0,$F8,$C4,$00,$00,$C7     ; dur 3 dx 20 dy 0 quadro 199
    dc.b    $04,$00,$00,$08,$00,$00,$EC,$04,$C4,$00,$00,$BF     ; dur 4 dx 8 dy 0 quadro 191
    dc.w    $83B0,$12F2,$83B0,$0DF1,$03AF,$08F1,$83AF,$F2F2; 163C6
    dc.w    $03B0,$E2F2,$03B0,$E2F2,$03B0,$EEF2,$0504,$0000; 163D6
    dc.w    $102E,$E0F8                                 ; 163E6
script_163EA:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $FF,$01,$FF,$EC,$00,$00,$08,$20,$C4,$00,$00,$CA     ; dur 255 dx -20 dy 0 quadro 202
    dc.b    $08,$01,$00,$00,$00,$0C,$F4,$0C,$B8,$F4,$00,$C8     ; dur 8 dx 0 dy 12 quadro 200
    dc.w    $83B1,$13F1,$83B1,$06E5,$0000,$00FF,$0000,$0000; 16404
script_16414:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $04,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$00,$C8     ; dur 4 dx 0 dy 0 quadro 200
    dc.b    $02,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$00,$C8     ; dur 2 dx 0 dy 0 quadro 200
    dc.b    $3C,$01,$00,$06,$00,$04,$EE,$06,$C0,$FC,$00,$C9     ; dur 60 dx 6 dy 4 quadro 201
    dc.b    $3C,$01,$00,$06,$00,$04,$EE,$06,$C0,$FC,$00,$C9     ; dur 60 dx 6 dy 4 quadro 201
    dc.b    $02,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$00,$C8     ; dur 2 dx 0 dy 0 quadro 200
    dc.w    $83B1,$06E5,$83B1,$06E5,$83B1,$00DA,$83B1,$00DA; 16452
    dc.w    $83B1,$06E5,$0000,$00FF,$0000,$0000         ; 16462
script_1646E:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $1E,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$BF     ; dur 30 dx -8 dy 0 quadro 191
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$BF     ; dur 4 dx -8 dy 0 quadro 191
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C0     ; dur 4 dx -8 dy 0 quadro 192
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C1     ; dur 4 dx -8 dy 0 quadro 193
    dc.b    $08,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C1     ; dur 8 dx -8 dy 0 quadro 193
    dc.b    $0C,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C0     ; dur 12 dx -8 dy 0 quadro 192
    dc.w    $8000,$0000,$83B0,$12F2,$8000,$0FF0,$8000,$0FF0; 164B8
    dc.w    $8000,$0000,$8000,$0000,$0000,$00FF,$0000,$0000; 164C8
script_164D8:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $0A,$01,$FF,$F6,$00,$06,$FE,$16,$BE,$FA,$00,$B5     ; dur 10 dx -10 dy 6 quadro 181
    dc.b    $0C,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB     ; dur 12 dx -4 dy 0 quadro 203
    dc.b    $0C,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB     ; dur 12 dx -4 dy 0 quadro 203
    dc.w    $83AE,$12ED,$83B2,$FD00,$83B3,$0300,$0000,$00FF; 164FE
    dc.w    $0000,$0000                                 ; 1650E
script_16512:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $0C,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB     ; dur 12 dx -4 dy 0 quadro 203
    dc.w    $FFFF,$4E71,$4E71                           ; 16520

sub_16526:
    lea.l   gilius_no_dragao_azul(pc),a0                ; 16526 gilius_no_dragao_azul
    move.l  a0,$2(a6)                                   ; 1652A manipulador
    move.w  #$f40c,$52(a6)                              ; 1652E
    move.b  #$43,$b(a6)                                 ; 16534 paleta
    move.b  #$1,$24(a6)                                 ; 1653A duracao_do_passo
    move.b  #$10,$73(a6)                                ; 16540 golpes_que_da
    move.b  #$30,$72(a6)                                ; 16546 golpes_que_recebe
    bsr.w   sub_16AA0                                   ; 1654C
    jsr     libera_paleta.l                             ; 16550 Libera a linha de paleta do objeto.
    jsr     aloca_paleta.l                              ; 16556 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    move.l  a6,-(a7)                                    ; 1655C
    lea.l   $80(a6),a6                                  ; 1655E objeto_acoplado
    jsr     libera_paleta.l                             ; 16562 Libera a linha de paleta do objeto.
    jsr     aloca_paleta.l                              ; 16568 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    movea.l (a7)+,a6                                    ; 1656E
    moveq   #$15,d0                                     ; 16570
    jmp     monta_cavaleiro.l                           ; 16572

* Manipulador de objeto.
gilius_no_dragao_azul:
    tst.b   $ec9f.w                                     ; 16578 magia_em_curso
    beq.b   loc_1658C                                   ; 1657C
    cmpi.b  #$3,$ec9f.w                                 ; 1657E magia_em_curso
    beq.b   loc_1658C                                   ; 16584
    jmp     desenha_base_centro.l                       ; 16586
loc_1658C:
    jsr     restaura_posicao.l                          ; 1658C Volta a posicao base antes do deslocamento do script.
    bclr.b  #$7,$d(a6)                                  ; 16592
    movea.w $38(a6),a5                                  ; 16598 registro_de_ia
    tst.b   $79(a6)                                     ; 1659C golpe_recebido
    beq.b   loc_165B8                                   ; 165A0
    lea.l   tabela_de_reacoes_gilius_no_azul(pc),a0     ; 165A2 tabela_de_reacoes_gilius_no_azul
    moveq   #$0,d0                                      ; 165A6
    move.b  $79(a6),d0                                  ; 165A8 golpe_recebido
    subq.w  #$1,d0                                      ; 165AC
    add.w   d0,d0                                       ; 165AE
    add.w   d0,d0                                       ; 165B0
    movea.l (a0,d0.w),a0                                ; 165B2
    jsr     (a0)                                        ; 165B6
loc_165B8:
    btst.b  #$3,$0.w(a6)                                ; 165B8 flags
    bne.b   loc_165DC                                   ; 165BE
    cmpi.b  #$13,$22(a6)                                ; 165C0 estado
    beq.b   loc_165DC                                   ; 165C6
    cmpi.w  #$1500,$54(a6)                              ; 165C8 altura_do_chao
    bcs.b   loc_165DC                                   ; 165CE
    cmpi.w  #$1400,$18(a6)                              ; 165D0 y
    bcs.b   loc_165DC                                   ; 165D6
    bsr.w   sub_16B80                                   ; 165D8
loc_165DC:
    move.b  $1e(a5),d6                                  ; 165DC
    move.b  $20(a5),d7                                  ; 165E0
    not.b   d7                                          ; 165E4
    and.b   d6,d7                                       ; 165E6
    lea.l   tabela_de_estados_gilius_no_azul(pc),a0     ; 165E8 tabela_de_estados_gilius_no_azul
    moveq   #$0,d0                                      ; 165EC
    move.b  $22(a6),d0                                  ; 165EE estado
    add.w   d0,d0                                       ; 165F2
    add.w   d0,d0                                       ; 165F4
    movea.l (a0,d0.w),a0                                ; 165F6
    jmp     (a0)                                        ; 165FA

sub_165FC:
    btst.b  #$0,d7                                      ; 165FC
    beq.b   loc_1661C                                   ; 16600
    btst.b  #$4,$58(a6)                                 ; 16602 colisao
    beq.b   loc_1661C                                   ; 16608
    tst.b   $30(a5)                                     ; 1660A
    beq.b   loc_1661C                                   ; 1660E
    tst.b   $ec9f.w                                     ; 16610 magia_em_curso
    bne.b   loc_1661C                                   ; 16614
    jmp     magia_gilius.l                              ; 16616
loc_1661C:
    move.w  #$1,ccr                                     ; 1661C
    rts                                                 ; 16620
loc_16622:
    move.b  #$0,$22(a6)                                 ; 16622 estado
    lea.l   script_16DCA(pc),a0                         ; 16628 script_16DCA
    move.l  a0,$28(a6)                                  ; 1662C script
    clr.b   $23(a6)                                     ; 16630 passo_do_script
    move.b  #$1,$24(a6)                                 ; 16634 duracao_do_passo
    moveq   #$0,d0                                      ; 1663A
    move.w  d0,$40(a6)                                  ; 1663C vel_x
    move.w  d0,$44(a6)                                  ; 16640 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 16644 vel_z
    move.w  d0,$4a(a6)                                  ; 16648 alvo_vel_z
    moveq   #$0,d6                                      ; 1664C
    moveq   #$0,d7                                      ; 1664E

gilius_no_azul_estado_00:
    bsr.w   sub_165FC                                   ; 16650
    bcc.w   loc_16A76                                   ; 16654
    btst.b  #$1,d7                                      ; 16658
    bne.w   gilius_no_azul_estado_29                    ; 1665C
    btst.b  #$2,d7                                      ; 16660
    beq.b   loc_16670                                   ; 16664
    btst.b  #$4,$58(a6)                                 ; 16666 colisao
    bne.w   loc_168AE                                   ; 1666C
loc_16670:
    andi.w  #$f0,d6                                     ; 16670
    bne.w   loc_1667C                                   ; 16674
    bra.w   loc_16BF0                                   ; 16678
loc_1667C:
    move.b  #$1,$22(a6)                                 ; 1667C estado
    clr.b   $23(a6)                                     ; 16682 passo_do_script
    move.b  #$1,$24(a6)                                 ; 16686 duracao_do_passo

gilius_no_azul_estado_01:
    bsr.w   sub_165FC                                   ; 1668C
    bcc.w   loc_16A76                                   ; 16690
    tst.b   $2d(a5)                                     ; 16694
    bne.w   loc_16792                                   ; 16698
    btst.b  #$1,d7                                      ; 1669C
    bne.w   gilius_no_azul_estado_29                    ; 166A0
    btst.b  #$2,d7                                      ; 166A4
    beq.b   loc_166B4                                   ; 166A8
    btst.b  #$4,$58(a6)                                 ; 166AA colisao
    bne.w   loc_168AE                                   ; 166B0
loc_166B4:
    moveq   #$20,d0                                     ; 166B4
    move.w  d0,$42(a6)                                  ; 166B6 acel_x
    move.w  d0,$48(a6)                                  ; 166BA acel_z
    andi.w  #$f0,d6                                     ; 166BE
    bne.b   loc_166EE                                   ; 166C2
    subq.b  #$1,$25(a6)                                 ; 166C4
    beq.w   loc_16622                                   ; 166C8
    moveq   #$0,d0                                      ; 166CC
    move.w  d0,$44(a6)                                  ; 166CE alvo_vel_x
    move.w  d0,$4a(a6)                                  ; 166D2 alvo_vel_z
    tst.w   $40(a6)                                     ; 166D6 vel_x
    bne.w   loc_16BF0                                   ; 166DA
    tst.w   $46(a6)                                     ; 166DE vel_z
    bne.w   loc_16BF0                                   ; 166E2
    addq.b  #$1,$24(a6)                                 ; 166E6 duracao_do_passo
    bra.w   loc_16BF0                                   ; 166EA
loc_166EE:
    move.b  #$3c,$25(a6)                                ; 166EE
    move.b  d6,d0                                       ; 166F4
    andi.b  #$c0,d0                                     ; 166F6
    beq.b   loc_16732                                   ; 166FA
    move.b  d6,d0                                       ; 166FC
    andi.b  #$30,d0                                     ; 166FE
    beq.b   loc_16754                                   ; 16702
    moveq   #$16,d0                                     ; 16704
    move.w  d0,$42(a6)                                  ; 16706 acel_x
    move.w  d0,$48(a6)                                  ; 1670A acel_z
    move.w  #$fef0,$44(a6)                              ; 1670E alvo_vel_x
    move.w  #$110,$4a(a6)                               ; 16714 alvo_vel_z
    bset.b  #$4,$c(a6)                                  ; 1671A direcao(b7)/costas(b4)
    btst.b  #$4,d6                                      ; 16720
    bne.b   loc_16764                                   ; 16724
    neg.w   $4a(a6)                                     ; 16726 alvo_vel_z
    bclr.b  #$4,$c(a6)                                  ; 1672A direcao(b7)/costas(b4)
    bra.b   loc_16764                                   ; 16730
loc_16732:
    clr.w   $44(a6)                                     ; 16732 alvo_vel_x
    move.w  #$180,$4a(a6)                               ; 16736 alvo_vel_z
    bset.b  #$4,$c(a6)                                  ; 1673C direcao(b7)/costas(b4)
    btst.b  #$4,d6                                      ; 16742
    bne.b   loc_1677A                                   ; 16746
    neg.w   $4a(a6)                                     ; 16748 alvo_vel_z
    bclr.b  #$4,$c(a6)                                  ; 1674C direcao(b7)/costas(b4)
    bra.b   loc_1677A                                   ; 16752
loc_16754:
    bset.b  #$4,$c(a6)                                  ; 16754 direcao(b7)/costas(b4)
    clr.w   $4a(a6)                                     ; 1675A alvo_vel_z
    move.w  #$fe80,$44(a6)                              ; 1675E alvo_vel_x
loc_16764:
    bset.b  #$7,$c(a6)                                  ; 16764 direcao(b7)/costas(b4)
    btst.b  #$7,d6                                      ; 1676A
    bne.b   loc_1677A                                   ; 1676E
    neg.w   $44(a6)                                     ; 16770 alvo_vel_x
    bclr.b  #$7,$c(a6)                                  ; 16774 direcao(b7)/costas(b4)
loc_1677A:
    lea.l   script_16DE4(pc),a0                         ; 1677A script_16DE4
    btst.b  #$4,$c(a6)                                  ; 1677E direcao(b7)/costas(b4)
    bne.b   loc_1678A                                   ; 16784
    lea.l   script_16E2E(pc),a0                         ; 16786 script_16E2E
loc_1678A:
    move.l  a0,$28(a6)                                  ; 1678A script
    bra.w   loc_16BF0                                   ; 1678E
loc_16792:
    move.b  #$2,$22(a6)                                 ; 16792 estado
    moveq   #$0,d0                                      ; 16798
    move.w  d0,$46(a6)                                  ; 1679A vel_z
    move.w  d0,$4a(a6)                                  ; 1679E alvo_vel_z
    move.b  d0,$23(a6)                                  ; 167A2 passo_do_script
    move.b  #$1,$24(a6)                                 ; 167A6 duracao_do_passo
    lea.l   script_16E78(pc),a0                         ; 167AC script_16E78
    move.l  a0,$28(a6)                                  ; 167B0 script

gilius_no_azul_estado_02:
    bsr.w   sub_165FC                                   ; 167B4
    bcc.w   loc_16A76                                   ; 167B8
    btst.b  #$1,d7                                      ; 167BC
    bne.w   loc_16834                                   ; 167C0
    btst.b  #$2,d7                                      ; 167C4
    beq.b   loc_167E6                                   ; 167C8
    btst.b  #$4,$58(a6)                                 ; 167CA colisao
    beq.b   loc_167E6                                   ; 167D0
    move.w  #$100,d0                                    ; 167D2
    tst.w   $40(a6)                                     ; 167D6 vel_x
    bpl.b   loc_167DE                                   ; 167DA
    neg.w   d0                                          ; 167DC
loc_167DE:
    move.w  d0,$40(a6)                                  ; 167DE vel_x
    bra.w   loc_168A6                                   ; 167E2
loc_167E6:
    move.b  $58(a6),d0                                  ; 167E6 colisao
    andi.w  #$c0,d0                                     ; 167EA
    bne.w   loc_16622                                   ; 167EE
    andi.w  #$f0,d6                                     ; 167F2
    move.w  #$80,$42(a6)                                ; 167F6 acel_x
    cmpi.w  #$80,d6                                     ; 167FC
    beq.b   loc_16824                                   ; 16800
    cmpi.w  #$40,d6                                     ; 16802
    beq.b   loc_16814                                   ; 16806
    lea.l   script_16DE4(pc),a0                         ; 16808 script_16DE4
    move.l  a0,$28(a6)                                  ; 1680C script
    bra.w   loc_1667C                                   ; 16810
loc_16814:
    bclr.b  #$7,$c(a6)                                  ; 16814 direcao(b7)/costas(b4)
    move.w  #$400,$44(a6)                               ; 1681A alvo_vel_x
    bra.w   loc_16BF0                                   ; 16820
loc_16824:
    bset.b  #$7,$c(a6)                                  ; 16824 direcao(b7)/costas(b4)
    move.w  #$fc00,$44(a6)                              ; 1682A alvo_vel_x
    bra.w   loc_16BF0                                   ; 16830
loc_16834:
    move.b  #$3,$22(a6)                                 ; 16834 estado
    move.w  #$fd00,$4c(a6)                              ; 1683A vel_y
    clr.b   $23(a6)                                     ; 16840 passo_do_script
    move.b  #$1,$24(a6)                                 ; 16844 duracao_do_passo
    lea.l   script_16F3C(pc),a0                         ; 1684A script_16F3C
    move.l  a0,$28(a6)                                  ; 1684E script
    bclr.b  #$4,$58(a6)                                 ; 16852 colisao
    clr.b   $25(a6)                                     ; 16858

gilius_no_azul_estado_03:
    btst.b  #$4,$58(a6)                                 ; 1685C colisao
    bne.b   loc_1688E                                   ; 16862
    tst.b   $25(a6)                                     ; 16864
    bne.b   loc_16882                                   ; 16868
    move.b  $58(a6),d0                                  ; 1686A colisao
    andi.w  #$c0,d0                                     ; 1686E
    bne.b   loc_16882                                   ; 16872
    moveq   #$1,d5                                      ; 16874
    move.l  a5,-(a7)                                    ; 16876
    moveq   #$0,d0                                      ; 16878
    movea.l (a7)+,a5                                    ; 1687A
    tst.b   d0                                          ; 1687C
    beq.w   loc_16BF0                                   ; 1687E
loc_16882:
    clr.w   $40(a6)                                     ; 16882 vel_x
    clr.w   $44(a6)                                     ; 16886 alvo_vel_x
    bra.w   loc_16BF0                                   ; 1688A
loc_1688E:
    move.b  #$80,d6                                     ; 1688E
    moveq   #$0,d7                                      ; 16892
    btst.b  #$7,$c(a6)                                  ; 16894 direcao(b7)/costas(b4)
    bne.w   loc_1667C                                   ; 1689A
    move.b  #$40,d6                                     ; 1689E
    bra.w   loc_1667C                                   ; 168A2
loc_168A6:
    move.b  #$5,$22(a6)                                 ; 168A6 estado
    bra.b   loc_168B4                                   ; 168AC
loc_168AE:
    move.b  #$4,$22(a6)                                 ; 168AE estado
loc_168B4:
    lea.l   script_16F56(pc),a0                         ; 168B4 script_16F56
    move.l  a0,$28(a6)                                  ; 168B8 script
    move.b  #$7,$24(a6)                                 ; 168BC duracao_do_passo
    moveq   #$0,d0                                      ; 168C2
    move.b  d0,$23(a6)                                  ; 168C4 passo_do_script
    move.w  d0,$40(a6)                                  ; 168C8 vel_x
    move.w  d0,$42(a6)                                  ; 168CC acel_x
    move.w  d0,$44(a6)                                  ; 168D0 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 168D4 vel_z
    move.w  d0,$48(a6)                                  ; 168D8 acel_z
    move.w  d0,$4a(a6)                                  ; 168DC alvo_vel_z
    bclr.b  #$4,$58(a6)                                 ; 168E0 colisao

gilius_no_azul_estado_04:
    cmpi.b  #$1,$23(a6)                                 ; 168E6 passo_do_script
    bcs.w   loc_16BF0                                   ; 168EC
    bne.b   loc_1693C                                   ; 168F0
    cmpi.b  #$1,$24(a6)                                 ; 168F2 duracao_do_passo
    bne.w   loc_16BF0                                   ; 168F8
    move.w  #$fa00,d0                                   ; 168FC
    cmpi.b  #$4,$22(a6)                                 ; 16900 estado
    beq.b   loc_1690C                                   ; 16906
    move.w  #$f800,d0                                   ; 16908
loc_1690C:
    move.w  d0,$4c(a6)                                  ; 1690C vel_y
    andi.w  #$c0,d6                                     ; 16910
    beq.w   loc_16BF0                                   ; 16914
    move.w  #$ff00,d1                                   ; 16918
    bset.b  #$7,$c(a6)                                  ; 1691C direcao(b7)/costas(b4)
    btst.b  #$7,d6                                      ; 16922
    bne.b   loc_16930                                   ; 16926
    bclr.b  #$7,$c(a6)                                  ; 16928 direcao(b7)/costas(b4)
    neg.w   d1                                          ; 1692E
loc_16930:
    move.w  d1,$40(a6)                                  ; 16930 vel_x
    move.w  d1,$44(a6)                                  ; 16934 alvo_vel_x
    bra.w   loc_16BF0                                   ; 16938
loc_1693C:
    btst.b  #$4,$58(a6)                                 ; 1693C colisao
    bne.b   loc_1698E                                   ; 16942
    move.b  #$ff,$24(a6)                                ; 16944 duracao_do_passo
    move.b  #$2,$23(a6)                                 ; 1694A passo_do_script
    tst.b   $4c(a6)                                     ; 16950 vel_y
    bmi.b   loc_1695C                                   ; 16954
    move.b  #$3,$23(a6)                                 ; 16956 passo_do_script
loc_1695C:
    clr.w   $44(a6)                                     ; 1695C alvo_vel_x
    move.w  #$10,$42(a6)                                ; 16960 acel_x
    andi.w  #$c0,d6                                     ; 16966
    beq.w   loc_16BF0                                   ; 1696A
    move.w  #$ff00,d1                                   ; 1696E
    bset.b  #$7,$c(a6)                                  ; 16972 direcao(b7)/costas(b4)
    btst.b  #$7,d6                                      ; 16978
    bne.b   loc_16986                                   ; 1697C
    bclr.b  #$7,$c(a6)                                  ; 1697E direcao(b7)/costas(b4)
    neg.w   d1                                          ; 16984
loc_16986:
    move.w  d1,$44(a6)                                  ; 16986 alvo_vel_x
    bra.w   loc_16BF0                                   ; 1698A
loc_1698E:
    cmpi.b  #$4,$23(a6)                                 ; 1698E passo_do_script
    beq.b   loc_169BE                                   ; 16994
    move.b  #$4,$22(a6)                                 ; 16996 estado
    lea.l   script_16F56(pc),a0                         ; 1699C script_16F56
    move.l  a0,$28(a6)                                  ; 169A0 script
    move.b  #$4,$23(a6)                                 ; 169A4 passo_do_script
    move.b  #$7,$24(a6)                                 ; 169AA duracao_do_passo
    moveq   #$0,d0                                      ; 169B0
    move.w  d0,$40(a6)                                  ; 169B2 vel_x
    move.w  d0,$42(a6)                                  ; 169B6 acel_x
    move.w  d0,$44(a6)                                  ; 169BA alvo_vel_x
loc_169BE:
    cmpi.b  #$1,$24(a6)                                 ; 169BE duracao_do_passo
    beq.w   loc_16622                                   ; 169C4
    bra.w   loc_16BF0                                   ; 169C8

gilius_no_azul_estado_29:
    lea.l   tabela_de_alcance_dos_golpes_gilius_no_azul(pc),a1; 169CC tabela_de_alcance_dos_golpes_gilius_no_azul
    jsr     jogador_escolhe_ataque.l                    ; 169D0 Jogador: testa os inimigos e escolhe o golpe conforme distancia e estado do alvo.
    lea.l   tabela_de_golpes_gilius_no_azul(pc),a0      ; 169D6 tabela_de_golpes_gilius_no_azul
    add.w   d3,d3                                       ; 169DA
    add.w   d3,d3                                       ; 169DC
    movea.l (a0,d3.w),a0                                ; 169DE
    jmp     (a0)                                        ; 169E2

gilius_no_azul_golpe_0:
    move.b  #$16,$22(a6)                                ; 169E4 estado
    lea.l   script_16EC2(pc),a0                         ; 169EA script_16EC2
loc_169EE:
    move.l  a0,$28(a6)                                  ; 169EE script
    move.b  #$1,$24(a6)                                 ; 169F2 duracao_do_passo
    moveq   #$0,d0                                      ; 169F8
    move.b  d0,$23(a6)                                  ; 169FA passo_do_script
    move.w  d0,$40(a6)                                  ; 169FE vel_x
    move.w  d0,$42(a6)                                  ; 16A02 acel_x
    move.w  d0,$44(a6)                                  ; 16A06 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 16A0A vel_z
    move.w  d0,$48(a6)                                  ; 16A0E acel_z
    move.w  d0,$4a(a6)                                  ; 16A12 alvo_vel_z

gilius_no_azul_estado_20:
    tst.b   $23(a6)                                     ; 16A16 passo_do_script
    bne.w   loc_16A58                                   ; 16A1A
    cmpi.b  #$2,$24(a6)                                 ; 16A1E duracao_do_passo
    bcs.w   loc_16BF0                                   ; 16A24
    beq.w   loc_16622                                   ; 16A28
    bsr.w   sub_165FC                                   ; 16A2C
    bcc.w   loc_16A76                                   ; 16A30
    btst.b  #$1,d7                                      ; 16A34
    bne.w   gilius_no_azul_estado_29                    ; 16A38
    btst.b  #$2,d7                                      ; 16A3C
    beq.b   loc_16A4C                                   ; 16A40
    btst.b  #$4,$58(a6)                                 ; 16A42 colisao
    bne.w   loc_168AE                                   ; 16A48
loc_16A4C:
    andi.w  #$f0,d6                                     ; 16A4C
    bne.w   loc_1667C                                   ; 16A50
    bra.w   loc_16BF0                                   ; 16A54
loc_16A58:
    cmpi.b  #$3,$23(a6)                                 ; 16A58 passo_do_script
    bne.w   loc_16BF0                                   ; 16A5E
    cmpi.b  #$1,$24(a6)                                 ; 16A62 duracao_do_passo
    bne.w   loc_16BF0                                   ; 16A68
    jsr     sub_2EC90.l                                 ; 16A6C
    bra.w   loc_16BF0                                   ; 16A72
loc_16A76:
    move.b  #$3,$ec9f.w                                 ; 16A76 magia_em_curso
    move.b  $ed09.w,$eca1.w                             ; 16A7C
    move.b  #$1f,$22(a6)                                ; 16A82 estado
    lea.l   script_16D80(pc),a0                         ; 16A88 script_16D80
    bra.w   loc_169EE                                   ; 16A8C

gilius_no_azul_estado_31:
    tst.b   $ec9f.w                                     ; 16A90 magia_em_curso
    bne.w   loc_16BF0                                   ; 16A94
    clr.b   $30(a5)                                     ; 16A98
    bra.w   loc_16622                                   ; 16A9C

sub_16AA0:
    move.b  #$b,$22(a6)                                 ; 16AA0 estado
    lea.l   script_17004(pc),a0                         ; 16AA6 script_17004
    move.b  #$ff,$79(a6)                                ; 16AAA golpe_recebido
    clr.b   $7a(a6)                                     ; 16AB0
    bra.b   loc_16ADA                                   ; 16AB4

gilius_no_azul_reacao_00:
    moveq   #-$6b,d0                                    ; 16AB6
    jsr     toca_som.l                                  ; 16AB8 Poe o comando D0 na fila $EC40.
    jsr     sub_2E498.l                                 ; 16ABE
    jmp     sub_1440C.l                                 ; 16AC4
    move.b  #$6,$22(a6)                                 ; 16ACA estado
    lea.l   script_16FB0(pc),a0                         ; 16AD0 script_16FB0
    move.b  #$ff,$79(a6)                                ; 16AD4 golpe_recebido
loc_16ADA:
    move.b  $79(a6),$7b(a6)                             ; 16ADA golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                     ; 16AE0 golpe_recebido
    move.l  a0,$28(a6)                                  ; 16AE4 script
    clr.b   $23(a6)                                     ; 16AE8 passo_do_script
    move.b  #$1,$24(a6)                                 ; 16AEC duracao_do_passo
    moveq   #$0,d0                                      ; 16AF2
    move.w  d0,$40(a6)                                  ; 16AF4 vel_x
    move.w  d0,$44(a6)                                  ; 16AF8 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 16AFC vel_z
    move.w  d0,$4a(a6)                                  ; 16B00 alvo_vel_z
    move.b  $7a(a6),d0                                  ; 16B04
    jmp     desconta_energia.l                          ; 16B08

gilius_no_azul_estado_06:
    tst.b   $23(a6)                                     ; 16B0E passo_do_script
    bne.w   loc_16BF0                                   ; 16B12
    cmpi.b  #$2,$24(a6)                                 ; 16B16 duracao_do_passo
    bne.w   loc_16BF0                                   ; 16B1C
    clr.b   $7b(a6)                                     ; 16B20 vulnerabilidade
    bra.w   loc_16622                                   ; 16B24
    tst.b   $70(a6)                                     ; 16B28 energia
    beq.w   sub_16B80                                   ; 16B2C
    move.b  #$ff,$7b(a6)                                ; 16B30 vulnerabilidade
    clr.b   $79(a6)                                     ; 16B36 golpe_recebido
    move.b  #$12,$22(a6)                                ; 16B3A estado
    lea.l   script_1703E(pc),a0                         ; 16B40 script_1703E
    move.l  a0,$28(a6)                                  ; 16B44 script
    clr.b   $23(a6)                                     ; 16B48 passo_do_script
    move.b  #$1,$24(a6)                                 ; 16B4C duracao_do_passo
    moveq   #$0,d0                                      ; 16B52
    move.w  d0,$40(a6)                                  ; 16B54 vel_x
    move.w  d0,$44(a6)                                  ; 16B58 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 16B5C vel_z
    move.w  d0,$4a(a6)                                  ; 16B60 alvo_vel_z
    rts                                                 ; 16B64

gilius_no_azul_estado_18:
    tst.b   $23(a6)                                     ; 16B66 passo_do_script
    bne.w   loc_16BF0                                   ; 16B6A
    cmpi.b  #$2,$24(a6)                                 ; 16B6E duracao_do_passo
    bne.w   loc_16BF0                                   ; 16B74
    clr.b   $7b(a6)                                     ; 16B78 vulnerabilidade
    bra.w   loc_16622                                   ; 16B7C

sub_16B80:
    jsr     sub_0A824.l                                 ; 16B80
    clr.b   $70(a6)                                     ; 16B86 energia
    move.b  #$ff,$7b(a6)                                ; 16B8A vulnerabilidade
    clr.b   $79(a6)                                     ; 16B90 golpe_recebido
    move.b  #$13,$22(a6)                                ; 16B94 estado
    lea.l   script_1703E(pc),a0                         ; 16B9A script_1703E
    move.l  a0,$28(a6)                                  ; 16B9E script
    clr.b   $23(a6)                                     ; 16BA2 passo_do_script
    move.b  #$1,$24(a6)                                 ; 16BA6 duracao_do_passo
    moveq   #$0,d0                                      ; 16BAC
    move.w  d0,$40(a6)                                  ; 16BAE vel_x
    move.w  d0,$44(a6)                                  ; 16BB2 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 16BB6 vel_z
    move.w  d0,$4a(a6)                                  ; 16BBA alvo_vel_z
    rts                                                 ; 16BBE

gilius_no_azul_estado_19:
    tst.b   $23(a6)                                     ; 16BC0 passo_do_script
    bne.w   loc_16BF0                                   ; 16BC4
    cmpi.b  #$2,$24(a6)                                 ; 16BC8 duracao_do_passo
    bne.w   loc_16BF0                                   ; 16BCE
    jsr     libera_paleta.l                             ; 16BD2 Libera a linha de paleta do objeto.
    clr.b   $7b(a6)                                     ; 16BD8 vulnerabilidade
    movea.w $1c(a5),a0                                  ; 16BDC
    bset.b  #$5,(a0)                                    ; 16BE0
    jsr     oculta_sprite.l                             ; 16BE4 Marca o registro de sprite como escondido.
    clr.w   $0.w(a6)                                    ; 16BEA flags
    rts                                                 ; 16BEE
loc_16BF0:
    jsr     acelera_x.l                                 ; 16BF0 Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z.l                                 ; 16BF6 Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade.l                                 ; 16BFC Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao.l                           ; 16C02 Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     sub_0AF7A.l                                 ; 16C08
    jsr     colisao_cenario.l                           ; 16C0E Compara com o mapa de alturas.
    jsr     script_com_caixa_salvando.l                 ; 16C14 Salva a posicao base e cai em $BD66.
    jsr     aplica_golpe.l                              ; 16C1A Colisao golpe contra corpo; escreve +$79 no alvo.
    tst.b   d0                                          ; 16C20
    beq.b   loc_16C32                                   ; 16C22
    cmpi.b  #$3,$22(a6)                                 ; 16C24 estado
    bne.b   loc_16C32                                   ; 16C2A
    move.b  #$1,$25(a6)                                 ; 16C2C
loc_16C32:
    jmp     desenha_base_centro.l                       ; 16C32
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 16C38
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 16C48
tabela_de_estados_gilius_no_azul:
    dc.l    gilius_no_azul_estado_00
    dc.l    gilius_no_azul_estado_01
    dc.l    gilius_no_azul_estado_02
    dc.l    gilius_no_azul_estado_03
    dc.l    gilius_no_azul_estado_04
    dc.l    gilius_no_azul_estado_04
    dc.l    gilius_no_azul_estado_06
    dc.l    gilius_no_azul_estado_06
    dc.l    gilius_no_azul_estado_06
    dc.l    gilius_no_azul_estado_06
    dc.l    gilius_no_azul_estado_06
    dc.l    gilius_no_azul_estado_06
    dc.l    gilius_no_azul_estado_06
    dc.l    gilius_no_azul_estado_06
    dc.l    gilius_no_azul_estado_06
    dc.l    gilius_no_azul_estado_06
    dc.l    gilius_no_azul_estado_06
    dc.l    gilius_no_azul_estado_06
    dc.l    gilius_no_azul_estado_18
    dc.l    gilius_no_azul_estado_19
    dc.l    gilius_no_azul_estado_20
    dc.l    gilius_no_azul_estado_20
    dc.l    gilius_no_azul_estado_20
    dc.l    gilius_no_azul_estado_20
    dc.l    gilius_no_azul_estado_20
    dc.l    gilius_no_azul_estado_20
    dc.l    gilius_no_azul_estado_20
    dc.l    gilius_no_azul_estado_20
    dc.l    gilius_no_azul_estado_20
    dc.l    gilius_no_azul_estado_29
    dc.l    gilius_no_azul_estado_29
    dc.l    gilius_no_azul_estado_31
tabela_de_reacoes_gilius_no_azul:
    dc.l    gilius_no_azul_reacao_00
    dc.l    gilius_no_azul_reacao_00
    dc.l    gilius_no_azul_reacao_00
    dc.l    gilius_no_azul_reacao_00
    dc.l    gilius_no_azul_reacao_00
    dc.l    gilius_no_azul_reacao_00
    dc.l    gilius_no_azul_reacao_00
    dc.l    gilius_no_azul_reacao_00
    dc.l    gilius_no_azul_reacao_00
    dc.l    gilius_no_azul_reacao_00
    dc.l    gilius_no_azul_reacao_00
    dc.l    gilius_no_azul_reacao_00
tabela_de_alcance_dos_golpes_gilius_no_azul:
    dc.w    $0001,$6EC2,$0001,$6EC2,$0001,$6EC2,$0001,$6EC2; 16D00
    dc.w    $0001,$6EC2,$0001,$6EC2,$0001,$6EC2         ; 16D10
tabela_de_golpes_gilius_no_azul:
    dc.l    gilius_no_azul_golpe_0
    dc.l    gilius_no_azul_golpe_0
    dc.l    gilius_no_azul_golpe_0
    dc.l    gilius_no_azul_golpe_0
    dc.l    gilius_no_azul_golpe_0
    dc.l    gilius_no_azul_golpe_0
    dc.l    gilius_no_azul_golpe_0
    dc.w    $0000,$0000,$0100,$0000,$FF00,$0000,$0000,$0000; 16D38
    dc.w    $0000,$FF00,$00B5,$FF4B,$FF4B,$FF4B,$0000,$0000; 16D48
    dc.w    $0000,$0100,$00B5,$00B5,$FF4B,$00B5,$0000,$0000; 16D58
    dc.w    $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000; 16D68
    dc.w    $0000,$00FF,$0000,$0000                     ; 16D78
script_16D80:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $FF,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 255 dx 5 dy 0 quadro 637
    dc.b    $06,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 6 dx 5 dy 0 quadro 637
    dc.b    $FF,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 255 dx 5 dy 0 quadro 637
    dc.b    $FF,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 255 dx 5 dy 0 quadro 637
    dc.w    $843D,$0400,$843C,$0100,$843D,$0400,$843D,$0400; 16DB2
    dc.w    $0000,$00FF,$0000,$0000                     ; 16DC2
script_16DCA:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $06,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 6 dx -6 dy 0 quadro 625
    dc.w    $83B0,$0DE8,$0000,$00FF,$0000,$0000         ; 16DD8
script_16DE4:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$00,$0A,$00,$0B,$EA,$02,$B9,$F5,$02,$65     ; dur 6 dx 10 dy 11 quadro 613
    dc.b    $06,$01,$00,$09,$00,$0C,$EB,$03,$B8,$F4,$02,$66     ; dur 6 dx 9 dy 12 quadro 614
    dc.b    $06,$01,$00,$06,$00,$02,$EE,$06,$C2,$FE,$02,$67     ; dur 6 dx 6 dy 2 quadro 615
    dc.b    $06,$01,$00,$07,$00,$03,$ED,$05,$C1,$FD,$02,$68     ; dur 6 dx 7 dy 3 quadro 616
    dc.w    $83AE,$03E3,$83AE,$04E3,$83AE,$07EC,$83AE,$06EC; 16E16
    dc.w    $0000,$00FF,$0000,$0000                     ; 16E26
script_16E2E:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$69     ; dur 6 dx -5 dy 0 quadro 617
    dc.b    $06,$01,$FF,$FA,$00,$05,$FA,$12,$BF,$FB,$02,$6A     ; dur 6 dx -6 dy 5 quadro 618
    dc.b    $06,$01,$00,$04,$00,$03,$F0,$08,$C1,$FD,$02,$6B     ; dur 6 dx 4 dy 3 quadro 619
    dc.b    $06,$01,$FF,$FC,$00,$03,$F8,$10,$C1,$FD,$02,$6C     ; dur 6 dx -4 dy 3 quadro 620
    dc.w    $83AF,$06EE,$83AF,$07EA,$83AF,$FDEB,$83AF,$05EC; 16E60
    dc.w    $0000,$00FF,$0000,$0000                     ; 16E70
script_16E78:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $04,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$6D     ; dur 4 dx 2 dy 0 quadro 621
    dc.b    $04,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$6E     ; dur 4 dx -5 dy 0 quadro 622
    dc.b    $04,$01,$FF,$FE,$FF,$FE,$F6,$0E,$C6,$02,$02,$6F     ; dur 4 dx -2 dy -2 quadro 623
    dc.b    $04,$01,$FF,$FB,$FF,$FE,$F9,$11,$C6,$02,$02,$70     ; dur 4 dx -5 dy -2 quadro 624
    dc.w    $83B0,$05E8,$83B0,$0CE6,$83B0,$09EA,$83B0,$0CE8; 16EAA
    dc.w    $0508,$0005,$3060,$E8FE                     ; 16EBA
script_16EC2:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $08,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 8 dx -6 dy 0 quadro 625
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 4 dx -6 dy 0 quadro 625
    dc.b    $04,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$75     ; dur 4 dx -4 dy 0 quadro 629
    dc.b    $04,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$76     ; dur 4 dx -4 dy 0 quadro 630
    dc.b    $04,$01,$FF,$FE,$00,$00,$F6,$0E,$C4,$00,$02,$77     ; dur 4 dx -2 dy 0 quadro 631
    dc.b    $1A,$01,$FF,$FE,$00,$00,$F6,$0E,$C4,$00,$02,$77     ; dur 26 dx -2 dy 0 quadro 631
    dc.b    $02,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 2 dx -6 dy 0 quadro 625
    dc.w    $83B0,$0DE8,$83B0,$0DE8,$83B0,$0AE8,$83B0,$0AE7; 16F18
    dc.w    $83B0,$0AE9,$83B0,$0AE9,$83B0,$0DE8,$0504,$0000; 16F28
    dc.w    $0034,$D0F0                                 ; 16F38
script_16F3C:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $FF,$01,$00,$00,$FF,$FC,$F4,$0C,$C8,$04,$02,$7C     ; dur 255 dx 0 dy -4 quadro 636
    dc.w    $83B0,$07EC,$0000,$00FF,$0000,$0000         ; 16F4A
script_16F56:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 2 dx 13 dy 0 quadro 634
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 2 dx 13 dy 0 quadro 634
    dc.b    $3C,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 60 dx 13 dy 0 quadro 634
    dc.b    $3C,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$7B     ; dur 60 dx 2 dy 0 quadro 635
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 2 dx 13 dy 0 quadro 634
    dc.w    $83B1,$FADC,$83B1,$FADC,$83B1,$FADC,$83B1,$05D8; 16F94
    dc.w    $83B1,$FADC,$0000,$00FF,$0000,$0000         ; 16FA4
script_16FB0:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $1E,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 30 dx -6 dy 0 quadro 625
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 4 dx -6 dy 0 quadro 625
    dc.b    $04,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$78     ; dur 4 dx -4 dy 0 quadro 632
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$79     ; dur 4 dx -6 dy 0 quadro 633
    dc.b    $08,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$79     ; dur 8 dx -6 dy 0 quadro 633
    dc.b    $0C,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$78     ; dur 12 dx -4 dy 0 quadro 632
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 16FFA
script_17004:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $0A,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 10 dx -6 dy 0 quadro 625
    dc.b    $0C,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 12 dx 5 dy 0 quadro 637
    dc.b    $0C,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 12 dx 5 dy 0 quadro 637
    dc.w    $83B0,$0DE8,$83B2,$F200,$83B3,$EE00,$0000,$00FF; 1702A
    dc.w    $0000,$0000                                 ; 1703A
script_1703E:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 8 dx 5 dy 0 quadro 637
    dc.w    $FFFF,$4E71,$4E71                           ; 1704C

sub_17052:
    lea.l   sub_170A4(pc),a0                            ; 17052
    move.l  a0,$2(a6)                                   ; 17056 manipulador
    move.w  #$f40c,$52(a6)                              ; 1705A
    move.b  #$44,$b(a6)                                 ; 17060 paleta
    move.b  #$1,$24(a6)                                 ; 17066 duracao_do_passo
    move.b  #$10,$73(a6)                                ; 1706C golpes_que_da
    move.b  #$30,$72(a6)                                ; 17072 golpes_que_recebe
    bsr.w   sub_175D6                                   ; 17078
    jsr     libera_paleta.l                             ; 1707C Libera a linha de paleta do objeto.
    jsr     aloca_paleta.l                              ; 17082 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    move.l  a6,-(a7)                                    ; 17088
    lea.l   $80(a6),a6                                  ; 1708A objeto_acoplado
    jsr     libera_paleta.l                             ; 1708E Libera a linha de paleta do objeto.
    jsr     aloca_paleta.l                              ; 17094 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    movea.l (a7)+,a6                                    ; 1709A
    moveq   #$15,d0                                     ; 1709C
    jmp     monta_cavaleiro.l                           ; 1709E

sub_170A4:
    tst.b   $ec9f.w                                     ; 170A4 magia_em_curso
    beq.b   loc_170B8                                   ; 170A8
    cmpi.b  #$3,$ec9f.w                                 ; 170AA magia_em_curso
    beq.b   loc_170B8                                   ; 170B0
    jmp     desenha_base_centro.l                       ; 170B2
loc_170B8:
    jsr     restaura_posicao.l                          ; 170B8 Volta a posicao base antes do deslocamento do script.
    bclr.b  #$7,$d(a6)                                  ; 170BE
    movea.w $38(a6),a5                                  ; 170C4 registro_de_ia
    tst.b   $79(a6)                                     ; 170C8 golpe_recebido
    beq.b   loc_170E4                                   ; 170CC
    lea.l   tabela_de_reacoes_gilius_no_vermelho(pc),a0 ; 170CE tabela_de_reacoes_gilius_no_vermelho
    moveq   #$0,d0                                      ; 170D2
    move.b  $79(a6),d0                                  ; 170D4 golpe_recebido
    subq.w  #$1,d0                                      ; 170D8
    add.w   d0,d0                                       ; 170DA
    add.w   d0,d0                                       ; 170DC
    movea.l (a0,d0.w),a0                                ; 170DE
    jsr     (a0)                                        ; 170E2
loc_170E4:
    btst.b  #$3,$0.w(a6)                                ; 170E4 flags
    bne.b   loc_17108                                   ; 170EA
    cmpi.b  #$13,$22(a6)                                ; 170EC estado
    beq.b   loc_17108                                   ; 170F2
    cmpi.w  #$1500,$54(a6)                              ; 170F4 altura_do_chao
    bcs.b   loc_17108                                   ; 170FA
    cmpi.w  #$1400,$18(a6)                              ; 170FC y
    bcs.b   loc_17108                                   ; 17102
    bsr.w   sub_176B6                                   ; 17104
loc_17108:
    move.b  $1e(a5),d6                                  ; 17108
    move.b  $20(a5),d7                                  ; 1710C
    not.b   d7                                          ; 17110
    and.b   d6,d7                                       ; 17112
    lea.l   tabela_de_estados_gilius_no_vermelho(pc),a0 ; 17114 tabela_de_estados_gilius_no_vermelho
    moveq   #$0,d0                                      ; 17118
    move.b  $22(a6),d0                                  ; 1711A estado
    add.w   d0,d0                                       ; 1711E
    add.w   d0,d0                                       ; 17120
    movea.l (a0,d0.w),a0                                ; 17122
    jmp     (a0)                                        ; 17126

sub_17128:
    btst.b  #$0,d7                                      ; 17128
    beq.b   loc_17148                                   ; 1712C
    btst.b  #$4,$58(a6)                                 ; 1712E colisao
    beq.b   loc_17148                                   ; 17134
    tst.b   $30(a5)                                     ; 17136
    beq.b   loc_17148                                   ; 1713A
    tst.b   $ec9f.w                                     ; 1713C magia_em_curso
    bne.b   loc_17148                                   ; 17140
    jmp     magia_gilius.l                              ; 17142
loc_17148:
    move.w  #$1,ccr                                     ; 17148
    rts                                                 ; 1714C
loc_1714E:
    move.b  #$0,$22(a6)                                 ; 1714E estado
    lea.l   script_17900(pc),a0                         ; 17154 script_17900
    move.l  a0,$28(a6)                                  ; 17158 script
    clr.b   $23(a6)                                     ; 1715C passo_do_script
    move.b  #$1,$24(a6)                                 ; 17160 duracao_do_passo
    moveq   #$0,d0                                      ; 17166
    move.w  d0,$40(a6)                                  ; 17168 vel_x
    move.w  d0,$44(a6)                                  ; 1716C alvo_vel_x
    move.w  d0,$46(a6)                                  ; 17170 vel_z
    move.w  d0,$4a(a6)                                  ; 17174 alvo_vel_z
    moveq   #$0,d6                                      ; 17178
    moveq   #$0,d7                                      ; 1717A

gilius_no_vermelho_estado_00:
    bsr.w   sub_17128                                   ; 1717C
    bcc.w   loc_175AC                                   ; 17180
    btst.b  #$1,d7                                      ; 17184
    bne.w   gilius_no_vermelho_estado_29                ; 17188
    btst.b  #$2,d7                                      ; 1718C
    beq.b   loc_1719C                                   ; 17190
    btst.b  #$4,$58(a6)                                 ; 17192 colisao
    bne.w   loc_173DA                                   ; 17198
loc_1719C:
    andi.w  #$f0,d6                                     ; 1719C
    bne.w   loc_171A8                                   ; 171A0
    bra.w   loc_17726                                   ; 171A4
loc_171A8:
    move.b  #$1,$22(a6)                                 ; 171A8 estado
    clr.b   $23(a6)                                     ; 171AE passo_do_script
    move.b  #$1,$24(a6)                                 ; 171B2 duracao_do_passo

gilius_no_vermelho_estado_01:
    bsr.w   sub_17128                                   ; 171B8
    bcc.w   loc_175AC                                   ; 171BC
    tst.b   $2d(a5)                                     ; 171C0
    bne.w   loc_172BE                                   ; 171C4
    btst.b  #$1,d7                                      ; 171C8
    bne.w   gilius_no_vermelho_estado_29                ; 171CC
    btst.b  #$2,d7                                      ; 171D0
    beq.b   loc_171E0                                   ; 171D4
    btst.b  #$4,$58(a6)                                 ; 171D6 colisao
    bne.w   loc_173DA                                   ; 171DC
loc_171E0:
    moveq   #$20,d0                                     ; 171E0
    move.w  d0,$42(a6)                                  ; 171E2 acel_x
    move.w  d0,$48(a6)                                  ; 171E6 acel_z
    andi.w  #$f0,d6                                     ; 171EA
    bne.b   loc_1721A                                   ; 171EE
    subq.b  #$1,$25(a6)                                 ; 171F0
    beq.w   loc_1714E                                   ; 171F4
    moveq   #$0,d0                                      ; 171F8
    move.w  d0,$44(a6)                                  ; 171FA alvo_vel_x
    move.w  d0,$4a(a6)                                  ; 171FE alvo_vel_z
    tst.w   $40(a6)                                     ; 17202 vel_x
    bne.w   loc_17726                                   ; 17206
    tst.w   $46(a6)                                     ; 1720A vel_z
    bne.w   loc_17726                                   ; 1720E
    addq.b  #$1,$24(a6)                                 ; 17212 duracao_do_passo
    bra.w   loc_17726                                   ; 17216
loc_1721A:
    move.b  #$3c,$25(a6)                                ; 1721A
    move.b  d6,d0                                       ; 17220
    andi.b  #$c0,d0                                     ; 17222
    beq.b   loc_1725E                                   ; 17226
    move.b  d6,d0                                       ; 17228
    andi.b  #$30,d0                                     ; 1722A
    beq.b   loc_17280                                   ; 1722E
    moveq   #$16,d0                                     ; 17230
    move.w  d0,$42(a6)                                  ; 17232 acel_x
    move.w  d0,$48(a6)                                  ; 17236 acel_z
    move.w  #$fef0,$44(a6)                              ; 1723A alvo_vel_x
    move.w  #$110,$4a(a6)                               ; 17240 alvo_vel_z
    bset.b  #$4,$c(a6)                                  ; 17246 direcao(b7)/costas(b4)
    btst.b  #$4,d6                                      ; 1724C
    bne.b   loc_17290                                   ; 17250
    neg.w   $4a(a6)                                     ; 17252 alvo_vel_z
    bclr.b  #$4,$c(a6)                                  ; 17256 direcao(b7)/costas(b4)
    bra.b   loc_17290                                   ; 1725C
loc_1725E:
    clr.w   $44(a6)                                     ; 1725E alvo_vel_x
    move.w  #$180,$4a(a6)                               ; 17262 alvo_vel_z
    bset.b  #$4,$c(a6)                                  ; 17268 direcao(b7)/costas(b4)
    btst.b  #$4,d6                                      ; 1726E
    bne.b   loc_172A6                                   ; 17272
    neg.w   $4a(a6)                                     ; 17274 alvo_vel_z
    bclr.b  #$4,$c(a6)                                  ; 17278 direcao(b7)/costas(b4)
    bra.b   loc_172A6                                   ; 1727E
loc_17280:
    bset.b  #$4,$c(a6)                                  ; 17280 direcao(b7)/costas(b4)
    clr.w   $4a(a6)                                     ; 17286 alvo_vel_z
    move.w  #$fe80,$44(a6)                              ; 1728A alvo_vel_x
loc_17290:
    bset.b  #$7,$c(a6)                                  ; 17290 direcao(b7)/costas(b4)
    btst.b  #$7,d6                                      ; 17296
    bne.b   loc_172A6                                   ; 1729A
    neg.w   $44(a6)                                     ; 1729C alvo_vel_x
    bclr.b  #$7,$c(a6)                                  ; 172A0 direcao(b7)/costas(b4)
loc_172A6:
    lea.l   script_1791A(pc),a0                         ; 172A6 script_1791A
    btst.b  #$4,$c(a6)                                  ; 172AA direcao(b7)/costas(b4)
    bne.b   loc_172B6                                   ; 172B0
    lea.l   script_17964(pc),a0                         ; 172B2 script_17964
loc_172B6:
    move.l  a0,$28(a6)                                  ; 172B6 script
    bra.w   loc_17726                                   ; 172BA
loc_172BE:
    move.b  #$2,$22(a6)                                 ; 172BE estado
    moveq   #$0,d0                                      ; 172C4
    move.w  d0,$46(a6)                                  ; 172C6 vel_z
    move.w  d0,$4a(a6)                                  ; 172CA alvo_vel_z
    move.b  d0,$23(a6)                                  ; 172CE passo_do_script
    move.b  #$1,$24(a6)                                 ; 172D2 duracao_do_passo
    lea.l   script_179AE(pc),a0                         ; 172D8 script_179AE
    move.l  a0,$28(a6)                                  ; 172DC script

gilius_no_vermelho_estado_02:
    bsr.w   sub_17128                                   ; 172E0
    bcc.w   loc_175AC                                   ; 172E4
    btst.b  #$1,d7                                      ; 172E8
    bne.w   loc_17360                                   ; 172EC
    btst.b  #$2,d7                                      ; 172F0
    beq.b   loc_17312                                   ; 172F4
    btst.b  #$4,$58(a6)                                 ; 172F6 colisao
    beq.b   loc_17312                                   ; 172FC
    move.w  #$100,d0                                    ; 172FE
    tst.w   $40(a6)                                     ; 17302 vel_x
    bpl.b   loc_1730A                                   ; 17306
    neg.w   d0                                          ; 17308
loc_1730A:
    move.w  d0,$40(a6)                                  ; 1730A vel_x
    bra.w   loc_173D2                                   ; 1730E
loc_17312:
    move.b  $58(a6),d0                                  ; 17312 colisao
    andi.w  #$c0,d0                                     ; 17316
    bne.w   loc_1714E                                   ; 1731A
    andi.w  #$f0,d6                                     ; 1731E
    move.w  #$80,$42(a6)                                ; 17322 acel_x
    cmpi.w  #$80,d6                                     ; 17328
    beq.b   loc_17350                                   ; 1732C
    cmpi.w  #$40,d6                                     ; 1732E
    beq.b   loc_17340                                   ; 17332
    lea.l   script_1791A(pc),a0                         ; 17334 script_1791A
    move.l  a0,$28(a6)                                  ; 17338 script
    bra.w   loc_171A8                                   ; 1733C
loc_17340:
    bclr.b  #$7,$c(a6)                                  ; 17340 direcao(b7)/costas(b4)
    move.w  #$400,$44(a6)                               ; 17346 alvo_vel_x
    bra.w   loc_17726                                   ; 1734C
loc_17350:
    bset.b  #$7,$c(a6)                                  ; 17350 direcao(b7)/costas(b4)
    move.w  #$fc00,$44(a6)                              ; 17356 alvo_vel_x
    bra.w   loc_17726                                   ; 1735C
loc_17360:
    move.b  #$3,$22(a6)                                 ; 17360 estado
    move.w  #$fd00,$4c(a6)                              ; 17366 vel_y
    clr.b   $23(a6)                                     ; 1736C passo_do_script
    move.b  #$1,$24(a6)                                 ; 17370 duracao_do_passo
    lea.l   script_17A72(pc),a0                         ; 17376 script_17A72
    move.l  a0,$28(a6)                                  ; 1737A script
    bclr.b  #$4,$58(a6)                                 ; 1737E colisao
    clr.b   $25(a6)                                     ; 17384

gilius_no_vermelho_estado_03:
    btst.b  #$4,$58(a6)                                 ; 17388 colisao
    bne.b   loc_173BA                                   ; 1738E
    tst.b   $25(a6)                                     ; 17390
    bne.b   loc_173AE                                   ; 17394
    move.b  $58(a6),d0                                  ; 17396 colisao
    andi.w  #$c0,d0                                     ; 1739A
    bne.b   loc_173AE                                   ; 1739E
    moveq   #$1,d5                                      ; 173A0
    move.l  a5,-(a7)                                    ; 173A2
    moveq   #$0,d0                                      ; 173A4
    movea.l (a7)+,a5                                    ; 173A6
    tst.b   d0                                          ; 173A8
    beq.w   loc_17726                                   ; 173AA
loc_173AE:
    clr.w   $40(a6)                                     ; 173AE vel_x
    clr.w   $44(a6)                                     ; 173B2 alvo_vel_x
    bra.w   loc_17726                                   ; 173B6
loc_173BA:
    move.b  #$80,d6                                     ; 173BA
    moveq   #$0,d7                                      ; 173BE
    btst.b  #$7,$c(a6)                                  ; 173C0 direcao(b7)/costas(b4)
    bne.w   loc_171A8                                   ; 173C6
    move.b  #$40,d6                                     ; 173CA
    bra.w   loc_171A8                                   ; 173CE
loc_173D2:
    move.b  #$5,$22(a6)                                 ; 173D2 estado
    bra.b   loc_173E0                                   ; 173D8
loc_173DA:
    move.b  #$4,$22(a6)                                 ; 173DA estado
loc_173E0:
    lea.l   script_17A8C(pc),a0                         ; 173E0 script_17A8C
    move.l  a0,$28(a6)                                  ; 173E4 script
    move.b  #$7,$24(a6)                                 ; 173E8 duracao_do_passo
    moveq   #$0,d0                                      ; 173EE
    move.b  d0,$23(a6)                                  ; 173F0 passo_do_script
    move.w  d0,$40(a6)                                  ; 173F4 vel_x
    move.w  d0,$42(a6)                                  ; 173F8 acel_x
    move.w  d0,$44(a6)                                  ; 173FC alvo_vel_x
    move.w  d0,$46(a6)                                  ; 17400 vel_z
    move.w  d0,$48(a6)                                  ; 17404 acel_z
    move.w  d0,$4a(a6)                                  ; 17408 alvo_vel_z
    bclr.b  #$4,$58(a6)                                 ; 1740C colisao

gilius_no_vermelho_estado_04:
    cmpi.b  #$1,$23(a6)                                 ; 17412 passo_do_script
    bcs.w   loc_17726                                   ; 17418
    bne.b   loc_17468                                   ; 1741C
    cmpi.b  #$1,$24(a6)                                 ; 1741E duracao_do_passo
    bne.w   loc_17726                                   ; 17424
    move.w  #$fa00,d0                                   ; 17428
    cmpi.b  #$4,$22(a6)                                 ; 1742C estado
    beq.b   loc_17438                                   ; 17432
    move.w  #$f800,d0                                   ; 17434
loc_17438:
    move.w  d0,$4c(a6)                                  ; 17438 vel_y
    andi.w  #$c0,d6                                     ; 1743C
    beq.w   loc_17726                                   ; 17440
    move.w  #$ff00,d1                                   ; 17444
    bset.b  #$7,$c(a6)                                  ; 17448 direcao(b7)/costas(b4)
    btst.b  #$7,d6                                      ; 1744E
    bne.b   loc_1745C                                   ; 17452
    bclr.b  #$7,$c(a6)                                  ; 17454 direcao(b7)/costas(b4)
    neg.w   d1                                          ; 1745A
loc_1745C:
    move.w  d1,$40(a6)                                  ; 1745C vel_x
    move.w  d1,$44(a6)                                  ; 17460 alvo_vel_x
    bra.w   loc_17726                                   ; 17464
loc_17468:
    btst.b  #$4,$58(a6)                                 ; 17468 colisao
    bne.b   loc_174BA                                   ; 1746E
    move.b  #$ff,$24(a6)                                ; 17470 duracao_do_passo
    move.b  #$2,$23(a6)                                 ; 17476 passo_do_script
    tst.b   $4c(a6)                                     ; 1747C vel_y
    bmi.b   loc_17488                                   ; 17480
    move.b  #$3,$23(a6)                                 ; 17482 passo_do_script
loc_17488:
    clr.w   $44(a6)                                     ; 17488 alvo_vel_x
    move.w  #$10,$42(a6)                                ; 1748C acel_x
    andi.w  #$c0,d6                                     ; 17492
    beq.w   loc_17726                                   ; 17496
    move.w  #$ff00,d1                                   ; 1749A
    bset.b  #$7,$c(a6)                                  ; 1749E direcao(b7)/costas(b4)
    btst.b  #$7,d6                                      ; 174A4
    bne.b   loc_174B2                                   ; 174A8
    bclr.b  #$7,$c(a6)                                  ; 174AA direcao(b7)/costas(b4)
    neg.w   d1                                          ; 174B0
loc_174B2:
    move.w  d1,$44(a6)                                  ; 174B2 alvo_vel_x
    bra.w   loc_17726                                   ; 174B6
loc_174BA:
    cmpi.b  #$4,$23(a6)                                 ; 174BA passo_do_script
    beq.b   loc_174EA                                   ; 174C0
    move.b  #$4,$22(a6)                                 ; 174C2 estado
    lea.l   script_17A8C(pc),a0                         ; 174C8 script_17A8C
    move.l  a0,$28(a6)                                  ; 174CC script
    move.b  #$4,$23(a6)                                 ; 174D0 passo_do_script
    move.b  #$7,$24(a6)                                 ; 174D6 duracao_do_passo
    moveq   #$0,d0                                      ; 174DC
    move.w  d0,$40(a6)                                  ; 174DE vel_x
    move.w  d0,$42(a6)                                  ; 174E2 acel_x
    move.w  d0,$44(a6)                                  ; 174E6 alvo_vel_x
loc_174EA:
    cmpi.b  #$1,$24(a6)                                 ; 174EA duracao_do_passo
    beq.w   loc_1714E                                   ; 174F0
    bra.w   loc_17726                                   ; 174F4

gilius_no_vermelho_estado_29:
    lea.l   tabela_de_alcance_dos_golpes_gilius_no_vermelho(pc),a1; 174F8 tabela_de_alcance_dos_golpes_gilius_no_vermelho
    jsr     jogador_escolhe_ataque.l                    ; 174FC Jogador: testa os inimigos e escolhe o golpe conforme distancia e estado do alvo.
    lea.l   tabela_de_golpes_gilius_no_vermelho(pc),a0  ; 17502 tabela_de_golpes_gilius_no_vermelho
    add.w   d3,d3                                       ; 17506
    add.w   d3,d3                                       ; 17508
    movea.l (a0,d3.w),a0                                ; 1750A
    jmp     (a0)                                        ; 1750E

gilius_no_vermelho_golpe_0:
    move.b  #$16,$22(a6)                                ; 17510 estado
    lea.l   script_179F8(pc),a0                         ; 17516 script_179F8
loc_1751A:
    move.l  a0,$28(a6)                                  ; 1751A script
    move.b  #$1,$24(a6)                                 ; 1751E duracao_do_passo
    moveq   #$0,d0                                      ; 17524
    move.b  d0,$23(a6)                                  ; 17526 passo_do_script
    move.w  d0,$40(a6)                                  ; 1752A vel_x
    move.w  d0,$42(a6)                                  ; 1752E acel_x
    move.w  d0,$44(a6)                                  ; 17532 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 17536 vel_z
    move.w  d0,$48(a6)                                  ; 1753A acel_z
    move.w  d0,$4a(a6)                                  ; 1753E alvo_vel_z

gilius_no_vermelho_estado_20:
    tst.b   $23(a6)                                     ; 17542 passo_do_script
    bne.w   loc_17584                                   ; 17546
    cmpi.b  #$2,$24(a6)                                 ; 1754A duracao_do_passo
    bcs.w   loc_17726                                   ; 17550
    beq.w   loc_1714E                                   ; 17554
    bsr.w   sub_17128                                   ; 17558
    bcc.w   loc_175AC                                   ; 1755C
    btst.b  #$1,d7                                      ; 17560
    bne.w   gilius_no_vermelho_estado_29                ; 17564
    btst.b  #$2,d7                                      ; 17568
    beq.b   loc_17578                                   ; 1756C
    btst.b  #$4,$58(a6)                                 ; 1756E colisao
    bne.w   loc_173DA                                   ; 17574
loc_17578:
    andi.w  #$f0,d6                                     ; 17578
    bne.w   loc_171A8                                   ; 1757C
    bra.w   loc_17726                                   ; 17580
loc_17584:
    cmpi.b  #$3,$23(a6)                                 ; 17584 passo_do_script
    bne.w   loc_17726                                   ; 1758A
    cmpi.b  #$1,$24(a6)                                 ; 1758E duracao_do_passo
    bne.w   loc_17726                                   ; 17594
    jsr     sub_32058.l                                 ; 17598
    bcc.w   loc_17726                                   ; 1759E
    move.b  #$5,$23(a6)                                 ; 175A2 passo_do_script
    bra.w   loc_17726                                   ; 175A8
loc_175AC:
    move.b  #$3,$ec9f.w                                 ; 175AC magia_em_curso
    move.b  $ed09.w,$eca1.w                             ; 175B2
    move.b  #$1f,$22(a6)                                ; 175B8 estado
    lea.l   script_178B6(pc),a0                         ; 175BE script_178B6
    bra.w   loc_1751A                                   ; 175C2

gilius_no_vermelho_estado_31:
    tst.b   $ec9f.w                                     ; 175C6 magia_em_curso
    bne.w   loc_17726                                   ; 175CA
    clr.b   $30(a5)                                     ; 175CE
    bra.w   loc_1714E                                   ; 175D2

sub_175D6:
    move.b  #$b,$22(a6)                                 ; 175D6 estado
    lea.l   script_17B3A(pc),a0                         ; 175DC script_17B3A
    move.b  #$ff,$79(a6)                                ; 175E0 golpe_recebido
    clr.b   $7a(a6)                                     ; 175E6
    bra.b   loc_17610                                   ; 175EA

gilius_no_vermelho_reacao_00:
    moveq   #-$6b,d0                                    ; 175EC
    jsr     toca_som.l                                  ; 175EE Poe o comando D0 na fila $EC40.
    jsr     sub_3185C.l                                 ; 175F4
    jmp     sub_1440C.l                                 ; 175FA
    move.b  #$6,$22(a6)                                 ; 17600 estado
    lea.l   script_17AE6(pc),a0                         ; 17606 script_17AE6
    move.b  #$ff,$79(a6)                                ; 1760A golpe_recebido
loc_17610:
    move.b  $79(a6),$7b(a6)                             ; 17610 golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                     ; 17616 golpe_recebido
    move.l  a0,$28(a6)                                  ; 1761A script
    clr.b   $23(a6)                                     ; 1761E passo_do_script
    move.b  #$1,$24(a6)                                 ; 17622 duracao_do_passo
    moveq   #$0,d0                                      ; 17628
    move.w  d0,$40(a6)                                  ; 1762A vel_x
    move.w  d0,$44(a6)                                  ; 1762E alvo_vel_x
    move.w  d0,$46(a6)                                  ; 17632 vel_z
    move.w  d0,$4a(a6)                                  ; 17636 alvo_vel_z
    move.b  $7a(a6),d0                                  ; 1763A
    jmp     desconta_energia.l                          ; 1763E

gilius_no_vermelho_estado_06:
    tst.b   $23(a6)                                     ; 17644 passo_do_script
    bne.w   loc_17726                                   ; 17648
    cmpi.b  #$2,$24(a6)                                 ; 1764C duracao_do_passo
    bne.w   loc_17726                                   ; 17652
    clr.b   $7b(a6)                                     ; 17656 vulnerabilidade
    bra.w   loc_1714E                                   ; 1765A
    tst.b   $70(a6)                                     ; 1765E energia
    beq.w   sub_176B6                                   ; 17662
    move.b  #$ff,$7b(a6)                                ; 17666 vulnerabilidade
    clr.b   $79(a6)                                     ; 1766C golpe_recebido
    move.b  #$12,$22(a6)                                ; 17670 estado
    lea.l   script_17B74(pc),a0                         ; 17676 script_17B74
    move.l  a0,$28(a6)                                  ; 1767A script
    clr.b   $23(a6)                                     ; 1767E passo_do_script
    move.b  #$1,$24(a6)                                 ; 17682 duracao_do_passo
    moveq   #$0,d0                                      ; 17688
    move.w  d0,$40(a6)                                  ; 1768A vel_x
    move.w  d0,$44(a6)                                  ; 1768E alvo_vel_x
    move.w  d0,$46(a6)                                  ; 17692 vel_z
    move.w  d0,$4a(a6)                                  ; 17696 alvo_vel_z
    rts                                                 ; 1769A

gilius_no_vermelho_estado_18:
    tst.b   $23(a6)                                     ; 1769C passo_do_script
    bne.w   loc_17726                                   ; 176A0
    cmpi.b  #$2,$24(a6)                                 ; 176A4 duracao_do_passo
    bne.w   loc_17726                                   ; 176AA
    clr.b   $7b(a6)                                     ; 176AE vulnerabilidade
    bra.w   loc_1714E                                   ; 176B2

sub_176B6:
    jsr     sub_0A824.l                                 ; 176B6
    clr.b   $70(a6)                                     ; 176BC energia
    move.b  #$ff,$7b(a6)                                ; 176C0 vulnerabilidade
    clr.b   $79(a6)                                     ; 176C6 golpe_recebido
    move.b  #$13,$22(a6)                                ; 176CA estado
    lea.l   script_17B74(pc),a0                         ; 176D0 script_17B74
    move.l  a0,$28(a6)                                  ; 176D4 script
    clr.b   $23(a6)                                     ; 176D8 passo_do_script
    move.b  #$1,$24(a6)                                 ; 176DC duracao_do_passo
    moveq   #$0,d0                                      ; 176E2
    move.w  d0,$40(a6)                                  ; 176E4 vel_x
    move.w  d0,$44(a6)                                  ; 176E8 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 176EC vel_z
    move.w  d0,$4a(a6)                                  ; 176F0 alvo_vel_z
    rts                                                 ; 176F4

gilius_no_vermelho_estado_19:
    tst.b   $23(a6)                                     ; 176F6 passo_do_script
    bne.w   loc_17726                                   ; 176FA
    cmpi.b  #$2,$24(a6)                                 ; 176FE duracao_do_passo
    bne.w   loc_17726                                   ; 17704
    jsr     libera_paleta.l                             ; 17708 Libera a linha de paleta do objeto.
    clr.b   $7b(a6)                                     ; 1770E vulnerabilidade
    movea.w $1c(a5),a0                                  ; 17712
    bset.b  #$5,(a0)                                    ; 17716
    jsr     oculta_sprite.l                             ; 1771A Marca o registro de sprite como escondido.
    clr.w   $0.w(a6)                                    ; 17720 flags
    rts                                                 ; 17724
loc_17726:
    jsr     acelera_x.l                                 ; 17726 Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z.l                                 ; 1772C Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade.l                                 ; 17732 Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao.l                           ; 17738 Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     sub_0AF7A.l                                 ; 1773E
    jsr     colisao_cenario.l                           ; 17744 Compara com o mapa de alturas.
    jsr     script_com_caixa_salvando.l                 ; 1774A Salva a posicao base e cai em $BD66.
    jsr     aplica_golpe.l                              ; 17750 Colisao golpe contra corpo; escreve +$79 no alvo.
    tst.b   d0                                          ; 17756
    beq.b   loc_17768                                   ; 17758
    cmpi.b  #$3,$22(a6)                                 ; 1775A estado
    bne.b   loc_17768                                   ; 17760
    move.b  #$1,$25(a6)                                 ; 17762
loc_17768:
    jmp     desenha_base_centro.l                       ; 17768
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 1776E
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 1777E
tabela_de_estados_gilius_no_vermelho:
    dc.l    gilius_no_vermelho_estado_00
    dc.l    gilius_no_vermelho_estado_01
    dc.l    gilius_no_vermelho_estado_02
    dc.l    gilius_no_vermelho_estado_03
    dc.l    gilius_no_vermelho_estado_04
    dc.l    gilius_no_vermelho_estado_04
    dc.l    gilius_no_vermelho_estado_06
    dc.l    gilius_no_vermelho_estado_06
    dc.l    gilius_no_vermelho_estado_06
    dc.l    gilius_no_vermelho_estado_06
    dc.l    gilius_no_vermelho_estado_06
    dc.l    gilius_no_vermelho_estado_06
    dc.l    gilius_no_vermelho_estado_06
    dc.l    gilius_no_vermelho_estado_06
    dc.l    gilius_no_vermelho_estado_06
    dc.l    gilius_no_vermelho_estado_06
    dc.l    gilius_no_vermelho_estado_06
    dc.l    gilius_no_vermelho_estado_06
    dc.l    gilius_no_vermelho_estado_18
    dc.l    gilius_no_vermelho_estado_19
    dc.l    gilius_no_vermelho_estado_20
    dc.l    gilius_no_vermelho_estado_20
    dc.l    gilius_no_vermelho_estado_20
    dc.l    gilius_no_vermelho_estado_20
    dc.l    gilius_no_vermelho_estado_20
    dc.l    gilius_no_vermelho_estado_20
    dc.l    gilius_no_vermelho_estado_20
    dc.l    gilius_no_vermelho_estado_20
    dc.l    gilius_no_vermelho_estado_20
    dc.l    gilius_no_vermelho_estado_29
    dc.l    gilius_no_vermelho_estado_29
    dc.l    gilius_no_vermelho_estado_31
tabela_de_reacoes_gilius_no_vermelho:
    dc.l    gilius_no_vermelho_reacao_00
    dc.l    gilius_no_vermelho_reacao_00
    dc.l    gilius_no_vermelho_reacao_00
    dc.l    gilius_no_vermelho_reacao_00
    dc.l    gilius_no_vermelho_reacao_00
    dc.l    gilius_no_vermelho_reacao_00
    dc.l    gilius_no_vermelho_reacao_00
    dc.l    gilius_no_vermelho_reacao_00
    dc.l    gilius_no_vermelho_reacao_00
    dc.l    gilius_no_vermelho_reacao_00
    dc.l    gilius_no_vermelho_reacao_00
    dc.l    gilius_no_vermelho_reacao_00
tabela_de_alcance_dos_golpes_gilius_no_vermelho:
    dc.w    $0001,$79F8,$0001,$79F8,$0001,$79F8,$0001,$79F8; 17836
    dc.w    $0001,$79F8,$0001,$79F8,$0001,$79F8         ; 17846
tabela_de_golpes_gilius_no_vermelho:
    dc.l    gilius_no_vermelho_golpe_0
    dc.l    gilius_no_vermelho_golpe_0
    dc.l    gilius_no_vermelho_golpe_0
    dc.l    gilius_no_vermelho_golpe_0
    dc.l    gilius_no_vermelho_golpe_0
    dc.l    gilius_no_vermelho_golpe_0
    dc.l    gilius_no_vermelho_golpe_0
    dc.w    $0000,$0000,$0100,$0000,$FF00,$0000,$0000,$0000; 1786E
    dc.w    $0000,$FF00,$00B5,$FF4B,$FF4B,$FF4B,$0000,$0000; 1787E
    dc.w    $0000,$0100,$00B5,$00B5,$FF4B,$00B5,$0000,$0000; 1788E
    dc.w    $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000; 1789E
    dc.w    $0000,$00FF,$0000,$0000                     ; 178AE
script_178B6:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $FF,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 255 dx 5 dy 0 quadro 637
    dc.b    $06,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 6 dx 5 dy 0 quadro 637
    dc.b    $FF,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 255 dx 5 dy 0 quadro 637
    dc.b    $FF,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 255 dx 5 dy 0 quadro 637
    dc.w    $843D,$0400,$843C,$0100,$843D,$0400,$843D,$0400; 178E8
    dc.w    $0000,$00FF,$0000,$0000                     ; 178F8
script_17900:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $06,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 6 dx -6 dy 0 quadro 625
    dc.w    $83B0,$0DE8,$0000,$00FF,$0000,$0000         ; 1790E
script_1791A:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$00,$0A,$00,$0B,$EA,$02,$B9,$F5,$02,$65     ; dur 6 dx 10 dy 11 quadro 613
    dc.b    $06,$01,$00,$09,$00,$0C,$EB,$03,$B8,$F4,$02,$66     ; dur 6 dx 9 dy 12 quadro 614
    dc.b    $06,$01,$00,$06,$00,$02,$EE,$06,$C2,$FE,$02,$67     ; dur 6 dx 6 dy 2 quadro 615
    dc.b    $06,$01,$00,$07,$00,$03,$ED,$05,$C1,$FD,$02,$68     ; dur 6 dx 7 dy 3 quadro 616
    dc.w    $83AE,$03E3,$83AE,$04E3,$83AE,$07EC,$83AE,$06EC; 1794C
    dc.w    $0000,$00FF,$0000,$0000                     ; 1795C
script_17964:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$69     ; dur 6 dx -5 dy 0 quadro 617
    dc.b    $06,$01,$FF,$FA,$00,$05,$FA,$12,$BF,$FB,$02,$6A     ; dur 6 dx -6 dy 5 quadro 618
    dc.b    $06,$01,$00,$04,$00,$03,$F0,$08,$C1,$FD,$02,$6B     ; dur 6 dx 4 dy 3 quadro 619
    dc.b    $06,$01,$FF,$FC,$00,$03,$F8,$10,$C1,$FD,$02,$6C     ; dur 6 dx -4 dy 3 quadro 620
    dc.w    $83AF,$06EE,$83AF,$07EA,$83AF,$FDEB,$83AF,$05EC; 17996
    dc.w    $0000,$00FF,$0000,$0000                     ; 179A6
script_179AE:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $04,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$6D     ; dur 4 dx 2 dy 0 quadro 621
    dc.b    $04,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$6E     ; dur 4 dx -5 dy 0 quadro 622
    dc.b    $04,$01,$FF,$FE,$FF,$FE,$F6,$0E,$C6,$02,$02,$6F     ; dur 4 dx -2 dy -2 quadro 623
    dc.b    $04,$01,$FF,$FB,$FF,$FE,$F9,$11,$C6,$02,$02,$70     ; dur 4 dx -5 dy -2 quadro 624
    dc.w    $83B0,$05E8,$83B0,$0CE6,$83B0,$09EA,$83B0,$0CE8; 179E0
    dc.w    $0000,$00FF,$0000,$0000                     ; 179F0
script_179F8:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $1E,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 30 dx -6 dy 0 quadro 625
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 4 dx -6 dy 0 quadro 625
    dc.b    $04,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$02,$72     ; dur 4 dx 0 dy 0 quadro 626
    dc.b    $08,$01,$00,$04,$00,$00,$F0,$08,$C4,$00,$02,$73     ; dur 8 dx 4 dy 0 quadro 627
    dc.b    $08,$01,$00,$08,$00,$00,$EC,$04,$C4,$00,$02,$74     ; dur 8 dx 8 dy 0 quadro 628
    dc.b    $10,$01,$00,$04,$00,$00,$F0,$08,$C4,$00,$02,$73     ; dur 16 dx 4 dy 0 quadro 627
    dc.b    $04,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$02,$72     ; dur 4 dx 0 dy 0 quadro 626
    dc.w    $83B0,$0DE8,$83B0,$0DE8,$83B0,$07E9,$83B0,$03EA; 17A4E
    dc.w    $83B0,$FEEA,$83B0,$03EA,$83B0,$07E9,$0504,$0000; 17A5E
    dc.w    $0034,$D0F0                                 ; 17A6E
script_17A72:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $FF,$01,$00,$00,$FF,$FC,$F4,$0C,$C8,$04,$02,$7C     ; dur 255 dx 0 dy -4 quadro 636
    dc.w    $83B0,$07EC,$0000,$00FF,$0000,$0000         ; 17A80
script_17A8C:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 2 dx 13 dy 0 quadro 634
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 2 dx 13 dy 0 quadro 634
    dc.b    $3C,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 60 dx 13 dy 0 quadro 634
    dc.b    $3C,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$7B     ; dur 60 dx 2 dy 0 quadro 635
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 2 dx 13 dy 0 quadro 634
    dc.w    $83B1,$FADC,$83B1,$FADC,$83B1,$FADC,$83B1,$05D8; 17ACA
    dc.w    $83B1,$FADC,$0000,$00FF,$0000,$0000         ; 17ADA
script_17AE6:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $1E,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 30 dx -6 dy 0 quadro 625
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 4 dx -6 dy 0 quadro 625
    dc.b    $04,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$78     ; dur 4 dx -4 dy 0 quadro 632
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$79     ; dur 4 dx -6 dy 0 quadro 633
    dc.b    $08,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$79     ; dur 8 dx -6 dy 0 quadro 633
    dc.b    $0C,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$78     ; dur 12 dx -4 dy 0 quadro 632
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 17B30
script_17B3A:
* script de 12 bytes por passo, 3 passos
    dc.w    3
    dc.b    $0A,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 10 dx -6 dy 0 quadro 625
    dc.b    $0C,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 12 dx 5 dy 0 quadro 637
    dc.b    $0C,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 12 dx 5 dy 0 quadro 637
    dc.w    $83B0,$0DE8,$83B2,$F200,$83B3,$EE00,$0000,$00FF; 17B60
    dc.w    $0000,$0000                                 ; 17B70
script_17B74:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 8 dx 5 dy 0 quadro 637
    dc.w    $FFFF,$4E71,$4E71                           ; 17B82
