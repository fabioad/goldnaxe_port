* Golden Axe (Sega System 16B): Biografias: imagem e revelacao do texto por coluna
* $36306 a $3652D

tela_biografia_1:
    lea.l   loc_6D5AE.l,a0                              ; 36306
    lea.l   loc_364EE(pc),a3                            ; 3630C
    moveq   #$2,d4                                      ; 36310
    bra.b   loc_3633C                                   ; 36312

tela_biografia_2:
    lea.l   loc_6DCE0.l,a0                              ; 36314
    lea.l   loc_36500(pc),a3                            ; 3631A
    moveq   #$2,d4                                      ; 3631E
    bra.b   loc_3633C                                   ; 36320

tela_biografia_3:
    lea.l   loc_6E218.l,a0                              ; 36322
    lea.l   loc_36512(pc),a3                            ; 36328
    moveq   #$2,d4                                      ; 3632C
    bra.b   loc_3633C                                   ; 3632E

tela_biografia_4:
    lea.l   loc_6E7CC.l,a0                              ; 36330
    lea.l   loc_36524(pc),a3                            ; 36336
    moveq   #$0,d4                                      ; 3633A
loc_3633C:
    moveq   #$3,d5                                      ; 3633C
    lea.l   $ff00.w,a7                                  ; 3633E
    move.w  #$2300,sr                                   ; 36342
    bclr.b  #$5,$ec18.w                                 ; 36346 controle_de_video
    moveq   #$0,d0                                      ; 3634C
    jsr     espera_quadro.l                             ; 3634E Espera a interrupcao de quadro.
    move.w  #$9c7,$ec22.w                               ; 36354
    move.w  #$c51,$ec24.w                               ; 3635A
    move.w  #$eee,$140000.l                             ; 36360
    move.w  #$eee,$140064.l                             ; 36368
    cmpa.l  #$36524,a3                                  ; 36370
    bne.b   loc_36390                                   ; 36376
    lea.l   $1405e2.l,a4                                ; 36378
    move.w  #$100f,d0                                   ; 3637E
    moveq   #$b,d1                                      ; 36382
loc_36384:
    move.w  d0,(a4)                                     ; 36384
    adda.l  #$10,a4                                     ; 36386
    dbra    d1,loc_36384                                ; 3638C
loc_36390:
    move.b  #$1,$ec95.w                                 ; 36390 banco_de_tiles
    move.w  #$1111,$ecf4.w                              ; 36396
    move.w  #$0,$ecf6.w                                 ; 3639C
    move.w  #$c0,$ece2.w                                ; 363A2
    move.w  #$c0,$ece4.w                                ; 363A8
    move.w  #$0,$ece8.w                                 ; 363AE
    move.w  #$0,$ecea.w                                 ; 363B4
loc_363BA:
    bsr.w   copia_bloco                                 ; 363BA Copia um bloco estatico de tiles.
    dbra    d5,loc_363BA                                ; 363BE
    move.w  d4,d2                                       ; 363C2
    movea.l a3,a2                                       ; 363C4
loc_363C6:
    bsr.w   sub_364AA                                   ; 363C6
    dbra    d4,loc_363C6                                ; 363CA
    tst.w   d2                                          ; 363CE
    bne.b   loc_363F0                                   ; 363D0
    jsr     transicao_preenche.l                        ; 363D2 Cobre a tela com o tile 1 na camada de texto.
    bset.b  #$5,$ec18.w                                 ; 363D8 controle_de_video
    moveq   #$0,d0                                      ; 363DE
    jsr     espera_quadro.l                             ; 363E0 Espera a interrupcao de quadro.
    jsr     transicao_abre.l                            ; 363E6 Abre a janela retangular.
    clr.w   d2                                          ; 363EC
    bra.b   loc_363FE                                   ; 363EE
loc_363F0:
    bset.b  #$5,$ec18.w                                 ; 363F0 controle_de_video
    moveq   #$0,d0                                      ; 363F6
    jsr     espera_quadro.l                             ; 363F8 Espera a interrupcao de quadro.
loc_363FE:
    clr.w   $ec2a.w                                     ; 363FE contador_de_quadros
loc_36402:
    moveq   #$0,d1                                      ; 36402
    lea.l   $101000.l,a0                                ; 36404
    adda.w  (a2)+,a0                                    ; 3640A
    move.w  (a2),d6                                     ; 3640C
    move.l  (a2)+,d7                                    ; 3640E
