* Golden Axe (Sega System 16B): Ax Battler montado: tres montarias
* $0E880 a $10C7D

sub_0E880:
    lea.l   sub_0E8D2(pc),a0                            ; 0E880
    move.l  a0,$2(a6)                                   ; 0E884 manipulador
    move.w  #$f40c,$52(a6)                              ; 0E888
    move.b  #$23,$b(a6)                                 ; 0E88E paleta
    move.b  #$1,$24(a6)                                 ; 0E894 duracao_do_passo
    move.b  #$10,$73(a6)                                ; 0E89A golpes_que_da
    move.b  #$30,$72(a6)                                ; 0E8A0 golpes_que_recebe
    bsr.w   sub_0EE00                                   ; 0E8A6
    jsr     libera_paleta.l                             ; 0E8AA Libera a linha de paleta do objeto.
    jsr     aloca_paleta.l                              ; 0E8B0 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    move.l  a6,-(a7)                                    ; 0E8B6
    lea.l   $80(a6),a6                                  ; 0E8B8 objeto_acoplado
    jsr     libera_paleta.l                             ; 0E8BC Libera a linha de paleta do objeto.
    jsr     aloca_paleta.l                              ; 0E8C2 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    movea.l (a7)+,a6                                    ; 0E8C8
    moveq   #$13,d0                                     ; 0E8CA
    jmp     monta_cavaleiro.l                           ; 0E8CC

sub_0E8D2:
    tst.b   $ec9f.w                                     ; 0E8D2 magia_em_curso
    beq.b   loc_0E8E6                                   ; 0E8D6
    cmpi.b  #$1,$ec9f.w                                 ; 0E8D8 magia_em_curso
    beq.b   loc_0E8E6                                   ; 0E8DE
    jmp     desenha_base_centro.l                       ; 0E8E0
loc_0E8E6:
    jsr     restaura_posicao.l                          ; 0E8E6 Volta a posicao base antes do deslocamento do script.
    bclr.b  #$7,$d(a6)                                  ; 0E8EC
    movea.w $38(a6),a5                                  ; 0E8F2 registro_de_ia
    tst.b   $79(a6)                                     ; 0E8F6 golpe_recebido
    beq.b   loc_0E912                                   ; 0E8FA
    lea.l   tabela_de_reacoes_ax_na_cauda(pc),a0        ; 0E8FC tabela_de_reacoes_ax_na_cauda
    moveq   #$0,d0                                      ; 0E900
    move.b  $79(a6),d0                                  ; 0E902 golpe_recebido
    subq.w  #$1,d0                                      ; 0E906
    add.w   d0,d0                                       ; 0E908
    add.w   d0,d0                                       ; 0E90A
    movea.l (a0,d0.w),a0                                ; 0E90C
    jsr     (a0)                                        ; 0E910
loc_0E912:
    btst.b  #$3,$0.w(a6)                                ; 0E912 flags
    bne.b   loc_0E936                                   ; 0E918
    cmpi.b  #$13,$22(a6)                                ; 0E91A estado
    beq.b   loc_0E936                                   ; 0E920
    cmpi.w  #$1500,$54(a6)                              ; 0E922 altura_do_chao
    bcs.b   loc_0E936                                   ; 0E928
    cmpi.w  #$1400,$18(a6)                              ; 0E92A y
    bcs.b   loc_0E936                                   ; 0E930
    bsr.w   sub_0EEE0                                   ; 0E932
loc_0E936:
    move.b  $1e(a5),d6                                  ; 0E936
    move.b  $20(a5),d7                                  ; 0E93A
    not.b   d7                                          ; 0E93E
    and.b   d6,d7                                       ; 0E940
    lea.l   tabela_de_estados_ax_na_cauda(pc),a0        ; 0E942 tabela_de_estados_ax_na_cauda
    moveq   #$0,d0                                      ; 0E946
    move.b  $22(a6),d0                                  ; 0E948 estado
    add.w   d0,d0                                       ; 0E94C
    add.w   d0,d0                                       ; 0E94E
    movea.l (a0,d0.w),a0                                ; 0E950
    jmp     (a0)                                        ; 0E954

sub_0E956:
    btst.b  #$0,d7                                      ; 0E956
    beq.b   loc_0E976                                   ; 0E95A
    btst.b  #$4,$58(a6)                                 ; 0E95C colisao
    beq.b   loc_0E976                                   ; 0E962
    tst.b   $30(a5)                                     ; 0E964
    beq.b   loc_0E976                                   ; 0E968
    tst.b   $ec9f.w                                     ; 0E96A magia_em_curso
    bne.b   loc_0E976                                   ; 0E96E
    jmp     magia_ax.l                                  ; 0E970
loc_0E976:
    move.w  #$1,ccr                                     ; 0E976
    rts                                                 ; 0E97A
loc_0E97C:
    move.b  #$0,$22(a6)                                 ; 0E97C estado
    lea.l   script_0F12A(pc),a0                         ; 0E982 script_0F12A
    move.l  a0,$28(a6)                                  ; 0E986 script
    clr.b   $23(a6)                                     ; 0E98A passo_do_script
    move.b  #$1,$24(a6)                                 ; 0E98E duracao_do_passo
    moveq   #$0,d0                                      ; 0E994
    move.w  d0,$40(a6)                                  ; 0E996 vel_x
    move.w  d0,$44(a6)                                  ; 0E99A alvo_vel_x
    move.w  d0,$46(a6)                                  ; 0E99E vel_z
    move.w  d0,$4a(a6)                                  ; 0E9A2 alvo_vel_z
    moveq   #$0,d6                                      ; 0E9A6
    moveq   #$0,d7                                      ; 0E9A8

ax_na_cauda_estado_00:
    bsr.w   sub_0E956                                   ; 0E9AA
    bcc.w   loc_0EDD6                                   ; 0E9AE
    btst.b  #$1,d7                                      ; 0E9B2
    bne.w   ax_na_cauda_estado_29                       ; 0E9B6
    btst.b  #$2,d7                                      ; 0E9BA
    beq.b   loc_0E9CA                                   ; 0E9BE
    btst.b  #$4,$58(a6)                                 ; 0E9C0 colisao
    bne.w   loc_0EC08                                   ; 0E9C6
loc_0E9CA:
    andi.w  #$f0,d6                                     ; 0E9CA
    bne.w   loc_0E9D6                                   ; 0E9CE
    bra.w   loc_0EF50                                   ; 0E9D2
loc_0E9D6:
    move.b  #$1,$22(a6)                                 ; 0E9D6 estado
    clr.b   $23(a6)                                     ; 0E9DC passo_do_script
    move.b  #$1,$24(a6)                                 ; 0E9E0 duracao_do_passo

ax_na_cauda_estado_01:
    bsr.w   sub_0E956                                   ; 0E9E6
    bcc.w   loc_0EDD6                                   ; 0E9EA
    tst.b   $2d(a5)                                     ; 0E9EE
    bne.w   loc_0EAEC                                   ; 0E9F2
    btst.b  #$1,d7                                      ; 0E9F6
    bne.w   ax_na_cauda_estado_29                       ; 0E9FA
    btst.b  #$2,d7                                      ; 0E9FE
    beq.b   loc_0EA0E                                   ; 0EA02
    btst.b  #$4,$58(a6)                                 ; 0EA04 colisao
    bne.w   loc_0EC08                                   ; 0EA0A
loc_0EA0E:
    moveq   #$20,d0                                     ; 0EA0E
    move.w  d0,$42(a6)                                  ; 0EA10 acel_x
    move.w  d0,$48(a6)                                  ; 0EA14 acel_z
    andi.w  #$f0,d6                                     ; 0EA18
    bne.b   loc_0EA48                                   ; 0EA1C
    subq.b  #$1,$25(a6)                                 ; 0EA1E
    beq.w   loc_0E97C                                   ; 0EA22
    moveq   #$0,d0                                      ; 0EA26
    move.w  d0,$44(a6)                                  ; 0EA28 alvo_vel_x
    move.w  d0,$4a(a6)                                  ; 0EA2C alvo_vel_z
    tst.w   $40(a6)                                     ; 0EA30 vel_x
    bne.w   loc_0EF50                                   ; 0EA34
    tst.w   $46(a6)                                     ; 0EA38 vel_z
    bne.w   loc_0EF50                                   ; 0EA3C
    addq.b  #$1,$24(a6)                                 ; 0EA40 duracao_do_passo
    bra.w   loc_0EF50                                   ; 0EA44
loc_0EA48:
    move.b  #$3c,$25(a6)                                ; 0EA48
    move.b  d6,d0                                       ; 0EA4E
    andi.b  #$c0,d0                                     ; 0EA50
    beq.b   loc_0EA8C                                   ; 0EA54
    move.b  d6,d0                                       ; 0EA56
    andi.b  #$30,d0                                     ; 0EA58
    beq.b   loc_0EAAE                                   ; 0EA5C
    moveq   #$16,d0                                     ; 0EA5E
    move.w  d0,$42(a6)                                  ; 0EA60 acel_x
    move.w  d0,$48(a6)                                  ; 0EA64 acel_z
    move.w  #$fef0,$44(a6)                              ; 0EA68 alvo_vel_x
    move.w  #$110,$4a(a6)                               ; 0EA6E alvo_vel_z
    bset.b  #$4,$c(a6)                                  ; 0EA74 direcao(b7)/costas(b4)
    btst.b  #$4,d6                                      ; 0EA7A
    bne.b   loc_0EABE                                   ; 0EA7E
    neg.w   $4a(a6)                                     ; 0EA80 alvo_vel_z
    bclr.b  #$4,$c(a6)                                  ; 0EA84 direcao(b7)/costas(b4)
    bra.b   loc_0EABE                                   ; 0EA8A
loc_0EA8C:
    clr.w   $44(a6)                                     ; 0EA8C alvo_vel_x
    move.w  #$180,$4a(a6)                               ; 0EA90 alvo_vel_z
    bset.b  #$4,$c(a6)                                  ; 0EA96 direcao(b7)/costas(b4)
    btst.b  #$4,d6                                      ; 0EA9C
    bne.b   loc_0EAD4                                   ; 0EAA0
    neg.w   $4a(a6)                                     ; 0EAA2 alvo_vel_z
    bclr.b  #$4,$c(a6)                                  ; 0EAA6 direcao(b7)/costas(b4)
    bra.b   loc_0EAD4                                   ; 0EAAC
loc_0EAAE:
    bset.b  #$4,$c(a6)                                  ; 0EAAE direcao(b7)/costas(b4)
    clr.w   $4a(a6)                                     ; 0EAB4 alvo_vel_z
    move.w  #$fe80,$44(a6)                              ; 0EAB8 alvo_vel_x
loc_0EABE:
    bset.b  #$7,$c(a6)                                  ; 0EABE direcao(b7)/costas(b4)
    btst.b  #$7,d6                                      ; 0EAC4
    bne.b   loc_0EAD4                                   ; 0EAC8
    neg.w   $44(a6)                                     ; 0EACA alvo_vel_x
    bclr.b  #$7,$c(a6)                                  ; 0EACE direcao(b7)/costas(b4)
loc_0EAD4:
    lea.l   script_0F144(pc),a0                         ; 0EAD4 script_0F144
    btst.b  #$4,$c(a6)                                  ; 0EAD8 direcao(b7)/costas(b4)
    bne.b   loc_0EAE4                                   ; 0EADE
    lea.l   script_0F1D8(pc),a0                         ; 0EAE0 script_0F1D8
loc_0EAE4:
    move.l  a0,$28(a6)                                  ; 0EAE4 script
    bra.w   loc_0EF50                                   ; 0EAE8
loc_0EAEC:
    move.b  #$2,$22(a6)                                 ; 0EAEC estado
    moveq   #$0,d0                                      ; 0EAF2
    move.w  d0,$46(a6)                                  ; 0EAF4 vel_z
    move.w  d0,$4a(a6)                                  ; 0EAF8 alvo_vel_z
    move.b  d0,$23(a6)                                  ; 0EAFC passo_do_script
    move.b  #$1,$24(a6)                                 ; 0EB00 duracao_do_passo
    lea.l   script_0F26C(pc),a0                         ; 0EB06 script_0F26C
    move.l  a0,$28(a6)                                  ; 0EB0A script

ax_na_cauda_estado_02:
    bsr.w   sub_0E956                                   ; 0EB0E
    bcc.w   loc_0EDD6                                   ; 0EB12
    btst.b  #$1,d7                                      ; 0EB16
    bne.w   loc_0EB8E                                   ; 0EB1A
    btst.b  #$2,d7                                      ; 0EB1E
    beq.b   loc_0EB40                                   ; 0EB22
    btst.b  #$4,$58(a6)                                 ; 0EB24 colisao
    beq.b   loc_0EB40                                   ; 0EB2A
    move.w  #$100,d0                                    ; 0EB2C
    tst.w   $40(a6)                                     ; 0EB30 vel_x
    bpl.b   loc_0EB38                                   ; 0EB34
    neg.w   d0                                          ; 0EB36
loc_0EB38:
    move.w  d0,$40(a6)                                  ; 0EB38 vel_x
    bra.w   loc_0EC00                                   ; 0EB3C
loc_0EB40:
    move.b  $58(a6),d0                                  ; 0EB40 colisao
    andi.w  #$c0,d0                                     ; 0EB44
    bne.w   loc_0E97C                                   ; 0EB48
    andi.w  #$f0,d6                                     ; 0EB4C
    move.w  #$80,$42(a6)                                ; 0EB50 acel_x
    cmpi.w  #$80,d6                                     ; 0EB56
    beq.b   loc_0EB7E                                   ; 0EB5A
    cmpi.w  #$40,d6                                     ; 0EB5C
    beq.b   loc_0EB6E                                   ; 0EB60
    lea.l   script_0F144(pc),a0                         ; 0EB62 script_0F144
    move.l  a0,$28(a6)                                  ; 0EB66 script
    bra.w   loc_0E9D6                                   ; 0EB6A
loc_0EB6E:
    bclr.b  #$7,$c(a6)                                  ; 0EB6E direcao(b7)/costas(b4)
    move.w  #$400,$44(a6)                               ; 0EB74 alvo_vel_x
    bra.w   loc_0EF50                                   ; 0EB7A
loc_0EB7E:
    bset.b  #$7,$c(a6)                                  ; 0EB7E direcao(b7)/costas(b4)
    move.w  #$fc00,$44(a6)                              ; 0EB84 alvo_vel_x
    bra.w   loc_0EF50                                   ; 0EB8A
loc_0EB8E:
    move.b  #$3,$22(a6)                                 ; 0EB8E estado
    move.w  #$fd00,$4c(a6)                              ; 0EB94 vel_y
    clr.b   $23(a6)                                     ; 0EB9A passo_do_script
    move.b  #$1,$24(a6)                                 ; 0EB9E duracao_do_passo
    lea.l   script_0F330(pc),a0                         ; 0EBA4 script_0F330
    move.l  a0,$28(a6)                                  ; 0EBA8 script
    bclr.b  #$4,$58(a6)                                 ; 0EBAC colisao
    clr.b   $25(a6)                                     ; 0EBB2

ax_na_cauda_estado_03:
    btst.b  #$4,$58(a6)                                 ; 0EBB6 colisao
    bne.b   loc_0EBE8                                   ; 0EBBC
    tst.b   $25(a6)                                     ; 0EBBE
    bne.b   loc_0EBDC                                   ; 0EBC2
    move.b  $58(a6),d0                                  ; 0EBC4 colisao
    andi.w  #$c0,d0                                     ; 0EBC8
    bne.b   loc_0EBDC                                   ; 0EBCC
    moveq   #$1,d5                                      ; 0EBCE
    move.l  a5,-(a7)                                    ; 0EBD0
    moveq   #$0,d0                                      ; 0EBD2
    movea.l (a7)+,a5                                    ; 0EBD4
    tst.b   d0                                          ; 0EBD6
    beq.w   loc_0EF50                                   ; 0EBD8
loc_0EBDC:
    clr.w   $40(a6)                                     ; 0EBDC vel_x
    clr.w   $44(a6)                                     ; 0EBE0 alvo_vel_x
    bra.w   loc_0EF50                                   ; 0EBE4
loc_0EBE8:
    move.b  #$80,d6                                     ; 0EBE8
    moveq   #$0,d7                                      ; 0EBEC
    btst.b  #$7,$c(a6)                                  ; 0EBEE direcao(b7)/costas(b4)
    bne.w   loc_0E9D6                                   ; 0EBF4
    move.b  #$40,d6                                     ; 0EBF8
    bra.w   loc_0E9D6                                   ; 0EBFC
