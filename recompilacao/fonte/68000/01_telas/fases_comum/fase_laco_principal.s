* Golden Axe (Sega System 16B): Fase: preparacao e laco principal
* $00F56 a $01805

* Prepara a fase $ED4A e entra no laco principal.
tela_fase:
    lea.l   $ff00.w,a7                                  ; 00F56
    move.w  #$2300,sr                                   ; 00F5A
    bclr.b  #$5,$ec18.w                                 ; 00F5E controle_de_video
    moveq   #$0,d0                                      ; 00F64
    jsr     espera_quadro.l                             ; 00F66 Espera a interrupcao de quadro.
    tst.b   $ed4a.w                                     ; 00F6C fase
    beq.b   loc_00F78                                   ; 00F70
    bclr.b  #$6,$ec26.w                                 ; 00F72
loc_00F78:
    btst.b  #$0,$ec26.w                                 ; 00F78
    bne.b   loc_00F96                                   ; 00F7E
    move.b  #$14,d0                                     ; 00F80
    btst.b  #$0,$ed4a.w                                 ; 00F84 fase
    beq.b   loc_00F90                                   ; 00F8A
    move.b  #$15,d0                                     ; 00F8C
loc_00F90:
    move.b  d0,$c43035.l                                ; 00F90
loc_00F96:
    bsr.w   sub_00A78                                   ; 00F96
    jsr     sub_03962.l                                 ; 00F9A
    jsr     sub_0399E.l                                 ; 00FA0
    jsr     sub_039B2.l                                 ; 00FA6
    jsr     sub_03C64.l                                 ; 00FAC
    jsr     sub_03F48.l                                 ; 00FB2
    jsr     sub_039E4.l                                 ; 00FB8
    jsr     sub_03A0A.l                                 ; 00FBE
    bsr.w   sub_01C4C                                   ; 00FC4
    btst.b  #$6,$ec26.w                                 ; 00FC8
    beq.b   loc_00FD6                                   ; 00FCE
    move.w  #$1040,$ed32.w                              ; 00FD0 camera_x
loc_00FD6:
    jsr     camera.l                                    ; 00FD6 Rolagem e trechos travados.
    jsr     carrega_cenario.l                           ; 00FDC Descomprime as duas camadas (0x3000 palavras cada) e o mapa de alturas.
    bclr.b  #$4,$ec28.w                                 ; 00FE2
    beq.b   loc_00FF8                                   ; 00FE8
    cmpi.b  #$5,$ed4a.w                                 ; 00FEA fase
    bcc.b   loc_00FF8                                   ; 00FF0
    bset.b  #$3,$ec28.w                                 ; 00FF2
loc_00FF8:
    bclr.b  #$4,$ec29.w                                 ; 00FF8
    beq.b   loc_0100E                                   ; 00FFE
    cmpi.b  #$5,$ed4a.w                                 ; 01000 fase
    bcc.b   loc_0100E                                   ; 01006
    bset.b  #$3,$ec29.w                                 ; 01008
loc_0100E:
    lea.l   $c000.w,a6                                  ; 0100E objetos
    move.b  #$12,$b(a6)                                 ; 01012 paleta
    jsr     aloca_paleta.l                              ; 01018 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    move.b  #$1,$b(a6)                                  ; 0101E paleta
    jsr     aloca_paleta.l                              ; 01024 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    btst.b  #$0,$ec28.w                                 ; 0102A
    beq.b   loc_01038                                   ; 01030
    jsr     cria_jogador_1.l                            ; 01032
loc_01038:
    btst.b  #$0,$ec29.w                                 ; 01038
    beq.b   loc_01046                                   ; 0103E
    jsr     cria_jogador_2.l                            ; 01040
loc_01046:
    clr.b   $e038.w                                     ; 01046
    clr.b   $e0b8.w                                     ; 0104A
    btst.b  #$1,$ec28.w                                 ; 0104E
    beq.b   loc_0105C                                   ; 01054
    jsr     sub_025FC.l                                 ; 01056
loc_0105C:
    btst.b  #$1,$ec29.w                                 ; 0105C
    beq.b   loc_0106A                                   ; 01062
    jsr     sub_025E4.l                                 ; 01064
