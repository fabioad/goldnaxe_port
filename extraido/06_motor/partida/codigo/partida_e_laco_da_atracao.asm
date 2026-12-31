; ====================================================================================================
; Golden Axe (Sega System 16B) - Partida da maquina e laco da sequencia de atracao
; ROM do 68000: $00400 a $0070F
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
; Ponto de entrada depois do reset.
partida:
    bra.w   loc_0040E                               ; 00400  6000000c

; --------------------------------------------------------------------------------
sub_00404:
    bra.w   loc_02F60                               ; 00404  60002b5a

; --------------------------------------------------------------------------------
sub_00408:
    bra.w   loc_0040C                               ; 00408  60000002
loc_0040C:
    rte                                             ; 0040C  4e73
loc_0040E:
    lea.l   $ff00.w, a7                             ; 0040E  4ff8ff00
    move.w  #$2700, sr                              ; 00412  46fc2700
    nop                                             ; 00416  4e71
    nop                                             ; 00418  4e71
    nop                                             ; 0041A  4e71
    moveq   #$0, d0                                 ; 0041C  7000
    move.l  d0, d1                                  ; 0041E  2200
    move.l  d0, d2                                  ; 00420  2400
    move.l  d0, d3                                  ; 00422  2600
    move.l  d0, d4                                  ; 00424  2800
    move.l  d0, d5                                  ; 00426  2a00
    move.l  d0, d6                                  ; 00428  2c00
    move.l  d0, d7                                  ; 0042A  2e00
    movea.l d0, a0                                  ; 0042C  2040
    movea.l d0, a1                                  ; 0042E  2240
    movea.l d0, a2                                  ; 00430  2440
    movea.l d0, a3                                  ; 00432  2640
    movea.l d0, a4                                  ; 00434  2840
    movea.l d0, a5                                  ; 00436  2a40
    movea.l d0, a6                                  ; 00438  2c40
    nop                                             ; 0043A  4e71
    nop                                             ; 0043C  4e71
    nop                                             ; 0043E  4e71
    nop                                             ; 00440  4e71
    nop                                             ; 00442  4e71
    nop                                             ; 00444  4e71
    move.b  #$80, $c43007.l                         ; 00446  13fc008000c43007
    move.b  #$80, $c40001.l                         ; 0044E  13fc008000c40001
    nop                                             ; 00456  4e71
    nop                                             ; 00458  4e71
    nop                                             ; 0045A  4e71
    lea.l   $c000.w, a0                             ; 0045C  41f8c000  objetos
    move.w  #$eff, d0                               ; 00460  303c0eff
    move.b  $ec00.w, d1                             ; 00464  1238ec00
loc_00468:
    clr.l   (a0)+                                   ; 00468  4298
    dbra    d0, loc_00468                           ; 0046A  51c8fffc
    move.b  d1, $ec00.w                             ; 0046E  11c1ec00
    nop                                             ; 00472  4e71
    nop                                             ; 00474  4e71
    nop                                             ; 00476  4e71
    lea.l   $ff00.w, a7                             ; 00478  4ff8ff00
    move.w  #$2700, sr                              ; 0047C  46fc2700
    jsr     sub_06AC0                               ; 00480  4eb900006ac0
    jsr     sub_04D76                               ; 00486  4eb900004d76
    move.b  #$80, $ec18.w                           ; 0048C  11fc0080ec18  controle_de_video
    move.b  #$ff, $ec94.w                           ; 00492  11fc00ffec94
    clr.b   $ec3c.w                                 ; 00498  4238ec3c
    move.w  #$ec40, $ec3e.w                         ; 0049C  31fcec40ec3e
    move.b  $c42003.l, d0                           ; 004A2  103900c42003
    move.b  d0, $ec1a.w                             ; 004A8  11c0ec1a
    not.b   d0                                      ; 004AC  4600
    move.w  d0, d1                                  ; 004AE  3200
    bsr.w   sub_01F0A                               ; 004B0  61001a58
    move.b  d0, $ec08.w                             ; 004B4  11c0ec08
    move.w  d1, d0                                  ; 004B8  3001
    lsr.w   #$4, d0                                 ; 004BA  e848
    bsr.w   sub_01F0A                               ; 004BC  61001a4c
    move.b  d0, $ec0c.w                             ; 004C0  11c0ec0c
    move.b  $c42001.l, d0                           ; 004C4  103900c42001
    move.b  $c41001.l, d1                           ; 004CA  123900c41001
    andi.b  #$30, d1                                ; 004D0  02010030
    beq.b   loc_004DA                               ; 004D4  6704
    ori.b   #$c0, d0                                ; 004D6  000000c0
