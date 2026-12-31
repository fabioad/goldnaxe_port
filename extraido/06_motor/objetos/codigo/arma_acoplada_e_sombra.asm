; ====================================================================================================
; Golden Axe (Sega System 16B) - Arma acoplada, corpos em zoom do bonus e apoio
; ROM do 68000: $0AEB0 a $0B097
; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.
; ====================================================================================================

; --------------------------------------------------------------------------------
; Cria o objeto da arma no slot seguinte.
cria_arma:
    move.l  a6, -(a7)                               ; 0AEB0  2f0e
    lea.l   $80(a6), a6                             ; 0AEB2  4dee0080  objeto_acoplado
    move.w  #$8000, $0(a6)                          ; 0AEB6  3d7c80000000  flags
    lea.l   $aee2(pc), a0                           ; 0AEBC  41fa0024  objeto_arma
    move.l  a0, $2(a6)                              ; 0AEC0  2d480002  manipulador
    clr.b   $6(a6)                                  ; 0AEC4  422e0006  quadro
    move.b  d0, $b(a6)                              ; 0AEC8  1d40000b  paleta
    move.b  #$2, $9(a6)                             ; 0AECC  1d7c00020009  ordem_de_desenho
    move.b  #$81, $d(a6)                            ; 0AED2  1d7c0081000d
    jsr     aloca_paleta                            ; 0AED8  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    movea.l (a7)+, a6                               ; 0AEDE  2c5f
    rts                                             ; 0AEE0  4e75

; --------------------------------------------------------------------------------
; Segue o dono e usa a lista acoplada do script.
objeto_arma:
    tst.b   -$80(a6)                                ; 0AEE2  4a2eff80
    bpl.b   loc_0AF02                               ; 0AEE6  6a1a
    jsr     script_acoplado                         ; 0AEE8  4eb90000bebe  Quadro da arma ou montaria no mesmo passo do script do dono.
    btst.b  #$0, $ec2b.w                            ; 0AEEE  08380000ec2b  contador_de_quadros_baixo
    bne.b   loc_0AF0C                               ; 0AEF4  6616
    tst.b   $ec9f.w                                 ; 0AEF6  4a38ec9f  magia_em_curso
    bne.b   loc_0AF0C                               ; 0AEFA  6610
    jmp     desenha_base_centro                     ; 0AEFC  4ef9000041fa
loc_0AF02:
    clr.w   $0(a6)                                  ; 0AF02  426e0000  flags
    jsr     libera_paleta                           ; 0AF06  4eb90000400e  Libera a linha de paleta do objeto.
loc_0AF0C:
    jmp     oculta_sprite                           ; 0AF0C  4ef900004400

; --------------------------------------------------------------------------------
; Mostra o cavaleiro sobre a montaria.
monta_cavaleiro:
    move.l  a6, -(a7)                               ; 0AF12  2f0e
    lea.l   $80(a6), a6                             ; 0AF14  4dee0080  objeto_acoplado
    move.w  #$8000, $0(a6)                          ; 0AF18  3d7c80000000  flags
    lea.l   $af40(pc), a0                           ; 0AF1E  41fa0020  cavaleiro_da_montaria
    move.l  a0, $2(a6)                              ; 0AF22  2d480002  manipulador
    move.b  d0, $b(a6)                              ; 0AF26  1d40000b  paleta
    move.b  #$2, $9(a6)                             ; 0AF2A  1d7c00020009  ordem_de_desenho
    move.b  #$81, $d(a6)                            ; 0AF30  1d7c0081000d
    jsr     aloca_paleta                            ; 0AF36  4eb900003f6e  Procura ou carrega a paleta +$0B numa das linhas do hardware.
    movea.l (a7)+, a6                               ; 0AF3C  2c5f
    rts                                             ; 0AF3E  4e75

