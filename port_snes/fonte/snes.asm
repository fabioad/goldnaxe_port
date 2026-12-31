; ---------------------------------------------------------------------------
; Golden Axe / SNES - lado da CPU do SNES: video, controles e som
; O codigo e' copiado para $7F:8000 e roda da WRAM (deixa a ROM livre para o SA-1).
; Convencao: M=16, X=16, D=$0000, DBR=$7E
; ---------------------------------------------------------------------------
; comunicacao pela I-RAM ($3200 no SNES = $0200 no SA-1)
.DEFINE C_TIQUE  $3200          ; SNES -> SA-1: contador de VBlank
.DEFINE C_PRONTO $3202          ; SA-1 -> SNES: contador de quadros montados
.DEFINE C_MONTA  $3242          ; SA-1 -> SNES: refazendo o estado, nao ler
.DEFINE C_DES    $3244          ; SNES -> SA-1: desenhando, o estado ja foi lido
.DEFINE C_LIDO   $3204          ; SNES -> SA-1: ultimo quadro lido
.DEFINE C_P1P2   $3206
.DEFINE C_SVC    $3208
.DEFINE C_EST    $3210          ; estado do video: ver est_* em sa1.asm

; memoria baixa (visivel com DBR 0 e $7E)
.DEFINE W      $10
.DEFINE CAM    $12              ; 0 = frente (BG1), 2 = fundo (BG2)
.DEFINE CAML   $14              ; deslocamento na LUT: 0 / $4000
.DEFINE CAMD   $16              ; deslocamento no mapa: 0 / $1000
.DEFINE CHV    $18
.DEFINE COD    $1A
.DEFINE PP     $1C
.DEFINE MEIA   $1E
.DEFINE SL     $20
.DEFINE SRC    $22
.DEFINE DST    $24
.DEFINE TX     $26
.DEFINE TY     $28
.DEFINE CNT    $2A
.DEFINE R1     $2C
.DEFINE R2     $2E
.DEFINE R3     $30
.DEFINE R4     $32
.DEFINE TQ     $34              ; quadros exibidos (carimbo)
.DEFINE BANCO  $36              ; banco de tiles << 12
.DEFINE QN     $38              ; fim da fila de DMA
.DEFINE QI     $3A              ; proximo da fila
.DEFINE PRONTO $3C
.DEFINE BRANCO $3E              ; tela apagada
.DEFINE TUDO   $40              ; redesenhar tudo
.DEFINE CBUF   $42              ; proximo byte livre no buffer de tiles
.DEFINE SLN    $44              ; slots de tile ja usados
.DEFINE PONT   $46              ; ponteiro do relogio
.DEFINE VCOL   $48              ; coluna da varredura
.DEFINE NOAM   $4A
.DEFINE SPX    $4C
.DEFINE SPY    $4E
.DEFINE SPA    $50
.DEFINE SPE    $52
.DEFINE SPR0   $54
.DEFINE REGP   $56
.DEFINE NLIV   $58              ; unidades livres de VRAM de sprite
.DEFINE CGSUJO $5A
.DEFINE VISTO  $5C
.DEFINE TQSOLT $5E
.DEFINE VLIN   $60
.DEFINE R5     $62
.DEFINE R6     $64
.DEFINE R7     $66
.DEFINE R8     $68
.DEFINE PGB    $6A              ; 4 palavras: paginas da camada atual (<<12)
.DEFINE TIQUE  $72
.DEFINE N1     $74              ; rascunho da NMI
.DEFINE N2     $76
.DEFINE N3     $C8
.DEFINE N4     $CA
.DEFINE BRILHO $78
.DEFINE REDTXT $7A
.DEFINE BGVT   $7C

.DEFINE POSX   $80              ; por camada (+CAM): scroll x, y, coluna e linha iniciais desenhadas
.DEFINE POSY   $84
.DEFINE COL0   $88
.DEFINE LIN0   $8C
.DEFINE PGS    $90              ; registro de paginas
.DEFINE EXX    $94
.DEFINE EYY    $98
.DEFINE VX     $9C
.DEFINE ULTT   $9E

.DEFINE VARR   $A0              ; por camada: colunas que faltam conferir com pressa
.DEFINE FORCA  $A4              ; por camada: colunas que faltam redesenhar (as cores mudaram)
.DEFINE VCP    $A8              ; por camada: proxima coluna da varredura
.DEFINE QOTA   $AC
.DEFINE QCUS   $AE              ; custo da fila de DMA (em bytes; o preparo entra na conta)
.DEFINE PRELI  $E0              ; 1 = o estado do proximo quadro ja foi lido
.DEFINE BANCON $E6
.DEFINE MANT   $E2              ; 1 = celula sem tile fica como estava; 0 = fica vazia
.DEFINE PTR    $B0              ; 24 bits
.DEFINE CNF    $B4
.DEFINE CNFD   $B6
.DEFINE LBM    $B8
.DEFINE CNP    $BA
.DEFINE PGANT  $BC
.DEFINE CBS    $C0              ; coluna atual: origem e base no mapa
.DEFINE CBD    $C2
.DEFINE PTR2   $C4
.DEFINE SUJN   $CC              ; tamanho da lista SUJL
.DEFINE PLI    $CE              ; rodizio das metades de paleta
.DEFINE TCI    $EC              ; rodizio das cores do texto
.DEFINE CARC   $EE              ; coluna a carimbar
.DEFINE CNB    $F0
.DEFINE BDEMO  $5000            ; valor de BANCO nas cenas em 4/5
.DEFINE BASE   $F2
.DEFINE CLS    $E8              ; uso do pen 0 no tile: 0, 2 (pouco), 4 (muito)
.DEFINE MELH   $EA
.DEFINE NAPX   12               ; paletas aproximadas: PALH e SLOTH = $80 + indice
.DEFINE APT    $8D20            ; NAPX x 8: pen S16 -> pen do SNES
.DEFINE APS    $8D80            ; NAPX x subpaleta (0-5), $FFFF = livre
.DEFINE APRX   $8D9A            ; quantas ha
.DEFINE APTQ   $8D9C            ; quadro da ultima revisao
.DEFINE APMUD  $8D9E            ; alguma cor mudou desde entao
.DEFINE RMA    $7FB0            ; remapeamento do tile atual: mascaras dos planos 0-1
.DEFINE RMQ    $7FD0            ; planos da linha: ~p0 p0 ~p1 p1 ~p2 p2
.DEFINE RMO    $7FC0
.DEFINE RMT    $7FC8
.DEFINE PFT    $1CC0            ; 128: 1 = ha tiles desta paleta contando com pen 0 = cor de fundo
.DEFINE DVP    $1D40            ; chave PP em exame
.DEFINE DVN    $1D42            ; quadros seguidos em que ela divergiu
.DEFINE FDONO  $7FA8             ; paleta S16 que da a cor de fundo (pen 0 da cena); $FFFF = nenhuma
.DEFINE FCOR   $7FAA
.DEFINE DX     $F4
.DEFINE DY     $F6

.DEFINE FILA   $0200            ; 256 x (vram, origem, banco, tamanho|$8000 = coluna)
.DEFINE SCACHE $0A00            ; 64 x 32: quadro, carimbo, n, unidades
.DEFINE FCACHE $1200            ; quadro -> entrada+1
.DEFINE LIVRES $F800            ; pilha de unidades livres
.DEFINE OAMB   $1700
.DEFINE CGBUF  $1920
.DEFINE SPAL   $1B20            ; 8 x paleta S16 (ou $FFFF)
.DEFINE SPALT  $1B30            ; carimbos
.DEFINE HUSO   $1B40            ; 12 x em uso
.DEFINE HDONO  $1B58            ; 12 x paleta dona (indice em PALH)
.DEFINE TPK    $1B70            ; 8 x (paleta<<8 | trio) + 1
.DEFINE SUJA   $1B80            ; 128: colunas a enviar
.DEFINE HC     $1C00            ; 12 x 16: cores S16 de cada metade
.DEFINE PALH   $8E00            ; 384: chave PP -> metade ($FF = nenhuma)
.DEFINE SLOTH  $8800            ; slot -> metade
; pilha em $1DC0-$1FFF
.DEFINE TMAPA  $2800            ; mapa do BG3
.DEFINE MB     $3000            ; mapas do BG1/BG2 por coluna
.DEFINE SH     $5000            ; palavras S16 correspondentes
.DEFINE TSH    $7000            ; texto S16: 28 x 80 bytes
.DEFINE TMIN   $7900            ; por linha
.DEFINE TMAX   $7940
.DEFINE TSUJ   $7980
.DEFINE TCRUZ  $79C0
.DEFINE BSL    $7A00            ; por faixa: deslocamentos esquerdo e direito
.DEFINE BSR    $7A08
.DEFINE TRAW   $7A10            ; cores S16 em uso no texto
.DEFINE LBUF   $7B00            ; linhas para DMA: 8 x 128
.DEFINE LBN    $7F00
.DEFINE SUJL   $7F10            ; lista das colunas a enviar
.DEFINE HPEN   $7F90            ; 12 x pen que substitui o 0 opaco (0 = nao precisa)
.DEFINE DT     $F8
.DEFINE DS     $FA
.DEFINE DM     $FC
.DEFINE DK     $FE
; ordem na fila de trabalho de fundo (feito enquanto a CPU espera): ver lb_passo
.DEFINE LIBB   $8DA0            ; 12 x byte: metade de paleta a liberar
.DEFINE LBF    $8DB8            ; fase
.DEFINE LBX    $8DBA            ; posicao dentro da fase
.DEFINE LBT    $8DBC            ; TQ do comeco
.DEFINE LBFIM  $8DBE            ; TQ do fim da ultima volta
.DEFINE PEDE   $8DC0            ; ha tile esperando paleta
.DEFINE PEDT   $8DC2            ; desde quando
.DEFINE LBC    $8DC4            ; coluna inicial de cada camada
.DEFINE LBTR   $8DC8            ; 1 = paletas aproximadas em limpeza: nada de alocar
.DEFINE AXP    $8DCA            ; chave PP a aproximar ($FFFF = nenhuma)
.DEFINE AXDK   $8DCC            ; proxima subpaleta a medir
.DEFINE AXDM   $8DCE            ; melhor soma
.DEFINE AXMB   $8DD0            ; e a subpaleta dela
.DEFINE PSC    $8DD4            ; ponteiro do relogio dos quadros de sprite
.DEFINE NOANT  $8DD6            ; bytes de OAM em uso no quadro anterior
.DEFINE VXB    $8DD8
.DEFINE LMUD   $8DDA            ; a linha em exame mudou
.DEFINE LBOLHA $8DDC            ; TQ da ultima contagem de metades livres
.DEFINE PSPT   $8F80            ; paleta S16 (0-63) -> indice*2 em SPAL
.DEFINE NAT    $8DDE            ; entradas da SCACHE em uso * 2
.DEFINE PBASE  $8DEE            ; lista do quadro em montagem em PREV: inicio
.DEFINE PACHA  $8DF4
.DEFINE TFIXO  $8DF8            ; 8 = texto na posicao original, sem ajuste por faixa (ranking de um jogador)
.DEFINE TFMUD  $8DFA            ; TFIXO mudou
.DEFINE ORCSPR 4300             ; quadros de sprite novos por quadro de tela
.DEFINE ADIMAX 3                ; atraso maximo de um sprite, em quadros
; CORJ: 1 = as cores da cena mudam todas no mesmo quadro (tela da SEGA)
.DEFINE CORJ   $8DFC
.DEFINE PX     $8DEC            ; sprite cortado: 0 nao, 1 na esquerda, 2 na direita
.DEFINE PASPE  $8DF2            ; sprite a que PACHA se refere
.DEFINE GQMIN  $8DEA            ; idade minima para despejar
.DEFINE NLQ    $8DE0            ; tamanho de LQ
.DEFINE ATV    $7A50            ; 64 entradas da SCACHE: primeiro as em uso, depois as livres
; retratos da barra de energia, por jogador (+0 / +2): ver retratos
.DEFINE RETP   $7AD0            ; personagem + 1 no mapa de texto (0 = nenhum)
.DEFINE RETX   $7AD4            ; x na tela
.DEFINE RETC   $7AD8            ; personagem + 1 na VRAM
.DEFINE RETL   $7ADC            ; ultima paleta S16
.DEFINE RETA   $7AE0            ; e a do SNES << 9
.DEFINE LINRET 25               ; linha de texto da metade de cima
.DEFINE LQ     $1D80            ; quadros mostrados agora (ate 24)
.DEFINE SUCC   $7FE000          ; quadro -> o que veio depois dele da ultima vez
.DEFINE PREV   $7FF000          ; por posicao na lista: quadro e atributo do desenho anterior
.DEFINE CHAVES $8000            ; slot -> deslocamento na LUT
.DEFINE UNT    $9000            ; 64 x 64: palavra de tile de cada unidade do quadro
.DEFINE CARIM  $A000            ; slot*2 -> carimbo
.DEFINE SRAW   $8C00            ; 8 x 32: cores S16 das paletas de sprite
.DEFINE USO    $8D00
.DEFINE TBUF   $A800            ; tiles convertidos
.DEFINE LSPR   $F000            ; copia da tabela de sprites (128 x 16)
.DEFINE LUT    $7F0000
.DEFINE NSLOT  960
; tempos em bytes de DMA (8 ciclos): o VBlank tem uns 6100
.DEFINE CUSTO  75               ; preparo de um pedido
.DEFINE CUSPAR 350              ; uma unidade de sprite (2 x 128 bytes) com o preparo
.DEFINE CUSCOR 560              ; CGRAM
.DEFINE ORCBG  4300             ; acima disto os tiles de cenario ficam para o quadro seguinte
.DEFINE ORCADI 3800             ; ate aqui pode crescer a fila com quadros adiantados
; prazos, em linhas desde o inicio do VBlank (o quadro tem 262)
.DEFINE LSOBRA 196              ; fim do trabalho adiavel
.DEFINE LADIANTA 200             ; idem, quadros de sprite adiantados
.DEFINE LREMAP 180              ; idem, tiles com cores aproximadas
.DEFINE LTILE  212              ; fim da conversao de tiles

.DEFINE PERFIL $D0              ; so com -D MEDE: linhas gastas por fase
.MACRO FASE
.IFDEF MEDE
        ldx #\1*2
        jsr mede
.ENDIF
.ENDM

.BANK 0 SLOT 0
.SECTION "snes" SEMIFREE
.ACCU 16
.INDEX 16
zero:   .DW 0
nada:   rti
irq:    rti
nmi:    jml $7F0000+nmi2

.ACCU 8
.INDEX 8
reset:
        sei
        clc
        xce
        rep #$38
        ldx #$1FFF
        txs
        lda #$0000
        tcd
        sep #$20
        pha
        plb
        lda #$80
        sta $2100
        stz $4200
        stz $420B
        stz $420C
        lda #$20
        sta $2200              ; SA-1 parado
        stz $2220
        lda #1
        sta $2221
        inc a
        sta $2222
        inc a
        sta $2223
        stz $2224
        lda #$80
        sta $2226
        stz $2228
        lda #$FF
        sta $2229
        ; registradores de video
        ldx #$0001
-       stz $2100,x
        stz $2100,x
        inx
        cpx #$0034
        bne -
        lda #$80
        sta $2115
        lda #$30
        sta $2130
        lda #$E0
        sta $2132
        ; WRAM = 0
        stz $2181
        stz $2182
        stz $2183
        ldx #$8008
        stx $4300
        ldx #zero
        stx $4302
        stz $4304
        ldx #$0000
        stx $4305
        lda #1
        sta $420B
        stx $4305
        sta $420B
        ; VRAM = 0
        ldx #$0000
        stx $2116
        ldx #$1809
        stx $4300
        ldx #zero
        stx $4302
        ldx #$0000
        stx $4305
        sta $420B
        ; fonte
        ldx #$6000
        stx $2116
        ldx #$1801
        stx $4300
        ldx #FONTE&$FFFF
        stx $4302
        lda #FONTE>>16
        sta $4304
        ldx #$2000
        stx $4305
        lda #1
        sta $420B
        ; BW-RAM e I-RAM = 0
        rep #$20
        lda #$0000
        ldx #$07FE
-       sta $3000,x
        dex
        dex
        bpl -
        ldx #$0000
-       sta.l $400000,x
        sta.l $410000,x
        sta.l $420000,x
        sta.l $430000,x
        inx
        inx
        bne -
        ; codigo para a WRAM
        ldx #$0000
-       lda.l $008000,x
        sta.l $7F8000,x
        inx
        inx
        cpx #$8000
        bne -
        jml $7F0000+inicio

inicio:
        sep #$20
        lda #$62
        sta $2101
        lda #$09
        sta $2105
        lda #$71
        sta $2107
        lda #$79
        sta $2108
        lda #$3C
        sta $2109
        stz $210B
        lda #$06
        sta $210C
        lda #$17
        sta $212C
        rep #$20
        lda #sa1_inicio
        sta $2203
        lda #$FFFF
        sta C_P1P2
        lda #$FF00
        sta C_SVC
        jsr som_inicio
        ldx #$17FE
        lda #$0000
-       sta.l SUCC,x
        dex
        dex
        bpl -
        sep #$20
        stz $2200              ; SA-1 roda
        lda #$81
        sta $4200
        lda #$7E
        pha
        plb
        rep #$20
        lda #1
        sta BRANCO
        sta TUDO
        jsr zera_sprites

; ================================================================ laco principal
laco:
        FASE 0
-       lda.b PRELI
        bne +
        jsr som_ocio
        jsr le_estado
        bcc -
+       stz.b PRELI
        FASE 1
        inc.b TQ
        stz.b QN
        stz.b QI
        stz.b QCUS
        stz.w LBN
        lda #TBUF
        sta.b CBUF
        lda.b R8               ; bit 5 = tela ligada
        and #$0020
        bne ligada
        lda.b BRANCO
        bne +
        lda #1
        sta.b BRANCO
        sep #$20
        lda #$80
        sta.l $002100
        rep #$20
+       lda #1
        sta.b TUDO
        lda.b BANCO            ; a demonstracao acabou: a proxima traz os mapas de novo
        cmp #BDEMO
        bne +
        lda #$D000
        sta.b BANCO
+       jsr som
        jmp laco
ligada:
        lda.b BANCON
        cmp.b BANCO
        beq +
        jsr troca_banco
        lda #1
        sta.b TUDO
+       ldx #4                 ; em jogo: ate 4 quadros sem desenho; carregando: 1
        lda.b BRANCO
        beq +
        ldx #1
