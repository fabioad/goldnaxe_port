; ====================================================================================================
; Golden Axe (Sega System 16B) - Figurantes: aldeoes em fuga, guerreiro moribundo e soldados da abertura da fase 1
; ROM do 68000: $099C0 a $0A667
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
cria_objeto_099C0:
    moveq   #$4e, d0                                ; 099C0  704e
    jsr     toca_som                                ; 099C2  4eb900003616  Poe o comando D0 na fila $EC40.

; --------------------------------------------------------------------------------
cria_objeto_099C8:
    move.b  #$10, $70(a6)                           ; 099C8  1d7c00100070  energia
    move.b  #$4d, $b(a6)                            ; 099CE  1d7c004d000b  paleta
    lea.l   $9fe8(pc), a0                           ; 099D4  41fa0612  script_09FE8
    bra.b   loc_09A0E                               ; 099D8  6034

; --------------------------------------------------------------------------------
cria_objeto_099DA:
    move.b  #$10, $70(a6)                           ; 099DA  1d7c00100070  energia
    move.b  #$4e, $b(a6)                            ; 099E0  1d7c004e000b  paleta
    lea.l   $a04a(pc), a0                           ; 099E6  41fa0662  script_0A04A
    bra.b   loc_09A0E                               ; 099EA  6022

; --------------------------------------------------------------------------------
cria_objeto_099EC:
    move.b  #$10, $70(a6)                           ; 099EC  1d7c00100070  energia
    move.b  #$4b, $b(a6)                            ; 099F2  1d7c004b000b  paleta
    lea.l   $a0ac(pc), a0                           ; 099F8  41fa06b2  script_0A0AC
    bra.b   loc_09A0E                               ; 099FC  6010

; --------------------------------------------------------------------------------
cria_objeto_099FE:
    move.b  #$10, $70(a6)                           ; 099FE  1d7c00100070  energia
    move.b  #$4c, $b(a6)                            ; 09A04  1d7c004c000b  paleta
    lea.l   $a10e(pc), a0                           ; 09A0A  41fa0702  script_0A10E
loc_09A0E:
    move.l  a0, $28(a6)                             ; 09A0E  2d480028  script
    lea.l   $9b58(pc), a0                           ; 09A12  41fa0144  aldeao_correndo
    move.l  a0, $2(a6)                              ; 09A16  2d480002  manipulador
loc_09A1A:
    move.w  #$f808, $52(a6)                         ; 09A1A  3d7cf8080052
    move.b  #$1, $24(a6)                            ; 09A20  1d7c00010024  duracao_do_passo
    move.b  #$ff, $71(a6)                           ; 09A26  1d7c00ff0071
    move.b  #$ff, $7b(a6)                           ; 09A2C  1d7c00ff007b  vulnerabilidade
    move.b  $74(a6), d0                             ; 09A32  102e0074  parametro_de_aparicao
    ext.w   d0                                      ; 09A36  4880
    move.w  d0, $26(a6)                             ; 09A38  3d400026  temporizador
    moveq   #$0, d0                                 ; 09A3C  7000
    move.b  $75(a6), d0                             ; 09A3E  102e0075
    lsl.w   #$4, d0                                 ; 09A42  e948
    move.w  d0, $42(a6)                             ; 09A44  3d400042  acel_x
    move.w  #$80, $48(a6)                           ; 09A48  3d7c00800048  acel_z
    jsr     aloca_paleta                            ; 09A4E  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    jmp     sub_0C174                               ; 09A54  4ef90000c174

; --------------------------------------------------------------------------------
cria_objeto_09A5A:
    move.b  #$10, $70(a6)                           ; 09A5A  1d7c00100070  energia
    move.b  #$4b, $b(a6)                            ; 09A60  1d7c004b000b  paleta
    lea.l   $a342(pc), a0                           ; 09A66  41fa08da  script_0A342
    move.l  a0, $28(a6)                             ; 09A6A  2d480028  script
    lea.l   $9adc(pc), a0                           ; 09A6E  41fa006c  aldeao_sentado
    move.l  a0, $2(a6)                              ; 09A72  2d480002  manipulador
    move.b  #$0, $22(a6)                            ; 09A76  1d7c00000022  estado
    subq.w  #$1, $14(a6)                            ; 09A7C  536e0014  z
    lea.l   $eca8.w, a0                             ; 09A80  41f8eca8
    move.w  $74(a6), d0                             ; 09A84  302e0074  parametro_de_aparicao
    andi.w  #$7, d0                                 ; 09A88  02400007
    move.b  #$ff, (a0, d0.w)                        ; 09A8C  11bc00ff0000
    move.b  #$52, $25(a6)                           ; 09A92  1d7c00520025
    bra.b   loc_09A1A                               ; 09A98  6080

; --------------------------------------------------------------------------------
cria_objeto_09A9A:
    move.b  #$10, $70(a6)                           ; 09A9A  1d7c00100070  energia
    move.b  #$4c, $b(a6)                            ; 09AA0  1d7c004c000b  paleta
    lea.l   $a35c(pc), a0                           ; 09AA6  41fa08b4  script_0A35C
    move.l  a0, $28(a6)                             ; 09AAA  2d480028  script
    lea.l   $9adc(pc), a0                           ; 09AAE  41fa002c  aldeao_sentado
    move.l  a0, $2(a6)                              ; 09AB2  2d480002  manipulador
    move.b  #$1, $22(a6)                            ; 09AB6  1d7c00010022  estado
    addq.w  #$1, $14(a6)                            ; 09ABC  526e0014  z
    lea.l   $eca8.w, a0                             ; 09AC0  41f8eca8
    move.w  $74(a6), d0                             ; 09AC4  302e0074  parametro_de_aparicao
    andi.w  #$7, d0                                 ; 09AC8  02400007
    move.b  #$ff, (a0, d0.w)                        ; 09ACC  11bc00ff0000
    move.b  #$50, $25(a6)                           ; 09AD2  1d7c00500025
    bra.w   loc_09A1A                               ; 09AD8  6000ff40

; --------------------------------------------------------------------------------
; Manipulador de objeto.
aldeao_sentado:
    jsr     restaura_posicao                        ; 09ADC  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    tst.b   $25(a6)                                 ; 09AE2  4a2e0025
    beq.b   loc_09B04                               ; 09AE6  671c
    move.w  $ed32.w, d0                             ; 09AE8  3038ed32  camera_x
    addi.w  #$120, d0                               ; 09AEC  06400120
    cmp.w   $10(a6), d0                             ; 09AF0  b06e0010  x
    bcs.b   loc_09B04                               ; 09AF4  650e
    move.b  $25(a6), d0                             ; 09AF6  102e0025
    jsr     toca_som                                ; 09AFA  4eb900003616  Poe o comando D0 na fila $EC40.
    clr.b   $25(a6)                                 ; 09B00  422e0025