loc_004DA:
    move.b  d0, $ec1b.w                             ; 004DA  11c0ec1b
    not.b   d0                                      ; 004DE  4600
    move.b  d0, d1                                  ; 004E0  1200
    move.b  d0, d2                                  ; 004E2  1400
    ror.b   #$4, d1                                 ; 004E4  e819
    andi.w  #$f, d1                                 ; 004E6  0241000f
    andi.w  #$f, d2                                 ; 004EA  0242000f
    move.b  #$1f, $c43035.l                         ; 004EE  13fc001f00c43035
    move.b  #$13, $c43035.l                         ; 004F6  13fc001300c43035
    move.b  d1, $c43035.l                           ; 004FE  13c100c43035
    move.b  d2, $c43035.l                           ; 00504  13c200c43035
    moveq   #$1, d1                                 ; 0050A  7201
    btst.b  #$0, d0                                 ; 0050C  08000000
    beq.b   loc_00514                               ; 00510  6702
    moveq   #$2, d1                                 ; 00512  7202
loc_00514:
    move.b  d1, $ec98.w                             ; 00514  11c1ec98
    move.w  d0, d1                                  ; 00518  3200
    andi.w  #$c, d1                                 ; 0051A  0241000c
    ror.w   #$2, d1                                 ; 0051E  e459
    lea.l   $2c48(pc), a0                           ; 00520  41fa2726
    move.b  (a0, d1.w), $ec19.w                     ; 00524  11f01000ec19
    move.w  d0, d1                                  ; 0052A  3200
    andi.w  #$30, d1                                ; 0052C  02410030
    ror.w   #$4, d1                                 ; 00530  e859
    lea.l   $2c4c(pc), a0                           ; 00532  41fa2718
    move.b  (a0, d1.w), $ec9e.w                     ; 00536  11f01000ec9e
    move.w  #$0, $ece0.w                            ; 0053C  31fc0000ece0
    move.w  #$0, $ece6.w                            ; 00542  31fc0000ece6
    move.w  #$fff9, $ecf8.w                         ; 00548  31fcfff9ecf8
    move.w  #$0, $ecfa.w                            ; 0054E  31fc0000ecfa
    move.l  #$110e80, $ecec.w                       ; 00554  21fc00110e80ecec
    move.l  #$110e82, $ecf0.w                       ; 0055C  21fc00110e82ecf0
    jsr     sub_03F48                               ; 00564  4eb900003f48
    jsr     sub_039E4                               ; 0056A  4eb9000039e4
    jsr     sub_03A0A                               ; 00570  4eb900003a0a
    move.l  #$1100b4, $e008.w                       ; 00576  21fc001100b4e008
    move.l  #$1100ec, $e088.w                       ; 0057E  21fc001100ece088
    move.l  #$200000, $ecc4.w                       ; 00586  21fc00200000ecc4
    lea.l   $ff00.w, a7                             ; 0058E  4ff8ff00
    move.w  #$2300, sr                              ; 00592  46fc2300
    clr.b   $ec3c.w                                 ; 00596  4238ec3c
    move.w  #$ec40, $ec3e.w                         ; 0059A  31fcec40ec3e
    move.b  #$1f, $c43035.l                         ; 005A0  13fc001f00c43035
    jsr     sub_03962                               ; 005A8  4eb900003962
    jsr     sub_0399E                               ; 005AE  4eb90000399e
    jsr     sub_039B2                               ; 005B4  4eb9000039b2
    jsr     sub_03C64                               ; 005BA  4eb900003c64
    jsr     sub_03F48                               ; 005C0  4eb900003f48
    lea.l   $d33a.l, a0                             ; 005C6  41f90000d33a
    move.w  (a0), d0                                ; 005CC  3010
    lea.l   $d341.l, a0                             ; 005CE  41f90000d341
    btst.l  d0, (a0)                                ; 005D4  0110
    beq.w   laco_da_atracao                         ; 005D6  67000074
    bsr.w   sub_00608                               ; 005DA  6100002c
    bset.b  #$5, $ec18.w                            ; 005DE  08f80005ec18  controle_de_video
    moveq   #$0, d0                                 ; 005E4  7000
    jsr     espera_quadro                           ; 005E6  4eb900003c90  Espera a interrupcao de quadro.
    move.w  #$3c, d0                                ; 005EC  303c003c
    jsr     espera_quadro                           ; 005F0  4eb900003c90  Espera a interrupcao de quadro.
    bclr.b  #$5, $ec18.w                            ; 005F6  08b80005ec18  controle_de_video
    moveq   #$0, d0                                 ; 005FC  7000
    jsr     espera_quadro                           ; 005FE  4eb900003c90  Espera a interrupcao de quadro.
    bra.w   laco_da_atracao                         ; 00604  60000046

; --------------------------------------------------------------------------------
sub_00608:
    lea.l   $2e18(pc), a1                           ; 00608  43fa280e
    lea.l   $110030.l, a2                           ; 0060C  45f900110030
loc_00612:
    movea.l a2, a0                                  ; 00612  204a
loc_00614:
    move.b  (a1)+, d0                               ; 00614  1019
    bmi.b   loc_0061C                               ; 00616  6b04
    move.w  d0, (a0)+                               ; 00618  30c0
    bra.b   loc_00614                               ; 0061A  60f8
