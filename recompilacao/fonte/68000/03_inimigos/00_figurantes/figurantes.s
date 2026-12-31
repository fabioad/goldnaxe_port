* Golden Axe (Sega System 16B): Figurantes: aldeoes em fuga, guerreiro moribundo e soldados da abertura da fase 1
* $099C0 a $0A667

cria_objeto_099C0:
    moveq   #$4e,d0                                     ; 099C0
    jsr     toca_som.l                                  ; 099C2 Poe o comando D0 na fila $EC40.

cria_objeto_099C8:
    move.b  #$10,$70(a6)                                ; 099C8 energia
    move.b  #$4d,$b(a6)                                 ; 099CE paleta
    lea.l   script_09FE8(pc),a0                         ; 099D4 script_09FE8
    bra.b   loc_09A0E                                   ; 099D8

cria_objeto_099DA:
    move.b  #$10,$70(a6)                                ; 099DA energia
    move.b  #$4e,$b(a6)                                 ; 099E0 paleta
    lea.l   script_0A04A(pc),a0                         ; 099E6 script_0A04A
    bra.b   loc_09A0E                                   ; 099EA

cria_objeto_099EC:
    move.b  #$10,$70(a6)                                ; 099EC energia
    move.b  #$4b,$b(a6)                                 ; 099F2 paleta
    lea.l   script_0A0AC(pc),a0                         ; 099F8 script_0A0AC
    bra.b   loc_09A0E                                   ; 099FC

cria_objeto_099FE:
    move.b  #$10,$70(a6)                                ; 099FE energia
    move.b  #$4c,$b(a6)                                 ; 09A04 paleta
    lea.l   script_0A10E(pc),a0                         ; 09A0A script_0A10E
loc_09A0E:
    move.l  a0,$28(a6)                                  ; 09A0E script
    lea.l   aldeao_correndo(pc),a0                      ; 09A12 aldeao_correndo
    move.l  a0,$2(a6)                                   ; 09A16 manipulador
loc_09A1A:
    move.w  #$f808,$52(a6)                              ; 09A1A
    move.b  #$1,$24(a6)                                 ; 09A20 duracao_do_passo
    move.b  #$ff,$71(a6)                                ; 09A26
    move.b  #$ff,$7b(a6)                                ; 09A2C vulnerabilidade
    move.b  $74(a6),d0                                  ; 09A32 parametro_de_aparicao
    ext.w   d0                                          ; 09A36
    move.w  d0,$26(a6)                                  ; 09A38 temporizador
    moveq   #$0,d0                                      ; 09A3C
    move.b  $75(a6),d0                                  ; 09A3E
    lsl.w   #$4,d0                                      ; 09A42
    move.w  d0,$42(a6)                                  ; 09A44 acel_x
    move.w  #$80,$48(a6)                                ; 09A48 acel_z
    jsr     aloca_paleta.l                              ; 09A4E Procura ou carrega a paleta +$0B numa das linhas do hardware.
    jmp     sub_0C174.l                                 ; 09A54

cria_objeto_09A5A:
    move.b  #$10,$70(a6)                                ; 09A5A energia
    move.b  #$4b,$b(a6)                                 ; 09A60 paleta
    lea.l   script_0A342(pc),a0                         ; 09A66 script_0A342
    move.l  a0,$28(a6)                                  ; 09A6A script
    lea.l   aldeao_sentado(pc),a0                       ; 09A6E aldeao_sentado
    move.l  a0,$2(a6)                                   ; 09A72 manipulador
    move.b  #$0,$22(a6)                                 ; 09A76 estado
    subq.w  #$1,$14(a6)                                 ; 09A7C z
    lea.l   $eca8.w,a0                                  ; 09A80
    move.w  $74(a6),d0                                  ; 09A84 parametro_de_aparicao
    andi.w  #$7,d0                                      ; 09A88
    move.b  #$ff,(a0,d0.w)                              ; 09A8C
    move.b  #$52,$25(a6)                                ; 09A92
    bra.b   loc_09A1A                                   ; 09A98

cria_objeto_09A9A:
    move.b  #$10,$70(a6)                                ; 09A9A energia
    move.b  #$4c,$b(a6)                                 ; 09AA0 paleta
    lea.l   script_0A35C(pc),a0                         ; 09AA6 script_0A35C
    move.l  a0,$28(a6)                                  ; 09AAA script
    lea.l   aldeao_sentado(pc),a0                       ; 09AAE aldeao_sentado
    move.l  a0,$2(a6)                                   ; 09AB2 manipulador
    move.b  #$1,$22(a6)                                 ; 09AB6 estado
    addq.w  #$1,$14(a6)                                 ; 09ABC z
    lea.l   $eca8.w,a0                                  ; 09AC0
    move.w  $74(a6),d0                                  ; 09AC4 parametro_de_aparicao
    andi.w  #$7,d0                                      ; 09AC8
    move.b  #$ff,(a0,d0.w)                              ; 09ACC
    move.b  #$50,$25(a6)                                ; 09AD2
    bra.w   loc_09A1A                                   ; 09AD8

* Manipulador de objeto.
aldeao_sentado:
    jsr     restaura_posicao.l                          ; 09ADC Volta a posicao base antes do deslocamento do script.
    tst.b   $25(a6)                                     ; 09AE2
    beq.b   loc_09B04                                   ; 09AE6
    move.w  $ed32.w,d0                                  ; 09AE8 camera_x
    addi.w  #$120,d0                                    ; 09AEC
    cmp.w   $10(a6),d0                                  ; 09AF0 x
    bcs.b   loc_09B04                                   ; 09AF4
    move.b  $25(a6),d0                                  ; 09AF6
    jsr     toca_som.l                                  ; 09AFA Poe o comando D0 na fila $EC40.
    clr.b   $25(a6)                                     ; 09B00