loc_09B04:
    move.b  #$ff, $79(a6)                           ; 09B04  1d7c00ff0079  golpe_recebido
    tst.b   $23(a6)                                 ; 09B0A  4a2e0023  passo_do_script
    bne.w   loc_09BDE                               ; 09B0E  660000ce
    cmpi.b  #$2, $24(a6)                            ; 09B12  0c2e00020024  duracao_do_passo
    bcc.b   loc_09B1C                               ; 09B18  6402
    nop                                             ; 09B1A  4e71
loc_09B1C:
    lea.l   $eca8.w, a0                             ; 09B1C  41f8eca8
    move.w  $74(a6), d0                             ; 09B20  302e0074  parametro_de_aparicao
    andi.w  #$7, d0                                 ; 09B24  02400007
    tst.b   (a0, d0.w)                              ; 09B28  4a300000
    bne.w   loc_09BDE                               ; 09B2C  660000b0
    clr.b   $79(a6)                                 ; 09B30  422e0079  golpe_recebido
    lea.l   $9b58(pc), a0                           ; 09B34  41fa0022  aldeao_correndo
    move.l  a0, $2(a6)                              ; 09B38  2d480002  manipulador
    clr.b   $23(a6)                                 ; 09B3C  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 09B40  1d7c00010024  duracao_do_passo
    lea.l   $a0ac(pc), a0                           ; 09B46  41fa0564  script_0A0AC
    tst.b   $22(a6)                                 ; 09B4A  4a2e0022  estado
    beq.b   loc_09B54                               ; 09B4E  6704
    lea.l   $a10e(pc), a0                           ; 09B50  41fa05bc  script_0A10E
loc_09B54:
    move.l  a0, $28(a6)                             ; 09B54  2d480028  script

; --------------------------------------------------------------------------------
; Manipulador de objeto.
aldeao_correndo:
    tst.b   $ec9f.w                                 ; 09B58  4a38ec9f  magia_em_curso
    beq.b   loc_09B64                               ; 09B5C  6706
    jmp     desenha_base_centro                     ; 09B5E  4ef9000041fa
loc_09B64:
    jsr     restaura_posicao                        ; 09B64  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    bclr.b  #$7, $d(a6)                             ; 09B6A  08ae0007000d
    btst.b  #$3, $0(a6)                             ; 09B70  082e00030000  flags
    bne.b   loc_09BAA                               ; 09B76  6632
    move.w  $ed32.w, d0                             ; 09B78  3038ed32  camera_x
    cmp.w   $2c(a6), d0                             ; 09B7C  b06e002c  x_base
    bcc.b   loc_09B92                               ; 09B80  6410
    cmpi.w  #$1500, $54(a6)                         ; 09B82  0c6e15000054  altura_do_chao
    bcs.b   loc_09BAA                               ; 09B88  6520
    cmpi.w  #$1400, $18(a6)                         ; 09B8A  0c6e14000018  y
    bcs.b   loc_09BAA                               ; 09B90  6518
loc_09B92:
    subq.w  #$1, $ed5a.w                            ; 09B92  5378ed5a  inimigos_vivos
    clr.b   $7b(a6)                                 ; 09B96  422e007b  vulnerabilidade
    clr.w   $0(a6)                                  ; 09B9A  426e0000  flags
    jsr     libera_paleta                           ; 09B9E  4eb90000400e  Libera a linha de paleta do objeto.
    jmp     oculta_sprite                           ; 09BA4  4ef900004400
loc_09BAA:
    bset.b  #$7, $c(a6)                             ; 09BAA  08ee0007000c  direcao(b7)/costas(b4)
    jsr     sub_0C0DA                               ; 09BB0  4eb90000c0da
    add.w   $26(a6), d6                             ; 09BB6  dc6e0026  temporizador
    move.w  #$100, d0                               ; 09BBA  303c0100
    sub.w   $14(a6), d6                             ; 09BBE  9c6e0014  z
    bcc.b   loc_09BC8                               ; 09BC2  6404
    neg.w   d6                                      ; 09BC4  4446
    neg.w   d0                                      ; 09BC6  4440
loc_09BC8:
    cmpi.w  #$2, d6                                 ; 09BC8  0c460002
    bcc.b   loc_09BD0                               ; 09BCC  6402
    moveq   #$0, d0                                 ; 09BCE  7000
loc_09BD0:
    move.w  d0, $4a(a6)                             ; 09BD0  3d40004a  alvo_vel_z
    move.w  $42(a6), d1                             ; 09BD4  322e0042  acel_x
    neg.w   d1                                      ; 09BD8  4441
    move.w  d1, $44(a6)                             ; 09BDA  3d410044  alvo_vel_x
loc_09BDE:
    jsr     acelera_x                               ; 09BDE  4eb9000045c4  Leva a velocidade X ate o alvo +$44 com passo +$42.
    jsr     acelera_z                               ; 09BE4  4eb9000045d8  Leva a velocidade Z ate o alvo +$4A com passo +$48.
    jsr     gravidade                               ; 09BEA  4eb900004626  Soma $40 a velocidade Y, com teto em $800.
    jsr     integra_posicao                         ; 09BF0  4eb90000458e  Soma as velocidades +$40, +$46 e +$4C a X, Z e Y.
    jsr     colisao_cenario                         ; 09BF6  4eb90000c42c  Compara com o mapa de alturas.
    jsr     script_com_caixa_salvando               ; 09BFC  4eb90000bd54  Salva a posicao base e cai em $BD66.
    jmp     desenha_base_centro                     ; 09C02  4ef9000041fa

; --------------------------------------------------------------------------------
cria_objeto_09C08:
    btst.b  #$0, $ec26.w                            ; 09C08  08380000ec26
    beq.b   loc_09C1A                               ; 09C0E  670a
    clr.w   $0(a6)                                  ; 09C10  426e0000  flags
    subq.w  #$1, $ed5a.w                            ; 09C14  5378ed5a  inimigos_vivos
    rts                                             ; 09C18  4e75
