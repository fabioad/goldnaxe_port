; ====================================================================================================
; Golden Axe (Sega System 16B) - Biografias: imagem e revelacao do texto por coluna
; ROM do 68000: $36306 a $3652D
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
tela_biografia_1:
    lea.l   $6d5ae.l, a0                            ; 36306  41f90006d5ae
    lea.l   $364ee(pc), a3                          ; 3630C  47fa01e0
    moveq   #$2, d4                                 ; 36310  7802
    bra.b   loc_3633C                               ; 36312  6028

; --------------------------------------------------------------------------------
tela_biografia_2:
    lea.l   $6dce0.l, a0                            ; 36314  41f90006dce0
    lea.l   $36500(pc), a3                          ; 3631A  47fa01e4
    moveq   #$2, d4                                 ; 3631E  7802
    bra.b   loc_3633C                               ; 36320  601a

; --------------------------------------------------------------------------------
tela_biografia_3:
    lea.l   $6e218.l, a0                            ; 36322  41f90006e218
    lea.l   $36512(pc), a3                          ; 36328  47fa01e8
    moveq   #$2, d4                                 ; 3632C  7802
    bra.b   loc_3633C                               ; 3632E  600c

; --------------------------------------------------------------------------------
tela_biografia_4:
    lea.l   $6e7cc.l, a0                            ; 36330  41f90006e7cc
    lea.l   $36524(pc), a3                          ; 36336  47fa01ec
    moveq   #$0, d4                                 ; 3633A  7800
loc_3633C:
    moveq   #$3, d5                                 ; 3633C  7a03
    lea.l   $ff00.w, a7                             ; 3633E  4ff8ff00
    move.w  #$2300, sr                              ; 36342  46fc2300
    bclr.b  #$5, $ec18.w                            ; 36346  08b80005ec18  controle_de_video
    moveq   #$0, d0                                 ; 3634C  7000
    jsr     espera_quadro                           ; 3634E  4eb900003c90  Espera a interrupcao de quadro.
    move.w  #$9c7, $ec22.w                          ; 36354  31fc09c7ec22
    move.w  #$c51, $ec24.w                          ; 3635A  31fc0c51ec24
    move.w  #$eee, $140000.l                        ; 36360  33fc0eee00140000
    move.w  #$eee, $140064.l                        ; 36368  33fc0eee00140064
    cmpa.l  #$36524, a3                             ; 36370  b7fc00036524
    bne.b   loc_36390                               ; 36376  6618
    lea.l   $1405e2.l, a4                           ; 36378  49f9001405e2
    move.w  #$100f, d0                              ; 3637E  303c100f
    moveq   #$b, d1                                 ; 36382  720b
loc_36384:
    move.w  d0, (a4)                                ; 36384  3880
    adda.l  #$10, a4                                ; 36386  d9fc00000010
    dbra    d1, loc_36384                           ; 3638C  51c9fff6
loc_36390:
    move.b  #$1, $ec95.w                            ; 36390  11fc0001ec95  banco_de_tiles
    move.w  #$1111, $ecf4.w                         ; 36396  31fc1111ecf4
    move.w  #$0, $ecf6.w                            ; 3639C  31fc0000ecf6
    move.w  #$c0, $ece2.w                           ; 363A2  31fc00c0ece2
    move.w  #$c0, $ece4.w                           ; 363A8  31fc00c0ece4
    move.w  #$0, $ece8.w                            ; 363AE  31fc0000ece8
    move.w  #$0, $ecea.w                            ; 363B4  31fc0000ecea
loc_363BA:
    bsr.w   copia_bloco                             ; 363BA  610000c8  Copia um bloco estatico de tiles.
    dbra    d5, loc_363BA                           ; 363BE  51cdfffa
    move.w  d4, d2                                  ; 363C2  3404
    movea.l a3, a2                                  ; 363C4  244b
loc_363C6:
    bsr.w   sub_364AA                               ; 363C6  610000e2
    dbra    d4, loc_363C6                           ; 363CA  51ccfffa
    tst.w   d2                                      ; 363CE  4a42
    bne.b   loc_363F0                               ; 363D0  661e
    jsr     transicao_preenche                      ; 363D2  4eb9000019ac  Cobre a tela com o tile 1 na camada de texto.
    bset.b  #$5, $ec18.w                            ; 363D8  08f80005ec18  controle_de_video
    moveq   #$0, d0                                 ; 363DE  7000
    jsr     espera_quadro                           ; 363E0  4eb900003c90  Espera a interrupcao de quadro.
    jsr     transicao_abre                          ; 363E6  4eb900001a08  Abre a janela retangular.
    clr.w   d2                                      ; 363EC  4242
    bra.b   loc_363FE                               ; 363EE  600e
loc_363F0:
    bset.b  #$5, $ec18.w                            ; 363F0  08f80005ec18  controle_de_video
    moveq   #$0, d0                                 ; 363F6  7000
    jsr     espera_quadro                           ; 363F8  4eb900003c90  Espera a interrupcao de quadro.
loc_363FE:
    clr.w   $ec2a.w                                 ; 363FE  4278ec2a  contador_de_quadros