+       txa
        sta.l C_DES&$FFFF
        jsr sprites
        FASE 2
        jsr som
        lda.b TUDO
        beq +
        jsr recomeca
+       lda.b TUDO
        bne +
        jsr diverge
        bcc +
fx_red:
        lda #33                ; redesenha tudo aos poucos, com o tempo que sobrar
        sta.b FORCA
        sta.b FORCA+2
+       stz.b CAM
        jsr camada
        lda #2
        sta.b CAM
        jsr camada
        FASE 3
        jsr paletas
        FASE 4
        lda.b BRANCO
        beq +
        jsr descarrega
+       jsr texto
        jsr retratos
        lda.b BRANCO
        beq +
        jsr descarrega
+       FASE 5
        lda.b TUDO
        bne +
        jsr sobra
        jsr adianta
+       jsr envia_colunas
        jsr soma_custo
        FASE 6
        lda.b BRANCO
        beq normal
        ; tela apagada: descarrega ja e acende no proximo VBlank
        jsr descarrega
        lda #0
        sta.l C_DES&$FFFF
        lda #1
        sta.b PRONTO
-       lda.b PRONTO
        bne -
        stz.b BRANCO
        stz.b TUDO
        jmp laco
normal: lda #0
        sta.l C_DES&$FFFF
        lda #1
        sta.b PRONTO
-       jsr som_ocio
        lda.l C_MONTA&$FFFF    ; o SA-1 ja comecou outro quadro: o seguinte espera a leitura
        beq +
        lda.l C_DES&$FFFF
        beq +
        lda #0
        sta.l C_DES&$FFFF
+       lda.b PRELI            ; adianta a leitura do proximo estado: o SA-1 nao espera por ela
        bne +
        jsr hora
        cmp #240
        bcs +
        jsr le_estado
        bcc +
        inc.b PRELI
+       jsr fundo
        lda.b PRONTO
        bne -
        FASE 7
        jmp laco
; banco de tiles A. Nas demonstracoes e no final, D0-FF passam a ser os blocos encolhidos da ROM (ferramentas/demo.py)
troca_banco:
        ldx.b BANCO
        sta.b BANCO
        cmp #BDEMO
        beq tb_demo
        cpx #BDEMO
        bcs +
        rts
+       ldx #$0201             ; de volta aos originais
        ldy #$0003
        jsr tb_mapa
        ldx #((BOPACO+1)<<8)|BOPACO
        ldy #(BOPACO3<<8)|(BOPACO+2)
tb_op:  txa
        sta.l $7F0000+tab_op
        tya
        sta.l $7F0000+tab_op+2
        rts
tb_mapa:                        ; X = blocos de D0 e E0, Y = de F0
        php
        sei
        txa
        sep #$20
        sta.l $002221
        xba
        sta.l $002222
        tya
        sta.l $002223
        rep #$20
        plp
        rts
tb_demo:
        ldx #$0401             ; o bloco 4 (em E0) traz os mapas: 32 KB por cena
        ldy #$0003
        jsr tb_mapa
        phb
        lda.l C_EST+14         ; cena no byte alto (0 a 3)
        and #$0100
        beq +
        lda #$8000
+       tax
        lda.l C_EST+14
        and #$0200
        bne +
        ldy #$0000
        lda #$3FFF
        mvn $E0, $41           ; de E0 para 41
        ldy #$6000
        lda #$3FFF
        mvn $E0, $41           ; de E0 para 41
        bra ++
+       ldy #$0000
        lda #$3FFF
        mvn $E1, $41
        ldy #$6000
        lda #$3FFF
        mvn $E1, $41
++      plb
        ldx #$0605
        ldy #$0007
        jsr tb_mapa
        ldx #((BOPD+1)<<8)|BOPD
        ldy #((BOPD+1)<<8)|(BOPD+2)
        bra tb_op
; copia o estado montado pelo SA-1, se houver um novo; carry = copiou
le_nao: clc
        rts
le_estado:
        lda.l C_MONTA&$FFFF
        bne le_nao
        lda.l C_PRONTO&$FFFF
        cmp.b VISTO
        beq le_nao
        pha
        lda.l C_EST+12
        sta.b R8
        lda.l C_EST+14         ; banco de tiles (4 = os das telas refeitas)
        and #$0007
        xba
        asl a
        asl a
        asl a
        asl a
        sta.b BANCON
        lda.l C_EST+14
        and #$0010
        sta.w CORJ
        lda.l C_EST+14
        and #$0008
        cmp.w TFIXO
        beq +
        sta.w TFIXO
        lda #1
        sta.w TFMUD
+       lda.l C_EST+16
        sta.b VX
        lda.l C_EST+0
        sta.b EXX
        lda.l C_EST+2
        sta.b EYY
        lda.l C_EST+4
        sta.b PGS
        lda.l C_EST+6
        sta.b EXX+2
        lda.l C_EST+8
        sta.b EYY+2
        lda.l C_EST+10
        sta.b PGS+2
        ; tabela de sprites (canal 7: o VBlank usa o 0), ate a marca de fim
        ldx #$0000
-
.REPT 4 INDEX I
        lda.l $400004+I*$10,x
        bmi +
.ENDR
        txa
        clc
        adc #$0040
        tax
        cpx #$0800
        bcc -
        ldx #$07C0
+       txa
        clc
        adc #$0040
        pha
        lda #LSPR
        sta.l $002181
        lda #$8000
        sta.l $004370
        lda #$0000
        sta.l $004372
        lda.b 1,s
        sta.l $004375
        sep #$20
        lda #$00
        sta.l $002183
        lda #$40
        sta.l $004374
        lda #$80
        sta.l $00420B
        rep #$20
        lda.w PBASE
        eor #$0800
        clc
        adc #PREV&$FFFF
        sta.l $002181
        lda #$0000
        sta.l $004372
        pla
        sta.l $004375
        sep #$20
        lda #$01
        sta.l $002183
        lda #$80
        sta.l $00420B
        rep #$20
        lda.l C_MONTA&$FFFF    ; o SA-1 recomecou no meio da copia: nao vale
        beq +
        pla
        clc
        rts
+       pla
        sta.b VISTO
        lda.w PBASE
        eor #$0800
        sta.w PBASE
        lda.b VISTO
        sta.l C_LIDO&$FFFF     ; o SA-1 ja pode montar o proximo
        sec
        rts

; linhas desde o inicio do ultimo VBlank -> A
hora:   sep #$20
        lda.l $002137
        lda.l $00213F
        lda.l $00213D
        xba
        lda.l $00213D
        and #$01
        xba
        rep #$20
        clc
        adc #37                ; o VBlank comeca na linha 225
        cmp #262
        bcc +
        sbc #262
+       rts

; trabalho de fundo, enquanto espera
fundo:  lda.w AXP
        bmi +
        jmp ax_passo
+       jmp lb_passo
; com tiles esperando paleta, o fundo tambem anda no tempo que sobra do quadro
fundo_ped:
        lda.w PEDE
        beq fp_ax
        lda.b TQ               ; demorou demais: contenta-se com cores aproximadas
        sec
        sbc.w PEDT
        cmp #24
        bcc +
        lda.b TQ
        sta.w LBFIM
        stz.w PEDE
        rts
+       cmp #8                 ; garante algum progresso
        bcc fp_l
        jsr fundo
fp_l:   jsr hora
        cmp #LSOBRA-20
        bcs +
        jsr fundo
        lda.w PEDE
        bne fp_l
+       rts
fp_ax:  lda.w AXP
        bmi +
        jsr hora
        cmp #LSOBRA-40
        bcs +
        jsr ax_passo
        bra fp_ax
+       rts

; usa o tempo que sobrou do quadro para conferir (ou redesenhar) colunas do cenario
sobra:  jsr fundo_ped
        lda.b TQ
        and #$0001
        asl a
        sta.b CAM              ; alterna a camada que vai primeiro
        lda #1
        sta.b MANT
        jsr sb_cam
        lda.b CAM
        eor #$0002
        sta.b CAM
        jsr sb_cam
        stz.b MANT
        rts
sb_cam: jsr prepara_cam
        ldx.b CAM
        lda.b LIN0,x
        sta.b R6
        lda #3                 ; sem pressa: 2 colunas (mais a de camada)
        sta.b QOTA
sb_l:   jsr hora
        cmp #LSOBRA
        bcs sb_fim
        ldx.b CAM
        lda.b FORCA,x
        ora.b VARR,x
        bne +
        dec.b QOTA
        beq sb_fim
+       jsr var_col
        bra sb_l
sb_fim: rts
; proxima coluna da varredura
var_col:
        ldx.b CAM
        lda.b VCP,x
        clc
        adc.b COL0,x
        sta.b TX
        lda.b VCP,x
        inc a
        cmp #33
        bcc +
        lda #0
+       sta.b VCP,x
        lda.b FORCA,x
        beq +
        dec.b FORCA,x
        jmp coluna
+       stz.b R7
        jsr confere
        ldx.b CAM
        lda.b R7
        beq +
        lda #33                ; achou diferenca: confere todas quanto antes
        sta.b VARR,x
        rts
+       lda.b VARR,x
        beq +
        dec.b VARR,x
+       rts

; custo da fila, para a NMI saber se cabe em um VBlank
soma_custo:
        ldx.b QI
        lda #$0000
        clc
-       cpx.b QN
        bcs sc_fim
        ldy.w FILA+6,x
        bmi sc_par
        adc.w FILA+6,x
        adc #CUSTO
        bra +
sc_par: adc #CUSPAR
+       tay
        txa
        adc #$0008
        tax
        tya
        bra -
sc_fim: sta.b QCUS
        rts
.IFDEF MEDE
mede:   phx                    ; soma a PERFIL,x as linhas desde a ultima chamada
-       lda.b TIQUE
        sta.b $04
        sep #$20
        lda.l $002137
        lda.l $00213F
        lda.l $00213D
        xba
        lda.l $00213D
        and #$01
        xba
        rep #$20
        ldx.b TIQUE
        cpx.b $04
        bne -
        clc
        adc #37                ; linhas desde o inicio do VBlank (225)
        cmp #262
        bcc +
        sbc #262
+       sta.b $02
        txa                    ; TIQUE * 262
        asl a
        sta.b $00
        asl a
        clc
        adc.b $00
        sta.b $00
        txa
        xba
        and #$FF00
        clc
        adc.b $00
        adc.b $02
        plx
        pha
        sec
        sbc.b $E4
        clc
        adc.b PERFIL,x
        sta.b PERFIL,x
        pla
        sta.b $E4
        rts
.ENDIF

; ---------------------------------------------------------------- recomeca caches de tiles e paletas (tela apagada)
recomeca:
        lda.b BRANCO
        bne +
        lda #1
        sta.b BRANCO
        sep #$20
        lda #$80
        sta.l $002100
        rep #$20
+       phb
        pea $0000
        plb
        plb
        stz $2181
        ldx #$8008
        stx $4300
        ldx #zero
        stx $4302
        sep #$20
        lda #$01
        sta $2183
        stz $4304
        ldx #$8000
        stx $4305
        lda #1
        sta $420B
        rep #$20
        plb
        lda #1
        sta.b SLN
        sta.b PONT
        ldx #$0016
-       stz.w HUSO,x
        dex
        dex
        bpl -
        lda #$FFFF
        ldx #$017E
-       sta.w PALH,x
        dex
        dex
        bpl -
        ldx #$007E
-       stz.w SUJA,x
        dex
        dex
        bpl -
        stz.b SUJN
        ldx #NAPX*2-2
        lda #$FFFF
-       sta.w APS,x
        dex
        dex
        bpl -
        stz.w APRX
        sta.w FDONO
        stz.w DVP
        stz.w DVN
        sta.w AXP
        stz.w LBF
        stz.w PEDE
        stz.w LBTR
        lda.b TQ
        sec
        sbc #1000
        sta.w LBFIM
        lda #$FFFF
        ldx #$007E
-       stz.w PFT,x
        dex
        dex
        bpl -
        stz.w FCOR
        stz.w CGBUF
        inc.b CGSUJO
        ldx #$000E
-       stz.w TPK,x
        dex
        dex
        bpl -
        ; texto: forca comparacao diferente
        ldx #$08BE
        lda #$FFFF
-       sta.w TSH,x
        dex
        dex
        bpl -
        rts

; ================================================================ planos de fundo
; entrada: CAM = 0 ou 2
prepara_cam:                    ; CAML, CAMD e paginas da camada CAM
        ldx.b CAM
        beq +
        lda #$4000
        sta.b CAML
        lda #$1000
        sta.b CAMD
        bra ++
+       stz.b CAML
        stz.b CAMD
++      ; paginas: palavra S16 com 4 nibbles
        lda.b PGS,x
        and #$000F
        xba
        asl a
        asl a
        asl a
        asl a
        sta.b PGB
        lda.b PGS,x
        and #$00F0
        xba
        sta.b PGB+2
        lda.b PGS,x
        and #$0F00
        asl a
        asl a
        asl a
        asl a
        sta.b PGB+4
        lda.b PGS,x
        and #$F000
        sta.b PGB+6
        rts
camada: jsr prepara_cam
        ldx.b CAM
        ; posicao na camada
        lda #$00C0
        sec
        sbc.b EXX,x
        clc
        adc.b VX
        and #$03FF
        sta.b POSX,x
        lsr a
        lsr a
        lsr a
        sta.b R5               ; coluna inicial nova
        lda.b EYY,x
        and #$01FF
        sta.b POSY,x
        lsr a
        lsr a
        lsr a
        sta.b R6               ; linha inicial nova
        ; mudou de pagina?
        lda.b PGS,x
        cmp.b PGANT,x
        beq cam_mesma
        sta.b PGANT,x
        lda.b TUDO
        bne cam_tudo
        jsr cam_rola
        ldx.b CAM
        lda.b COL0,x           ; amostra: 3 colunas espalhadas
        clc
        adc #3
        sta.b TX
        stz.b R7
        jsr confere
        lda.b TX
        clc
        adc #13
        sta.b TX
        jsr confere
        lda.b TX
        clc
        adc #13
        sta.b TX
        jsr confere
        lda.b R7
        beq cam_pag
        jmp varre_tudo         ; cenario trocado: tudo de uma vez
cam_pag:
        ldx.b CAM
        lda #33                ; so rolagem: confere aos poucos
        sta.b VARR,x
        rts
cam_mesma:
        lda.b TUDO
        beq cam_rola
cam_tudo:
        stz.b VARR,x
        stz.b FORCA,x
        lda.b R5
        sta.b COL0,x
        sta.b TX
        lda.b R6
        sta.b LIN0,x
        lda #33
        sta.b R7
-       jsr coluna
        inc.b TX
        dec.b R7
        bne -
        rts
cam_rola:
        lda.b R5
        sec
        sbc.b COL0,x
        and #$007F
        beq rola_y
        cmp #$0021
        bcs +
        ; andou para a direita R7 colunas
        sta.b R7
        lda.b COL0,x
        clc
        adc #33
        sta.b TX
        lda.b R5
        sta.b COL0,x
-       jsr coluna
        inc.b TX
        dec.b R7
        bne -
        bra rola_y
+       cmp #$0060
        bcs +
        jmp cam_tudo_x
+
        eor #$007F
        inc a
        sta.b R7
        lda.b R5
        sta.b COL0,x
        sta.b TX
-       jsr coluna
        inc.b TX
        dec.b R7
        bne -
rola_y: ldx.b CAM
        lda.b R6
        sec
        sbc.b LIN0,x
        and #$003F
        beq varre
        cmp #$0006
        bcs +
        sta.b R7
        lda.b LIN0,x
        clc
        adc #29
        sta.b TY
        bra ++
+       cmp #$003B
        bcs +
        jmp cam_tudo_x
+
        eor #$003F
        inc a
        sta.b R7
        lda.b R6
        sta.b TY
++      lda.b R6
        sta.b LIN0,x
-       jsr linha
        inc.b TY
        dec.b R7
        bne -
        bra varre
cam_tudo_x:
        ldx.b CAM
        jmp cam_tudo

; varredura: aqui, 1 coluna por quadro em cada camada; as outras em sobra
varre:  jsr carimba
        lda #1
        sta.b MANT
        jsr var_col
        stz.b MANT
        rts
; renova o carimbo dos tiles de uma coluna visivel
carimba:
        lda.b CAM
        beq +
        lda.b CARC
        inc a
        cmp #33
        bcc ++
        lda #0
++      sta.b CARC
+
carimba_col:
        ldx.b CAM
        lda.b CARC
        clc
        adc.b COL0,x
carimba_x:                      ; coluna A da camada X
        and #$003F
        xba
        lsr a
        lsr a
        cpx #$0000
        beq +
        ora #$1000
+        tay
.REPT 32 INDEX I
        lda.w MB+I*2,y
        and #$03FF
        asl a
        tax
        lda.b TQ
        sta.w CARIM,x
.ENDR
        rts
varre_tudo:
        ldx.b CAM
        lda.b COL0,x
        sta.b TX
        lda #33
        sta.b CNT
-       jsr confere
        inc.b TX
        dec.b CNT
        bne -
        rts

; prepara SRC/DST para (TX, linha TY): X = origem, Y = destino
inicia_coluna:
        lda.b TX
        and #$003F
        asl a
        sta.b CBS              ; coluna * 2 (origem)
        asl a
        asl a
        asl a
        asl a
        asl a
        ora.b CAMD
        sta.b CBD              ; base da coluna no mapa
        rts
; X/Y para a linha TY (0-63) da coluna preparada
posiciona:
        lda.b TY
        and #$0020
        lsr a
        lsr a
        lsr a                  ; 4 se metade de baixo
        sta.b R1
        lda.b TX
        and #$0040
        beq +
        lda #2
+       ora.b R1
        tax
        lda.b PGB,x
        sta.b R1
        lda.b TY
        and #$001F
        asl a
        sta.b R2
        ora.b CBD
        tay
        lda.b R2
        asl a
        asl a
        asl a
        asl a
        asl a
        asl a
        ora.b CBS
        ora.b R1
        tax
        rts

; desenha a coluna TX inteira (29 linhas)
coluna:
        jsr inicia_coluna
        lda.b R6
        and #$003F
        sta.b TY
        lda #29
        sta.b CNT
co_seg: jsr posiciona
        stx.b SRC
        lda.b TY               ; celulas ate a borda da pagina
        and #$001F
        eor #$001F
        inc a
        cmp.b CNT
        bcc +
        lda.b CNT
+       sta.b CNP
        lda.b CNT
        sec
        sbc.b CNP
        sta.b CNT