loc_0EC00:
    move.b  #$5,$22(a6)                                 ; 0EC00 estado
    bra.b   loc_0EC0E                                   ; 0EC06
loc_0EC08:
    move.b  #$4,$22(a6)                                 ; 0EC08 estado
loc_0EC0E:
    lea.l   script_0F35A(pc),a0                         ; 0EC0E script_0F35A
    move.l  a0,$28(a6)                                  ; 0EC12 script
    move.b  #$7,$24(a6)                                 ; 0EC16 duracao_do_passo
    moveq   #$0,d0                                      ; 0EC1C
    move.b  d0,$23(a6)                                  ; 0EC1E passo_do_script
    move.w  d0,$40(a6)                                  ; 0EC22 vel_x
    move.w  d0,$42(a6)                                  ; 0EC26 acel_x
    move.w  d0,$44(a6)                                  ; 0EC2A alvo_vel_x
    move.w  d0,$46(a6)                                  ; 0EC2E vel_z
    move.w  d0,$48(a6)                                  ; 0EC32 acel_z
    move.w  d0,$4a(a6)                                  ; 0EC36 alvo_vel_z
    bclr.b  #$4,$58(a6)                                 ; 0EC3A colisao

ax_na_cauda_estado_04:
    cmpi.b  #$1,$23(a6)                                 ; 0EC40 passo_do_script
    bcs.w   loc_0EF50                                   ; 0EC46
    bne.b   loc_0EC96                                   ; 0EC4A
    cmpi.b  #$1,$24(a6)                                 ; 0EC4C duracao_do_passo
    bne.w   loc_0EF50                                   ; 0EC52
    move.w  #$fa00,d0                                   ; 0EC56
    cmpi.b  #$4,$22(a6)                                 ; 0EC5A estado
    beq.b   loc_0EC66                                   ; 0EC60
    move.w  #$f800,d0                                   ; 0EC62
loc_0EC66:
    move.w  d0,$4c(a6)                                  ; 0EC66 vel_y
    andi.w  #$c0,d6                                     ; 0EC6A
    beq.w   loc_0EF50                                   ; 0EC6E
    move.w  #$ff00,d1                                   ; 0EC72
    bset.b  #$7,$c(a6)                                  ; 0EC76 direcao(b7)/costas(b4)
    btst.b  #$7,d6                                      ; 0EC7C
    bne.b   loc_0EC8A                                   ; 0EC80
    bclr.b  #$7,$c(a6)                                  ; 0EC82 direcao(b7)/costas(b4)
    neg.w   d1                                          ; 0EC88
loc_0EC8A:
    move.w  d1,$40(a6)                                  ; 0EC8A vel_x
    move.w  d1,$44(a6)                                  ; 0EC8E alvo_vel_x
    bra.w   loc_0EF50                                   ; 0EC92
loc_0EC96:
    btst.b  #$4,$58(a6)                                 ; 0EC96 colisao
    bne.b   loc_0ECE8                                   ; 0EC9C
    move.b  #$ff,$24(a6)                                ; 0EC9E duracao_do_passo
    move.b  #$2,$23(a6)                                 ; 0ECA4 passo_do_script
    tst.b   $4c(a6)                                     ; 0ECAA vel_y
    bmi.b   loc_0ECB6                                   ; 0ECAE
    move.b  #$3,$23(a6)                                 ; 0ECB0 passo_do_script
loc_0ECB6:
    clr.w   $44(a6)                                     ; 0ECB6 alvo_vel_x
    move.w  #$10,$42(a6)                                ; 0ECBA acel_x
    andi.w  #$c0,d6                                     ; 0ECC0
    beq.w   loc_0EF50                                   ; 0ECC4
    move.w  #$ff00,d1                                   ; 0ECC8
    bset.b  #$7,$c(a6)                                  ; 0ECCC direcao(b7)/costas(b4)
    btst.b  #$7,d6                                      ; 0ECD2
    bne.b   loc_0ECE0                                   ; 0ECD6
    bclr.b  #$7,$c(a6)                                  ; 0ECD8 direcao(b7)/costas(b4)
    neg.w   d1                                          ; 0ECDE
loc_0ECE0:
    move.w  d1,$44(a6)                                  ; 0ECE0 alvo_vel_x
    bra.w   loc_0EF50                                   ; 0ECE4
loc_0ECE8:
    cmpi.b  #$4,$23(a6)                                 ; 0ECE8 passo_do_script
    beq.b   loc_0ED18                                   ; 0ECEE
    move.b  #$4,$22(a6)                                 ; 0ECF0 estado
    lea.l   script_0F35A(pc),a0                         ; 0ECF6 script_0F35A
    move.l  a0,$28(a6)                                  ; 0ECFA script
    move.b  #$4,$23(a6)                                 ; 0ECFE passo_do_script
    move.b  #$7,$24(a6)                                 ; 0ED04 duracao_do_passo
    moveq   #$0,d0                                      ; 0ED0A
    move.w  d0,$40(a6)                                  ; 0ED0C vel_x
    move.w  d0,$42(a6)                                  ; 0ED10 acel_x
    move.w  d0,$44(a6)                                  ; 0ED14 alvo_vel_x
loc_0ED18:
    cmpi.b  #$1,$24(a6)                                 ; 0ED18 duracao_do_passo
    beq.w   loc_0E97C                                   ; 0ED1E
    bra.w   loc_0EF50                                   ; 0ED22

ax_na_cauda_estado_29:
    lea.l   tabela_de_alcance_dos_golpes_ax_na_cauda(pc),a1; 0ED26 tabela_de_alcance_dos_golpes_ax_na_cauda
    jsr     jogador_escolhe_ataque.l                    ; 0ED2A Jogador: testa os inimigos e escolhe o golpe conforme distancia e estado do alvo.
    lea.l   tabela_de_golpes_ax_na_cauda(pc),a0         ; 0ED30 tabela_de_golpes_ax_na_cauda
    add.w   d3,d3                                       ; 0ED34
    add.w   d3,d3                                       ; 0ED36
    movea.l (a0,d3.w),a0                                ; 0ED38
    jmp     (a0)                                        ; 0ED3C

ax_na_cauda_golpe_0:
    move.b  #$16,$22(a6)                                ; 0ED3E estado
    lea.l   script_0F2B6(pc),a0                         ; 0ED44 script_0F2B6
loc_0ED48:
    move.l  a0,$28(a6)                                  ; 0ED48 script
    move.b  #$1,$24(a6)                                 ; 0ED4C duracao_do_passo
    moveq   #$0,d0                                      ; 0ED52
    move.b  d0,$23(a6)                                  ; 0ED54 passo_do_script
    move.w  d0,$40(a6)                                  ; 0ED58 vel_x
    move.w  d0,$42(a6)                                  ; 0ED5C acel_x
    move.w  d0,$44(a6)                                  ; 0ED60 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 0ED64 vel_z
    move.w  d0,$48(a6)                                  ; 0ED68 acel_z
    move.w  d0,$4a(a6)                                  ; 0ED6C alvo_vel_z
    moveq   #-$5e,d0                                    ; 0ED70
    jsr     toca_som.l                                  ; 0ED72 Poe o comando D0 na fila $EC40.

ax_na_cauda_estado_20:
    tst.b   $23(a6)                                     ; 0ED78 passo_do_script
    bne.b   loc_0EDB8                                   ; 0ED7C
    cmpi.b  #$2,$24(a6)                                 ; 0ED7E duracao_do_passo
    bcs.w   loc_0EF50                                   ; 0ED84
    beq.w   loc_0E97C                                   ; 0ED88
    bsr.w   sub_0E956                                   ; 0ED8C
    bcc.w   loc_0EDD6                                   ; 0ED90
    btst.b  #$1,d7                                      ; 0ED94
    bne.w   ax_na_cauda_estado_29                       ; 0ED98
    btst.b  #$2,d7                                      ; 0ED9C
    beq.b   loc_0EDAC                                   ; 0EDA0
    btst.b  #$4,$58(a6)                                 ; 0EDA2 colisao
    bne.w   loc_0EC08                                   ; 0EDA8
loc_0EDAC:
    andi.w  #$f0,d6                                     ; 0EDAC
    bne.w   loc_0E9D6                                   ; 0EDB0
    bra.w   loc_0EF50                                   ; 0EDB4
loc_0EDB8:
    cmpi.b  #$6,$23(a6)                                 ; 0EDB8 passo_do_script
    bne.w   loc_0EF50                                   ; 0EDBE
    cmpi.b  #$2,$24(a6)                                 ; 0EDC2 duracao_do_passo
    bcc.w   loc_0EF50                                   ; 0EDC8
    bchg.b  #$7,$c(a6)                                  ; 0EDCC direcao(b7)/costas(b4)
    bra.w   loc_0EF50                                   ; 0EDD2
loc_0EDD6:
    move.b  #$1,$ec9f.w                                 ; 0EDD6 magia_em_curso
    move.b  $ed09.w,$eca1.w                             ; 0EDDC
    move.b  #$1f,$22(a6)                                ; 0EDE2 estado
    lea.l   script_0F0E0(pc),a0                         ; 0EDE8 script_0F0E0
    bra.w   loc_0ED48                                   ; 0EDEC

ax_na_cauda_estado_31:
    tst.b   $ec9f.w                                     ; 0EDF0 magia_em_curso
    bne.w   loc_0EF50                                   ; 0EDF4
    clr.b   $30(a5)                                     ; 0EDF8
    bra.w   loc_0E97C                                   ; 0EDFC

sub_0EE00:
    move.b  #$b,$22(a6)                                 ; 0EE00 estado
    lea.l   script_0F46E(pc),a0                         ; 0EE06 script_0F46E
    move.b  #$ff,$79(a6)                                ; 0EE0A golpe_recebido
    clr.b   $7a(a6)                                     ; 0EE10
    bra.b   loc_0EE3A                                   ; 0EE14

ax_na_cauda_reacao_00:
    moveq   #-$6b,d0                                    ; 0EE16
    jsr     toca_som.l                                  ; 0EE18 Poe o comando D0 na fila $EC40.
    jsr     sub_2B1B0.l                                 ; 0EE1E
    jmp     sub_0D34A.l                                 ; 0EE24
    move.b  #$6,$22(a6)                                 ; 0EE2A estado
    lea.l   script_0F404(pc),a0                         ; 0EE30 script_0F404
    move.b  #$ff,$79(a6)                                ; 0EE34 golpe_recebido
loc_0EE3A:
    move.b  $79(a6),$7b(a6)                             ; 0EE3A golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                     ; 0EE40 golpe_recebido
    move.l  a0,$28(a6)                                  ; 0EE44 script
    clr.b   $23(a6)                                     ; 0EE48 passo_do_script
    move.b  #$1,$24(a6)                                 ; 0EE4C duracao_do_passo
    moveq   #$0,d0                                      ; 0EE52
    move.w  d0,$40(a6)                                  ; 0EE54 vel_x
    move.w  d0,$44(a6)                                  ; 0EE58 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 0EE5C vel_z
    move.w  d0,$4a(a6)                                  ; 0EE60 alvo_vel_z
    move.b  $7a(a6),d0                                  ; 0EE64
    jmp     desconta_energia.l                          ; 0EE68

ax_na_cauda_estado_06:
    tst.b   $23(a6)                                     ; 0EE6E passo_do_script
    bne.w   loc_0EF50                                   ; 0EE72
    cmpi.b  #$2,$24(a6)                                 ; 0EE76 duracao_do_passo
    bne.w   loc_0EF50                                   ; 0EE7C
    clr.b   $7b(a6)                                     ; 0EE80 vulnerabilidade
    bra.w   loc_0E97C                                   ; 0EE84
    tst.b   $70(a6)                                     ; 0EE88 energia
    beq.w   sub_0EEE0                                   ; 0EE8C
    move.b  #$ff,$7b(a6)                                ; 0EE90 vulnerabilidade
    clr.b   $79(a6)                                     ; 0EE96 golpe_recebido
    move.b  #$12,$22(a6)                                ; 0EE9A estado
    lea.l   script_0F4B8(pc),a0                         ; 0EEA0 script_0F4B8
    move.l  a0,$28(a6)                                  ; 0EEA4 script
    clr.b   $23(a6)                                     ; 0EEA8 passo_do_script
    move.b  #$1,$24(a6)                                 ; 0EEAC duracao_do_passo
    moveq   #$0,d0                                      ; 0EEB2
    move.w  d0,$40(a6)                                  ; 0EEB4 vel_x
    move.w  d0,$44(a6)                                  ; 0EEB8 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 0EEBC vel_z
    move.w  d0,$4a(a6)                                  ; 0EEC0 alvo_vel_z
    rts                                                 ; 0EEC4

ax_na_cauda_estado_18:
    tst.b   $23(a6)                                     ; 0EEC6 passo_do_script
    bne.w   loc_0EF50                                   ; 0EECA
    cmpi.b  #$2,$24(a6)                                 ; 0EECE duracao_do_passo
    bne.w   loc_0EF50                                   ; 0EED4
    clr.b   $7b(a6)                                     ; 0EED8 vulnerabilidade
    bra.w   loc_0E97C                                   ; 0EEDC

sub_0EEE0:
    jsr     sub_0A824.l                                 ; 0EEE0
    clr.b   $70(a6)                                     ; 0EEE6 energia
    move.b  #$ff,$7b(a6)                                ; 0EEEA vulnerabilidade
    clr.b   $79(a6)                                     ; 0EEF0 golpe_recebido
    move.b  #$13,$22(a6)                                ; 0EEF4 estado
    lea.l   script_0F4B8(pc),a0                         ; 0EEFA script_0F4B8
    move.l  a0,$28(a6)                                  ; 0EEFE script
    clr.b   $23(a6)                                     ; 0EF02 passo_do_script
    move.b  #$1,$24(a6)                                 ; 0EF06 duracao_do_passo
    moveq   #$0,d0                                      ; 0EF0C
    move.w  d0,$40(a6)                                  ; 0EF0E vel_x
    move.w  d0,$44(a6)                                  ; 0EF12 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 0EF16 vel_z
    move.w  d0,$4a(a6)                                  ; 0EF1A alvo_vel_z
    rts                                                 ; 0EF1E

ax_na_cauda_estado_19:
    tst.b   $23(a6)                                     ; 0EF20 passo_do_script
    bne.w   loc_0EF50                                   ; 0EF24
    cmpi.b  #$2,$24(a6)                                 ; 0EF28 duracao_do_passo
    bne.w   loc_0EF50                                   ; 0EF2E
    jsr     libera_paleta.l                             ; 0EF32 Libera a linha de paleta do objeto.
    clr.b   $7b(a6)                                     ; 0EF38 vulnerabilidade
    movea.w $1c(a5),a0                                  ; 0EF3C
    bset.b  #$5,(a0)                                    ; 0EF40
    jsr     oculta_sprite.l                             ; 0EF44 Marca o registro de sprite como escondido.
    clr.w   $0.w(a6)                                    ; 0EF4A flags
    rts                                                 ; 0EF4E
loc_0EF50:
    jsr     acelera_x.l                                 ; 0EF50 Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z.l                                 ; 0EF56 Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade.l                                 ; 0EF5C Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao.l                           ; 0EF62 Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     sub_0AF7A.l                                 ; 0EF68
    jsr     colisao_cenario.l                           ; 0EF6E Compara com o mapa de alturas.
    jsr     script_com_caixa_salvando.l                 ; 0EF74 Salva a posicao base e cai em $BD66.
    jsr     aplica_golpe.l                              ; 0EF7A Colisao golpe contra corpo; escreve +$79 no alvo.
    tst.b   d0                                          ; 0EF80
    beq.b   loc_0EF92                                   ; 0EF82
    cmpi.b  #$3,$22(a6)                                 ; 0EF84 estado
    bne.b   loc_0EF92                                   ; 0EF8A
    move.b  #$1,$25(a6)                                 ; 0EF8C