; --------------------------------------------------------------------------------
; Manipulador de objeto.
cavaleiro_da_montaria:
    tst.b   -$80(a6)                                ; 0AF40  4a2eff80
    bpl.b   loc_0AF6A                               ; 0AF44  6a24
    btst.b  #$2, $0(a6)                             ; 0AF46  082e00020000  flags
    bne.b   loc_0AF6A                               ; 0AF4C  661c
    tst.b   $ec9f.w                                 ; 0AF4E  4a38ec9f  magia_em_curso
    beq.b   loc_0AF5E                               ; 0AF52  670a
    cmpi.b  #$8, $ed09.w                            ; 0AF54  0c380008ed09
    bcc.w   loc_0A8C8                               ; 0AF5A  6400f96c
loc_0AF5E:
    jsr     script_acoplado                         ; 0AF5E  4eb90000bebe  Quadro da arma ou montaria no mesmo passo do script do dono.
    jmp     desenha_base_centro                     ; 0AF64  4ef9000041fa
loc_0AF6A:
    clr.w   $0(a6)                                  ; 0AF6A  426e0000  flags
    jsr     libera_paleta                           ; 0AF6E  4eb90000400e  Libera a linha de paleta do objeto.
    jmp     oculta_sprite                           ; 0AF74  4ef900004400

; --------------------------------------------------------------------------------
sub_0AF7A:
    clr.b   $5b(a6)                                 ; 0AF7A  422e005b
    tst.b   $ecc9.w                                 ; 0AF7E  4a38ecc9  magia_pedida
    bne.b   loc_0AF8C                               ; 0AF82  6608
    btst.b  #$6, $ec26.w                            ; 0AF84  08380006ec26
    beq.b   loc_0AF8E                               ; 0AF8A  6702
loc_0AF8C:
    rts                                             ; 0AF8C  4e75
loc_0AF8E:
    move.w  $ed32.w, d0                             ; 0AF8E  3038ed32  camera_x
    tst.b   $ecc0.w                                 ; 0AF92  4a38ecc0  bonus_dos_gnomos
    beq.b   loc_0AF9E                               ; 0AF96  6706
    addi.w  #$10, d0                                ; 0AF98  06400010
    bra.b   loc_0AFA2                               ; 0AF9C  6004
loc_0AF9E:
    addi.w  #$30, d0                                ; 0AF9E  06400030
loc_0AFA2:
    cmp.w   $10(a6), d0                             ; 0AFA2  b06e0010  x
    ble.b   loc_0AFB8                               ; 0AFA6  6f10
    move.w  d0, $10(a6)                             ; 0AFA8  3d400010  x
    clr.w   $40(a6)                                 ; 0AFAC  426e0040  vel_x
    bset.b  #$7, $5b(a6)                            ; 0AFB0  08ee0007005b
    bra.b   loc_0AFDC                               ; 0AFB6  6024
loc_0AFB8:
    tst.b   $ecc0.w                                 ; 0AFB8  4a38ecc0  bonus_dos_gnomos
    beq.b   loc_0AFC4                               ; 0AFBC  6706
    addi.w  #$120, d0                               ; 0AFBE  06400120
    bra.b   loc_0AFC8                               ; 0AFC2  6004
loc_0AFC4:
    addi.w  #$e0, d0                                ; 0AFC4  064000e0
loc_0AFC8:
    cmp.w   $10(a6), d0                             ; 0AFC8  b06e0010  x
    bge.b   loc_0AFDC                               ; 0AFCC  6c0e
    move.w  d0, $10(a6)                             ; 0AFCE  3d400010  x
    clr.w   $40(a6)                                 ; 0AFD2  426e0040  vel_x
    bset.b  #$6, $5b(a6)                            ; 0AFD6  08ee0006005b
