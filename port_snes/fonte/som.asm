; ---------------------------------------------------------------------------
; Golden Axe / SNES - som, lado do SNES: carga do SPC700, comandos do jogo,
; musicas (enviadas aos poucos) e fluxo de amostras longas em um anel da ARAM
; ---------------------------------------------------------------------------
.DEFINE C_SOMN   $3250          ; SA-1 -> SNES: comandos ja postos na fila
.DEFINE C_SOMF   $3260          ; fila de 16 comandos
.DEFINE SQR    $1D50            ; comandos ja lidos
.DEFINE SCTR   $1D52            ; numero da ultima mensagem
.DEFINE SMF    $1D54            ; musica em carga: 0 nao, 1 diretorio, 2 corpo
.DEFINE SMAD   $1D56            ; origem (24 bits)
.DEFINE SMG    $1D5A            ; grupos de 3 bytes que faltam
.DEFINE SMG2   $1D5C
.DEFINE SMD    $1D5E            ; destino na ARAM
.DEFINE SFN    $1D60            ; fluxo: blocos por enviar
.DEFINE SFAD   $1D62
.DEFINE SFP    $1D66            ; posicao no anel (blocos)
.DEFINE SFC    $1D68            ; blocos que cabem no anel (com fracao em SFCF)
.DEFINE SFCF   $1D6A
.DEFINE SFR    $1D6C            ; blocos por tique (8.8)
.DEFINE SFT    $1D6E            ; tique da ultima conta
.DEFINE SFL    $1D70            ; blocos que faltam tocar
.DEFINE SFPRI  $1D72            ; prioridade; 0 = parado
.DEFINE SFNOVO $1D74
.DEFINE SGR    $1D76
.DEFINE SBYT   $1D78
.DEFINE SFQ    $1D7A            ; blocos por vez nesta chamada
.DEFINE SFLM   $1D7C            ; so envia se houver ao menos isto de espaco no anel
.DEFINE NANEL  340
.DEFINE SFFOLGA 80              ; com isto na fila (uns 10 quadros), o resto vai no tempo ocioso
.DEFINE BMUS   $7F00
.DEFINE BSPC   $F50000
.DEFINE SOMT   $F48000

; carga inicial pela ROM de partida do SPC700 (M=16, X=16, DBR=0)
som_inicio:
        lda #BSPC&$FFFF
        sta.b PTR
        lda #BSPC>>16
        sta.b PTR+2
        lda #$BBAA
-       cmp $2140
        bne -
        lda #$0200
        sta $2142
        sep #$20
        lda #$01
        sta $2141
        lda #$CC
        sta $2140
-       cmp $2140
        bne -
        rep #$20
        ldy #$0000
        ; byte 0
        sep #$20
si_l:   lda [PTR],y
        sta $2141
        tya
        sta $2140
-       cmp $2140
        bne -
        iny
        cpy #BMUS-$200
        bne si_l
        rep #$20
        lda #$0300
        sta $2142
        sep #$20
        stz $2141
        tya
        inc a
        inc a
        bne +
        inc a
+       sta $2140
        lda #$5A
-       cmp $2141
        bne -
        rep #$20
        stz.w SCTR
        rts

; mensagem: A = porta 1 | porta 2 << 8, X = porta 3 (DBR=0)
som_msg:
        sta $2141
        sep #$20
        txa
        sta $2143
        lda.w SCTR
        inc a
        sta.w SCTR
        sta $2140
-       cmp $2140
        bne -
        rep #$20
        rts

; ------------------------------------------------------------ uma vez por quadro
som:    phb
        pea $0000
        plb
        plb
so_fila:
        lda.w SQR
        cmp C_SOMN
        beq so_fluxo
        and #$000F
        tax
        inc.w SQR
        lda C_SOMF,x
        and #$00FF
        sec
        sbc #$0040
        bcc so_fila
        cmp #$0090
        bcs so_fila
        asl a
        asl a
        asl a
        asl a
        tax
        jsr so_comando
        bra so_fila