loc_0061C:
    cmpi.b  #$f1, d0                                ; 0061C  0c0000f1
    beq.b   loc_00634                               ; 00620  6712
    cmpi.b  #$f3, d0                                ; 00622  0c0000f3
    beq.b   loc_0063C                               ; 00626  6714
    cmpi.b  #$f2, d0                                ; 00628  0c0000f2
    beq.b   loc_00636                               ; 0062C  6708
    cmpi.b  #$f4, d0                                ; 0062E  0c0000f4
    beq.b   loc_00646                               ; 00632  6712
loc_00634:
    rts                                             ; 00634  4e75
loc_00636:
    lea.l   $80(a2), a2                             ; 00636  45ea0080
    bra.b   loc_00612                               ; 0063A  60d6
loc_0063C:
    moveq   #$0, d1                                 ; 0063C  7200
    move.b  (a1)+, d1                               ; 0063E  1219
    add.w   d1, d1                                  ; 00640  d241
    adda.w  d1, a0                                  ; 00642  d0c1
    bra.b   loc_00614                               ; 00644  60ce
loc_00646:
    move.b  (a1)+, d0                               ; 00646  1019
    lsl.w   #$8, d0                                 ; 00648  e148
    bra.b   loc_00614                               ; 0064A  60c8

; --------------------------------------------------------------------------------
; Percorre a tabela $2AAA e chama a proxima tela da atracao.
laco_da_atracao:
    clr.b   $ec31.w                                 ; 0064C  4238ec31

; --------------------------------------------------------------------------------
sub_00650:
    lea.l   $ff00.w, a7                             ; 00650  4ff8ff00
    move.w  #$2300, sr                              ; 00654  46fc2300
    move.b  #$1f, $c43035.l                         ; 00658  13fc001f00c43035
    move.b  #$1, $ec26.w                            ; 00660  11fc0001ec26
    move.b  #$1, $ec95.w                            ; 00666  11fc0001ec95  banco_de_tiles
    bclr.b  #$5, $ec18.w                            ; 0066C  08b80005ec18  controle_de_video
    moveq   #$0, d0                                 ; 00672  7000
    jsr     espera_quadro                           ; 00674  4eb900003c90  Espera a interrupcao de quadro.
    clr.b   $ec3c.w                                 ; 0067A  4238ec3c
    move.w  #$ec40, $ec3e.w                         ; 0067E  31fcec40ec3e
    jsr     sub_03962                               ; 00684  4eb900003962
    jsr     sub_0399E                               ; 0068A  4eb90000399e
    jsr     sub_039B2                               ; 00690  4eb9000039b2
    jsr     sub_03C64                               ; 00696  4eb900003c64
    jsr     sub_03F48                               ; 0069C  4eb900003f48
    bsr.w   sub_01C4C                               ; 006A2  610015a8
    jsr     sub_039E4                               ; 006A6  4eb9000039e4
    jsr     sub_03A0A                               ; 006AC  4eb900003a0a
    move.w  #$947, $ec22.w                          ; 006B2  31fc0947ec22
    move.w  #$a51, $ec24.w                          ; 006B8  31fc0a51ec24
    lea.l   $6c2(pc), a0                            ; 006BE  41fa0002
    moveq   #$0, d0                                 ; 006C2  7000
    addq.b  #$4, $ec31.w                            ; 006C4  5838ec31
loc_006C8:
    lea.l   $d33a.l, a0                             ; 006C8  41f90000d33a
    move.w  (a0), d0                                ; 006CE  3010
    lea.l   $2aaa(pc), a0                           ; 006D0  41fa23d8
    add.w   d0, d0                                  ; 006D4  d040
    add.w   d0, d0                                  ; 006D6  d040
    movea.l (a0, d0.w), a0                          ; 006D8  20700000
    moveq   #$0, d0                                 ; 006DC  7000
    move.b  $ec31.w, d0                             ; 006DE  1038ec31
    tst.w   (a0, d0.w)                              ; 006E2  4a700000
    bpl.b   loc_006EE                               ; 006E6  6a06
    clr.b   $ec31.w                                 ; 006E8  4238ec31
    bra.b   loc_006C8                               ; 006EC  60da
loc_006EE:
    movea.l (a0, d0.w), a0                          ; 006EE  20700000
    jmp     (a0)                                    ; 006F2  4ed0

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_006F4:
    bsr.w   sub_01CCC                               ; 006F4  610015d6
    move.b  $e01e.w, d0                             ; 006F8  1038e01e
    cmpi.b  #$7, d0                                 ; 006FC  0c000007
    bne.b   loc_0070E                               ; 00700  660c
    move.b  $e09e.w, d0                             ; 00702  1038e09e
    cmpi.b  #$7, d0                                 ; 00706  0c000007
    beq.w   tela_letreiro_luzes                     ; 0070A  670000d6
loc_0070E:
    jmp     (a0)                                    ; 0070E  4ed0