loc_09B04:
    move.b  #$ff,$79(a6)                                ; 09B04 golpe_recebido
    tst.b   $23(a6)                                     ; 09B0A passo_do_script
    bne.w   loc_09BDE                                   ; 09B0E
    cmpi.b  #$2,$24(a6)                                 ; 09B12 duracao_do_passo
    bcc.b   loc_09B1C                                   ; 09B18
    nop                                                 ; 09B1A
loc_09B1C:
    lea.l   $eca8.w,a0                                  ; 09B1C
    move.w  $74(a6),d0                                  ; 09B20 parametro_de_aparicao
    andi.w  #$7,d0                                      ; 09B24
    tst.b   (a0,d0.w)                                   ; 09B28
    bne.w   loc_09BDE                                   ; 09B2C
    clr.b   $79(a6)                                     ; 09B30 golpe_recebido
    lea.l   aldeao_correndo(pc),a0                      ; 09B34 aldeao_correndo
    move.l  a0,$2(a6)                                   ; 09B38 manipulador
    clr.b   $23(a6)                                     ; 09B3C passo_do_script
    move.b  #$1,$24(a6)                                 ; 09B40 duracao_do_passo
    lea.l   script_0A0AC(pc),a0                         ; 09B46 script_0A0AC
    tst.b   $22(a6)                                     ; 09B4A estado
    beq.b   loc_09B54                                   ; 09B4E
    lea.l   script_0A10E(pc),a0                         ; 09B50 script_0A10E
loc_09B54:
    move.l  a0,$28(a6)                                  ; 09B54 script

* Manipulador de objeto.
aldeao_correndo:
    tst.b   $ec9f.w                                     ; 09B58 magia_em_curso
    beq.b   loc_09B64                                   ; 09B5C
    jmp     desenha_base_centro.l                       ; 09B5E
loc_09B64:
    jsr     restaura_posicao.l                          ; 09B64 Volta a posicao base antes do deslocamento do script.
    bclr.b  #$7,$d(a6)                                  ; 09B6A
    btst.b  #$3,$0.w(a6)                                ; 09B70 flags
    bne.b   loc_09BAA                                   ; 09B76
    move.w  $ed32.w,d0                                  ; 09B78 camera_x
    cmp.w   $2c(a6),d0                                  ; 09B7C x_base
    bcc.b   loc_09B92                                   ; 09B80
    cmpi.w  #$1500,$54(a6)                              ; 09B82 altura_do_chao
    bcs.b   loc_09BAA                                   ; 09B88
    cmpi.w  #$1400,$18(a6)                              ; 09B8A y
    bcs.b   loc_09BAA                                   ; 09B90
loc_09B92:
    subq.w  #$1,$ed5a.w                                 ; 09B92 inimigos_vivos
    clr.b   $7b(a6)                                     ; 09B96 vulnerabilidade
    clr.w   $0.w(a6)                                    ; 09B9A flags
    jsr     libera_paleta.l                             ; 09B9E Libera a linha de paleta do objeto.
    jmp     oculta_sprite.l                             ; 09BA4
loc_09BAA:
    bset.b  #$7,$c(a6)                                  ; 09BAA direcao(b7)/costas(b4)
    jsr     sub_0C0DA.l                                 ; 09BB0
    add.w   $26(a6),d6                                  ; 09BB6 temporizador
    move.w  #$100,d0                                    ; 09BBA
    sub.w   $14(a6),d6                                  ; 09BBE z
    bcc.b   loc_09BC8                                   ; 09BC2
    neg.w   d6                                          ; 09BC4
    neg.w   d0                                          ; 09BC6
loc_09BC8:
    cmpi.w  #$2,d6                                      ; 09BC8
    bcc.b   loc_09BD0                                   ; 09BCC
    moveq   #$0,d0                                      ; 09BCE
loc_09BD0:
    move.w  d0,$4a(a6)                                  ; 09BD0 alvo_vel_z
    move.w  $42(a6),d1                                  ; 09BD4 acel_x
    neg.w   d1                                          ; 09BD8
    move.w  d1,$44(a6)                                  ; 09BDA alvo_vel_x
loc_09BDE:
    jsr     acelera_x.l                                 ; 09BDE Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z.l                                 ; 09BE4 Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade.l                                 ; 09BEA Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao.l                           ; 09BF0 Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario.l                           ; 09BF6 Compara com o mapa de alturas.
    jsr     script_com_caixa_salvando.l                 ; 09BFC Salva a posicao base e cai em $BD66.
    jmp     desenha_base_centro.l                       ; 09C02

cria_objeto_09C08:
    btst.b  #$0,$ec26.w                                 ; 09C08
    beq.b   loc_09C1A                                   ; 09C0E
    clr.w   $0.w(a6)                                    ; 09C10 flags
    subq.w  #$1,$ed5a.w                                 ; 09C14 inimigos_vivos
    rts                                                 ; 09C18