co_l:   ldx.b SRC
        lda.l $410000,x
        sta.w SH,y
        and #$1FFF
        asl a
        ora.b CAML
        tax
        lda.l LUT,x
        beq co_nova
        sta.w MB,y
        and #$03FF
        asl a
        tax
        lda.b TQ
        sta.w CARIM,x
co_vai: iny
        iny
        lda.b SRC
        clc
        adc #$0080
        sta.b SRC
        dec.b CNP
        bne co_l
        lda.b CNT
        beq co_fora
        lda.b TY
        ora #$001F
        inc a
        and #$003F
        sta.b TY
        bra co_seg
co_fora:
.REPT 3 INDEX I
        lda.b R6
        clc
        adc #29+I
        and #$001F
        asl a
        ora.b CBD
        tay
        lda #$FFFF
        sta.w SH,y
.ENDR
        bra marca
co_nova:
        jsr cel_nova
        bra co_vai
; marca para envio
marca:  lda.b TX
        and #$003F
        ldy.b CAM
        beq +
        ora #$0040
+       tax
        lda.w SUJA,x
        and #$00FF
        bne +
        sep #$20
        inc.w SUJA,x
        txa
        ldx.b SUJN
        sta.w SUJL,x
        rep #$20
        inc.b SUJN
+       rts

; atualiza a linha TY (33 colunas): so as celulas que diferem da sombra; envia se alguma mudou
linha:
        ldx.b CAM
        lda.b COL0,x
        sta.b TX
        lda #33
        sta.b CNT
        stz.w LMUD
li_seg: jsr inicia_coluna
        jsr posiciona
        lda.b TX               ; celulas ate a borda da pagina
        and #$003F
        eor #$003F
        inc a
        cmp.b CNT
        bcc +
        lda.b CNT
+       sta.b CNP
        phx
        asl a
        tax
        lda.l $7F0000+li_tab-2,x
        plx
        jmp li_entra
li_volta:
        lda.b TX
        clc
        adc.b CNP
        sta.b TX
        lda.b CNT
        sec
        sbc.b CNP
        sta.b CNT
        bne li_seg
        lda.w LMUD
        bne +
        rts
+       ; junta a linha do mapa (64 colunas)
        lda.w LBN
        cmp #$0400
        bcc +
        ldx.b CAM              ; sem lugar: redesenha as colunas aos poucos
        lda #33
        sta.b FORCA,x
        rts
+       clc
        adc #LBUF
        sta.b PTR2
        lda.b TY
        and #$001F
        asl a
        ora.b CAMD
        tax
        ldy.b PTR2
.REPT 64 INDEX I
        lda.w MB+I*64,x
        sta.w I*2,y
.ENDR
        lda.w LBN
        clc
        adc #$0080
        sta.w LBN
        lda.b TY
        and #$001F
        asl a
        asl a
        asl a
        asl a
        asl a
        ora #$7000
        ldy.b CAM
        beq +
        ora #$0800
+       sta.b R2
        lda.b PTR2
        sta.b R3
        lda #$0040
        sta.b R4
        jsr enfileira7E
        lda.b R2
        clc
        adc #$0400
        sta.b R2
        lda.b PTR2
        clc
        adc #$0040
        sta.b R3
        lda #$0040
        sta.b R4
        jmp enfileira7E

.MACRO LICEL                    ; 16 bytes
        lda.l $410000+(\1)*2,x
        cmp.w SH+(\1)*$40,y
        beq +
        lda #\1
        jsr li_dif
        nop
+
.ENDM
li_entra:
        dec a
        pha
        rts
li_cel:
.REPT 33 INDEX I
        LICEL 32-I
.ENDR
        jmp li_volta
li_tab:
.REPT 33 INDEX I
        .DW li_cel+(32-I)*16
.ENDR
li_dif: phx                    ; celula A do trecho mudou
        phy
        pha
        asl a
        sta.b R1
        txa
        clc
        adc.b R1
        tax
        pla
        xba
        lsr a
        lsr a
        sta.b R1
        tya
        clc
        adc.b R1
        tay
        inc.w LMUD
        jsr celula
        ply
        plx
        rts

; confere a coluna TX: redesenha o que mudou; R7 <> 0 se achou diferenca
confere:
        jsr inicia_coluna
        lda.b R6
        and #$003F
        sta.b TY
        jsr posiciona
        lda.b TY               ; linhas ate a borda do mapa
        and #$001F
        eor #$001F
        inc a
        cmp #29
        bcc +
        lda #29
+       sta.b CNF
        jsr compara
        bcc fx923
        jmp conf_lento
fx923:
        lda #29
        sbc.b CNF              ; (carry = 0: tira 1 a mais)
        inc a
        beq +
        pha
        lda.b TY
        clc
        adc.b CNF
        and #$003F
        sta.b TY
        jsr posiciona
        pla
        jsr compara
        bcc fx939
        jmp conf_lento
fx939:
+       rts
; compara A (1-29) celulas de $41:X com SH+Y, de baixo para cima; carry = ha diferenca
compara:
        phx
        asl a
        tax
        lda.l $7F0000+cp_tab,x
        plx
        pha
        rts
.MACRO CPCEL                    ; 9 bytes
        lda.l $410000+(\1)*$80,x
        cmp.w SH+(\1)*2,y
        bne cp_dif
.ENDM
cp_a:
.REPT 14 INDEX I
        CPCEL 28-I
.ENDR
        bra cp_b
cp_dif: sec
        rts
cp_b:
.REPT 14 INDEX I
        CPCEL 14-I
.ENDR
        lda.l $410000,x
        cmp.w SH,y
        beq +
        sec
        rts
+       clc
        rts
cp_tab: .DW 0
.REPT 15 INDEX I
        .DW cp_b+(14-I)*9-1
.ENDR
.REPT 14 INDEX I
        .DW cp_a+(13-I)*9-1
.ENDR
conf_lento:
        lda.b R6
        and #$003F
        sta.b TY
        lda #29
        sta.b CNF
        stz.b CNFD
        jsr posiciona
-       lda.l $410000,x
        cmp.w SH,y
        bne cf_dif
        stx.b SRC
cf_vai: dec.b CNF
        beq cf_fim
        inc.b TY
        lda.b TY
        and #$001F
        beq ++
        iny
        iny
        lda.b SRC
        clc
        adc #$0080
        tax
        bra -
++      jsr posiciona
        bra -
cf_dif: stx.b SRC
        jsr celula
        inc.b CNFD
        inc.b R7
        bra cf_vai
cf_fim: lda.b CNFD
        beq +
        jmp marca
+       rts

; uma celula: X = origem em $41, Y = destino; preserva Y
celula:
        lda.l $410000,x
        sta.w SH,y
        and #$1FFF
        asl a
        ora.b CAML
        tax
        lda.l LUT,x
        beq cel_nova
cel_ok: sta.w MB,y
        and #$03FF
        asl a
        tax
        lda.b TQ
        sta.w CARIM,x
        rts
cel_nova:
        stx.b CHV              ; deslocamento na LUT
        phy
        jsr novo_tile
        ply
        cmp #$0000
        bne cel_ok
        ; sem espaco ou sem tempo: tenta de novo na varredura
        ldx.b CAM
        lda #33
        sta.b VARR,x
        lda.b MANT
        bne +
        lda #$0000
        sta.w MB,y
+
        lda.w SH,y
        eor #$FFFF
        sta.w SH,y
        rts

; ---------------------------------------------------------------- tile novo: CHV = (palavra & $1FFF)*2 | camada; devolve palavra do mapa ou 0
novo_tile:
        lda.b BRANCO
        bne +
        lda.b QCUS             ; o VBlank nao comporta mais?
        cmp #ORCBG
        bcs nt_adia
        jsr hora
        cmp #LTILE
        bcc +
nt_adia:
        lda #$0000
        rts
+
        lda.b CHV
        and #$3FFF
        lsr a
        ldx.b BANCO
        cpx #BDEMO
        bne +
        jmp nt_demo
+       sta.b W
        bit #$1000
        beq +
        and #$0FFF
        ora.b BANCO
+       sta.b COD
        tax
nt_cod: lda.l VAZIO,x
        ldx.b CAM
        bne nt_fundo
        stz.b CLS
        and #$0001
        beq +
        lda #$2000             ; tile transparente = slot 0
        jmp nt_grava
nt_fundo:
        and #$0007
        sta.b CLS
        cmp #$0002
        bcc nt_cls             ; nao usa o pen 0
        lda.b W                ; cor do pen 0
        lsr a
        lsr a
        and #$07F0
        tax
        lda.l $430000,x
        and #$7FFF
        sta.b R1
        beq nt_cmpf
        ; ainda nao ha cor de fundo, ou a dona dela saiu da tela?
        ldy.w FDONO
        bmi nt_dono
        lda.w PALH+$80,y
        and.w PALH+$100,y
        and #$00FF
        cmp #$00FF
        bne nt_cmpf
nt_dono:
        txa
        lsr a
        lsr a
        lsr a
        lsr a
        sta.w FDONO
        jsr cor_fundo
nt_cmpf:
        lda.l $430000,x
        and #$7FFF
        cmp.w FCOR
        bne nt_difere
        txa
        lsr a
        lsr a
        lsr a
        lsr a
        tay
        sep #$20
        lda #1
        sta.w PFT,y
        rep #$20
        lda.b CLS
        and #$0001
        beq +
        lda #$0400             ; tile liso da cor de fundo = slot 0
        jmp nt_grava
+       stz.b CLS              ; pen 0 transparente mostra a cor certa
        bra nt_cls
nt_difere:
        sta.b R1
        lda.b CLS
        and #$0001
        beq nt_cls
        jsr solido
        bcc nt_cls
        rts
nt_cls: lda.b CLS
        and #$0006
        sta.b CLS
+       lda.b W
        lsr a
        lsr a
        lsr a
        lsr a
        lsr a
        lsr a
        and #$007F
        ldx.b CAM
        beq +
        ora #$0080
        ldx.b CLS
        cpx #$0004
        bne +
        eor #$0180             ; chave propria para tiles com muito pen 0
+       sta.b PP
        tax
        lda.w PALH,x
        and #$00FF
        cmp #$00FF
        bne +
        lda.w PEDE
        ora.w LBTR
        beq nt_alc
        lda.b BRANCO
        bne nt_alc
        jmp nt_adia
nt_alc: jsr aloca_pal
+       sta.b MEIA
        jsr aloca_slot
        ldx.b SL
        bne +
        lda #$0000
        rts
+       jsr cancela            ; a metade volta a ser usada
        sep #$20
        lda.b MEIA
        sta.w SLOTH,x
        rep #$20
        txa
        asl a
        asl a
        asl a
        asl a
        sta.b R2               ; endereco na VRAM
        lda #$0020
        sta.b R4
        ; origem na ROM
        lda.b COD
        asl a
        asl a
        asl a
        asl a
        asl a
        sta.b R3
        lda.b COD
        xba
        lsr a
        lsr a
        lsr a
        and #$0007
        clc
        adc #BTILES
        sta.b R1
        lda.b COD
        and #$4000
        beq +
        lda #BTNOVO
        sta.b R1
+
        lda.b MEIA
        bit #$0080
        beq +
        jmp nt_remapa
+       lsr a
        bcc nt_par
        jmp nt_impar
nt_par:
        ldx.b CLS
        beq nt_dir
        asl a
        asl a                  ; metade*2 (metade par)
        tax
        lda.w HPEN,x
        bne nt_tapa
nt_dir: jsr enfileira
        jmp nt_mapa
nt_tapa:                        ; fundo em metade baixa: pen 0 vira o pen parecido
        asl a
        tax
        lda.l $7F0000+tp_01,x
        sta.b DM
        lda.l $7F0000+tp_2,x
        sta.b DK
        jsr aponta
        ldx.b CBUF
        ldy #$0010
-       lda [PTR],y
        and #$00FF
        sta.b R1
        lda [PTR2],y
        sta.b R3
        xba
        ora.b R3
        ora.b R1
        eor #$FFFF
        and #$00FF
        sta.b DT               ; pontos com pen 0
        and.b DK
        ora.b R1
        sta.w $0010,x
        lda.b DT
        xba
        ora.b DT
        and.b DM
        ora.b R3
        sta.w $0000,x
        inx
        inx
        iny
        iny
        cpy #$0020
        bne -
        lda.b CBUF
        sta.b R3
        clc
        adc #$0020
        sta.b CBUF
        jsr enfileira7E
        jmp nt_mapa
tp_01:  .DW 0, $00FF, $FF00, $FFFF, 0, $00FF, $FF00, $FFFF
tp_2:   .DW 0, 0, 0, 0, $00FF, $00FF, $00FF, $00FF
aponta: sep #$20
        lda.b R1
        sta.b PTR+2
        sta.b PTR2+2
        rep #$20
        lda.b R3
        sta.b PTR
        sec
        sbc #$0010
        sta.b PTR2
        bcs apt_f
        dec.b PTR2+2           ; (so o byte baixo importa)
apt_f:  rts
nt_impar:                       ; metade de cima da subpaleta: plano 3 ligado
        lda.b CLS
        bne nt_imp2
        lda.b CBUF
        sta.l $002181
        lda.b R3
        sta.l $004372
        lda #16
        sta.l $004375
        sep #$20
        lda #$00
        sta.l $002183
        lda.b R1
        sta.l $004374
        lda #$80
        sta.l $00420B
        rep #$20
        lda.b COD
        xba
        lsr a
        lsr a
        lsr a
        lsr a
        and #$0007
        tax
        lda.b COD
        asl a
        asl a
        asl a
        asl a
        sta.l $004372
        sep #$20
        lda.l $7F0000+tab_op,x
        sta.l $004374
        lda #16
        sta.l $004375
        lda #$80
        sta.l $00420B
        rep #$20
        lda.b CBUF
        sta.b R3
        clc
        adc #$0020
        sta.b CBUF
        jsr enfileira7E
        jmp nt_mapa
tab_op: .DB BOPACO, BOPACO+1, BOPACO+2, BOPACO3, BONOVO
nt_imp2:
        jsr aponta
        ldx.b CBUF
        ldy #$0000
-       lda [PTR],y
        sta.w $0000,x
        inx
        inx
        iny
        iny
        cpy #$0010
        bne -
-       lda [PTR],y
        ora #$FF00
        sta.w $0000,x
        inx
        inx
        iny
        iny
        cpy #$0020
        bne -
+       lda.b CBUF
        sta.b R3
        stx.b CBUF
        jsr enfileira7E
nt_mapa:
        lda.b MEIA
        lsr a
        inc a
        inc a
        xba
        asl a
        asl a
        ora.b SL
        ldx.b CAM
        bne nt_grava
        ora #$2000
nt_grava:
        ldx.b CHV
        sta.l LUT,x
        rts

nt_demo:                        ; demonstracao: a palavra e' so o numero do tile; a paleta vem de PALT
        ldx.b CAM
        beq nd_frente
        clc
        adc #FUNDOD
nd_frente:
        sta.b COD
        tax
        lda.l PALT,x
        and #$00FF
        xba
        lsr a
        lsr a
        sta.b W
        jmp nt_cod

; slot de VRAM para um tile -> SL (0 = nao ha)
aloca_slot:
        stz.b SL
        lda.b CBUF
        cmp #$FE00
        bcs as_cheio
        lda.b QN
        cmp #$0580
        bcc as_ok
as_cheio:
        lda.b BRANCO
        beq as_fim
        phy
        jsr descarrega
        ply
        lda #TBUF
        sta.b CBUF
as_ok:  lda.b SLN
        cmp #NSLOT
        bcs as_relogio
        inc.b SLN
        sta.b SL
as_chv: asl a
        tax
        lda.b CHV
        sta.w CHAVES,x
as_fim: rts
as_relogio:
        ldy #NSLOT
        lda.b PONT
        asl a
        tax
-       inx
        inx
        cpx #NSLOT*2
        bcc +
        ldx #2
+       lda.b TQ
        sec
        sbc.w CARIM,x
        cmp #40
        bcs +
        dey
        bne -
        txa
        lsr a
        sta.b PONT
        rts
+       txa
        lsr a
        sta.b PONT
        sta.b SL
        tay
        jsr esquece_slot
        lda.b SL
        bra as_chv

; ---------------------------------------------------------------- fila de DMA: R2 = VRAM, R3 = origem, R1 = banco, R4 = tamanho
enfileira7E:
        lda #$007E
        sta.b R1
enfileira:
        lda.b R1
        ora #$8000             ; byte alto = $2115
        sta.b R1
        ldx.b QN
        beq en_novo
        bit.b R4
        bmi en_novo
        ; continua o pedido anterior?
        cmp.w FILA-4,x
        bne en_novo
        lda.w FILA-2,x
        bmi en_novo
        lsr a
        clc
        adc.w FILA-8,x
        cmp.b R2
        bne en_novo
        lda.w FILA-2,x
        clc
        adc.w FILA-6,x
        beq en_novo
        cmp.b R3
        bne en_novo
        lda.w FILA-2,x
        clc
        adc.b R4
        cmp #$0801
        bcs en_novo
        sta.w FILA-2,x
        lda.b QCUS
        clc
        adc.b R4
        sta.b QCUS
        rts
en_novo:
        cpx #$0800
        bcs en_fim
        lda.b R2
        sta.w FILA,x
        lda.b R3
        sta.w FILA+2,x
        lda.b R4
        bpl +
        and #$7FFF             ; coluna: $2115 = $81
        sta.w FILA+6,x
        adc.b QCUS             ; (carry = 0: cpx acima)
        adc #CUSTO
        sta.b QCUS
        lda.b R1
        ora #$0100
        bra ++
+       sta.w FILA+6,x
        adc.b QCUS
        adc #CUSTO
        sta.b QCUS
        lda.b R1
++      sta.w FILA+4,x
        txa
        clc
        adc #$0008
        sta.b QN
en_fim: rts

; colunas alteradas -> fila
envia_colunas:
-       ldx.b SUJN
        beq en_fim
        lda.b QN
        cmp #$0800
        bcs en_fim
        dex
        stx.b SUJN
        lda.w SUJL,x
        and #$00FF
        tay
        sep #$20
        lda #0
        sta.w SUJA,y
        rep #$20
        tya
        and #$001F
        ora #$7000
        sta.b R2
        tya
        and #$0020
        asl a
        asl a
        asl a
        asl a
        asl a                  ; +$400
        ora.b R2
        sta.b R2
        tya
        and #$0040
        asl a
        asl a
        asl a
        asl a
        asl a                  ; +$800
        ora.b R2
        sta.b R2
        tya
        asl a
        asl a
        asl a
        asl a
        asl a
        asl a
        clc
        adc #MB
        sta.b R3
        lda #$8040
        sta.b R4
        jsr enfileira7E
        jmp -

