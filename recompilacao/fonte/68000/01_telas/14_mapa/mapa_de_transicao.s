* Golden Axe (Sega System 16B): Mapa entre fases: pena, tracado e narracao letra a letra
* $0710A a $077B7

* Mapa entre fases.
tela_mapa:
    bclr.b  #$5,$ec18.w                                 ; 0710A controle_de_video
    moveq   #$0,d0                                      ; 07110
    jsr     espera_quadro.l                             ; 07112 Espera a interrupcao de quadro.
    jsr     sub_0399E.l                                 ; 07118
    jsr     sub_039B2.l                                 ; 0711E
    jsr     sub_03C64.l                                 ; 07124
    jsr     sub_03F48.l                                 ; 0712A
    jsr     sub_039E4.l                                 ; 07130
    jsr     sub_03A0A.l                                 ; 07136
    jsr     sub_01C4C.l                                 ; 0713C
    lea.l   $140000.l,a0                                ; 07142
    move.w  #$da9,d0                                    ; 07148
    move.w  #$7965,d1                                   ; 0714C
    move.w  d0,$2(a0)                                   ; 07150
    move.w  d0,$12(a0)                                  ; 07154
    move.w  d0,$52(a0)                                  ; 07158
    move.w  d1,$4(a0)                                   ; 0715C
    move.w  d1,$14(a0)                                  ; 07160
    move.w  d1,$54(a0)                                  ; 07164
    moveq   #$0,d0                                      ; 07168
    move.l  d0,$ec2a.w                                  ; 0716A contador_de_quadros
    move.w  d0,$ed48.w                                  ; 0716E
    move.w  #$1000,$ed32.w                              ; 07172 camera_x
    move.w  #$1200,$ed36.w                              ; 07178
    jsr     sub_03D3A.l                                 ; 0717E
    bsr.w   sub_073A0                                   ; 07184
    lea.l   $c000.w,a6                                  ; 07188 objetos
    move.w  #$8000,$0.w(a6)                             ; 0718C flags
    lea.l   pena_do_mapa(pc),a0                         ; 07192 pena_do_mapa
    move.l  a0,$2(a6)                                   ; 07196 manipulador
    move.b  #$2,$9(a6)                                  ; 0719A ordem_de_desenho
    move.w  #$412,$6(a6)                                ; 071A0 quadro
    move.b  #$80,$b(a6)                                 ; 071A6 paleta
    move.w  #$110d,$10(a6)                              ; 071AC x
    move.w  #$1000,$14(a6)                              ; 071B2 z
    move.w  #$11f8,$18(a6)                              ; 071B8 y
    jsr     aloca_paleta.l                              ; 071BE Procura ou carrega a paleta +$0B numa das linhas do hardware.
    jsr     laco_dos_objetos.l                          ; 071C4 64 objetos de $80 bytes em $C000 e 16 de $40 em $E100.
    bset.b  #$5,$ec18.w                                 ; 071CA controle_de_video
    moveq   #$0,d0                                      ; 071D0
    jsr     espera_quadro.l                             ; 071D2 Espera a interrupcao de quadro.
    cmpi.b  #$4,$ed4a.w                                 ; 071D8 fase
    beq.b   loc_071E8                                   ; 071DE
    moveq   #-$39,d0                                    ; 071E0
    jsr     toca_som.l                                  ; 071E2 Poe o comando D0 na fila $EC40.
loc_071E8:
    jsr     transicao_abre.l                            ; 071E8 Abre a janela retangular.
    movea.l $c030.w,a0                                  ; 071EE
    lea.l   $100128.l,a1                                ; 071F2
    lea.l   (a1),a2                                     ; 071F8
loc_071FA:
    movem.l a0-a2,-(a7)                                 ; 071FA
    jsr     laco_dos_objetos.l                          ; 071FE 64 objetos de $80 bytes em $C000 e 16 de $40 em $E100.
    movem.l (a7)+,a0-a2                                 ; 07204
    move.w  #$0,d0                                      ; 07208
    jsr     espera_quadro.l                             ; 0720C Espera a interrupcao de quadro.
    addq.b  #$1,$ec2d.w                                 ; 07212
    cmpi.b  #$3,$ec2d.w                                 ; 07216
    bne.w   loc_0724C                                   ; 0721C
    clr.b   $ec2d.w                                     ; 07220