loc_0EF92:
    jmp     desenha_base_centro.l                       ; 0EF92
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 0EF98
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 0EFA8
tabela_de_estados_ax_na_cauda:
    dc.l    ax_na_cauda_estado_00
    dc.l    ax_na_cauda_estado_01
    dc.l    ax_na_cauda_estado_02
    dc.l    ax_na_cauda_estado_03
    dc.l    ax_na_cauda_estado_04
    dc.l    ax_na_cauda_estado_04
    dc.l    ax_na_cauda_estado_06
    dc.l    ax_na_cauda_estado_06
    dc.l    ax_na_cauda_estado_06
    dc.l    ax_na_cauda_estado_06
    dc.l    ax_na_cauda_estado_06
    dc.l    ax_na_cauda_estado_06
    dc.l    ax_na_cauda_estado_06
    dc.l    ax_na_cauda_estado_06
    dc.l    ax_na_cauda_estado_06
    dc.l    ax_na_cauda_estado_06
    dc.l    ax_na_cauda_estado_06
    dc.l    ax_na_cauda_estado_06
    dc.l    ax_na_cauda_estado_18
    dc.l    ax_na_cauda_estado_19
    dc.l    ax_na_cauda_estado_20
    dc.l    ax_na_cauda_estado_20
    dc.l    ax_na_cauda_estado_20
    dc.l    ax_na_cauda_estado_20
    dc.l    ax_na_cauda_estado_20
    dc.l    ax_na_cauda_estado_20
    dc.l    ax_na_cauda_estado_20
    dc.l    ax_na_cauda_estado_20
    dc.l    ax_na_cauda_estado_20
    dc.l    ax_na_cauda_estado_29
    dc.l    ax_na_cauda_estado_29
    dc.l    ax_na_cauda_estado_31
tabela_de_reacoes_ax_na_cauda:
    dc.l    ax_na_cauda_reacao_00
    dc.l    ax_na_cauda_reacao_00
    dc.l    ax_na_cauda_reacao_00
    dc.l    ax_na_cauda_reacao_00
    dc.l    ax_na_cauda_reacao_00
    dc.l    ax_na_cauda_reacao_00
    dc.l    ax_na_cauda_reacao_00
    dc.l    ax_na_cauda_reacao_00
    dc.l    ax_na_cauda_reacao_00
    dc.l    ax_na_cauda_reacao_00
    dc.l    ax_na_cauda_reacao_00
    dc.l    ax_na_cauda_reacao_00
tabela_de_alcance_dos_golpes_ax_na_cauda:
    dc.w    $0000,$F2B6,$0000,$F2B6,$0000,$F2B6,$0000,$F2B6; 0F060
    dc.w    $0000,$F2B6,$0000,$F2B6,$0000,$F2B6         ; 0F070
tabela_de_golpes_ax_na_cauda:
    dc.l    ax_na_cauda_golpe_0
    dc.l    ax_na_cauda_golpe_0
    dc.l    ax_na_cauda_golpe_0
    dc.l    ax_na_cauda_golpe_0
    dc.l    ax_na_cauda_golpe_0
    dc.l    ax_na_cauda_golpe_0
    dc.l    ax_na_cauda_golpe_0
    dc.w    $0000,$0000,$0100,$0000,$FF00,$0000,$0000,$0000; 0F098
    dc.w    $0000,$FF00,$00B5,$FF4B,$FF4B,$FF4B,$0000,$0000; 0F0A8
    dc.w    $0000,$0100,$00B5,$00B5,$FF4B,$00B5,$0000,$0000; 0F0B8
    dc.w    $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000; 0F0C8
    dc.w    $0000,$00FF,$0000,$0000                     ; 0F0D8
script_0F0E0:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $FF,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB     ; dur 255 dx -4 dy 0 quadro 203
    dc.b    $06,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB     ; dur 6 dx -4 dy 0 quadro 203
    dc.b    $FF,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB     ; dur 255 dx -4 dy 0 quadro 203
    dc.b    $FF,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB     ; dur 255 dx -4 dy 0 quadro 203
    dc.w    $843B,$FD00,$843A,$FF00,$843B,$FD00,$843B,$FD00; 0F112
    dc.w    $0000,$00FF,$0000,$0000                     ; 0F122
script_0F12A:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $01,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BF     ; dur 1 dx -8 dy 0 quadro 191
    dc.w    $811B,$0FF8,$0000,$00FF,$0000,$0000         ; 0F138
script_0F144:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$FF,$F6,$00,$06,$FE,$16,$BE,$FA,$00,$B5     ; dur 6 dx -10 dy 6 quadro 181
    dc.b    $06,$01,$FF,$F9,$00,$05,$FB,$13,$BF,$FB,$00,$B6     ; dur 6 dx -7 dy 5 quadro 182
    dc.b    $06,$01,$FF,$FA,$00,$02,$FA,$12,$C2,$FE,$00,$B7     ; dur 6 dx -6 dy 2 quadro 183
    dc.b    $06,$01,$FF,$F9,$00,$00,$FB,$13,$C4,$00,$00,$B8     ; dur 6 dx -7 dy 0 quadro 184
    dc.w    $8116,$0AF4,$8116,$08F6,$8116,$08F9,$8116,$08FB; 0F176
    dc.w    $0000,$00FF,$0000,$0000                     ; 0F186
script_0F18E:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$FF,$F9,$00,$00,$FB,$13,$C4,$00,$00,$B8     ; dur 6 dx -7 dy 0 quadro 184
    dc.b    $06,$01,$FF,$FA,$00,$02,$FA,$12,$C2,$FE,$00,$B7     ; dur 6 dx -6 dy 2 quadro 183
    dc.b    $06,$01,$FF,$F9,$00,$05,$FB,$13,$BF,$FB,$00,$B6     ; dur 6 dx -7 dy 5 quadro 182
    dc.b    $06,$01,$FF,$F6,$00,$06,$FE,$16,$BE,$FA,$00,$B5     ; dur 6 dx -10 dy 6 quadro 181
    dc.w    $8116,$08FB,$8116,$08F9,$8116,$08F6,$8116,$0AF4; 0F1C0
    dc.w    $0000,$00FF,$0000,$0000                     ; 0F1D0
script_0F1D8:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$FF,$FB,$00,$03,$F9,$11,$C1,$FD,$00,$B9     ; dur 6 dx -5 dy 3 quadro 185
    dc.b    $06,$01,$FF,$F9,$00,$04,$FB,$13,$C0,$FC,$00,$BA     ; dur 6 dx -7 dy 4 quadro 186
    dc.b    $06,$01,$FF,$FD,$00,$04,$F7,$0F,$C0,$FC,$00,$BB     ; dur 6 dx -3 dy 4 quadro 187
    dc.b    $06,$01,$FF,$FA,$00,$04,$FA,$12,$C0,$FC,$00,$BC     ; dur 6 dx -6 dy 4 quadro 188
    dc.w    $8117,$0AF2,$8117,$0DF2,$8117,$0AF1,$8117,$0CF2; 0F20A
    dc.w    $0000,$00FF,$0000,$0000                     ; 0F21A
script_0F222:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$FF,$FA,$00,$04,$FA,$12,$C0,$FC,$00,$BC     ; dur 6 dx -6 dy 4 quadro 188
    dc.b    $06,$01,$FF,$FD,$00,$04,$F7,$0F,$C0,$FC,$00,$BB     ; dur 6 dx -3 dy 4 quadro 187
    dc.b    $06,$01,$FF,$F9,$00,$04,$FB,$13,$C0,$FC,$00,$BA     ; dur 6 dx -7 dy 4 quadro 186
    dc.b    $06,$01,$FF,$FB,$00,$03,$F9,$11,$C1,$FD,$00,$B9     ; dur 6 dx -5 dy 3 quadro 185
    dc.w    $8117,$0CF2,$8117,$0AF1,$8117,$0DF2,$8117,$0AF2; 0F254
    dc.w    $0000,$00FF,$0000,$0000                     ; 0F264
script_0F26C:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $04,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BD     ; dur 4 dx -8 dy 0 quadro 189
    dc.b    $04,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$C2     ; dur 4 dx -8 dy 0 quadro 194
    dc.b    $04,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BE     ; dur 4 dx -8 dy 0 quadro 190
    dc.b    $04,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$C3     ; dur 4 dx -8 dy 0 quadro 195
    dc.w    $8118,$14F5,$8118,$13F4,$8118,$13F5,$8118,$13F4; 0F29E
    dc.w    $0508,$0005,$F828,$F8FE                     ; 0F2AE
script_0F2B6:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $08,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BF     ; dur 8 dx -8 dy 0 quadro 191
    dc.b    $04,$01,$FF,$F2,$00,$00,$02,$1A,$C4,$00,$00,$C4     ; dur 4 dx -14 dy 0 quadro 196
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$00,$C5     ; dur 4 dx -6 dy 0 quadro 197
    dc.b    $04,$01,$00,$08,$00,$00,$EC,$04,$C4,$00,$00,$C6     ; dur 4 dx 8 dy 0 quadro 198
    dc.b    $01,$01,$00,$14,$00,$00,$E0,$F8,$C4,$00,$00,$C7     ; dur 1 dx 20 dy 0 quadro 199
    dc.b    $03,$01,$00,$14,$00,$00,$E0,$F8,$C4,$00,$00,$C7     ; dur 3 dx 20 dy 0 quadro 199
    dc.b    $04,$00,$00,$08,$00,$00,$EC,$04,$C4,$00,$00,$BF     ; dur 4 dx 8 dy 0 quadro 191
    dc.w    $811B,$0FF8,$811C,$12F3,$011C,$03F3,$811D,$F2F8; 0F30C
    dc.w    $011B,$E5F8,$011B,$E5F8,$011B,$F1F8,$0504,$0000; 0F31C
    dc.w    $102E,$E0F8                                 ; 0F32C
script_0F330:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $FF,$01,$FF,$EC,$00,$00,$08,$20,$C4,$00,$00,$CA     ; dur 255 dx -20 dy 0 quadro 202
    dc.b    $08,$01,$00,$00,$00,$0C,$F4,$0C,$B8,$F4,$00,$C8     ; dur 8 dx 0 dy 12 quadro 200
    dc.w    $811A,$17FC,$8119,$02F2,$0000,$00FF,$0000,$0000; 0F34A
script_0F35A:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $04,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$00,$C8     ; dur 4 dx 0 dy 0 quadro 200
    dc.b    $02,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$00,$C8     ; dur 2 dx 0 dy 0 quadro 200
    dc.b    $3C,$01,$00,$06,$00,$04,$EE,$06,$C0,$FC,$00,$C9     ; dur 60 dx 6 dy 4 quadro 201
    dc.b    $3C,$01,$00,$06,$00,$04,$EE,$06,$C0,$FC,$00,$C9     ; dur 60 dx 6 dy 4 quadro 201
    dc.b    $02,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$00,$C8     ; dur 2 dx 0 dy 0 quadro 200
    dc.w    $8119,$02F2,$8119,$02F2,$8119,$FCE7,$8119,$FCE7; 0F398
    dc.w    $8119,$02F2,$0401,$0000,$000C,$F40C,$B8F4,$00C8; 0F3A8
    dc.w    $0201,$0000,$000C,$F40C,$B8F4,$00C8,$3C01,$0000; 0F3B8
    dc.w    $000C,$F40C,$B8F4,$00C8,$3C01,$FFEC,$0000,$0820; 0F3C8
    dc.w    $C400,$00CA,$0801,$0000,$000C,$F40C,$B8F4,$00C8; 0F3D8
    dc.w    $8119,$02F2,$8119,$02F2,$8119,$02F2,$811A,$17FC; 0F3E8
    dc.w    $8119,$02F2,$0000,$00FF,$0000,$0000         ; 0F3F8
script_0F404:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $1E,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$BF     ; dur 30 dx -8 dy 0 quadro 191
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$BF     ; dur 4 dx -8 dy 0 quadro 191
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C0     ; dur 4 dx -8 dy 0 quadro 192
    dc.b    $04,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C1     ; dur 4 dx -8 dy 0 quadro 193
    dc.b    $08,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C1     ; dur 8 dx -8 dy 0 quadro 193
    dc.b    $0C,$01,$FF,$F8,$00,$00,$08,$08,$28,$28,$00,$C0     ; dur 12 dx -8 dy 0 quadro 192
    dc.w    $8000,$0000,$811B,$0FF3,$8000,$0FF0,$8000,$0FF0; 0F44E
    dc.w    $8000,$0000,$8000,$0000,$0000,$00FF,$0000,$0000; 0F45E
script_0F46E:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $0A,$01,$FF,$F6,$00,$06,$FE,$16,$BE,$FA,$00,$B5     ; dur 10 dx -10 dy 6 quadro 181
    dc.b    $08,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB     ; dur 8 dx -4 dy 0 quadro 203
    dc.b    $08,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB     ; dur 8 dx -4 dy 0 quadro 203
    dc.b    $08,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB     ; dur 8 dx -4 dy 0 quadro 203
    dc.w    $8116,$08F1,$811E,$0000,$811F,$0B00,$8120,$0C00; 0F4A0
    dc.w    $0000,$00FF,$0000,$0000                     ; 0F4B0
script_0F4B8:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $0C,$01,$FF,$FC,$00,$00,$04,$04,$28,$28,$00,$CB     ; dur 12 dx -4 dy 0 quadro 203
    dc.w    $FFFF,$4E71,$4E71                           ; 0F4C6

sub_0F4CC:
    lea.l   ax_battler_no_dragao_azul(pc),a0            ; 0F4CC ax_battler_no_dragao_azul
    move.l  a0,$2(a6)                                   ; 0F4D0 manipulador
    move.w  #$f40c,$52(a6)                              ; 0F4D4
    move.b  #$43,$b(a6)                                 ; 0F4DA paleta
    move.b  #$1,$24(a6)                                 ; 0F4E0 duracao_do_passo
    move.b  #$10,$73(a6)                                ; 0F4E6 golpes_que_da
    move.b  #$30,$72(a6)                                ; 0F4EC golpes_que_recebe
    bsr.w   sub_0FA46                                   ; 0F4F2
    jsr     libera_paleta.l                             ; 0F4F6 Libera a linha de paleta do objeto.
    jsr     aloca_paleta.l                              ; 0F4FC Procura ou carrega a paleta +$0B numa das linhas do hardware.
    move.l  a6,-(a7)                                    ; 0F502
    lea.l   $80(a6),a6                                  ; 0F504 objeto_acoplado
    jsr     libera_paleta.l                             ; 0F508 Libera a linha de paleta do objeto.
    jsr     aloca_paleta.l                              ; 0F50E Procura ou carrega a paleta +$0B numa das linhas do hardware.
    movea.l (a7)+,a6                                    ; 0F514
    moveq   #$13,d0                                     ; 0F516
    jmp     monta_cavaleiro.l                           ; 0F518

* Manipulador de objeto.
ax_battler_no_dragao_azul:
    tst.b   $ec9f.w                                     ; 0F51E magia_em_curso
    beq.b   loc_0F532                                   ; 0F522
    cmpi.b  #$1,$ec9f.w                                 ; 0F524 magia_em_curso
    beq.b   loc_0F532                                   ; 0F52A
    jmp     desenha_base_centro.l                       ; 0F52C
loc_0F532:
    jsr     restaura_posicao.l                          ; 0F532 Volta a posicao base antes do deslocamento do script.
    bclr.b  #$7,$d(a6)                                  ; 0F538
    movea.w $38(a6),a5                                  ; 0F53E registro_de_ia
    tst.b   $79(a6)                                     ; 0F542 golpe_recebido
    beq.b   loc_0F55E                                   ; 0F546
    lea.l   tabela_de_reacoes_ax_no_azul(pc),a0         ; 0F548 tabela_de_reacoes_ax_no_azul
    moveq   #$0,d0                                      ; 0F54C
    move.b  $79(a6),d0                                  ; 0F54E golpe_recebido
    subq.w  #$1,d0                                      ; 0F552
    add.w   d0,d0                                       ; 0F554
    add.w   d0,d0                                       ; 0F556
    movea.l (a0,d0.w),a0                                ; 0F558
    jsr     (a0)                                        ; 0F55C
loc_0F55E:
    btst.b  #$3,$0.w(a6)                                ; 0F55E flags
    bne.b   loc_0F582                                   ; 0F564
    cmpi.b  #$13,$22(a6)                                ; 0F566 estado
    beq.b   loc_0F582                                   ; 0F56C
    cmpi.w  #$1500,$54(a6)                              ; 0F56E altura_do_chao
    bcs.b   loc_0F582                                   ; 0F574
    cmpi.w  #$1400,$18(a6)                              ; 0F576 y
    bcs.b   loc_0F582                                   ; 0F57C
    bsr.w   sub_0FB26                                   ; 0F57E