; ================================================================ paletas dos planos
; PP = paleta S16 | $80 no fundo; devolve A = metade (0-11)
aloca_pal:
        lda.b PP
        and #$007F
        asl a
        asl a
        asl a
        asl a
        tax                    ; X = cores em $43
        ; chave de tile com pouco pen 0 serve para a de muito se estiver em metade alta (e vice-versa pela comparacao)
        ldy #$0000             ; Y = metade * 2
ap_l:   lda.w HUSO,y
        beq ap_prox
        phy
        tya
        asl a
        asl a
        asl a
        tay
        lda.l $430002,x
        cmp.w HC+2,y
        bne ap_nao
        lda.l $430004,x
        cmp.w HC+4,y
        bne ap_nao
        lda.l $430006,x
        cmp.w HC+6,y
        bne ap_nao
        lda.l $430008,x
        cmp.w HC+8,y
        bne ap_nao
        lda.l $43000A,x
        cmp.w HC+10,y
        bne ap_nao
        lda.l $43000C,x
        cmp.w HC+12,y
        bne ap_nao
        lda.l $43000E,x
        cmp.w HC+14,y
        bne ap_nao
        lda.b CLS
        beq ap_serve           ; pen 0 nao aparece
        lda.l $430000,x
        cmp.w HC,y
        bne ap_nao
        lda.b CLS
        cmp #$0004
        bne ap_serve
        tya
        and #$0010
        beq ap_nao             ; muito pen 0: so metade alta
ap_serve:
        pla
        lsr a
        tax
        sep #$20
        stz.w LIBB,x
        rep #$20
        ldx.b PP
        sep #$20
        sta.w PALH,x
        rep #$20
        rts
ap_nao: ply
ap_prox:
        iny
        iny
        cpy #$0018
        bne ap_l
        ; escolhe uma metade livre
        jsr escolhe
        bcc fx1502
        jmp ap_usa
fx1502:
        lda.b BRANCO
        beq ap_espera
        ; tela apagada: faz tudo agora
        phx
        lda.b TQ
        sta.w PEDT
        inc.w PEDE
-       jsr lb_passo
        bcs -
        plx
        jsr escolhe
        bcc +
        jmp ap_usa
+       lda.b PP
        sta.w AXP
        stz.w AXDK
-       jsr ax_passo
        lda.w AXP
        bpl -
        ldx.b PP
        lda.w PALH,x
        and #$00FF
        rts
ap_espera:
        pla                    ; volta direto para quem chamou novo_tile
        lda.b TQ
        sec
        sbc.w LBFIM
        cmp #40
        bcc +
        lda.b TQ               ; a ultima busca e' velha: pede outra
        sta.w PEDT
        inc.w PEDE
        jmp nt_adia
+       lda.w AXP              ; nao ha metade livre: aproxima (uma paleta por vez)
        bpl +
        lda.b PP
        sta.w AXP
        stz.w AXDK
+       jmp nt_adia
escolhe:
        lda.b CLS
        cmp #$0004
        bne +
        ldy #$0002             ; muito pen 0 colorido: metades altas primeiro
        jsr ap_livre
        bcs ++
        ldy #$0000
        jmp ap_livre
+       ldy #$0000
        jsr ap_livre
        bcs ++
        ldy #$0002
        jmp ap_livre
++      rts
; cor de fundo = pen 0 da paleta em $43:X
cor_fundo:
        lda.l $430000,x
        and #$7FFF
        sta.w FCOR
        lda.l $430000,x
        jsr cor
        sta.w CGBUF
        inc.b CGSUJO
        rts
; tile liso com a cor R1 (diferente do fundo): usa a cor carregada mais proxima; carry = feito, A = palavra do mapa
solido: jsr mira
        lda #$00FF
        sta.b DY
        ldx #$0000
so_l:   lda.w HUSO,x           ; metade em uso?
        beq so_prox
        phx
        txa
        asl a
        asl a
        asl a
        tay
        lda #8
        sta.b R3
        tya
        and #$0010
        bne +
        dec.b R3               ; pen 0 de metade baixa e' transparente
        iny
        iny
+       jsr mp_laco
        plx
so_prox:
        inx
        inx
        cpx #$0018
        bcc so_l
        lda.b DY
        cmp #$00FF
        bne +
        clc
        rts
+       lda.b DX
        and #$00FF
        sta.b MELH
        lda.b MELH
        lsr a
        lsr a
        lsr a
        lsr a
        sta.b MEIA
        jsr aloca_slot
        ldx.b SL
        bne +
        lda #$0000
        sec
        rts
+       jsr cancela            ; a metade volta a ser usada
        sep #$20
        lda.b MEIA
        sta.w SLOTH,x
        rep #$20
        txa
        asl a
        asl a
        asl a
        asl a
        sta.b R2
        lda #$0020
        sta.b R4
        lda.b MELH
        and #$000E
        tax
        lda.l $7F0000+tp_01,x
        sta.b DM
        lda.l $7F0000+tp_2,x
        sta.b DK
        lda.b MEIA
        lsr a
        bcc +
        lda.b DK
        ora #$FF00
        sta.b DK
+       ldx.b CBUF
        stx.b R3
        ldy #$0008
-       lda.b DM
        sta.w $0000,x
        lda.b DK
        sta.w $0010,x
        inx
        inx
        dey
        bne -
        lda.b CBUF
        clc
        adc #$0020
        sta.b CBUF
        jsr enfileira7E
        jsr nt_mapa
        sec
        rts
; distancia entre as cores S16 R1 e R2 -> A
dcor:   lda.b R1
        and #$0F00
        sta.b R3
        lda.b R2
        and #$0F00
        sec
        sbc.b R3
        bpl +
        eor #$FFFF
        inc a
+       xba
        pha
        lda.b R1
        and #$00F0
        sta.b R3
        lda.b R2
        and #$00F0
        sec
        sbc.b R3
        bpl +
        eor #$FFFF
        inc a
+       lsr a
        lsr a
        lsr a
        lsr a
        clc
        adc $01,s
        sta $01,s
        lda.b R1
        and #$000F
        sta.b R3
        lda.b R2
        and #$000F
        sec
        sbc.b R3
        bpl +
        eor #$FFFF
        inc a
+       clc
        adc $01,s
        sta $01,s
        pla
        rts
; aproxima a paleta AXP pela melhor subpaleta, uma parte por chamada
ax_passo:
        lda.w AXP
        bpl +
        rts
+       and #$007F
        asl a
        asl a
        asl a
        asl a
        sta.b PTR2             ; cores em $43
        lda.w AXDK
        bne +
        lda #$7FFF
        sta.w AXDM
        stz.w AXMB
        lda #$0000
+       cmp #$00C0
        bcs ax_mapa
        sta.b DK
        stz.b DS
        ldx.b PTR2
        lda #7
        sta.b DT
-       inx
        inx
        lda.l $430000,x
        sta.b R1
        jsr mais_perto
        clc
        adc.b DS
        cmp.w AXDM
        bcs ax_prox            ; ja passou da melhor
        sta.b DS
        dec.b DT
        bne -
        sta.w AXDM
        lda.b DK
        sta.w AXMB
ax_prox:
        lda.b DK
        clc
        adc #$0020
        sta.w AXDK
        rts
ax_mapa:                        ; todas medidas: mapa das 8 cores
        ldy #$0000
-       lda.w APS,y
        bmi +
        iny
        iny
        cpy #NAPX*2
        bcc -
        ldy #$0000             ; todas ocupadas: divide a primeira
        bra ax_fim
+       sty.b MELH
        inc.w APRX
        lda.b TQ
        sta.w APTQ
        lda.w AXMB
        sta.b DK
        ldx.b PTR2
        stz.b DT
-       lda.l $430000,x
        sta.b R1
        jsr mais_perto
        phx
        lda.b MELH
        asl a
        asl a
        ora.b DT
        tax
        lda.b DX
        sep #$20
        sta.w APT,x
        rep #$20
        plx
        inx
        inx
        inc.b DT
        lda.b DT
        cmp #8
        bne -
        lda.b DK               ; APS guarda 0-5
        lsr a
        lsr a
        lsr a
        lsr a
        lsr a
        ldy.b MELH
        sta.w APS,y
ax_fim: tya
        lsr a
        ora #$0080
        ldx.w AXP
        sep #$20
        sta.w PALH,x
        rep #$20
        jsr cancela_a
        lda #$FFFF
        sta.w AXP
        lda #33                ; os tiles que esperavam
        sta.b VARR
        sta.b VARR+2
        rts
; a metade MEIA (ou as duas de uma aproximada) nao pode mais ser liberada; preserva X
cancela:
        lda.b MEIA
cancela_a:
        and #$00FF
        cmp #$0080
        bcs +
        tay
        sep #$20
        lda #$00
        sta.w LIBB,y
        rep #$20
        rts
+       and #$007F
        asl a
        tay
        lda.w APS,y
        bmi +
        asl a
        tay
        lda #$0000
        sta.w LIBB,y
+       rts
; prepara a distancia ate a cor R1: a tabela DIST tem 16 x |baixo - n| e 16 x |alto - n|
mira:   lda.b R1
        and #$000F
        ora #(DIST>>8)&$FF
        sep #$20
        sta.l $7F0000+mp_r+2
        rep #$20
        lda.b R1
        lsr a
        lsr a
        lsr a
        lsr a
        and #$000F
        ora #((DIST>>8)&$FF)+$10
        sep #$20
        sta.l $7F0000+mp_g+2
        lda.b R1+1
        and #$0F
        ora #(DIST>>8)&$FF
        sta.l $7F0000+mp_b+2
        rep #$20
        rts
; cor de HC mais proxima de R1 na subpaleta DK/32: A = distancia, DX = pen
mais_perto:
        phx
        jsr mira
        lda.b DK               ; metades em uso
        lsr a
        lsr a
        lsr a
        tax
        ldy #$0000
        lda.w HUSO,x
        beq +
        iny
+       lda.w HUSO+2,x
        beq +
        iny
        iny
+       lda.b DK
        cpy #$0002
        beq mp_alta
        inc a                  ; o pen 0 nao serve
        inc a
        cpy #$0001
        bcs +
        lda #$00FF             ; nenhuma
        plx
        rts
+       beq +
        ldx #15                ; as duas
        bra mp_vai
+       ldx #7                 ; so a baixa
        bra mp_vai
mp_alta:
        adc #$000F             ; so a alta (carry = 1)
        ldx #8
mp_vai: stx.b R3
        tay
        lda #$00FF
        sta.b DY
        jsr mp_laco
        lda.b DX
        lsr a
        and #$000F
        sta.b DX
        lda.b DY
        plx
        rts
; R3 cores de HC a partir de Y: menor distancia em DY (que ja traz um limite), posicao em DX
mp_laco:
        sep #$30
-       ldx.w HC,y
mp_r:   lda.l DIST,x
        clc
mp_g:   adc.l DIST+$1000,x
        ldx.w HC+1,y
mp_b:   adc.l DIST,x
        cmp.b DY
        bcs +
        sta.b DY
        sty.b DX
+       iny
        iny
        dec.b R3
        bne -
        rep #$30
        rts
; tile com paleta aproximada: MEIA = $80 + indice, R1:R3 = origem, R2 = VRAM
nt_remapa:
        jsr aponta
        lda.b MEIA
        and #$007F
        pha
        asl a
        tay
        lda.w APS,y
        asl a
        sta.b MEIA             ; subpaleta * 2
        pla
        asl a
        asl a
        asl a
        tay
        ldx #$0000
-       lda.w APT,y
        and #$000F
        asl a
        sta.w RMA,x            ; cor de cada pen * 2
        iny
        inx
        inx
        cpx #$0010
        bne -
        lda.b CLS
        cmp #$0001
        bcs +
        stz.w RMA              ; pen 0 transparente
+       ldy #$0010
nr_lin: lda [PTR2],y           ; planos 0 e 1 de duas linhas
        sta.w RMQ+2
        lda [PTR],y            ; plano 2
        sep #$20
        sta.w RMQ+10
        rep #$20
        iny
        iny
        lda [PTR2],y
        sta.w RMT
        lda [PTR],y
        sep #$20
        sta.w RMQ+11
        lda.w RMQ+3
        sta.w RMQ+6
        lda.w RMT
        sta.w RMQ+3
        lda.w RMT+1
        sta.w RMQ+7
        rep #$20
        phy
        lda.w RMQ+2
        eor #$FFFF
        sta.w RMQ
        lda.w RMQ+6
        eor #$FFFF
        sta.w RMQ+4
        lda.w RMQ+10
        eor #$FFFF
        sta.w RMQ+8
        stz.w RMO
        stz.w RMO+2
        stz.w RMO+4
        stz.w RMO+6
        ldx.w RMA+0
        beq nr_p0
        lda.w RMQ+0
        and.w RMQ+4
        and.w RMQ+8
        beq nr_p0
        jmp (nr_t0,x)
nr_p0:
        ldx.w RMA+2
        beq nr_p1
        lda.w RMQ+2
        and.w RMQ+4
        and.w RMQ+8
        beq nr_p1
        jmp (nr_t1,x)
nr_p1:
        ldx.w RMA+4
        beq nr_p2
        lda.w RMQ+0
        and.w RMQ+6
        and.w RMQ+8
        beq nr_p2
        jmp (nr_t2,x)
nr_p2:
        ldx.w RMA+6
        beq nr_p3
        lda.w RMQ+2
        and.w RMQ+6
        and.w RMQ+8
        beq nr_p3
        jmp (nr_t3,x)
nr_p3:
        ldx.w RMA+8
        beq nr_p4
        lda.w RMQ+0
        and.w RMQ+4
        and.w RMQ+10
        beq nr_p4
        jmp (nr_t4,x)
nr_p4:
        ldx.w RMA+10
        beq nr_p5
        lda.w RMQ+2
        and.w RMQ+4
        and.w RMQ+10
        beq nr_p5
        jmp (nr_t5,x)
nr_p5:
        ldx.w RMA+12
        beq nr_p6
        lda.w RMQ+0
        and.w RMQ+6
        and.w RMQ+10
        beq nr_p6
        jmp (nr_t6,x)
nr_p6:
        ldx.w RMA+14
        beq nr_p7
        lda.w RMQ+2
        and.w RMQ+6
        and.w RMQ+10
        beq nr_p7
        jmp (nr_t7,x)
nr_p7:
        ldx.b CBUF
        sep #$20
        lda.w RMO
        sta.w $0000,x
        lda.w RMO+2
        sta.w $0001,x
        lda.w RMO+1
        sta.w $0002,x
        lda.w RMO+3
        sta.w $0003,x
        lda.w RMO+4
        sta.w $0010,x
        lda.w RMO+6
        sta.w $0011,x
        lda.w RMO+5
        sta.w $0012,x
        lda.w RMO+7
        sta.w $0013,x
        rep #$20
        inx
        inx
        inx
        inx
        stx.b CBUF
        ply
        iny
        iny
        cpy #$0020
        beq +
        jmp nr_lin
+       lda.b CBUF
        sec
        sbc #$0010
        sta.b CBUF
        lda.b CBUF
        sta.b R3
        clc
        adc #$0020
        sta.b CBUF
        jsr enfileira7E
        jmp nt_mapa

; um desvio por pen: soma o pen aos planos da cor dele
nr_t0: .DW 0, nr_c0_1, nr_c0_2, nr_c0_3, nr_c0_4, nr_c0_5, nr_c0_6, nr_c0_7, nr_c0_8, nr_c0_9, nr_c0_10, nr_c0_11, nr_c0_12, nr_c0_13, nr_c0_14, nr_c0_15
nr_c0_1:
        tsb.w RMO+0
        jmp nr_p0
nr_c0_2:
        tsb.w RMO+2
        jmp nr_p0
nr_c0_3:
        tsb.w RMO+0
        tsb.w RMO+2
        jmp nr_p0
nr_c0_4:
        tsb.w RMO+4
        jmp nr_p0
nr_c0_5:
        tsb.w RMO+0
        tsb.w RMO+4
        jmp nr_p0
nr_c0_6:
        tsb.w RMO+2
        tsb.w RMO+4
        jmp nr_p0
nr_c0_7:
        tsb.w RMO+0
        tsb.w RMO+2
        tsb.w RMO+4
        jmp nr_p0
nr_c0_8:
        tsb.w RMO+6
        jmp nr_p0
nr_c0_9:
        tsb.w RMO+0
        tsb.w RMO+6
        jmp nr_p0
nr_c0_10:
        tsb.w RMO+2
        tsb.w RMO+6
        jmp nr_p0
nr_c0_11:
        tsb.w RMO+0
        tsb.w RMO+2
        tsb.w RMO+6
        jmp nr_p0
nr_c0_12:
        tsb.w RMO+4
        tsb.w RMO+6
        jmp nr_p0
nr_c0_13:
        tsb.w RMO+0
        tsb.w RMO+4
        tsb.w RMO+6
        jmp nr_p0
nr_c0_14:
        tsb.w RMO+2
        tsb.w RMO+4
        tsb.w RMO+6
        jmp nr_p0
nr_c0_15:
        tsb.w RMO+0
        tsb.w RMO+2
        tsb.w RMO+4
        tsb.w RMO+6
        jmp nr_p0
nr_t1: .DW 0, nr_c1_1, nr_c1_2, nr_c1_3, nr_c1_4, nr_c1_5, nr_c1_6, nr_c1_7, nr_c1_8, nr_c1_9, nr_c1_10, nr_c1_11, nr_c1_12, nr_c1_13, nr_c1_14, nr_c1_15
nr_c1_1:
        tsb.w RMO+0
        jmp nr_p1
nr_c1_2:
        tsb.w RMO+2
        jmp nr_p1
nr_c1_3:
        tsb.w RMO+0
        tsb.w RMO+2
        jmp nr_p1
nr_c1_4:
        tsb.w RMO+4
        jmp nr_p1
nr_c1_5:
        tsb.w RMO+0
        tsb.w RMO+4
        jmp nr_p1
nr_c1_6:
        tsb.w RMO+2
        tsb.w RMO+4
        jmp nr_p1
nr_c1_7:
        tsb.w RMO+0
        tsb.w RMO+2
        tsb.w RMO+4
        jmp nr_p1
nr_c1_8:
        tsb.w RMO+6
        jmp nr_p1
nr_c1_9:
        tsb.w RMO+0
        tsb.w RMO+6
        jmp nr_p1