loc_09C1A:
    move.b  #$42, $b(a6)                            ; 09C1A  1d7c0042000b  paleta
    lea.l   $a170(pc), a0                           ; 09C20  41fa054e  script_0A170
    move.l  a0, $28(a6)                             ; 09C24  2d480028  script
    lea.l   $9c60(pc), a0                           ; 09C28  41fa0036  guerreiro_moribundo_a
    move.l  a0, $2(a6)                              ; 09C2C  2d480002  manipulador
    move.w  #$f808, $52(a6)                         ; 09C30  3d7cf8080052
    move.b  #$1, $24(a6)                            ; 09C36  1d7c00010024  duracao_do_passo
    move.b  #$ff, $71(a6)                           ; 09C3C  1d7c00ff0071
    move.b  #$ff, $7b(a6)                           ; 09C42  1d7c00ff007b  vulnerabilidade
    move.w  #$78, $26(a6)                           ; 09C48  3d7c00780026  temporizador
    move.b  #$80, $c(a6)                            ; 09C4E  1d7c0080000c  direcao(b7)/costas(b4)
    jsr     aloca_paleta                            ; 09C54  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    jmp     sub_0C174                               ; 09C5A  4ef90000c174

; --------------------------------------------------------------------------------
; Manipulador de objeto.
guerreiro_moribundo_a:
    bsr.w   sub_09D4E                               ; 09C60  610000ec
    subq.w  #$1, $26(a6)                            ; 09C64  536e0026  temporizador
    beq.b   loc_09C88                               ; 09C68  671e
    cmpi.b  #$4, $23(a6)                            ; 09C6A  0c2e00040023  passo_do_script
    bne.w   loc_09D42                               ; 09C70  660000d0
    cmpi.b  #$1, $24(a6)                            ; 09C74  0c2e00010024  duracao_do_passo
    bne.w   loc_09D42                               ; 09C7A  660000c6
    subi.w  #$25, $10(a6)                           ; 09C7E  046e00250010  x
    bra.w   loc_09D42                               ; 09C84  600000bc
loc_09C88:
    lea.l   $9ca2(pc), a0                           ; 09C88  41fa0018  guerreiro_moribundo_b
    move.l  a0, $2(a6)                              ; 09C8C  2d480002  manipulador
    lea.l   $a1ae(pc), a0                           ; 09C90  41fa051c  script_0A1AE
    move.l  a0, $28(a6)                             ; 09C94  2d480028  script
    clr.b   $23(a6)                                 ; 09C98  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 09C9C  1d7c00010024  duracao_do_passo

; --------------------------------------------------------------------------------
; Manipulador de objeto.
guerreiro_moribundo_b:
    bsr.w   sub_09D4E                               ; 09CA2  610000aa
    tst.b   $23(a6)                                 ; 09CA6  4a2e0023  passo_do_script
    beq.b   loc_09D1A                               ; 09CAA  676e
    cmpi.b  #$5, $23(a6)                            ; 09CAC  0c2e00050023  passo_do_script
    beq.b   loc_09CD6                               ; 09CB2  6722
    cmpi.b  #$6, $23(a6)                            ; 09CB4  0c2e00060023  passo_do_script
    beq.b   loc_09CDC                               ; 09CBA  6720
    cmpi.b  #$7, $23(a6)                            ; 09CBC  0c2e00070023  passo_do_script
    beq.b   loc_09CDC                               ; 09CC2  6718
    cmpi.b  #$9, $23(a6)                            ; 09CC4  0c2e00090023  passo_do_script
    bne.b   loc_09D42                               ; 09CCA  6676
    moveq   #$97, d0                                ; 09CCC  7097
    jsr     toca_som                                ; 09CCE  4eb900003616  Poe o comando D0 na fila $EC40.
    bra.b   loc_09D42                               ; 09CD4  606c
loc_09CD6:
    bsr.w   sub_09D82                               ; 09CD6  610000aa
    bra.b   loc_09D42                               ; 09CDA  6066
loc_09CDC:
    move.b  $c41003.l, d0                           ; 09CDC  103900c41003
    not.b   d0                                      ; 09CE2  4600
    andi.w  #$6, d0                                 ; 09CE4  02400006
    bne.b   loc_09CFA                               ; 09CE8  6610
    move.b  $c41007.l, d0                           ; 09CEA  103900c41007
    not.b   d0                                      ; 09CF0  4600
    andi.w  #$6, d0                                 ; 09CF2  02400006
    beq.w   loc_09D42                               ; 09CF6  6700004a
loc_09CFA:
    move.b  #$7, $23(a6)                            ; 09CFA  1d7c00070023  passo_do_script
    move.b  #$1, $24(a6)                            ; 09D00  1d7c00010024  duracao_do_passo
    move.b  #$1, $a4(a6)                            ; 09D06  1d7c000100a4  acoplado.duracao_do_passo
    move.b  #$5, $a3(a6)                            ; 09D0C  1d7c000500a3  acoplado.passo_do_script
    bclr.b  #$6, $ec26.w                            ; 09D12  08b80006ec26
    bra.b   loc_09D42                               ; 09D18  6028
loc_09D1A:
    cmpi.b  #$2, $24(a6)                            ; 09D1A  0c2e00020024  duracao_do_passo
    bne.b   loc_09D42                               ; 09D20  6620
    subq.w  #$1, $ed5a.w                            ; 09D22  5378ed5a  inimigos_vivos
    bclr.b  #$6, $ec26.w                            ; 09D26  08b80006ec26
    lea.l   $9d3a(pc), a0                           ; 09D2C  41fa000c  guerreiro_moribundo_c
    move.l  a0, $2(a6)                              ; 09D30  2d480002  manipulador
    move.b  #$fb, $24(a6)                           ; 09D34  1d7c00fb0024  duracao_do_passo

; --------------------------------------------------------------------------------
; Manipulador de objeto.
guerreiro_moribundo_c:
    bsr.w   sub_09D4E                               ; 09D3A  61000012
    addq.b  #$1, $24(a6)                            ; 09D3E  522e0024  duracao_do_passo
loc_09D42:
    jsr     script_com_caixa_salvando               ; 09D42  4eb90000bd54  Salva a posicao base e cai em $BD66.
    jmp     desenha_base_centro                     ; 09D48  4ef9000041fa

; --------------------------------------------------------------------------------
sub_09D4E:
    jsr     restaura_posicao                        ; 09D4E  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    bclr.b  #$7, $d(a6)                             ; 09D54  08ae0007000d
    btst.b  #$3, $0(a6)                             ; 09D5A  082e00030000  flags
    bne.b   loc_09D80                               ; 09D60  661e
    move.w  $ed32.w, d0                             ; 09D62  3038ed32  camera_x
    cmp.w   $2c(a6), d0                             ; 09D66  b06e002c  x_base
    bcs.b   loc_09D80                               ; 09D6A  6514
loc_09D6C:
    clr.b   $7b(a6)                                 ; 09D6C  422e007b  vulnerabilidade
    clr.w   $0(a6)                                  ; 09D70  426e0000  flags
    jsr     libera_paleta                           ; 09D74  4eb90000400e  Libera a linha de paleta do objeto.
    jmp     oculta_sprite                           ; 09D7A  4ef900004400