loc_36410:
    move.w  $ec2a.w,d0                                  ; 36410 contador_de_quadros
    andi.w  #$3,d0                                      ; 36414
    beq.b   loc_3641E                                   ; 36418
    bsr.b   sub_36462                                   ; 3641A
    bra.b   loc_36410                                   ; 3641C
loc_3641E:
    swap    d7                                          ; 3641E
    lea.l   $2(a0),a1                                   ; 36420
loc_36424:
    move.w  d1,(a0)                                     ; 36424
    lea.l   $80(a0),a0                                  ; 36426
    dbra    d7,loc_36424                                ; 3642A
    lea.l   (a1),a0                                     ; 3642E
    move.w  d6,d7                                       ; 36430
    swap    d7                                          ; 36432
    bsr.b   sub_36462                                   ; 36434
    dbra    d7,loc_36410                                ; 36436
    move.w  #$3b,d3                                     ; 3643A
loc_3643E:
    bsr.b   sub_36462                                   ; 3643E
    dbra    d3,loc_3643E                                ; 36440
    dbra    d2,loc_36402                                ; 36444
    clr.w   $ec2a.w                                     ; 36448 contador_de_quadros
loc_3644C:
    bsr.b   sub_36462                                   ; 3644C
    cmpi.w  #$12c,$ec2a.w                               ; 3644E contador_de_quadros
    bcs.b   loc_3644C                                   ; 36454
    jsr     transicao_fecha.l                           ; 36456 Fecha a janela retangular.
    jmp     sub_00650.l                                 ; 3645C

sub_36462:
    movem.l d1-d2/a0/a2,-(a7)                           ; 36462
    jsr     sub_03F04.l                                 ; 36466
    jsr     sub_01E7C.l                                 ; 3646C
    movem.l (a7)+,d1-d2/a0/a2                           ; 36472
    moveq   #$0,d0                                      ; 36476
    jsr     espera_quadro.l                             ; 36478 Espera a interrupcao de quadro.
    addq.w  #$1,$ec2a.w                                 ; 3647E contador_de_quadros
    rts                                                 ; 36482

* Copia um bloco estatico de tiles.
copia_bloco:
    lea.l   $100000.l,a1                                ; 36484
    adda.w  (a0)+,a1                                    ; 3648A
    move.l  (a0)+,d7                                    ; 3648C
    move.w  d7,d6                                       ; 3648E
    swap    d7                                          ; 36490
loc_36492:
    swap    d7                                          ; 36492
    movea.l a1,a2                                       ; 36494
loc_36496:
    move.w  (a0)+,(a1)+                                 ; 36496
    dbra    d7,loc_36496                                ; 36498
    lea.l   $80(a2),a1                                  ; 3649C
    move.w  d6,d7                                       ; 364A0
    swap    d7                                          ; 364A2
    dbra    d7,loc_36492                                ; 364A4
    rts                                                 ; 364A8

sub_364AA:
    move.w  #$81b0,d0                                   ; 364AA
    lea.l   $101000.l,a0                                ; 364AE
    adda.w  (a3)+,a0                                    ; 364B4
    move.l  (a3)+,d7                                    ; 364B6
    move.w  d7,d6                                       ; 364B8
    swap    d7                                          ; 364BA
loc_364BC:
    swap    d7                                          ; 364BC
    movea.l a0,a1                                       ; 364BE
loc_364C0:
    move.w  d0,(a0)+                                    ; 364C0
    dbra    d7,loc_364C0                                ; 364C2
    lea.l   $80(a1),a0                                  ; 364C6
    move.w  d6,d7                                       ; 364CA
    swap    d7                                          ; 364CC
    dbra    d7,loc_364BC                                ; 364CE
    rts                                                 ; 364D2
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 364D4
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71               ; 364E4
loc_364EE:
    dc.w    $02A6,$0001,$0010,$03B0,$0001,$000B,$05AE,$0002; 364EE
    dc.w    $000C                                       ; 364FE
loc_36500:
    dc.w    $02A2,$0001,$0011,$03B2,$0001,$0009,$05A4,$0002; 36500
    dc.w    $0010                                       ; 36510
loc_36512:
    dc.w    $0A90,$0001,$001B,$0BB6,$0001,$0008,$07AC,$0003; 36512
    dc.w    $000D                                       ; 36522
loc_36524:
    dc.w    $0C94,$0001,$0012,$4E71,$4E71               ; 36524