loc_0106A:
    jsr     sub_0B014.l                                 ; 0106A
    jsr     camera.l                                    ; 01070 Rolagem e trechos travados.
    jsr     aparicao_le_tabela.l                        ; 01076 Cria objetos cujo X de camera ja foi atingido.
    jsr     laco_dos_objetos.l                          ; 0107C 64 objetos de $80 bytes em $C000 e 16 de $40 em $E100.
    lea.l   $140000.l,a0                                ; 01082
    move.w  #$ff,$8(a0)                                 ; 01088
    move.w  #$ff,$a(a0)                                 ; 0108E
    move.w  #$100f,$c(a0)                               ; 01094
    jsr     ciclos_de_paleta.l                          ; 0109A Tres ciclos por fase, indice em $67E90.
    bsr.w   transicao_preenche                          ; 010A0 Cobre a tela com o tile 1 na camada de texto.
    bset.b  #$5,$ec18.w                                 ; 010A4 controle_de_video
    moveq   #$0,d0                                      ; 010AA
    jsr     espera_quadro.l                             ; 010AC Espera a interrupcao de quadro.
    btst.b  #$0,$ec26.w                                 ; 010B2
    bne.b   loc_010CE                                   ; 010B8
    lea.l   loc_02A30(pc),a0                            ; 010BA
    moveq   #$0,d0                                      ; 010BE
    move.b  $ed4a.w,d0                                  ; 010C0 fase
    move.b  (a0,d0.w),d0                                ; 010C4
    jsr     toca_som.l                                  ; 010C8 Poe o comando D0 na fila $EC40.
loc_010CE:
    bsr.w   transicao_abre                              ; 010CE Abre a janela retangular.
    jsr     sub_0C736.l                                 ; 010D2
    move.w  #$60,$eca6.w                                ; 010D8
    btst.b  #$0,$ec26.w                                 ; 010DE
    beq.b   loc_010FA                                   ; 010E4
    cmpi.b  #$2,$eccd.w                                 ; 010E6 numero_da_demo
    bcc.b   loc_010FA                                   ; 010EC
    jsr     sub_01F1A.l                                 ; 010EE
    jsr     sub_379D0.l                                 ; 010F4
loc_010FA:
    move.w  #$40,$ec9c.w                                ; 010FA
    moveq   #$0,d0                                      ; 01100
    move.w  d0,$ec2a.w                                  ; 01102 contador_de_quadros
    move.w  d0,$ec2c.w                                  ; 01106
    move.b  #$ff,$ecca.w                                ; 0110A
    clr.b   $eccb.w                                     ; 01110
    clr.b   $eccc.w                                     ; 01114
    clr.b   $ecc9.w                                     ; 01118 magia_pedida
    clr.w   $ec9a.w                                     ; 0111C
    bsr.w   sub_01C90                                   ; 01120
loc_01124:
    lea.l   $140000.l,a0                                ; 01124
    move.w  $ec2a.w,d0                                  ; 0112A contador_de_quadros
    ror.w   #$2,d0                                      ; 0112E
    andi.w  #$7,d0                                      ; 01130
    cmpi.w  #$5,d0                                      ; 01134
    bcs.b   loc_01140                                   ; 01138
    neg.w   d0                                          ; 0113A
    andi.w  #$3,d0                                      ; 0113C
loc_01140:
    addi.w  #$b,d0                                      ; 01140
    move.w  d0,d1                                       ; 01144
    lsl.w   #$8,d1                                      ; 01146
    move.w  d1,$8(a0)                                   ; 01148
    move.w  d1,$a(a0)                                   ; 0114C
    move.w  #$fff,$c(a0)                                ; 01150
    move.w  d0,$2c(a0)                                  ; 01156
    lea.l   $140050.l,a0                                ; 0115A
    lea.l   loc_02DCC(pc),a1                            ; 01160
    moveq   #$0,d0                                      ; 01164
    move.b  $e037.w,d0                                  ; 01166
    lsl.w   #$4,d0                                      ; 0116A
    adda.w  d0,a1                                       ; 0116C
    move.l  (a1)+,(a0)+                                 ; 0116E
    move.l  (a1)+,(a0)+                                 ; 01170
    move.l  (a1)+,(a0)+                                 ; 01172
    move.l  (a1)+,(a0)+                                 ; 01174
    lea.l   $140060.l,a0                                ; 01176
    lea.l   loc_02DCC(pc),a1                            ; 0117C
    moveq   #$0,d0                                      ; 01180
    move.b  $e0b7.w,d0                                  ; 01182
    lsl.w   #$4,d0                                      ; 01186
    adda.w  d0,a1                                       ; 01188
    move.l  (a1)+,(a0)+                                 ; 0118A
    move.l  (a1)+,(a0)+                                 ; 0118C
    move.l  (a1)+,(a0)+                                 ; 0118E
    move.l  (a1)+,(a0)+                                 ; 01190
    btst.b  #$6,$ec26.w                                 ; 01192
    bne.b   loc_011A4                                   ; 01198
    moveq   #-$1,d0                                     ; 0119A
    move.l  d0,(a0)+                                    ; 0119C
    move.l  d0,(a0)+                                    ; 0119E
    move.l  d0,(a0)+                                    ; 011A0
    move.l  d0,(a0)+                                    ; 011A2