nr_c1_10:
        tsb.w RMO+2
        tsb.w RMO+6
        jmp nr_p1
nr_c1_11:
        tsb.w RMO+0
        tsb.w RMO+2
        tsb.w RMO+6
        jmp nr_p1
nr_c1_12:
        tsb.w RMO+4
        tsb.w RMO+6
        jmp nr_p1
nr_c1_13:
        tsb.w RMO+0
        tsb.w RMO+4
        tsb.w RMO+6
        jmp nr_p1
nr_c1_14:
        tsb.w RMO+2
        tsb.w RMO+4
        tsb.w RMO+6
        jmp nr_p1
nr_c1_15:
        tsb.w RMO+0
        tsb.w RMO+2
        tsb.w RMO+4
        tsb.w RMO+6
        jmp nr_p1
nr_t2: .DW 0, nr_c2_1, nr_c2_2, nr_c2_3, nr_c2_4, nr_c2_5, nr_c2_6, nr_c2_7, nr_c2_8, nr_c2_9, nr_c2_10, nr_c2_11, nr_c2_12, nr_c2_13, nr_c2_14, nr_c2_15
nr_c2_1:
        tsb.w RMO+0
        jmp nr_p2
nr_c2_2:
        tsb.w RMO+2
        jmp nr_p2
nr_c2_3:
        tsb.w RMO+0
        tsb.w RMO+2
        jmp nr_p2
nr_c2_4:
        tsb.w RMO+4
        jmp nr_p2
nr_c2_5:
        tsb.w RMO+0
        tsb.w RMO+4
        jmp nr_p2
nr_c2_6:
        tsb.w RMO+2
        tsb.w RMO+4
        jmp nr_p2
nr_c2_7:
        tsb.w RMO+0
        tsb.w RMO+2
        tsb.w RMO+4
        jmp nr_p2
nr_c2_8:
        tsb.w RMO+6
        jmp nr_p2
nr_c2_9:
        tsb.w RMO+0
        tsb.w RMO+6
        jmp nr_p2
nr_c2_10:
        tsb.w RMO+2
        tsb.w RMO+6
        jmp nr_p2
nr_c2_11:
        tsb.w RMO+0
        tsb.w RMO+2
        tsb.w RMO+6
        jmp nr_p2
nr_c2_12:
        tsb.w RMO+4
        tsb.w RMO+6
        jmp nr_p2
nr_c2_13:
        tsb.w RMO+0
        tsb.w RMO+4
        tsb.w RMO+6
        jmp nr_p2
nr_c2_14:
        tsb.w RMO+2
        tsb.w RMO+4
        tsb.w RMO+6
        jmp nr_p2
nr_c2_15:
        tsb.w RMO+0
        tsb.w RMO+2
        tsb.w RMO+4
        tsb.w RMO+6
        jmp nr_p2
nr_t3: .DW 0, nr_c3_1, nr_c3_2, nr_c3_3, nr_c3_4, nr_c3_5, nr_c3_6, nr_c3_7, nr_c3_8, nr_c3_9, nr_c3_10, nr_c3_11, nr_c3_12, nr_c3_13, nr_c3_14, nr_c3_15
nr_c3_1:
        tsb.w RMO+0
        jmp nr_p3
nr_c3_2:
        tsb.w RMO+2
        jmp nr_p3
nr_c3_3:
        tsb.w RMO+0
        tsb.w RMO+2
        jmp nr_p3
nr_c3_4:
        tsb.w RMO+4
        jmp nr_p3
nr_c3_5:
        tsb.w RMO+0
        tsb.w RMO+4
        jmp nr_p3
nr_c3_6:
        tsb.w RMO+2
        tsb.w RMO+4
        jmp nr_p3
nr_c3_7:
        tsb.w RMO+0
        tsb.w RMO+2
        tsb.w RMO+4
        jmp nr_p3
nr_c3_8:
        tsb.w RMO+6
        jmp nr_p3
nr_c3_9:
        tsb.w RMO+0
        tsb.w RMO+6
        jmp nr_p3
nr_c3_10:
        tsb.w RMO+2
        tsb.w RMO+6
        jmp nr_p3
nr_c3_11:
        tsb.w RMO+0
        tsb.w RMO+2
        tsb.w RMO+6
        jmp nr_p3
nr_c3_12:
        tsb.w RMO+4
        tsb.w RMO+6
        jmp nr_p3
nr_c3_13:
        tsb.w RMO+0
        tsb.w RMO+4
        tsb.w RMO+6
        jmp nr_p3
nr_c3_14:
        tsb.w RMO+2
        tsb.w RMO+4
        tsb.w RMO+6
        jmp nr_p3
nr_c3_15:
        tsb.w RMO+0
        tsb.w RMO+2
        tsb.w RMO+4
        tsb.w RMO+6
        jmp nr_p3
nr_t4: .DW 0, nr_c4_1, nr_c4_2, nr_c4_3, nr_c4_4, nr_c4_5, nr_c4_6, nr_c4_7, nr_c4_8, nr_c4_9, nr_c4_10, nr_c4_11, nr_c4_12, nr_c4_13, nr_c4_14, nr_c4_15
nr_c4_1:
        tsb.w RMO+0
        jmp nr_p4
nr_c4_2:
        tsb.w RMO+2
        jmp nr_p4
nr_c4_3:
        tsb.w RMO+0
        tsb.w RMO+2
        jmp nr_p4
nr_c4_4:
        tsb.w RMO+4
        jmp nr_p4
nr_c4_5:
        tsb.w RMO+0
        tsb.w RMO+4
        jmp nr_p4
nr_c4_6:
        tsb.w RMO+2
        tsb.w RMO+4
        jmp nr_p4
nr_c4_7:
        tsb.w RMO+0
        tsb.w RMO+2
        tsb.w RMO+4
        jmp nr_p4
nr_c4_8:
        tsb.w RMO+6
        jmp nr_p4
nr_c4_9:
        tsb.w RMO+0
        tsb.w RMO+6
        jmp nr_p4
nr_c4_10:
        tsb.w RMO+2
        tsb.w RMO+6
        jmp nr_p4
nr_c4_11:
        tsb.w RMO+0
        tsb.w RMO+2
        tsb.w RMO+6
        jmp nr_p4
nr_c4_12:
        tsb.w RMO+4
        tsb.w RMO+6
        jmp nr_p4
nr_c4_13:
        tsb.w RMO+0
        tsb.w RMO+4
        tsb.w RMO+6
        jmp nr_p4
nr_c4_14:
        tsb.w RMO+2
        tsb.w RMO+4
        tsb.w RMO+6
        jmp nr_p4
nr_c4_15:
        tsb.w RMO+0
        tsb.w RMO+2
        tsb.w RMO+4
        tsb.w RMO+6
        jmp nr_p4
nr_t5: .DW 0, nr_c5_1, nr_c5_2, nr_c5_3, nr_c5_4, nr_c5_5, nr_c5_6, nr_c5_7, nr_c5_8, nr_c5_9, nr_c5_10, nr_c5_11, nr_c5_12, nr_c5_13, nr_c5_14, nr_c5_15
nr_c5_1:
        tsb.w RMO+0
        jmp nr_p5
nr_c5_2:
        tsb.w RMO+2
        jmp nr_p5
nr_c5_3:
        tsb.w RMO+0
        tsb.w RMO+2
        jmp nr_p5
nr_c5_4:
        tsb.w RMO+4
        jmp nr_p5
nr_c5_5:
        tsb.w RMO+0
        tsb.w RMO+4
        jmp nr_p5
nr_c5_6:
        tsb.w RMO+2
        tsb.w RMO+4
        jmp nr_p5
nr_c5_7:
        tsb.w RMO+0
        tsb.w RMO+2
        tsb.w RMO+4
        jmp nr_p5
nr_c5_8:
        tsb.w RMO+6
        jmp nr_p5
nr_c5_9:
        tsb.w RMO+0
        tsb.w RMO+6
        jmp nr_p5
nr_c5_10:
        tsb.w RMO+2
        tsb.w RMO+6
        jmp nr_p5
nr_c5_11:
        tsb.w RMO+0
        tsb.w RMO+2
        tsb.w RMO+6
        jmp nr_p5
nr_c5_12:
        tsb.w RMO+4
        tsb.w RMO+6
        jmp nr_p5
nr_c5_13:
        tsb.w RMO+0
        tsb.w RMO+4
        tsb.w RMO+6
        jmp nr_p5
nr_c5_14:
        tsb.w RMO+2
        tsb.w RMO+4
        tsb.w RMO+6
        jmp nr_p5
nr_c5_15:
        tsb.w RMO+0
        tsb.w RMO+2
        tsb.w RMO+4
        tsb.w RMO+6
        jmp nr_p5
nr_t6: .DW 0, nr_c6_1, nr_c6_2, nr_c6_3, nr_c6_4, nr_c6_5, nr_c6_6, nr_c6_7, nr_c6_8, nr_c6_9, nr_c6_10, nr_c6_11, nr_c6_12, nr_c6_13, nr_c6_14, nr_c6_15
nr_c6_1:
        tsb.w RMO+0
        jmp nr_p6
nr_c6_2:
        tsb.w RMO+2
        jmp nr_p6
nr_c6_3:
        tsb.w RMO+0
        tsb.w RMO+2
        jmp nr_p6
nr_c6_4:
        tsb.w RMO+4
        jmp nr_p6
nr_c6_5:
        tsb.w RMO+0
        tsb.w RMO+4
        jmp nr_p6
nr_c6_6:
        tsb.w RMO+2
        tsb.w RMO+4
        jmp nr_p6
nr_c6_7:
        tsb.w RMO+0
        tsb.w RMO+2
        tsb.w RMO+4
        jmp nr_p6
nr_c6_8:
        tsb.w RMO+6
        jmp nr_p6
nr_c6_9:
        tsb.w RMO+0
        tsb.w RMO+6
        jmp nr_p6
nr_c6_10:
        tsb.w RMO+2
        tsb.w RMO+6
        jmp nr_p6
nr_c6_11:
        tsb.w RMO+0
        tsb.w RMO+2
        tsb.w RMO+6
        jmp nr_p6
nr_c6_12:
        tsb.w RMO+4
        tsb.w RMO+6
        jmp nr_p6
nr_c6_13:
        tsb.w RMO+0
        tsb.w RMO+4
        tsb.w RMO+6
        jmp nr_p6
nr_c6_14:
        tsb.w RMO+2
        tsb.w RMO+4
        tsb.w RMO+6
        jmp nr_p6
nr_c6_15:
        tsb.w RMO+0
        tsb.w RMO+2
        tsb.w RMO+4
        tsb.w RMO+6
        jmp nr_p6
nr_t7: .DW 0, nr_c7_1, nr_c7_2, nr_c7_3, nr_c7_4, nr_c7_5, nr_c7_6, nr_c7_7, nr_c7_8, nr_c7_9, nr_c7_10, nr_c7_11, nr_c7_12, nr_c7_13, nr_c7_14, nr_c7_15
nr_c7_1:
        tsb.w RMO+0
        jmp nr_p7
nr_c7_2:
        tsb.w RMO+2
        jmp nr_p7
nr_c7_3:
        tsb.w RMO+0
        tsb.w RMO+2
        jmp nr_p7
nr_c7_4:
        tsb.w RMO+4
        jmp nr_p7
nr_c7_5:
        tsb.w RMO+0
        tsb.w RMO+4
        jmp nr_p7
nr_c7_6:
        tsb.w RMO+2
        tsb.w RMO+4
        jmp nr_p7
nr_c7_7:
        tsb.w RMO+0
        tsb.w RMO+2
        tsb.w RMO+4
        jmp nr_p7
nr_c7_8:
        tsb.w RMO+6
        jmp nr_p7
nr_c7_9:
        tsb.w RMO+0
        tsb.w RMO+6
        jmp nr_p7
nr_c7_10:
        tsb.w RMO+2
        tsb.w RMO+6
        jmp nr_p7
nr_c7_11:
        tsb.w RMO+0
        tsb.w RMO+2
        tsb.w RMO+6
        jmp nr_p7
nr_c7_12:
        tsb.w RMO+4
        tsb.w RMO+6
        jmp nr_p7
nr_c7_13:
        tsb.w RMO+0
        tsb.w RMO+4
        tsb.w RMO+6
        jmp nr_p7
nr_c7_14:
        tsb.w RMO+2
        tsb.w RMO+4
        tsb.w RMO+6
        jmp nr_p7
nr_c7_15:
        tsb.w RMO+0
        tsb.w RMO+2
        tsb.w RMO+4
        tsb.w RMO+6
        jmp nr_p7
; paletas que dividiam a metade (ou a cor de fundo) e deixaram de ser iguais; carry = precisa redesenhar
diverge:
        lda #$0043
        sta.b PTR+2
        sta.b PTR2+2
        lda #32
        sta.b DK
        ldy.w DVP
dv_l:   lda.w PALH,y
        and #$00FF
        cmp #$0080
        bcc +
        jsr dv_solta           ; sem metade ou aproximada
        bcc dv_ok
        bra dv_age             ; nada a perder: refaz logo
+       jsr dv_testa
        bcc dv_ok
        sty.w DVP
        inc.w DVN
        lda.w DVN
        cmp #6
        bcs dv_age
        clc
        rts
dv_ok:  stz.w DVN
        iny
        cpy #$0180
        bcc +
        ldy #$0000
+       dec.b DK
        bne dv_l
        sty.w DVP
        clc
        rts
dv_age: ldy #$0000             ; trata todas as divergentes de uma vez
-       lda.w PALH,y
        and #$00FF
        cmp #$0080
        bcc ++
        jsr dv_solta
        bcc +
        bra dv_esq
++      jsr dv_testa
        bcc +
dv_esq: jsr esquece_paleta
+       iny
        cpy #$0180
        bcc -
        stz.w DVN
        sec
        rts
; chave Y sem metade: os tiles lisos dela podem contar com uma cor de fundo que ja mudou; carry = divergiu
dv_solta:
        cmp #$00FF
        bne +
        tya
        and #$0180
        cmp #$0080
        bne +
        tya
        and #$007F
        sta.b R1
        asl a
        asl a
        asl a
        asl a
        sta.b PTR
        bra dv_fundo
+       clc
        rts
; chave Y com metade A: carry = divergiu
dv_testa:
        asl a
        tax
        tya
        and #$007F
        sta.b R1
        asl a
        asl a
        asl a
        asl a
        sta.b PTR
        lda.w HDONO,x
        and #$007F
        cmp.b R1
        beq dv_fundo
        asl a
        asl a
        asl a
        asl a
        sta.b PTR2
        phy
        ldy #$000E
-       lda [PTR],y
        cmp [PTR2],y
        bne dv_dif
        dey
        dey
        bne -
        ply
dv_fundo:
        ldx.b R1
        lda.w PFT,x
        and #$00FF
        beq +
        lda [PTR]
        and #$7FFF
        cmp.w FCOR
        beq +
        sec
        rts
+       clc
        rts
dv_dif: ply
        sec
        rts
esquece_paleta:
        phy
        ldx.b R1
        sep #$20
        lda #$00
        sta.w PFT,x
        lda #$FF
        sta.w PALH,x
        sta.w PALH+$80,x
        sta.w PALH+$100,x
        rep #$20
        txa
        xba
        lsr a
        tax
        ldy #64
        lda #$0000
-       sta.l LUT,x
        sta.l LUT+$4000,x
        inx
        inx
        dey
        bne -
        ply
        rts
ap_usa: ; Y = metade * 2
        lda #1
        sta.w HUSO,y
        lda.b PP
        sta.w HDONO,y
        phy
        jsr copia_metade
        pla
        lsr a
        ldx.b PP
        sep #$20
        sta.w PALH,x
        rep #$20
        rts
ap_livre:                       ; procura a partir de Y, de 4 em 4; carry = achou
-       lda.w HUSO,y
        beq +
        tya
        clc
        adc #$0004
        tay
        cpy #$0018
        bcc -
        clc
        rts
+       sec
        rts

; copia as 8 cores de $43:X para a metade Y/2 (HC e CGRAM)
copia_metade:
        tya
        and #$0002
        asl a
        asl a
        asl a
        sta.b R1               ; +16 se metade alta
        tya
        and #$001C
        asl a
        asl a
        asl a                  ; subpaleta * 32
        ora.b R1
        clc
        adc #CGBUF+64
        sta.b R2
        tya
        asl a
        asl a
        asl a
        clc
        adc #HC
        tay
        lda #8
        sta.b R3
-       lda.l $430000,x
        sta.w $0000,y
        jsr cor
        phx
        ldx.b R2
        sta.w $0000,x
        plx
        inc.b R2
        inc.b R2
        inx
        inx
        iny
        iny
        dec.b R3
        bne -
        inc.b CGSUJO
        ; pen mais parecido com o 0, para o fundo em metade baixa (la o pen 0 seria transparente)
        tya
        sec
        sbc #HC+16
        tay                    ; Y = metade*16
        lsr a
        lsr a
        lsr a
        tax
        stz.w HPEN,x
        lda #$7FFF
        sta.b DM
        lda #7
        sta.b DK
        iny
        iny
-       lda.w HC,y
        sta.b R1
        phy
        tya
        and #$FFF0
        tay
        lda.w HC,y
        sta.b R2
        ply
        jsr dcor
        sta.b DS
        lda.b DS
        cmp.b DM
        bcs +
        sta.b DM
        tya                    ; pen = (Y & 15) / 2
        and #$000F
        lsr a
        sta.w HPEN,x
+       iny
        iny
        dec.b DK
        bne -
        rts

; cor S16 (xBGRbbbbggggrrrr) -> SNES; usa R1
cor:    phx
        sta.b R1
        and #$00FF
        asl a
        tax
        lda.l CORB,x
        pha
        lda.b R1+1
        and #$00FF
        asl a
        tax
        pla
        ora.l CORA,x
        plx
        rts

; ---------------------------------------------------------------- trabalho de fundo
; Uma volta: carimba tudo o que esta a vista, ve quais metades de paleta sobraram, esquece os tiles
; delas e as libera; se havia paletas aproximadas, esquece-as para tentar as cores exatas.
; Cada chamada faz uma parte (ate umas 10 linhas); carry = ainda ha o que fazer.
lb_passo:
        ldx.w LBF
        jmp (lb_tab,x)