loc_09C1A:
    move.b  #$42,$b(a6)                                 ; 09C1A paleta
    lea.l   script_0A170(pc),a0                         ; 09C20 script_0A170
    move.l  a0,$28(a6)                                  ; 09C24 script
    lea.l   guerreiro_moribundo_a(pc),a0                ; 09C28 guerreiro_moribundo_a
    move.l  a0,$2(a6)                                   ; 09C2C manipulador
    move.w  #$f808,$52(a6)                              ; 09C30
    move.b  #$1,$24(a6)                                 ; 09C36 duracao_do_passo
    move.b  #$ff,$71(a6)                                ; 09C3C
    move.b  #$ff,$7b(a6)                                ; 09C42 vulnerabilidade
    move.w  #$78,$26(a6)                                ; 09C48 temporizador
    move.b  #$80,$c(a6)                                 ; 09C4E direcao(b7)/costas(b4)
    jsr     aloca_paleta.l                              ; 09C54 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    jmp     sub_0C174.l                                 ; 09C5A

* Manipulador de objeto.
guerreiro_moribundo_a:
    bsr.w   sub_09D4E                                   ; 09C60
    subq.w  #$1,$26(a6)                                 ; 09C64 temporizador
    beq.b   loc_09C88                                   ; 09C68
    cmpi.b  #$4,$23(a6)                                 ; 09C6A passo_do_script
    bne.w   loc_09D42                                   ; 09C70
    cmpi.b  #$1,$24(a6)                                 ; 09C74 duracao_do_passo
    bne.w   loc_09D42                                   ; 09C7A
    subi.w  #$25,$10(a6)                                ; 09C7E x
    bra.w   loc_09D42                                   ; 09C84
loc_09C88:
    lea.l   guerreiro_moribundo_b(pc),a0                ; 09C88 guerreiro_moribundo_b
    move.l  a0,$2(a6)                                   ; 09C8C manipulador
    lea.l   script_0A1AE(pc),a0                         ; 09C90 script_0A1AE
    move.l  a0,$28(a6)                                  ; 09C94 script
    clr.b   $23(a6)                                     ; 09C98 passo_do_script
    move.b  #$1,$24(a6)                                 ; 09C9C duracao_do_passo

* Manipulador de objeto.
guerreiro_moribundo_b:
    bsr.w   sub_09D4E                                   ; 09CA2
    tst.b   $23(a6)                                     ; 09CA6 passo_do_script
    beq.b   loc_09D1A                                   ; 09CAA
    cmpi.b  #$5,$23(a6)                                 ; 09CAC passo_do_script
    beq.b   loc_09CD6                                   ; 09CB2
    cmpi.b  #$6,$23(a6)                                 ; 09CB4 passo_do_script
    beq.b   loc_09CDC                                   ; 09CBA
    cmpi.b  #$7,$23(a6)                                 ; 09CBC passo_do_script
    beq.b   loc_09CDC                                   ; 09CC2
    cmpi.b  #$9,$23(a6)                                 ; 09CC4 passo_do_script
    bne.b   loc_09D42                                   ; 09CCA
    moveq   #-$69,d0                                    ; 09CCC
    jsr     toca_som.l                                  ; 09CCE Poe o comando D0 na fila $EC40.
    bra.b   loc_09D42                                   ; 09CD4
loc_09CD6:
    bsr.w   sub_09D82                                   ; 09CD6
    bra.b   loc_09D42                                   ; 09CDA
loc_09CDC:
    move.b  $c41003.l,d0                                ; 09CDC
    not.b   d0                                          ; 09CE2
    andi.w  #$6,d0                                      ; 09CE4
    bne.b   loc_09CFA                                   ; 09CE8
    move.b  $c41007.l,d0                                ; 09CEA
    not.b   d0                                          ; 09CF0
    andi.w  #$6,d0                                      ; 09CF2
    beq.w   loc_09D42                                   ; 09CF6
loc_09CFA:
    move.b  #$7,$23(a6)                                 ; 09CFA passo_do_script
    move.b  #$1,$24(a6)                                 ; 09D00 duracao_do_passo
    move.b  #$1,$a4(a6)                                 ; 09D06 acoplado.duracao_do_passo
    move.b  #$5,$a3(a6)                                 ; 09D0C acoplado.passo_do_script
    bclr.b  #$6,$ec26.w                                 ; 09D12
    bra.b   loc_09D42                                   ; 09D18
loc_09D1A:
    cmpi.b  #$2,$24(a6)                                 ; 09D1A duracao_do_passo
    bne.b   loc_09D42                                   ; 09D20
    subq.w  #$1,$ed5a.w                                 ; 09D22 inimigos_vivos
    bclr.b  #$6,$ec26.w                                 ; 09D26
    lea.l   guerreiro_moribundo_c(pc),a0                ; 09D2C guerreiro_moribundo_c
    move.l  a0,$2(a6)                                   ; 09D30 manipulador
    move.b  #$fb,$24(a6)                                ; 09D34 duracao_do_passo

* Manipulador de objeto.
guerreiro_moribundo_c:
    bsr.w   sub_09D4E                                   ; 09D3A
    addq.b  #$1,$24(a6)                                 ; 09D3E duracao_do_passo
loc_09D42:
    jsr     script_com_caixa_salvando.l                 ; 09D42 Salva a posicao base e cai em $BD66.
    jmp     desenha_base_centro.l                       ; 09D48

sub_09D4E:
    jsr     restaura_posicao.l                          ; 09D4E Volta a posicao base antes do deslocamento do script.
    bclr.b  #$7,$d(a6)                                  ; 09D54
    btst.b  #$3,$0.w(a6)                                ; 09D5A flags
    bne.b   loc_09D80                                   ; 09D60
    move.w  $ed32.w,d0                                  ; 09D62 camera_x
    cmp.w   $2c(a6),d0                                  ; 09D66 x_base
    bcs.b   loc_09D80                                   ; 09D6A