loc_0AFDC:
    cmpi.w  #$1500, $54(a6)                         ; 0AFDC  0c6e15000054  altura_do_chao
    bcc.b   loc_0B012                               ; 0AFE2  642e
    move.w  $ed36.w, d0                             ; 0AFE4  3038ed36
    addi.w  #$dc, d0                                ; 0AFE8  064000dc
    sub.w   $54(a6), d0                             ; 0AFEC  906e0054  altura_do_chao
    add.w   d0, d0                                  ; 0AFF0  d040
    add.w   d0, d0                                  ; 0AFF2  d040
    ext.l   d0                                      ; 0AFF4  48c0
    divs.w  #$3, d0                                 ; 0AFF6  81fc0003
    addi.w  #$1000, d0                              ; 0AFFA  06401000
    cmp.w   $14(a6), d0                             ; 0AFFE  b06e0014  z
    bcc.b   loc_0B012                               ; 0B002  640e
    move.w  d0, $14(a6)                             ; 0B004  3d400014  z
    clr.w   $46(a6)                                 ; 0B008  426e0046  vel_z
    bset.b  #$2, $5b(a6)                            ; 0B00C  08ee0002005b
loc_0B012:
    rts                                             ; 0B012  4e75

; --------------------------------------------------------------------------------
sub_0B014:
    lea.l   $d02e(pc), a0                           ; 0B014  41fa2018
    move.b  $ed4a.w, d0                             ; 0B018  1038ed4a  fase
    andi.w  #$7, d0                                 ; 0B01C  02400007
    add.w   d0, d0                                  ; 0B020  d040
    add.w   d0, d0                                  ; 0B022  d040
    adda.w  d0, a0                                  ; 0B024  d0c0
    tst.w   (a0)                                    ; 0B026  4a50
    bpl.b   loc_0B02C                               ; 0B028  6a02
    rts                                             ; 0B02A  4e75
loc_0B02C:
    movea.l (a0), a0                                ; 0B02C  2050
    jmp     (a0)                                    ; 0B02E  4ed0

; --------------------------------------------------------------------------------
; Nenhuma referencia a esta rotina foi encontrada na ROM.
sub_0B030:
    cmpi.b  #$4, $ed4a.w                            ; 0B030  0c380004ed4a  fase
    bne.b   loc_0B042                               ; 0B036  660a
    lea.l   $e4c0.w, a6                             ; 0B038  4df8e4c0
    bsr.b   sub_0B046                               ; 0B03C  6108
    bra.w   loc_0B3E4                               ; 0B03E  600003a4
loc_0B042:
    lea.l   $e100.w, a6                             ; 0B042  4df8e100  objetos_pequenos

; --------------------------------------------------------------------------------
sub_0B046:
    move.w  #$8000, $0(a6)                          ; 0B046  3d7c80000000  flags
    lea.l   $b098(pc), a0                           ; 0B04C  41fa004a  olho_ou_pedra_do_cenario
    move.l  a0, $2(a6)                              ; 0B050  2d480002  manipulador
    lea.l   $d042(pc), a0                           ; 0B054  41fa1fec
    move.b  $ed4a.w, d0                             ; 0B058  1038ed4a  fase
    andi.w  #$7, d0                                 ; 0B05C  02400007
    subq.w  #$2, d0                                 ; 0B060  5540
    lsl.w   #$2, d0                                 ; 0B062  e548
    adda.w  d0, a0                                  ; 0B064  d0c0
    add.w   d0, d0                                  ; 0B066  d040
    adda.w  d0, a0                                  ; 0B068  d0c0
    move.l  (a0)+, $28(a6)                          ; 0B06A  2d580028  script
    move.w  (a0)+, $2c(a6)                          ; 0B06E  3d58002c  x_base
    move.w  (a0)+, $30(a6)                          ; 0B072  3d580030  z_base
    move.w  (a0)+, $34(a6)                          ; 0B076  3d580034  y_base
    move.b  (a0)+, $b(a6)                           ; 0B07A  1d58000b  paleta
    move.b  (a0), $d(a6)                            ; 0B07E  1d50000d
    move.b  #$2, $9(a6)                             ; 0B082  1d7c00020009  ordem_de_desenho
    clr.b   $23(a6)                                 ; 0B088  422e0023  passo_do_script
    move.b  #$1, $24(a6)                            ; 0B08C  1d7c00010024  duracao_do_passo
    jmp     aloca_paleta                            ; 0B092  4ef900003f6e