lb_tab: .DW lb_ocioso, lb_carimba, lb_uso, lb_decide, lb_pal, lb_slots, lb_solta, lb_apal, lb_aslots
lb_ocioso:
        lda.w PEDE
        bne lb_vai
        lda.b TQ
        sec
        sbc.w LBFIM
        cmp #30
        bcc lb_nada
        lda.w APRX
        beq +
        lda.b TQ
        sec
        sbc.w APTQ
        cmp #96
        bcs lb_vai
+       lda.b TQ
        sec
        sbc.w LBOLHA
        cmp #12
        bcc lb_nada
        lda.b TQ
        sta.w LBOLHA
        ldy #$0000             ; menos de 2 metades livres?
        ldx #$0016
-       lda.w HUSO,x
        bne +
        iny
+       dex
        dex
        bpl -
        cpy #$0002
        bcc lb_vai
lb_nada:
        clc
        rts
lb_vai: lda.b TQ
        sta.w LBT
        lda.b COL0
        sta.w LBC
        lda.b COL0+2
        sta.w LBC+2
        stz.w LBX
lb_seg: inc.w LBF
        inc.w LBF
        sec
        rts
lb_carimba:
        ldx #$0000
        lda.w LBX
        cmp #33
        bcc +
        sbc #33
        ldx #$0002
        clc
+       adc.w LBC,x
        jsr carimba_x
        inc.w LBX
        lda.w LBX
        cmp #66
        bcc lb_mais
        lda #1
        sta.w LBX
        ldx #$000A
-       stz.w LIBB,x
        dex
        dex
        bpl -
        ldx #$0016
-       stz.w USO,x
        dex
        dex
        bpl -
        bra lb_seg
lb_mais:
        sec
        rts
; 40 slots: quais metades tem tile a vista
lb_uso: lda #40
        sta.b R3
        lda.w LBX
        tay
        asl a
        tax
-       cpy.b SLN
        bcs lb_fseg
        lda.w CARIM,x
        sec
        sbc.w LBT
        bmi ++
        phx
        lda.w SLOTH,y
        and #$00FF
        cmp #$0080
        bcs +
        asl a
        tax
        lda #1
        sta.w USO,x
        plx
        bra ++
+       and #$007F
        asl a
        tax
        lda.w APS,x
        bmi +
        asl a
        asl a
        tax
        lda #1
        sta.w USO,x
        sta.w USO+2,x
+       plx
++      inx
        inx
        iny
        dec.b R3
        bne -
        sty.w LBX
        sec
        rts
lb_fseg:
        lda #1
        sta.w LBX
        jmp lb_seg
lb_decide:
        ldx #$0000
        txy
        stz.b R3
-       lda.w USO,x
        bne +
        lda.w HUSO,x
        beq +
        sep #$20
        lda #$01
        sta.w LIBB,y
        rep #$20
        inc.b R3
+       inx
        inx
        iny
        cpy #$000C
        bne -
        stz.w LBX
        lda.b R3
        beq +
        jmp lb_seg
+       lda #12                ; nada a liberar
        sta.w LBF
        sec
        rts
; 96 paletas por vez: esquece as das metades a liberar
lb_pal: ldx.w LBX
        lda #24
        sta.b R3
        lda #$0000
        sep #$20
-
.REPT 4 INDEX I
        lda.w PALH+I,x
        bmi +
        tay
        lda.w LIBB,y
        beq +
        lda #$FF
        sta.w PALH+I,x
+
.ENDR
        inx
        inx
        inx
        inx
        dec.b R3
        bne -
        rep #$20
        stx.w LBX
        cpx #$0180
        bcc +
        jmp lb_fseg
+
        sec
        rts
; 40 slots: esquece os das metades a liberar; se algum esta a vista, a metade fica
lb_slots:
        lda #40
        sta.b R3
        ldy.w LBX
-       cpy.b SLN
        bcc +
        jmp lb_fseg
+       lda.w SLOTH,y
        and #$00FF
        cmp #$0080
        bcs lb_sa
        tax
        lda.w LIBB,x
        and #$00FF
        beq ++
        tya
        asl a
        tax
        lda.w CARIM,x
        sec
        sbc.w LBT
        bpl lb_fica
        jsr esquece_slot
        lda.b TQ
        sec
        sbc #100
        sta.w CARIM,x
        bra ++
lb_sa:  pha
        tya
        asl a
        tax
        lda.w CARIM,x
        sec
        sbc.w LBT
        bpl +
        pla
        bra ++
+       pla
        bra +
lb_fica:
        lda.w SLOTH,y
+       phy
        jsr cancela_a
        ply
++      iny
        dec.b R3
        bne -
        sty.w LBX
        sec
        rts
lb_solta:
        stz.b R3
        ldx #$0000
        txy
-       lda.w LIBB,y
        and #$00FF
        beq +
        stz.w HUSO,x
        inc.b R3
+       inx
        inx
        iny
        cpy #$000C
        bne -
        lda.w APRX
        beq lb_fim
        lda.b TQ
        sec
        sbc.w APTQ
        cmp #96
        bcc lb_fim
        lda.b TQ
        sta.w APTQ
        lda.b R3
        ora.w APMUD
        beq lb_fim
        lda.w AXP              ; ha uma em conta: fica para a proxima volta
        bpl lb_fim
        stz.w APMUD
        stz.w LBX
        lda #1
        sta.w LBTR
        jmp lb_seg
lb_fim: stz.w LBF
        stz.w PEDE
        stz.w LBTR
        lda.b TQ
        sta.w LBFIM
        clc
        rts
lb_apal:                        ; esquece as paletas aproximadas
        ldx.w LBX
        lda #48
        sta.b R3
        sep #$20
        lda #$FF
-
.REPT 4 INDEX I
        bit.w PALH+I,x
        bpl +
        sta.w PALH+I,x
+
.ENDR
        inx
        inx
        inx
        inx
        dec.b R3
        bne -
        rep #$20
        stx.w LBX
        cpx #$0180
        bcc lb_mais2
        ldx #NAPX*2-2
        lda #$FFFF
-       sta.w APS,x
        dex
        dex
        bpl -
        stz.w APRX
        stz.w LBTR
        jmp lb_fseg
lb_mais2:
        sec
        rts
lb_aslots:                      ; e os tiles delas (saem do uso quando a coluna for redesenhada)
        lda #60
        sta.b R3
        ldy.w LBX
-       cpy.b SLN
        bcs ++
        lda.w SLOTH,y
        and #$0080
        beq +
        jsr esquece_slot
+       iny
        dec.b R3
        bne -
        sty.w LBX
        sec
        rts
++      lda #33
        sta.b FORCA
        sta.b FORCA+2
        jmp lb_fim
; tira o slot Y da LUT, se ela ainda aponta para ele; devolve X = slot*2
esquece_slot:
        sty.b R1
        tya
        asl a
        tax
        phx
        lda.w CHAVES,x
        tax
        lda.l LUT,x
        and #$03FF
        cmp.b R1
        bne +
        lda #$0000
        sta.l LUT,x
+       plx
        rts
; acompanha mudancas de cor
paletas:
        lda.w FDONO            ; a cor de fundo mudou?
        bmi +
        asl a
        asl a
        asl a
        asl a
        tax
        lda.l $430000,x
        and #$7FFF
        cmp.w FCOR
        beq +
        jsr cor_fundo
+       ldy.b PLI              ; 4 das 12 metades por quadro
        lda.w CORJ
        beq +
        lda #8
+       clc
        adc #4
        sta.b CNB
pl_l:   lda.w HUSO,y
        beq pl_prox
        lda.w HDONO,y
        and #$007F
        asl a
        asl a
        asl a
        asl a
        tax
        phy
        tya
        asl a
        asl a
        asl a
        tay
        lda.l $430002,x
        cmp.w HC+2,y
        bne pl_dif
        lda.l $430004,x
        cmp.w HC+4,y
        bne pl_dif
        lda.l $430006,x
        cmp.w HC+6,y
        bne pl_dif
        lda.l $430008,x
        cmp.w HC+8,y
        bne pl_dif
        lda.l $43000A,x
        cmp.w HC+10,y
        bne pl_dif
        lda.l $43000C,x
        cmp.w HC+12,y
        bne pl_dif
        lda.l $43000E,x
        cmp.w HC+14,y
        bne pl_dif
        lda.l $430000,x
        cmp.w HC,y
        beq pl_igual
pl_dif: ply
        phy
        inc.w APMUD
        jsr copia_metade
        lda.b TUDO
        bne pl_igual
        jsr hora
        cmp #180
        bcc pl_igual
        lda #1                 ; sem tempo: as outras no proximo quadro
        sta.b CNB
pl_igual:
        ply
pl_prox:
        iny
        iny
        cpy #$0018
        bcc +
        ldy #$0000
+       dec.b CNB
        beq +
        jmp pl_l
+
        sty.b PLI
        ; paletas de sprite: duas por quadro
        lda.b TQ
        and #$0003
        asl a
        asl a
        sta.b R5
        jsr pal_sprite
        inc.b R5
        inc.b R5
pal_sprite:                     ; R5 = indice*2
        ldx.b R5
        lda.w SPAL,x
        bmi +
        jsr copia_pal_sprite
+       rts

; paleta S16 A -> paleta de sprite R5/2 (so o que mudou)
copia_pal_sprite:
        xba
        lsr a
        lsr a
        lsr a
        ora #$0800
        inc a
        inc a
        tax                    ; pen 1
        lda.b R5
        asl a
        asl a
        asl a
        asl a
        inc a
        inc a
        tay
        lda #14
        sta.b R3
-       lda.l $430000,x
        cmp.w SRAW,y
        beq +
        sta.w SRAW,y
        jsr cor
        sta.w CGBUF+256,y
        inc.b CGSUJO
+       inx
        inx
        iny
        iny
        dec.b R3
        bne -
        rts

; ================================================================ sprites
zera_sprites:
        ldx #$0000
        lda #$0000
-       sta.w FCACHE,x
        inx
        inx
        cpx #(NQUAD+1)&$FFFE
        bcc -
        ldx #$0000
-       stz.w SCACHE,x
        txa
        clc
        adc #$0020
        tax
        cpx #$0800
        bne -
        lda #$0200
        sta.w NOANT
        stz.w NAT
        stz.w PBASE
        lda #$0002
        sta.w GQMIN
        ldx #$0000
        txa
-       sta.w ATV,x
        clc
        adc #$0020
        inx
        inx
        cpx #$0080
        bne -
        ldx #$0012
-       stz.w RETP,x
        dex
        dex
        bpl -
        lda #63
        sta.b NLIV
        ldx #$0000
        sep #$20
-       txa
        inc a                  ; a unidade 0 e' dos retratos
        sta.w LIVRES,x
        inx
        cpx #63
        bne -
        rep #$20
        lda #$FFFF
        ldx #$000E
-       sta.w SPAL,x
        dex
        dex
        bpl -
        rts

; troca o sprite SPE pelo que ele era no quadro passado; se ja estava sem imagem, continua sem; carry = adiou
ad_nao: clc
        rts
adia:   jsr acha_ant
        bmi ad_nao
        lda.l PREV+$0E,x       ; $A5nn: adiado nn vezes
        sec
        sbc #$A500
        cmp #ADIMAX
        bcc +
        cmp #$0100
        bcc ad_nao
        lda #$0000
+       clc
        adc #$A501
        sta.b R1
        phx
        lda.l PREV+$0C,x
        sta.b R2
        cmp #NQUAD
        bcs +
        tax
        lda.w FCACHE,x
        and #$00FF
        bne ++
+       plx                    ; ja nao aparecia
        lda.b SPE
        tax
        stz.w LSPR+$0C,x
        clc
        adc.w PBASE
        tax
        lda.b R1
        sta.l PREV+$0E,x
        sec
        rts
++      plx
        lda.l PREV+0,x
        sta.b R3
        lda.l PREV+4,x
        pha
        lda.l PREV+2,x
        sta.b R5
        lda.b SPE
        tax
        lda.b R5
        sta.w LSPR+$02,x
        lda $01,s
        sta.w LSPR+$04,x
        lda.b R3
        sta.w LSPR+$00,x
        lda.b R2
        sta.w LSPR+$0C,x
        txa                    ; e na lista que servira' ao proximo quadro
        clc
        adc.w PBASE
        tax
        pla
        sta.l PREV+4,x
        lda.b R5
        sta.l PREV+2,x
        lda.b R1
        sta.l PREV+$0E,x
        lda.b R2
        sta.l PREV+$0C,x
        lda.b R3
        sta.l PREV+0,x
        sec
        rts

; tira os pares de celulas acima ou abaixo da tela; ficam as com R1 <= dy < R2 (dy somado de 16); Z = nenhuma
corta_y:
        bit.b SPA
        bmi cy_inv
        lda #1
        sec
        sbc.b SPY
        sta.b R1
        clc
        adc #239
        bra cy_fim
cy_inv: lda.b R4
        clc
        adc #32
        sta.b R2
        sec
        sbc #239
        sta.b R1
        lda.b R2
cy_fim: sta.b R2
        bmi cy_nada
        beq cy_nada
        cmp #$0100
        bcs cy_topo
        txa                    ; do fim para o comeco
        sta.b DX
        lda.b CNT
        dec a
        and #$FFFE
        asl a
        asl a
        adc.b DX
        tax
-       lda.l SPRREG,x
        clc
        adc #$1010
        xba
        and #$00FF
        cmp.b R2
        bcc +
        lda.b CNT
        dec a
        and #$FFFE
        beq cy_nada
        sta.b CNT
        txa
        sec
        sbc #$0008
        tax
        bra -
+       ldx.b DX
cy_topo:
        lda.b R1
        bmi cy_ok
        beq cy_ok
-       lda.b CNT              ; a ultima celula do par
        cmp #$0002
        bcc +
        lda.l SPRREG+4,x
        bra ++
+       lda.l SPRREG,x
++      clc
        adc #$1010
        xba
        and #$00FF
        cmp.b R1
        bcs cy_ok
        inc.b R7
        inc.b R7
        txa
        adc #$0008
        tax
        lda.b CNT
        sec
        sbc #$0002
        beq cy_nada
        bcc cy_nada
        sta.b CNT
        bra -
cy_ok:  lda #1
        rts
cy_nada:
        lda #0
        rts

; o mesmo personagem no quadro passado: mesma paleta e prioridade, o mais perto -> X = posicao em PREV (N = nao ha)
acha_ant:
        ldx.b SPE
        cpx.w PASPE
        beq aa_fim
        stx.w PASPE
        lda.w LSPR+$08,x
        sta.b R1
        lda.w LSPR+$02,x
        sta.b R2
        lda #$0028
        sta.b R3
        lda #$FFFF
        sta.w PACHA
        lda.w PBASE
        eor #$0800
        tax
-       lda.l PREV+4,x
        bmi aa_fim
        bit #$4000
        bne aa_prox
        lda.l PREV+8,x
        cmp.b R1
        bne aa_prox
        lda.l PREV+2,x
        sec
        sbc.b R2
        and #$01FF
        cmp #$0100
        bcc +
        eor #$01FF
+       cmp.b R3
        bcs aa_prox
        sta.b R3
        stx.w PACHA
aa_prox:
        txa
        clc
        adc #$0010
        tax
        bra -
aa_fim: ldx.w PACHA
        rts

sprites:
        ; tabela alta = 0, resto fora da tela
        ldx #$001E
-       stz.w OAMB+512,x
        dex
        dex
        bpl -
        lda #$0008             ; as duas primeiras entradas sao dos retratos
        sta.b NOAM
        stz.w NLQ
        lda #$FFFF
        sta.w PASPE
        lda.b VX
        clc
        adc #$00B8
        sta.w VXB
        ; no System 16B o ultimo da lista fica na frente; na OAM, o primeiro: percorre do fim para o comeco
        ldx #$0000
-       lda.w LSPR+$04,x
        bmi +
        txa
        clc
        adc #$0010
        tax
        cpx #$0800
        bcc -
+       bra sp_salta
sp_l:   lda.w LSPR+$04,x
        bit #$4000
        bne sp_salta
        sta.b R2
        lda.w LSPR+$0C,x        ; quadro
        beq sp_salta
        cmp #NQUAD
        bcs sp_salta
        sta.b R6
        lda.w LSPR+$00,x        ; fundo<<8 | topo
        sta.b R1
        and #$00FF
        sta.b SPY
        lda.b R1+1
        and #$00FF
        sta.b R4
        cmp.b SPY
        beq sp_salta
        bcs sp_serve
sp_salta:
        txa
        sec
        sbc #$0010
        tax
        bcs sp_l
        jmp sp_fim
sp_serve:
        lda.w LSPR+$02,x
        and #$01FF
        sec
        sbc.w VXB
        sta.b SPX
        cmp #$0100             ; todo a direita da tela
        bpl sp_salta
        lda.w LSPR+$08,x
        sta.b R3
        stx.b SPE
        lda.b R6
        asl a
        tax
        lda.l SPRIDX,x
        bne +
sp_volta:
        ldx.b SPE
        bra sp_salta
+       sta.b REGP
        tax
        lda.l SPRREG+2,x       ; largura
        clc
        adc.b SPX
        dec a
        bmi sp_volta           ; todo a esquerda
        sec
        sbc #15
        pha                    ; base espelhada
        lda.b SPY
        bne +
        lda.b R4               ; cortado em cima: topo = fundo - altura
        sec
        sbc.l SPRREG+4,x
        sta.b SPY
+       ; atributos
        lda.b R2               ; bit 8 = espelho em x, bit 7 = em y
        and #$0180
        xba                    ; -> bit 0 e bit 15
        lsr a                  ; carry = x, bit 14 = y
        bcc +
        ora #$2000
+       asl a                  ; bit 15 = y, bit 14 = x
        sta.b SPA
        lda.b R3
        and #$00C0
        beq +
        cmp #$0080
        lda #$2000
        bcc ++
        lda #$3000
++      ora.b SPA
        sta.b SPA
+       lda.b R3
        and #$003F
        asl a
        tax
        lsr a
        ldy.w PSPT,x           ; a paleta ainda esta onde estava?
        cmp.w SPAL,y
        beq +
        phx
        jsr aloca_pal_sprite
        xba
        plx
        sta.w PSPT,x
        tay
+       lda.b TQ
        sta.w SPALT,y
        tya
        xba
        ora.b SPA
        sta.b SPA              ; paleta << 9
        ldx.b R6
        lda.w FCACHE,x
        and #$00FF
        beq sp_novo
        dec a
        xba
        lsr a
        lsr a
        lsr a
        tay
        lda.b TQ
        sta.w SCACHE+2,y
        jmp sp_tem