loc_09D80:
    rts                                             ; 09D80  4e75

; --------------------------------------------------------------------------------
sub_09D82:
    move.w  #$7fff, $140072.l                       ; 09D82  33fc7fff00140072
    move.w  #$0, $140074.l                          ; 09D8A  33fc000000140074
    move.w  #$7fff, $140076.l                       ; 09D92  33fc7fff00140076
    move.w  #$7fff, $140078.l                       ; 09D9A  33fc7fff00140078
    move.w  #$0, $14007a.l                          ; 09DA2  33fc00000014007a
    move.w  #$0, $14007c.l                          ; 09DAA  33fc00000014007c
    move.l  a6, -(a7)                               ; 09DB2  2f0e
    lea.l   $80(a6), a6                             ; 09DB4  4dee0080  objeto_acoplado
    move.w  #$8000, $0(a6)                          ; 09DB8  3d7c80000000  flags
    lea.l   $9e08(pc), a0                           ; 09DBE  41fa0048
    move.l  a0, $2(a6)                              ; 09DC2  2d480002  manipulador
    clr.b   $23(a6)                                 ; 09DC6  422e0023  passo_do_script
    clr.b   $24(a6)                                 ; 09DCA  422e0024  duracao_do_passo
    clr.b   $25(a6)                                 ; 09DCE  422e0025
    lea.l   $a438(pc), a0                           ; 09DD2  41fa0664
    move.l  a0, $28(a6)                             ; 09DD6  2d480028  script
    lea.l   $a3a0(pc), a0                           ; 09DDA  41fa05c4
    lea.l   $e000.w, a1                             ; 09DDE  43f8e000  jogador1
    btst.b  #$0, $ec28.w                            ; 09DE2  08380000ec28
    bne.b   loc_09DEE                               ; 09DE8  6604
    lea.l   $e080.w, a1                             ; 09DEA  43f8e080  jogador2
loc_09DEE:
    cmpi.b  #$1, $37(a1)                            ; 09DEE  0c2900010037
    bne.b   loc_09E00                               ; 09DF4  660a
    lea.l   $a376(pc), a0                           ; 09DF6  41fa057e
    move.b  #$ff, $25(a6)                           ; 09DFA  1d7c00ff0025
loc_09E00:
    move.l  a0, $52(a6)                             ; 09E00  2d480052
    movea.l (a7)+, a6                               ; 09E04  2c5f
    rts                                             ; 09E06  4e75

; --------------------------------------------------------------------------------
sub_09E08:
    subq.b  #$1, $24(a6)                            ; 09E08  532e0024  duracao_do_passo
    bcs.b   loc_09E10                               ; 09E0C  6502
    rts                                             ; 09E0E  4e75
loc_09E10:
    bsr.b   sub_09E24                               ; 09E10  6112
    addq.b  #$1, $23(a6)                            ; 09E12  522e0023  passo_do_script
    cmpi.b  #$5, $23(a6)                            ; 09E16  0c2e00050023  passo_do_script
    bcs.b   loc_09E42                               ; 09E1C  6524
    clr.w   $0(a6)                                  ; 09E1E  426e0000  flags
    rts                                             ; 09E22  4e75

; --------------------------------------------------------------------------------
sub_09E24:
    lea.l   $110232.l, a0                           ; 09E24  41f900110232
    moveq   #$0, d0                                 ; 09E2A  7000
    moveq   #$17, d1                                ; 09E2C  7217
loc_09E2E:
    movea.l a0, a1                                  ; 09E2E  2248
    moveq   #$27, d2                                ; 09E30  7427
loc_09E32:
    move.l  d0, (a1)+                               ; 09E32  22c0
    dbra    d2, loc_09E32                           ; 09E34  51cafffc
    lea.l   $80(a0), a0                             ; 09E38  41e80080
    dbra    d1, loc_09E2E                           ; 09E3C  51c9fff0
    rts                                             ; 09E40  4e75
loc_09E42:
    movea.l $28(a6), a0                             ; 09E42  206e0028  script
    move.b  $25(a6), d6                             ; 09E46  1c2e0025
    clr.b   $25(a6)                                 ; 09E4A  422e0025
    bsr.b   sub_09E78                               ; 09E4E  6128
    move.l  a0, $28(a6)                             ; 09E50  2d480028  script
    lea.l   $d33a.l, a0                             ; 09E54  41f90000d33a
    move.w  (a0), d0                                ; 09E5A  3010
    lea.l   $d343.l, a0                             ; 09E5C  41f90000d343
    btst.l  d0, (a0)                                ; 09E62  0110
    bne.b   loc_09E68                               ; 09E64  6602
    rts                                             ; 09E66  4e75
loc_09E68:
    movea.l $52(a6), a0                             ; 09E68  206e0052
    move.b  d6, $25(a6)                             ; 09E6C  1d460025
    bsr.b   sub_09E78                               ; 09E70  6106
    move.l  a0, $52(a6)                             ; 09E72  2d480052
    rts                                             ; 09E76  4e75

; --------------------------------------------------------------------------------
sub_09E78:
    lea.l   $110000.l, a1                           ; 09E78  43f900110000
    move.w  (a0)+, d0                               ; 09E7E  3018
    move.b  d0, $24(a6)                             ; 09E80  1d400024  duracao_do_passo
    move.w  (a0)+, d0                               ; 09E84  3018
    adda.w  d0, a1                                  ; 09E86  d2c0
    move.w  #$e00, d1                               ; 09E88  323c0e00
    move.w  (a0)+, d2                               ; 09E8C  3418
    move.w  (a0)+, d7                               ; 09E8E  3e18
loc_09E90:
    movea.l a1, a2                                  ; 09E90  2449
    move.w  d7, d3                                  ; 09E92  3607
loc_09E94:
    move.w  (a0)+, d0                               ; 09E94  3018
    add.w   d1, d0                                  ; 09E96  d041
    move.w  d0, (a2)+                               ; 09E98  34c0
    dbra    d3, loc_09E94                           ; 09E9A  51cbfff8
    lea.l   $80(a1), a1                             ; 09E9E  43e90080
    dbra    d2, loc_09E90                           ; 09EA2  51caffec
    tst.b   $25(a6)                                 ; 09EA6  4a2e0025
    beq.b   loc_09EB4                               ; 09EAA  6708
    clr.b   $25(a6)                                 ; 09EAC  422e0025
    lea.l   $a3ca(pc), a0                           ; 09EB0  41fa0518
loc_09EB4:
    rts                                             ; 09EB4  4e75