loc_0F582:
    move.b  $1e(a5),d6                                  ; 0F582
    move.b  $20(a5),d7                                  ; 0F586
    not.b   d7                                          ; 0F58A
    and.b   d6,d7                                       ; 0F58C
    lea.l   tabela_de_estados_ax_no_azul(pc),a0         ; 0F58E tabela_de_estados_ax_no_azul
    moveq   #$0,d0                                      ; 0F592
    move.b  $22(a6),d0                                  ; 0F594 estado
    add.w   d0,d0                                       ; 0F598
    add.w   d0,d0                                       ; 0F59A
    movea.l (a0,d0.w),a0                                ; 0F59C
    jmp     (a0)                                        ; 0F5A0

sub_0F5A2:
    btst.b  #$0,d7                                      ; 0F5A2
    beq.b   loc_0F5C2                                   ; 0F5A6
    btst.b  #$4,$58(a6)                                 ; 0F5A8 colisao
    beq.b   loc_0F5C2                                   ; 0F5AE
    tst.b   $30(a5)                                     ; 0F5B0
    beq.b   loc_0F5C2                                   ; 0F5B4
    tst.b   $ec9f.w                                     ; 0F5B6 magia_em_curso
    bne.b   loc_0F5C2                                   ; 0F5BA
    jmp     magia_ax.l                                  ; 0F5BC
loc_0F5C2:
    move.w  #$1,ccr                                     ; 0F5C2
    rts                                                 ; 0F5C6
loc_0F5C8:
    move.b  #$0,$22(a6)                                 ; 0F5C8 estado
    lea.l   script_0FD70(pc),a0                         ; 0F5CE script_0FD70
    move.l  a0,$28(a6)                                  ; 0F5D2 script
    clr.b   $23(a6)                                     ; 0F5D6 passo_do_script
    move.b  #$1,$24(a6)                                 ; 0F5DA duracao_do_passo
    moveq   #$0,d0                                      ; 0F5E0
    move.w  d0,$40(a6)                                  ; 0F5E2 vel_x
    move.w  d0,$44(a6)                                  ; 0F5E6 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 0F5EA vel_z
    move.w  d0,$4a(a6)                                  ; 0F5EE alvo_vel_z
    moveq   #$0,d6                                      ; 0F5F2
    moveq   #$0,d7                                      ; 0F5F4

ax_no_azul_estado_00:
    bsr.w   sub_0F5A2                                   ; 0F5F6
    bcc.w   loc_0FA1C                                   ; 0F5FA
    btst.b  #$1,d7                                      ; 0F5FE
    bne.w   ax_no_azul_estado_29                        ; 0F602
    btst.b  #$2,d7                                      ; 0F606
    beq.b   loc_0F616                                   ; 0F60A
    btst.b  #$4,$58(a6)                                 ; 0F60C colisao
    bne.w   loc_0F854                                   ; 0F612
loc_0F616:
    andi.w  #$f0,d6                                     ; 0F616
    bne.w   loc_0F622                                   ; 0F61A
    bra.w   loc_0FB96                                   ; 0F61E
loc_0F622:
    move.b  #$1,$22(a6)                                 ; 0F622 estado
    clr.b   $23(a6)                                     ; 0F628 passo_do_script
    move.b  #$1,$24(a6)                                 ; 0F62C duracao_do_passo

ax_no_azul_estado_01:
    bsr.w   sub_0F5A2                                   ; 0F632
    bcc.w   loc_0FA1C                                   ; 0F636
    tst.b   $2d(a5)                                     ; 0F63A
    bne.w   loc_0F738                                   ; 0F63E
    btst.b  #$1,d7                                      ; 0F642
    bne.w   ax_no_azul_estado_29                        ; 0F646
    btst.b  #$2,d7                                      ; 0F64A
    beq.b   loc_0F65A                                   ; 0F64E
    btst.b  #$4,$58(a6)                                 ; 0F650 colisao
    bne.w   loc_0F854                                   ; 0F656
loc_0F65A:
    moveq   #$20,d0                                     ; 0F65A
    move.w  d0,$42(a6)                                  ; 0F65C acel_x
    move.w  d0,$48(a6)                                  ; 0F660 acel_z
    andi.w  #$f0,d6                                     ; 0F664
    bne.b   loc_0F694                                   ; 0F668
    subq.b  #$1,$25(a6)                                 ; 0F66A
    beq.w   loc_0F5C8                                   ; 0F66E
    moveq   #$0,d0                                      ; 0F672
    move.w  d0,$44(a6)                                  ; 0F674 alvo_vel_x
    move.w  d0,$4a(a6)                                  ; 0F678 alvo_vel_z
    tst.w   $40(a6)                                     ; 0F67C vel_x
    bne.w   loc_0FB96                                   ; 0F680
    tst.w   $46(a6)                                     ; 0F684 vel_z
    bne.w   loc_0FB96                                   ; 0F688
    addq.b  #$1,$24(a6)                                 ; 0F68C duracao_do_passo
    bra.w   loc_0FB96                                   ; 0F690
loc_0F694:
    move.b  #$3c,$25(a6)                                ; 0F694
    move.b  d6,d0                                       ; 0F69A
    andi.b  #$c0,d0                                     ; 0F69C
    beq.b   loc_0F6D8                                   ; 0F6A0
    move.b  d6,d0                                       ; 0F6A2
    andi.b  #$30,d0                                     ; 0F6A4
    beq.b   loc_0F6FA                                   ; 0F6A8
    moveq   #$16,d0                                     ; 0F6AA
    move.w  d0,$42(a6)                                  ; 0F6AC acel_x
    move.w  d0,$48(a6)                                  ; 0F6B0 acel_z
    move.w  #$fef0,$44(a6)                              ; 0F6B4 alvo_vel_x
    move.w  #$110,$4a(a6)                               ; 0F6BA alvo_vel_z
    bset.b  #$4,$c(a6)                                  ; 0F6C0 direcao(b7)/costas(b4)
    btst.b  #$4,d6                                      ; 0F6C6
    bne.b   loc_0F70A                                   ; 0F6CA
    neg.w   $4a(a6)                                     ; 0F6CC alvo_vel_z
    bclr.b  #$4,$c(a6)                                  ; 0F6D0 direcao(b7)/costas(b4)
    bra.b   loc_0F70A                                   ; 0F6D6
loc_0F6D8:
    clr.w   $44(a6)                                     ; 0F6D8 alvo_vel_x
    move.w  #$180,$4a(a6)                               ; 0F6DC alvo_vel_z
    bset.b  #$4,$c(a6)                                  ; 0F6E2 direcao(b7)/costas(b4)
    btst.b  #$4,d6                                      ; 0F6E8
    bne.b   loc_0F720                                   ; 0F6EC
    neg.w   $4a(a6)                                     ; 0F6EE alvo_vel_z
    bclr.b  #$4,$c(a6)                                  ; 0F6F2 direcao(b7)/costas(b4)
    bra.b   loc_0F720                                   ; 0F6F8
loc_0F6FA:
    bset.b  #$4,$c(a6)                                  ; 0F6FA direcao(b7)/costas(b4)
    clr.w   $4a(a6)                                     ; 0F700 alvo_vel_z
    move.w  #$fe80,$44(a6)                              ; 0F704 alvo_vel_x
loc_0F70A:
    bset.b  #$7,$c(a6)                                  ; 0F70A direcao(b7)/costas(b4)
    btst.b  #$7,d6                                      ; 0F710
    bne.b   loc_0F720                                   ; 0F714
    neg.w   $44(a6)                                     ; 0F716 alvo_vel_x
    bclr.b  #$7,$c(a6)                                  ; 0F71A direcao(b7)/costas(b4)
loc_0F720:
    lea.l   script_0FD8A(pc),a0                         ; 0F720 script_0FD8A
    btst.b  #$4,$c(a6)                                  ; 0F724 direcao(b7)/costas(b4)
    bne.b   loc_0F730                                   ; 0F72A
    lea.l   script_0FDD4(pc),a0                         ; 0F72C script_0FDD4
loc_0F730:
    move.l  a0,$28(a6)                                  ; 0F730 script
    bra.w   loc_0FB96                                   ; 0F734
loc_0F738:
    move.b  #$2,$22(a6)                                 ; 0F738 estado
    moveq   #$0,d0                                      ; 0F73E
    move.w  d0,$46(a6)                                  ; 0F740 vel_z
    move.w  d0,$4a(a6)                                  ; 0F744 alvo_vel_z
    move.b  d0,$23(a6)                                  ; 0F748 passo_do_script
    move.b  #$1,$24(a6)                                 ; 0F74C duracao_do_passo
    lea.l   script_0FE1E(pc),a0                         ; 0F752 script_0FE1E
    move.l  a0,$28(a6)                                  ; 0F756 script

ax_no_azul_estado_02:
    bsr.w   sub_0F5A2                                   ; 0F75A
    bcc.w   loc_0FA1C                                   ; 0F75E
    btst.b  #$1,d7                                      ; 0F762
    bne.w   loc_0F7DA                                   ; 0F766
    btst.b  #$2,d7                                      ; 0F76A
    beq.b   loc_0F78C                                   ; 0F76E
    btst.b  #$4,$58(a6)                                 ; 0F770 colisao
    beq.b   loc_0F78C                                   ; 0F776
    move.w  #$100,d0                                    ; 0F778
    tst.w   $40(a6)                                     ; 0F77C vel_x
    bpl.b   loc_0F784                                   ; 0F780
    neg.w   d0                                          ; 0F782
loc_0F784:
    move.w  d0,$40(a6)                                  ; 0F784 vel_x
    bra.w   loc_0F84C                                   ; 0F788
loc_0F78C:
    move.b  $58(a6),d0                                  ; 0F78C colisao
    andi.w  #$c0,d0                                     ; 0F790
    bne.w   loc_0F5C8                                   ; 0F794
    andi.w  #$f0,d6                                     ; 0F798
    move.w  #$80,$42(a6)                                ; 0F79C acel_x
    cmpi.w  #$80,d6                                     ; 0F7A2
    beq.b   loc_0F7CA                                   ; 0F7A6
    cmpi.w  #$40,d6                                     ; 0F7A8
    beq.b   loc_0F7BA                                   ; 0F7AC
    lea.l   script_0FD8A(pc),a0                         ; 0F7AE script_0FD8A
    move.l  a0,$28(a6)                                  ; 0F7B2 script
    bra.w   loc_0F622                                   ; 0F7B6
loc_0F7BA:
    bclr.b  #$7,$c(a6)                                  ; 0F7BA direcao(b7)/costas(b4)
    move.w  #$400,$44(a6)                               ; 0F7C0 alvo_vel_x
    bra.w   loc_0FB96                                   ; 0F7C6
loc_0F7CA:
    bset.b  #$7,$c(a6)                                  ; 0F7CA direcao(b7)/costas(b4)
    move.w  #$fc00,$44(a6)                              ; 0F7D0 alvo_vel_x
    bra.w   loc_0FB96                                   ; 0F7D6
loc_0F7DA:
    move.b  #$3,$22(a6)                                 ; 0F7DA estado
    move.w  #$fd00,$4c(a6)                              ; 0F7E0 vel_y
    clr.b   $23(a6)                                     ; 0F7E6 passo_do_script
    move.b  #$1,$24(a6)                                 ; 0F7EA duracao_do_passo
    lea.l   script_0FF54(pc),a0                         ; 0F7F0 script_0FF54
    move.l  a0,$28(a6)                                  ; 0F7F4 script
    bclr.b  #$4,$58(a6)                                 ; 0F7F8 colisao
    clr.b   $25(a6)                                     ; 0F7FE

ax_no_azul_estado_03:
    btst.b  #$4,$58(a6)                                 ; 0F802 colisao
    bne.b   loc_0F834                                   ; 0F808
    tst.b   $25(a6)                                     ; 0F80A
    bne.b   loc_0F828                                   ; 0F80E
    move.b  $58(a6),d0                                  ; 0F810 colisao
    andi.w  #$c0,d0                                     ; 0F814
    bne.b   loc_0F828                                   ; 0F818
    moveq   #$1,d5                                      ; 0F81A
    move.l  a5,-(a7)                                    ; 0F81C
    moveq   #$0,d0                                      ; 0F81E
    movea.l (a7)+,a5                                    ; 0F820
    tst.b   d0                                          ; 0F822
    beq.w   loc_0FB96                                   ; 0F824
loc_0F828:
    clr.w   $40(a6)                                     ; 0F828 vel_x
    clr.w   $44(a6)                                     ; 0F82C alvo_vel_x
    bra.w   loc_0FB96                                   ; 0F830
loc_0F834:
    move.b  #$80,d6                                     ; 0F834
    moveq   #$0,d7                                      ; 0F838
    btst.b  #$7,$c(a6)                                  ; 0F83A direcao(b7)/costas(b4)
    bne.w   loc_0F622                                   ; 0F840
    move.b  #$40,d6                                     ; 0F844
    bra.w   loc_0F622                                   ; 0F848
loc_0F84C:
    move.b  #$5,$22(a6)                                 ; 0F84C estado
    bra.b   loc_0F85A                                   ; 0F852
loc_0F854:
    move.b  #$4,$22(a6)                                 ; 0F854 estado
loc_0F85A:
    lea.l   script_0FF6E(pc),a0                         ; 0F85A script_0FF6E
    move.l  a0,$28(a6)                                  ; 0F85E script
    move.b  #$7,$24(a6)                                 ; 0F862 duracao_do_passo
    moveq   #$0,d0                                      ; 0F868
    move.b  d0,$23(a6)                                  ; 0F86A passo_do_script
    move.w  d0,$40(a6)                                  ; 0F86E vel_x
    move.w  d0,$42(a6)                                  ; 0F872 acel_x
    move.w  d0,$44(a6)                                  ; 0F876 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 0F87A vel_z
    move.w  d0,$48(a6)                                  ; 0F87E acel_z
    move.w  d0,$4a(a6)                                  ; 0F882 alvo_vel_z
    bclr.b  #$4,$58(a6)                                 ; 0F886 colisao

ax_no_azul_estado_04:
    cmpi.b  #$1,$23(a6)                                 ; 0F88C passo_do_script
    bcs.w   loc_0FB96                                   ; 0F892
    bne.b   loc_0F8E2                                   ; 0F896
    cmpi.b  #$1,$24(a6)                                 ; 0F898 duracao_do_passo
    bne.w   loc_0FB96                                   ; 0F89E
    move.w  #$fa00,d0                                   ; 0F8A2
    cmpi.b  #$4,$22(a6)                                 ; 0F8A6 estado
    beq.b   loc_0F8B2                                   ; 0F8AC
    move.w  #$f800,d0                                   ; 0F8AE
loc_0F8B2:
    move.w  d0,$4c(a6)                                  ; 0F8B2 vel_y
    andi.w  #$c0,d6                                     ; 0F8B6
    beq.w   loc_0FB96                                   ; 0F8BA
    move.w  #$ff00,d1                                   ; 0F8BE
    bset.b  #$7,$c(a6)                                  ; 0F8C2 direcao(b7)/costas(b4)
    btst.b  #$7,d6                                      ; 0F8C8
    bne.b   loc_0F8D6                                   ; 0F8CC
    bclr.b  #$7,$c(a6)                                  ; 0F8CE direcao(b7)/costas(b4)
    neg.w   d1                                          ; 0F8D4
loc_0F8D6:
    move.w  d1,$40(a6)                                  ; 0F8D6 vel_x
    move.w  d1,$44(a6)                                  ; 0F8DA alvo_vel_x
    bra.w   loc_0FB96                                   ; 0F8DE
loc_0F8E2:
    btst.b  #$4,$58(a6)                                 ; 0F8E2 colisao
    bne.b   loc_0F934                                   ; 0F8E8
    move.b  #$ff,$24(a6)                                ; 0F8EA duracao_do_passo
    move.b  #$2,$23(a6)                                 ; 0F8F0 passo_do_script
    tst.b   $4c(a6)                                     ; 0F8F6 vel_y
    bmi.b   loc_0F902                                   ; 0F8FA
    move.b  #$3,$23(a6)                                 ; 0F8FC passo_do_script
loc_0F902:
    clr.w   $44(a6)                                     ; 0F902 alvo_vel_x
    move.w  #$10,$42(a6)                                ; 0F906 acel_x
    andi.w  #$c0,d6                                     ; 0F90C
    beq.w   loc_0FB96                                   ; 0F910
    move.w  #$ff00,d1                                   ; 0F914
    bset.b  #$7,$c(a6)                                  ; 0F918 direcao(b7)/costas(b4)
    btst.b  #$7,d6                                      ; 0F91E
    bne.b   loc_0F92C                                   ; 0F922
    bclr.b  #$7,$c(a6)                                  ; 0F924 direcao(b7)/costas(b4)
    neg.w   d1                                          ; 0F92A