loc_011A4:
    btst.b  #$0,$ec26.w                                 ; 011A4
    beq.b   loc_011BA                                   ; 011AA
    cmpi.b  #$2,$eccd.w                                 ; 011AC numero_da_demo
    bcc.b   loc_011BA                                   ; 011B2
    jsr     sub_3724E.l                                 ; 011B4
loc_011BA:
    bsr.w   sub_01B9C                                   ; 011BA
    cmpi.b  #$2,$ecc0.w                                 ; 011BE bonus_dos_gnomos
    bcs.b   loc_011D2                                   ; 011C4
    dc.w    $0C38,$FFFF,$ECC0                           ; 011C6 cmpi.b #$ff, $ecc0.w  bonus_dos_gnomos
    beq.b   loc_011D2                                   ; 011CC
    addq.b  #$1,$ecc0.w                                 ; 011CE bonus_dos_gnomos
loc_011D2:
    bsr.w   sub_01CCC                                   ; 011D2
    tst.b   $eccc.w                                     ; 011D6
    bne.b   loc_011E2                                   ; 011DA
    jsr     sub_0C736.l                                 ; 011DC
loc_011E2:
    tst.b   $ecc0.w                                     ; 011E2 bonus_dos_gnomos
    beq.b   loc_011F2                                   ; 011E6
    move.w  #$60,$eca6.w                                ; 011E8
    bra.w   loc_01222                                   ; 011EE
loc_011F2:
    btst.b  #$7,$ec1b.w                                 ; 011F2
    bne.b   loc_01210                                   ; 011F8
    lea.l   $110272.l,a0                                ; 011FA
    move.w  $eca6.w,d0                                  ; 01200
    bsr.w   sub_01B7C                                   ; 01204
    lea.l   loc_02A56(pc),a0                            ; 01208
    bsr.w   imprime_texto                               ; 0120C Texto: offset.w, atributo.w, caracteres; 0 = nova linha, $FF = fim.
loc_01210:
    tst.w   $eca6.w                                     ; 01210
    bne.b   loc_01222                                   ; 01214
    jsr     aparicao_reforco.l                          ; 01216 Dois esqueletos nos lados da tela.
    move.w  #$60,$eca6.w                                ; 0121C
loc_01222:
    btst.b  #$0,$ec26.w                                 ; 01222
    beq.b   loc_01242                                   ; 01228
    jsr     sub_03F04.l                                 ; 0122A
    bsr.w   sub_01E7C                                   ; 01230
    cmpi.b  #$2,$eccd.w                                 ; 01234 numero_da_demo
    bcs.b   loc_01242                                   ; 0123A
    jsr     sub_0480A.l                                 ; 0123C
loc_01242:
    jsr     camera.l                                    ; 01242 Rolagem e trechos travados.
    btst.b  #$5,$ec26.w                                 ; 01248
    beq.b   loc_01278                                   ; 0124E
    cmpi.b  #$4,$ed4a.w                                 ; 01250 fase
    bcs.w   fim_de_fase                                 ; 01256
    tst.b   $ecca.w                                     ; 0125A
    beq.w   fim_de_fase                                 ; 0125E
    cmpi.b  #$10,$ecca.w                                ; 01262
    bcc.b   loc_01278                                   ; 01268
    move.b  #$10,$ecca.w                                ; 0126A
    moveq   #-$37,d0                                    ; 01270
    jsr     toca_som.l                                  ; 01272 Poe o comando D0 na fila $EC40.