; --------------------------------------------------------------------------------
cria_objeto_09EB6:
    btst.b  #$0, $ec26.w                            ; 09EB6  08380000ec26
    beq.b   loc_09EC8                               ; 09EBC  670a
    clr.w   $0(a6)                                  ; 09EBE  426e0000  flags
    subq.w  #$1, $ed5a.w                            ; 09EC2  5378ed5a  inimigos_vivos
    rts                                             ; 09EC6  4e75
loc_09EC8:
    move.b  #$18, $b(a6)                            ; 09EC8  1d7c0018000b  paleta
    lea.l   $a228(pc), a0                           ; 09ECE  41fa0358  script_0A228
    move.l  a0, $28(a6)                             ; 09ED2  2d480028  script
    lea.l   $9f1c(pc), a0                           ; 09ED6  41fa0044  soldado_agressor_a
    move.l  a0, $2(a6)                              ; 09EDA  2d480002  manipulador
    move.w  #$f808, $52(a6)                         ; 09EDE  3d7cf8080052
    move.b  #$1, $24(a6)                            ; 09EE4  1d7c00010024  duracao_do_passo
    move.b  #$ff, $71(a6)                           ; 09EEA  1d7c00ff0071
    move.b  #$ff, $7b(a6)                           ; 09EF0  1d7c00ff007b  vulnerabilidade
    move.w  #$6c, $26(a6)                           ; 09EF6  3d7c006c0026  temporizador
    move.b  #$80, $c(a6)                            ; 09EFC  1d7c0080000c  direcao(b7)/costas(b4)
    move.w  #$fc00, $40(a6)                         ; 09F02  3d7cfc000040  vel_x
    jsr     aloca_paleta                            ; 09F08  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    jsr     sub_0C174                               ; 09F0E  4eb90000c174
    moveq   #$20, d0                                ; 09F14  7020
    jmp     cria_arma                               ; 09F16  4ef90000aeb0

; --------------------------------------------------------------------------------
; Manipulador de objeto.
soldado_agressor_a:
    jsr     restaura_posicao                        ; 09F1C  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    subq.w  #$1, $26(a6)                            ; 09F22  536e0026  temporizador
    beq.b   loc_09F3A                               ; 09F26  6712
loc_09F28:
    jsr     integra_x                               ; 09F28  4eb900004594
    jsr     script_com_caixa_salvando               ; 09F2E  4eb90000bd54  Salva a posicao base e cai em $BD66.
    jmp     desenha_base_centro                     ; 09F34  4ef9000041fa
loc_09F3A:
    lea.l   $9f54(pc), a0                           ; 09F3A  41fa0018  soldado_agressor_b
    move.l  a0, $2(a6)                              ; 09F3E  2d480002  manipulador
    lea.l   $a280(pc), a0                           ; 09F42  41fa033c  script_0A280
    move.l  a0, $28(a6)                             ; 09F46  2d480028  script
    clr.b   $23(a6)                                 ; 09F4A  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 09F4E  1d7c00010024  duracao_do_passo

; --------------------------------------------------------------------------------
; Manipulador de objeto.
soldado_agressor_b:
    jsr     restaura_posicao                        ; 09F54  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    tst.b   $23(a6)                                 ; 09F5A  4a2e0023  passo_do_script
    beq.b   loc_09F86                               ; 09F5E  6726
    cmpi.b  #$1, $24(a6)                            ; 09F60  0c2e00010024  duracao_do_passo
    bne.w   loc_09D42                               ; 09F66  6600fdda
    lea.l   $a274(pc), a0                           ; 09F6A  41fa0308
    moveq   #$0, d0                                 ; 09F6E  7000
    move.b  $23(a6), d0                             ; 09F70  102e0023  passo_do_script
    move.b  (a0, d0.w), d0                          ; 09F74  10300000
    beq.w   loc_09D42                               ; 09F78  6700fdc8
    jsr     toca_som                                ; 09F7C  4eb900003616  Poe o comando D0 na fila $EC40.
    bra.w   loc_09D42                               ; 09F82  6000fdbe
loc_09F86:
    cmpi.b  #$2, $24(a6)                            ; 09F86  0c2e00020024  duracao_do_passo
    bcs.w   loc_09D42                               ; 09F8C  6500fdb4
    lea.l   $9fba(pc), a0                           ; 09F90  41fa0028  soldado_agressor_c
    move.l  a0, $2(a6)                              ; 09F94  2d480002  manipulador
    lea.l   $a228(pc), a0                           ; 09F98  41fa028e  script_0A228
    move.l  a0, $28(a6)                             ; 09F9C  2d480028  script
    clr.b   $23(a6)                                 ; 09FA0  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 09FA4  1d7c00010024  duracao_do_passo
    move.w  #$78, $26(a6)                           ; 09FAA  3d7c00780026  temporizador
    neg.w   $40(a6)                                 ; 09FB0  446e0040  vel_x
    bchg.b  #$7, $c(a6)                             ; 09FB4  086e0007000c  direcao(b7)/costas(b4)

; --------------------------------------------------------------------------------
; Manipulador de objeto.
soldado_agressor_c:
    jsr     restaura_posicao                        ; 09FBA  4eb90000bd2e  Volta a posicao base antes do deslocamento do script.
    subq.w  #$1, $26(a6)                            ; 09FC0  536e0026  temporizador
    bne.w   loc_09F28                               ; 09FC4  6600ff62
    subq.w  #$1, $ed5a.w                            ; 09FC8  5378ed5a  inimigos_vivos
    bra.w   loc_09D6C                               ; 09FCC  6000fd9e
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 09FD0
    dc.w    $4E71,$4E71,$4E71,$4E71                     ; 09FE0

script_09FE8:                    ; 09FE8  script de 12 bytes por passo, 8 passos
    dc.w    8
    ; dur   4  flags 1  dx   -1  dy    1  quadro  394   caixa [1, 1, -1, -1]
    ; dur   4  flags 1  dx    0  dy    0  quadro  395   caixa [0, 0, 0, 0]
    ; dur   4  flags 1  dx   -2  dy   -1  quadro  396   caixa [2, 2, 1, 1]
    ; dur   4  flags 1  dx   -1  dy   -1  quadro  397   caixa [1, 1, 1, 1]
    ; dur   4  flags 1  dx   -2  dy    0  quadro  398   caixa [2, 2, 0, 0]
    ; dur   4  flags 1  dx   -1  dy   -1  quadro  397   caixa [1, 1, 1, 1]
    ; dur   4  flags 1  dx   -2  dy   -1  quadro  396   caixa [2, 2, 1, 1]
    ; dur   4  flags 1  dx    0  dy    0  quadro  395   caixa [0, 0, 0, 0]
    dc.b    $04,$01,$FF,$FF,$00,$01,$01,$01,$FF,$FF,$01,$8A
    dc.b    $04,$01,$00,$00,$00,$00,$00,$00,$00,$00,$01,$8B
    dc.b    $04,$01,$FF,$FE,$FF,$FF,$02,$02,$01,$01,$01,$8C
    dc.b    $04,$01,$FF,$FF,$FF,$FF,$01,$01,$01,$01,$01,$8D
    dc.b    $04,$01,$FF,$FE,$00,$00,$02,$02,$00,$00,$01,$8E
    dc.b    $04,$01,$FF,$FF,$FF,$FF,$01,$01,$01,$01,$01,$8D
    dc.b    $04,$01,$FF,$FE,$FF,$FF,$02,$02,$01,$01,$01,$8C
    dc.b    $04,$01,$00,$00,$00,$00,$00,$00,$00,$00,$01,$8B