loc_0F92C:
    move.w  d1,$44(a6)                                  ; 0F92C alvo_vel_x
    bra.w   loc_0FB96                                   ; 0F930
loc_0F934:
    cmpi.b  #$4,$23(a6)                                 ; 0F934 passo_do_script
    beq.b   loc_0F964                                   ; 0F93A
    move.b  #$4,$22(a6)                                 ; 0F93C estado
    lea.l   script_0FF6E(pc),a0                         ; 0F942 script_0FF6E
    move.l  a0,$28(a6)                                  ; 0F946 script
    move.b  #$4,$23(a6)                                 ; 0F94A passo_do_script
    move.b  #$7,$24(a6)                                 ; 0F950 duracao_do_passo
    moveq   #$0,d0                                      ; 0F956
    move.w  d0,$40(a6)                                  ; 0F958 vel_x
    move.w  d0,$42(a6)                                  ; 0F95C acel_x
    move.w  d0,$44(a6)                                  ; 0F960 alvo_vel_x
loc_0F964:
    cmpi.b  #$1,$24(a6)                                 ; 0F964 duracao_do_passo
    beq.w   loc_0F5C8                                   ; 0F96A
    bra.w   loc_0FB96                                   ; 0F96E

ax_no_azul_estado_29:
    lea.l   tabela_de_alcance_dos_golpes_ax_no_azul(pc),a1; 0F972 tabela_de_alcance_dos_golpes_ax_no_azul
    jsr     jogador_escolhe_ataque.l                    ; 0F976 Jogador: testa os inimigos e escolhe o golpe conforme distancia e estado do alvo.
    lea.l   tabela_de_golpes_ax_no_azul(pc),a0          ; 0F97C tabela_de_golpes_ax_no_azul
    add.w   d3,d3                                       ; 0F980
    add.w   d3,d3                                       ; 0F982
    movea.l (a0,d3.w),a0                                ; 0F984
    jmp     (a0)                                        ; 0F988

ax_no_azul_golpe_0:
    move.b  #$16,$22(a6)                                ; 0F98A estado
    lea.l   script_0FE68(pc),a0                         ; 0F990 script_0FE68
loc_0F994:
    move.l  a0,$28(a6)                                  ; 0F994 script
    move.b  #$1,$24(a6)                                 ; 0F998 duracao_do_passo
    moveq   #$0,d0                                      ; 0F99E
    move.b  d0,$23(a6)                                  ; 0F9A0 passo_do_script
    move.w  d0,$40(a6)                                  ; 0F9A4 vel_x
    move.w  d0,$42(a6)                                  ; 0F9A8 acel_x
    move.w  d0,$44(a6)                                  ; 0F9AC alvo_vel_x
    move.w  d0,$46(a6)                                  ; 0F9B0 vel_z
    move.w  d0,$48(a6)                                  ; 0F9B4 acel_z
    move.w  d0,$4a(a6)                                  ; 0F9B8 alvo_vel_z

ax_no_azul_estado_20:
    tst.b   $23(a6)                                     ; 0F9BC passo_do_script
    bne.w   loc_0F9FE                                   ; 0F9C0
    cmpi.b  #$2,$24(a6)                                 ; 0F9C4 duracao_do_passo
    bcs.w   loc_0FB96                                   ; 0F9CA
    beq.w   loc_0F5C8                                   ; 0F9CE
    bsr.w   sub_0F5A2                                   ; 0F9D2
    bcc.w   loc_0FA1C                                   ; 0F9D6
    btst.b  #$1,d7                                      ; 0F9DA
    bne.w   ax_no_azul_estado_29                        ; 0F9DE
    btst.b  #$2,d7                                      ; 0F9E2
    beq.b   loc_0F9F2                                   ; 0F9E6
    btst.b  #$4,$58(a6)                                 ; 0F9E8 colisao
    bne.w   loc_0F854                                   ; 0F9EE
loc_0F9F2:
    andi.w  #$f0,d6                                     ; 0F9F2
    bne.w   loc_0F622                                   ; 0F9F6
    bra.w   loc_0FB96                                   ; 0F9FA
loc_0F9FE:
    cmpi.b  #$3,$23(a6)                                 ; 0F9FE passo_do_script
    bne.w   loc_0FB96                                   ; 0FA04
    cmpi.b  #$1,$24(a6)                                 ; 0FA08 duracao_do_passo
    bne.w   loc_0FB96                                   ; 0FA0E
    jsr     sub_2EC90.l                                 ; 0FA12
    bra.w   loc_0FB96                                   ; 0FA18
loc_0FA1C:
    move.b  #$1,$ec9f.w                                 ; 0FA1C magia_em_curso
    move.b  $ed09.w,$eca1.w                             ; 0FA22
    move.b  #$1f,$22(a6)                                ; 0FA28 estado
    lea.l   script_0FD26(pc),a0                         ; 0FA2E script_0FD26
    bra.w   loc_0F994                                   ; 0FA32

ax_no_azul_estado_31:
    tst.b   $ec9f.w                                     ; 0FA36 magia_em_curso
    bne.w   loc_0FB96                                   ; 0FA3A
    clr.b   $30(a5)                                     ; 0FA3E
    bra.w   loc_0F5C8                                   ; 0FA42

sub_0FA46:
    move.b  #$b,$22(a6)                                 ; 0FA46 estado
    lea.l   script_1001C(pc),a0                         ; 0FA4C script_1001C
    move.b  #$ff,$79(a6)                                ; 0FA50 golpe_recebido
    clr.b   $7a(a6)                                     ; 0FA56
    bra.b   loc_0FA80                                   ; 0FA5A

ax_no_azul_reacao_00:
    moveq   #-$6b,d0                                    ; 0FA5C
    jsr     toca_som.l                                  ; 0FA5E Poe o comando D0 na fila $EC40.
    jsr     sub_2E498.l                                 ; 0FA64
    jmp     sub_0D34A.l                                 ; 0FA6A
    move.b  #$6,$22(a6)                                 ; 0FA70 estado
    lea.l   script_0FFC8(pc),a0                         ; 0FA76 script_0FFC8
    move.b  #$ff,$79(a6)                                ; 0FA7A golpe_recebido
loc_0FA80:
    move.b  $79(a6),$7b(a6)                             ; 0FA80 golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                     ; 0FA86 golpe_recebido
    move.l  a0,$28(a6)                                  ; 0FA8A script
    clr.b   $23(a6)                                     ; 0FA8E passo_do_script
    move.b  #$1,$24(a6)                                 ; 0FA92 duracao_do_passo
    moveq   #$0,d0                                      ; 0FA98
    move.w  d0,$40(a6)                                  ; 0FA9A vel_x
    move.w  d0,$44(a6)                                  ; 0FA9E alvo_vel_x
    move.w  d0,$46(a6)                                  ; 0FAA2 vel_z
    move.w  d0,$4a(a6)                                  ; 0FAA6 alvo_vel_z
    move.b  $7a(a6),d0                                  ; 0FAAA
    jmp     desconta_energia.l                          ; 0FAAE

ax_no_azul_estado_06:
    tst.b   $23(a6)                                     ; 0FAB4 passo_do_script
    bne.w   loc_0FB96                                   ; 0FAB8
    cmpi.b  #$2,$24(a6)                                 ; 0FABC duracao_do_passo
    bne.w   loc_0FB96                                   ; 0FAC2
    clr.b   $7b(a6)                                     ; 0FAC6 vulnerabilidade
    bra.w   loc_0F5C8                                   ; 0FACA
    tst.b   $70(a6)                                     ; 0FACE energia
    beq.w   sub_0FB26                                   ; 0FAD2
    move.b  #$ff,$7b(a6)                                ; 0FAD6 vulnerabilidade
    clr.b   $79(a6)                                     ; 0FADC golpe_recebido
    move.b  #$12,$22(a6)                                ; 0FAE0 estado
    lea.l   script_10066(pc),a0                         ; 0FAE6 script_10066
    move.l  a0,$28(a6)                                  ; 0FAEA script
    clr.b   $23(a6)                                     ; 0FAEE passo_do_script
    move.b  #$1,$24(a6)                                 ; 0FAF2 duracao_do_passo
    moveq   #$0,d0                                      ; 0FAF8
    move.w  d0,$40(a6)                                  ; 0FAFA vel_x
    move.w  d0,$44(a6)                                  ; 0FAFE alvo_vel_x
    move.w  d0,$46(a6)                                  ; 0FB02 vel_z
    move.w  d0,$4a(a6)                                  ; 0FB06 alvo_vel_z
    rts                                                 ; 0FB0A

ax_no_azul_estado_18:
    tst.b   $23(a6)                                     ; 0FB0C passo_do_script
    bne.w   loc_0FB96                                   ; 0FB10
    cmpi.b  #$2,$24(a6)                                 ; 0FB14 duracao_do_passo
    bne.w   loc_0FB96                                   ; 0FB1A
    clr.b   $7b(a6)                                     ; 0FB1E vulnerabilidade
    bra.w   loc_0F5C8                                   ; 0FB22

sub_0FB26:
    jsr     sub_0A824.l                                 ; 0FB26
    clr.b   $70(a6)                                     ; 0FB2C energia
    move.b  #$ff,$7b(a6)                                ; 0FB30 vulnerabilidade
    clr.b   $79(a6)                                     ; 0FB36 golpe_recebido
    move.b  #$13,$22(a6)                                ; 0FB3A estado
    lea.l   script_10066(pc),a0                         ; 0FB40 script_10066
    move.l  a0,$28(a6)                                  ; 0FB44 script
    clr.b   $23(a6)                                     ; 0FB48 passo_do_script
    move.b  #$1,$24(a6)                                 ; 0FB4C duracao_do_passo
    moveq   #$0,d0                                      ; 0FB52
    move.w  d0,$40(a6)                                  ; 0FB54 vel_x
    move.w  d0,$44(a6)                                  ; 0FB58 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 0FB5C vel_z
    move.w  d0,$4a(a6)                                  ; 0FB60 alvo_vel_z
    rts                                                 ; 0FB64

ax_no_azul_estado_19:
    tst.b   $23(a6)                                     ; 0FB66 passo_do_script
    bne.w   loc_0FB96                                   ; 0FB6A
    cmpi.b  #$2,$24(a6)                                 ; 0FB6E duracao_do_passo
    bne.w   loc_0FB96                                   ; 0FB74
    jsr     libera_paleta.l                             ; 0FB78 Libera a linha de paleta do objeto.
    clr.b   $7b(a6)                                     ; 0FB7E vulnerabilidade
    movea.w $1c(a5),a0                                  ; 0FB82
    bset.b  #$5,(a0)                                    ; 0FB86
    jsr     oculta_sprite.l                             ; 0FB8A Marca o registro de sprite como escondido.
    clr.w   $0.w(a6)                                    ; 0FB90 flags
    rts                                                 ; 0FB94
loc_0FB96:
    jsr     acelera_x.l                                 ; 0FB96 Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z.l                                 ; 0FB9C Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade.l                                 ; 0FBA2 Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao.l                           ; 0FBA8 Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     sub_0AF7A.l                                 ; 0FBAE
    jsr     colisao_cenario.l                           ; 0FBB4 Compara com o mapa de alturas.
    jsr     script_com_caixa_salvando.l                 ; 0FBBA Salva a posicao base e cai em $BD66.
    jsr     aplica_golpe.l                              ; 0FBC0 Colisao golpe contra corpo; escreve +$79 no alvo.
    tst.b   d0                                          ; 0FBC6
    beq.b   loc_0FBD8                                   ; 0FBC8
    cmpi.b  #$3,$22(a6)                                 ; 0FBCA estado
    bne.b   loc_0FBD8                                   ; 0FBD0
    move.b  #$1,$25(a6)                                 ; 0FBD2
loc_0FBD8:
    jmp     desenha_base_centro.l                       ; 0FBD8
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 0FBDE
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 0FBEE
tabela_de_estados_ax_no_azul:
    dc.l    ax_no_azul_estado_00
    dc.l    ax_no_azul_estado_01
    dc.l    ax_no_azul_estado_02
    dc.l    ax_no_azul_estado_03
    dc.l    ax_no_azul_estado_04
    dc.l    ax_no_azul_estado_04
    dc.l    ax_no_azul_estado_06
    dc.l    ax_no_azul_estado_06
    dc.l    ax_no_azul_estado_06
    dc.l    ax_no_azul_estado_06
    dc.l    ax_no_azul_estado_06
    dc.l    ax_no_azul_estado_06
    dc.l    ax_no_azul_estado_06
    dc.l    ax_no_azul_estado_06
    dc.l    ax_no_azul_estado_06
    dc.l    ax_no_azul_estado_06
    dc.l    ax_no_azul_estado_06
    dc.l    ax_no_azul_estado_06
    dc.l    ax_no_azul_estado_18
    dc.l    ax_no_azul_estado_19
    dc.l    ax_no_azul_estado_20
    dc.l    ax_no_azul_estado_20
    dc.l    ax_no_azul_estado_20
    dc.l    ax_no_azul_estado_20
    dc.l    ax_no_azul_estado_20
    dc.l    ax_no_azul_estado_20
    dc.l    ax_no_azul_estado_20
    dc.l    ax_no_azul_estado_20
    dc.l    ax_no_azul_estado_20
    dc.l    ax_no_azul_estado_29
    dc.l    ax_no_azul_estado_29
    dc.l    ax_no_azul_estado_31
tabela_de_reacoes_ax_no_azul:
    dc.l    ax_no_azul_reacao_00
    dc.l    ax_no_azul_reacao_00
    dc.l    ax_no_azul_reacao_00
    dc.l    ax_no_azul_reacao_00
    dc.l    ax_no_azul_reacao_00
    dc.l    ax_no_azul_reacao_00
    dc.l    ax_no_azul_reacao_00
    dc.l    ax_no_azul_reacao_00
    dc.l    ax_no_azul_reacao_00
    dc.l    ax_no_azul_reacao_00
    dc.l    ax_no_azul_reacao_00
    dc.l    ax_no_azul_reacao_00
tabela_de_alcance_dos_golpes_ax_no_azul:
    dc.w    $0000,$FE68,$0000,$FE68,$0000,$FE68,$0000,$FE68; 0FCA6
    dc.w    $0000,$FE68,$0000,$FE68,$0000,$FE68         ; 0FCB6
tabela_de_golpes_ax_no_azul:
    dc.l    ax_no_azul_golpe_0
    dc.l    ax_no_azul_golpe_0
    dc.l    ax_no_azul_golpe_0
    dc.l    ax_no_azul_golpe_0
    dc.l    ax_no_azul_golpe_0
    dc.l    ax_no_azul_golpe_0
    dc.l    ax_no_azul_golpe_0
    dc.w    $0000,$0000,$0100,$0000,$FF00,$0000,$0000,$0000; 0FCDE
    dc.w    $0000,$FF00,$00B5,$FF4B,$FF4B,$FF4B,$0000,$0000; 0FCEE
    dc.w    $0000,$0100,$00B5,$00B5,$FF4B,$00B5,$0000,$0000; 0FCFE
    dc.w    $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000; 0FD0E
    dc.w    $0000,$00FF,$0000,$0000                     ; 0FD1E
script_0FD26:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $FF,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 255 dx 5 dy 0 quadro 637
    dc.b    $06,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 6 dx 5 dy 0 quadro 637
    dc.b    $FF,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 255 dx 5 dy 0 quadro 637
    dc.b    $FF,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 255 dx 5 dy 0 quadro 637
    dc.w    $843B,$F400,$843A,$F600,$843B,$F400,$843B,$F400; 0FD58
    dc.w    $0000,$00FF,$0000,$0000                     ; 0FD68
script_0FD70:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $06,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 6 dx -6 dy 0 quadro 625
    dc.w    $811B,$0EEE,$0000,$00FF,$0000,$0000         ; 0FD7E