loc_09D6C:
    clr.b   $7b(a6)                                     ; 09D6C vulnerabilidade
    clr.w   $0.w(a6)                                    ; 09D70 flags
    jsr     libera_paleta.l                             ; 09D74 Libera a linha de paleta do objeto.
    jmp     oculta_sprite.l                             ; 09D7A
loc_09D80:
    rts                                                 ; 09D80

sub_09D82:
    move.w  #$7fff,$140072.l                            ; 09D82
    move.w  #$0,$140074.l                               ; 09D8A
    move.w  #$7fff,$140076.l                            ; 09D92
    move.w  #$7fff,$140078.l                            ; 09D9A
    move.w  #$0,$14007a.l                               ; 09DA2
    move.w  #$0,$14007c.l                               ; 09DAA
    move.l  a6,-(a7)                                    ; 09DB2
    lea.l   $80(a6),a6                                  ; 09DB4 objeto_acoplado
    move.w  #$8000,$0.w(a6)                             ; 09DB8 flags
    lea.l   sub_09E08(pc),a0                            ; 09DBE
    move.l  a0,$2(a6)                                   ; 09DC2 manipulador
    clr.b   $23(a6)                                     ; 09DC6 passo_do_script
    clr.b   $24(a6)                                     ; 09DCA duracao_do_passo
    clr.b   $25(a6)                                     ; 09DCE
    lea.l   loc_0A438(pc),a0                            ; 09DD2
    move.l  a0,$28(a6)                                  ; 09DD6 script
    lea.l   loc_0A3A0(pc),a0                            ; 09DDA
    lea.l   $e000.w,a1                                  ; 09DDE jogador1
    btst.b  #$0,$ec28.w                                 ; 09DE2
    bne.b   loc_09DEE                                   ; 09DE8
    lea.l   $e080.w,a1                                  ; 09DEA jogador2
loc_09DEE:
    cmpi.b  #$1,$37(a1)                                 ; 09DEE
    bne.b   loc_09E00                                   ; 09DF4
    lea.l   loc_0A376(pc),a0                            ; 09DF6
    move.b  #$ff,$25(a6)                                ; 09DFA
loc_09E00:
    move.l  a0,$52(a6)                                  ; 09E00
    movea.l (a7)+,a6                                    ; 09E04
    rts                                                 ; 09E06

sub_09E08:
    subq.b  #$1,$24(a6)                                 ; 09E08 duracao_do_passo
    bcs.b   loc_09E10                                   ; 09E0C
    rts                                                 ; 09E0E
loc_09E10:
    bsr.b   sub_09E24                                   ; 09E10
    addq.b  #$1,$23(a6)                                 ; 09E12 passo_do_script
    cmpi.b  #$5,$23(a6)                                 ; 09E16 passo_do_script
    bcs.b   loc_09E42                                   ; 09E1C
    clr.w   $0.w(a6)                                    ; 09E1E flags
    rts                                                 ; 09E22

sub_09E24:
    lea.l   $110232.l,a0                                ; 09E24
    moveq   #$0,d0                                      ; 09E2A
    moveq   #$17,d1                                     ; 09E2C
loc_09E2E:
    movea.l a0,a1                                       ; 09E2E
    moveq   #$27,d2                                     ; 09E30
loc_09E32:
    move.l  d0,(a1)+                                    ; 09E32
    dbra    d2,loc_09E32                                ; 09E34
    lea.l   $80(a0),a0                                  ; 09E38
    dbra    d1,loc_09E2E                                ; 09E3C
    rts                                                 ; 09E40
loc_09E42:
    movea.l $28(a6),a0                                  ; 09E42 script
    move.b  $25(a6),d6                                  ; 09E46
    clr.b   $25(a6)                                     ; 09E4A
    bsr.b   sub_09E78                                   ; 09E4E
    move.l  a0,$28(a6)                                  ; 09E50 script
    lea.l   loc_0D33A.l,a0                              ; 09E54
    move.w  (a0),d0                                     ; 09E5A
    lea.l   loc_0D343.l,a0                              ; 09E5C
    btst.l  d0,(a0)                                     ; 09E62
    bne.b   loc_09E68                                   ; 09E64
    rts                                                 ; 09E66
loc_09E68:
    movea.l $52(a6),a0                                  ; 09E68
    move.b  d6,$25(a6)                                  ; 09E6C
    bsr.b   sub_09E78                                   ; 09E70
    move.l  a0,$52(a6)                                  ; 09E72
    rts                                                 ; 09E76

sub_09E78:
    lea.l   $110000.l,a1                                ; 09E78
    move.w  (a0)+,d0                                    ; 09E7E
    move.b  d0,$24(a6)                                  ; 09E80 duracao_do_passo
    move.w  (a0)+,d0                                    ; 09E84
    adda.w  d0,a1                                       ; 09E86
    move.w  #$e00,d1                                    ; 09E88
    move.w  (a0)+,d2                                    ; 09E8C
    move.w  (a0)+,d7                                    ; 09E8E
loc_09E90:
    movea.l a1,a2                                       ; 09E90
    move.w  d7,d3                                       ; 09E92
loc_09E94:
    move.w  (a0)+,d0                                    ; 09E94
    add.w   d1,d0                                       ; 09E96
    move.w  d0,(a2)+                                    ; 09E98
    dbra    d3,loc_09E94                                ; 09E9A
    lea.l   $80(a1),a1                                  ; 09E9E
    dbra    d2,loc_09E90                                ; 09EA2
    tst.b   $25(a6)                                     ; 09EA6
    beq.b   loc_09EB4                                   ; 09EAA
    clr.b   $25(a6)                                     ; 09EAC
    lea.l   loc_0A3CA(pc),a0                            ; 09EB0
