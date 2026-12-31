; ---------------------------------------------------------------------------
; Golden Axe / SNES - lado SA-1: apoio ao codigo 68000 traduzido
; Convencao: M=16 bits, X=16 bits, D=$0000 (I-RAM), DBR=$40 (RAM do 68000 em $40:C000-FFFF)
; ---------------------------------------------------------------------------
.DEFINE D0 $00
.DEFINE D1 $04
.DEFINE D2 $08
.DEFINE D7 $1C
.DEFINE A0 $20
.DEFINE A1 $24
.DEFINE A2 $28
.DEFINE A3 $2C
.DEFINE A4 $30
.DEFINE A5 $34
.DEFINE A6 $38
.DEFINE P1 $40
.DEFINE P2 $44
.DEFINE T0 $4C
.DEFINE T1 $4E
.DEFINE T2 $50
.DEFINE T3 $52
.DEFINE JV $60
.DEFINE VOLTA $64           ; endereco de retorno guardado por $7B3A (3 bytes)
.DEFINE TB $70

.BANK 0 SLOT 0
.ORG 0
.SECTION "sa1" SEMIFREE
.ACCU 16
.INDEX 16

sa1_inicio:
        sei
        clc
        xce
        rep #$38
        lda #$0000
        tcd
        ldx #$07FF
        txs
        sep #$20
        lda #$80
        sta.l $002227          ; escrita na BW-RAM liberada (lado SA-1)
        lda #$FF
        sta.l $00222A          ; I-RAM liberada
        lda #$00
        sta.l $002225          ; janela $6000 = bloco 0
        sta.l $002250          ; multiplicacao
        lda #$40
        pha
        plb
        rep #$20
        ; limpa registradores
        ldx #$006E
-       stz $00,x
        dex
        dex
        bpl -
        ; tabela de bancos: byte alto do endereco 68000 -> banco do SNES
        sep #$20
        ldx #$0100
        lda #$42
-       sta TB-1,x
        dex
        bpl -
        ldx #$0007
        lda #$CF
-       sta TB,x
        dec a
        dex
        bpl -
        lda #$41
        sta.b TB+$10
        inc a
        sta.b TB+$11
        inc a
        sta.b TB+$14
        lda #$40
        sta.b TB-1             ; $FFFFxxxx
        sta.b TB+$20
        rep #$20
        lda #$4040
        sta.l $000000+TB+$FE   ; $FExxxx e $FFxxxx
        ; portas: chaves DIP e estado inicial
        lda #$FFFF
        sta.l $424000
        sta.l $424100
        sta.l $424102
        sta.l $424106
        lda #$FFFF
        sta.l $424202          ; DSW1 em $C42003
        lda #$FFFD
        sta.l $424200          ; DSW2 em $C42001
        jml L_400

; ---------------------------------------------------------------- salto para endereco 68000 calculado: A = palavra baixa, X = alta
rt_salta:
        sta.b P1
        txa
        ora #BIND
        sta.b P1+2
        lda [P1]
        cmp #NENT
        bcs +
        asl a
        tax
        lda.l TABL,x
        sta.b JV
        lda.l TABB,x
        sta.b JV+2
        jml [JV]
+       stp

; ---------------------------------------------------------------- multiplicacao e divisao: T0 = operando, X = registrador D
rt_muls:
        lda.b $00,x
        sta.l $002251
        lda.b T0
        sta.l $002253
        nop
        lda.l $002306
        sta.b $00,x
        lda.l $002308
        sta.b $02,x
        rtl
rt_mulu:
        lda.b $00,x
        sta.b T1
        sta.l $002251
        lda.b T0
        sta.l $002253
        nop
        lda.l $002306
        sta.b $00,x
        lda.l $002308
        ldy.b T1
        bpl +
        clc
        adc.b T0
+       ldy.b T0
        bpl +
        clc
        adc.b T1
+       sta.b $02,x
        rtl
rt_divs:
        stz.b T3               ; bit 15 = sinal do quociente, bit 14 = sinal do resto
        lda.b $02,x
        bpl +
        lda #$C000
        sta.b T3
        lda #$0000
        sec
        sbc.b $00,x
        sta.b $00,x
        lda #$0000
        sbc.b $02,x
        sta.b $02,x
+       lda.b T0
        bpl +
        eor #$FFFF
        inc a
        sta.b T0
        lda.b T3
        eor #$8000
        sta.b T3
+       jsl rt_divu
        lda.b T3
        bpl +
        lda.b $00,x
        eor #$FFFF
        inc a
        sta.b $00,x