script_0FD8A:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$00,$0A,$00,$0B,$EA,$02,$B9,$F5,$02,$65     ; dur 6 dx 10 dy 11 quadro 613
    dc.b    $06,$01,$00,$09,$00,$0C,$EB,$03,$B8,$F4,$02,$66     ; dur 6 dx 9 dy 12 quadro 614
    dc.b    $06,$01,$00,$06,$00,$02,$EE,$06,$C2,$FE,$02,$67     ; dur 6 dx 6 dy 2 quadro 615
    dc.b    $06,$01,$00,$07,$00,$03,$ED,$05,$C1,$FD,$02,$68     ; dur 6 dx 7 dy 3 quadro 616
    dc.w    $8116,$FAE8,$8116,$FBE8,$8116,$FEF1,$8116,$FDF1; 0FDBC
    dc.w    $0000,$00FF,$0000,$0000                     ; 0FDCC
script_0FDD4:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$69     ; dur 6 dx -5 dy 0 quadro 617
    dc.b    $06,$01,$FF,$FA,$00,$05,$FA,$12,$BF,$FB,$02,$6A     ; dur 6 dx -6 dy 5 quadro 618
    dc.b    $06,$01,$00,$04,$00,$03,$F0,$08,$C1,$FD,$02,$6B     ; dur 6 dx 4 dy 3 quadro 619
    dc.b    $06,$01,$FF,$FC,$00,$03,$F8,$10,$C1,$FD,$02,$6C     ; dur 6 dx -4 dy 3 quadro 620
    dc.w    $8117,$0EF0,$8117,$0FEC,$8117,$05ED,$8117,$0DEE; 0FE06
    dc.w    $0000,$00FF,$0000,$0000                     ; 0FE16
script_0FE1E:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $04,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$6D     ; dur 4 dx 2 dy 0 quadro 621
    dc.b    $04,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$6E     ; dur 4 dx -5 dy 0 quadro 622
    dc.b    $04,$01,$FF,$FE,$FF,$FE,$F6,$0E,$C6,$02,$02,$6F     ; dur 4 dx -2 dy -2 quadro 623
    dc.b    $04,$01,$FF,$FB,$FF,$FE,$F9,$11,$C6,$02,$02,$70     ; dur 4 dx -5 dy -2 quadro 624
    dc.w    $8118,$07EC,$8118,$0EEA,$8118,$0BEE,$8118,$0EEC; 0FE50
    dc.w    $0508,$0005,$3060,$E8FE                     ; 0FE60
script_0FE68:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $08,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 8 dx -6 dy 0 quadro 625
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 4 dx -6 dy 0 quadro 625
    dc.b    $04,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$75     ; dur 4 dx -4 dy 0 quadro 629
    dc.b    $04,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$76     ; dur 4 dx -4 dy 0 quadro 630
    dc.b    $04,$01,$FF,$FE,$00,$00,$F6,$0E,$C4,$00,$02,$77     ; dur 4 dx -2 dy 0 quadro 631
    dc.b    $1A,$01,$FF,$FE,$00,$00,$F6,$0E,$C4,$00,$02,$77     ; dur 26 dx -2 dy 0 quadro 631
    dc.b    $02,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 2 dx -6 dy 0 quadro 625
    dc.w    $811B,$0EEE,$811B,$0EEE,$811B,$0BEE,$811B,$0BED; 0FEBE
    dc.w    $811B,$0BEF,$811B,$0BEF,$811B,$0EEE         ; 0FECE
script_0FEDA:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $08,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BF     ; dur 8 dx -8 dy 0 quadro 191
    dc.b    $04,$01,$FF,$F2,$00,$00,$02,$1A,$C4,$00,$00,$C4     ; dur 4 dx -14 dy 0 quadro 196
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$00,$C5     ; dur 4 dx -6 dy 0 quadro 197
    dc.b    $04,$01,$00,$08,$00,$00,$EC,$04,$C4,$00,$00,$C6     ; dur 4 dx 8 dy 0 quadro 198
    dc.b    $01,$01,$00,$14,$00,$00,$E0,$F8,$C4,$00,$00,$C7     ; dur 1 dx 20 dy 0 quadro 199
    dc.b    $03,$01,$00,$14,$00,$00,$E0,$F8,$C4,$00,$00,$C7     ; dur 3 dx 20 dy 0 quadro 199
    dc.b    $04,$00,$00,$08,$00,$00,$EC,$04,$C4,$00,$00,$BF     ; dur 4 dx 8 dy 0 quadro 191
    dc.w    $811B,$0FF8,$811C,$12F3,$011C,$03F3,$811D,$F2F8; 0FF30
    dc.w    $011B,$E5F8,$011B,$E5F8,$011B,$F1F8,$0504,$0000; 0FF40
    dc.w    $0034,$D0F0                                 ; 0FF50
script_0FF54:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $FF,$01,$00,$00,$FF,$FC,$F4,$0C,$C8,$04,$02,$7C     ; dur 255 dx 0 dy -4 quadro 636
    dc.w    $811A,$09F0,$0000,$00FF,$0000,$0000         ; 0FF62
script_0FF6E:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 2 dx 13 dy 0 quadro 634
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 2 dx 13 dy 0 quadro 634
    dc.b    $3C,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 60 dx 13 dy 0 quadro 634
    dc.b    $3C,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$7B     ; dur 60 dx 2 dy 0 quadro 635
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 2 dx 13 dy 0 quadro 634
    dc.w    $8119,$F5E8,$8119,$F5E8,$8119,$F5E8,$8119,$FFE6; 0FFAC
    dc.w    $8119,$F5E8,$0000,$00FF,$0000,$0000         ; 0FFBC
script_0FFC8:
    dc.w    $0006,$1E01,$FFFA,$0000,$FA12,$C400,$0271,$0401; 0FFC8
    dc.w    $FFFA,$0000,$FA12,$C400,$0271,$0401,$FFFC,$0000; 0FFD8
    dc.w    $F810,$C400,$0278,$0401,$FFFA,$0000,$FA12,$C400; 0FFE8
    dc.w    $0279,$0801,$FFFA,$0000                     ; 0FFF8
loc_10000:
    dc.w    $FA12,$C400,$0279,$0C01,$FFFC,$0000,$F810,$C400; 10000
    dc.w    $0278,$FFFF,$0000,$00FF,$0000,$0000         ; 10010
script_1001C:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $0A,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 10 dx -6 dy 0 quadro 625
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 8 dx 5 dy 0 quadro 637
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 8 dx 5 dy 0 quadro 637
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 8 dx 5 dy 0 quadro 637
    dc.w    $811B,$0EEE,$811E,$F800,$811F,$0000,$8120,$0000; 1004E
    dc.w    $0000,$00FF,$0000,$0000                     ; 1005E
script_10066:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 8 dx 5 dy 0 quadro 637
    dc.w    $FFFF,$4E71,$4E71                           ; 10074

sub_1007A:
    lea.l   sub_100CC(pc),a0                            ; 1007A
    move.l  a0,$2(a6)                                   ; 1007E manipulador
    move.w  #$f40c,$52(a6)                              ; 10082
    move.b  #$44,$b(a6)                                 ; 10088 paleta
    move.b  #$1,$24(a6)                                 ; 1008E duracao_do_passo
    move.b  #$10,$73(a6)                                ; 10094 golpes_que_da
    move.b  #$30,$72(a6)                                ; 1009A golpes_que_recebe
    bsr.w   sub_105FE                                   ; 100A0
    jsr     libera_paleta.l                             ; 100A4 Libera a linha de paleta do objeto.
    jsr     aloca_paleta.l                              ; 100AA Procura ou carrega a paleta +$0B numa das linhas do hardware.
    move.l  a6,-(a7)                                    ; 100B0
    lea.l   $80(a6),a6                                  ; 100B2 objeto_acoplado
    jsr     libera_paleta.l                             ; 100B6 Libera a linha de paleta do objeto.
    jsr     aloca_paleta.l                              ; 100BC Procura ou carrega a paleta +$0B numa das linhas do hardware.
    movea.l (a7)+,a6                                    ; 100C2
    moveq   #$13,d0                                     ; 100C4
    jmp     monta_cavaleiro.l                           ; 100C6

sub_100CC:
    tst.b   $ec9f.w                                     ; 100CC magia_em_curso
    beq.b   loc_100E0                                   ; 100D0
    cmpi.b  #$1,$ec9f.w                                 ; 100D2 magia_em_curso
    beq.b   loc_100E0                                   ; 100D8
    jmp     desenha_base_centro.l                       ; 100DA
loc_100E0:
    jsr     restaura_posicao.l                          ; 100E0 Volta a posicao base antes do deslocamento do script.
    bclr.b  #$7,$d(a6)                                  ; 100E6
    movea.w $38(a6),a5                                  ; 100EC registro_de_ia
    tst.b   $79(a6)                                     ; 100F0 golpe_recebido
    beq.b   loc_1010C                                   ; 100F4
    lea.l   tabela_de_reacoes_ax_no_vermelho(pc),a0     ; 100F6 tabela_de_reacoes_ax_no_vermelho
    moveq   #$0,d0                                      ; 100FA
    move.b  $79(a6),d0                                  ; 100FC golpe_recebido
    subq.w  #$1,d0                                      ; 10100
    add.w   d0,d0                                       ; 10102
    add.w   d0,d0                                       ; 10104
    movea.l (a0,d0.w),a0                                ; 10106
    jsr     (a0)                                        ; 1010A
loc_1010C:
    btst.b  #$3,$0.w(a6)                                ; 1010C flags
    bne.b   loc_10130                                   ; 10112
    cmpi.b  #$13,$22(a6)                                ; 10114 estado
    beq.b   loc_10130                                   ; 1011A
    cmpi.w  #$1500,$54(a6)                              ; 1011C altura_do_chao
    bcs.b   loc_10130                                   ; 10122
    cmpi.w  #$1400,$18(a6)                              ; 10124 y
    bcs.b   loc_10130                                   ; 1012A
    bsr.w   sub_106DE                                   ; 1012C
loc_10130:
    move.b  $1e(a5),d6                                  ; 10130
    move.b  $20(a5),d7                                  ; 10134
    not.b   d7                                          ; 10138
    and.b   d6,d7                                       ; 1013A
    lea.l   tabela_de_estados_ax_no_vermelho(pc),a0     ; 1013C tabela_de_estados_ax_no_vermelho
    moveq   #$0,d0                                      ; 10140
    move.b  $22(a6),d0                                  ; 10142 estado
    add.w   d0,d0                                       ; 10146
    add.w   d0,d0                                       ; 10148
    movea.l (a0,d0.w),a0                                ; 1014A
    jmp     (a0)                                        ; 1014E

sub_10150:
    btst.b  #$0,d7                                      ; 10150
    beq.b   loc_10170                                   ; 10154
    btst.b  #$4,$58(a6)                                 ; 10156 colisao
    beq.b   loc_10170                                   ; 1015C
    tst.b   $30(a5)                                     ; 1015E
    beq.b   loc_10170                                   ; 10162
    tst.b   $ec9f.w                                     ; 10164 magia_em_curso
    bne.b   loc_10170                                   ; 10168
    jmp     magia_ax.l                                  ; 1016A
loc_10170:
    move.w  #$1,ccr                                     ; 10170
    rts                                                 ; 10174
loc_10176:
    move.b  #$0,$22(a6)                                 ; 10176 estado
    lea.l   script_10928(pc),a0                         ; 1017C script_10928
    move.l  a0,$28(a6)                                  ; 10180 script
    clr.b   $23(a6)                                     ; 10184 passo_do_script
    move.b  #$1,$24(a6)                                 ; 10188 duracao_do_passo
    moveq   #$0,d0                                      ; 1018E
    move.w  d0,$40(a6)                                  ; 10190 vel_x
    move.w  d0,$44(a6)                                  ; 10194 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 10198 vel_z
    move.w  d0,$4a(a6)                                  ; 1019C alvo_vel_z
    moveq   #$0,d6                                      ; 101A0
    moveq   #$0,d7                                      ; 101A2

ax_no_vermelho_estado_00:
    bsr.w   sub_10150                                   ; 101A4
    bcc.w   loc_105D4                                   ; 101A8
    btst.b  #$1,d7                                      ; 101AC
    bne.w   ax_no_vermelho_estado_29                    ; 101B0
    btst.b  #$2,d7                                      ; 101B4
    beq.b   loc_101C4                                   ; 101B8
    btst.b  #$4,$58(a6)                                 ; 101BA colisao
    bne.w   loc_10402                                   ; 101C0
loc_101C4:
    andi.w  #$f0,d6                                     ; 101C4
    bne.w   loc_101D0                                   ; 101C8
    bra.w   loc_1074E                                   ; 101CC
loc_101D0:
    move.b  #$1,$22(a6)                                 ; 101D0 estado
    clr.b   $23(a6)                                     ; 101D6 passo_do_script
    move.b  #$1,$24(a6)                                 ; 101DA duracao_do_passo

ax_no_vermelho_estado_01:
    bsr.w   sub_10150                                   ; 101E0
    bcc.w   loc_105D4                                   ; 101E4
    tst.b   $2d(a5)                                     ; 101E8
    bne.w   loc_102E6                                   ; 101EC
    btst.b  #$1,d7                                      ; 101F0
    bne.w   ax_no_vermelho_estado_29                    ; 101F4
    btst.b  #$2,d7                                      ; 101F8
    beq.b   loc_10208                                   ; 101FC
    btst.b  #$4,$58(a6)                                 ; 101FE colisao
    bne.w   loc_10402                                   ; 10204
loc_10208:
    moveq   #$20,d0                                     ; 10208
    move.w  d0,$42(a6)                                  ; 1020A acel_x
    move.w  d0,$48(a6)                                  ; 1020E acel_z
    andi.w  #$f0,d6                                     ; 10212
    bne.b   loc_10242                                   ; 10216
    subq.b  #$1,$25(a6)                                 ; 10218
    beq.w   loc_10176                                   ; 1021C
    moveq   #$0,d0                                      ; 10220
    move.w  d0,$44(a6)                                  ; 10222 alvo_vel_x
    move.w  d0,$4a(a6)                                  ; 10226 alvo_vel_z
    tst.w   $40(a6)                                     ; 1022A vel_x
    bne.w   loc_1074E                                   ; 1022E
    tst.w   $46(a6)                                     ; 10232 vel_z
    bne.w   loc_1074E                                   ; 10236
    addq.b  #$1,$24(a6)                                 ; 1023A duracao_do_passo
    bra.w   loc_1074E                                   ; 1023E
loc_10242:
    move.b  #$3c,$25(a6)                                ; 10242
    move.b  d6,d0                                       ; 10248
    andi.b  #$c0,d0                                     ; 1024A
    beq.b   loc_10286                                   ; 1024E
    move.b  d6,d0                                       ; 10250
    andi.b  #$30,d0                                     ; 10252
    beq.b   loc_102A8                                   ; 10256
    moveq   #$16,d0                                     ; 10258
    move.w  d0,$42(a6)                                  ; 1025A acel_x
    move.w  d0,$48(a6)                                  ; 1025E acel_z
    move.w  #$fef0,$44(a6)                              ; 10262 alvo_vel_x
    move.w  #$110,$4a(a6)                               ; 10268 alvo_vel_z
    bset.b  #$4,$c(a6)                                  ; 1026E direcao(b7)/costas(b4)
    btst.b  #$4,d6                                      ; 10274
    bne.b   loc_102B8                                   ; 10278
    neg.w   $4a(a6)                                     ; 1027A alvo_vel_z
    bclr.b  #$4,$c(a6)                                  ; 1027E direcao(b7)/costas(b4)
    bra.b   loc_102B8                                   ; 10284
loc_10286:
    clr.w   $44(a6)                                     ; 10286 alvo_vel_x
    move.w  #$180,$4a(a6)                               ; 1028A alvo_vel_z
    bset.b  #$4,$c(a6)                                  ; 10290 direcao(b7)/costas(b4)
    btst.b  #$4,d6                                      ; 10296
    bne.b   loc_102CE                                   ; 1029A
    neg.w   $4a(a6)                                     ; 1029C alvo_vel_z
    bclr.b  #$4,$c(a6)                                  ; 102A0 direcao(b7)/costas(b4)
    bra.b   loc_102CE                                   ; 102A6
loc_102A8:
    bset.b  #$4,$c(a6)                                  ; 102A8 direcao(b7)/costas(b4)
    clr.w   $4a(a6)                                     ; 102AE alvo_vel_z
    move.w  #$fe80,$44(a6)                              ; 102B2 alvo_vel_x
loc_102B8:
    bset.b  #$7,$c(a6)                                  ; 102B8 direcao(b7)/costas(b4)
    btst.b  #$7,d6                                      ; 102BE
    bne.b   loc_102CE                                   ; 102C2
    neg.w   $44(a6)                                     ; 102C4 alvo_vel_x
    bclr.b  #$7,$c(a6)                                  ; 102C8 direcao(b7)/costas(b4)