loc_09EB4:
    rts                                                 ; 09EB4

cria_objeto_09EB6:
    btst.b  #$0,$ec26.w                                 ; 09EB6
    beq.b   loc_09EC8                                   ; 09EBC
    clr.w   $0.w(a6)                                    ; 09EBE flags
    subq.w  #$1,$ed5a.w                                 ; 09EC2 inimigos_vivos
    rts                                                 ; 09EC6
loc_09EC8:
    move.b  #$18,$b(a6)                                 ; 09EC8 paleta
    lea.l   script_0A228(pc),a0                         ; 09ECE script_0A228
    move.l  a0,$28(a6)                                  ; 09ED2 script
    lea.l   soldado_agressor_a(pc),a0                   ; 09ED6 soldado_agressor_a
    move.l  a0,$2(a6)                                   ; 09EDA manipulador
    move.w  #$f808,$52(a6)                              ; 09EDE
    move.b  #$1,$24(a6)                                 ; 09EE4 duracao_do_passo
    move.b  #$ff,$71(a6)                                ; 09EEA
    move.b  #$ff,$7b(a6)                                ; 09EF0 vulnerabilidade
    move.w  #$6c,$26(a6)                                ; 09EF6 temporizador
    move.b  #$80,$c(a6)                                 ; 09EFC direcao(b7)/costas(b4)
    move.w  #$fc00,$40(a6)                              ; 09F02 vel_x
    jsr     aloca_paleta.l                              ; 09F08 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    jsr     sub_0C174.l                                 ; 09F0E
    moveq   #$20,d0                                     ; 09F14
    jmp     cria_arma.l                                 ; 09F16

* Manipulador de objeto.
soldado_agressor_a:
    jsr     restaura_posicao.l                          ; 09F1C Volta a posicao base antes do deslocamento do script.
    subq.w  #$1,$26(a6)                                 ; 09F22 temporizador
    beq.b   loc_09F3A                                   ; 09F26
loc_09F28:
    jsr     integra_x.l                                 ; 09F28
    jsr     script_com_caixa_salvando.l                 ; 09F2E Salva a posicao base e cai em $BD66.
    jmp     desenha_base_centro.l                       ; 09F34
loc_09F3A:
    lea.l   soldado_agressor_b(pc),a0                   ; 09F3A soldado_agressor_b
    move.l  a0,$2(a6)                                   ; 09F3E manipulador
    lea.l   script_0A280(pc),a0                         ; 09F42 script_0A280
    move.l  a0,$28(a6)                                  ; 09F46 script
    clr.b   $23(a6)                                     ; 09F4A passo_do_script
    move.b  #$1,$24(a6)                                 ; 09F4E duracao_do_passo

* Manipulador de objeto.
soldado_agressor_b:
    jsr     restaura_posicao.l                          ; 09F54 Volta a posicao base antes do deslocamento do script.
    tst.b   $23(a6)                                     ; 09F5A passo_do_script
    beq.b   loc_09F86                                   ; 09F5E
    cmpi.b  #$1,$24(a6)                                 ; 09F60 duracao_do_passo
    bne.w   loc_09D42                                   ; 09F66
    lea.l   loc_0A274(pc),a0                            ; 09F6A
    moveq   #$0,d0                                      ; 09F6E
    move.b  $23(a6),d0                                  ; 09F70 passo_do_script
    move.b  (a0,d0.w),d0                                ; 09F74
    beq.w   loc_09D42                                   ; 09F78
    jsr     toca_som.l                                  ; 09F7C Poe o comando D0 na fila $EC40.
    bra.w   loc_09D42                                   ; 09F82
loc_09F86:
    cmpi.b  #$2,$24(a6)                                 ; 09F86 duracao_do_passo
    bcs.w   loc_09D42                                   ; 09F8C
    lea.l   soldado_agressor_c(pc),a0                   ; 09F90 soldado_agressor_c
    move.l  a0,$2(a6)                                   ; 09F94 manipulador
    lea.l   script_0A228(pc),a0                         ; 09F98 script_0A228
    move.l  a0,$28(a6)                                  ; 09F9C script
    clr.b   $23(a6)                                     ; 09FA0 passo_do_script
    move.b  #$1,$24(a6)                                 ; 09FA4 duracao_do_passo
    move.w  #$78,$26(a6)                                ; 09FAA temporizador
    neg.w   $40(a6)                                     ; 09FB0 vel_x
    bchg.b  #$7,$c(a6)                                  ; 09FB4 direcao(b7)/costas(b4)

* Manipulador de objeto.
soldado_agressor_c:
    jsr     restaura_posicao.l                          ; 09FBA Volta a posicao base antes do deslocamento do script.
    subq.w  #$1,$26(a6)                                 ; 09FC0 temporizador
    bne.w   loc_09F28                                   ; 09FC4
    subq.w  #$1,$ed5a.w                                 ; 09FC8 inimigos_vivos
    bra.w   loc_09D6C                                   ; 09FCC
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 09FD0
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 09FE0
script_09FE8:
* script de 12 bytes por passo, 8 passos
    dc.w    8
    dc.b    $04,$01,$FF,$FF,$00,$01,$01,$01,$FF,$FF,$01,$8A     ; dur 4 dx -1 dy 1 quadro 394
    dc.b    $04,$01,$00,$00,$00,$00,$00,$00,$00,$00,$01,$8B     ; dur 4 dx 0 dy 0 quadro 395
    dc.b    $04,$01,$FF,$FE,$FF,$FF,$02,$02,$01,$01,$01,$8C     ; dur 4 dx -2 dy -1 quadro 396
    dc.b    $04,$01,$FF,$FF,$FF,$FF,$01,$01,$01,$01,$01,$8D     ; dur 4 dx -1 dy -1 quadro 397
    dc.b    $04,$01,$FF,$FE,$00,$00,$02,$02,$00,$00,$01,$8E     ; dur 4 dx -2 dy 0 quadro 398
    dc.b    $04,$01,$FF,$FF,$FF,$FF,$01,$01,$01,$01,$01,$8D     ; dur 4 dx -1 dy -1 quadro 397
    dc.b    $04,$01,$FF,$FE,$FF,$FF,$02,$02,$01,$01,$01,$8C     ; dur 4 dx -2 dy -1 quadro 396
    dc.b    $04,$01,$00,$00,$00,$00,$00,$00,$00,$00,$01,$8B     ; dur 4 dx 0 dy 0 quadro 395