script_0A04A:                    ; 0A04A  script de 12 bytes por passo, 8 passos
    dc.w    8
    ; dur   4  flags 1  dx    0  dy   -1  quadro  667   caixa [0, 0, 1, 1]
    ; dur   4  flags 1  dx   -1  dy    0  quadro  668   caixa [1, 1, 0, 0]
    ; dur   4  flags 1  dx   -3  dy   -2  quadro  669   caixa [3, 3, 2, 2]
    ; dur   4  flags 1  dx   -5  dy   -1  quadro  670   caixa [5, 5, 1, 1]
    ; dur   4  flags 1  dx   -4  dy    0  quadro  671   caixa [4, 4, 0, 0]
    ; dur   4  flags 1  dx   -5  dy   -1  quadro  670   caixa [5, 5, 1, 1]
    ; dur   4  flags 1  dx   -3  dy   -2  quadro  669   caixa [3, 3, 2, 2]
    ; dur   4  flags 1  dx   -1  dy    0  quadro  668   caixa [1, 1, 0, 0]
    dc.b    $04,$01,$00,$00,$FF,$FF,$00,$00,$01,$01,$02,$9B
    dc.b    $04,$01,$FF,$FF,$00,$00,$01,$01,$00,$00,$02,$9C
    dc.b    $04,$01,$FF,$FD,$FF,$FE,$03,$03,$02,$02,$02,$9D
    dc.b    $04,$01,$FF,$FB,$FF,$FF,$05,$05,$01,$01,$02,$9E
    dc.b    $04,$01,$FF,$FC,$00,$00,$04,$04,$00,$00,$02,$9F
    dc.b    $04,$01,$FF,$FB,$FF,$FF,$05,$05,$01,$01,$02,$9E
    dc.b    $04,$01,$FF,$FD,$FF,$FE,$03,$03,$02,$02,$02,$9D
    dc.b    $04,$01,$FF,$FF,$00,$00,$01,$01,$00,$00,$02,$9C

script_0A0AC:                    ; 0A0AC  script de 12 bytes por passo, 8 passos
    dc.w    8
    ; dur   4  flags 1  dx    0  dy    1  quadro  477   caixa [0, 0, -1, -1]
    ; dur   4  flags 1  dx    0  dy   -1  quadro  478   caixa [0, 0, 1, 1]
    ; dur   4  flags 1  dx   -1  dy    0  quadro  479   caixa [1, 1, 0, 0]
    ; dur   4  flags 1  dx   -1  dy   -1  quadro  480   caixa [1, 1, 1, 1]
    ; dur   4  flags 1  dx    0  dy   -3  quadro  481   caixa [0, 0, 3, 3]
    ; dur   4  flags 1  dx   -1  dy   -1  quadro  480   caixa [1, 1, 1, 1]
    ; dur   4  flags 1  dx   -1  dy    0  quadro  479   caixa [1, 1, 0, 0]
    ; dur   4  flags 1  dx    0  dy   -1  quadro  478   caixa [0, 0, 1, 1]
    dc.b    $04,$01,$00,$00,$00,$01,$00,$00,$FF,$FF,$01,$DD
    dc.b    $04,$01,$00,$00,$FF,$FF,$00,$00,$01,$01,$01,$DE
    dc.b    $04,$01,$FF,$FF,$00,$00,$01,$01,$00,$00,$01,$DF
    dc.b    $04,$01,$FF,$FF,$FF,$FF,$01,$01,$01,$01,$01,$E0
    dc.b    $04,$01,$00,$00,$FF,$FD,$00,$00,$03,$03,$01,$E1
    dc.b    $04,$01,$FF,$FF,$FF,$FF,$01,$01,$01,$01,$01,$E0
    dc.b    $04,$01,$FF,$FF,$00,$00,$01,$01,$00,$00,$01,$DF
    dc.b    $04,$01,$00,$00,$FF,$FF,$00,$00,$01,$01,$01,$DE

script_0A10E:                    ; 0A10E  script de 12 bytes por passo, 8 passos
    dc.w    8
    ; dur   4  flags 1  dx    0  dy    0  quadro  728   caixa [0, 0, 0, 0]
    ; dur   4  flags 1  dx    0  dy    0  quadro  729   caixa [0, 0, 0, 0]
    ; dur   4  flags 1  dx    0  dy    0  quadro  730   caixa [0, 0, 0, 0]
    ; dur   4  flags 1  dx    0  dy    0  quadro  731   caixa [0, 0, 0, 0]
    ; dur   4  flags 1  dx    0  dy    0  quadro  732   caixa [0, 0, 0, 0]
    ; dur   4  flags 1  dx    0  dy    0  quadro  731   caixa [0, 0, 0, 0]
    ; dur   4  flags 1  dx    0  dy    0  quadro  730   caixa [0, 0, 0, 0]
    ; dur   4  flags 1  dx    0  dy    0  quadro  729   caixa [0, 0, 0, 0]
    dc.b    $04,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$D8
    dc.b    $04,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$D9
    dc.b    $04,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$DA
    dc.b    $04,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$DB
    dc.b    $04,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$DC
    dc.b    $04,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$DB
    dc.b    $04,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$DA
    dc.b    $04,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$D9

script_0A170:                    ; 0A170  script de 12 bytes por passo, 5 passos
    dc.w    5
    ; dur   6  flags 1  dx    0  dy    0  quadro  604   caixa [0, 0, 0, 0]
    ; dur   6  flags 1  dx   12  dy    0  quadro  605   caixa [-12, -12, 0, 0]
    ; dur   6  flags 1  dx   21  dy    0  quadro  606   caixa [-21, -21, 0, 0]
    ; dur   6  flags 1  dx   31  dy    0  quadro  607   caixa [-31, -31, 0, 0]
    ; dur   6  flags 1  dx   36  dy    0  quadro  608   caixa [-36, -36, 0, 0]
    dc.b    $06,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$5C
    dc.b    $06,$01,$00,$0C,$00,$00,$F4,$F4,$00,$00,$02,$5D
    dc.b    $06,$01,$00,$15,$00,$00,$EB,$EB,$00,$00,$02,$5E
    dc.b    $06,$01,$00,$1F,$00,$00,$E1,$E1,$00,$00,$02,$5F
    dc.b    $06,$01,$00,$24,$00,$00,$DC,$DC,$00,$00,$02,$60