loc_102CE:
    lea.l   script_10942(pc),a0                         ; 102CE script_10942
    btst.b  #$4,$c(a6)                                  ; 102D2 direcao(b7)/costas(b4)
    bne.b   loc_102DE                                   ; 102D8
    lea.l   script_1098C(pc),a0                         ; 102DA script_1098C
loc_102DE:
    move.l  a0,$28(a6)                                  ; 102DE script
    bra.w   loc_1074E                                   ; 102E2
loc_102E6:
    move.b  #$2,$22(a6)                                 ; 102E6 estado
    moveq   #$0,d0                                      ; 102EC
    move.w  d0,$46(a6)                                  ; 102EE vel_z
    move.w  d0,$4a(a6)                                  ; 102F2 alvo_vel_z
    move.b  d0,$23(a6)                                  ; 102F6 passo_do_script
    move.b  #$1,$24(a6)                                 ; 102FA duracao_do_passo
    lea.l   script_109D6(pc),a0                         ; 10300 script_109D6
    move.l  a0,$28(a6)                                  ; 10304 script

ax_no_vermelho_estado_02:
    bsr.w   sub_10150                                   ; 10308
    bcc.w   loc_105D4                                   ; 1030C
    btst.b  #$1,d7                                      ; 10310
    bne.w   loc_10388                                   ; 10314
    btst.b  #$2,d7                                      ; 10318
    beq.b   loc_1033A                                   ; 1031C
    btst.b  #$4,$58(a6)                                 ; 1031E colisao
    beq.b   loc_1033A                                   ; 10324
    move.w  #$100,d0                                    ; 10326
    tst.w   $40(a6)                                     ; 1032A vel_x
    bpl.b   loc_10332                                   ; 1032E
    neg.w   d0                                          ; 10330
loc_10332:
    move.w  d0,$40(a6)                                  ; 10332 vel_x
    bra.w   loc_103FA                                   ; 10336
loc_1033A:
    move.b  $58(a6),d0                                  ; 1033A colisao
    andi.w  #$c0,d0                                     ; 1033E
    bne.w   loc_10176                                   ; 10342
    andi.w  #$f0,d6                                     ; 10346
    move.w  #$80,$42(a6)                                ; 1034A acel_x
    cmpi.w  #$80,d6                                     ; 10350
    beq.b   loc_10378                                   ; 10354
    cmpi.w  #$40,d6                                     ; 10356
    beq.b   loc_10368                                   ; 1035A
    lea.l   script_10942(pc),a0                         ; 1035C script_10942
    move.l  a0,$28(a6)                                  ; 10360 script
    bra.w   loc_101D0                                   ; 10364
loc_10368:
    bclr.b  #$7,$c(a6)                                  ; 10368 direcao(b7)/costas(b4)
    move.w  #$400,$44(a6)                               ; 1036E alvo_vel_x
    bra.w   loc_1074E                                   ; 10374
loc_10378:
    bset.b  #$7,$c(a6)                                  ; 10378 direcao(b7)/costas(b4)
    move.w  #$fc00,$44(a6)                              ; 1037E alvo_vel_x
    bra.w   loc_1074E                                   ; 10384
loc_10388:
    move.b  #$3,$22(a6)                                 ; 10388 estado
    move.w  #$fd00,$4c(a6)                              ; 1038E vel_y
    clr.b   $23(a6)                                     ; 10394 passo_do_script
    move.b  #$1,$24(a6)                                 ; 10398 duracao_do_passo
    lea.l   script_10B0C(pc),a0                         ; 1039E script_10B0C
    move.l  a0,$28(a6)                                  ; 103A2 script
    bclr.b  #$4,$58(a6)                                 ; 103A6 colisao
    clr.b   $25(a6)                                     ; 103AC

ax_no_vermelho_estado_03:
    btst.b  #$4,$58(a6)                                 ; 103B0 colisao
    bne.b   loc_103E2                                   ; 103B6
    tst.b   $25(a6)                                     ; 103B8
    bne.b   loc_103D6                                   ; 103BC
    move.b  $58(a6),d0                                  ; 103BE colisao
    andi.w  #$c0,d0                                     ; 103C2
    bne.b   loc_103D6                                   ; 103C6
    moveq   #$1,d5                                      ; 103C8
    move.l  a5,-(a7)                                    ; 103CA
    moveq   #$0,d0                                      ; 103CC
    movea.l (a7)+,a5                                    ; 103CE
    tst.b   d0                                          ; 103D0
    beq.w   loc_1074E                                   ; 103D2
loc_103D6:
    clr.w   $40(a6)                                     ; 103D6 vel_x
    clr.w   $44(a6)                                     ; 103DA alvo_vel_x
    bra.w   loc_1074E                                   ; 103DE
loc_103E2:
    move.b  #$80,d6                                     ; 103E2
    moveq   #$0,d7                                      ; 103E6
    btst.b  #$7,$c(a6)                                  ; 103E8 direcao(b7)/costas(b4)
    bne.w   loc_101D0                                   ; 103EE
    move.b  #$40,d6                                     ; 103F2
    bra.w   loc_101D0                                   ; 103F6
loc_103FA:
    move.b  #$5,$22(a6)                                 ; 103FA estado
    bra.b   loc_10408                                   ; 10400
loc_10402:
    move.b  #$4,$22(a6)                                 ; 10402 estado
loc_10408:
    lea.l   script_10B26(pc),a0                         ; 10408 script_10B26
    move.l  a0,$28(a6)                                  ; 1040C script
    move.b  #$7,$24(a6)                                 ; 10410 duracao_do_passo
    moveq   #$0,d0                                      ; 10416
    move.b  d0,$23(a6)                                  ; 10418 passo_do_script
    move.w  d0,$40(a6)                                  ; 1041C vel_x
    move.w  d0,$42(a6)                                  ; 10420 acel_x
    move.w  d0,$44(a6)                                  ; 10424 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 10428 vel_z
    move.w  d0,$48(a6)                                  ; 1042C acel_z
    move.w  d0,$4a(a6)                                  ; 10430 alvo_vel_z
    bclr.b  #$4,$58(a6)                                 ; 10434 colisao

ax_no_vermelho_estado_04:
    cmpi.b  #$1,$23(a6)                                 ; 1043A passo_do_script
    bcs.w   loc_1074E                                   ; 10440
    bne.b   loc_10490                                   ; 10444
    cmpi.b  #$1,$24(a6)                                 ; 10446 duracao_do_passo
    bne.w   loc_1074E                                   ; 1044C
    move.w  #$fa00,d0                                   ; 10450
    cmpi.b  #$4,$22(a6)                                 ; 10454 estado
    beq.b   loc_10460                                   ; 1045A
    move.w  #$f800,d0                                   ; 1045C
loc_10460:
    move.w  d0,$4c(a6)                                  ; 10460 vel_y
    andi.w  #$c0,d6                                     ; 10464
    beq.w   loc_1074E                                   ; 10468
    move.w  #$ff00,d1                                   ; 1046C
    bset.b  #$7,$c(a6)                                  ; 10470 direcao(b7)/costas(b4)
    btst.b  #$7,d6                                      ; 10476
    bne.b   loc_10484                                   ; 1047A
    bclr.b  #$7,$c(a6)                                  ; 1047C direcao(b7)/costas(b4)
    neg.w   d1                                          ; 10482
loc_10484:
    move.w  d1,$40(a6)                                  ; 10484 vel_x
    move.w  d1,$44(a6)                                  ; 10488 alvo_vel_x
    bra.w   loc_1074E                                   ; 1048C
loc_10490:
    btst.b  #$4,$58(a6)                                 ; 10490 colisao
    bne.b   loc_104E2                                   ; 10496
    move.b  #$ff,$24(a6)                                ; 10498 duracao_do_passo
    move.b  #$2,$23(a6)                                 ; 1049E passo_do_script
    tst.b   $4c(a6)                                     ; 104A4 vel_y
    bmi.b   loc_104B0                                   ; 104A8
    move.b  #$3,$23(a6)                                 ; 104AA passo_do_script
loc_104B0:
    clr.w   $44(a6)                                     ; 104B0 alvo_vel_x
    move.w  #$10,$42(a6)                                ; 104B4 acel_x
    andi.w  #$c0,d6                                     ; 104BA
    beq.w   loc_1074E                                   ; 104BE
    move.w  #$ff00,d1                                   ; 104C2
    bset.b  #$7,$c(a6)                                  ; 104C6 direcao(b7)/costas(b4)
    btst.b  #$7,d6                                      ; 104CC
    bne.b   loc_104DA                                   ; 104D0
    bclr.b  #$7,$c(a6)                                  ; 104D2 direcao(b7)/costas(b4)
    neg.w   d1                                          ; 104D8
loc_104DA:
    move.w  d1,$44(a6)                                  ; 104DA alvo_vel_x
    bra.w   loc_1074E                                   ; 104DE
loc_104E2:
    cmpi.b  #$4,$23(a6)                                 ; 104E2 passo_do_script
    beq.b   loc_10512                                   ; 104E8
    move.b  #$4,$22(a6)                                 ; 104EA estado
    lea.l   script_10B26(pc),a0                         ; 104F0 script_10B26
    move.l  a0,$28(a6)                                  ; 104F4 script
    move.b  #$4,$23(a6)                                 ; 104F8 passo_do_script
    move.b  #$7,$24(a6)                                 ; 104FE duracao_do_passo
    moveq   #$0,d0                                      ; 10504
    move.w  d0,$40(a6)                                  ; 10506 vel_x
    move.w  d0,$42(a6)                                  ; 1050A acel_x
    move.w  d0,$44(a6)                                  ; 1050E alvo_vel_x
loc_10512:
    cmpi.b  #$1,$24(a6)                                 ; 10512 duracao_do_passo
    beq.w   loc_10176                                   ; 10518
    bra.w   loc_1074E                                   ; 1051C

ax_no_vermelho_estado_29:
    lea.l   tabela_de_alcance_dos_golpes_ax_no_vermelho(pc),a1; 10520 tabela_de_alcance_dos_golpes_ax_no_vermelho
    jsr     jogador_escolhe_ataque.l                    ; 10524 Jogador: testa os inimigos e escolhe o golpe conforme distancia e estado do alvo.
    lea.l   tabela_de_golpes_ax_no_vermelho(pc),a0      ; 1052A tabela_de_golpes_ax_no_vermelho
    add.w   d3,d3                                       ; 1052E
    add.w   d3,d3                                       ; 10530
    movea.l (a0,d3.w),a0                                ; 10532
    jmp     (a0)                                        ; 10536

ax_no_vermelho_golpe_0:
    move.b  #$16,$22(a6)                                ; 10538 estado
    lea.l   script_10A20(pc),a0                         ; 1053E script_10A20
loc_10542:
    move.l  a0,$28(a6)                                  ; 10542 script
    move.b  #$1,$24(a6)                                 ; 10546 duracao_do_passo
    moveq   #$0,d0                                      ; 1054C
    move.b  d0,$23(a6)                                  ; 1054E passo_do_script
    move.w  d0,$40(a6)                                  ; 10552 vel_x
    move.w  d0,$42(a6)                                  ; 10556 acel_x
    move.w  d0,$44(a6)                                  ; 1055A alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1055E vel_z
    move.w  d0,$48(a6)                                  ; 10562 acel_z
    move.w  d0,$4a(a6)                                  ; 10566 alvo_vel_z

ax_no_vermelho_estado_20:
    tst.b   $23(a6)                                     ; 1056A passo_do_script
    bne.w   loc_105AC                                   ; 1056E
    cmpi.b  #$2,$24(a6)                                 ; 10572 duracao_do_passo
    bcs.w   loc_1074E                                   ; 10578
    beq.w   loc_10176                                   ; 1057C
    bsr.w   sub_10150                                   ; 10580
    bcc.w   loc_105D4                                   ; 10584
    btst.b  #$1,d7                                      ; 10588
    bne.w   ax_no_vermelho_estado_29                    ; 1058C
    btst.b  #$2,d7                                      ; 10590
    beq.b   loc_105A0                                   ; 10594
    btst.b  #$4,$58(a6)                                 ; 10596 colisao
    bne.w   loc_10402                                   ; 1059C
loc_105A0:
    andi.w  #$f0,d6                                     ; 105A0
    bne.w   loc_101D0                                   ; 105A4
    bra.w   loc_1074E                                   ; 105A8
loc_105AC:
    cmpi.b  #$3,$23(a6)                                 ; 105AC passo_do_script
    bne.w   loc_1074E                                   ; 105B2
    cmpi.b  #$1,$24(a6)                                 ; 105B6 duracao_do_passo
    bne.w   loc_1074E                                   ; 105BC
    jsr     sub_32058.l                                 ; 105C0
    bcc.w   loc_1074E                                   ; 105C6
    move.b  #$5,$23(a6)                                 ; 105CA passo_do_script
    bra.w   loc_1074E                                   ; 105D0
loc_105D4:
    move.b  #$1,$ec9f.w                                 ; 105D4 magia_em_curso
    move.b  $ed09.w,$eca1.w                             ; 105DA
    move.b  #$1f,$22(a6)                                ; 105E0 estado
    lea.l   script_108DE(pc),a0                         ; 105E6 script_108DE
    bra.w   loc_10542                                   ; 105EA

ax_no_vermelho_estado_31:
    tst.b   $ec9f.w                                     ; 105EE magia_em_curso
    bne.w   loc_1074E                                   ; 105F2
    clr.b   $30(a5)                                     ; 105F6
    bra.w   loc_10176                                   ; 105FA

sub_105FE:
    move.b  #$b,$22(a6)                                 ; 105FE estado
    lea.l   script_10BD4(pc),a0                         ; 10604 script_10BD4
    move.b  #$ff,$79(a6)                                ; 10608 golpe_recebido
    clr.b   $7a(a6)                                     ; 1060E
    bra.b   loc_10638                                   ; 10612

ax_no_vermelho_reacao_00:
    moveq   #-$6b,d0                                    ; 10614
    jsr     toca_som.l                                  ; 10616 Poe o comando D0 na fila $EC40.
    jsr     sub_3185C.l                                 ; 1061C
    jmp     sub_0D34A.l                                 ; 10622
    move.b  #$6,$22(a6)                                 ; 10628 estado
    lea.l   script_10B80(pc),a0                         ; 1062E script_10B80
    move.b  #$ff,$79(a6)                                ; 10632 golpe_recebido
loc_10638:
    move.b  $79(a6),$7b(a6)                             ; 10638 golpe_recebido; vulnerabilidade
    clr.b   $79(a6)                                     ; 1063E golpe_recebido
    move.l  a0,$28(a6)                                  ; 10642 script
    clr.b   $23(a6)                                     ; 10646 passo_do_script
    move.b  #$1,$24(a6)                                 ; 1064A duracao_do_passo
    moveq   #$0,d0                                      ; 10650
    move.w  d0,$40(a6)                                  ; 10652 vel_x
    move.w  d0,$44(a6)                                  ; 10656 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 1065A vel_z
    move.w  d0,$4a(a6)                                  ; 1065E alvo_vel_z
    move.b  $7a(a6),d0                                  ; 10662
    jmp     desconta_energia.l                          ; 10666

ax_no_vermelho_estado_06:
    tst.b   $23(a6)                                     ; 1066C passo_do_script
    bne.w   loc_1074E                                   ; 10670
    cmpi.b  #$2,$24(a6)                                 ; 10674 duracao_do_passo
    bne.w   loc_1074E                                   ; 1067A
    clr.b   $7b(a6)                                     ; 1067E vulnerabilidade
    bra.w   loc_10176                                   ; 10682
    tst.b   $70(a6)                                     ; 10686 energia
    beq.w   sub_106DE                                   ; 1068A
    move.b  #$ff,$7b(a6)                                ; 1068E vulnerabilidade
    clr.b   $79(a6)                                     ; 10694 golpe_recebido
    move.b  #$12,$22(a6)                                ; 10698 estado
    lea.l   script_10C1E(pc),a0                         ; 1069E script_10C1E
    move.l  a0,$28(a6)                                  ; 106A2 script
    clr.b   $23(a6)                                     ; 106A6 passo_do_script
    move.b  #$1,$24(a6)                                 ; 106AA duracao_do_passo
    moveq   #$0,d0                                      ; 106B0
    move.w  d0,$40(a6)                                  ; 106B2 vel_x
    move.w  d0,$44(a6)                                  ; 106B6 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 106BA vel_z
    move.w  d0,$4a(a6)                                  ; 106BE alvo_vel_z
    rts                                                 ; 106C2