+       bit.b T3
        bvc +
        lda.b $02,x
        eor #$FFFF
        inc a
        sta.b $02,x
+       rtl
rt_divu:                        ; 32 / 16 -> quociente em 0, resto em 2
        lda.b $02,x
        bne ++
        lda.b $00,x
        bmi ++
        lda #$0001
        sta.l $002250
        lda.b $00,x
        sta.l $002251
        lda.b T0
        sta.l $002253
        nop
        nop
        lda.l $002306
        sta.b $00,x
        lda.l $002308
        sta.b $02,x
        lda #$0000
        sta.l $002250
        rtl
++      lda.b $02,x
        ldy #$0010
-       asl.b $00,x
        rol a
        bcs +
        cmp.b T0
        bcc ++
+       sbc.b T0
        inc.b $00,x
++      dey
        bne -
        sta.b $02,x
        rtl

; ---------------------------------------------------------------- 315-5248 (multiplicador) e 315-5250 (comparador)
rt_mult:
        lda.l $429000
        sta.l $002251
        lda.l $429002
        sta.l $002253
        nop
        lda.l $002306
        sta.l $429006
        lda.l $002308
        sta.l $429004
        rtl
rt_cmp1:                        ; $1F1000
        ldx #$2000
        bra +
rt_cmp2:                        ; $1E0000
        ldx #$0000
+       lda.l $428000,x        ; bound1
        sta.b T0
        lda.l $428002,x        ; bound2
        sta.b T1
        lda.b T0
        sec
        sbc.b T1
        bvc +
        eor #$8000
+       bmi +
        lda.b T0               ; T0 > T1: troca
        ldy.b T1
        sta.b T1
        sty.b T0
+       ; T0 = min, T1 = max
        lda.l $428004,x
        sec
        sbc.b T0
        bvc +
        eor #$8000
+       bmi fora
        lda.b T1
        sec
        sbc.l $428004,x
        bvc +
        eor #$8000
+       bmi fora
        lda.l $42800A,x        ; bit atual (1, 2, 4...)
        ora.l $428008,x
        sta.l $428008,x
fora:   lda.l $42800A,x
        asl a
        sta.l $42800A,x
        rtl
rt_cmp1z:
        lda #$0001
        sta.l $42A00A
        dec a
        sta.l $42A008
        rtl
rt_cmp2z:
        lda #$0001
        sta.l $42800A
        dec a
        sta.l $428008
        rtl

; ---------------------------------------------------------------- fim de quadro: papel do i8751 e do VBlank
; comunicacao com o SNES ($0200 = $3200 do lado do SNES)
.DEFINE S_TIQUE  $000200
.DEFINE S_PRONTO $000202
.DEFINE S_LIDO   $000204
.DEFINE S_P1P2   $000206
.DEFINE S_SVC    $000208
.DEFINE S_EST    $000210
.DEFINE S_ULT    $000240        ; ultimo tique visto
.DEFINE S_MONTA  $000242        ; 1 = refazendo um quadro que o SNES ainda nao leu
.DEFINE S_DES    $000244        ; > 0 = SNES desenhando (nao le o estado); quantos quadros podem passar
.DEFINE S_TELA   $000248        ; tela refeita no video: posicao fixa da janela + 1; bit 11 = cena em 4/5 (demonstracao ou final; numero dela nos bits 8-10); bit 8 sem o 11 = SEGA; bit 12 = ranking, bit 13 = palavra completa, bit 14 = titulo, bit 15 = mapa do final
.DEFINE S_SEGA   $00024A        ; quadros desde o comeco da tela da SEGA
.DEFINE S_MUS    $00024C        ; 1 = musica da atracao tocando
.DEFINE S_SOMN   $000250        ; comandos de som postos na fila
.DEFINE S_SOMF   $000260        ; fila de 16 bytes
rt_espera:
rt_quadro:
        lda #0                 ; a ficha troca de tela sem voltar para ca: o aviso do quadro
        sta.l S_MONTA          ; abandonado ficaria ligado e as duas CPUs se esperariam para sempre
        jsl espera_vblank      ; espera o VBlank e recebe os controles
        lda.w $ECD8
        ora.w $ECDA
        ora.w $ECDC
        ora.w $ECDE
        bne +
        lda #$048C
        sta.w $ECD8
        lda #$159D
        sta.w $ECDA
        lda #$26AE
        sta.w $ECDC
        lda #$37BF
        sta.w $ECDE