loc_07224:
    move.b  (a0)+,d0                                    ; 07224
    bmi.b   loc_07244                                   ; 07226
    beq.b   loc_0723C                                   ; 07228
    andi.w  #$ff,d0                                     ; 0722A
    cmpi.w  #$7d,d0                                     ; 0722E
    bcs.b   loc_07238                                   ; 07232
    addi.w  #$100,d0                                    ; 07234
loc_07238:
    move.w  d0,(a1)+                                    ; 07238
    bra.b   loc_0724C                                   ; 0723A
loc_0723C:
    lea.l   $80(a2),a1                                  ; 0723C
    lea.l   (a1),a2                                     ; 07240
    bra.b   loc_07224                                   ; 07242
loc_07244:
    subq.l  #$1,a0                                      ; 07244
    move.b  #$ff,$ec2c.w                                ; 07246
loc_0724C:
    bsr.w   sub_073F8                                   ; 0724C
    bne.b   loc_07264                                   ; 07250
    tst.b   $ec2c.w                                     ; 07252
    beq.b   loc_071FA                                   ; 07256
    addq.w  #$1,$ec2a.w                                 ; 07258 contador_de_quadros
    cmpi.w  #$12c,$ec2a.w                               ; 0725C contador_de_quadros
    bcs.b   loc_071FA                                   ; 07262
loc_07264:
    jmp     transicao_fecha.l                           ; 07264

* Objeto da pena; estados na tabela $7448.
pena_do_mapa:
    lea.l   tabela_07448(pc),a0                         ; 0726A tabela_07448
    moveq   #$0,d0                                      ; 0726E
    move.b  $22(a6),d0                                  ; 07270 estado
    add.w   d0,d0                                       ; 07274
    add.w   d0,d0                                       ; 07276
    movea.l (a0,d0.w),a0                                ; 07278
    jmp     (a0)                                        ; 0727C

sub_0727E:
    move.w  #$0,d0                                      ; 0727E
    move.w  #$160,d1                                    ; 07282
    move.w  #$0,$58(a6)                                 ; 07286 colisao
    bra.b   loc_072AA                                   ; 0728C

sub_0728E:
    movea.l $28(a6),a0                                  ; 0728E script
    movea.w a6,a4                                       ; 07292
    moveq   #$0,d1                                      ; 07294
    move.b  (a0),d1                                     ; 07296
    addq.b  #$3,d1                                      ; 07298
    lsl.w   #$3,d1                                      ; 0729A
    moveq   #$0,d0                                      ; 0729C
    move.b  $1(a0),d0                                   ; 0729E
    lsl.w   #$3,d0                                      ; 072A2
    move.w  #$80,$58(a6)                                ; 072A4 colisao
loc_072AA:
    move.w  $10(a6),d2                                  ; 072AA x
    move.w  $14(a6),d3                                  ; 072AE z
    move.w  $18(a6),d4                                  ; 072B2 y
    jsr     sub_0799A.l                                 ; 072B6
    move.w  $64(a6),d2                                  ; 072BC espera
    sub.w   $2c(a6),d2                                  ; 072C0 x_base
    asl.w   #$3,d2                                      ; 072C4
    move.w  d2,$40(a6)                                  ; 072C6 vel_x
    addq.b  #$1,$22(a6)                                 ; 072CA estado
    bra.w   sub_0739A                                   ; 072CE

sub_072D2:
    move.w  #$4,d0                                      ; 072D2
    move.w  #$4,d2                                      ; 072D6
    move.w  #$80,d3                                     ; 072DA
    move.w  $68(a6),d4                                  ; 072DE caixa

sub_072E2:
    move.w  #$4,d0                                      ; 072E2
    move.w  #$ff84,d2                                   ; 072E6
    move.w  #$0,d3                                      ; 072EA
    move.w  $6e(a6),d4                                  ; 072EE
    jsr     sub_0796C.l                                 ; 072F2
    bge.w   sub_0739A                                   ; 072F8
    addq.b  #$1,$22(a6)                                 ; 072FC estado
    bra.w   sub_0739A                                   ; 07300