sp_novo:
        lda.b QCUS
        beq sp_manda           ; o primeiro vai sempre
        ldx.b REGP
        lda.l SPRREG+1,x
        and #$00FF
        xba
        sta.b R1
        lsr a
        clc
        adc.b R1               ; 384 por unidade
        adc.b QCUS
        cmp #ORCSPR+40
        bcc sp_manda
        lda.b BRANCO
        bne sp_manda
        jsr adia
        bcc sp_manda
sp_adiou:
        pla                    ; de novo, com o quadro anterior (ou sem nada)
        ldx.b SPE
        lda.w LSPR+$0C,x
        beq +
        jmp sp_l
+       jmp sp_volta
sp_manda:
        jsr acha_ant           ; aprende o que vem depois de que
        bmi +
        lda.l PREV+$0C,x
        cmp.b R6
        beq +
        cmp #NQUAD
        bcs +
        asl a
        tax
        lda.b R6
        sta.l SUCC,x
+       jsr garante_quadro     ; Y = entrada na SCACHE
        bcs sp_tem
        jsr adia               ; nao ha lugar na VRAM
        bcs sp_adiou
        pla
        jmp sp_volta
sp_tem: ldx.w NLQ
        cpx #48
        bcs +
        lda.b R6
        sta.w LQ,x
        inx
        inx
        stx.w NLQ
+       tya
        asl a
        clc
        adc #UNT
        sta.b R7               ; lista de tiles das unidades
        pla
        sta.b R3
        ldx.b REGP
        lda.l SPRREG,x
        and #$00FF
        sta.b CNT
        lda.l SPRREG+4,x
        sec
        sbc #16
        clc
        adc.b SPY
        sta.b R4
        txa
        clc
        adc #$0008
        tax
        ; inteiro dentro da tela?
        lda.b SPY
        bmi +
        lda.b R4
        cmp #224
        bcc ++
+       jsr corta_y
        bne ++
        jmp sp_prox
++      stz.w PX
        lda.b SPX
        cmp #15
        bcs +
sp_esq: lda.b R3               ; sai pela esquerda, mas nao pela direita
        cmp #200
        bcs sp_lento
        lda #1
        bra ++
+       cmp #241               ; (negativo: comeca fora da tela)
        bcs sp_esq
        lda.b R3
        cmp #241
        bcc sp_cabe
        sec
        sbc.b SPX
        cmp #200
        bcs sp_lento
        lda #2
++      sta.w PX
        lda.b CNT              ; (os escondidos tambem ocupam a OAM)
        asl a
        asl a
        adc.b NOAM
        cmp #$01A0
        bcs sp_lento
sp_cabe:
        lda.b CNT
        asl a
        asl a
        adc.b NOAM
        cmp #$01FD
        bcs sp_lento
        jmp sp_rapido
sp_lento:
        ; x = (dx ^ MXP) + BXP, y - 1 = (dy ^ MYP) + BYP, com dx e dy somados de 16
        stz.b DM
        stz.b DS
        lda.b SPX
        sec
        sbc #16
        bit.b SPA
        bvc +
        dec.b DM
        lda.b R3
        clc
        adc #17
+       sta.b DX
        lda.b SPY
        sec
        sbc #17
        bit.b SPA
        bpl +
        dec.b DS
        lda.b R4
        clc
        adc #16
+       sta.b DY
        stz.b R5               ; paridade da celula
        ldy.b NOAM
sp_cel: lda.l SPRREG,x         ; desfaz P = dx + 256*dy
        clc
        adc #$1010
        sta.b DK
        and #$00FF
        eor.b DM
        clc
        adc.b DX
        sta.b R1
        cmp #$0100
        bcc +
        cmp #$FFF1
        bcc sp_fora
+       lda.b DK+1
        and #$00FF
        eor.b DS
        clc
        adc.b DY
        cmp #$00DF
        bcc +
        cmp #$FFF0
        bcc sp_fora
+       and #$00FF             ; OAM: linha - 1
        xba
        sta.b R2
        lda.b R1
        and #$00FF
        ora.b R2
        sta.w OAMB,y
        lda.b R1
        bpl +
        jsr sp_nono
+       lda.b (R7)
        ora.b R5
        ora.b SPA
        sta.w OAMB+2,y
        iny
        iny
        iny
        iny
        cpy #$0200
        bcs sp_cheio
sp_fora:
        lda.b R5
        eor #$0002
        sta.b R5
        bne +
        inc.b R7
        inc.b R7
+       inx
        inx
        inx
        inx
        dec.b CNT
        beq +
        jmp sp_cel
+        sty.b NOAM
sp_prox:
        lda.b SPE
        sec
        sbc #$0010
        tax
        bcc sp_fim
        jmp sp_l
sp_cheio:
        sty.b NOAM
sp_fim: ldy.b NOAM             ; tira da tela os que o quadro anterior usava a mais
        lda.w NOANT
        sty.w NOANT
        sta.b R1
        tya                    ; (o ultimo par pode ter deixado um a mais)
        clc
        adc #$0004
        cmp #$0201
        bcs +
        cmp.b R1
        bcc +
        sta.b R1
+
        lda #$F0F0
-       cpy.b R1
        bcs +
        sta.w OAMB,y
        iny
        iny
        iny
        iny
        bra -
+       rts
; sprite sem corte: OAM = base +- (P ou Q); a base soma x e 256*(y-1)
; tudo desenrolado: entra no par CNB-1 e desce ate o 0
.DEFINE MAXPAR 24
.MACRO SPSOMA                   ; \1 = deslocamento da tabela (0 = P, 2 = Q), \2 = par; 20 bytes
        lda.b BASE
        clc
        adc.l SPRREG+(\2)*8+\1,x
        sta.w OAMB+(\2)*8,y
        lda.b BASE
        clc
        adc.l SPRREG+(\2)*8+4+\1,x
        sta.w OAMB+(\2)*8+4,y
.ENDM
.MACRO SPTIRA
        lda.b BASE
        sec
        sbc.l SPRREG+(\2)*8+\1,x
        sta.w OAMB+(\2)*8,y
        lda.b BASE
        sec
        sbc.l SPRREG+(\2)*8+4+\1,x
        sta.w OAMB+(\2)*8+4,y
.ENDM
.MACRO SPSALTO                  ; \1 = fim do bloco
        lda.l $7F0000+sr_dist,x
        clc
        adc #\1-1
        pha
        ldx.b PTR              ; tabela de celulas do quadro
        rts
.ENDM
sr_dist:
.REPT MAXPAR+1 INDEX I
        .DW -(I*20)
.ENDR
st_dist:
.REPT MAXPAR+1 INDEX I
        .DW -(I*14)
.ENDR
sp_rapido:
        stx.b PTR
        lda.b CNT
        inc a
        and #$FFFE             ; pares de celulas * 2
        sta.b DX
        ldy.b NOAM
        lda.b R4
        bit.b SPA
        bmi +
        lda.b SPY
+       dec a
        xba
        and #$FF00
        bit.b SPA
        bvc +
        clc
        adc.b R3
        sta.b BASE
        ldx.b DX
        bit.b SPA
        bmi sr_hv
        SPSALTO sr_h_f
sr_hv:  SPSALTO sr_hv_f
+       clc
        adc.b SPX
        sta.b BASE
        ldx.b DX
        bit.b SPA
        bpl +
        SPSALTO sr_v_f
+       SPSALTO sr_0_f
.REPT MAXPAR INDEX I
        SPSOMA 2,MAXPAR-1-I
.ENDR
sr_h_f: jmp sp_tiles
.REPT MAXPAR INDEX I
        SPTIRA 0,MAXPAR-1-I
.ENDR
sr_hv_f:
        jmp sp_tiles
.REPT MAXPAR INDEX I
        SPTIRA 2,MAXPAR-1-I
.ENDR
sr_v_f: jmp sp_tiles
.REPT MAXPAR INDEX I
        SPSOMA 0,MAXPAR-1-I
.ENDR
sr_0_f:
sp_tiles:
        ldx.b DX
        lda.l $7F0000+st_dist,x
        clc
        adc #st_fim-1
        pha
        ldx.b R7
        rts
.REPT MAXPAR INDEX I            ; 14 bytes cada
        lda.w (MAXPAR-1-I)*2,x
        ora.b SPA
        sta.w OAMB+(MAXPAR-1-I)*8+2,y
        ora #$0002
        sta.w OAMB+(MAXPAR-1-I)*8+6,y
.ENDR
st_fim: lda.b CNT              ; numero impar: a ultima posicao nao vale
        asl a
        asl a
        adc.b NOAM
        sta.b NOAM
        lda.w PX
        bne +
        jmp sp_prox
+       dec a
        bne px_dir
        lda.b R3               ; esquerda: x de -15 a -1 leva o bit 8 (e tomou 1 de y); alem disso, esconde
        clc
        adc #17
        sta.b R1
-       lda.w OAMB,y
        and #$00FF
        cmp.b R1
        bcc +
        cmp #$00F1
        bcc px_e
        lda.w OAMB,y
        clc
        adc #$0100
        sta.w OAMB,y
        jsr sp_nono
        bra +
px_e:   lda #$F000
        sta.w OAMB,y
+       iny
        iny
        iny
        iny
        cpy.b NOAM
        bcc -
        jmp sp_prox
px_dir: lda.b SPX              ; direita: x >= 256 deu a volta
        sec
        sbc #16
        sta.b R1
-       lda.w OAMB,y
        and #$00FF
        cmp.b R1
        bcs +
        lda #$F000
        sta.w OAMB,y
+       iny
        iny
        iny
        iny
        cpy.b NOAM
        bcc -
        jmp sp_prox
sp_nono:                        ; liga o bit 8 de x da entrada Y
        phx
        tya
        lsr a
        lsr a
        sta.b R2
        and #$0003
        tax
        lda.l $7F0000+nono,x
        and #$00FF
        sta.b W
        lda.b R2
        lsr a
        lsr a
        tax
        lda.w OAMB+512,x
        ora.b W
        sta.w OAMB+512,x
        plx
        rts
nono:   .DB $01, $04, $10, $40

; paleta S16 A (0-63) -> A = paleta do SNES << 9
aloca_pal_sprite:
        sta.b R1
        ldx #$000E
-       cmp.w SPAL,x
        beq aps_ok
        dex
        dex
        bpl -
        ; a mais antiga
        ldy #$0000
        lda #$0000
        sta.b R2
        ldx #$000E
-       lda.w SPAL,x
        bmi aps_acha
        lda.b TQ
        sec
        sbc.w SPALT,x
        cmp.b R2
        bcc +
        sta.b R2
        txy
+       dex
        dex
        bpl -
        tyx
aps_acha:
        lda.b R1
        sta.w SPAL,x
        phx
        stx.b R5
        jsr copia_pal_sprite
        plx
aps_ok: lda.b TQ
        sta.w SPALT,x
        txa
        xba
        rts

; com folga no VBlank, ja manda os quadros que devem vir depois dos atuais
adianta:
        lda.b SUJN             ; colunas de cenario ainda por enfileirar
        xba
        lsr a
        adc.b QCUS
        sta.b QCUS             ; (soma_custo refaz a conta depois)
        lda #16
        sta.w GQMIN
        lda.w NLQ
        beq ad_fim
        sta.b CNT
ad_l:   dec.b CNT
        dec.b CNT
        ldx.b CNT
        lda.w LQ,x
        asl a
        tax
        lda.l SUCC,x
        beq ad_prox
        sta.b R6
        tax
        lda.w FCACHE,x
        and #$00FF
        beq ad_novo
        dec a                  ; ja esta: que nao seja despejado
        xba
        lsr a
        lsr a
        lsr a
        tay
        lda.b TQ
        sec
        sbc.w SCACHE+2,y
        cmp #2
        bcc ad_prox
        lda.b TQ
        dec a
        dec a
        sta.w SCACHE+2,y
ad_prox:
        lda.b CNT
        bne ad_l
ad_fim: lda #$0002
        sta.w GQMIN
        rts
ad_novo:
        jsr hora
        cmp #LADIANTA
        bcs ad_fim
        lda.b R6
        asl a
        tax
        lda.l SPRIDX,x
        beq ad_prox
        sta.b REGP
        tax
        lda.l SPRREG+1,x       ; cabe? (384 por unidade)
        and #$00FF
        xba
        sta.b R1
        lsr a
        adc.b R1
        adc.b QCUS
        cmp #ORCADI
        bcs ad_prox
        jsr garante_quadro
        bra ad_prox

; quadro R6 (registro REGP) na VRAM -> Y = entrada; carry = conseguiu
garante_quadro:
        ldx.b R6
        lda.w FCACHE,x
        and #$00FF
        beq gq_novo
        dec a
        xba
        lsr a
        lsr a
        lsr a
        tay
        lda.b TQ
        sta.w SCACHE+2,y
        sec
        rts
gq_novo:
        ldx.b REGP
        lda.l SPRREG+1,x
        and #$00FF
        sta.b R1               ; unidades necessarias
        asl a
        asl a
        asl a
        adc.b QN               ; a fila comporta?
        cmp #$0501
        bcc gq_t
        lda.b BRANCO
        beq gq_falha
        jsr descarrega
        ; libera ate ter espaco
gq_t:   lda.b NLIV
        cmp.b R1
        bcc gq_expulsa
        ldx.w NAT
        cpx #$0080
        bcs gq_expulsa
        ldy.w ATV,x
        inx
        inx
        stx.w NAT
        bra gq_tem
gq_expulsa:                     ; a mais antiga que nao esta na tela nem no quadro em montagem
        lda #$0002
        sta.b R2
        lda #$FFFF
        sta.b R3
        ldx.w NAT
        beq gq_falha
-       dex
        dex
        ldy.w ATV,x
        lda.b TQ
        sec
        sbc.w SCACHE+2,y
        cmp.b R2
        bcc +
        sta.b R2
        stx.b R3
        cmp #90
        bcs gq_serve
+       cpx #$0000
        bne -
gq_serve:
        ldx.b R3
        bmi gq_falha
        lda.b R2
        cmp.w GQMIN            ; ao adiantar, so despeja o que esta parado ha tempo
        bcc gq_falha
        ldy.w ATV,x            ; troca com a ultima em uso
        phy
        lda.w NAT
        dec a
        dec a
        sta.w NAT
        tay
        lda.w ATV,y
        sta.w ATV,x
        pla
        sta.w ATV,y
        tay
        jsr solta_entrada
        bra gq_t
gq_falha:
        clc
        rts
gq_tem: ; Y = entrada
        lda.b R6
        sta.w SCACHE,y
        tax
        lda.b TQ
        sta.w SCACHE+2,y
        lda.b R1
        sta.w SCACHE+4,y
        tya
        lsr a
        lsr a
        lsr a
        lsr a
        lsr a
        inc a
        sep #$20
        sta.w FCACHE,x
        rep #$20
        ; origem na ROM: grupo * 256
        ldx.b REGP
        lda.l SPRREG+6,x
        sta.b R5               ; grupo
        phy
gq_u:
        dec.b NLIV
        ldx.b NLIV
        sep #$20
        lda.w LIVRES,x
        sta.w SCACHE+6,y
        rep #$20
        iny
        and #$00FF
        sta.b R2
        and #$0003
        asl a
        asl a
        sta.b R3
        lda.b R2
        and #$00FC
        asl a
        asl a
        asl a
        ora.b R3               ; tile
        asl a
        asl a
        asl a
        asl a
        ora #$4000
        sta.b R2
        lsr a
        lsr a
        lsr a
        lsr a
        and #$01FF
        pha
        tya                    ; UNT + entrada*64 + 2*i (Y ja avancou 1)
        dec a
        asl a
        tax
        pla
        sta.w UNT,x
        lda.b R5
        xba
        and #$FF00
        sta.b R3
        ldx.b QN
        lda.b R2
        sta.w FILA,x
        lda.b R3
        sta.w FILA+2,x
        lda.b R5
        xba
        and #$00FF
        clc
        adc #BCEL
        ora #$8000
        sta.w FILA+4,x
        lda #$8080             ; par: mais 128 bytes em VRAM + $100
        sta.w FILA+6,x
        txa
        clc
        adc #$0008
        sta.b QN
        lda.b QCUS
        adc #CUSPAR
        sta.b QCUS
        inc.b R5
        dec.b R1
        beq fx2380
        jmp gq_u
fx2380:
        ply
        sec
        rts
solta_entrada:                  ; Y = entrada: devolve as unidades
        ldx.w SCACHE,y
        sep #$20
        stz.w FCACHE,x
        rep #$20
        lda #$0000
        sta.w SCACHE,y
        lda.w SCACHE+4,y
        sta.b R2
        ldx.b NLIV
        sep #$20
-       lda.w SCACHE+6,y
        sta.w LIVRES,x
        iny
        inx
        dec.b R2
        bne -
        rep #$20
        stx.b NLIV
        rts

; ================================================================ camada de texto (BG3)
texto:
        ; confere 3 linhas por quadro (todas se a tela esta sendo refeita)
        stz.b R7               ; algo mudou
        lda #3
        ldx.b TUDO
        beq +
        lda #28
        stz.b VLIN
+       sta.b CNT
tx_l:   ldx.b VLIN
        lda.l $7F0000+lin_src,x ; X = linha*2
        sta.b SRC
        lda.l $7F0000+lin_tsh,x
        sta.b DST
        tay
        ldx.b SRC
.REPT 13 INDEX I
        lda.l $420000+0+I*2,x
        cmp.w TSH+0+I*2,y
        bne tx_d0
.ENDR
        bra +
tx_d0:  jmp tx_dif
+
.REPT 14 INDEX I
        lda.l $420000+26+I*2,x
        cmp.w TSH+26+I*2,y
        bne tx_d1
.ENDR
        bra +
tx_d1:  jmp tx_dif
+
.REPT 13 INDEX I
        lda.l $420000+54+I*2,x
        cmp.w TSH+54+I*2,y
        bne tx_d2
.ENDR
        bra +
tx_d2:  jmp tx_dif
+
        jmp tx_prox
tx_dif: lda.b R7               ; a segunda linha mudada so entra se der tempo
        beq +
        lda.b TUDO
        bne +
        jsr hora
        cmp #170
        bcs tx_fim
+       jsr le_linha
        inc.b R7
tx_prox:
        lda.b VLIN
        inc a
        inc a
        cmp #56
        bcc +
        lda #0
+       sta.b VLIN
        dec.b CNT
        beq tx_fim
        jmp tx_l
tx_fim: lda.b R7
        ora.w TFMUD
        beq +
        stz.w TFMUD
        jsr faixas
+       ; redesenha linhas marcadas
        stz.b QOTA             ; linhas pintadas neste quadro
        ldx #$0000