+       lda.w $ECFC            ; comando de som no byte alto
        and #$FF00
        beq +
        xba
        jsl som_comando
        lda.w $ECFC
        and #$00FF
        sta.w $ECFC
+
        jsl L_2F60
        lda.w $EC18            ; video desligado: a tela refeita acabou
        and #$2000
        bne +
        lda #0
        sta.l S_TELA
+       lda.l S_TELA
        asl a
        bpl +
        jsr titulo
+       lda.l S_TELA
        and #$0900
        cmp #$0100
        bne +
        jsr anima_sega
+       lda.l S_MUS            ; comecou uma partida: a musica da atracao para
        beq +
        lda.w $EC26            ; (bit 15 = menu do Start)
        and #$8100
        bne +
        sta.l S_MUS
        lda #CCALA
        jsl som_comando
+       ; publica o estado do video
        lda.l $420E98
        sta.l S_EST+0
        lda.l $420E90
        sta.l S_EST+2
        lda.l $420E80
        sta.l S_EST+4
        lda.l $420E9A
        sta.l S_EST+6
        lda.l $420E92
        sta.l S_EST+8
        lda.l $420E82
        sta.l S_EST+10
        lda.w $EC18
        xba
        sta.l S_EST+12
        lda.w $EC94
        and #$0003
        tax
        lda.l S_TELA
        bpl +
        ldx #$0004             ; tiles que so existem no SNES
+       bit #$0800             ; cena em 4/5: blocos de ROM encolhidos e, no byte alto, qual delas
        beq +
        and #$0700
        ora #$0005
        tax
        lda #$0000
+       and #$1000             ; ranking de um jogador: texto na posicao original
        beq +
        ldx #$0008
+       lda.l S_TELA           ; SEGA: as cores mudam a cada 2 quadros e tem de mudar juntas
        and #$0900
        cmp #$0100
        bne +
        ldx #$0011
+       txa
        sta.l S_EST+14
        jsr janela
        lda.l S_TELA
        and #$0800
        beq +
        jsr demo
+       lda.l S_PRONTO
        inc a
        sta.l S_PRONTO
        lda #0
        sta.l S_MONTA
        rtl

; janela de 256 pontos dentro dos 320: segue o(s) jogador(es) durante a partida
janela:
        lda.l S_TELA
        beq +
        and #$00FF
        dec a
        sta.l S_EST+16
        rts
+
        lda.w $EC28            ; bytes $EC28/$EC29: jogador 1/2 ativo
        beq jn_meio
        and #$FF00
        beq +
        lda.w $C010
+       sta.b T0
        lda.w $EC28
        and #$00FF
        beq +
        lda.w $C210
        ldx.b T0
        beq jn_um
        clc
        adc.b T0
        ror a
        bra ++
jn_um:
++      sta.b T0
+       lda.b T0
        sec
        sbc #$1000
        clc
        adc.w $ED20
        clc
        adc #8                 ; +$C0 - $B8
        sec
        sbc.l S_EST+16         ; posicao dentro da janela
        ldx #$0000
        cmp #96
        bpl +
        sec
        sbc #96
        cmp #$FFFC
        bcs jn_soma
        lda #$FFFC
        bra jn_soma
+       cmp #161
        bmi jn_fim
        sec
        sbc #160
        cmp #5
        bcc jn_soma
        lda #4
jn_soma:
        clc
        adc.l S_EST+16
        bpl +
        lda #0
+       cmp #65
        bcc +
        lda #64
+       sta.l S_EST+16
jn_fim: rts
jn_meio:
        lda #32
        sta.l S_EST+16
        rts

; ---------------------------------------------------------------- demonstracoes e final: 4/5 da largura (ferramentas/demo.py)
rt_tl_demo:                     ; a fase vai aparecer: e' uma demonstracao?
        lda.w $EC26
        and #$0100
        beq +
        lda.w $ED4A            ; so as fases 0, 2 e 4 tem versao encolhida
        and #$F900
        bne +
        lda.w $ED4A
        cmp #$0600
        bcs +
        lsr a
        and #$0300             ; cenas 0, 1 e 2
        ora #$0800+1
        sta.l S_TELA
+       rtl
rt_tl_fim:                      ; fliperama e rua: cena 3
        lda #$0B00+1
        sta.l S_TELA
        rtl
; A = 4/5 de A, arredondado para baixo (A de -1280 a 2700)
quatro5:
        clc
        adc #1280
        sta.l $002251
        lda #26215             ; 4/5 * 32768
        sta.l $002253
        nop
        nop
        lda.l $002306
        asl a
        lda.l $002308
        rol a
        sec
        sbc #1024
        rts