sub_07304:
    tst.b   $23(a6)                                     ; 07304 passo_do_script
    bne.b   loc_0735A                                   ; 07308
    movea.l $28(a6),a0                                  ; 0730A script
    tst.w   (a0)                                        ; 0730E
    bpl.b   loc_0731A                                   ; 07310
    addq.b  #$1,$22(a6)                                 ; 07312 estado
    bra.w   sub_0739A                                   ; 07316
loc_0731A:
    lea.l   $100004.l,a1                                ; 0731A
    moveq   #$0,d0                                      ; 07320
    move.b  (a0)+,d0                                    ; 07322
    add.w   d0,d0                                       ; 07324
    adda.w  d0,a1                                       ; 07326
    lsl.w   #$2,d0                                      ; 07328
    addi.w  #$1027,d0                                   ; 0732A
    move.w  d0,$2c(a6)                                  ; 0732E x_base
    moveq   #$0,d1                                      ; 07332
    move.b  (a0)+,d1                                    ; 07334
    lsl.w   #$7,d1                                      ; 07336
    adda.w  d1,a1                                       ; 07338
    lsr.w   #$4,d1                                      ; 0733A
    addi.w  #$1200,d1                                   ; 0733C
    move.w  d1,$34(a6)                                  ; 07340 y_base
    move.l  a0,$28(a6)                                  ; 07344 script
    move.l  a1,$38(a6)                                  ; 07348 registro_de_ia
    adda.w  #$1000,a1                                   ; 0734C
    move.l  a1,$3c(a6)                                  ; 07350
    move.b  #$ff,$23(a6)                                ; 07354 passo_do_script
loc_0735A:
    jsr     aleatorio.l                                 ; 0735A Gerador pseudoaleatorio.
    move.w  d0,d1                                       ; 07360
    andi.w  #$3,d0                                      ; 07362
    add.w   $2c(a6),d0                                  ; 07366 x_base
    move.w  d0,$10(a6)                                  ; 0736A x
    rol.w   #$8,d1                                      ; 0736E
    andi.w  #$7,d1                                      ; 07370
    add.w   $34(a6),d1                                  ; 07374 y_base
    move.w  d1,$18(a6)                                  ; 07378 y
    addq.b  #$1,$24(a6)                                 ; 0737C duracao_do_passo
    cmpi.b  #$4,$24(a6)                                 ; 07380 duracao_do_passo
    bcs.b   sub_0739A                                   ; 07386
    clr.b   $23(a6)                                     ; 07388 passo_do_script
    clr.b   $24(a6)                                     ; 0738C duracao_do_passo
    movea.l $38(a6),a0                                  ; 07390 registro_de_ia
    movea.l $3c(a6),a1                                  ; 07394
    move.w  (a1),(a0)                                   ; 07398

sub_0739A:
    jmp     desenha_base_centro.l                       ; 0739A

sub_073A0:
    lea.l   loc_71CDE.l,a0                              ; 073A0
    lea.l   $106004.l,a1                                ; 073A6
    bsr.w   sub_073E4                                   ; 073AC
    lea.l   loc_718EE.l,a0                              ; 073B0
    lea.l   $101004.l,a1                                ; 073B6
    bsr.w   sub_073E4                                   ; 073BC
    lea.l   loc_07460(pc),a0                            ; 073C0
    lea.l   $100004.l,a1                                ; 073C4
    moveq   #$0,d0                                      ; 073CA
    move.b  $ed4a.w,d0                                  ; 073CC fase
    add.w   d0,d0                                       ; 073D0
    add.w   d0,d0                                       ; 073D2
    adda.w  d0,a0                                       ; 073D4
    add.w   d0,d0                                       ; 073D6
    adda.w  d0,a0                                       ; 073D8
    move.l  (a0)+,$c028.w                               ; 073DA
    move.l  (a0)+,$c030.w                               ; 073DE
    movea.l (a0)+,a0                                    ; 073E2

sub_073E4:
    moveq   #$1b,d7                                     ; 073E4
loc_073E6:
    moveq   #$8,d6                                      ; 073E6