script_0A04A:
* script de 12 bytes por passo, 8 passos
    dc.w    8
    dc.b    $04,$01,$00,$00,$FF,$FF,$00,$00,$01,$01,$02,$9B     ; dur 4 dx 0 dy -1 quadro 667
    dc.b    $04,$01,$FF,$FF,$00,$00,$01,$01,$00,$00,$02,$9C     ; dur 4 dx -1 dy 0 quadro 668
    dc.b    $04,$01,$FF,$FD,$FF,$FE,$03,$03,$02,$02,$02,$9D     ; dur 4 dx -3 dy -2 quadro 669
    dc.b    $04,$01,$FF,$FB,$FF,$FF,$05,$05,$01,$01,$02,$9E     ; dur 4 dx -5 dy -1 quadro 670
    dc.b    $04,$01,$FF,$FC,$00,$00,$04,$04,$00,$00,$02,$9F     ; dur 4 dx -4 dy 0 quadro 671
    dc.b    $04,$01,$FF,$FB,$FF,$FF,$05,$05,$01,$01,$02,$9E     ; dur 4 dx -5 dy -1 quadro 670
    dc.b    $04,$01,$FF,$FD,$FF,$FE,$03,$03,$02,$02,$02,$9D     ; dur 4 dx -3 dy -2 quadro 669
    dc.b    $04,$01,$FF,$FF,$00,$00,$01,$01,$00,$00,$02,$9C     ; dur 4 dx -1 dy 0 quadro 668
script_0A0AC:
* script de 12 bytes por passo, 8 passos
    dc.w    8
    dc.b    $04,$01,$00,$00,$00,$01,$00,$00,$FF,$FF,$01,$DD     ; dur 4 dx 0 dy 1 quadro 477
    dc.b    $04,$01,$00,$00,$FF,$FF,$00,$00,$01,$01,$01,$DE     ; dur 4 dx 0 dy -1 quadro 478
    dc.b    $04,$01,$FF,$FF,$00,$00,$01,$01,$00,$00,$01,$DF     ; dur 4 dx -1 dy 0 quadro 479
    dc.b    $04,$01,$FF,$FF,$FF,$FF,$01,$01,$01,$01,$01,$E0     ; dur 4 dx -1 dy -1 quadro 480
    dc.b    $04,$01,$00,$00,$FF,$FD,$00,$00,$03,$03,$01,$E1     ; dur 4 dx 0 dy -3 quadro 481
    dc.b    $04,$01,$FF,$FF,$FF,$FF,$01,$01,$01,$01,$01,$E0     ; dur 4 dx -1 dy -1 quadro 480
    dc.b    $04,$01,$FF,$FF,$00,$00,$01,$01,$00,$00,$01,$DF     ; dur 4 dx -1 dy 0 quadro 479
    dc.b    $04,$01,$00,$00,$FF,$FF,$00,$00,$01,$01,$01,$DE     ; dur 4 dx 0 dy -1 quadro 478
script_0A10E:
* script de 12 bytes por passo, 8 passos
    dc.w    8
    dc.b    $04,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$D8     ; dur 4 dx 0 dy 0 quadro 728
    dc.b    $04,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$D9     ; dur 4 dx 0 dy 0 quadro 729
    dc.b    $04,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$DA     ; dur 4 dx 0 dy 0 quadro 730
    dc.b    $04,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$DB     ; dur 4 dx 0 dy 0 quadro 731
    dc.b    $04,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$DC     ; dur 4 dx 0 dy 0 quadro 732
    dc.b    $04,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$DB     ; dur 4 dx 0 dy 0 quadro 731
    dc.b    $04,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$DA     ; dur 4 dx 0 dy 0 quadro 730
    dc.b    $04,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$D9     ; dur 4 dx 0 dy 0 quadro 729
script_0A170:
* script de 12 bytes por passo, 5 passos
    dc.w    5
    dc.b    $06,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$5C     ; dur 6 dx 0 dy 0 quadro 604
    dc.b    $06,$01,$00,$0C,$00,$00,$F4,$F4,$00,$00,$02,$5D     ; dur 6 dx 12 dy 0 quadro 605
    dc.b    $06,$01,$00,$15,$00,$00,$EB,$EB,$00,$00,$02,$5E     ; dur 6 dx 21 dy 0 quadro 606
    dc.b    $06,$01,$00,$1F,$00,$00,$E1,$E1,$00,$00,$02,$5F     ; dur 6 dx 31 dy 0 quadro 607
    dc.b    $06,$01,$00,$24,$00,$00,$DC,$DC,$00,$00,$02,$60     ; dur 6 dx 36 dy 0 quadro 608