; refaz a rolagem publicada e o x dos sprites. A imagem anda presa ao mundo: 4/5(mundo) - 4/5(camera), sem tremer
demo:   lda #$0000
        sta.l $002250
        ldx #$0006             ; fundo e depois frente: T0 e T1 ficam com a camera da frente
        jsr dm_cam
        ldx #$0000
        jsr dm_cam
        lda.b T0
        sec
        sbc #$00B8
        sta.b T0               ; mundo = x + T0
        lda #$00B8
        sec
        sbc.b T1
        sta.b T1               ; x novo = 4/5(mundo) + T1
        ldx #$0000
dm_l:   lda.w $0004,x
        bmi dm_fim
        lda.w $0002,x
        bmi dm_prox            ; bit 15: ja foi feito
        and #$01FF
        clc
        adc.b T0
        jsr quatro5
        clc
        adc.b T1
        and #$01FF
        ora #$8000
        sta.w $0002,x
dm_prox:
        txa
        clc
        adc #$0010
        tax
        cpx #$0800
        bcc dm_l
dm_fim: rts
; camada em S_EST+X: T0 = posicao no mundo, T1 = a encolhida
dm_cam: lda #$00C0
        sec
        sbc.l S_EST+0,x
        and #$03FF
        sta.b T0
        lda.l S_EST+4,x        ; paginas: esquerda no nibble 0, direita no 1
        sta.b T2
        and #$0001             ; 1 = a pagina de baixo do mundo aparece em cima
        sta.b T3
        lda.b T0
        cmp #$0200
        lda.b T2
        bcc +
        lsr a
        lsr a
        lsr a
        lsr a
+       and #$000E
        cmp #$000E             ; E e F: fora do mundo, a esquerda
        bne +
        lda #$FFFE
        bra ++
+       cpx #$0000
        beq ++
        sec
        sbc #$0006             ; o fundo comeca na pagina 6
++      xba
        sta.b T2               ; par de paginas * 512
        lda.b T0
        and #$01FF
        clc
        adc.b T2
        sta.b T0
        jsr quatro5
        sta.b T1
        and #$03FF
        eor #$FFFF
        sec
        adc #$00C0
        sta.l S_EST+0,x
        phx
        lda.b T1               ; par que contem a posicao e o seguinte
        xba
        and #$00FE             ; (sinal so' importa ate -1)
        cmp #$0006
        bcc +
        lda #$00FE
+       clc
        adc #$0002
        and #$00FF
        cpx #$0000
        beq +
        ora #$0010
+       tax
        lda.l dm_pag,x
        sta.b T2
        lda.l dm_pag+2,x
        plx
        tay
        lda.b T1
        and #$0200
        beq +
        lda.b T2               ; par impar: ele fica a direita
        sty.b T2
        tay
+       tya                    ; T2 = esquerda, Y = direita
        asl a
        asl a
        asl a
        asl a
        ora.b T2
        sta.b T2               ; paginas de cima
        xba
        ora.b T2
        ldy.b T3
        bne +
        ora #$1100
        bra ++
+       ora #$0011
++      sta.l S_EST+4,x
        rts
dm_pag: .DW $0E, $00, $02, $04, $0E, $0E, 0, 0
        .DW $0E, $06, $08, $0A, $0E, $0E, 0, 0

; ---------------------------------------------------------------- telas refeitas para 256 pontos (ferramentas/telas.py)
rt_tl_abre:                     ; tela da SEGA, no lugar do aviso do FBI
        lda #0
        sta.l S_SEGA
        lda #$0100+33
        bra tl_poe
rt_tl_titulo:
        lda #$4000+33
        bra tl_poe
rt_tl_menu:                     ; menu do Start: o titulo ja' parado
        lda #$6000+33
        sta.l S_TELA
        lda.l S_MUS
        bne +
        lda #1                 ; veio da tela da SEGA: a musica ainda nao tinha comecado
        sta.l S_MUS
        lda #CCALA
        jsl som_comando
        lda #$00C5
        jsl som_comando
+       rtl
rt_tl_bio:
        lda #33
        ldx.b A2               ; a do AX-BATTLER comeca mais a esquerda
        cpx #$64EE
        bne tl_poe
        ldx #PPARA             ; tiles novos da historia
        ldy #PDE
        jsr tl_copia
        lda #18
        bra tl_poe