loc_01278:
    tst.w   $ed5a.w                                     ; 01278 inimigos_vivos
    bpl.b   loc_01282                                   ; 0127C
    clr.w   $ed5a.w                                     ; 0127E inimigos_vivos
loc_01282:
    jsr     cria_aviso_go.l                             ; 01282
    jsr     aparicao_le_tabela.l                        ; 01288 Cria objetos cujo X de camera ja foi atingido.
    jsr     laco_dos_objetos.l                          ; 0128E 64 objetos de $80 bytes em $C000 e 16 de $40 em $E100.
    moveq   #$0,d0                                      ; 01294
    tst.b   $ec9f.w                                     ; 01296 magia_em_curso
    beq.b   loc_012A2                                   ; 0129A
    move.w  $eca2.w,d0                                  ; 0129C
    addq.w  #$1,d0                                      ; 012A0
loc_012A2:
    move.w  d0,$eca2.w                                  ; 012A2
    btst.b  #$0,$ec26.w                                 ; 012A6
    bne.w   loc_016AC                                   ; 012AC
    cmpi.w  #$900,$e02e.w                               ; 012B0
    bcc.b   loc_012D0                                   ; 012B6
    move.b  $e01e.w,d0                                  ; 012B8
    andi.w  #$7,d0                                      ; 012BC
    beq.b   loc_012D0                                   ; 012C0
    move.b  $ec29.w,d0                                  ; 012C2
    andi.b  #$6,d0                                      ; 012C6
    bne.b   loc_012D0                                   ; 012CA
    clr.w   $e02e.w                                     ; 012CC
loc_012D0:
    cmpi.w  #$900,$e0ae.w                               ; 012D0
    bcc.b   loc_012F0                                   ; 012D6
    move.b  $e09e.w,d0                                  ; 012D8
    andi.w  #$7,d0                                      ; 012DC
    beq.b   loc_012F0                                   ; 012E0
    move.b  $ec28.w,d0                                  ; 012E2
    andi.b  #$6,d0                                      ; 012E6
    bne.b   loc_012F0                                   ; 012EA
    clr.w   $e0ae.w                                     ; 012EC
loc_012F0:
    bclr.b  #$5,$ec28.w                                 ; 012F0
    beq.b   loc_01334                                   ; 012F6
    subq.b  #$1,$e018.w                                 ; 012F8 frascos_p1
    bne.b   loc_0132E                                   ; 012FC
    btst.b  #$0,$ec26.w                                 ; 012FE
    bne.b   loc_01318                                   ; 01304
    lea.l   $e000.w,a4                                  ; 01306 jogador1
    jsr     sub_06A58.l                                 ; 0130A
    move.b  #$0,$c43035.l                               ; 01310
loc_01318:
    bclr.b  #$0,$ec28.w                                 ; 01318
    cmpi.b  #$5,$ed4a.w                                 ; 0131E fase
    bcc.b   loc_01334                                   ; 01324
    bset.b  #$3,$ec28.w                                 ; 01326
    bra.b   loc_01334                                   ; 0132C
loc_0132E:
    jsr     cria_jogador_1.l                            ; 0132E
loc_01334:
    bclr.b  #$5,$ec29.w                                 ; 01334
    beq.b   loc_01378                                   ; 0133A
    subq.b  #$1,$e098.w                                 ; 0133C frascos_p2
    bne.b   loc_01372                                   ; 01340
    btst.b  #$0,$ec26.w                                 ; 01342
    bne.b   loc_0135C                                   ; 01348
    lea.l   $e080.w,a4                                  ; 0134A jogador2
    jsr     sub_06A58.l                                 ; 0134E
    move.b  #$2,$c43035.l                               ; 01354
loc_0135C:
    bclr.b  #$0,$ec29.w                                 ; 0135C
    cmpi.b  #$5,$ed4a.w                                 ; 01362 fase
    bcc.b   loc_01378                                   ; 01368
    bset.b  #$3,$ec29.w                                 ; 0136A
    bra.b   loc_01378                                   ; 01370
loc_01372:
    jsr     cria_jogador_2.l                            ; 01372
loc_01378:
    move.b  $ec28.w,d0                                  ; 01378
    andi.b  #$1f,d0                                     ; 0137C
    bne.b   loc_0138E                                   ; 01380
    move.b  $ec29.w,d0                                  ; 01382
    andi.b  #$1f,d0                                     ; 01386
    beq.w   tela_game_over                              ; 0138A