loc_36402:
    moveq   #$0, d1                                 ; 36402  7200
    lea.l   $101000.l, a0                           ; 36404  41f900101000
    adda.w  (a2)+, a0                               ; 3640A  d0da
    move.w  (a2), d6                                ; 3640C  3c12
    move.l  (a2)+, d7                               ; 3640E  2e1a
loc_36410:
    move.w  $ec2a.w, d0                             ; 36410  3038ec2a  contador_de_quadros
    andi.w  #$3, d0                                 ; 36414  02400003
    beq.b   loc_3641E                               ; 36418  6704
    bsr.b   sub_36462                               ; 3641A  6146
    bra.b   loc_36410                               ; 3641C  60f2
loc_3641E:
    swap    d7                                      ; 3641E  4847
    lea.l   $2(a0), a1                              ; 36420  43e80002
loc_36424:
    move.w  d1, (a0)                                ; 36424  3081
    lea.l   $80(a0), a0                             ; 36426  41e80080
    dbra    d7, loc_36424                           ; 3642A  51cffff8
    lea.l   (a1), a0                                ; 3642E  41d1
    move.w  d6, d7                                  ; 36430  3e06
    swap    d7                                      ; 36432  4847
    bsr.b   sub_36462                               ; 36434  612c
    dbra    d7, loc_36410                           ; 36436  51cfffd8
    move.w  #$3b, d3                                ; 3643A  363c003b
loc_3643E:
    bsr.b   sub_36462                               ; 3643E  6122
    dbra    d3, loc_3643E                           ; 36440  51cbfffc
    dbra    d2, loc_36402                           ; 36444  51caffbc
    clr.w   $ec2a.w                                 ; 36448  4278ec2a  contador_de_quadros
loc_3644C:
    bsr.b   sub_36462                               ; 3644C  6114
    cmpi.w  #$12c, $ec2a.w                          ; 3644E  0c78012cec2a  contador_de_quadros
    bcs.b   loc_3644C                               ; 36454  65f6
    jsr     transicao_fecha                         ; 36456  4eb9000019cc  Fecha a janela retangular.
    jmp     sub_00650                               ; 3645C  4ef900000650

; --------------------------------------------------------------------------------
sub_36462:
    movem.l d1-d2/a0/a2, -(a7)                      ; 36462  48e760a0
    jsr     sub_03F04                               ; 36466  4eb900003f04
    jsr     sub_01E7C                               ; 3646C  4eb900001e7c
    movem.l (a7)+, d1-d2/a0/a2                      ; 36472  4cdf0506
    moveq   #$0, d0                                 ; 36476  7000
    jsr     espera_quadro                           ; 36478  4eb900003c90  Espera a interrupcao de quadro.
    addq.w  #$1, $ec2a.w                            ; 3647E  5278ec2a  contador_de_quadros
    rts                                             ; 36482  4e75

; --------------------------------------------------------------------------------
; Copia um bloco estatico de tiles.
copia_bloco:
    lea.l   $100000.l, a1                           ; 36484  43f900100000
    adda.w  (a0)+, a1                               ; 3648A  d2d8
    move.l  (a0)+, d7                               ; 3648C  2e18
    move.w  d7, d6                                  ; 3648E  3c07
    swap    d7                                      ; 36490  4847
loc_36492:
    swap    d7                                      ; 36492  4847
    movea.l a1, a2                                  ; 36494  2449
loc_36496:
    move.w  (a0)+, (a1)+                            ; 36496  32d8
    dbra    d7, loc_36496                           ; 36498  51cffffc
    lea.l   $80(a2), a1                             ; 3649C  43ea0080
    move.w  d6, d7                                  ; 364A0  3e06
    swap    d7                                      ; 364A2  4847
    dbra    d7, loc_36492                           ; 364A4  51cfffec
    rts                                             ; 364A8  4e75

; --------------------------------------------------------------------------------
sub_364AA:
    move.w  #$81b0, d0                              ; 364AA  303c81b0
    lea.l   $101000.l, a0                           ; 364AE  41f900101000
    adda.w  (a3)+, a0                               ; 364B4  d0db
    move.l  (a3)+, d7                               ; 364B6  2e1b
    move.w  d7, d6                                  ; 364B8  3c07
    swap    d7                                      ; 364BA  4847
loc_364BC:
    swap    d7                                      ; 364BC  4847
    movea.l a0, a1                                  ; 364BE  2248
loc_364C0:
    move.w  d0, (a0)+                               ; 364C0  30c0
    dbra    d7, loc_364C0                           ; 364C2  51cffffc
    lea.l   $80(a1), a0                             ; 364C6  41e90080
    move.w  d6, d7                                  ; 364CA  3e06
    swap    d7                                      ; 364CC  4847
    dbra    d7, loc_364BC                           ; 364CE  51cfffec
    rts                                             ; 364D2  4e75
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 364D4
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$02A6,$0001,$0010; 364E4
    dc.w    $03B0,$0001,$000B,$05AE,$0002,$000C,$02A2,$0001; 364F4
    dc.w    $0011,$03B2,$0001,$0009,$05A4,$0002,$0010,$0A90; 36504
    dc.w    $0001,$001B,$0BB6,$0001,$0008,$07AC,$0003,$000D; 36514
    dc.w    $0C94,$0001,$0012,$4E71,$4E71               ; 36524
