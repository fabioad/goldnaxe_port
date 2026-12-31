* Golden Axe (Sega System 16B): Arma acoplada, corpos em zoom do bonus e apoio
* $0AEB0 a $0B097

* Cria o objeto da arma no slot seguinte.
cria_arma:
    move.l  a6,-(a7)                                    ; 0AEB0
    lea.l   $80(a6),a6                                  ; 0AEB2 objeto_acoplado
    move.w  #$8000,$0.w(a6)                             ; 0AEB6 flags
    lea.l   objeto_arma(pc),a0                          ; 0AEBC objeto_arma
    move.l  a0,$2(a6)                                   ; 0AEC0 manipulador
    clr.b   $6(a6)                                      ; 0AEC4 quadro
    move.b  d0,$b(a6)                                   ; 0AEC8 paleta
    move.b  #$2,$9(a6)                                  ; 0AECC ordem_de_desenho
    move.b  #$81,$d(a6)                                 ; 0AED2
    jsr     aloca_paleta.l                              ; 0AED8 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    movea.l (a7)+,a6                                    ; 0AEDE
    rts                                                 ; 0AEE0

* Segue o dono e usa a lista acoplada do script.
objeto_arma:
    tst.b   -$80(a6)                                    ; 0AEE2
    bpl.b   loc_0AF02                                   ; 0AEE6
    jsr     script_acoplado.l                           ; 0AEE8 Quadro da arma ou montaria no mesmo passo do script do dono.
    btst.b  #$0,$ec2b.w                                 ; 0AEEE contador_de_quadros_baixo
    bne.b   loc_0AF0C                                   ; 0AEF4
    tst.b   $ec9f.w                                     ; 0AEF6 magia_em_curso
    bne.b   loc_0AF0C                                   ; 0AEFA
    jmp     desenha_base_centro.l                       ; 0AEFC
loc_0AF02:
    clr.w   $0.w(a6)                                    ; 0AF02 flags
    jsr     libera_paleta.l                             ; 0AF06 Libera a linha de paleta do objeto.
loc_0AF0C:
    jmp     oculta_sprite.l                             ; 0AF0C

* Mostra o cavaleiro sobre a montaria.
monta_cavaleiro:
    move.l  a6,-(a7)                                    ; 0AF12
    lea.l   $80(a6),a6                                  ; 0AF14 objeto_acoplado
    move.w  #$8000,$0.w(a6)                             ; 0AF18 flags
    lea.l   cavaleiro_da_montaria(pc),a0                ; 0AF1E cavaleiro_da_montaria
    move.l  a0,$2(a6)                                   ; 0AF22 manipulador
    move.b  d0,$b(a6)                                   ; 0AF26 paleta
    move.b  #$2,$9(a6)                                  ; 0AF2A ordem_de_desenho
    move.b  #$81,$d(a6)                                 ; 0AF30
    jsr     aloca_paleta.l                              ; 0AF36 Procura ou carrega a paleta +$0B numa das linhas do hardware.
    movea.l (a7)+,a6                                    ; 0AF3C
    rts                                                 ; 0AF3E

* Manipulador de objeto.
cavaleiro_da_montaria:
    tst.b   -$80(a6)                                    ; 0AF40
    bpl.b   loc_0AF6A                                   ; 0AF44
    btst.b  #$2,$0.w(a6)                                ; 0AF46 flags
    bne.b   loc_0AF6A                                   ; 0AF4C
    tst.b   $ec9f.w                                     ; 0AF4E magia_em_curso
    beq.b   loc_0AF5E                                   ; 0AF52
    cmpi.b  #$8,$ed09.w                                 ; 0AF54
    bcc.w   loc_0A8C8                                   ; 0AF5A
loc_0AF5E:
    jsr     script_acoplado.l                           ; 0AF5E Quadro da arma ou montaria no mesmo passo do script do dono.
    jmp     desenha_base_centro.l                       ; 0AF64
loc_0AF6A:
    clr.w   $0.w(a6)                                    ; 0AF6A flags
    jsr     libera_paleta.l                             ; 0AF6E Libera a linha de paleta do objeto.
    jmp     oculta_sprite.l                             ; 0AF74

sub_0AF7A:
    clr.b   $5b(a6)                                     ; 0AF7A
    tst.b   $ecc9.w                                     ; 0AF7E magia_pedida
    bne.b   loc_0AF8C                                   ; 0AF82
    btst.b  #$6,$ec26.w                                 ; 0AF84
    beq.b   loc_0AF8E                                   ; 0AF8A
loc_0AF8C:
    rts                                                 ; 0AF8C
loc_0AF8E:
    move.w  $ed32.w,d0                                  ; 0AF8E camera_x
    tst.b   $ecc0.w                                     ; 0AF92 bonus_dos_gnomos
    beq.b   loc_0AF9E                                   ; 0AF96
    addi.w  #$10,d0                                     ; 0AF98
    bra.b   loc_0AFA2                                   ; 0AF9C