rt_tl_rank:                     ; um jogador: tudo cabe na esquerda
        lda.w $C180            ; os dois
        bne tl_meio
        lda.w $C08C            ; so o segundo, a direita
        bmi tl_meio
        lda #$1000+1
        bra tl_poe
tl_meio:
        lda #33
tl_poe: sta.l S_TELA
        rtl
rt_tl_mapa:
        jsr tl_final
        bne +
        lda #$8000+33
        sta.l S_TELA
        lda.l TPALM            ; os tiles novos usam copias das paletas do mapa
        sta.b T0
        ldx #$0002
-       phx
        lda.l TPALM+2,x
        tay
        lda.l TPALM,x
        tax
        jsr tl_copia
        pla
        clc
        adc #$0004
        tax
        dec.b T0
        bne -
+       rtl
tl_copia:                       ; paleta em Y -> paleta em X
        lda #$0008
        sta.b T1
-       phx
        tyx
        lda.l $430000,x
        plx
        sta.l $430000,x
        inx
        inx
        iny
        iny
        dec.b T1
        bne -
        rts
tl_final:                       ; Z = mapa do final (as outras fases ficam como sao)
        lda.w $ED4A
        and #$FF00
        cmp #$0400
        rts
rt_tl_fundo:
        jsr tl_final
        bne +
        lda #MAPAF
        bra tl_mapa
rt_tl_cheio:
        jsr tl_final
        bne +
        lda #MAPAC
tl_mapa:
        sta.b A0
        lda #MAPAB
        sta.b A0+2
+       rtl
rt_tl_letra:
        jsr tl_final
        bne +
        lda.b D0
        ora #TXF
        sta.b D0
+       rtl
rt_tl_sega:                     ; "(c) SEGA 1989" 3 colunas para dentro
        lda.b A1
        clc
        adc #6
        sta.b A1
        rtl
rt_tl_logo:                     ; e o logotipo tambem
        lda.b A1
        sec
        sbc #6
        sta.b A1
        rtl

; tela da SEGA: o desenho nao muda; as cores vem prontas de TSEGA (ferramentas/sega.py), 8 palavras a cada 2 quadros
anima_sega:
        lda.l S_SEGA
        bne +
        sta.l S_MUS
        lda #CCALA             ; a musica para quando a tela aparece...
        jsl som_comando
+       lda.l S_SEGA
        cmp #MSEGA
        bne +
        lda #1
        sta.l S_MUS
        lda #$00C5             ; ... e a da escolha de personagem comeca no fim dela (a carga leva um tempo)
        jsl som_comando
+       lda.l S_SEGA
        cmp #ISEGA
        bne +
        lda #CSEGA
        jsl som_comando
+       lda.l S_SEGA
        cmp #NSEGA             ; acabou: fica na ultima imagem, toda preta
        bcs +
        inc a
        sta.l S_SEGA
        dec a
        lsr a
        asl a
        asl a
        asl a
        asl a
        tax
        lda.l TSEGA,x          ; fundo da tela
        sta.l $430000
        ldy #$0008
-       phx
        lda.l TSEGA,x
        pha
        tya                    ; as tres paletas dos tiles do logotipo: iguais
        eor #$0007
        inc a
        and #$0007
        asl a
        tax
        pla
        sta.l $430000+PSEGA,x
        sta.l $430010+PSEGA,x
        sta.l $430020+PSEGA,x
        plx
        inx
        inx
        dey
        bne -
+       rts

; titulo: a lista de sprites ja esta pronta em $40:0000. Letras e sombra trocam de quadro conforme o zoom e se
; aproximam do centro; as letras paradas viram quadros prontos: GOL, DEN e, com oito no lugar, GOLDENAX
titulo: lda #$0000
        sta.l $002250
        stz.b T0               ; mapa das letras paradas
        ldx #$0000
tt_l:   lda.w $0004,x
        bpl +
        jmp tt_fim
+       and #$4000
        beq +
        jmp tt_prox
+       lda.w $000C,x
        cmp #1127
        bne +
        lda #QSOMBRA
        sta.w $000C,x
        stz.b T2
        jmp tt_x
+       sec
        sbc #1046
        cmp #8
        bcc +
        jmp tt_prox
+       sta.b T1
        ldy.b T1
        cpy #$0004             ; ha dois E
        bne +
        lda.w $0002,x
        and #$01FF
        cmp #400
        bcc +
        ldy #$0008