script_0A1AE:                    ; 0A1AE  script de 12 bytes por passo, 9 passos
    dc.w    9
    ; dur  30  flags 1  dx   28  dy   12  quadro  612   caixa [-28, -28, -12, -12]
    ; dur   8  flags 1  dx    0  dy    0  quadro  609   caixa [0, 0, 0, 0]
    ; dur  20  flags 1  dx    0  dy    0  quadro  610   caixa [0, 0, 0, 0]
    ; dur   8  flags 1  dx    0  dy    0  quadro  609   caixa [0, 0, 0, 0]
    ; dur  45  flags 1  dx    0  dy    0  quadro  610   caixa [0, 0, 0, 0]
    ; dur   1  flags 1  dx    0  dy    0  quadro  610   caixa [0, 0, 0, 0]
    ; dur 240  flags 1  dx    0  dy    0  quadro  610   caixa [0, 0, 0, 0]
    ; dur  52  flags 1  dx    0  dy    0  quadro  610   caixa [0, 0, 0, 0]
    ; dur   8  flags 1  dx   16  dy    0  quadro  611   caixa [-16, -16, 0, 0]
    dc.b    $1E,$01,$00,$1C,$00,$0C,$E4,$E4,$F4,$F4,$02,$64
    dc.b    $08,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$61
    dc.b    $14,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$62
    dc.b    $08,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$61
    dc.b    $2D,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$62
    dc.b    $01,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$62
    dc.b    $F0,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$62
    dc.b    $34,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$62
    dc.b    $08,$01,$00,$10,$00,$00,$F0,$F0,$00,$00,$02,$63
    dc.w    $0101,$0010,$0000,$F0F0,$0000,$0263         ; 0A21C

script_0A228:                    ; 0A228  script de 12 bytes por passo, 6 passos
    dc.w    6
    ; dur   4  flags 1  dx    0  dy    0  quadro  137   caixa [-10, 10, -50, 0]
    ; dur   4  flags 1  dx   -6  dy    0  quadro  138   caixa [-4, 16, -50, 0]
    ; dur   4  flags 1  dx   -3  dy    0  quadro  139   caixa [-7, 13, -50, 0]
    ; dur   4  flags 1  dx    0  dy    0  quadro  140   caixa [-10, 10, -50, 0]
    ; dur   4  flags 1  dx   -8  dy    0  quadro  141   caixa [-2, 18, -50, 0]
    ; dur   4  flags 1  dx   -5  dy    0  quadro  142   caixa [-5, 15, -50, 0]
    dc.b    $04,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$89
    dc.b    $04,$01,$FF,$FA,$00,$00,$FC,$10,$CE,$00,$00,$8A
    dc.b    $04,$01,$FF,$FD,$00,$00,$F9,$0D,$CE,$00,$00,$8B
    dc.b    $04,$01,$00,$00,$00,$00,$F6,$0A,$CE,$00,$00,$8C
    dc.b    $04,$01,$FF,$F8,$00,$00,$FE,$12,$CE,$00,$00,$8D
    dc.b    $04,$01,$FF,$FB,$00,$00,$FB,$0F,$CE,$00,$00,$8E
    dc.w    $FFFF,$0098,$0093,$0000,$0098,$0093,$0000   ; 0A272

script_0A280:                    ; 0A280  script de 12 bytes por passo, 12 passos
    dc.w    12
    ; dur  30  flags 1  dx   -8  dy    2  quadro  123   caixa [-2, 18, -52, -2]
    ; dur   8  flags 1  dx  -13  dy    2  quadro  124   caixa [3, 23, -52, -2]
    ; dur   4  flags 1  dx   -5  dy    2  quadro  125   caixa [-5, 15, -52, -2]
    ; dur   4  flags 1  dx    4  dy    2  quadro  126   caixa [-14, 6, -52, -2]
    ; dur   4  flags 1  dx   -5  dy    2  quadro  127   caixa [-5, 15, -52, -2]
    ; dur   6  flags 1  dx   -9  dy    2  quadro  128   caixa [-1, 19, -52, -2]
    ; dur   6  flags 1  dx   -9  dy    2  quadro  128   caixa [-1, 19, -52, -2]
    ; dur   4  flags 1  dx   -8  dy    2  quadro  129   caixa [-2, 18, -52, -2]
    ; dur   4  flags 1  dx   -2  dy    2  quadro  130   caixa [-8, 12, -52, -2]
    ; dur   4  flags 1  dx   10  dy    2  quadro  131   caixa [-20, 0, -52, -2]
    ; dur   4  flags 1  dx   -4  dy    2  quadro  132   caixa [-6, 14, -52, -2]
    ; dur   6  flags 1  dx   -8  dy    2  quadro  123   caixa [-2, 18, -52, -2]
    dc.b    $1E,$01,$FF,$F8,$00,$02,$FE,$12,$CC,$FE,$00,$7B
    dc.b    $08,$01,$FF,$F3,$00,$02,$03,$17,$CC,$FE,$00,$7C
    dc.b    $04,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$00,$7D
    dc.b    $04,$01,$00,$04,$00,$02,$F2,$06,$CC,$FE,$00,$7E
    dc.b    $04,$01,$FF,$FB,$00,$02,$FB,$0F,$CC,$FE,$00,$7F
    dc.b    $06,$01,$FF,$F7,$00,$02,$FF,$13,$CC,$FE,$00,$80
    dc.b    $06,$01,$FF,$F7,$00,$02,$FF,$13,$CC,$FE,$00,$80
    dc.b    $04,$01,$FF,$F8,$00,$02,$FE,$12,$CC,$FE,$00,$81
    dc.b    $04,$01,$FF,$FE,$00,$02,$F8,$0C,$CC,$FE,$00,$82
    dc.b    $04,$01,$00,$0A,$00,$02,$EC,$00,$CC,$FE,$00,$83
    dc.b    $04,$01,$FF,$FC,$00,$02,$FA,$0E,$CC,$FE,$00,$84
    dc.b    $06,$01,$FF,$F8,$00,$02,$FE,$12,$CC,$FE,$00,$7B
    dc.w    $8000,$0000,$8000,$0000,$80A6,$EFDD,$80A7,$0CCF; 0A312
    dc.w    $80A8,$1AE4,$80A9,$01E5,$8000,$0000,$8000,$0000; 0A322
    dc.w    $80AA,$03E6,$80AB,$17E3,$80AC,$19C0,$80AD,$F9D9; 0A332