script_0A1AE:
* script de 12 bytes por passo, 9 passos
    dc.w    9
    dc.b    $1E,$01,$00,$1C,$00,$0C,$E4,$E4,$F4,$F4,$02,$64     ; dur 30 dx 28 dy 12 quadro 612
    dc.b    $08,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$61     ; dur 8 dx 0 dy 0 quadro 609
    dc.b    $14,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$62     ; dur 20 dx 0 dy 0 quadro 610
    dc.b    $08,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$61     ; dur 8 dx 0 dy 0 quadro 609
    dc.b    $2D,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$62     ; dur 45 dx 0 dy 0 quadro 610
    dc.b    $01,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$62     ; dur 1 dx 0 dy 0 quadro 610
    dc.b    $F0,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$62     ; dur 240 dx 0 dy 0 quadro 610
    dc.b    $34,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$62     ; dur 52 dx 0 dy 0 quadro 610
    dc.b    $08,$01,$00,$10,$00,$00,$F0,$F0,$00,$00,$02,$63     ; dur 8 dx 16 dy 0 quadro 611
    dc.w    $0101,$0010,$0000,$F0F0,$0000,$0263         ; 0A21C
script_0A228:
* script de 12 bytes por passo, 6 passos
    dc.w    6
    dc.b    $04,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$89     ; dur 4 dx 0 dy 0 quadro 137
    dc.b    $04,$01,$FF,$FA,$00,$00,$FC,$10,$CE,$00,$00,$8A     ; dur 4 dx -6 dy 0 quadro 138
    dc.b    $04,$01,$FF,$FD,$00,$00,$F9,$0D,$CE,$00,$00,$8B     ; dur 4 dx -3 dy 0 quadro 139
    dc.b    $04,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$8C     ; dur 4 dx 0 dy 0 quadro 140
    dc.b    $04,$01,$FF,$F8,$00,$00,$FE,$12,$CE,$00,$00,$8D     ; dur 4 dx -8 dy 0 quadro 141
    dc.b    $04,$01,$FF,$FB,$00,$00,$FB,$0F,$CE,$00,$00,$8E     ; dur 4 dx -5 dy 0 quadro 142
    dc.w    $FFFF                                       ; 0A272
loc_0A274:
    dc.w    $0098,$0093,$0000,$0098,$0093,$0000         ; 0A274
script_0A280:
* script de 12 bytes por passo, 12 passos
    dc.w    12
    dc.b    $1E,$01,$FF,$F8,$00,$02,$FE,$12,$CC,$FE,$00,$7B     ; dur 30 dx -8 dy 2 quadro 123
    dc.b    $08,$01,$FF,$F3,$00,$02,$03,$17,$CC,$FE,$00,$7C     ; dur 8 dx -13 dy 2 quadro 124
    dc.b    $04,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$00,$7D     ; dur 4 dx -5 dy 2 quadro 125
    dc.b    $04,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$00,$7E     ; dur 4 dx 4 dy 2 quadro 126
    dc.b    $04,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$00,$7F     ; dur 4 dx -5 dy 2 quadro 127
    dc.b    $06,$01,$FF,$F7,$00,$02,$FF,$13,$CC,$FE,$00,$80     ; dur 6 dx -9 dy 2 quadro 128
    dc.b    $06,$01,$FF,$F7,$00,$02,$FF,$13,$CC,$FE,$00,$80     ; dur 6 dx -9 dy 2 quadro 128
    dc.b    $04,$01,$FF,$F8,$00,$02,$FE,$12,$CC,$FE,$00,$81     ; dur 4 dx -8 dy 2 quadro 129
    dc.b    $04,$01,$FF,$FE,$00,$02,$F8,$0C,$CC,$FE,$00,$82     ; dur 4 dx -2 dy 2 quadro 130
    dc.b    $04,$01,$00,$0A,$00,$02,$EC,$00,$CC,$FE,$00,$83     ; dur 4 dx 10 dy 2 quadro 131
    dc.b    $04,$01,$FF,$FC,$00,$02,$FA,$0E,$CC,$FE,$00,$84     ; dur 4 dx -4 dy 2 quadro 132
    dc.b    $06,$01,$FF,$F8,$00,$02,$FE,$12,$CC,$FE,$00,$7B     ; dur 6 dx -8 dy 2 quadro 123
    dc.w    $8000,$0000,$8000,$0000,$80A6,$EFDD,$80A7,$0CCF; 0A312
    dc.w    $80A8,$1AE4,$80A9,$01E5,$8000,$0000,$8000,$0000; 0A322
    dc.w    $80AA,$03E6,$80AB,$17E3,$80AC,$19C0,$80AD,$F9D9; 0A332
script_0A342:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $1E,$00,$00,$00,$00,$08,$00,$00,$F8,$F8,$01,$E4     ; dur 30 dx 0 dy 8 quadro 484
    dc.b    $08,$00,$00,$00,$00,$08,$00,$00,$F8,$F8,$01,$E5     ; dur 8 dx 0 dy 8 quadro 485
script_0A35C:
* script de 12 bytes por passo, 2 passos
    dc.w    2
    dc.b    $1E,$00,$FF,$F5,$00,$08,$0B,$0B,$F8,$F8,$02,$E2     ; dur 30 dx -11 dy 8 quadro 738
    dc.b    $08,$00,$FF,$F6,$00,$08,$0A,$0A,$F8,$F8,$02,$E1     ; dur 8 dx -10 dy 8 quadro 737