loc_0138E:
    bclr.b  #$3,$ec28.w                                 ; 0138E
    beq.b   loc_013AE                                   ; 01394
    bset.b  #$4,$ec28.w                                 ; 01396
    lea.l   $110cb6.l,a1                                ; 0139C
    moveq   #$c,d0                                      ; 013A2
    moveq   #$0,d1                                      ; 013A4
    bsr.b   sub_013F6                                   ; 013A6
    move.w  #$978,$e02e.w                               ; 013A8
loc_013AE:
    btst.b  #$4,$ec28.w                                 ; 013AE
    beq.w   loc_0146E                                   ; 013B4
    lea.l   loc_02C0D(pc),a0                            ; 013B8
    moveq   #$0,d0                                      ; 013BC
    tst.b   $ec1a.w                                     ; 013BE
    beq.b   loc_013D2                                   ; 013C2
    moveq   #$1,d0                                      ; 013C4
    tst.b   $ec00.w                                     ; 013C6
    bne.b   loc_013D2                                   ; 013CA
    lea.l   loc_02B9A(pc),a0                            ; 013CC
    bra.b   loc_01402                                   ; 013D0
loc_013D2:
    btst.b  #$4,$ec96.w                                 ; 013D2
    bne.b   loc_01402                                   ; 013D8
    sub.b   d0,$ec00.w                                  ; 013DA
    bsr.w   sub_00F0C                                   ; 013DE
    tst.b   $e030.w                                     ; 013E2 nivel_da_magia
    bne.b   loc_013EE                                   ; 013E6
    move.b  #$1,$e030.w                                 ; 013E8 nivel_da_magia
loc_013EE:
    jsr     cria_jogador_1.l                            ; 013EE
    bra.b   loc_0146E                                   ; 013F4

sub_013F6:
    move.w  d1,$80(a1)                                  ; 013F6
    move.w  d1,(a1)+                                    ; 013FA
    dbra    d0,sub_013F6                                ; 013FC
    rts                                                 ; 01400
loc_01402:
    lea.l   $110cb7.l,a1                                ; 01402
    moveq   #$c,d0                                      ; 01408
    btst.b  #$0,$ec20.w                                 ; 0140A
    beq.b   loc_0141A                                   ; 01410
    jsr     sub_03EB0.l                                 ; 01412
    bra.b   loc_01420                                   ; 01418
loc_0141A:
    jsr     sub_03EBA.l                                 ; 0141A
loc_01420:
    subq.b  #$1,$e02f.w                                 ; 01420
    bcc.b   loc_01450                                   ; 01424
    move.b  #$78,$e02f.w                                ; 01426
    subq.b  #$1,$e02e.w                                 ; 0142C
    bcc.b   loc_01450                                   ; 01430
    bclr.b  #$4,$ec28.w                                 ; 01432
    move.b  #$f0,$e02e.w                                ; 01438
    clr.b   $e030.w                                     ; 0143E nivel_da_magia
    lea.l   $110cb6.l,a1                                ; 01442
    moveq   #$f,d0                                      ; 01448
    moveq   #$0,d1                                      ; 0144A
    bsr.b   sub_013F6                                   ; 0144C
    bra.b   loc_0146E                                   ; 0144E
loc_01450:
    lea.l   loc_02C34(pc),a0                            ; 01450
    lea.l   $110d39.l,a1                                ; 01454
    addq.l  #$2,a1                                      ; 0145A
    moveq   #$9,d0                                      ; 0145C
    jsr     sub_03EB0.l                                 ; 0145E
    move.b  $e02e.w,d0                                  ; 01464
    addi.b  #$30,d0                                     ; 01468
    move.b  d0,(a1)                                     ; 0146C
loc_0146E:
    cmpi.b  #$5,$ed4a.w                                 ; 0146E fase
    bcc.w   loc_016AC                                   ; 01474
    btst.b  #$6,$ec26.w                                 ; 01478
    bne.w   loc_016AC                                   ; 0147E
    tst.b   $eccc.w                                     ; 01482
    beq.b   loc_01492                                   ; 01486
    jsr     sub_03980.l                                 ; 01488
    bra.w   loc_016AC                                   ; 0148E