-       lda.w TSUJ,x
        beq ++
        lda.b TUDO
        bne +++
        lda.b QOTA
        bne tx_hora
        lda.b TQ               ; a primeira nao espera mais que 4 quadros
        and #$0003
        beq +++
tx_hora:
        jsr hora
        cmp #176
        bcs +
+++     inc.b QOTA
        lda.b QN
        cmp #$07C0
        bcs +
        stz.w TSUJ,x
        phx
        jsr pinta_linha
        plx
++      inx
        inx
        cpx #56
        bne -
+       ; cores do texto
        lda #8                 ; 2 indices por quadro (todos se refeito)
        ldx.b TUDO
        bne +
        lda #2
+       sta.b CNB
        ldx.b TCI              ; X = indice*2
tc_l:   lda.w TPK,x
        beq tc_prox
        dec a
        sta.b R2               ; paleta<<8 | trio
        phx
        txa
        asl a
        asl a
        tay                    ; Y = indice*8
        lda.b R2
        and #$00FF
        asl a
        asl a
        tax
        lda.b R2
        and #$FF00
        lsr a
        lsr a
        lsr a
        lsr a
        sta.b R3               ; paleta*16
        lda #3
        sta.b R4
-       lda.l TRIOS,x
        and #$00FF
        ora.b R3
        phx
        tax
        lda.l $430000,x
        cmp.w TRAW,y
        beq +
        sta.w TRAW,y
        jsr cor
        sta.w CGBUF+2,y
        inc.b CGSUJO
+       plx
        inx
        iny
        iny
        dec.b R4
        bne -
        plx
tc_prox:
        inx
        inx
        cpx #$0010
        bcc +
        ldx #$0000
+       dec.b CNB
        bne tc_l
        stx.b TCI
        rts

; copia a linha VLIN para TSH e mede os limites
le_linha:
        ldx.b SRC
        ldy.b DST
        lda #$FFFF
        sta.b R2               ; min
        sta.b R3               ; max
        stz.b R4               ; centro (bit 0 = col 19, bit 1 = col 20)
        stz.b R1
-       lda.l $420000,x
        sta.w TSH,y
        phx
        and #$01FF
        tax
        lda.l TRIOC,x
        plx
        and #$00FF
        cmp #$00FF
        beq +
        lda.b R1
        sta.b R3
        cmp #19
        bne ++
        inc.b R4
++      cmp #20
        bne ++
        inc.b R4
++      lda.b R2
        bpl +
        lda.b R1
        sta.b R2
+       inx
        inx
        iny
        iny
        inc.b R1
        lda.b R1
        cmp #40
        bne -
        ldx.b VLIN
        lda.b R4
        cmp #2
        bne +
        lda #1
        bra ++
+       lda #0
++      sta.w TCRUZ,x
        beq +
        lda #$FFFF             ; linha que cruza o centro nao conta
        sta.b R2
        sta.b R3
+       lda.b R2
        sta.w TMIN,x
        lda.b R3
        sta.w TMAX,x
        lda #1
        sta.w TSUJ,x
        rts

; deslocamento de cada faixa para caber em 32 colunas
faixas:
        ldy #$0000             ; faixa*2
fx_l:   stz.b R1
        stz.b R2
        ldx #$0000
-       lda.l $7F0000+lin_faixa,x
        sta.b R3
        cpy.b R3
        bne +
        lda.w TMIN,x
        bmi +
        lda #4
        sec
        sbc.w TMIN,x
        bmi ++
        cmp.b R1
        bcc ++
        sta.b R1
++      lda.w TMAX,x
        sec
        sbc #35
        bmi +
        cmp.b R2
        bcc +
        sta.b R2
+       inx
        inx
        cpx #56
        bne -
        lda.w TFIXO
        beq +
        lda #4
        sta.b R1
        lda #$FFFC
        sta.b R2
+       lda.b R1
        cmp.w BSL,y
        bne +
        lda.b R2
        cmp.w BSR,y
        beq fx_prox
+       lda.b R1
        sta.w BSL,y
        lda.b R2
        sta.w BSR,y
        ldx #$0000
-       lda.l $7F0000+lin_faixa,x
        sta.b R3
        cpy.b R3
        bne +
        lda #1
        sta.w TSUJ,x
+       inx
        inx
        cpx #56
        bne -
fx_prox:
        iny
        iny
        cpy #$0006
        bcs +
        jmp fx_l
+       rts

; pinta a linha X/2 no mapa do BG3 e enfileira
pinta_linha:
        stx.b R7
        cpx #LINRET*2
        bne +
        stz.w RETP
        stz.w RETP+2
+
        txa
        asl a
        asl a
        asl a
        asl a
        asl a
        clc
        adc #TMAPA
        sta.b DST
        tay
        ldx #32
        lda #$2000
-       sta.w $0000,y
        iny
        iny
        dex
        bne -
        ldx.b R7
        lda.l $7F0000+lin_faixa,x
        tay
        stz.b R5
        stz.b R6
        lda.w TFIXO
        bne ++
        lda.w TCRUZ,x
        bne +
++      lda.w BSL,y
        sta.b R5
        lda.w BSR,y
        sta.b R6
+       lda.b R5
        sec
        sbc #4
        asl a
        clc
        adc.b DST
        sta.b R5               ; destino da coluna 0 (metade esquerda)
        lda.l $7F0000+lin_tsh,x
        tax
        lda #20
        sta.b CNP
        jsr pinta_metade
        lda #16
        sec
        sbc.b R6
        asl a
        clc
        adc.b DST
        sta.b R5
        lda #20
        sta.b CNP
        jsr pinta_metade
        lda.b DST
        sta.b R3
        sec
        sbc #TMAPA
        lsr a
        clc
        adc #$3C00
        sta.b R2
        lda #$0040
        sta.b R4
        jmp enfileira7E
pinta_metade:
-       lda.w TSH,x
        and #$01FF
        phx
        tax
        lda.l TRIOC,x
        plx
        and #$00FF
        cmp #$00FF
        beq pm_prox
        sta.b R1
        lda.b R5
        cmp.b DST
        bcc pm_prox
        sec
        sbc.b DST
        cmp #64
        bcs pm_prox
        jsr e_retrato
        bcs pm_prox
        lda.w TSH,x
        and #$0E00
        lsr a
        ora.b R1
        inc a
        jsr pal_texto          ; A = indice << 10
        ora #$2000
        sta.b R1
        lda.w TSH,x
        and #$01FF
        ora.b R1
        ldy.b R5
        sta.w $0000,y
pm_prox:
        inx
        inx
        inc.b R5
        inc.b R5
        dec.b CNP
        bne -
        rts
; a celula TSH+X e' parte de um retrato ($1A0-$1AB, paleta 5 = jogador 1, 6 = jogador 2)? carry = sim, e fica vazia:
; quem o desenha e' a rotina retratos
e_retrato:
        lda.b R7
        cmp #LINRET*2
        bcc er_nao
        cmp #LINRET*2+4
        bcs er_nao
        ldy #$0000
        lda.w TSH,x
        and #$0FFF
        cmp #$0DA0
        bcc +
        sbc #$0200
        iny
        iny
+       sec
        sbc #$0BA0
        cmp #12
        bcs er_nao
        bit #$0003             ; o canto de cima a esquerda da a posicao
        bne er_sim
        lsr a
        lsr a
        inc a
        sta.w RETP,y
        lda.b R5
        sec
        sbc.b DST
        asl a
        asl a
        sta.w RETX,y
er_sim: sec
        rts
er_nao: clc
        rts

; os retratos tem 7 cores e o BG3 so' da 3 por celula: sao sprites de 16x16, com a paleta do proprio personagem
; (ferramentas/graficos.py, retratos). A linha dela vem da tabela $F100 do jogo, que nao muda quando ele pisca
retratos:
        ldx #$0000
rt_l:   lda.w RETP,x
        bne +
rt_some:
        txa
        asl a
        tay
        lda #$F000
        sta.w OAMB,y
        jmp rt_prox
+       cmp.w RETC,x
        beq rt_pal
        lda.b QN
        cmp #$07E0
        bcs rt_some            ; fila cheia: fica para o proximo quadro
        phx
        lda.w RETP,x
        sta.w RETC,x
        dec a                  ; 128 bytes por personagem
        xba
        lsr a
        clc
        adc #RETR&$FFFF
        sta.b R3
        txa                    ; tiles 0 e 16, ou 2 e 18
        asl a
        asl a
        asl a
        asl a
        ora #$4000
        sta.b R2
        lda #$0040
        sta.b R4
        lda #RETR>>16
        sta.b R1
        jsr enfileira
        lda.b R2
        clc
        adc #$0100
        sta.b R2
        lda.b R3
        clc
        adc #$0040
        sta.b R3
        jsr enfileira
        plx
rt_pal: lda.w RETP,x
        dec a
        phx
        tax
        lda.l $7F0000+rt_ord,x
        and #$00FF
        tax
        lda.l $40F112,x        ; paletas $13-$15; bytes trocados em cada palavra
        plx
        and #$00FF
        cmp #$003F
        bcs +
        sta.w RETL,x
+       lda.w RETL,x
        ldy #$000E
-       cmp.w SPAL,y
        beq rt_tem
        dey
        dey
        bpl -
        ldy #$000E             ; sem ela no SNES: so' toma o lugar de uma parada
-       lda.w SPAL,y
        bmi +
        lda.w SPALT,y
        cmp.b TQ
        bne +
        dey
        dey
        bpl -
        bra rt_oam
+       lda.w RETL,x
        phx
        jsr aloca_pal_sprite
        plx
        sta.w RETA,x
        bra rt_oam
rt_tem: lda.b TQ
        sta.w SPALT,y
        tya
        xba
        sta.w RETA,x
rt_oam: txa
        asl a
        tay
        lda.w RETX,x
        and #$00FF
        ora #(LINRET*8)<<8
        sta.w OAMB,y
        txa                    ; tile 0 ou 2, na frente dos cenarios
        ora #$3000
        ora.w RETA,x
        sta.w OAMB+2,y
rt_prox:
        inx
        inx
        cpx #$0004
        bcs +
        jmp rt_l
+       rts
rt_ord: .DB 0, 3, 2, 0

; chave A -> indice de paleta do BG3 << 10
pal_texto:
        ldy #$0000
-       cmp.w TPK,y
        beq +
        iny
        iny
        cpy #$0010
        bne -
        ldy #$0000
        pha
-       lda.w TPK,y
        beq pt_livre
        iny
        iny
        cpy #$0010
        bne -
        ; cheio: recomeca a distribuicao (no maximo a cada 16 quadros)
        lda.b TQ
        sec
        sbc.b REDTXT
        cmp #16
        bcc pt_forca
        lda.b TQ
        sta.b REDTXT
        ldy #$000E
        lda #$0000
-       sta.w TPK,y
        dey
        dey
        bpl -
        phx
        ldx #54
        lda #1
-       sta.w TSUJ,x
        dex
        dex
        bpl -
        plx
        ldy #$0000
        bra pt_livre
pt_forca:
        ldy #$000E
pt_livre:
        pla
        sta.w TPK,y
+       tya
        xba
        asl a
        rts

lin_src:
.REPT 28 INDEX I
        .DW I*128+48
.ENDR
lin_tsh:
.REPT 28 INDEX I
        .DW I*80
.ENDR
lin_faixa:
        .DW 0,0,0,0
.REPT 19
        .DW 2
.ENDR
        .DW 4,4,4,4,4

; ================================================================ envio (NMI ou tela apagada)
descarrega:                     ; fila inteira, com a tela apagada
        phb
        pea $0000
        plb
        plb
        ldx #$1801
        stx $4300
        ldx.b QI
        sep #$20
-       cpx.b QN
        bcs +
        jsr um_dma
        bra -
+       rep #$20
        stz.b QI
        stz.b QN
        stz.b QCUS
        plb
        rts
; um pedido (M=8, X=16, DBR=0, $4300 = $1801): X avanca
.ACCU 8
um_dma: ldy.w FILA,x
        sty $2116
        ldy.w FILA+2,x
        sty $4302
        lda.w FILA+4,x
        sta $4304
        lda.w FILA+5,x
        sta $2115
        ldy.w FILA+6,x
        bmi ud_par
        sty $4305
        lda #$01
        sta $420B
        rep #$21
        txa
        adc #$0008
        tax
        sep #$20
        rts
ud_par: ldy #$0080
        sty $4305
        lda #$01
        sta $420B
        sty $4305              ; a origem continua de onde parou
        rep #$21
        lda.w FILA,x
        adc #$0100
        sta $2116
        sep #$20
        lda #$01
        sta $420B
        rep #$21
        txa
        adc #$0008
        tax
        sep #$20
        rts

nmi2:   rep #$30
        pha
        phx
        phy
        phb
        phd
        lda #$0000
        tcd
        sep #$20
        pha
        plb
        lda $4210
        rep #$20
        inc.b TIQUE
        lda.b TIQUE
        sta C_TIQUE
        lda.b PRONTO
        beq nm_ctl
        jsr despacha
        lda.b PRONTO
        beq nm_ctl
        lda.b BRANCO
        bne nm_ctl
        lda #4                 ; a carga continua no proximo VBlank: o jogo segue sem esperar
        sta C_DES
nm_ctl: ; controles: SNES BYsS udlr AXLR -> arcade (ativo em 0)
        sep #$20
-       lda $4212
        lsr a
        bcs -
        rep #$20
        lda $4218
        jsr traduz_ctl
        sta.b N3
        lda $421A
        jsr traduz_ctl
        xba
        ora.b N3
        eor #$FFFF
        xba                    ; P1 no byte alto
        sta C_P1P2
        ; fichas e start: SVC bits 0/1 = ficha 1/2, 4/5 = start 1/2
        stz.b N3
        lda $4218
        bit #$2000
        beq +
        inc.b N3
+       bit #$1000
        beq +
        lda.b N3
        ora #$0010
        sta.b N3
+       lda $421A
        bit #$2000
        beq +
        lda.b N3
        ora #$0002
        sta.b N3
+       bit #$1000
        beq +
        lda.b N3
        ora #$0020
        sta.b N3
+       lda.b N3
        eor #$00FF
        xba
        sta C_SVC
        rep #$30
        pld
        plb
        ply
        plx
        pla
        rti
traduz_ctl:                     ; -> 7 esq 6 dir 5 cima 4 baixo 2 magia 1 ataque 0 pulo
        sta.b N4
        lda #$0000
        ldx #$0000
-       asl.b N4
        bcc +
        ora.l $7F0000+tab_ctl,x
+       inx
        inx
        cpx #24
        bne -
        rts
tab_ctl: .DW $01, $02, $00, $00, $20, $10, $80, $40, $04, $04, $00, $00

despacha:
        ldx #$1801
        stx $4300
        lda #$0080
        sta $2115
        ldy #$0001
        ldx.b QI
        txa
        clc
        adc #11*8
        cmp.b QN
        bcc +
        lda.b QN
+       sta.b N2
-       cpx.b N2
        bcs ds_conta
        lda.w FILA+6,x
        cmp #$8080
        beq +
        jmp ds_outros
+
        lda.w FILA,x
        sta $2116
        lda.w FILA+2,x
        sta $4302
        lda.w FILA+4,x         ; banco e, em FILA+5, $80 = tambem o tamanho
        sta $4304
        sty $420B
        lda #$0080
        sta $4305
        lda.w FILA,x
        clc
        adc #$0100
        sta $2116
        sty $420B
        txa
        adc #$0008
        tax
        bra -
ds_conta:
-       cpx.b QN
        bcs ds_vazia
        lda.w FILA+6,x
        cmp #$8080
        beq +
        jmp ds_outros
+
        lda $213E              ; (zera a ordem de leitura)
        lda $2137
        lda $213C              ; byte alto = linha (225 a 261)
        xba
        sec
        sbc #225
        and #$00FF
        cmp #34
        bcc +
        jmp ds_mais
+
        lda.w FILA,x
        sta $2116
        lda.w FILA+2,x
        sta $4302
        lda.w FILA+4,x         ; banco e, em FILA+5, $80 = tambem o tamanho
        sta $4304
        sty $420B
        lda #$0080
        sta $4305
        lda.w FILA,x
        clc
        adc #$0100
        sta $2116
        sty $420B
        txa
        adc #$0008
        tax
        bra -
ds_vazia:
        sep #$20
        lda $213F
        bra ds_cabe
ds_outros:
; pedidos de cenario: enquanto houver linhas; o que nao couber vai no proximo VBlank
        sep #$20
        lda $213F
-       cpx.b QN
        bcs ds_cabe
        lda $2137
        lda $213D              ; linhas ja gastas (o VBlank vai da 225 a 261)
        sec
        sbc #225
        sta.b N1
        lda $213D
        lda.w FILA+7,x
        bpl +
        lda #1
+       asl a                  ; 256 bytes: menos de 2 linhas
        adc #2
        adc.b N1
        cmp #37
        bcs ds_mais
        jsr um_dma
        bra -
ds_mais:
        rep #$20
        stx.b QI
        jmp soma_custo
.ACCU 8
ds_cabe:                        ; fila vazia: ainda ha tempo para OAM, cores e registradores?
        lda $2137
        lda $213D
        sec
        sbc #225
        ldy.b CGSUJO
        beq +
        clc
        adc #4
+       cmp #32
        bcs ds_mais
        rep #$20
        stx.b QI
ds_final:
        ldx #$0000
        stx $2102
        ldx #$0400
        stx $4300
        ldx #OAMB
        stx $4302
        ldx #544
        stx $4305
        sep #$20
        stz $4304
        lda #1
        sta $420B
        rep #$20
        lda.b CGSUJO
        beq +
        stz.b CGSUJO
        ldx #$2200
        stx $4300
        ldx #CGBUF
        stx $4302
        ldx #512
        stx $4305
        sep #$20
        stz $2121
        lda #1
        sta $420B
        rep #$20
+       sep #$20
        lda.b POSX
        sta $210D
        lda.b POSX+1
        sta $210D
        rep #$20
        lda.b POSY
        dec a
        sep #$20
        sta $210E
        xba
        sta $210E
        lda.b POSX+2
        sta $210F
        lda.b POSX+3
        sta $210F
        rep #$20
        lda.b POSY+2
        dec a
        sep #$20
        sta $2110
        xba
        sta $2110
        lda #$FF
        sta $2112
        sta $2112
        lda #$0F
        sta $2100
        rep #$20
        stz.b PRONTO
        rts
.INCLUDE "som.asm"
.ENDS