so_fluxo:
        lda #14                ; o fluxo gasta menos de 10 blocos por quadro
        sta.w SFQ
        lda #NANEL-24-SFFOLGA
        sta.w SFLM
        jsr fluxo
        lda.w SMF
        beq +
        lda.b BRANCO           ; com a tela acesa a musica vai quase toda no tempo ocioso
        beq so_pouco
        lda #85
        bra so_mus
so_pouco:
        lda #48
so_mus: jsr carrega
+       plb
        rts

; enquanto espera, adianta o fluxo e a musica (qualquer DBR)
som_ocio:
        lda.l $7E0000+SFN
        beq oc_mus
        lda.l $7E0000+SFC
        cmp #6
        bcc oc_mus
        phb
        pea $0000
        plb
        plb
        lda #6
        sta.w SFQ
        sta.w SFLM
        jsr fluxo
        plb
        rts
oc_mus: lda.l $7E0000+SMF
        beq +
        phb
        pea $0000
        plb
        plb
        lda #28
        jsr carrega
        plb
+       rts

so_comando:
        lda.l SOMT,x
        and #$00FF
        cmp #1
        beq sc_efeito
        cmp #2
        beq sc_fluxo
        cmp #3
        beq sc_musica
        cmp #4
        beq sc_cala
        rts
sc_cala:                       ; para a musica, mesmo que ainda esteja em carga
        stz.w SMF
        lda #6
        jmp som_msg
sc_efeito:
        lda.l SOMT+1,x         ; alterna as vozes 6 e 7
        and #$00FF
        xba
        ora #3
        pha
        lda.w SBYT
        eor #1
        sta.w SBYT
        clc
        adc #6
        tax
        pla
        jmp som_msg
sc_musica:
        phx
        lda #6                 ; cala a anterior
        jsr som_msg
        plx
        lda.l SOMT+1,x
        and #$00FF
        sta.w SMAD+2
        lda.l SOMT+2,x
        sta.w SMAD
        lda.l SOMT+4,x
        sta.w SMG
        lda.l SOMT+6,x
        sta.w SMG2
        lda #$0260
        sta.w SMD
        lda #1
        sta.w SMF
        rts
sc_fluxo:
        lda.l SOMT+11,x
        and #$00FF
        cmp.w SFPRI
        bcs +
        rts                    ; ha um som mais importante tocando
+       sta.w SFPRI
        lda.l SOMT+1,x
        and #$00FF
        sta.w SFAD+2
        lda.l SOMT+2,x
        sta.w SFAD
        lda.l SOMT+4,x
        sta.w SFN
        sta.w SFL
        lda.l SOMT+6,x
        sta.w SFR
        stz.w SFP
        stz.w SFCF
        lda #NANEL-24
        sta.w SFC
        lda.b TIQUE
        sta.w SFT
        lda #1
        sta.w SFNOVO
        ; cala a voz e manda altura e volume
        phx
        lda #7
        jsr som_msg
        lda #$F001             ; endereco $0BF0
        ldx #$000B
        jsr som_msg
        lda #$0102
        jsr som_msg
        plx
        lda.l SOMT+10,x
        and #$00FF
        pha
        lda.l SOMT+8,x
        plx
        jmp som_msg

; envia SGR grupos (1-85) de SMAD/SFAD (em PTR) para DST; M=16, X=16
envia:  lda.b DST              ; comando 1: destino
        and #$00FF
        xba
        ora #1
        pha
        lda.b DST
        xba
        and #$00FF
        tax
        pla
        jsr som_msg
        lda.w SGR              ; comando 2: tamanho
        and #$00FF
        xba
        ora #2
        jsr som_msg
        ldy #$0000
        ldx.w SCTR
        inx
-       lda [PTR],y
        sta $2141
        iny
        iny
        sep #$20
        lda [PTR],y
        sta $2143
        txa
        sta $2140
--      cmp $2140
        bne --
        rep #$20
        iny
        inx
        dec.w SGR
        bne -
        dex
        txa
        and #$00FF
        sta.w SCTR
        tya
        clc
        adc.b PTR
        sta.b PTR
        rts