loc_01492:
    bclr.b  #$3,$ec29.w                                 ; 01492
    beq.b   loc_014B4                                   ; 01498
    bset.b  #$4,$ec29.w                                 ; 0149A
    lea.l   $110ce0.l,a1                                ; 014A0
    moveq   #$c,d0                                      ; 014A6
    moveq   #$0,d1                                      ; 014A8
    bsr.w   sub_013F6                                   ; 014AA
    move.w  #$978,$e0ae.w                               ; 014AE
loc_014B4:
    btst.b  #$4,$ec29.w                                 ; 014B4
    beq.w   loc_01568                                   ; 014BA
    lea.l   loc_02C1A(pc),a0                            ; 014BE
    moveq   #$0,d0                                      ; 014C2
    tst.b   $ec1a.w                                     ; 014C4
    beq.b   loc_014D8                                   ; 014C8
    moveq   #$1,d0                                      ; 014CA
    tst.b   $ec00.w                                     ; 014CC
    bne.b   loc_014D8                                   ; 014D0
    lea.l   loc_02B9C(pc),a0                            ; 014D2
    bra.b   loc_014FC                                   ; 014D6
loc_014D8:
    btst.b  #$5,$ec96.w                                 ; 014D8
    bne.b   loc_014FC                                   ; 014DE
    sub.b   d0,$ec00.w                                  ; 014E0
    bsr.w   sub_00ED4                                   ; 014E4
    tst.b   $e0b0.w                                     ; 014E8
    bne.b   loc_014F4                                   ; 014EC
    move.b  #$1,$e0b0.w                                 ; 014EE
loc_014F4:
    jsr     cria_jogador_2.l                            ; 014F4
    bra.b   loc_01568                                   ; 014FA
loc_014FC:
    lea.l   $110ce1.l,a1                                ; 014FC
    moveq   #$c,d0                                      ; 01502
    btst.b  #$0,$ec20.w                                 ; 01504
    beq.b   loc_01514                                   ; 0150A
    jsr     sub_03EB0.l                                 ; 0150C
    bra.b   loc_0151A                                   ; 01512
loc_01514:
    jsr     sub_03EBA.l                                 ; 01514
loc_0151A:
    subq.b  #$1,$e0af.w                                 ; 0151A
    bcc.b   loc_0154C                                   ; 0151E
    move.b  #$78,$e0af.w                                ; 01520
    subq.b  #$1,$e0ae.w                                 ; 01526
    bcc.b   loc_0154C                                   ; 0152A
    bclr.b  #$4,$ec29.w                                 ; 0152C
    move.b  #$f0,$e0ae.w                                ; 01532
    clr.b   $e0b0.w                                     ; 01538
    lea.l   $110cda.l,a1                                ; 0153C
    moveq   #$f,d0                                      ; 01542
    moveq   #$0,d1                                      ; 01544
    bsr.w   sub_013F6                                   ; 01546
    bra.b   loc_01568                                   ; 0154A
loc_0154C:
    lea.l   loc_02C34(pc),a0                            ; 0154C
    lea.l   $110d61.l,a1                                ; 01550
    moveq   #$9,d0                                      ; 01556
    jsr     sub_03EB0.l                                 ; 01558
    move.b  $e0ae.w,d0                                  ; 0155E
    addi.b  #$30,d0                                     ; 01562
    move.b  d0,(a1)                                     ; 01566
loc_01568:
    move.b  $ec28.w,d0                                  ; 01568
    andi.b  #$1f,d0                                     ; 0156C
    bne.w   loc_0160A                                   ; 01570
    lea.l   loc_02B9A(pc),a0                            ; 01574
    bsr.w   sub_00EB8                                   ; 01578
    bcs.b   loc_015DE                                   ; 0157C
    lea.l   loc_02C0D(pc),a0                            ; 0157E
    btst.b  #$4,$ec96.w                                 ; 01582
    bne.b   loc_015DE                                   ; 01588
    move.b  d1,$ec00.w                                  ; 0158A
    bsr.w   sub_00F0C                                   ; 0158E
    jsr     sub_04CE2.l                                 ; 01592
    move.b  #$2,$ec28.w                                 ; 01598
    move.b  #$1,$e030.w                                 ; 0159E nivel_da_magia
    moveq   #$0,d0                                      ; 015A4
    move.l  d0,$e03a.w                                  ; 015A6
    move.l  d0,$e03e.w                                  ; 015AA script_0E03E
    move.w  d0,$e042.w                                  ; 015AE
    move.l  d0,$e044.w                                  ; 015B2
    move.l  d0,$e048.w                                  ; 015B6
    move.l  d0,$e04c.w                                  ; 015BA
    jsr     sub_025FC.l                                 ; 015BE
    move.w  #$41,d0                                     ; 015C4
    jsr     toca_som.l                                  ; 015C8 Poe o comando D0 na fila $EC40.
    btst.b  #$4,$ec29.w                                 ; 015CE
    beq.b   loc_0160A                                   ; 015D4
    move.w  #$978,$e0ae.w                               ; 015D6
    bra.b   loc_0160A                                   ; 015DC