ax_no_vermelho_estado_18:
    tst.b   $23(a6)                                     ; 106C4 passo_do_script
    bne.w   loc_1074E                                   ; 106C8
    cmpi.b  #$2,$24(a6)                                 ; 106CC duracao_do_passo
    bne.w   loc_1074E                                   ; 106D2
    clr.b   $7b(a6)                                     ; 106D6 vulnerabilidade
    bra.w   loc_10176                                   ; 106DA

sub_106DE:
    jsr     sub_0A824.l                                 ; 106DE
    clr.b   $70(a6)                                     ; 106E4 energia
    move.b  #$ff,$7b(a6)                                ; 106E8 vulnerabilidade
    clr.b   $79(a6)                                     ; 106EE golpe_recebido
    move.b  #$13,$22(a6)                                ; 106F2 estado
    lea.l   script_10C1E(pc),a0                         ; 106F8 script_10C1E
    move.l  a0,$28(a6)                                  ; 106FC script
    clr.b   $23(a6)                                     ; 10700 passo_do_script
    move.b  #$1,$24(a6)                                 ; 10704 duracao_do_passo
    moveq   #$0,d0                                      ; 1070A
    move.w  d0,$40(a6)                                  ; 1070C vel_x
    move.w  d0,$44(a6)                                  ; 10710 alvo_vel_x
    move.w  d0,$46(a6)                                  ; 10714 vel_z
    move.w  d0,$4a(a6)                                  ; 10718 alvo_vel_z
    rts                                                 ; 1071C

ax_no_vermelho_estado_19:
    tst.b   $23(a6)                                     ; 1071E passo_do_script
    bne.w   loc_1074E                                   ; 10722
    cmpi.b  #$2,$24(a6)                                 ; 10726 duracao_do_passo
    bne.w   loc_1074E                                   ; 1072C
    jsr     libera_paleta.l                             ; 10730 Libera a linha de paleta do objeto.
    clr.b   $7b(a6)                                     ; 10736 vulnerabilidade
    movea.w $1c(a5),a0                                  ; 1073A
    bset.b  #$5,(a0)                                    ; 1073E
    jsr     oculta_sprite.l                             ; 10742 Marca o registro de sprite como escondido.
    clr.w   $0.w(a6)                                    ; 10748 flags
    rts                                                 ; 1074C
loc_1074E:
    jsr     acelera_x.l                                 ; 1074E Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z.l                                 ; 10754 Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade.l                                 ; 1075A Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao.l                           ; 10760 Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     sub_0AF7A.l                                 ; 10766
    jsr     colisao_cenario.l                           ; 1076C Compara com o mapa de alturas.
    jsr     script_com_caixa_salvando.l                 ; 10772 Salva a posicao base e cai em $BD66.
    jsr     aplica_golpe.l                              ; 10778 Colisao golpe contra corpo; escreve +$79 no alvo.
    tst.b   d0                                          ; 1077E
    beq.b   loc_10790                                   ; 10780
    cmpi.b  #$3,$22(a6)                                 ; 10782 estado
    bne.b   loc_10790                                   ; 10788
    move.b  #$1,$25(a6)                                 ; 1078A
loc_10790:
    jmp     desenha_base_centro.l                       ; 10790
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 10796
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 107A6
tabela_de_estados_ax_no_vermelho:
    dc.l    ax_no_vermelho_estado_00
    dc.l    ax_no_vermelho_estado_01
    dc.l    ax_no_vermelho_estado_02
    dc.l    ax_no_vermelho_estado_03
    dc.l    ax_no_vermelho_estado_04
    dc.l    ax_no_vermelho_estado_04
    dc.l    ax_no_vermelho_estado_06
    dc.l    ax_no_vermelho_estado_06
    dc.l    ax_no_vermelho_estado_06
    dc.l    ax_no_vermelho_estado_06
    dc.l    ax_no_vermelho_estado_06
    dc.l    ax_no_vermelho_estado_06
    dc.l    ax_no_vermelho_estado_06
    dc.l    ax_no_vermelho_estado_06
    dc.l    ax_no_vermelho_estado_06
    dc.l    ax_no_vermelho_estado_06
    dc.l    ax_no_vermelho_estado_06
    dc.l    ax_no_vermelho_estado_06
    dc.l    ax_no_vermelho_estado_18
    dc.l    ax_no_vermelho_estado_19
    dc.l    ax_no_vermelho_estado_20
    dc.l    ax_no_vermelho_estado_20
    dc.l    ax_no_vermelho_estado_20
    dc.l    ax_no_vermelho_estado_20
    dc.l    ax_no_vermelho_estado_20
    dc.l    ax_no_vermelho_estado_20
    dc.l    ax_no_vermelho_estado_20
    dc.l    ax_no_vermelho_estado_20
    dc.l    ax_no_vermelho_estado_20
    dc.l    ax_no_vermelho_estado_29
    dc.l    ax_no_vermelho_estado_29
    dc.l    ax_no_vermelho_estado_31
tabela_de_reacoes_ax_no_vermelho:
    dc.l    ax_no_vermelho_reacao_00
    dc.l    ax_no_vermelho_reacao_00
    dc.l    ax_no_vermelho_reacao_00
    dc.l    ax_no_vermelho_reacao_00
    dc.l    ax_no_vermelho_reacao_00
    dc.l    ax_no_vermelho_reacao_00
    dc.l    ax_no_vermelho_reacao_00
    dc.l    ax_no_vermelho_reacao_00
    dc.l    ax_no_vermelho_reacao_00
    dc.l    ax_no_vermelho_reacao_00
    dc.l    ax_no_vermelho_reacao_00
    dc.l    ax_no_vermelho_reacao_00
tabela_de_alcance_dos_golpes_ax_no_vermelho:
    dc.w    $0001,$0A20,$0001,$0A20,$0001,$0A20,$0001,$0A20; 1085E
    dc.w    $0001,$0A20,$0001,$0A20,$0001,$0A20         ; 1086E
tabela_de_golpes_ax_no_vermelho:
    dc.l    ax_no_vermelho_golpe_0
    dc.l    ax_no_vermelho_golpe_0
    dc.l    ax_no_vermelho_golpe_0
    dc.l    ax_no_vermelho_golpe_0
    dc.l    ax_no_vermelho_golpe_0
    dc.l    ax_no_vermelho_golpe_0
    dc.l    ax_no_vermelho_golpe_0
    dc.w    $0000,$0000,$0100,$0000,$FF00,$0000,$0000,$0000; 10896
    dc.w    $0000,$FF00,$00B5,$FF4B,$FF4B,$FF4B,$0000,$0000; 108A6
    dc.w    $0000,$0100,$00B5,$00B5,$FF4B,$00B5,$0000,$0000; 108B6
    dc.w    $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000; 108C6
    dc.w    $0000,$00FF,$0000,$0000                     ; 108D6
script_108DE:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $FF,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 255 dx 5 dy 0 quadro 637
    dc.b    $06,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 6 dx 5 dy 0 quadro 637
    dc.b    $FF,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 255 dx 5 dy 0 quadro 637
    dc.b    $FF,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 255 dx 5 dy 0 quadro 637
    dc.w    $843B,$F400,$843A,$F600,$843B,$F400,$843B,$F400; 10910
    dc.w    $0000,$00FF,$0000,$0000                     ; 10920
script_10928:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $06,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 6 dx -6 dy 0 quadro 625
    dc.w    $811B,$0EEE,$0000,$00FF,$0000,$0000         ; 10936
script_10942:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$00,$0A,$00,$0B,$EA,$02,$B9,$F5,$02,$65     ; dur 6 dx 10 dy 11 quadro 613
    dc.b    $06,$01,$00,$09,$00,$0C,$EB,$03,$B8,$F4,$02,$66     ; dur 6 dx 9 dy 12 quadro 614
    dc.b    $06,$01,$00,$06,$00,$02,$EE,$06,$C2,$FE,$02,$67     ; dur 6 dx 6 dy 2 quadro 615
    dc.b    $06,$01,$00,$07,$00,$03,$ED,$05,$C1,$FD,$02,$68     ; dur 6 dx 7 dy 3 quadro 616
    dc.w    $8116,$FAE8,$8116,$FBE8,$8116,$FEF1,$8116,$FDF1; 10974
    dc.w    $0000,$00FF,$0000,$0000                     ; 10984
script_1098C:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $06,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$69     ; dur 6 dx -5 dy 0 quadro 617
    dc.b    $06,$01,$FF,$FA,$00,$05,$FA,$12,$BF,$FB,$02,$6A     ; dur 6 dx -6 dy 5 quadro 618
    dc.b    $06,$01,$00,$04,$00,$03,$F0,$08,$C1,$FD,$02,$6B     ; dur 6 dx 4 dy 3 quadro 619
    dc.b    $06,$01,$FF,$FC,$00,$03,$F8,$10,$C1,$FD,$02,$6C     ; dur 6 dx -4 dy 3 quadro 620
    dc.w    $8117,$0EF0,$8117,$0FEC,$8117,$05ED,$8117,$0DEE; 109BE
    dc.w    $0000,$00FF,$0000,$0000                     ; 109CE
script_109D6:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $04,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$6D     ; dur 4 dx 2 dy 0 quadro 621
    dc.b    $04,$01,$FF,$FB,$00,$00,$F9,$11,$C4,$00,$02,$6E     ; dur 4 dx -5 dy 0 quadro 622
    dc.b    $04,$01,$FF,$FE,$FF,$FE,$F6,$0E,$C6,$02,$02,$6F     ; dur 4 dx -2 dy -2 quadro 623
    dc.b    $04,$01,$FF,$FB,$FF,$FE,$F9,$11,$C6,$02,$02,$70     ; dur 4 dx -5 dy -2 quadro 624
    dc.w    $8118,$07EC,$8118,$0EEA,$8118,$0BEE,$8118,$0EEC; 10A08
    dc.w    $0000,$00FF,$0000,$0000                     ; 10A18
script_10A20:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $1E,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 30 dx -6 dy 0 quadro 625
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 4 dx -6 dy 0 quadro 625
    dc.b    $04,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$02,$72     ; dur 4 dx 0 dy 0 quadro 626
    dc.b    $08,$01,$00,$04,$00,$00,$F0,$08,$C4,$00,$02,$73     ; dur 8 dx 4 dy 0 quadro 627
    dc.b    $08,$01,$00,$08,$00,$00,$EC,$04,$C4,$00,$02,$74     ; dur 8 dx 8 dy 0 quadro 628
    dc.b    $10,$01,$00,$04,$00,$00,$F0,$08,$C4,$00,$02,$73     ; dur 16 dx 4 dy 0 quadro 627
    dc.b    $04,$01,$00,$00,$00,$00,$F4,$0C,$C4,$00,$02,$72     ; dur 4 dx 0 dy 0 quadro 626
    dc.w    $811B,$0EEE,$811B,$0EEE,$811B,$08EF,$811B,$04F0; 10A76
    dc.w    $811B,$FFF0,$811B,$04F0,$811B,$08EF         ; 10A86
script_10A92:
* script de 12 bytes por passo, 7 passos
    dc.w    7
    dc.b    $08,$01,$FF,$F8,$00,$00,$FC,$14,$C4,$00,$00,$BF     ; dur 8 dx -8 dy 0 quadro 191
    dc.b    $04,$01,$FF,$F2,$00,$00,$02,$1A,$C4,$00,$00,$C4     ; dur 4 dx -14 dy 0 quadro 196
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$00,$C5     ; dur 4 dx -6 dy 0 quadro 197
    dc.b    $04,$01,$00,$08,$00,$00,$EC,$04,$C4,$00,$00,$C6     ; dur 4 dx 8 dy 0 quadro 198
    dc.b    $01,$01,$00,$14,$00,$00,$E0,$F8,$C4,$00,$00,$C7     ; dur 1 dx 20 dy 0 quadro 199
    dc.b    $03,$01,$00,$14,$00,$00,$E0,$F8,$C4,$00,$00,$C7     ; dur 3 dx 20 dy 0 quadro 199
    dc.b    $04,$00,$00,$08,$00,$00,$EC,$04,$C4,$00,$00,$BF     ; dur 4 dx 8 dy 0 quadro 191
    dc.w    $811B,$0FF8,$811C,$12F3,$011C,$03F3,$811D,$F2F8; 10AE8
    dc.w    $011B,$E5F8,$011B,$E5F8,$011B,$F1F8,$0504,$0000; 10AF8
    dc.w    $0034,$D0F0                                 ; 10B08
script_10B0C:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $FF,$01,$00,$00,$FF,$FC,$F4,$0C,$C8,$04,$02,$7C     ; dur 255 dx 0 dy -4 quadro 636
    dc.w    $811A,$09F0,$0000,$00FF,$0000,$0000         ; 10B1A
script_10B26:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 2 dx 13 dy 0 quadro 634
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 2 dx 13 dy 0 quadro 634
    dc.b    $3C,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 60 dx 13 dy 0 quadro 634
    dc.b    $3C,$01,$00,$02,$00,$00,$F2,$0A,$C4,$00,$02,$7B     ; dur 60 dx 2 dy 0 quadro 635
    dc.b    $02,$01,$00,$0D,$00,$00,$E7,$FF,$C4,$00,$02,$7A     ; dur 2 dx 13 dy 0 quadro 634
    dc.w    $8119,$F5E8,$8119,$F5E8,$8119,$F5E8,$8119,$FFE6; 10B64
    dc.w    $8119,$F5E8,$0000,$00FF,$0000,$0000         ; 10B74
script_10B80:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $1E,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 30 dx -6 dy 0 quadro 625
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 4 dx -6 dy 0 quadro 625
    dc.b    $04,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$78     ; dur 4 dx -4 dy 0 quadro 632
    dc.b    $04,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$79     ; dur 4 dx -6 dy 0 quadro 633
    dc.b    $08,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$79     ; dur 8 dx -6 dy 0 quadro 633
    dc.b    $0C,$01,$FF,$FC,$00,$00,$F8,$10,$C4,$00,$02,$78     ; dur 12 dx -4 dy 0 quadro 632
    dc.w    $FFFF,$0000,$00FF,$0000,$0000               ; 10BCA
script_10BD4:
* script de 12 bytes por passo, 4 passos
    dc.w    4
    dc.b    $0A,$01,$FF,$FA,$00,$00,$FA,$12,$C4,$00,$02,$71     ; dur 10 dx -6 dy 0 quadro 625
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 8 dx 5 dy 0 quadro 637
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 8 dx 5 dy 0 quadro 637
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 8 dx 5 dy 0 quadro 637
    dc.w    $811B,$0EEE,$811E,$F800,$811F,$0000,$8120,$0000; 10C06
    dc.w    $0000,$00FF,$0000,$0000                     ; 10C16
script_10C1E:
* script de 12 bytes por passo, 1 passos
    dc.w    1
    dc.b    $08,$01,$00,$05,$00,$00,$FB,$FB,$28,$28,$02,$7D     ; dur 8 dx 5 dy 0 quadro 637
    dc.w    $FFFF,$4E71,$4E71                           ; 10C2C

sub_10C32:
    move.b  #$14,$b(a6)                                 ; 10C32 paleta
    clr.b   $1(a6)                                      ; 10C38
    lea.l   tyris_flare(pc),a0                          ; 10C3C tyris_flare
    move.l  a0,$2(a6)                                   ; 10C40 manipulador
    move.b  #$0,$71(a6)                                 ; 10C44
    move.w  #$f808,$52(a6)                              ; 10C4A
    move.b  #$7f,$73(a6)                                ; 10C50 golpes_que_da
    move.b  #$7f,$72(a6)                                ; 10C56 golpes_que_recebe
    bsr.w   tyris_reacao_04                             ; 10C5C
    jsr     aloca_paleta.l                              ; 10C60 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    bsr.b   tyris_flare                                 ; 10C66
    move.l  a6,-(a7)                                    ; 10C68
    lea.l   $80(a6),a6                                  ; 10C6A objeto_acoplado
    jsr     libera_paleta.l                             ; 10C6E Libera a linha de paleta do objeto.
    movea.l (a7)+,a6                                    ; 10C74
    moveq   #$16,d0                                     ; 10C76
    jmp     cria_arma.l                                 ; 10C78