loc_073E8:
    move.l  (a0)+,(a1)+                                 ; 073E8
    dbra    d6,loc_073E8                                ; 073EA
    lea.l   $5c(a1),a1                                  ; 073EE
    dbra    d7,loc_073E6                                ; 073F2
    rts                                                 ; 073F6

sub_073F8:
    btst.b  #$0,$ec28.w                                 ; 073F8
    beq.b   loc_0740E                                   ; 073FE
    move.b  $c41003.l,d0                                ; 07400
    not.b   d0                                          ; 07406
    andi.b  #$7,d0                                      ; 07408
    bne.b   loc_07422                                   ; 0740C
loc_0740E:
    btst.b  #$0,$ec29.w                                 ; 0740E
    beq.b   loc_07422                                   ; 07414
    move.b  $c41007.l,d0                                ; 07416
    not.b   d0                                          ; 0741C
    andi.b  #$7,d0                                      ; 0741E
loc_07422:
    rts                                                 ; 07422
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 07424
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 07434
    dc.w    $4E71,$4E71                                 ; 07444
tabela_07448:
    dc.l    sub_0728E
    dc.l    sub_072D2
    dc.l    sub_07304
    dc.l    sub_0727E
    dc.l    sub_072E2
    dc.l    sub_0739A
loc_07460:
    dc.w    $0000,$76C0,$0000,$749C,$0007,$053E,$0000,$76D0; 07460
    dc.w    $0000,$750D,$0007,$092E,$0000,$771E,$0000,$757C; 07470
    dc.w    $0007,$0D1E,$0000,$7730,$0000,$761C,$0007,$110E; 07480
    dc.w    $0000,$7788,$0000,$76A8,$0007,$14FE         ; 07490

sub_0749C:
    movea.l a7,a0                                       ; 0749C
    subq.w  #$2,(a2)                                    ; 0749E
    movea.l (a3),a0                                     ; 074A0
    subq.w  #$3,a7                                      ; 074A2
    addq.w  #$1,a6                                      ; 074A4
    movea.l d5,a0                                       ; 074A6
    trap    #$5                                         ; 074A8
    dc.w    $4D59,$2020,$0000,$4445,$4154,$483D         ; 074AA
    dc.b    'ADDER IS IN  '                             ; 074B6
    dc.b    $00                                         ; 074C3
    dc.b    $00                                         ; 074C4
    dc.b    'HIS CASTLE.  '                             ; 074C5
    dc.w    $0000,$2057,$457D                           ; 074D2
    dc.b    'LL TAKE A  '                               ; 074D8
    dc.b    $00                                         ; 074E3
    dc.b    $00                                         ; 074E4
    dc.b    'SHORTCUT,THROUGH  '                        ; 074E5
    dc.b    $00                                         ; 074F7
    dc.b    $00                                         ; 074F8
    dc.b    'THE TURTLE VILLAGE.'                       ; 074F9
    dc.b    $FF                                         ; 0750C
    dc.b    ' THE VILLAGE WAS  '                        ; 0750D
    dc.b    $00                                         ; 0751F
    dc.b    $00                                         ; 07520
    dc.b    'ON THE BACK OF A  '                        ; 07521
    dc.b    $00                                         ; 07533
    dc.b    $00                                         ; 07534
    dc.b    'GIANT TURTLE.    '                         ; 07535
    dc.w    $0000                                       ; 07546
    dc.b    ' THE TURTLE TAKES  '                       ; 07548
    dc.b    $00                                         ; 0755B
    dc.b    $00                                         ; 0755C
    dc.b    'US SOUTH,  '                               ; 0755D
    dc.w    $0000                                       ; 07568
    dc.b    'ACROSS THE SEA.  '                         ; 0756A
    dc.b    $FF                                         ; 0757B
    dc.b    ' WE HAVE COME IN  '                        ; 0757C
    dc.w    $0000                                       ; 0758E
    dc.b    'CLOSE VICINITY OF  '                       ; 07590
    dc.b    $00                                         ; 075A3
    dc.b    $00                                         ; 075A4
    dc.b    'THE CASTLE. BUT  '                         ; 075A5
    dc.w    $0000                                       ; 075B6
    dc.b    'THE WAY IS PACKED  '                       ; 075B8
    dc.b    $00                                         ; 075CB
    dc.b    $00                                         ; 075CC
    dc.b    'BY ENEMY LINES.  '                         ; 075CD
    dc.w    $0000                                       ; 075DE
    dc.b    ' WE MUST DARE THE  '                       ; 075E0
    dc.b    $00                                         ; 075F3
    dc.w    $007F,$4649,$454E,$447D                     ; 075F4
    dc.b    'S PATH'                                    ; 075FC
    dc.w    $7E20,$544F,$2020,$0000                     ; 07602
    dc.b    'REACH THE CASTLE.'                         ; 0760A
    dc.b    $FF                                         ; 0761B
    dc.w    $2054,$4845,$7F46,$4945,$4E44               ; 0761C
    dc.b    $7D                                         ; 07626
    dc.b    'S PATH'                                    ; 07627
    dc.b    $7E                                         ; 0762D
    dc.w    $2000                                       ; 0762E
    dc.b    $00                                         ; 07630
    dc.b    'WAS A GREAT GREAT  '                       ; 07631
    dc.w    $0000                                       ; 07644
    dc.b    'EAGLE.  '                                  ; 07646
    dc.w    $0000                                       ; 0764E
    dc.b    ' WE ARE TAKEN  '                           ; 07650
    dc.b    $00                                         ; 0765F
    dc.b    $00                                         ; 07660
    dc.b    'ACROSS THE SKIES  '                        ; 07661
    dc.b    $00                                         ; 07673
    dc.b    $00                                         ; 07674
    dc.b    'TO THE CASTLE.  '                          ; 07675
    dc.b    $00                                         ; 07685
    dc.b    $00                                         ; 07686
    dc.b    ' NOW THE FINAL  '                          ; 07687
    dc.b    $00                                         ; 07697
    dc.b    $00                                         ; 07698
    dc.b    'BATTLE BEGINS.'                            ; 07699
    dc.b    $FF                                         ; 076A7
    dc.w    $0000,$0000                                 ; 076A8
    dc.b    'CONGRATULATIONS !!'                        ; 076AC
    dc.w    $FF00                                       ; 076BE