loc_015DE:
    tst.b   $e02e.w                                     ; 015DE
    beq.b   loc_015EC                                   ; 015E2
    subq.b  #$1,$e02e.w                                 ; 015E4
    lea.l   loc_02BEF(pc),a0                            ; 015E8
loc_015EC:
    lea.l   $110cb7.l,a1                                ; 015EC
    moveq   #$c,d0                                      ; 015F2
    btst.b  #$0,$ec20.w                                 ; 015F4
    beq.b   loc_01604                                   ; 015FA
    jsr     sub_03EB0.l                                 ; 015FC
    bra.b   loc_0160A                                   ; 01602
loc_01604:
    jsr     sub_03EBA.l                                 ; 01604
loc_0160A:
    move.b  $ec29.w,d0                                  ; 0160A
    andi.b  #$1f,d0                                     ; 0160E
    bne.w   loc_016AC                                   ; 01612
    lea.l   loc_02B9C(pc),a0                            ; 01616
    bsr.w   sub_00EB8                                   ; 0161A
    bcs.b   loc_01680                                   ; 0161E
    lea.l   loc_02C1A(pc),a0                            ; 01620
    btst.b  #$5,$ec96.w                                 ; 01624
    bne.b   loc_01680                                   ; 0162A
    move.b  d1,$ec00.w                                  ; 0162C
    bsr.w   sub_00ED4                                   ; 01630
    jsr     sub_04CF6.l                                 ; 01634
    move.b  #$2,$ec29.w                                 ; 0163A
    move.b  #$1,$e0b0.w                                 ; 01640
    moveq   #$0,d0                                      ; 01646
    move.l  d0,$e0ba.w                                  ; 01648
    move.l  d0,$e0be.w                                  ; 0164C
    move.w  d0,$e0c2.w                                  ; 01650
    move.l  d0,$e044.w                                  ; 01654
    move.l  d0,$e048.w                                  ; 01658
    move.l  d0,$e04c.w                                  ; 0165C
    jsr     sub_025E4.l                                 ; 01660
    move.w  #$41,d0                                     ; 01666
    jsr     toca_som.l                                  ; 0166A Poe o comando D0 na fila $EC40.
    btst.b  #$4,$ec28.w                                 ; 01670
    beq.b   loc_016AC                                   ; 01676
    move.w  #$978,$e02e.w                               ; 01678
    bra.b   loc_016AC                                   ; 0167E
loc_01680:
    tst.b   $e0ae.w                                     ; 01680
    beq.b   loc_0168E                                   ; 01684
    subq.b  #$1,$e0ae.w                                 ; 01686
    lea.l   loc_02BF3(pc),a0                            ; 0168A
loc_0168E:
    lea.l   $110ce1.l,a1                                ; 0168E
    moveq   #$c,d0                                      ; 01694
    btst.b  #$0,$ec20.w                                 ; 01696
    beq.b   loc_016A6                                   ; 0169C
    jsr     sub_03EB0.l                                 ; 0169E
    bra.b   loc_016AC                                   ; 016A4
loc_016A6:
    jsr     sub_03EBA.l                                 ; 016A6
