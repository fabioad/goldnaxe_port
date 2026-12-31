; ====================================================================================================
; Golden Axe (Sega System 16B) - Aviso do FBI: Winners Dont Use Drugs
; ROM do 68000: $37022 a $370B7
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
; Copia os dois blocos de $652FE e segura a imagem por 240 quadros.
tela_aviso_fbi:
    bclr.b  #$5, $ec18.w                            ; 37022  08b80005ec18  controle_de_video
    moveq   #$0, d0                                 ; 37028  7000
    jsr     espera_quadro                           ; 3702A  4eb900003c90  Espera a interrupcao de quadro.
    moveq   #$0, d0                                 ; 37030  7000
    move.w  d0, $ec2a.w                             ; 37032  31c0ec2a  contador_de_quadros
    move.b  d0, $ec2c.w                             ; 37036  11c0ec2c
    move.w  d0, $ecf4.w                             ; 3703A  31c0ecf4
    move.w  d0, $ecf6.w                             ; 3703E  31c0ecf6
    move.w  d0, $ece2.w                             ; 37042  31c0ece2
    move.w  d0, $ece4.w                             ; 37046  31c0ece4
    move.w  d0, $ece8.w                             ; 3704A  31c0ece8
    move.w  d0, $ecea.w                             ; 3704E  31c0ecea
    move.w  #$6987, $140000.l                       ; 37052  33fc698700140000
    lea.l   $652fe.l, a0                            ; 3705A  41f9000652fe
    bsr.w   sub_37092                               ; 37060  61000030
    bsr.w   sub_37092                               ; 37064  6100002c
    jsr     transicao_preenche                      ; 37068  4eb9000019ac  Cobre a tela com o tile 1 na camada de texto.
    bset.b  #$5, $ec18.w                            ; 3706E  08f80005ec18  controle_de_video
    moveq   #$0, d0                                 ; 37074  7000
    jsr     espera_quadro                           ; 37076  4eb900003c90  Espera a interrupcao de quadro.
    jsr     transicao_abre                          ; 3707C  4eb900001a08  Abre a janela retangular.
    move.w  #$f0, d0                                ; 37082  303c00f0
    jsr     espera_quadro                           ; 37086  4eb900003c90  Espera a interrupcao de quadro.
    jmp     transicao_fecha                         ; 3708C  4ef9000019cc

; --------------------------------------------------------------------------------
sub_37092:
    lea.l   $100000.l, a1                           ; 37092  43f900100000
    adda.w  (a0)+, a1                               ; 37098  d2d8
    move.l  (a0)+, d7                               ; 3709A  2e18
    move.w  d7, d6                                  ; 3709C  3c07
    swap    d7                                      ; 3709E  4847
loc_370A0:
    swap    d7                                      ; 370A0  4847
    movea.l a1, a2                                  ; 370A2  2449
loc_370A4:
    move.w  (a0)+, (a1)+                            ; 370A4  32d8
    dbra    d7, loc_370A4                           ; 370A6  51cffffc
    lea.l   $80(a2), a1                             ; 370AA  43ea0080
    move.w  d6, d7                                  ; 370AE  3e06
    swap    d7                                      ; 370B0  4847
    dbra    d7, loc_370A0                           ; 370B2  51cfffec
    rts                                             ; 370B6  4e75