loc_0AF9E:
    addi.w  #$30,d0                                     ; 0AF9E
loc_0AFA2:
    cmp.w   $10(a6),d0                                  ; 0AFA2 x
    ble.b   loc_0AFB8                                   ; 0AFA6
    move.w  d0,$10(a6)                                  ; 0AFA8 x
    clr.w   $40(a6)                                     ; 0AFAC vel_x
    bset.b  #$7,$5b(a6)                                 ; 0AFB0
    bra.b   loc_0AFDC                                   ; 0AFB6
loc_0AFB8:
    tst.b   $ecc0.w                                     ; 0AFB8 bonus_dos_gnomos
    beq.b   loc_0AFC4                                   ; 0AFBC
    addi.w  #$120,d0                                    ; 0AFBE
    bra.b   loc_0AFC8                                   ; 0AFC2
loc_0AFC4:
    addi.w  #$e0,d0                                     ; 0AFC4
loc_0AFC8:
    cmp.w   $10(a6),d0                                  ; 0AFC8 x
    bge.b   loc_0AFDC                                   ; 0AFCC
    move.w  d0,$10(a6)                                  ; 0AFCE x
    clr.w   $40(a6)                                     ; 0AFD2 vel_x
    bset.b  #$6,$5b(a6)                                 ; 0AFD6
loc_0AFDC:
    cmpi.w  #$1500,$54(a6)                              ; 0AFDC altura_do_chao
    bcc.b   loc_0B012                                   ; 0AFE2
    move.w  $ed36.w,d0                                  ; 0AFE4
    addi.w  #$dc,d0                                     ; 0AFE8
    sub.w   $54(a6),d0                                  ; 0AFEC altura_do_chao
    add.w   d0,d0                                       ; 0AFF0
    add.w   d0,d0                                       ; 0AFF2
    ext.l   d0                                          ; 0AFF4
    divs.w  #$3,d0                                      ; 0AFF6
    addi.w  #$1000,d0                                   ; 0AFFA
    cmp.w   $14(a6),d0                                  ; 0AFFE z
    bcc.b   loc_0B012                                   ; 0B002
    move.w  d0,$14(a6)                                  ; 0B004 z
    clr.w   $46(a6)                                     ; 0B008 vel_z
    bset.b  #$2,$5b(a6)                                 ; 0B00C
loc_0B012:
    rts                                                 ; 0B012

sub_0B014:
    lea.l   loc_0D02E(pc),a0                            ; 0B014
    move.b  $ed4a.w,d0                                  ; 0B018 fase
    andi.w  #$7,d0                                      ; 0B01C
    add.w   d0,d0                                       ; 0B020
    add.w   d0,d0                                       ; 0B022
    adda.w  d0,a0                                       ; 0B024
    tst.w   (a0)                                        ; 0B026
    bpl.b   loc_0B02C                                   ; 0B028
    rts                                                 ; 0B02A
loc_0B02C:
    movea.l (a0),a0                                     ; 0B02C
    jmp     (a0)                                        ; 0B02E
    cmpi.b  #$4,$ed4a.w                                 ; 0B030 fase
    bne.b   loc_0B042                                   ; 0B036
    lea.l   $e4c0.w,a6                                  ; 0B038
    bsr.b   sub_0B046                                   ; 0B03C
    bra.w   loc_0B3E4                                   ; 0B03E
loc_0B042:
    lea.l   $e100.w,a6                                  ; 0B042 objetos_pequenos

sub_0B046:
    move.w  #$8000,$0.w(a6)                             ; 0B046 flags
    lea.l   olho_ou_pedra_do_cenario(pc),a0             ; 0B04C olho_ou_pedra_do_cenario
    move.l  a0,$2(a6)                                   ; 0B050 manipulador
    lea.l   loc_0D042(pc),a0                            ; 0B054
    move.b  $ed4a.w,d0                                  ; 0B058 fase
    andi.w  #$7,d0                                      ; 0B05C
    subq.w  #$2,d0                                      ; 0B060
    lsl.w   #$2,d0                                      ; 0B062
    adda.w  d0,a0                                       ; 0B064
    add.w   d0,d0                                       ; 0B066
    adda.w  d0,a0                                       ; 0B068
    move.l  (a0)+,$28(a6)                               ; 0B06A script
    move.w  (a0)+,$2c(a6)                               ; 0B06E x_base
    move.w  (a0)+,$30(a6)                               ; 0B072 z_base
    move.w  (a0)+,$34(a6)                               ; 0B076 y_base
    move.b  (a0)+,$b(a6)                                ; 0B07A paleta
    move.b  (a0),$d(a6)                                 ; 0B07E
    move.b  #$2,$9(a6)                                  ; 0B082 ordem_de_desenho
    clr.b   $23(a6)                                     ; 0B088 passo_do_script
    move.b  #$1,$24(a6)                                 ; 0B08C duracao_do_passo
    jmp     aloca_paleta.l                              ; 0B092