loc_016AC:
    btst.b  #$7,$ec1b.w                                 ; 016AC
    bne.w   loc_017AE                                   ; 016B2
    jsr     sub_0A7F4.l                                 ; 016B6
    lea.l   $110364.l,a0                                ; 016BC
    move.w  $ed5a.w,d0                                  ; 016C2 inimigos_vivos
    bsr.w   sub_01B7C                                   ; 016C6
    lea.l   $110464.l,a0                                ; 016CA
    move.w  $c02c.w,d0                                  ; 016D0
    bsr.w   sub_01B7C                                   ; 016D4
    lea.l   $110564.l,a0                                ; 016D8
    move.w  $c030.w,d0                                  ; 016DE
    bsr.w   sub_01B7C                                   ; 016E2
    lea.l   $110664.l,a0                                ; 016E6
    move.w  $c034.w,d0                                  ; 016EC
    bsr.w   sub_01B7C                                   ; 016F0
    lea.l   $110470.l,a0                                ; 016F4
    move.w  $ed32.w,d0                                  ; 016FA camera_x
    addi.w  #$a0,d0                                     ; 016FE
    bsr.w   sub_01B7C                                   ; 01702
    lea.l   $110570.l,a0                                ; 01706
    move.w  $ed36.w,d0                                  ; 0170C
    bsr.w   sub_01B7C                                   ; 01710
    lea.l   $110670.l,a0                                ; 01714
    move.w  $ed4c.w,d0                                  ; 0171A
    bsr.w   sub_01B7C                                   ; 0171E
    lea.l   $110238.l,a0                                ; 01722
    move.w  $e03a.w,d0                                  ; 01728
    bsr.w   sub_01B7C                                   ; 0172C
    lea.l   $110338.l,a0                                ; 01730
    move.w  $e03c.w,d0                                  ; 01736
    bsr.w   sub_01B7C                                   ; 0173A
    lea.l   $110438.l,a0                                ; 0173E
    move.w  $e03e.w,d0                                  ; 01744
    bsr.w   sub_01B7C                                   ; 01748
    lea.l   $110538.l,a0                                ; 0174C
    move.w  $e040.w,d0                                  ; 01752
    bsr.w   sub_01B7C                                   ; 01756
    lea.l   $110638.l,a0                                ; 0175A
    move.w  $e042.w,d0                                  ; 01760
    bsr.w   sub_01B7C                                   ; 01764
    lea.l   $110244.l,a0                                ; 01768
    move.w  $e0ba.w,d0                                  ; 0176E
    bsr.w   sub_01B7C                                   ; 01772
    lea.l   $110344.l,a0                                ; 01776
    move.w  $e0bc.w,d0                                  ; 0177C
    bsr.w   sub_01B7C                                   ; 01780
    lea.l   $110444.l,a0                                ; 01784
    move.w  $e0be.w,d0                                  ; 0178A
    bsr.w   sub_01B7C                                   ; 0178E
    lea.l   $110544.l,a0                                ; 01792
    move.w  $e0c0.w,d0                                  ; 01798
    bsr.w   sub_01B7C                                   ; 0179C
    lea.l   $110644.l,a0                                ; 017A0
    move.w  $e0c2.w,d0                                  ; 017A6
    bsr.w   sub_01B7C                                   ; 017AA
loc_017AE:
    jsr     ciclos_de_paleta.l                          ; 017AE Tres ciclos por fase, indice em $67E90.
    jsr     sub_03EC4.l                                 ; 017B4
    bsr.w   sub_01A8E                                   ; 017BA
    moveq   #$0,d0                                      ; 017BE
    jsr     espera_quadro.l                             ; 017C0 Espera a interrupcao de quadro.
    btst.b  #$0,$ec26.w                                 ; 017C6
    beq.w   loc_01124                                   ; 017CC
    moveq   #$0,d0                                      ; 017D0
    move.b  $eccd.w,d0                                  ; 017D2 numero_da_demo
    subq.b  #$2,d0                                      ; 017D6
    bcs.b   loc_017F0                                   ; 017D8
    lea.l   loc_028FC(pc),a0                            ; 017DA
    add.w   d0,d0                                       ; 017DE
    move.w  (a0,d0.w),d0                                ; 017E0
    cmp.w   $ec2a.w,d0                                  ; 017E4 contador_de_quadros
    bcc.w   loc_01124                                   ; 017E8
    bra.w   sub_00650                                   ; 017EC
loc_017F0:
    cmpi.w  #$708,$ec2a.w                               ; 017F0 contador_de_quadros
    bcs.w   loc_01124                                   ; 017F6
    clr.b   $eca4.w                                     ; 017FA
    bsr.w   transicao_fecha                             ; 017FE Fecha a janela retangular.
    bra.w   sub_00650                                   ; 01802