; manda ate A grupos da musica
carrega:
        cmp.w SMG
        bcc +
        lda.w SMG
+       sta.w SGR
        pha
        lda.w SMAD
        sta.b PTR
        lda.w SMAD+2
        sta.b PTR+2
        lda.w SMD
        sta.b DST
        jsr envia
        lda.b PTR
        sta.w SMAD
        pla
        pha
        asl a
        clc
        adc $01,s
        clc
        adc.w SMD
        sta.w SMD
        lda.w SMG
        sec
        sbc $01,s
        sta.w SMG
        plx
        cmp #$0000
        bne +
        lda.w SMF
        cmp #1
        bne ca_fim
        inc.w SMF
        lda.w SMG2
        sta.w SMG
        lda #BMUS
        sta.w SMD
+       rts
ca_fim: stz.w SMF
        lda #5                 ; toca
        jmp som_msg

; mantem o anel cheio
fluxo:  lda.w SFPRI
        bne +
        rts
+       lda.w SFNOVO
        bne fl_envia
        ; blocos tocados desde a ultima conta
        lda.b TIQUE
        sec
        sbc.w SFT
        tay
        lda.b TIQUE
        sta.w SFT
        cpy #0
        beq fl_envia
-       lda.w SFCF
        clc
        adc.w SFR
        pha
        and #$00FF
        sta.w SFCF
        pla
        xba
        and #$00FF
        pha
        clc
        adc.w SFC
        sta.w SFC
        lda.w SFL
        sec
        sbc $01,s
        sta.w SFL
        pla
        dey
        bne -
        lda.w SFL
        bpl fl_envia
        cmp #$FFF8
        bcs fl_envia
        stz.w SFPRI            ; acabou: devolve a voz a musica
        lda #7
        jmp som_msg
fl_envia:
        lda.w SFN
        bne +
        rts
+       lda.w SFC
        cmp.w SFLM
        bcs +
        rts
+       lda.w SFQ              ; ate SFQ blocos por vez, sem passar do fim do anel
        cmp.w SFC
        bcc +
        lda.w SFC
+       cmp.w SFN
        bcc +
        lda.w SFN
+       sta.b R1
        lda #NANEL
        sec
        sbc.w SFP
        cmp.b R1
        bcs +
        sta.b R1
+       lda.b R1
        bne +
        rts
+       lda.w SFAD
        sta.b PTR
        lda.w SFAD+2
        sta.b PTR+2
        lda.w SFP
        jsr nove
        clc
        adc #$0C00
        sta.b DST
        lda.b R1
        asl a
        adc.b R1
        sta.w SGR
        jsr envia
        lda.b PTR
        sta.w SFAD
        lda.w SFN
        sec
        sbc.b R1
        sta.w SFN
        lda.w SFC
        sec
        sbc.b R1
        sta.w SFC
        lda.w SFP
        clc
        adc.b R1
        cmp #NANEL
        bcc +
        ; ultimo bloco do anel: marca o laco
        lda.b PTR
        sec
        sbc #9
        sta.b PTR
        lda [PTR]
        ora #3
        pha
        lda #$0C00+((NANEL-1)*9)
        and #$00FF
        xba
        ora #1
        ldx #($0C00+((NANEL-1)*9))>>8
        jsr som_msg
        lda #$0102
        jsr som_msg
        ldy #2
        lda [PTR],y
        and #$00FF
        tax
        pla
        jsr som_msg
        lda #0
+       sta.w SFP
        lda.w SFNOVO
        beq fl_ret
        lda.w SFN              ; comeca a tocar com 28 blocos no anel
        beq +
        lda.w SFC
        cmp #NANEL-24-28+1
        bcs fl_ret
+       stz.w SFNOVO
        lda.b TIQUE
        sta.w SFT
        lda #4
        jmp som_msg
fl_ret: rts
nove:   pha
        asl a
        asl a
        asl a
        clc
        adc $01,s
        plx
        rts