loc_0A376:
    dc.w    $003C,$0CC6,$0000,$0010,$0105,$0106,$0107,$0108; 0A376
    dc.w    $0109,$010A,$010B,$010C,$010D,$0124,$010F,$0110; 0A386
    dc.w    $0111,$010E,$0112,$0110,$0128               ; 0A396
loc_0A3A0:
    dc.w    $003C,$0CC6,$0000,$0010,$0105,$0106,$0107,$0108; 0A3A0
    dc.w    $0109,$010A,$010B,$010C,$010D,$010E,$010F,$0110; 0A3B0
    dc.w    $0111,$010E,$0112,$0110,$0113               ; 0A3C0
loc_0A3CA:
    dc.w    $0078,$0CC6,$0000,$0011,$0114,$0115,$0116,$0117; 0A3CA
    dc.w    $0118,$0119,$011A,$010F,$010F,$011B,$0109,$011C; 0A3DA
    dc.w    $0105,$011D,$011E,$011F,$0120,$0120,$003C,$0CC6; 0A3EA
    dc.w    $0000,$0011,$0121,$0115,$0122,$0123,$0124,$0125; 0A3FA
    dc.w    $0120,$0120,$0120,$010F,$0120,$0120,$0115,$0126; 0A40A
    dc.w    $0127,$0120,$0120,$0120,$003C,$0CD2,$0000,$0006; 0A41A
    dc.w    $0105,$0106,$0107,$0108,$0109,$0120,$0120   ; 0A42A
loc_0A438:
    dc.w    $003C,$063E,$0003,$000F,$01AC,$01AD,$01AD,$01AD; 0A438
    dc.w    $01AD,$01AD,$01AD,$01AD,$01AD,$01AD,$01AD,$01AD; 0A448
    dc.w    $01AD,$01AD,$01AD,$01AE,$01AF,$0181,$018C,$0185; 0A458
    dc.w    $0198,$019D,$010F,$0197,$0188,$0181,$0194,$010F; 0A468
    dc.w    $0188,$0181,$0193,$01B1,$01AF,$0188,$0181,$0190; 0A478
    dc.w    $0190,$0185,$018E,$0185,$0184,$019B,$0120,$0120; 0A488
    dc.w    $010F,$010F,$010F,$01B1,$01B2,$01B3,$01B3,$01B3; 0A498
    dc.w    $01B3,$01B3,$01B3,$01B3,$01B3,$01B3,$01B3,$01B3; 0A4A8
    dc.w    $01B4,$01B5,$01B3,$01B6,$0078,$0558,$0005,$0010; 0A4B8
    dc.w    $01AC,$01AD,$01AD,$01AD,$01AD,$01AD,$01AD,$01AD; 0A4C8
    dc.w    $01AD,$01AD,$01AD,$01AD,$01AD,$01AD,$01AD,$01AD; 0A4D8
    dc.w    $01AE,$01AF,$0188,$0189,$0193,$010F,$018D,$0181; 0A4E8
    dc.w    $018A,$0185,$0193,$0194,$0199,$010F,$0181,$018E; 0A4F8
    dc.w    $0184,$01B1,$01AF,$0194,$0188,$0185,$010F,$0190; 0A508
    dc.w    $0192,$0189,$018E,$0183,$0185,$0193,$0193,$010F; 0A518
    dc.w    $010F,$010F,$01B1,$01AF,$0188,$0181,$0196,$0185; 0A528
    dc.w    $010F,$0182,$0185,$0185,$018E,$010F,$0194,$0181; 0A538
    dc.w    $018B,$0185,$018E,$01B1,$01AF,$0182,$0199,$010F; 0A548
    dc.w    $0184,$0185,$0181,$0194,$0188,$010F,$0181,$0184; 0A558
    dc.w    $0184,$0185,$0192,$019C,$01B1,$01B2,$01B3,$01B3; 0A568
    dc.w    $01B3,$01B3,$01B3,$01B5,$01B7,$01B3,$01B3,$01B3; 0A578
    dc.w    $01B3,$01B3,$01B3,$01B3,$01B3,$01B6,$003C,$0658; 0A588
    dc.w    $0003,$0011,$01AC,$01AD,$01AD,$01AD,$01AD,$01AD; 0A598
    dc.w    $01AD,$01AD,$01AD,$01AD,$01AD,$01AD,$01AD,$01AD; 0A5A8
    dc.w    $01AD,$01AD,$01AD,$01AE,$01AF,$0192,$0185,$0196; 0A5B8
    dc.w    $0185,$018E,$0187,$0185,$010F,$0194,$0188,$0185; 0A5C8
    dc.w    $018D,$010F,$0186,$018F,$0192,$01B1,$01AF,$018D; 0A5D8
    dc.w    $0185,$019D,$010F,$018D,$0199,$010F,$0186,$0192; 0A5E8
    dc.w    $0189,$0185,$018E,$0184,$0120,$0120,$010F,$01B1; 0A5F8
    dc.w    $01B2,$01B3,$01B3,$01B3,$01B3,$01B3,$01B5,$01B7; 0A608
    dc.w    $01B3,$01B3,$01B3,$01B3,$01B3,$01B3,$01B3,$01B3; 0A618
    dc.w    $01B3,$01B6,$003C,$06CE,$0002,$0007,$01AC,$01AD; 0A628
    dc.w    $01AD,$01AD,$01AD,$01AD,$01AD,$01AE,$01AF,$0181; 0A638
    dc.w    $018C,$0185,$0198,$0120,$0120,$01B1,$01B2,$01B3; 0A648
    dc.w    $01B3,$01B3,$01B4,$01B5,$01B3,$01B6,$4E71,$4E71; 0A658