+       lda.l S_TELA
        and #$2000             ; palavra completa: no pulso do fim ela fica como esta
        bne +
        lda.w $0000,x          ; parada = na altura e no zoom finais, com a paleta normal
        cmp #$B180
        bne tt_voa
        lda.w $0008,x
        cmp #$FC80
        bne tt_voa
+       phx
        tya
        asl a
        tax
        lda.l tt_bit,x
        tsb.b T0
        plx
        tya
        inc a
        sta.w $000E,x
tt_voa: lda.w $000A,x
        and #$001F
        asl a
        asl a
        phx
        tax
        lda.l TZOOM+2,x
        sta.b T2
        lda.l TZOOM,x
        plx
        sta.b T3
        lda.b T1               ; letra * 7 niveis + nivel
        asl a
        asl a
        asl a
        sec
        sbc.b T1
        clc
        adc.b T3
        clc
        adc #QLETRA
        sta.w $000C,x
tt_x:   lda.w $0002,x
        and #$01FF
        sta.l $002251
        lda #ESCX
        sta.l $002253
        nop
        nop
        lda.l $002307
        clc
        adc #SOMAX
        clc
        adc.b T2
        and #$01FF
        sta.b T2
        lda.w $0002,x
        and #$FE00
        ora.b T2
        sta.w $0002,x
tt_prox:
        txa
        clc
        adc #$0010
        tax
        cpx #$0400
        bcs tt_fim
        jmp tt_l
tt_bit: .DW 1, 2, 4, 8, 16, 32, 64, 128, 256
tt_fim: lda.b T0
        cmp #$01FF
        bne +
        lda.l S_TELA
        ora #$2000
        sta.l S_TELA
+       ldx #$0000             ; segunda volta: os pedacos prontos. T1 = pedaco + 1 (0 = some)
tt_2:   lda.w $0004,x
        bpl +
        rts
+
        ldy.w $000E,x
        beq tt_2p
        stz.w $000E,x
        lda.b T0
        and #$00FF
        cmp #$00FF
        beq tt_oito
        cpy #$0007
        bcs tt_2p
        cpy #$0004             ; GOL ou DEN
        lda #$0007
        bcc +
        lda #$0038
+       sta.b T2
        and.b T0
        cmp.b T2
        bne tt_2p
        tya
        cmp #1
        beq tt_peca
        cmp #4
        bne tt_some
        lda #2
        bra tt_peca
tt_oito:
        tya
        cmp #9
        bne +
        lda #5
        bra tt_peca
+       cmp #3
        bcs tt_some
        clc
        adc #2
tt_peca:
        asl a
        phx
        tax
        lda.l tt_xis-2,x
        sta.b T2
        lda.l tt_qua-2,x
        plx
        sta.w $000C,x
        lda #$B180
        sta.w $0000,x
        lda.w $0002,x
        and #$FE00
        ora.b T2
        sta.w $0002,x
        bra tt_2p
tt_some:
        lda.w $0004,x
        ora #$4000
        sta.w $0004,x
tt_2p:  txa
        clc
        adc #$0010
        tax
        cpx #$0400
        bcs tt_sai
        jmp tt_2
tt_sai: rts
tt_xis: .DW XPL0, XPL1, XPL2, XPL3, XPL4
tt_qua: .DW QPLACA, QPLACA+1, QPLACA+2, QPLACA+3, QULT

espera_vblank:
-       lda.l S_TIQUE
        cmp.l S_ULT
        beq -
ev_1:   lda.l S_LIDO           ; o SNES ja leu o quadro anterior?
        cmp.l S_PRONTO
        beq ev_ok
        clc                    ; nao: se ainda desenha, este quadro passa sem ser mostrado
        adc.l S_DES            ; e o jogo nao perde velocidade (S_DES = quantos podem passar)
        sec
        sbc.l S_PRONTO
        bmi ev_1
        lda.l S_DES
        beq ev_1
        lda #1
        sta.l S_MONTA
        lda.l S_DES            ; o SNES pode ter terminado neste instante
        bne ev_ok
        lda #0
        sta.l S_MONTA
        bra ev_1
ev_ok:  lda.l S_TIQUE
        sta.l S_ULT
        lda.l S_P1P2
        sta.w $ECD0
        lda.l S_SVC
        sta.w $EC96
        rtl
som_comando:                    ; A = comando: vai para a fila lida pelo SNES
        tay
        lda.l S_SOMN
        and #$000F
        tax
        tya
        sep #$20
        sta.l S_SOMF,x
        rep #$20
        lda.l S_SOMN
        inc a
        sta.l S_SOMN
        rtl
.ENDS