sub_076C0:
    btst.l  d7,d3                                       ; 076C0
    dc.w    $0E03,$0D03,$0D04,$0D05,$0D06,$0C06,$FFFF,$0B06; 076C2
    dc.w    $0A06,$0A07,$0907,$0908,$0A08,$0A09,$0B09,$0C09; 076D2
    dc.w    $0D09,$0E09,$0F0A,$0E0A,$0D0A,$0C0A,$0B0A,$0A0A; 076E2
    dc.w    $0A0B,$0B0B,$0C0B,$0D0B,$0E0B,$0F0B,$100B,$100C; 076F2
    dc.w    $0F0C,$0E0C,$0D0C,$0C0C,$0B0C,$0A0C,$0B0D,$0C0D; 07702
    dc.w    $0D0D,$0E0D,$0F0D,$0F0E,$0F0F,$FFFF,$0F10,$0E10; 07712
    dc.w    $0E11,$0D12,$0D13,$0E13,$0E14,$0D14,$FFFF,$0D15; 07722
    dc.w    $0C15,$0B15,$0A15,$0915,$0815,$0715,$0714,$0713; 07732
    dc.w    $0813,$0712,$0612,$0613,$0614,$0615,$0515,$0514; 07742
    dc.w    $0513,$0414,$0415,$0416,$0316,$0317,$0217,$0216; 07752
    dc.w    $0215,$0315,$0314,$0413,$0313,$0312,$0212,$0211; 07762
    dc.w    $0210,$020F,$020E,$020D,$020C,$030C,$030B,$030A; 07772
    dc.w    $040A,$040B,$FFFF,$0406,$0506,$0606,$0706,$0407; 07782
    dc.w    $0507,$0408,$0409,$0309,$0308,$0508,$0509,$0608; 07792
    dc.w    $0607,$0609,$0707,$0708,$0709,$0807,$0808,$0809; 077A2
    dc.w    $FFFF,$4E71,$4E71                           ; 077B2