script_0A342:                    ; 0A342  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur  30  flags 0  dx    0  dy    8  quadro  484   caixa [0, 0, -8, -8]
    ; dur   8  flags 0  dx    0  dy    8  quadro  485   caixa [0, 0, -8, -8]
    dc.b    $1E,$00,$00,$00,$00,$08,$00,$00,$F8,$F8,$01,$E4
    dc.b    $08,$00,$00,$00,$00,$08,$00,$00,$F8,$F8,$01,$E5

script_0A35C:                    ; 0A35C  script de 12 bytes por passo, 2 passos
    dc.w    2
    ; dur  30  flags 0  dx  -11  dy    8  quadro  738   caixa [11, 11, -8, -8]
    ; dur   8  flags 0  dx  -10  dy    8  quadro  737   caixa [10, 10, -8, -8]
    dc.b    $1E,$00,$FF,$F5,$00,$08,$0B,$0B,$F8,$F8,$02,$E2
    dc.b    $08,$00,$FF,$F6,$00,$08,$0A,$0A,$F8,$F8,$02,$E1
    dc.w    $003C,$0CC6,$0000,$0010,$0105,$0106,$0107,$0108; 0A376
    dc.w    $0109,$010A,$010B,$010C,$010D,$0124,$010F,$0110; 0A386
    dc.w    $0111,$010E,$0112,$0110,$0128,$003C,$0CC6,$0000; 0A396
    dc.w    $0010,$0105,$0106,$0107,$0108,$0109,$010A,$010B; 0A3A6
    dc.w    $010C,$010D,$010E,$010F,$0110,$0111,$010E,$0112; 0A3B6
    dc.w    $0110,$0113,$0078,$0CC6,$0000,$0011,$0114,$0115; 0A3C6
    dc.w    $0116,$0117,$0118,$0119,$011A,$010F,$010F,$011B; 0A3D6
    dc.w    $0109,$011C,$0105,$011D,$011E,$011F,$0120,$0120; 0A3E6
    dc.w    $003C,$0CC6,$0000,$0011,$0121,$0115,$0122,$0123; 0A3F6
    dc.w    $0124,$0125,$0120,$0120,$0120,$010F,$0120,$0120; 0A406
    dc.w    $0115,$0126,$0127,$0120,$0120,$0120,$003C,$0CD2; 0A416
    dc.w    $0000,$0006,$0105,$0106,$0107,$0108,$0109,$0120; 0A426
    dc.w    $0120,$003C,$063E,$0003,$000F,$01AC,$01AD,$01AD; 0A436
    dc.w    $01AD,$01AD,$01AD,$01AD,$01AD,$01AD,$01AD,$01AD; 0A446
    dc.w    $01AD,$01AD,$01AD,$01AD,$01AE,$01AF,$0181,$018C; 0A456
    dc.w    $0185,$0198,$019D,$010F,$0197,$0188,$0181,$0194; 0A466
    dc.w    $010F,$0188,$0181,$0193,$01B1,$01AF,$0188,$0181; 0A476
    dc.w    $0190,$0190,$0185,$018E,$0185,$0184,$019B,$0120; 0A486
    dc.w    $0120,$010F,$010F,$010F,$01B1,$01B2,$01B3,$01B3; 0A496
    dc.w    $01B3,$01B3,$01B3,$01B3,$01B3,$01B3,$01B3,$01B3; 0A4A6
    dc.w    $01B3,$01B4,$01B5,$01B3,$01B6,$0078,$0558,$0005; 0A4B6
    dc.w    $0010,$01AC,$01AD,$01AD,$01AD,$01AD,$01AD,$01AD; 0A4C6
    dc.w    $01AD,$01AD,$01AD,$01AD,$01AD,$01AD,$01AD,$01AD; 0A4D6
    dc.w    $01AD,$01AE,$01AF,$0188,$0189,$0193,$010F,$018D; 0A4E6
    dc.w    $0181,$018A,$0185,$0193,$0194,$0199,$010F,$0181; 0A4F6
    dc.w    $018E,$0184,$01B1,$01AF,$0194,$0188,$0185,$010F; 0A506
    dc.w    $0190,$0192,$0189,$018E,$0183,$0185,$0193,$0193; 0A516
    dc.w    $010F,$010F,$010F,$01B1,$01AF,$0188,$0181,$0196; 0A526
    dc.w    $0185,$010F,$0182,$0185,$0185,$018E,$010F,$0194; 0A536
    dc.w    $0181,$018B,$0185,$018E,$01B1,$01AF,$0182,$0199; 0A546
    dc.w    $010F,$0184,$0185,$0181,$0194,$0188,$010F,$0181; 0A556
    dc.w    $0184,$0184,$0185,$0192,$019C,$01B1,$01B2,$01B3; 0A566
    dc.w    $01B3,$01B3,$01B3,$01B3,$01B5,$01B7,$01B3,$01B3; 0A576
    dc.w    $01B3,$01B3,$01B3,$01B3,$01B3,$01B3,$01B6,$003C; 0A586
    dc.w    $0658,$0003,$0011,$01AC,$01AD,$01AD,$01AD,$01AD; 0A596
    dc.w    $01AD,$01AD,$01AD,$01AD,$01AD,$01AD,$01AD,$01AD; 0A5A6
    dc.w    $01AD,$01AD,$01AD,$01AD,$01AE,$01AF,$0192,$0185; 0A5B6
    dc.w    $0196,$0185,$018E,$0187,$0185,$010F,$0194,$0188; 0A5C6
    dc.w    $0185,$018D,$010F,$0186,$018F,$0192,$01B1,$01AF; 0A5D6
    dc.w    $018D,$0185,$019D,$010F,$018D,$0199,$010F,$0186; 0A5E6
    dc.w    $0192,$0189,$0185,$018E,$0184,$0120,$0120,$010F; 0A5F6
    dc.w    $01B1,$01B2,$01B3,$01B3,$01B3,$01B3,$01B3,$01B5; 0A606
    dc.w    $01B7,$01B3,$01B3,$01B3,$01B3,$01B3,$01B3,$01B3; 0A616
    dc.w    $01B3,$01B3,$01B6,$003C,$06CE,$0002,$0007,$01AC; 0A626
    dc.w    $01AD,$01AD,$01AD,$01AD,$01AD,$01AD,$01AE,$01AF; 0A636
    dc.w    $0181,$018C,$0185,$0198,$0120,$0120,$01B1,$01B2; 0A646
    dc.w    $01B3,$01B3,$01B3,$01B4,$01B5,$01B3,$01B6,$4E71; 0A656
    dc.w    $4E71                                       ; 0A666
