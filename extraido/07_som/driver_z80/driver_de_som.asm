partida:
RST0:
  0000: f3            DI
  0001: ed 56         IM 1
  0003: 31 00 00      LD SP,0x0
  0006: 21 00 f8      LD HL,0xf800
  0009: 11 01 f8      LD DE,0xf801
  000C: 01 ff 07      LD BC,0x7ff
  000F: 36 00         LD (HL),0x0
  0011: ed b0         LDIR
  0013: 3e 40         LD A,0x40
  0015: 32 14 f8      LD (0xf814),A
RST3:
  0018: c3 aa 00      JP 0x00aa
  001B: db $00,$00,$00,$00,$00
RST4:
  0020: 00            NOP
  0021: 00            NOP
  0022: 00            NOP
  0023: 00            NOP
  0024: 00            NOP
  0025: 00            NOP
  0026: 00            NOP
  0027: 00            NOP
RST5:
  0028: 00            NOP
  0029: 00            NOP
  002A: 00            NOP
  002B: 00            NOP
  002C: 00            NOP
  002D: 00            NOP
  002E: 00            NOP
  002F: 00            NOP
RST6:
  0030: 00            NOP
  0031: db $00,$00,$00,$00,$00,$00,$00
interrupcao_do_latch_de_som:
RST7:
  0038: f5            PUSH AF
  0039: c5            PUSH BC
  003A: e5            PUSH HL
  003B: cd 89 00      CALL 0x0089
  003E: e1            POP HL
  003F: c1            POP BC
  0040: f1            POP AF
  0041: fb            EI
  0042: c9            RET
  0043: db $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
  0053: db $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
  0063: db $00,$00,$00
nmi_proximo_byte_da_adpcm:
NMI_ISR:
  0066: d9            EXX
  0067: 08            EX AF,AF_
  0068: 46            LD B,(HL)
  0069: ed 41         OUT (C),B
  006B: 23            INC HL
  006C: 7d            LD A,L
  006D: b7            OR A
  006E: c2 85 00      JP NZ,0x0085
  0071: 7c            LD A,H
  0072: fe c0         CP 0xc0
  0074: da 85 00      JP C,0x0085
  0077: 21 00 80      LD HL,0x8000
  007A: 3a 38 f8      LD A,(0xf838)
  007D: 3c            INC A
  007E: 32 38 f8      LD (0xf838),A
  0081: f6 c0         OR 0xc0
  0083: d3 40         OUT (0x40),A
loc_0085:
  0085: 08            EX AF,AF_
  0086: d9            EXX
  0087: ed 45         RETN
rotina_0089:
  0089: db c0         IN A,(0xc0)
  008B: cb 7f         BIT 0x7,A
  008D: 20 05         JR NZ,0x0094
  008F: fe 41         CP 0x41
  0091: d2 99 00      JP NC,0x0099
loc_0094:
  0094: cd 12 02      CALL 0x0212
  0097: 18 10         JR 0x00a9
loc_0099:
  0099: 21 08 f8      LD HL,0xf808
  009C: 06 08         LD B,0x8
  009E: 4f            LD C,A
loc_009f:
  009F: 7e            LD A,(HL)
  00A0: b7            OR A
  00A1: 28 05         JR Z,0x00a8
  00A3: 23            INC HL
  00A4: 10 f9         DJNZ 0x009f
  00A6: 18 01         JR 0x00a9
loc_00a8:
  00A8: 71            LD (HL),C
loc_00a9:
  00A9: c9            RET
rotina_00aa:
  00AA: af            XOR A
  00AB: d3 40         OUT (0x40),A
  00AD: dd 21 65 00   LD IX,0x65
  00B1: 21 d8 0d      LD HL,0xdd8
  00B4: 06 00         LD B,0x0
  00B6: cd 65 0d      CALL 0x0d65
  00B9: 3e c0         LD A,0xc0
  00BB: d3 40         OUT (0x40),A
  00BD: 3e 15         LD A,0x15
  00BF: 0e 14         LD C,0x14
  00C1: cd c8 0c      CALL 0x0cc8
  00C4: fb            EI
  00C5: c3 00 02      JP 0x0200
  00C8: db $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
  00D8: db $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
  00E8: db $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
  00F8: db $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
  0108: db $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
  0118: db $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
  0128: db $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
  0138: db $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
  0148: db $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
  0158: db $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
  0168: db $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
  0178: db $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
  0188: db $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
  0198: db $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
  01A8: db $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
  01B8: db $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
  01C8: db $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
  01D8: db $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
  01E8: db $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
  01F8: db $00,$00,$00,$00,$00,$00,$00,$00
laco_principal:
  0200: cd b5 0c      CALL 0x0cb5
  0203: cd 3f 0e      CALL 0x0e3f
  0206: cd c7 02      CALL 0x02c7
  0209: cd 23 02      CALL 0x0223
  020C: cd 59 05      CALL 0x0559
  020F: c3 00 02      JP 0x0200
rotina_0212:
  0212: 21 18 f8      LD HL,0xf818
  0215: 06 02         LD B,0x2
  0217: 4f            LD C,A
loc_0218:
  0218: 7e            LD A,(HL)
  0219: fe 80         CP 0x80
  021B: 28 04         JR Z,0x0221
  021D: 23            INC HL
  021E: 10 f8         DJNZ 0x0218
  0220: c9            RET
loc_0221:
  0221: 71            LD (HL),C
  0222: c9            RET
rotina_0223:
  0223: 0e 00         LD C,0x0
  0225: 06 0a         LD B,0xa
  0227: 21 c8 f9      LD HL,0xf9c8
  022A: 11 28 00      LD DE,0x28
loc_022d:
  022D: 19            ADD HL,DE
  022E: 78            LD A,B
  022F: fe 04         CP 0x4
  0231: ca 4a 02      JP Z,0x024a
  0234: fe 03         CP 0x3
  0236: ca 4a 02      JP Z,0x024a
  0239: cb 7e         BIT 0x7,(HL)
  023B: ca 4a 02      JP Z,0x024a
  023E: e5            PUSH HL
  023F: d5            PUSH DE
  0240: b7            OR A
  0241: 11 90 01      LD DE,0x190
  0244: ed 52         SBC HL,DE
  0246: cb d6         SET 0x2,(HL)
  0248: d1            POP DE
  0249: e1            POP HL
loc_024a:
  024A: 10 e1         DJNZ 0x022d
  024C: c9            RET
loc_024d:
  024D: b7            OR A
  024E: ca 56 0b      JP Z,0x0b56
  0251: fe 41         CP 0x41
  0253: d2 5f 0b      JP NC,0x0b5f
  0256: 47            LD B,A
  0257: 3a 14 f8      LD A,(0xf814)
  025A: 90            SUB B
  025B: 67            LD H,A
  025C: 78            LD A,B
  025D: 32 14 f8      LD (0xf814),A
  0260: 0e 00         LD C,0x0
  0262: 06 14         LD B,0x14
  0264: dd 21 38 f8   LD IX,0xf838
  0268: 11 28 00      LD DE,0x28
loc_026b:
  026B: c5            PUSH BC
  026C: dd 19         ADD IX,DE
  026E: 44            LD B,H
  026F: dd 7e 20      LD A,(IX+0x20)
  0272: b7            OR A
  0273: ca c3 02      JP Z,0x02c3
  0276: 3d            DEC A
  0277: e6 07         AND 0x7
  0279: fe 07         CP 0x7
  027B: ca 8b 02      JP Z,0x028b
  027E: fe 05         CP 0x5
  0280: d2 99 02      JP NC,0x0299
  0283: fe 04         CP 0x4
  0285: ca a7 02      JP Z,0x02a7
  0288: c3 b5 02      JP 0x02b5
loc_028b:
  028B: dd 7e 1c      LD A,(IX+0x1c)
  028E: 80            ADD A,B
  028F: fe 7f         CP 0x7f
  0291: da 96 02      JP C,0x0296
  0294: 3e 7f         LD A,0x7f
loc_0296:
  0296: dd 77 1c      LD (IX+0x1c),A
loc_0299:
  0299: dd 7e 1e      LD A,(IX+0x1e)
  029C: 80            ADD A,B
  029D: fe 7f         CP 0x7f
  029F: da a4 02      JP C,0x02a4
  02A2: 3e 7f         LD A,0x7f
loc_02a4:
  02A4: dd 77 1e      LD (IX+0x1e),A
loc_02a7:
  02A7: dd 7e 1d      LD A,(IX+0x1d)
  02AA: 80            ADD A,B
  02AB: fe 7f         CP 0x7f
  02AD: da b2 02      JP C,0x02b2
  02B0: 3e 7f         LD A,0x7f
loc_02b2:
  02B2: dd 77 1d      LD (IX+0x1d),A
loc_02b5:
  02B5: dd 7e 1f      LD A,(IX+0x1f)
  02B8: 80            ADD A,B
  02B9: fe 7f         CP 0x7f
  02BB: da c0 02      JP C,0x02c0
  02BE: 3e 7f         LD A,0x7f
loc_02c0:
  02C0: dd 77 1f      LD (IX+0x1f),A
loc_02c3:
  02C3: c1            POP BC
  02C4: 10 a5         DJNZ 0x026b
  02C6: c9            RET
rotina_02c7:
  02C7: 21 18 f8      LD HL,0xf818
  02CA: 7e            LD A,(HL)
  02CB: 54            LD D,H
  02CC: 5d            LD E,L
  02CD: 23            INC HL
  02CE: 01 01 00      LD BC,0x1
  02D1: ed b0         LDIR
  02D3: 2b            DEC HL
  02D4: 36 80         LD (HL),0x80
executa_comando:
  02D6: cb 7f         BIT 0x7,A
  02D8: ca 4d 02      JP Z,0x024d
  02DB: fe d8         CP 0xd8
  02DD: d0            RET NC
  02DE: e6 7f         AND 0x7f
  02E0: c8            RET Z
  02E1: f5            PUSH AF
  02E2: cd fa 02      CALL 0x02fa
  02E5: f1            POP AF
  02E6: 4f            LD C,A
  02E7: 06 00         LD B,0x0
  02E9: 21 7a 03      LD HL,0x37a
  02EC: 09            ADD HL,BC
  02ED: 09            ADD HL,BC
  02EE: 4e            LD C,(HL)
  02EF: 23            INC HL
  02F0: 46            LD B,(HL)
  02F1: 11 af 00      LD DE,0xaf
  02F4: 19            ADD HL,DE
  02F5: 7e            LD A,(HL)
  02F6: 23            INC HL
  02F7: 66            LD H,(HL)
  02F8: 6f            LD L,A
  02F9: e9            JP (HL)
rotina_02fa:
  02FA: 3d            DEC A
  02FB: 4f            LD C,A
  02FC: 06 00         LD B,0x0
  02FE: 21 2b 03      LD HL,0x32b
  0301: 09            ADD HL,BC
  0302: 7e            LD A,(HL)
  0303: 21 12 f8      LD HL,0xf812
  0306: 47            LD B,A
  0307: b7            OR A
  0308: ca 22 03      JP Z,0x0322
  030B: cb 7f         BIT 0x7,A
  030D: c0            RET NZ
  030E: 7e            LD A,(HL)
  030F: b7            OR A
  0310: ca 1e 03      JP Z,0x031e
  0313: b8            CP B
  0314: 78            LD A,B
  0315: ca 20 03      JP Z,0x0320
  0318: d2 26 03      JP NC,0x0326
  031B: c3 20 03      JP 0x0320
loc_031e:
  031E: 7e            LD A,(HL)
  031F: b0            OR B
loc_0320:
  0320: 77            LD (HL),A
  0321: c9            RET
loc_0322:
  0322: 7e            LD A,(HL)
  0323: b0            OR B
  0324: 77            LD (HL),A
  0325: c9            RET
loc_0326:
  0326: f1            POP AF
  0327: e1            POP HL
  0328: c3 58 05      JP 0x0558
DAT_ram_032b:
  032B: db $80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$80,$01
  033B: db $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$03,$00,$00,$00,$01
  034B: db $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$00,$00,$00,$00,$00,$02
  035B: db $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$01,$01,$00
  036B: db $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$58
  037B: db $05,$4e,$0f,$62,$0f,$6c,$0f,$81,$0f,$49,$10,$3a,$10,$b0,$0f,$c1
  038B: db $0f,$d2,$0f,$e1,$0f,$f2,$0f,$01,$10,$58,$0f,$21,$10,$30,$10,$21
  039B: db $15,$48,$15,$74,$15,$a0,$15,$cc,$15,$e8,$15,$08,$16,$32,$16,$5f
  03AB: db $16,$86,$16,$58,$05,$58,$05,$99,$17,$b7,$17,$de,$17,$07,$18,$a6
  03BB: db $16,$dd,$16,$fd,$16,$24,$17,$5b,$17,$6f,$21,$e0,$21,$16,$22,$a2
  03CB: db $22,$3d,$22,$f5,$22,$58,$05,$58,$05,$58,$05,$58,$05,$58,$05,$3b
  03DB: db $18,$d3,$19,$5b,$1a,$b5,$1f,$dd,$1a,$07,$1b,$a3,$1b,$8c,$1c,$38
  03EB: db $1d,$e4,$1d,$0c,$1e,$61,$1e,$3a,$20,$bb,$20,$e5,$20,$2a,$21,$75
  03FB: db $29,$19,$39,$70,$40,$e4,$4d,$24,$53,$b0,$54,$11,$6d,$3e,$70,$d9
  040B: db $63,$26,$72,$3b,$57,$ee,$5d,$26,$75,$58,$05,$58,$05,$58,$05,$58
  041B: db $05,$58,$05,$58,$05,$58,$05,$58,$05,$58,$05,$58,$05,$58,$05,$58
  042B: db $05,$e6,$04,$e6,$04,$e6,$04,$ec,$04,$ec,$04,$ec,$04,$ec,$04,$ec
  043B: db $04,$e6,$04,$ec,$04,$ec,$04,$ec,$04,$ec,$04,$e6,$04,$e6,$04,$00
  044B: db $05,$00,$05,$00,$05,$00,$05,$00,$05,$00,$05,$00,$05,$00,$05,$00
  045B: db $05,$00,$05,$58,$05,$58,$05,$12,$05,$18,$05,$18,$05,$1e,$05,$06
  046B: db $05,$06,$05,$06,$05,$06,$05,$06,$05,$06,$05,$06,$05,$0c,$05,$06
  047B: db $05,$06,$05,$1e,$05,$58,$05,$58,$05,$58,$05,$58,$05,$58,$05,$24
  048B: db $05,$2a,$05,$2a,$05,$2a,$05,$24,$05,$2a,$05,$2a,$05,$2a,$05,$2a
  049B: db $05,$24,$05,$24,$05,$30,$05,$24,$05,$36,$05,$00,$05,$00,$05,$f2
  04AB: db $04,$f2,$04,$f2,$04,$f2,$04,$f2,$04,$f2,$04,$f2,$04,$f2,$04,$f2
  04BB: db $04,$f2,$04,$f2,$04,$f2,$04,$f2,$04,$58,$05,$58,$05,$58,$05,$58
  04CB: db $05,$58,$05,$58,$05,$58,$05,$58,$05,$58,$05,$58,$05,$58,$05
para_tudo:
  04DA: af            XOR A
  04DB: 32 04 f8      LD (0xf804),A
  04DE: 32 05 f8      LD (0xf805),A
  04E1: d3 40         OUT (0x40),A
  04E3: c3 58 05      JP 0x0558
inicio_do_comando_81:
  04E6: 11 a0 f9      LD DE,0xf9a0
  04E9: c3 3c 05      JP 0x053c
inicio_do_comando_84:
  04EC: 11 c8 f9      LD DE,0xf9c8
  04EF: c3 3c 05      JP 0x053c
inicio_do_comando_C0:
  04F2: 3e 40         LD A,0x40
  04F4: 32 14 f8      LD (0xf814),A
  04F7: cd 5f 0b      CALL 0x0b5f
  04FA: 11 60 f8      LD DE,0xf860
  04FD: c3 3c 05      JP 0x053c
inicio_do_comando_90:
  0500: 11 f0 f9      LD DE,0xf9f0
  0503: c3 3c 05      JP 0x053c
inicio_do_comando_A0:
  0506: 11 f0 f9      LD DE,0xf9f0
  0509: c3 3c 05      JP 0x053c
inicio_do_comando_A7:
  050C: 11 40 fa      LD DE,0xfa40
  050F: c3 3c 05      JP 0x053c
inicio_do_comando_9C:
  0512: 11 90 fa      LD DE,0xfa90
  0515: c3 3c 05      JP 0x053c
inicio_do_comando_9D:
  0518: 11 f0 f9      LD DE,0xf9f0
  051B: c3 3c 05      JP 0x053c
inicio_do_comando_9F:
  051E: 11 40 fa      LD DE,0xfa40
  0521: c3 3c 05      JP 0x053c
inicio_do_comando_B0:
  0524: 11 40 fa      LD DE,0xfa40
  0527: c3 3c 05      JP 0x053c
inicio_do_comando_B1:
  052A: 11 f0 f9      LD DE,0xf9f0
  052D: c3 3c 05      JP 0x053c
inicio_do_comando_BB:
  0530: 11 f0 f9      LD DE,0xf9f0
  0533: c3 3c 05      JP 0x053c
inicio_do_comando_BD:
  0536: 11 90 fa      LD DE,0xfa90
  0539: c3 3c 05      JP 0x053c
cria_canais:
  053C: c5            PUSH BC
  053D: e1            POP HL
  053E: 46            LD B,(HL)
  053F: 23            INC HL
loc_0540:
  0540: c5            PUSH BC
  0541: 01 09 00      LD BC,0x9
  0544: ed b0         LDIR
  0546: 3e 28         LD A,0x28
  0548: 12            LD (DE),A
  0549: 13            INC DE
  054A: 3e 02         LD A,0x2
  054C: 12            LD (DE),A
  054D: 13            INC DE
  054E: af            XOR A
  054F: 06 1d         LD B,0x1d
loc_0551:
  0551: 12            LD (DE),A
  0552: 13            INC DE
  0553: 10 fc         DJNZ 0x0551
  0555: c1            POP BC
  0556: 10 e8         DJNZ 0x0540
comando_vazio:
  0558: c9            RET
atualiza_20_canais:
  0559: dd 21 60 f8   LD IX,0xf860
  055D: 06 14         LD B,0x14
loc_055f:
  055F: c5            PUSH BC
  0560: dd cb 00 7e   BIT 0x7,(IX+0x0)
  0564: c4 70 05      CALL NZ,0x0570
  0567: 11 28 00      LD DE,0x28
  056A: dd 19         ADD IX,DE
  056C: c1            POP BC
  056D: 10 f0         DJNZ 0x055f
  056F: c9            RET
atualiza_canal:
  0570: dd 5e 0c      LD E,(IX+0xc)
  0573: dd 56 0d      LD D,(IX+0xd)
  0576: 13            INC DE
  0577: dd 73 0c      LD (IX+0xc),E
  057A: dd 72 0d      LD (IX+0xd),D
  057D: dd 6e 0a      LD L,(IX+0xa)
  0580: dd 66 0b      LD H,(IX+0xb)
  0583: b7            OR A
  0584: ed 52         SBC HL,DE
  0586: cc aa 07      CALL Z,0x07aa
  0589: dd 7e 16      LD A,(IX+0x16)
  058C: b7            OR A
  058D: c4 13 06      CALL NZ,0x0613
  0590: cd 52 07      CALL 0x0752
  0593: dd cb 00 6e   BIT 0x5,(IX+0x0)
  0597: c2 cc 06      JP NZ,0x06cc
  059A: dd 7e 06      LD A,(IX+0x6)
  059D: b7            OR A
  059E: c4 85 06      CALL NZ,0x0685
  05A1: dd 7e 12      LD A,(IX+0x12)
  05A4: fe ff         CP 0xff
  05A6: c2 b3 05      JP NZ,0x05b3
  05A9: dd 7e 01      LD A,(IX+0x1)
  05AC: e6 07         AND 0x7
  05AE: 0e 08         LD C,0x8
  05B0: c3 c3 0c      JP 0x0cc3
loc_05b3:
  05B3: dd cb 00 4e   BIT 0x1,(IX+0x0)
  05B7: c2 ea 05      JP NZ,0x05ea
  05BA: dd 7e 06      LD A,(IX+0x6)
  05BD: b7            OR A
  05BE: ca d3 05      JP Z,0x05d3
  05C1: dd 7e 01      LD A,(IX+0x1)
  05C4: e6 07         AND 0x7
  05C6: 47            LD B,A
  05C7: c6 30         ADD A,0x30
  05C9: 4f            LD C,A
  05CA: dd 7e 13      LD A,(IX+0x13)
  05CD: cd c3 0c      CALL 0x0cc3
  05D0: c3 e0 05      JP 0x05e0
loc_05d3:
  05D3: dd 7e 01      LD A,(IX+0x1)
  05D6: e6 07         AND 0x7
  05D8: 0e 30         LD C,0x30
  05DA: 81            ADD A,C
  05DB: 4f            LD C,A
  05DC: af            XOR A
  05DD: cd c3 0c      CALL 0x0cc3
loc_05e0:
  05E0: dd 7e 01      LD A,(IX+0x1)
  05E3: e6 07         AND 0x7
  05E5: c6 28         ADD A,0x28
  05E7: 4f            LD C,A
  05E8: 18 02         JR 0x05ec
loc_05ea:
  05EA: 0e 0f         LD C,0xf
loc_05ec:
  05EC: dd 7e 12      LD A,(IX+0x12)
  05EF: cd c3 0c      CALL 0x0cc3
loc_05f2:
  05F2: dd cb 00 46   BIT 0x0,(IX+0x0)
  05F6: c0            RET NZ
  05F7: dd 7e 0c      LD A,(IX+0xc)
  05FA: dd 66 0d      LD H,(IX+0xd)
  05FD: b4            OR H
  05FE: c0            RET NZ
  05FF: 06 40         LD B,0x40
loc_0601:
  0601: 00            NOP
  0602: 10 fd         DJNZ 0x0601
  0604: dd 7e 01      LD A,(IX+0x1)
  0607: e6 07         AND 0x7
  0609: 0e 08         LD C,0x8
  060B: cd c3 0c      CALL 0x0cc3
  060E: f6 78         OR 0x78
  0610: c3 c3 0c      JP 0x0cc3
passo_do_envelope:
  0613: 21 58 10      LD HL,0x1058
  0616: cd 9f 07      CALL 0x079f
  0619: 18 04         JR 0x061f
loc_061b:
  061B: dd 36 0e 00   LD (IX+0xe),0x0
loc_061f:
  061F: e5            PUSH HL
  0620: dd 7e 0e      LD A,(IX+0xe)
  0623: 4f            LD C,A
  0624: 06 00         LD B,0x0
  0626: 09            ADD HL,BC
  0627: 7e            LD A,(HL)
  0628: e1            POP HL
  0629: fe fd         CP 0xfd
  062B: 28 ee         JR Z,0x061b
  062D: fe fe         CP 0xfe
  062F: 20 05         JR NZ,0x0636
  0631: dd 35 0e      DEC (IX+0xe)
  0634: 18 e9         JR 0x061f
loc_0636:
  0636: fe fc         CP 0xfc
  0638: 20 17         JR NZ,0x0651
  063A: e5            PUSH HL
  063B: e5            PUSH HL
  063C: 06 00         LD B,0x0
  063E: dd 4e 0e      LD C,(IX+0xe)
  0641: 09            ADD HL,BC
  0642: 23            INC HL
  0643: 7e            LD A,(HL)
  0644: 23            INC HL
  0645: 66            LD H,(HL)
  0646: 6f            LD L,A
  0647: c1            POP BC
  0648: b7            OR A
  0649: ed 42         SBC HL,BC
  064B: dd 75 0e      LD (IX+0xe),L
  064E: e1            POP HL
  064F: 18 ce         JR 0x061f
loc_0651:
  0651: dd 34 0e      INC (IX+0xe)
  0654: 5f            LD E,A
  0655: dd 7e 01      LD A,(IX+0x1)
  0658: e6 07         AND 0x7
  065A: c6 78         ADD A,0x78
  065C: 4f            LD C,A
  065D: dd 7e 08      LD A,(IX+0x8)
  0660: 57            LD D,A
  0661: e6 f9         AND 0xf9
  0663: cb 4a         BIT 0x1,D
  0665: ca 6a 06      JP Z,0x066a
  0668: cb d7         SET 0x2,A
loc_066a:
  066A: cb 52         BIT 0x2,D
  066C: ca 71 06      JP Z,0x0671
  066F: cb cf         SET 0x1,A
loc_0671:
  0671: 06 04         LD B,0x4
  0673: 16 08         LD D,0x8
loc_0675:
  0675: 0f            RRCA
  0676: f5            PUSH AF
  0677: d2 7e 06      JP NC,0x067e
  067A: 7b            LD A,E
  067B: cd c3 0c      CALL 0x0cc3
loc_067e:
  067E: 79            LD A,C
  067F: 92            SUB D
  0680: 4f            LD C,A
  0681: f1            POP AF
  0682: 10 f1         DJNZ 0x0675
  0684: c9            RET
passo_do_vibrato:
  0685: 21 60 10      LD HL,0x1060
  0688: cd 9f 07      CALL 0x079f
  068B: 18 04         JR 0x0691
loc_068d:
  068D: dd 36 0f 00   LD (IX+0xf),0x0
loc_0691:
  0691: e5            PUSH HL
  0692: dd 7e 0f      LD A,(IX+0xf)
  0695: 4f            LD C,A
  0696: 06 00         LD B,0x0
  0698: 09            ADD HL,BC
  0699: 7e            LD A,(HL)
  069A: e1            POP HL
  069B: fe fd         CP 0xfd
  069D: 28 ee         JR Z,0x068d
  069F: fe fe         CP 0xfe
  06A1: 20 05         JR NZ,0x06a8
  06A3: dd 35 0f      DEC (IX+0xf)
  06A6: 18 e9         JR 0x0691
loc_06a8:
  06A8: fe fc         CP 0xfc
  06AA: 20 17         JR NZ,0x06c3
  06AC: e5            PUSH HL
  06AD: e5            PUSH HL
  06AE: 06 00         LD B,0x0
  06B0: dd 4e 0f      LD C,(IX+0xf)
  06B3: 09            ADD HL,BC
  06B4: 23            INC HL
  06B5: 7e            LD A,(HL)
  06B6: 23            INC HL
  06B7: 66            LD H,(HL)
  06B8: 6f            LD L,A
  06B9: c1            POP BC
  06BA: b7            OR A
  06BB: ed 42         SBC HL,BC
  06BD: dd 75 0f      LD (IX+0xf),L
  06C0: e1            POP HL
  06C1: 18 ce         JR 0x0691
loc_06c3:
  06C3: dd 34 0f      INC (IX+0xf)
  06C6: 17            RLA
  06C7: 17            RLA
  06C8: dd 77 13      LD (IX+0x13),A
  06CB: c9            RET
passo_do_deslizamento:
  06CC: dd 66 13      LD H,(IX+0x13)
  06CF: dd 6e 12      LD L,(IX+0x12)
  06D2: 11 ff ff      LD DE,0xffff
  06D5: b7            OR A
  06D6: ed 52         SBC HL,DE
  06D8: c8            RET Z
  06D9: dd 56 13      LD D,(IX+0x13)
  06DC: dd 5e 12      LD E,(IX+0x12)
  06DF: dd 66 15      LD H,(IX+0x15)
  06E2: dd 6e 14      LD L,(IX+0x14)
  06E5: b7            OR A
  06E6: ed 52         SBC HL,DE
  06E8: f5            PUSH AF
  06E9: fc 97 07      CALL M,0x0797
  06EC: eb            EX DE,HL
  06ED: dd 46 0d      LD B,(IX+0xd)
  06F0: dd 4e 0c      LD C,(IX+0xc)
  06F3: cd 68 0c      CALL 0x0c68
  06F6: dd 56 0b      LD D,(IX+0xb)
  06F9: dd 5e 0a      LD E,(IX+0xa)
  06FC: cd 3c 0c      CALL 0x0c3c
  06FF: f1            POP AF
  0700: fc 97 07      CALL M,0x0797
  0703: dd 56 13      LD D,(IX+0x13)
  0706: dd 5e 12      LD E,(IX+0x12)
  0709: 19            ADD HL,DE
  070A: e5            PUSH HL
  070B: cb 3c         SRL H
  070D: cb 1d         RR L
  070F: cb 3c         SRL H
  0711: cb 1d         RR L
  0713: cb 3c         SRL H
  0715: cb 1d         RR L
  0717: 3e 60         LD A,0x60
  0719: bd            CP L
  071A: 20 01         JR NZ,0x071d
  071C: 2d            DEC L
loc_071d:
  071D: eb            EX DE,HL
  071E: 21 78 0d      LD HL,0xd78
  0721: 19            ADD HL,DE
  0722: dd 7e 01      LD A,(IX+0x1)
  0725: e6 07         AND 0x7
  0727: 0e 28         LD C,0x28
  0729: 81            ADD A,C
  072A: 4f            LD C,A
  072B: 7e            LD A,(HL)
  072C: cd c3 0c      CALL 0x0cc3
  072F: d1            POP DE
  0730: 3e 07         LD A,0x7
  0732: a3            AND E
  0733: 5f            LD E,A
  0734: 16 00         LD D,0x0
  0736: 21 4a 07      LD HL,0x74a
  0739: 19            ADD HL,DE
  073A: dd 7e 01      LD A,(IX+0x1)
  073D: e6 07         AND 0x7
  073F: 0e 30         LD C,0x30
  0741: 81            ADD A,C
  0742: 4f            LD C,A
  0743: 7e            LD A,(HL)
  0744: cd c3 0c      CALL 0x0cc3
  0747: c3 f2 05      JP 0x05f2
DAT_ram_074a:
  074A: db $00,$20,$40,$60,$80,$a0,$c0,$e0
rotina_0752:
  0752: dd 7e 20      LD A,(IX+0x20)
  0755: b7            OR A
  0756: c8            RET Z
  0757: 3d            DEC A
  0758: fe 07         CP 0x7
  075A: ca 6a 07      JP Z,0x076a
  075D: fe 05         CP 0x5
  075F: d2 75 07      JP NC,0x0775
  0762: fe 04         CP 0x4
  0764: ca 80 07      JP Z,0x0780
  0767: c3 8b 07      JP 0x078b
loc_076a:
  076A: 0e 00         LD C,0x0
  076C: cd eb 0a      CALL 0x0aeb
  076F: dd 7e 1c      LD A,(IX+0x1c)
  0772: cd c3 0c      CALL 0x0cc3
loc_0775:
  0775: 0e 08         LD C,0x8
  0777: cd eb 0a      CALL 0x0aeb
  077A: dd 7e 1e      LD A,(IX+0x1e)
  077D: cd c3 0c      CALL 0x0cc3
loc_0780:
  0780: 0e 10         LD C,0x10
  0782: cd eb 0a      CALL 0x0aeb
  0785: dd 7e 1d      LD A,(IX+0x1d)
  0788: cd c3 0c      CALL 0x0cc3
loc_078b:
  078B: 0e 18         LD C,0x18
  078D: cd eb 0a      CALL 0x0aeb
  0790: dd 7e 1f      LD A,(IX+0x1f)
  0793: cd c3 0c      CALL 0x0cc3
  0796: c9            RET
rotina_0797:
  0797: 7c            LD A,H
  0798: 2f            CPL
  0799: 67            LD H,A
  079A: 7d            LD A,L
  079B: 2f            CPL
  079C: 6f            LD L,A
  079D: 23            INC HL
  079E: c9            RET
pega_ponteiro_da_tabela:
  079F: 3d            DEC A
  07A0: 4f            LD C,A
  07A1: 06 00         LD B,0x0
  07A3: 09            ADD HL,BC
  07A4: 09            ADD HL,BC
  07A5: 7e            LD A,(HL)
  07A6: 23            INC HL
  07A7: 66            LD H,(HL)
  07A8: 6f            LD L,A
  07A9: c9            RET
le_partitura:
  07AA: dd 5e 03      LD E,(IX+0x3)
  07AD: dd 56 04      LD D,(IX+0x4)
  07B0: 1a            LD A,(DE)
  07B1: 13            INC DE
  07B2: fe e0         CP 0xe0
  07B4: d2 6b 08      JP NC,0x086b
  07B7: dd cb 00 66   BIT 0x4,(IX+0x0)
  07BB: c2 5c 08      JP NZ,0x085c
  07BE: dd cb 00 6e   BIT 0x5,(IX+0x0)
  07C2: c2 21 08      JP NZ,0x0821
  07C5: dd cb 00 4e   BIT 0x1,(IX+0x0)
  07C9: c2 0a 08      JP NZ,0x080a
  07CC: b7            OR A
  07CD: c2 d7 07      JP NZ,0x07d7
  07D0: dd 36 12 ff   LD (IX+0x12),0xff
  07D4: c3 e6 07      JP 0x07e6
loc_07d7:
  07D7: 3d            DEC A
  07D8: dd 86 05      ADD A,(IX+0x5)
  07DB: 21 78 0d      LD HL,0xd78
  07DE: 4f            LD C,A
  07DF: 06 00         LD B,0x0
  07E1: 09            ADD HL,BC
  07E2: 7e            LD A,(HL)
  07E3: dd 77 12      LD (IX+0x12),A
loc_07e6:
  07E6: 1a            LD A,(DE)
  07E7: 26 00         LD H,0x0
  07E9: dd 6e 02      LD L,(IX+0x2)
  07EC: cd 7d 0c      CALL 0x0c7d
  07EF: dd 75 0a      LD (IX+0xa),L
  07F2: dd 74 0b      LD (IX+0xb),H
  07F5: 13            INC DE
  07F6: dd 73 03      LD (IX+0x3),E
  07F9: dd 72 04      LD (IX+0x4),D
  07FC: af            XOR A
  07FD: dd 77 0e      LD (IX+0xe),A
rotina_0800:
  0800: dd 77 0f      LD (IX+0xf),A
  0803: dd 77 0c      LD (IX+0xc),A
  0806: dd 77 0d      LD (IX+0xd),A
  0809: c9            RET
loc_080a:
  080A: b7            OR A
  080B: ca 1a 08      JP Z,0x081a
  080E: 3d            DEC A
  080F: dd 86 05      ADD A,(IX+0x5)
  0812: cb ff         SET 0x7,A
  0814: dd 77 12      LD (IX+0x12),A
  0817: c3 e6 07      JP 0x07e6
loc_081a:
  081A: dd 36 12 ff   LD (IX+0x12),0xff
  081E: c3 e6 07      JP 0x07e6
loc_0821:
  0821: b7            OR A
  0822: dd 86 05      ADD A,(IX+0x5)
  0825: ca 4a 08      JP Z,0x084a
  0828: 3d            DEC A
  0829: 26 00         LD H,0x0
  082B: 6f            LD L,A
  082C: 29            ADD HL,HL
  082D: 29            ADD HL,HL
  082E: 29            ADD HL,HL
  082F: dd 75 12      LD (IX+0x12),L
  0832: dd 74 13      LD (IX+0x13),H
  0835: 1a            LD A,(DE)
  0836: 13            INC DE
  0837: 3d            DEC A
  0838: dd 86 05      ADD A,(IX+0x5)
  083B: 26 00         LD H,0x0
  083D: 6f            LD L,A
  083E: 29            ADD HL,HL
  083F: 29            ADD HL,HL
  0840: 29            ADD HL,HL
  0841: dd 75 14      LD (IX+0x14),L
  0844: dd 74 15      LD (IX+0x15),H
  0847: c3 e6 07      JP 0x07e6
loc_084a:
  084A: 3e ff         LD A,0xff
  084C: dd 77 12      LD (IX+0x12),A
  084F: dd 77 13      LD (IX+0x13),A
  0852: dd 77 14      LD (IX+0x14),A
  0855: dd 77 15      LD (IX+0x15),A
  0858: 13            INC DE
  0859: c3 e6 07      JP 0x07e6
loc_085c:
  085C: dd cb 00 46   BIT 0x0,(IX+0x0)
  0860: c2 e6 07      JP NZ,0x07e6
  0863: d5            PUSH DE
  0864: cd d6 02      CALL 0x02d6
  0867: d1            POP DE
  0868: c3 e6 07      JP 0x07e6
loc_086b:
  086B: 21 7e 08      LD HL,0x87e
  086E: e5            PUSH HL
  086F: e6 1f         AND 0x1f
  0871: 21 82 08      LD HL,0x882
  0874: 4f            LD C,A
  0875: 06 00         LD B,0x0
  0877: 09            ADD HL,BC
  0878: 09            ADD HL,BC
  0879: 7e            LD A,(HL)
  087A: 23            INC HL
  087B: 66            LD H,(HL)
  087C: 6f            LD L,A
switchD:
  087D: e9            JP (HL)
  087E: db $13,$c3,$b0,$07
switchdataD_ram:0882:
  0882: db $50,$09,$c5,$08,$d2,$08,$50,$09,$90,$09,$d3,$08,$e5,$08,$ef,$08
  0892: db $f5,$08,$10,$09,$23,$09,$29,$09,$31,$09,$48,$09,$58,$09,$62,$09
  08A2: db $68,$09,$0d,$0a,$d9,$08,$2a,$0a,$52,$09,$6e,$09,$74,$09,$40,$0a
  08B2: db $7a,$09,$85,$09,$f0,$09,$90,$09,$f4,$08,$ca,$08,$c0,$08
partitura_comando_FE:
caseD_1e:
  08C0: 1a            LD A,(DE)
  08C1: 32 18 f8      LD (0xf818),A
  08C4: c9            RET
partitura_comando_E1:
caseD_1:
  08C5: 1a            LD A,(DE)
  08C6: dd 77 02      LD (IX+0x2),A
  08C9: c9            RET
partitura_comando_FD:
caseD_1d:
  08CA: 1a            LD A,(DE)
  08CB: dd 86 02      ADD A,(IX+0x2)
  08CE: dd 77 02      LD (IX+0x2),A
  08D1: c9            RET
partitura_comando_E2:
caseD_2:
  08D2: c9            RET
partitura_comando_E5:
caseD_5:
  08D3: dd cb 00 ce   SET 0x1,(IX+0x0)
  08D7: 1b            DEC DE
  08D8: c9            RET
partitura_comando_F2:
caseD_12:
  08D9: 0e 0f         LD C,0xf
  08DB: af            XOR A
  08DC: cd c8 0c      CALL 0x0cc8
  08DF: dd cb 00 8e   RES 0x1,(IX+0x0)
  08E3: 1b            DEC DE
  08E4: c9            RET
partitura_comando_E6:
caseD_6:
  08E5: 1a            LD A,(DE)
  08E6: dd 77 16      LD (IX+0x16),A
  08E9: 13            INC DE
  08EA: 1a            LD A,(DE)
  08EB: dd 77 08      LD (IX+0x8),A
  08EE: c9            RET
partitura_comando_E7:
caseD_7:
  08EF: 1a            LD A,(DE)
  08F0: dd 77 06      LD (IX+0x6),A
  08F3: c9            RET
partitura_comando_FC:
caseD_1c:
  08F4: c9            RET
partitura_comando_E8:
caseD_8:
  08F5: 1a            LD A,(DE)
  08F6: 4f            LD C,A
  08F7: 13            INC DE
  08F8: 1a            LD A,(DE)
  08F9: 47            LD B,A
  08FA: c5            PUSH BC
  08FB: dd e5         PUSH IX
  08FD: e1            POP HL
  08FE: dd 35 09      DEC (IX+0x9)
  0901: dd 4e 09      LD C,(IX+0x9)
  0904: dd 35 09      DEC (IX+0x9)
  0907: 06 00         LD B,0x0
  0909: 09            ADD HL,BC
  090A: 72            LD (HL),D
  090B: 2b            DEC HL
  090C: 73            LD (HL),E
  090D: d1            POP DE
  090E: 1b            DEC DE
  090F: c9            RET
partitura_comando_E9:
caseD_9:
  0910: dd e5         PUSH IX
  0912: e1            POP HL
  0913: dd 4e 09      LD C,(IX+0x9)
  0916: 06 00         LD B,0x0
  0918: 09            ADD HL,BC
  0919: 5e            LD E,(HL)
  091A: 23            INC HL
  091B: 56            LD D,(HL)
  091C: dd 34 09      INC (IX+0x9)
  091F: dd 34 09      INC (IX+0x9)
  0922: c9            RET
partitura_comando_EA:
caseD_a:
  0923: eb            EX DE,HL
  0924: 5e            LD E,(HL)
  0925: 23            INC HL
  0926: 56            LD D,(HL)
  0927: 1b            DEC DE
  0928: c9            RET
partitura_comando_EB:
caseD_b:
  0929: 1a            LD A,(DE)
  092A: dd 86 05      ADD A,(IX+0x5)
  092D: dd 77 05      LD (IX+0x5),A
  0930: c9            RET
partitura_comando_EC:
caseD_c:
  0931: 1a            LD A,(DE)
  0932: 13            INC DE
  0933: c6 17         ADD A,0x17
  0935: 4f            LD C,A
  0936: 06 00         LD B,0x0
  0938: dd e5         PUSH IX
  093A: e1            POP HL
  093B: 09            ADD HL,BC
  093C: 7e            LD A,(HL)
  093D: b7            OR A
  093E: 20 02         JR NZ,0x0942
  0940: 1a            LD A,(DE)
  0941: 77            LD (HL),A
loc_0942:
  0942: 13            INC DE
  0943: 35            DEC (HL)
  0944: 20 dd         JR NZ,0x0923
  0946: 13            INC DE
  0947: c9            RET
partitura_comando_ED:
caseD_d:
  0948: dd cb 00 ee   SET 0x5,(IX+0x0)
  094C: dd cb 00 86   RES 0x0,(IX+0x0)
partitura_comando_E0:
caseD_0:
caseD_3:
  0950: 1b            DEC DE
  0951: c9            RET
partitura_comando_F4:
caseD_14:
  0952: dd cb 00 c6   SET 0x0,(IX+0x0)
  0956: 1b            DEC DE
  0957: c9            RET
partitura_comando_EE:
caseD_e:
  0958: dd cb 00 ae   RES 0x5,(IX+0x0)
  095C: dd cb 00 86   RES 0x0,(IX+0x0)
  0960: 1b            DEC DE
  0961: c9            RET
partitura_comando_EF:
caseD_f:
  0962: dd cb 00 de   SET 0x3,(IX+0x0)
  0966: 1b            DEC DE
  0967: c9            RET
partitura_comando_F0:
caseD_10:
  0968: dd cb 00 9e   RES 0x3,(IX+0x0)
  096C: 1b            DEC DE
  096D: c9            RET
partitura_comando_F5:
caseD_15:
  096E: dd cb 00 e6   SET 0x4,(IX+0x0)
  0972: 1b            DEC DE
  0973: c9            RET
partitura_comando_F6:
caseD_16:
  0974: dd cb 00 a6   RES 0x4,(IX+0x0)
  0978: 1b            DEC DE
  0979: c9            RET
partitura_comando_F8:
caseD_18:
  097A: 3a 12 f8      LD A,(0xf812)
  097D: e6 f0         AND 0xf0
  097F: 32 12 f8      LD (0xf812),A
  0982: c3 91 09      JP 0x0991
partitura_comando_F9:
caseD_19:
  0985: 3a 12 f8      LD A,(0xf812)
  0988: e6 cf         AND 0xcf
  098A: 32 12 f8      LD (0xf812),A
  098D: c3 91 09      JP 0x0991
partitura_comando_E4:
caseD_4:
caseD_1b:
  0990: af            XOR A
loc_0991:
  0991: 32 12 f8      LD (0xf812),A
  0994: dd e5         PUSH IX
  0996: dd e5         PUSH IX
  0998: fd e1         POP IY
  099A: fd 7e 01      LD A,(IY+0x1)
  099D: e6 07         AND 0x7
  099F: 47            LD B,A
  09A0: 21 36 0e      LD HL,0xe36
  09A3: cd 65 0d      CALL 0x0d65
  09A6: 78            LD A,B
  09A7: 0e 08         LD C,0x8
  09A9: cd c8 0c      CALL 0x0cc8
  09AC: af            XOR A
  09AD: 0e 0f         LD C,0xf
  09AF: cd c8 0c      CALL 0x0cc8
  09B2: fd 36 00 00   LD (IY+0x0),0x0
  09B6: 21 ef f9      LD HL,0xf9ef
  09B9: fd e5         PUSH IY
  09BB: d1            POP DE
  09BC: ed 52         SBC HL,DE
  09BE: d2 eb 09      JP NC,0x09eb
  09C1: eb            EX DE,HL
  09C2: 11 90 01      LD DE,0x190
  09C5: b7            OR A
  09C6: ed 52         SBC HL,DE
  09C8: cb 7e         BIT 0x7,(HL)
  09CA: ca eb 09      JP Z,0x09eb
  09CD: cb 96         RES 0x2,(HL)
  09CF: e5            PUSH HL
  09D0: dd e1         POP IX
  09D2: dd 7e 07      LD A,(IX+0x7)
  09D5: b7            OR A
  09D6: ca eb 09      JP Z,0x09eb
  09D9: 21 b2 10      LD HL,0x10b2
  09DC: cd 9f 07      CALL 0x079f
  09DF: dd 7e 01      LD A,(IX+0x1)
  09E2: e6 07         AND 0x7
  09E4: 47            LD B,A
  09E5: cd d7 0c      CALL 0x0cd7
  09E8: cd 97 0a      CALL 0x0a97
loc_09eb:
  09EB: dd e1         POP IX
  09ED: e1            POP HL
  09EE: e1            POP HL
  09EF: c9            RET
partitura_comando_FA:
caseD_1a:
  09F0: dd e5         PUSH IX
  09F2: dd e5         PUSH IX
  09F4: fd e1         POP IY
  09F6: fd 7e 01      LD A,(IY+0x1)
  09F9: e6 07         AND 0x7
  09FB: 47            LD B,A
  09FC: 21 36 0e      LD HL,0xe36
  09FF: cd 65 0d      CALL 0x0d65
  0A02: 78            LD A,B
  0A03: 0e 08         LD C,0x8
  0A05: cd c8 0c      CALL 0x0cc8
  0A08: dd e1         POP IX
  0A0A: e1            POP HL
  0A0B: e1            POP HL
  0A0C: c9            RET
partitura_comando_F1:
caseD_11:
  0A0D: 1a            LD A,(DE)
  0A0E: dd 77 07      LD (IX+0x7),A
  0A11: b7            OR A
  0A12: c8            RET Z
  0A13: 21 b2 10      LD HL,0x10b2
  0A16: cd 9f 07      CALL 0x079f
  0A19: dd 7e 01      LD A,(IX+0x1)
  0A1C: e6 07         AND 0x7
  0A1E: 47            LD B,A
  0A1F: cd d7 0c      CALL 0x0cd7
  0A22: af            XOR A
  0A23: dd 77 1b      LD (IX+0x1b),A
  0A26: cd fb 0a      CALL 0x0afb
  0A29: c9            RET
partitura_comando_F3:
caseD_13:
  0A2A: 3a 08 f8      LD A,(0xf808)
  0A2D: b7            OR A
  0A2E: c2 f5 0a      JP NZ,0x0af5
  0A31: 2a 04 f8      LD HL,(0xf804)
  0A34: 7d            LD A,L
  0A35: b4            OR H
  0A36: c2 f5 0a      JP NZ,0x0af5
  0A39: 3e 30         LD A,0x30
  0A3B: 32 08 f8      LD (0xf808),A
  0A3E: 1b            DEC DE
  0A3F: c9            RET
partitura_comando_F7:
caseD_17:
  0A40: 1a            LD A,(DE)
  0A41: 4f            LD C,A
  0A42: dd 7e 01      LD A,(IX+0x1)
  0A45: e6 07         AND 0x7
  0A47: c6 60         ADD A,0x60
  0A49: 81            ADD A,C
  0A4A: 4f            LD C,A
  0A4B: 13            INC DE
  0A4C: 1a            LD A,(DE)
  0A4D: 47            LD B,A
  0A4E: cd 55 0a      CALL 0x0a55
  0A51: 78            LD A,B
  0A52: c3 c3 0c      JP 0x0cc3
rotina_0a55:
  0A55: c5            PUSH BC
  0A56: 79            LD A,C
  0A57: d6 60         SUB 0x60
  0A59: fe 08         CP 0x8
  0A5B: da 77 0a      JP C,0x0a77
  0A5E: fe 10         CP 0x10
  0A60: da 8b 0a      JP C,0x0a8b
  0A63: fe 18         CP 0x18
  0A65: da 81 0a      JP C,0x0a81
  0A68: fe 20         CP 0x20
  0A6A: d2 92 0a      JP NC,0x0a92
  0A6D: dd 70 1f      LD (IX+0x1f),B
  0A70: dd cb 1b de   SET 0x3,(IX+0x1b)
  0A74: c3 92 0a      JP 0x0a92
loc_0a77:
  0A77: dd 70 1c      LD (IX+0x1c),B
  0A7A: dd cb 1b c6   SET 0x0,(IX+0x1b)
  0A7E: c3 92 0a      JP 0x0a92
loc_0a81:
  0A81: dd 70 1d      LD (IX+0x1d),B
  0A84: dd cb 1b ce   SET 0x1,(IX+0x1b)
  0A88: c3 92 0a      JP 0x0a92
loc_0a8b:
  0A8B: dd 70 1e      LD (IX+0x1e),B
  0A8E: dd cb 1b d6   SET 0x2,(IX+0x1b)
loc_0a92:
  0A92: cd fb 0a      CALL 0x0afb
  0A95: c1            POP BC
  0A96: c9            RET
rotina_0a97:
  0A97: dd 7e 1b      LD A,(IX+0x1b)
  0A9A: b7            OR A
  0A9B: c8            RET Z
  0A9C: 06 04         LD B,0x4
loc_0a9e:
  0A9E: 0f            RRCA
  0A9F: d2 e8 0a      JP NC,0x0ae8
  0AA2: f5            PUSH AF
  0AA3: 78            LD A,B
  0AA4: fe 01         CP 0x1
  0AA6: ca bb 0a      JP Z,0x0abb
  0AA9: fe 02         CP 0x2
  0AAB: ca dc 0a      JP Z,0x0adc
  0AAE: fe 03         CP 0x3
  0AB0: ca d1 0a      JP Z,0x0ad1
  0AB3: fe 04         CP 0x4
  0AB5: ca c6 0a      JP Z,0x0ac6
  0AB8: c3 e7 0a      JP 0x0ae7
loc_0abb:
  0ABB: 0e 18         LD C,0x18
  0ABD: cd eb 0a      CALL 0x0aeb
  0AC0: dd 7e 1f      LD A,(IX+0x1f)
  0AC3: c3 e4 0a      JP 0x0ae4
loc_0ac6:
  0AC6: 0e 00         LD C,0x0
  0AC8: cd eb 0a      CALL 0x0aeb
  0ACB: dd 7e 1c      LD A,(IX+0x1c)
  0ACE: c3 e4 0a      JP 0x0ae4
loc_0ad1:
  0AD1: 0e 10         LD C,0x10
  0AD3: cd eb 0a      CALL 0x0aeb
  0AD6: dd 7e 1d      LD A,(IX+0x1d)
  0AD9: c3 e4 0a      JP 0x0ae4
loc_0adc:
  0ADC: 0e 08         LD C,0x8
  0ADE: cd eb 0a      CALL 0x0aeb
  0AE1: dd 7e 1e      LD A,(IX+0x1e)
loc_0ae4:
  0AE4: cd c8 0c      CALL 0x0cc8
loc_0ae7:
  0AE7: f1            POP AF
loc_0ae8:
  0AE8: 10 b4         DJNZ 0x0a9e
  0AEA: c9            RET
rotina_0aeb:
  0AEB: dd 7e 01      LD A,(IX+0x1)
  0AEE: e6 07         AND 0x7
  0AF0: c6 60         ADD A,0x60
  0AF2: 81            ADD A,C
  0AF3: 4f            LD C,A
  0AF4: c9            RET
loc_0af5:
  0AF5: cd 5f 0b      CALL 0x0b5f
  0AF8: e1            POP HL
  0AF9: e1            POP HL
  0AFA: c9            RET
rotina_0afb:
  0AFB: 3a 14 f8      LD A,(0xf814)
  0AFE: 47            LD B,A
  0AFF: 3e 40         LD A,0x40
  0B01: 90            SUB B
  0B02: 47            LD B,A
  0B03: dd 7e 20      LD A,(IX+0x20)
  0B06: b7            OR A
  0B07: c8            RET Z
  0B08: 3d            DEC A
  0B09: e6 07         AND 0x7
  0B0B: fe 07         CP 0x7
  0B0D: ca 1d 0b      JP Z,0x0b1d
  0B10: fe 05         CP 0x5
  0B12: d2 2b 0b      JP NC,0x0b2b
  0B15: fe 04         CP 0x4
  0B17: ca 39 0b      JP Z,0x0b39
  0B1A: c3 47 0b      JP 0x0b47
loc_0b1d:
  0B1D: dd 7e 1c      LD A,(IX+0x1c)
  0B20: 80            ADD A,B
  0B21: fe 3f         CP 0x3f
  0B23: da 28 0b      JP C,0x0b28
  0B26: 3e 3f         LD A,0x3f
loc_0b28:
  0B28: dd 77 1c      LD (IX+0x1c),A
loc_0b2b:
  0B2B: dd 7e 1e      LD A,(IX+0x1e)
  0B2E: 80            ADD A,B
  0B2F: fe 3f         CP 0x3f
  0B31: da 36 0b      JP C,0x0b36
  0B34: 3e 3f         LD A,0x3f
loc_0b36:
  0B36: dd 77 1e      LD (IX+0x1e),A
loc_0b39:
  0B39: dd 7e 1d      LD A,(IX+0x1d)
  0B3C: 80            ADD A,B
  0B3D: fe 3f         CP 0x3f
  0B3F: da 44 0b      JP C,0x0b44
  0B42: 3e 3f         LD A,0x3f
loc_0b44:
  0B44: dd 77 1d      LD (IX+0x1d),A
loc_0b47:
  0B47: dd 7e 1f      LD A,(IX+0x1f)
  0B4A: 80            ADD A,B
  0B4B: fe 3f         CP 0x3f
  0B4D: da 52 0b      JP C,0x0b52
  0B50: 3e 3f         LD A,0x3f
loc_0b52:
  0B52: dd 77 1f      LD (IX+0x1f),A
  0B55: c9            RET
loc_0b56:
  0B56: af            XOR A
  0B57: 32 04 f8      LD (0xf804),A
  0B5A: 32 05 f8      LD (0xf805),A
  0B5D: d3 40         OUT (0x40),A
rotina_0b5f:
  0B5F: c5            PUSH BC
  0B60: 06 00         LD B,0x0
  0B62: dd 21 65 00   LD IX,0x65
  0B66: 21 f6 0d      LD HL,0xdf6
  0B69: cd 65 0d      CALL 0x0d65
  0B6C: 0e 0f         LD C,0xf
  0B6E: cd c8 0c      CALL 0x0cc8
  0B71: 21 60 f8      LD HL,0xf860
  0B74: 11 61 f8      LD DE,0xf861
  0B77: 01 47 03      LD BC,0x347
  0B7A: 36 00         LD (HL),0x0
  0B7C: ed b0         LDIR
  0B7E: af            XOR A
  0B7F: 32 12 f8      LD (0xf812),A
  0B82: c1            POP BC
  0B83: c9            RET
  0B84: db $c5,$06,$06,$21,$36,$0e,$cd,$65,$0d,$3e,$06,$0e,$08,$cd,$c8,$0c
  0B94: db $c3,$98,$0b,$c5,$06,$05,$21,$36,$0e,$cd,$65,$0d,$3e,$05,$0e,$08
  0BA4: db $cd,$c8,$0c,$c3,$ab,$0b,$c5,$06,$04,$21,$36,$0e,$cd,$65,$0d,$3e
  0BB4: db $04,$0e,$08,$cd,$c8,$0c,$c3,$be,$0b,$c5,$06,$03,$21,$36,$0e,$cd
  0BC4: db $65,$0d,$3e,$03,$0e,$08,$cd,$c8,$0c,$c3,$d1,$0b,$c5,$06,$02,$21
  0BD4: db $36,$0e,$cd,$65,$0d,$3e,$02,$0e,$08,$cd,$c8,$0c,$c3,$e4,$0b,$c5
  0BE4: db $06,$01,$21,$36,$0e,$cd,$65,$0d,$3e,$01,$0e,$08,$cd,$c8,$0c,$c1
  0BF4: db $c9,$c5,$06,$02,$21,$36,$0e,$cd,$65,$0d,$3e,$02,$0e,$08,$cd,$c8
  0C04: db $0c,$c1,$c9,$c5,$06,$07,$3e,$07,$f5,$21,$36,$0e,$cd,$65,$0d,$f1
  0C14: db $0e,$08,$cd,$c8,$0c,$b7,$ca,$29,$0c,$05,$3d,$fe,$03,$d2,$0c,$0c
  0C24: db $af,$47,$c3,$0c,$0c,$c1,$c9,$c5,$21,$40,$f8,$11,$41,$f8,$01,$6f
  0C34: db $00,$36,$00,$ed,$b0,$c3,$e4,$0b
divide_b:
  0C3C: 7b            LD A,E
  0C3D: b2            OR D
  0C3E: 20 06         JR NZ,0x0c46
  0C40: 21 00 00      LD HL,0x0
  0C43: 54            LD D,H
  0C44: 5d            LD E,L
  0C45: c9            RET
loc_0c46:
  0C46: 4d            LD C,L
  0C47: 7c            LD A,H
  0C48: 21 00 00      LD HL,0x0
  0C4B: 06 10         LD B,0x10
  0C4D: b7            OR A
loc_0c4e:
  0C4E: cb 11         RL C
  0C50: 17            RLA
  0C51: cb 15         RL L
  0C53: cb 14         RL H
  0C55: e5            PUSH HL
  0C56: ed 52         SBC HL,DE
  0C58: 3f            CCF
  0C59: 38 01         JR C,0x0c5c
  0C5B: e3            EX (SP),HL
loc_0c5c:
  0C5C: 33            INC SP
  0C5D: 33            INC SP
  0C5E: 10 ee         DJNZ 0x0c4e
  0C60: eb            EX DE,HL
  0C61: cb 11         RL C
  0C63: 69            LD L,C
  0C64: 17            RLA
  0C65: 67            LD H,A
  0C66: b7            OR A
  0C67: c9            RET
divide_a:
  0C68: 21 00 00      LD HL,0x0
  0C6B: 3e 10         LD A,0x10
loc_0c6d:
  0C6D: 29            ADD HL,HL
  0C6E: cb 13         RL E
  0C70: cb 12         RL D
  0C72: 30 04         JR NC,0x0c78
  0C74: 09            ADD HL,BC
  0C75: 30 01         JR NC,0x0c78
  0C77: 13            INC DE
loc_0c78:
  0C78: 3d            DEC A
  0C79: c2 6d 0c      JP NZ,0x0c6d
  0C7C: c9            RET
multiplica:
  0C7D: d5            PUSH DE
  0C7E: 11 00 00      LD DE,0x0
  0C81: eb            EX DE,HL
loc_0c82:
  0C82: b7            OR A
  0C83: 20 02         JR NZ,0x0c87
  0C85: d1            POP DE
  0C86: c9            RET
loc_0c87:
  0C87: cb 3f         SRL A
  0C89: 30 01         JR NC,0x0c8c
  0C8B: 19            ADD HL,DE
loc_0c8c:
  0C8C: cb 23         SLA E
  0C8E: cb 12         RL D
  0C90: 18 f0         JR 0x0c82
  0C92: db $e5,$d5,$eb,$21,$00,$00,$4f,$06,$00,$3e,$10,$29,$eb,$29,$eb,$30
  0CA2: db $01,$23,$b7,$ed,$42,$13,$f2,$ae,$0c,$09,$cb,$83,$3d,$20,$ec,$eb
  0CB2: db $d1,$c1,$c9
rotina_0cb5:
  0CB5: db 01         IN A,(0x1)
  0CB7: cb 47         BIT 0x0,A
  0CB9: 28 fa         JR Z,0x0cb5
  0CBB: 3e 15         LD A,0x15
  0CBD: 0e 14         LD C,0x14
  0CBF: cd c8 0c      CALL 0x0cc8
  0CC2: c9            RET
escreve_ym2151_do_canal:
  0CC3: dd cb 00 56   BIT 0x2,(IX+0x0)
  0CC7: c0            RET NZ
escreve_ym2151:
  0CC8: f5            PUSH AF
loc_0cc9:
  0CC9: db 01         IN A,(0x1)
  0CCB: cb 7f         BIT 0x7,A
  0CCD: 20 fa         JR NZ,0x0cc9
  0CCF: 79            LD A,C
  0CD0: d3 00         OUT (0x0),A
  0CD2: f1            POP AF
  0CD3: 00            NOP
  0CD4: d3 01         OUT (0x1),A
  0CD6: c9            RET
carrega_instrumento:
  0CD7: 3e 19         LD A,0x19
  0CD9: 32 50 f8      LD (0xf850),A
loc_0cdc:
  0CDC: b7            OR A
  0CDD: c8            RET Z
  0CDE: fe 19         CP 0x19
  0CE0: cc fa 0c      CALL Z,0x0cfa
  0CE3: cd 08 0d      CALL 0x0d08
  0CE6: cd 3e 0d      CALL 0x0d3e
  0CE9: 80            ADD A,B
  0CEA: 4f            LD C,A
  0CEB: 7e            LD A,(HL)
  0CEC: cd c3 0c      CALL 0x0cc3
  0CEF: 23            INC HL
  0CF0: 3a 50 f8      LD A,(0xf850)
  0CF3: 3d            DEC A
  0CF4: 32 50 f8      LD (0xf850),A
  0CF7: c3 dc 0c      JP 0x0cdc
rotina_0cfa:
  0CFA: f5            PUSH AF
  0CFB: 7e            LD A,(HL)
  0CFC: e6 07         AND 0x7
  0CFE: 3c            INC A
  0CFF: dd 77 20      LD (IX+0x20),A
  0D02: af            XOR A
  0D03: dd 77 1b      LD (IX+0x1b),A
  0D06: f1            POP AF
  0D07: c9            RET
rotina_0d08:
  0D08: fe 19         CP 0x19
  0D0A: d0            RET NC
  0D0B: fe 15         CP 0x15
  0D0D: d8            RET C
  0D0E: f5            PUSH AF
  0D0F: fe 18         CP 0x18
  0D11: c2 1b 0d      JP NZ,0x0d1b
  0D14: 7e            LD A,(HL)
  0D15: dd 77 1c      LD (IX+0x1c),A
  0D18: c3 3c 0d      JP 0x0d3c
loc_0d1b:
  0D1B: fe 17         CP 0x17
  0D1D: c2 27 0d      JP NZ,0x0d27
  0D20: 7e            LD A,(HL)
  0D21: dd 77 1d      LD (IX+0x1d),A
  0D24: c3 3c 0d      JP 0x0d3c
loc_0d27:
  0D27: fe 16         CP 0x16
  0D29: c2 33 0d      JP NZ,0x0d33
  0D2C: 7e            LD A,(HL)
  0D2D: dd 77 1e      LD (IX+0x1e),A
  0D30: c3 3c 0d      JP 0x0d3c
loc_0d33:
  0D33: fe 15         CP 0x15
  0D35: c2 3c 0d      JP NZ,0x0d3c
  0D38: 7e            LD A,(HL)
  0D39: dd 77 1f      LD (IX+0x1f),A
loc_0d3c:
  0D3C: f1            POP AF
  0D3D: c9            RET
rotina_0d3e:
  0D3E: e5            PUSH HL
  0D3F: c5            PUSH BC
  0D40: 4f            LD C,A
  0D41: 06 00         LD B,0x0
  0D43: 21 4b 0d      LD HL,0xd4b
  0D46: 09            ADD HL,BC
  0D47: 7e            LD A,(HL)
  0D48: c1            POP BC
  0D49: e1            POP HL
  0D4A: c9            RET
DAT_ram_0d4b:
  0D4B: db $00,$f8,$e8,$f0,$e0,$d8,$c8,$d0,$c0,$b8,$a8,$b0,$a0,$58,$48,$50
  0D5B: db $40,$98,$88,$90,$80,$78,$68,$70,$60,$20
grava_lista_de_registradores:
  0D65: 7e            LD A,(HL)
  0D66: fe 02         CP 0x2
  0D68: c8            RET Z
  0D69: fe 20         CP 0x20
  0D6B: 38 01         JR C,0x0d6e
  0D6D: 80            ADD A,B
loc_0d6e:
  0D6E: 4f            LD C,A
  0D6F: 23            INC HL
  0D70: 7e            LD A,(HL)
  0D71: cd c3 0c      CALL 0x0cc3
  0D74: 23            INC HL
  0D75: c3 65 0d      JP 0x0d65
DAT_ram_0d78:
  0D78: db $00,$01,$02,$04,$05,$06,$08,$09,$0a,$0c,$0d,$0e,$10,$11,$12,$14
  0D88: db $15,$16,$18,$19,$1a,$1c,$1d,$1e,$20,$21,$22,$24,$25,$26,$28,$29
  0D98: db $2a,$2c,$2d,$2e,$30,$31,$32,$34,$35,$36,$38,$39,$3a,$3c,$3d,$3e
  0DA8: db $40,$41,$42,$44,$45,$46,$48,$49,$4a,$4c,$4d,$4e,$50,$51,$52,$54
  0DB8: db $55,$56,$58,$59,$5a,$5c,$5d,$5e,$60,$61,$62,$64,$65,$66,$68,$69
  0DC8: db $6a,$6c,$6d,$6e,$70,$71,$72,$74,$75,$76,$78,$79,$7a,$7c,$7d,$7e
  0DD8: db $08,$00,$08,$01,$08,$02,$08,$03,$08,$04,$08,$05,$08,$06,$08,$07
  0DE8: db $0f,$00,$10,$7d,$11,$00,$18,$00,$19,$80,$19,$00,$3f,$00,$60,$7f
  0DF8: db $61,$7f,$62,$7f,$63,$7f,$64,$7f
rotina_0e00:
  0E00: 65            LD H,L
  0E01: 7f            LD A,A
  0E02: 66            LD H,(HL)
  0E03: 7f            LD A,A
  0E04: 67            LD H,A
  0E05: 7f            LD A,A
  0E06: 68            LD L,B
  0E07: 7f            LD A,A
  0E08: 69            LD L,C
  0E09: 7f            LD A,A
  0E0A: 6a            LD L,D
  0E0B: 7f            LD A,A
  0E0C: 6b            LD L,E
  0E0D: 7f            LD A,A
  0E0E: 6c            LD L,H
  0E0F: 7f            LD A,A
  0E10: 6d            LD L,L
  0E11: 7f            LD A,A
  0E12: 6e            LD L,(HL)
  0E13: 7f            LD A,A
  0E14: 6f            LD L,A
  0E15: 7f            LD A,A
  0E16: 70            LD (HL),B
  0E17: 7f            LD A,A
  0E18: 71            LD (HL),C
  0E19: 7f            LD A,A
  0E1A: 72            LD (HL),D
  0E1B: 7f            LD A,A
  0E1C: 73            LD (HL),E
  0E1D: 7f            LD A,A
  0E1E: 74            LD (HL),H
  0E1F: 7f            LD A,A
  0E20: 75            LD (HL),L
  0E21: 7f            LD A,A
  0E22: 76            HALT
  0E23: 7f            LD A,A
  0E24: 77            LD (HL),A
  0E25: 7f            LD A,A
  0E26: 78            LD A,B
  0E27: 7f            LD A,A
  0E28: 79            LD A,C
  0E29: 7f            LD A,A
  0E2A: 7a            LD A,D
  0E2B: 7f            LD A,A
  0E2C: 7b            LD A,E
  0E2D: 7f            LD A,A
  0E2E: 7c            LD A,H
  0E2F: 7f            LD A,A
  0E30: 7d            LD A,L
  0E31: 7f            LD A,A
  0E32: 7e            LD A,(HL)
  0E33: 7f            LD A,A
  0E34: 7f            LD A,A
  0E35: 7f            LD A,A
  0E36: e0            RET PO
  0E37: ff            RST 0x0038
  0E38: e8            RET PE
  0E39: ff            RST 0x0038
  0E3A: f0            RET P
  0E3B: ff            RST 0x0038
  0E3C: f8            RET M
  0E3D: ff            RST 0x0038
  0E3E: 02            LD (BC),A
rotina_0e3f:
  0E3F: 2a 04 f8      LD HL,(0xf804)
  0E42: 7c            LD A,H
  0E43: b5            OR L
  0E44: ca 4c 0e      JP Z,0x0e4c
  0E47: 2b            DEC HL
  0E48: 22 04 f8      LD (0xf804),HL
  0E4B: c9            RET
inicia_amostra_upd7759:
  0E4C: 21 08 f8      LD HL,0xf808
  0E4F: 7e            LD A,(HL)
  0E50: b7            OR A
  0E51: c8            RET Z
  0E52: 54            LD D,H
  0E53: 5d            LD E,L
  0E54: 23            INC HL
  0E55: 01 07 00      LD BC,0x7
  0E58: ed b0         LDIR
  0E5A: 2b            DEC HL
  0E5B: 36 00         LD (HL),0x0
  0E5D: d6 40         SUB 0x40
  0E5F: fe 15         CP 0x15
  0E61: d0            RET NC
  0E62: 3d            DEC A
  0E63: 4f            LD C,A
  0E64: 06 00         LD B,0x0
  0E66: c5            PUSH BC
  0E67: 21 8c 0e      LD HL,0xe8c
  0E6A: 09            ADD HL,BC
  0E6B: 09            ADD HL,BC
  0E6C: 7e            LD A,(HL)
  0E6D: 23            INC HL
  0E6E: 66            LD H,(HL)
  0E6F: 6f            LD L,A
  0E70: c1            POP BC
  0E71: e5            PUSH HL
  0E72: 21 b4 0e      LD HL,0xeb4
  0E75: 09            ADD HL,BC
  0E76: 7e            LD A,(HL)
  0E77: 57            LD D,A
  0E78: 21 c8 0e      LD HL,0xec8
  0E7B: 09            ADD HL,BC
  0E7C: 09            ADD HL,BC
  0E7D: 7e            LD A,(HL)
  0E7E: 23            INC HL
  0E7F: 66            LD H,(HL)
  0E80: 6f            LD L,A
  0E81: 22 04 f8      LD (0xf804),HL
  0E84: e1            POP HL
  0E85: 7a            LD A,D
  0E86: 32 38 f8      LD (0xf838),A
  0E89: c3 f0 0e      JP 0x0ef0
  0E8C: db $00,$00,$70,$0f,$d0,$18,$00,$22,$90,$25,$80,$2e,$00,$00,$10,$09
  0E9C: db $70,$0d,$40,$15,$10,$26,$00,$00,$00,$00,$00,$06,$00,$00,$00,$13
  0EAC: db $60,$17,$00,$00,$00,$00,$40,$1b,$00,$00,$00,$00,$00,$00,$01,$01
  0EBC: db $01,$01,$01,$02,$03,$02,$04,$05,$03,$06,$07,$07,$00,$00,$00,$00
  0ECC: db $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
  0EDC: db $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
  0EEC: db $00,$00,$00,$00
loc_0ef0:
  0EF0: 11 00 80      LD DE,0x8000
  0EF3: 19            ADD HL,DE
  0EF4: 0e 80         LD C,0x80
  0EF6: d3 40         OUT (0x40),A
  0EF8: 00            NOP
  0EF9: 00            NOP
  0EFA: 00            NOP
  0EFB: 00            NOP
  0EFC: 00            NOP
  0EFD: 00            NOP
  0EFE: 00            NOP
  0EFF: 00            NOP
  0F00: 00            NOP
  0F01: 00            NOP
  0F02: 00            NOP
  0F03: 00            NOP
  0F04: 00            NOP
  0F05: 00            NOP
  0F06: 00            NOP
  0F07: 00            NOP
  0F08: 00            NOP
  0F09: db $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
  0F19: db $00,$00,$00,$00,$cb,$f7,$d3,$40,$00,$00,$00,$00,$00,$00,$00,$00
  0F29: db $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$cb,$ff,$d9,$d3,$40,$00
  0F39: db $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
  0F49: db $00,$d3,$80,$c9,$ff,$01,$80,$80,$05,$76,$0f,$08,$00,$00,$00,$01
  0F59: db $80,$87,$05,$76,$0f,$08,$00,$00,$00,$01,$80,$80,$05,$76,$0f,$03
  0F69: db $00,$00,$00,$01,$80,$80,$05,$76,$0f,$fe,$00,$00,$00,$f1,$01,$ed
  0F79: db $38,$25,$0a,$f4,$28,$03,$06,$fa,$01,$80,$87,$05,$8b,$0f,$08,$00
  0F89: db $00,$00,$f1,$06,$16,$0f,$fa,$01,$80,$87,$05,$9a,$0f,$00,$00,$00
  0F99: db $00,$f1,$06,$16,$0f,$fa,$01,$80,$87,$04,$a9,$0f,$10,$00,$00,$00
  0FA9: db $f1,$06,$ed,$0c,$08,$0a,$fa,$01,$80,$87,$05,$ba,$0f,$f8,$00,$00
  0FB9: db $00,$f1,$07,$ed,$15,$12,$0c,$fa,$01,$80,$87,$05,$cb,$0f,$f8,$00
  0FC9: db $00,$00,$f1,$0e,$ed,$15,$12,$0c,$fa,$01,$80,$80,$05,$dc,$0f,$00
  0FD9: db $00,$00,$00,$f1,$08,$34,$28,$fa,$01,$80,$87,$05,$eb,$0f,$00,$00
  0FE9: db $00,$00,$f1,$09,$ed,$30,$28,$0e,$fa,$01,$80,$87,$01,$fc,$0f,$00
  0FF9: db $00,$00,$00,$f1,$05,$32,$50,$fa,$01,$80,$87,$05,$0b,$10,$00,$00
  1009: db $00,$00,$f1,$05,$ed,$43,$40,$07,$fa,$01,$80,$80,$05,$1c,$10,$00
  1019: db $00,$00,$00,$f1,$01,$10,$0a,$fa,$01,$80,$80,$01,$2b,$10,$00,$00
  1029: db $00,$00,$f1,$0b,$32,$50,$fa,$01,$80,$80,$01,$44,$10,$fd,$00,$00
  1039: db $00,$01,$80,$87,$01,$44,$10,$fd,$00,$00,$00,$f1,$0c,$22,$50,$fa
  1049: db $01,$80,$80,$01,$53,$10,$00,$00,$00,$00,$f1,$0d,$32,$50,$fa
DAT_ram_1058:
  1058: db $5a
DAT_ram_1059:
  1059: db $10
DAT_ram_105a:
  105A: db $00,$03,$06,$09,$0c,$ff
DAT_ram_1060:
  1060: db $6a
DAT_ram_1061:
  1061: db $10
DAT_ram_1062:
  1062: db $77,$10,$90,$10,$94,$10,$33,$23,$00,$00,$04,$04,$08,$08,$0c,$0c
  1072: db $08,$08,$04,$04,$fd,$00,$00,$00,$00,$00,$00,$00,$04,$08,$10,$18
  1082: db $1c,$20,$24,$24,$20,$1c,$18,$10,$08,$04,$00,$fc,$7d,$10,$00,$00
  1092: db $00,$fe,$05,$05,$06,$06,$07,$07,$06,$06,$fd,$9f,$10,$08,$07,$06
  10A2: db $05,$04,$03,$02,$01,$00,$00,$01,$02,$03,$04,$05,$06,$07,$08,$fd
  10B2: db $ec,$11,$05,$12,$1e,$12,$37,$12,$50,$12,$69,$12,$82,$12,$9b,$12
  10C2: db $b4,$12,$cd,$12,$e6,$12,$ff,$12,$18,$13,$31,$13,$4a,$13,$63,$13
  10D2: db $7c,$13,$95,$13,$ae,$13,$c7,$13,$e0,$13,$f9,$13,$12,$14,$2b,$14
  10E2: db $44,$14,$5d,$14,$76,$14,$8f,$14,$a8,$14,$d1,$14,$ea,$14,$07,$15
  10F2: db $35,$23,$4e,$23,$67,$23,$80,$23,$99,$23,$b2,$23,$cb,$23,$e4,$23
  1102: db $fd,$23,$16,$24,$2f,$24,$48,$24,$61,$24,$7a,$24,$93,$24,$ac,$24
  1112: db $c5,$24,$de,$24,$f7,$24,$10,$25,$29,$25,$42,$25,$5b,$25,$74,$25
  1122: db $8d,$25,$a6,$25,$bf,$25,$d8,$25,$f1,$25,$0a,$26,$23,$26,$3c,$26
  1132: db $55,$26,$6e,$26,$87,$26,$a0,$26,$b9,$26,$d2,$26,$eb,$26,$04,$27
  1142: db $1d,$27,$36,$27,$4f,$27,$68,$27,$81,$27,$9a,$27,$b3,$27,$cc,$27
  1152: db $e5,$27,$fe,$27,$17,$28,$30,$28,$49,$28,$62,$28,$7b,$28,$94,$28
  1162: db $94,$28,$94,$28,$94,$28,$94,$28,$94,$28,$94,$28,$94,$28,$94,$28
  1172: db $38,$38,$51,$38,$6a,$38,$83,$38,$9c,$38,$b5,$38,$ce,$38,$e7,$38
  1182: db $00,$39,$99,$4d,$b2,$4d,$cb,$4d,$a5,$56,$be,$56,$d7,$56,$f0,$56
  1192: db $09,$57,$22,$57,$71,$5d,$8a,$5d,$a3,$5d,$bc,$5d,$d5,$5d,$5c,$63
  11A2: db $75,$63,$8e,$63,$a7,$63,$c0,$63,$94,$28,$ad,$28,$c6,$28,$df,$28
  11B2: db $f8,$28,$11,$29,$2a,$29,$43,$29,$5c,$29,$0c,$40,$25,$40,$3e,$40
  11C2: db $57,$40,$c6,$6c,$df,$6c,$f8,$6c,$25,$70,$c2,$71,$db,$71,$f4,$71
  11D2: db $0d,$72,$d9,$52,$f2,$52,$0b,$53,$01,$54,$1a,$54,$33,$54,$4c,$54
  11E2: db $65,$54,$7e,$54,$97,$54,$f4,$74,$0d,$75,$fb,$00,$30,$05,$0c,$1f
  11F2: db $1f,$15,$13,$08,$30,$31,$60,$1f,$1f,$1f,$16,$00,$80,$18,$0d,$00
  1202: db $00,$00,$37,$e8,$14,$1a,$1d,$14,$9f,$1f,$1f,$1f,$01,$02,$02,$03
  1212: db $10,$10,$10,$10,$52,$52,$12,$12,$a6,$a6,$a6,$a8,$fa,$29,$14,$2d
  1222: db $1c,$1d,$1f,$1f,$1f,$00,$00,$00,$00,$12,$0f,$19,$19,$00,$92,$0c
  1232: db $0c,$f3,$33,$04,$04,$fa,$1e,$0c,$1c,$19,$1f,$1f,$18,$1f,$00,$03
  1242: db $00,$00,$06,$06,$08,$08,$00,$06,$48,$08,$12,$12,$12,$13,$fa,$00
  1252: db $00,$00,$1c,$1f,$1f,$1f,$1f,$0a,$01,$03,$01,$0f,$0a,$0a,$10,$c8
  1262: db $48,$88,$0d,$a1,$a1,$a1,$a6,$fd,$0a,$19,$19,$1a,$1f,$1f,$1f,$1f
  1272: db $32,$30,$01,$01,$1f,$9f,$8f,$9f,$40,$93,$d3,$d0,$03,$16,$17,$17
  1282: db $c4,$00,$0a,$0f,$05,$1f,$1f,$1f,$1f,$00,$00,$00,$00,$00,$0f,$19
  1292: db $0f,$00,$00,$05,$00,$08,$f8,$a8,$f8,$f4,$0a,$10,$08,$08,$1f,$1f
  12A2: db $1f,$1f,$05,$01,$0f,$0e,$08,$1f,$0b,$1f,$c8,$90,$05,$4e,$14,$17
  12B2: db $f9,$f7,$f8,$21,$23,$21,$1a,$10,$13,$1a,$10,$73,$01,$01,$01,$0f
  12C2: db $1f,$1f,$01,$00,$00,$00,$00,$33,$05,$03,$f7,$fc,$20,$13,$0a,$0e
  12D2: db $52,$4f,$12,$14,$01,$21,$11,$61,$0c,$0a,$0a,$02,$01,$01,$01,$01
  12E2: db $2a,$5a,$3a,$02,$fa,$22,$20,$24,$15,$1f,$1f,$18,$1f,$05,$03,$00
  12F2: db $00,$08,$08,$0c,$18,$00,$06,$48,$09,$12,$12,$12,$15,$fa,$24,$1c
  1302: db $1c,$10,$1f,$1f,$12,$1d,$00,$02,$00,$00,$08,$08,$0c,$1f,$00,$06
  1312: db $48,$0c,$22,$22,$22,$14,$fd,$00,$0d,$0d,$0d,$1f,$9f,$9f,$9f,$0f
  1322: db $0f,$0f,$0f,$1f,$1f,$1f,$1f,$00,$12,$10,$0f,$05,$4f,$4f,$4f,$fc
  1332: db $0a,$04,$20,$04,$1a,$9c,$9f,$1c,$04,$03,$01,$01,$15,$13,$1f,$11
  1342: db $00,$00,$0e,$0d,$f5,$ff,$09,$f6,$e3,$15,$18,$2c,$08,$57,$16,$07
  1352: db $9f,$07,$01,$0a,$04,$1a,$09,$0b,$16,$05,$09,$03,$04,$36,$76,$08
  1362: db $27,$fa,$24,$27,$20,$10,$5f,$1f,$1f,$9c,$31,$25,$63,$01,$08,$05
  1372: db $04,$1e,$03,$04,$02,$06,$25,$25,$15,$06,$fc,$1d,$10,$15,$10,$1f
  1382: db $0c,$1f,$0c,$61,$61,$31,$33,$07,$1f,$07,$1f,$00,$00,$00,$00,$15
  1392: db $06,$15,$07,$fa,$20,$28,$17,$10,$88,$9e,$9b,$99,$31,$62,$61,$01
  13A2: db $06,$0d,$0d,$12,$01,$0c,$02,$05,$15,$78,$18,$06,$f4,$16,$16,$18
  13B2: db $14,$12,$0c,$1f,$0c,$62,$62,$33,$33,$07,$1f,$07,$1f,$00,$00,$00
  13C2: db $00,$25,$15,$25,$15,$f4,$06,$0a,$06,$08,$12,$18,$1f,$1f,$32,$32
  13D2: db $45,$23,$07,$1f,$07,$1f,$00,$00,$00,$00,$15,$15,$15,$15,$fa,$1f
  13E2: db $25,$1a,$18,$13,$15,$0b,$0e,$33,$65,$61,$31,$12,$0e,$1f,$1f,$04
  13F2: db $c6,$03,$01,$54,$65,$06,$06,$f4,$16,$0f,$18,$0f,$02,$02,$03,$03
  1402: db $62,$62,$33,$33,$07,$1f,$07,$1f,$00,$00,$00,$00,$25,$15,$25,$15
  1412: db $fa,$1f,$25,$1a,$0f,$03,$02,$02,$02,$33,$65,$61,$31,$12,$0e,$1f
  1422: db $1f,$04,$c6,$03,$01,$54,$65,$06,$06,$f3,$1c,$1b,$1a,$0c,$1f,$1f
  1432: db $1f,$1f,$33,$61,$31,$01,$17,$0f,$03,$1d,$08,$06,$06,$0c,$48,$2d
  1442: db $38,$48,$f8,$28,$18,$13,$12,$1f,$1f,$1f,$5d,$61,$30,$60,$01,$0e
  1452: db $0c,$09,$10,$00,$00,$00,$04,$54,$55,$40,$06,$e4,$2f,$15,$1f,$15
  1462: db $1f,$18,$1f,$1f,$3f,$31,$65,$61,$13,$11,$0e,$11,$0b,$07,$0a,$07
  1472: db $0a,$14,$0d,$14,$fb,$1c,$0b,$18,$0b,$17,$1f,$1f,$1f,$01,$31,$32
  1482: db $62,$0e,$06,$06,$0c,$09,$04,$03,$10,$10,$84,$a2,$64,$c4,$0e,$18
  1492: db $32,$18,$1e,$12,$1e,$1e,$31,$61,$7e,$31,$96,$07,$16,$07,$09,$06
  14A2: db $09,$06,$53,$44,$54,$44,$f4,$16,$10,$10,$18,$10,$13,$1f,$0d,$30
  14B2: db $31,$60,$61,$06,$08,$04,$08,$02,$03,$00,$03,$23,$46,$23,$47,$20
  14C2: db $56,$6f,$69,$63,$65,$20,$4e,$6f,$20,$3d,$20,$31,$45,$48,$20,$cc
  14D2: db $04,$08,$0c,$0a,$18,$10,$18,$10,$12,$51,$10,$44,$11,$11,$11,$11
  14E2: db $0c,$0c,$0c,$0c,$30,$27,$30,$27,$f4,$10,$08,$18,$08,$10,$04,$18
  14F2: db $04,$10,$18,$10,$18,$33,$31,$33,$22,$10,$1f,$10,$1f,$0d,$0d,$0d
  1502: db $0d,$15,$15,$15,$18,$fc,$24,$0f,$08,$0e,$02,$02,$02,$02,$4a,$62
  1512: db $60,$30,$07,$1f,$07,$1f,$00,$00,$00,$00,$25,$15,$25,$15,$ff,$02
  1522: db $80,$81,$01,$34,$15,$06,$00,$00,$00,$80,$82,$01,$34,$15,$04,$00
  1532: db $00,$00,$f1,$21,$ed,$40,$30,$05,$f4,$30,$20,$04,$20,$18,$02,$18
  1542: db $1a,$03,$ee,$00,$10,$e4,$02,$80,$81,$01,$5b,$15,$06,$00,$00,$00
  1552: db $80,$82,$01,$5b,$15,$04,$00,$00,$00,$f1,$22,$04,$02,$08,$04,$00
  1562: db $02,$f1,$23,$ed,$08,$30,$05,$f4,$30,$20,$04,$20,$10,$02,$ee,$00
  1572: db $10,$e4,$02,$80,$81,$01,$87,$15,$06,$00,$00,$00,$80,$82,$01,$87
  1582: db $15,$04,$00,$00,$00,$f1,$24,$04,$02,$08,$04,$00,$02,$f1,$25,$ed
  1592: db $08,$30,$05,$f4,$30,$20,$04,$20,$10,$02,$ee,$00,$10,$e4,$02,$80
  15A2: db $81,$01,$b3,$15,$06,$00,$00,$00,$80,$82,$01,$b3,$15,$04,$00,$00
  15B2: db $00,$f1,$26,$04,$02,$08,$04,$00,$02,$f1,$27,$ed,$08,$30,$05,$f4
  15C2: db $30,$20,$04,$20,$10,$02,$ee,$00,$10,$e4,$02,$80,$81,$01,$df,$15
  15D2: db $05,$00,$00,$00,$80,$82,$01,$df,$15,$06,$00,$00,$00,$f1,$28,$22
  15E2: db $01,$18,$04,$00,$10,$e4,$02,$80,$81,$01,$fb,$15,$06,$00,$00,$00
  15F2: db $80,$82,$01,$fb,$15,$07,$00,$00,$00,$f1,$29,$24,$01,$0c,$03,$f4
  1602: db $0e,$06,$ee,$00,$20,$e4,$02,$80,$81,$01,$1b,$16,$04,$00,$00,$00
  1612: db $80,$82
DAT_ram_1614:
  1614: db $01,$1b,$16,$05,$00,$00,$00,$f1,$2a,$1c,$01,$08,$02,$f4,$08,$02
  1624: db $ee,$00,$02,$24,$01,$0c,$03,$f4,$08,$06,$ee,$00,$30,$e4,$02,$80
  1634: db $81,$01,$45,$16,$0c,$00,$00,$00,$80,$82,$01,$45,$16,$0d,$00,$00
  1644: db $00,$f1,$2b,$24,$01,$0c,$03,$f4,$0e,$06,$ee,$00,$06,$f7,$18,$0b
  1654: db $14,$01,$f4,$12,$02,$08,$06,$ee,$00,$80,$e4,$02,$80,$81,$01,$72
  1664: db $16,$06,$00,$00,$00,$80,$82,$01,$72,$16,$04,$00,$00,$00,$f1,$2c
  1674: db $ed,$18,$20,$06,$f4,$20,$30,$05,$30,$40,$03,$20,$22,$03,$ee,$00
  1684: db $10,$e4,$02,$80,$81,$01,$99,$16,$0a,$00,$00,$00,$80,$82,$01,$99
  1694: db $16,$0b,$00,$00,$00,$f1,$2d,$ed,$50,$38,$04,$38,$10,$05,$ee,$00
  16A4: db $30,$e4,$02,$80,$81,$01,$b9,$16,$08,$00,$00,$00,$80,$82,$01,$b9
  16B4: db $16,$09,$00,$00,$00,$f1,$2e,$24,$01,$08,$04,$f4,$0c,$06,$ee,$00
  16C4: db $04,$12,$01,$10,$02,$f4,$0c,$0c,$ee,$00,$04,$f7,$18,$08,$08,$01
  16D4: db $0c,$04,$f4,$04,$06,$ee,$00,$40,$e4,$02,$80,$81,$01,$f0,$16,$08
  16E4: db $00,$00,$00,$80,$82,$01,$f0,$16,$09,$00,$00,$00,$f1,$2f,$2c,$01
  16F4: db $14,$04,$f4,$04,$04,$ee,$00,$30,$e4,$02,$80,$81,$01,$10,$17,$04
  1704: db $00,$00,$00,$80,$82,$01,$10,$17,$02,$00,$00,$00,$f1,$30,$ed,$30
  1714: db $20,$0a,$f4,$20,$30,$06,$30,$40,$02,$18,$1a,$03,$ee,$00,$30,$e4
  1724: db $02,$80,$81,$01,$37,$17,$12,$00,$00,$00,$80,$82,$01,$49,$17,$12
  1734: db $00,$00,$00,$f1,$31,$25,$08,$00,$08,$25,$04,$25,$08,$f7,$18,$0c
  1744: db $25,$04,$00,$40,$e4,$f1,$31,$24,$02,$25,$06,$00,$0c,$25,$08,$f7
  1754: db $18,$0c,$25,$04,$00,$40,$e4,$02,$80,$81,$01,$6e,$17,$fd,$00,$00
  1764: db $00,$80,$82,$01,$81,$17,$fd,$00,$00,$00,$f1,$32,$25,$04,$ed,$36
  1774: db $3a,$04,$f4,$3a,$3d,$08,$3d,$42,$04,$ee,$00,$40,$e4,$f1,$32,$f7
  1784: db $18,$14,$00,$04,$25,$04,$ed,$36,$3a,$04,$f4,$3a,$3d,$08,$3d,$42
  1794: db $04,$ee,$00,$3c,$e4,$02,$80,$85,$01,$ac,$17,$00,$00,$00,$00,$80
  17A4: db $86,$01,$ac,$17,$05,$00,$00,$00,$f1,$33,$31,$04,$00,$04,$3d,$08
  17B4: db $00,$30,$e4,$02,$80,$81,$01,$ca,$17,$10,$00,$00,$00,$80,$82,$01
  17C4: db $ca,$17,$11,$00,$00,$00,$f1,$34,$ed,$04,$0c,$10,$f4,$0c,$12,$18
  17D4: db $12,$12,$10,$10,$0e,$10,$ee,$00,$20,$e4,$02,$80,$81,$01,$f1,$17
  17E4: db $fd,$00,$00,$00,$80,$82,$01,$fc,$17,$03,$00,$00,$00,$f1,$34,$3a
  17F4: db $08,$f1,$36,$42,$08,$00,$80,$e4,$f1,$35,$28,$08,$f1,$36,$30,$08
  1804: db $00,$80,$e4,$02,$80,$83,$01,$1a,$18,$04,$00,$00,$00,$80,$84,$01
  1814: db $1a,$18,$05,$00,$00,$00,$f1,$37,$08,$04,$f4,$0c,$04,$10,$06,$12
  1824: db $02,$10,$08,$f4,$0c,$0c,$ee,$00,$04,$f7,$18,$0a,$08,$01,$0c,$04
  1834: db $f4,$04,$06,$ee,$00,$80,$e4,$02,$80,$83,$01,$4e,$18,$05,$00,$00
  1844: db $00,$80,$84,$01,$4e,$18,$04,$00,$00,$00,$f1,$4d,$ed,$04,$08,$20
  1854: db $f4,$08,$0a,$04,$08,$0a,$04,$0a,$0c,$04,$0b,$0d,$04,$0b,$0d,$04
  1864: db $0c,$0e,$04,$0d,$0f,$04,$0d,$0f,$04,$0e,$10,$04,$0e,$10,$04,$0f
  1874: db $11,$04,$0f,$11,$04,$10,$13,$04,$10,$13,$04,$11,$14,$04,$11,$14
  1884: db $04,$12,$14,$04,$12,$14,$04,$14,$16,$04,$14,$16,$04,$14,$16,$04
  1894: db $14,$16,$04,$15,$18,$04,$15,$18,$04,$18,$14,$10,$14,$08,$18,$ee
  18A4: db $00,$20,$f1,$38,$08,$02,$f4,$0c,$02,$12,$02,$10,$02,$08,$02,$0c
  18B4: db $02,$12,$04,$10,$02,$08,$04,$14,$04,$10,$02,$04,$04,$ee,$00,$1c
  18C4: db $08,$02,$f4,$0c,$02,$12,$02,$10,$02,$12,$02,$0c,$02,$02,$04,$08
  18D4: db $02,$0c,$02,$12,$02,$10,$02,$0c,$02,$10,$02,$04,$08,$08,$06,$0c
  18E4: db $02,$12,$02,$12,$02,$0c,$02,$10,$02,$04,$04,$ee,$00,$10,$08,$04
  18F4: db $f4,$0c,$02,$12,$02,$10,$02,$08,$02,$10,$02,$12,$04,$08,$04,$14
  1904: db $04,$08,$04,$ee,$00,$14,$08,$04,$f4,$0c,$02,$12,$02,$0e,$02,$12
  1914: db $02,$10,$02,$04,$04,$08,$03,$10,$04,$08,$03,$ee,$00,$1a,$08,$04
  1924: db $f4,$0c,$02,$12,$02,$14,$02,$12,$02,$10,$02,$08,$04,$10,$02,$1c
  1934: db $02,$10,$04,$08,$02,$ee,$00,$10,$08,$04,$f4,$0c,$02,$14,$02,$12
  1944: db $02,$14,$02,$10,$02,$04,$04,$08,$03,$10,$03,$08,$04,$0c,$02,$10
  1954: db $02,$14,$02,$12,$02,$10,$02,$04,$04,$ee,$00,$07,$08,$04,$f4,$0c
  1964: db $02,$10,$02,$14,$02,$12,$02,$0c,$02,$14,$04,$12,$03,$10,$03,$08
  1974: db $04,$ee,$00,$14,$08,$04,$f4,$0c,$02,$12,$02,$10,$02,$12,$02,$10
  1984: db $02,$04,$04,$08,$04,$10,$04,$08,$04,$0c,$02,$10,$02,$14,$02,$12
  1994: db $02,$10,$02,$04,$04,$ee,$00,$08,$08,$04,$f4,$0c,$02,$12,$02,$10
  19A4: db $02,$0e,$02,$10,$02,$04,$04,$ee,$00,$0c,$08,$04,$f4,$0c,$02,$12
  19B4: db $02,$10,$02,$12,$02,$10,$02,$04,$04,$08,$04,$10,$04,$08,$04,$0c
  19C4: db $02,$10,$02,$14,$02,$12,$02,$10,$02,$04,$04,$ee,$00,$40,$e4,$02
  19D4: db $80,$81,$01,$e6,$19,$04,$00,$00,$00,$80,$82,$01,$e6,$19,$05,$00
  19E4: db $00,$00,$f1,$39,$08,$04,$f4,$0c,$04,$10,$06,$08,$02,$02,$08,$f4
  19F4: db $0c,$0c,$18,$02,$12,$08,$0c,$08,$08,$04,$14,$02,$12,$04,$10,$08
  1A04: db $08,$04,$18,$02,$14,$08,$08,$08,$0c,$04,$18,$02,$16,$08,$14,$08
  1A14: db $08,$04,$0c,$02,$16,$08,$18,$08,$14,$04,$18,$02,$14,$04,$0c,$08
  1A24: db $08,$04,$10,$02,$18,$08,$12,$08,$16,$04,$18,$02,$14,$04,$0c,$08
  1A34: db $08,$04,$18,$02,$12,$08,$0c,$08,$16,$04,$14,$02,$10,$08,$12,$08
  1A44: db $16,$04,$0e,$02,$10,$08,$0c,$0c,$00,$04,$f7,$18,$0e,$18,$01,$12
  1A54: db $04,$08,$06,$ee,$00,$80,$e4,$02,$80,$81,$01,$6e,$1a,$04,$00,$00
  1A64: db $00,$80,$82,$01,$6e,$1a,$05,$00,$00,$00,$f1,$3a,$08,$04,$f4,$06
  1A74: db $04,$0a,$06,$0c,$02,$10,$08,$0c,$04,$12,$08,$14,$02,$16,$08,$18
  1A84: db $08,$1a,$04,$18,$02,$1a,$04,$1c,$04,$1a,$08,$1c,$02,$1a,$08,$18
  1A94: db $08,$16,$04,$18,$02,$1a,$08,$18,$08,$1a,$04,$18,$02,$1a,$08,$18
  1AA4: db $08,$16,$04,$1a,$02,$18,$04,$16,$08,$08,$04,$14,$02,$12,$08,$10
  1AB4: db $08,$08,$04,$10,$02,$12,$04,$16,$08,$12,$04,$14,$02,$12,$08,$10
  1AC4: db $08,$08,$04,$10,$02,$0e,$08,$0c,$0c,$00,$04,$f7,$18,$0a,$08,$01
  1AD4: db $0c,$04,$f4,$04,$06,$ee,$00,$80,$e4,$02,$80,$83,$01,$f0,$1a,$04
  1AE4: db $00,$00,$00,$80,$84,$01,$f0,$1a,$05,$00,$00,$00,$f1,$3b,$ed,$08
  1AF4: db $08,$04,$f4,$0c,$18,$08,$18,$18,$08,$18,$10,$04,$08,$04,$10,$ee
  1B04: db $00,$80,$e4,$02,$80,$81,$01,$1a,$1b,$04,$00,$00,$00,$80,$82,$01
  1B14: db $1a,$1b,$05,$00,$00,$00,$f1,$3c,$ed,$08,$08,$08,$f4,$08,$10,$0c
  1B24: db $18,$14,$0c,$14,$1c,$08,$1c,$14,$04,$14,$12,$10,$12,$0c,$0c,$0c
  1B34: db $10,$10,$10,$0c,$08,$0c,$10,$04,$10,$12,$08,$12,$14,$0c,$14,$10
  1B44: db $0c,$08,$06,$08,$06,$08,$04,$08,$09,$08,$09,$09,$0c,$09,$06,$0c
  1B54: db $06,$04,$08,$04,$02,$08,$02,$08,$08,$08,$0c,$08,$0c,$08,$08,$08
  1B64: db $0c,$08,$0c,$0e,$0c,$0e,$08,$08,$08,$0a,$08,$0a,$08,$08,$08,$04
  1B74: db $08,$04,$08,$08,$08,$06,$0c,$06,$08,$08,$08,$0c,$08,$0c,$08,$08
  1B84: db $08,$06,$08,$06,$04,$08,$04,$08,$0c,$08,$05,$08,$00,$00,$04,$f7
  1B94: db $18,$0e,$08,$08,$01,$0c,$0c,$04,$08,$04,$06,$ee,$00,$80,$e4,$02
  1BA4: db $80,$81,$01,$b6,$1b,$04,$00,$00,$00,$80,$82,$01,$21,$1c,$07,$00
  1BB4: db $00,$00,$f1,$3d,$08,$04,$f4,$06,$04,$0a,$06,$0c,$02,$10,$08,$0c
  1BC4: db $04,$12,$08,$14,$02,$16,$08,$18,$08,$1a,$04,$18,$02,$1a,$04,$1c
  1BD4: db $04,$1a,$08,$1c,$02,$1a,$08,$18,$08,$16,$04,$18,$02,$19,$08,$1a
  1BE4: db $08,$19,$04,$18,$02,$17,$08,$18,$08,$17,$04,$16,$02,$17,$04,$16
  1BF4: db $08,$15,$04,$14,$02,$13,$08,$14,$08,$13,$04,$12,$02,$11,$04,$12
  1C04: db $08,$11,$04,$10,$02,$11,$12,$11,$08,$12,$04,$11,$02,$10,$08,$11
  1C14: db $0c,$10,$04,$0f,$01,$0e,$04,$0c,$06,$ee,$00,$80,$e4,$f1,$3e,$20
  1C24: db $04,$f4,$22,$04,$24,$06,$28,$02,$24,$08,$22,$04,$21,$08,$20,$02
  1C34: db $1f,$08,$20,$08,$20,$04,$21,$02,$20,$04,$22,$04,$20,$08,$22,$02
  1C44: db $20,$08,$1e,$08,$20,$04,$22,$02,$21,$08,$20,$08,$1f,$04,$20,$02
  1C54: db $22,$08,$20,$08,$21,$04,$20,$02,$22,$04,$20,$08,$1c,$04,$1e,$02
  1C64: db $1f,$08,$1e,$08,$20,$04,$21,$02,$22,$04,$20,$08,$1e,$04,$1c,$02
  1C74: db $18,$12,$16,$08,$14,$04,$12,$02,$10,$08,$11,$0c,$10,$04,$0f,$01
  1C84: db $0e,$04,$0c,$06,$ee,$00,$80,$e4,$02,$80,$81,$01,$9f,$1c,$02,$00
  1C94: db $00,$00,$80,$82,$01,$9f,$1c,$03,$00,$00,$00,$f1,$3f,$08,$04,$f4
  1CA4: db $0c,$04,$0e,$06,$10,$02,$0e,$08,$08,$08,$0a,$0c,$0c,$02,$10,$08
  1CB4: db $0e,$08,$0c,$04,$12,$02,$10,$04,$0e,$08,$0c,$04,$0d,$02,$0e,$08
  1CC4: db $0c,$08,$08,$04,$0c,$02,$10,$08,$12,$08,$13,$04,$12,$02,$11,$08
  1CD4: db $12,$08,$11,$04,$10,$02,$12,$04,$10,$08,$0e,$04,$10,$02,$12,$08
  1CE4: db $10,$08,$0c,$04,$0e,$02,$10,$04,$0c,$08,$08,$04,$0c,$02,$0e,$08
  1CF4: db $12,$08,$10,$04,$12,$02,$11,$08,$12,$08,$11,$04,$10,$02,$12,$04
  1D04: db $10,$08,$0e,$04,$10,$02,$12,$08,$10,$08,$0c,$04,$0e,$02,$10,$04
  1D14: db $0c,$08,$08,$04,$0c,$02,$0e,$08,$12,$08,$10,$04,$12,$02,$10,$08
  1D24: db $0e,$08,$0d,$04,$0c,$02,$0b,$08,$0c,$0c,$0a,$01,$08,$04,$04,$06
  1D34: db $ee,$00,$80,$e4,$02,$80,$81,$01,$4b,$1d,$02,$00,$00,$00,$80,$82
  1D44: db $01,$4b,$1d,$03,$00,$00,$00,$f1,$40,$08,$04,$f4,$0c,$04,$0e,$06
  1D54: db $10,$02,$0e,$08,$08,$08,$0a,$0c,$0c,$02,$10,$08,$0e,$08,$0c,$04
  1D64: db $12,$02,$10,$04,$0e,$08,$0c,$04,$0d,$02,$0e,$08,$0c,$08,$08,$04
  1D74: db $0c,$02,$10,$08,$12,$08,$13,$04,$14,$02,$15,$08,$16,$08,$14,$04
  1D84: db $12,$02,$13,$04,$14,$08,$12,$04,$10,$02,$12,$08,$14,$08,$16,$04
  1D94: db $14,$02,$12,$04,$10,$08,$0e,$04,$0c,$02,$0e,$08,$10,$08,$12,$04
  1DA4: db $14,$02,$15,$08,$16,$08,$14,$04,$12,$02,$13,$04,$14,$08,$12,$04
  1DB4: db $10,$02,$12,$08,$14,$08,$16,$04,$14,$02,$12,$04,$10,$08,$0e,$04
  1DC4: db $0c,$02,$0e,$08,$10,$08,$12,$04,$11,$02,$10,$08,$0e,$08,$0d,$04
  1DD4: db $0c,$02,$0b,$08,$0c,$0c,$0a,$01,$08,$04,$04,$06,$ee,$00,$80,$e4
  1DE4: db $02,$80,$83,$01,$f7,$1d,$03,$00,$00,$00,$80,$84,$01,$f7,$1d,$04
  1DF4: db $00,$00,$00,$f1,$41,$10,$04,$00,$02,$20,$02,$1c,$02,$24,$02,$18
  1E04: db $04,$f4,$10,$08,$ee,$00,$30,$e4,$02,$80,$83,$01,$1f,$1e,$fe,$00
  1E14: db $00,$00,$80,$84,$01,$40,$1e,$fd,$00,$00,$00,$f1,$42,$08,$06,$00
  1E24: db $02,$20,$02,$1c,$02,$18,$02,$10,$02,$0c,$02,$08,$02,$0c,$02,$0e
  1E34: db $02,$04,$08,$08,$04,$f4,$04,$10,$ee,$00,$60,$e4,$f1,$43,$08,$06
  1E44: db $00,$02,$10,$02,$14,$02,$12,$02,$10,$02,$0c,$02,$08,$02,$0c,$02
  1E54: db $0e,$02,$04,$08,$08,$04,$f4,$04,$10,$ee,$00,$60,$e4,$04,$80,$81
  1E64: db $01,$86,$1e,$02,$00,$00,$00,$80,$82,$01,$86,$1e,$03,$00,$00,$00
  1E74: db $80,$83,$01,$f5,$1e,$00,$00,$00,$00,$80,$84,$01,$55,$1f,$01,$00
  1E84: db $00,$00,$f1,$44,$08,$04,$04,$08,$02,$08,$08,$0c,$0a,$04,$08,$08
  1E94: db $0c,$08,$10,$0c,$0e,$04,$04,$08,$08,$08,$06,$0c,$0c,$04,$10,$08
  1EA4: db $0c,$08,$10,$0c,$08,$04,$f4,$0c,$04,$0e,$08,$10,$04,$0e,$08,$08
  1EB4: db $08,$0a,$0c,$0c,$04,$10,$08,$0e,$08,$0c,$04,$12,$04,$10,$04,$0e
  1EC4: db $08,$0c,$04,$ee,$00,$04,$1c,$08,$20,$04,$1c,$04,$10,$08,$12,$08
  1ED4: db $0c,$08,$10,$08,$18,$08,$14,$08,$10,$08,$0c,$08,$10,$08,$16,$08
  1EE4: db $12,$08,$0e,$08,$12,$08,$14,$04,$10,$04,$0c,$04,$10,$04,$00,$e0
  1EF4: db $e4,$f1,$45,$f7,$18,$0e,$02,$40,$f7,$18,$0a,$04,$40,$f7,$18,$08
  1F04: db $04,$40,$f7,$18,$04,$10,$08,$18,$08,$20,$04,$1c,$0c,$f7,$18,$02
  1F14: db $08,$08,$00,$08,$18,$02,$14,$02,$12,$02,$10,$02,$0c,$02,$08,$02
  1F24: db $0c,$02,$0e,$02,$04,$08,$0c,$04,$08,$04,$f4,$0c,$08,$10,$08,$0c
  1F34: db $04,$08,$04,$04,$04,$08,$04,$04,$08,$08,$08,$0c,$04,$04,$04,$04
  1F44: db $04,$08,$04,$0c,$04,$08,$04,$04,$04,$08,$04,$04,$10,$ee,$00,$e0
  1F54: db $e4,$f1,$46,$f7,$18,$0c,$02,$40,$f7,$18,$08,$04,$40,$f7,$18,$06
  1F64: db $04,$40,$f7,$18,$02,$10,$08,$18,$08,$20,$04,$1c,$0c,$f7,$18,$00
  1F74: db $18,$08,$00,$08,$10,$02,$12,$02,$12,$02,$10,$02,$0c,$02,$08,$02
  1F84: db $0c,$02,$12,$02,$08,$08,$0c,$04,$08,$04,$f4,$0c,$08,$10,$08,$0c
  1F94: db $04,$08,$04,$04,$04,$08,$04,$04,$08,$08,$08,$0c,$04,$04,$04,$04
  1FA4: db $04,$08,$04,$0c,$04,$08,$04,$04,$04,$08,$04,$10,$10,$ee,$00,$e0
  1FB4: db $e4,$02,$80,$81,$01,$c8,$1f,$fd,$00,$00,$00,$80,$82,$01,$c8,$1f
  1FC4: db $05,$00,$00,$00,$f1,$47,$20,$04,$f4,$1c,$04,$10,$06,$18,$02,$10
  1FD4: db $08,$f4,$0c,$0c,$1c,$02,$14,$08,$1c,$08,$12,$04,$18,$02,$12,$04
  1FE4: db $10,$08,$14,$04,$1c,$02,$14,$08,$12,$08,$1c,$04,$18,$02,$16,$08
  1FF4: db $14,$08,$1a,$04,$18,$02,$16,$08,$18,$08,$14,$04,$18,$02,$14,$04
  2004: db $18,$08,$14,$04,$12,$02
DAT_ram_200a:
  200A: db $18,$08,$12,$08,$16,$04,$18,$02,$1c,$04,$10,$08,$08,$04,$18,$02
  201A: db $14,$08,$12,$08,$1a,$04,$18,$02,$10,$08,$12,$08,$16,$04,$12,$02
  202A: db $10,$08,$0c,$0c,$00,$04,$08,$01,$0c,$04,$08,$06,$ee,$00,$80,$e4
  203A: db $02,$80,$83,$01,$4d,$20,$fd,$00,$00,$00,$80,$84,$01,$4d,$20,$02
  204A: db $00,$00,$00,$f1,$48,$48,$02,$ed,$38,$20,$10,$f4,$20,$10,$10,$10
  205A: db $0c,$10,$0c,$0c,$18,$10,$18,$0c,$10,$18,$0c,$10,$18,$0a,$10,$18
  206A: db $08,$14,$22,$0a,$14,$22,$08,$14,$22,$08,$16,$24,$08,$18,$28,$08
  207A: db $1a,$2c,$08,$12,$2c,$06,$12,$2c,$06,$12,$2c,$06,$10,$2a,$08,$0c
  208A: db $24,$0a,$08,$22,$0a,$04,$1c,$0c,$04,$10,$0c,$10,$24,$0c,$24,$10
  209A: db $0c,$12,$1c,$10,$10,$18,$10,$0c,$24,$14,$ee,$00,$08,$ed,$f1,$49
  20AA: db $10,$20,$30,$f4,$30,$20,$20,$20,$38,$20,$38,$48,$10,$ee,$00,$60
  20BA: db $e4,$02,$80,$85,$01,$ce,$20,$00,$00,$00,$00,$80,$86,$01,$ce,$20
  20CA: db $02,$00,$00,$00,$f1,$4a,$ed,$02,$02,$02,$f4,$08,$18,$04,$18,$18
  20DA: db $02,$18,$20,$02,$20,$24,$08,$ee,$00,$60,$e4,$02,$80,$81,$01,$f8
  20EA: db $20,$06,$00,$00,$00,$80,$82,$01,$f8,$20,$04,$00,$00,$00,$f1,$4c
  20FA: db $ed,$16,$1c,$06,$f4,$1c,$2c,$06,$2c,$1c,$03,$ee,$00,$08,$ed,$18
  210A: db $20,$06,$f4,$20,$40,$06,$40,$30,$03,$ee,$00,$08,$f1,$4b,$ed,$18
  211A: db $20,$06,$f4,$20,$30,$05,$30,$40,$03,$20,$22,$03,$ee,$00,$10,$e4
  212A: db $02,$80,$81,$01,$3d,$21,$06,$00,$00,$00,$80,$82,$01,$3d,$21,$04
  213A: db $00,$00,$00,$f1,$4c,$ed,$16,$1c,$06,$f4,$1c,$2c,$06,$2c,$1c,$03
  214A: db $ee,$00,$08,$ed,$18,$20,$06,$f4,$20,$40,$06,$40,$30,$03,$ee,$00
  215A: db $08,$f1,$4b,$ed,$18,$20,$06,$f4,$20,$30,$05,$30,$40,$03,$20,$22
  216A: db $03,$ee,$00,$10,$e4,$02,$80,$81,$01,$82,$21,$10,$00,$00,$00,$80
  217A: db $82,$01,$8f,$21,$03,$00,$00,$00,$f1,$4e,$24,$01,$0c,$03,$f4,$0e
  218A: db $09,$ee,$00,$38,$e4,$f1,$4f,$38,$08,$20,$02,$00,$06,$20,$02,$10
  219A: db $02,$f7,$10,$22,$f7,$18,$22,$18,$04,$00,$02,$30,$04,$00,$02,$f7
  21AA: db $10,$06,$f7,$18,$06,$2c,$08,$00,$02,$f7,$10,$0a,$f7,$18,$0a,$28
  21BA: db $02,$00,$02,$f7,$10,$0e,$f7,$18,$0e,$22,$02,$f7,$10,$16,$f7,$18
  21CA: db $16,$24,$02,$f7,$10,$1e,$f7,$18,$1e,$20,$01,$f7,$10,$24,$f7,$18
  21DA: db $24,$30,$02,$00,$10,$e4,$02,$80,$81,$01,$f3,$21,$0c,$00,$00,$00
  21EA: db $80,$82,$01,$03,$22,$03,$00,$00,$00,$f1,$50,$24,$01,$ed,$08,$0c
  21FA: db $03,$f4,$0c,$12,$06,$ee,$00,$2b,$e4,$f1,$51,$40,$04,$18,$04,$2c
  220A: db $02,$38,$04,$30,$02,$20,$03,$1c,$08,$00,$20,$e4,$02,$80,$83,$01
  221A: db $29,$22,$00,$00,$00,$00,$80,$84,$01,$29,$22,$00,$00,$00,$00,$f1
  222A: db $52,$ed,$08,$0c,$0c,$f4,$10,$18,$08,$ee,$24,$10,$28,$08,$30,$0c
  223A: db $00,$40,$e4,$02,$80,$81,$01,$50,$22,$04,$00,$00,$00,$80,$82,$01
  224A: db $79,$22,$07,$00,$00,$00,$f1,$54,$08,$04,$f4,$06,$04,$0a,$06,$14
  225A: db $02,$16,$08,$18,$08,$1a,$04,$18,$02,$1a,$04,$1c,$04,$1a,$08,$1c
  226A: db $02,$1a,$08,$18,$08,$16,$04,$10,$04,$04,$04,$ee,$00,$80,$e4,$f1
  227A: db $55,$20,$04,$f4,$22,$04,$24,$06,$2c,$02,$24,$08,$20,$08,$1c,$04
  228A: db $21,$02,$20,$04,$22,$04,$20,$08,$22,$02,$20,$08,$1e,$08,$20,$04
  229A: db $18,$04,$08,$04,$ee,$00,$80,$e4,$04,$80,$81,$01,$c7,$22,$00,$00
  22AA: db $00,$00,$80,$82,$01,$d9,$22,$0c,$00,$00,$00,$80,$83,$01,$c7,$22
  22BA: db $02,$00,$00,$00,$80,$84,$01,$ee,$22,$0e,$00,$00,$00,$f1,$56,$08
  22CA: db $04,$00,$04,$ed,$10,$02,$08,$f4,$08,$02,$04,$ee,$00,$40,$e4,$f1
  22DA: db $56,$f7,$18,$00,$08,$04,$00,$04,$ed,$10,$02,$08,$f4,$08,$02,$04
  22EA: db $ee,$00,$40,$e4,$f1,$56,$00,$14,$00,$40,$e4,$02,$80,$83,$01,$08
  22FA: db $23,$04,$00,$00,$00,$80,$84,$01,$1b,$23,$04,$00,$00,$00,$f1,$57
  230A: db $25,$04,$ed,$36,$3a,$04,$f4,$3a,$3d,$08,$3d,$42,$04,$ee,$00,$40
  231A: db $e4,$f1,$57,$f7,$18,$0f,$00,$04,$25,$04,$ed,$36,$3a,$04,$f4,$3a
  232A: db $3d,$08,$3d,$42,$04,$ee,$00,$3c,$e4,$20,$fe,$fb,$0e,$2e,$18,$0c
  233A: db $18,$18,$18,$4e,$01,$00,$00,$01,$02,$02,$06,$0f,$c4,$84,$0a,$11
  234A: db $24,$24,$24,$f8,$fb,$28,$0c,$16,$07,$18,$1d,$1d,$18,$03,$05,$06
  235A: db $01,$02,$02,$02,$08,$c8,$8a,$4c,$18,$24,$24,$24,$f9,$fb,$0e,$2e
  236A: db $18,$05,$18,$18,$18,$4f,$01,$00,$00,$01,$02,$02,$06,$0f,$c4,$84
  237A: db $0a,$11,$24,$24,$24,$f8,$fb,$18,$0c,$12,$05,$14,$18,$18,$14,$03
  238A: db $05,$06,$01,$02,$02,$02,$08,$c8,$8a,$4c,$18,$24,$24,$24,$f9,$fb
  239A: db $0e,$2e,$18,$06,$18,$18,$18,$4f,$01,$00,$00,$01,$02,$02,$06,$0f
  23AA: db $c4,$84,$0a,$11,$24,$24,$24,$f8,$fb,$28,$0e,$20,$05,$18,$1d,$1d
  23BA: db $18,$01,$04,$0c,$01,$02,$02,$02,$08,$c8,$8a,$4c,$18,$24,$24,$24
  23CA: db $f9,$fb,$0e,$2e,$18,$06,$18,$18,$18,$4f,$01,$00,$00,$01,$02,$02
  23DA: db $06,$0f,$c4,$84,$0a,$11,$24,$24,$24,$f8,$fa,$1f,$22,$14,$04,$df
  23EA: db $df,$dd,$df,$12,$31,$32,$03,$09,$04,$04,$08,$84,$04,$04,$52,$47
  23FA: db $64,$f4,$47,$fa,$1f,$1e,$0c,$06,$d8,$dc,$d8,$d6,$13,$31,$31,$03
DAT_ram_240a:
  240A: db $09,$00,$00,$04,$84,$c0,$00,$00,$48,$64,$f4,$07,$fa,$1f,$1e,$0e
  241A: db $05,$d8,$dc,$d8,$d6,$12,$31,$31,$01,$09,$02,$02,$04,$84,$c0,$04
  242A: db $08,$12,$14,$14,$27,$fa,$1e,$1b,$15,$03,$d2,$d2,$d2,$cc,$12,$30
  243A: db $31,$03,$09,$00,$00,$02,$02,$c0,$04,$00,$12,$12,$12,$16,$fb,$22
  244A: db $22,$18,$08,$18,$18,$18,$4e,$01,$00,$00,$01,$02,$02,$06,$0c,$c4
  245A: db $84,$0a,$11,$24,$24,$24,$f8,$fb,$18,$18,$22,$08,$18,$18,$18,$4e
  246A: db $03,$05,$01,$04,$02,$02,$06,$12,$c4,$04,$0a,$14,$12,$12,$24,$48
  247A: db $fa,$24,$1c,$12,$02,$d2,$d2,$d2,$ce,$15,$30,$31,$01,$09,$00,$00
  248A: db $02,$82,$c0,$04,$00,$12,$12,$12,$16,$fb,$24,$26,$1c,$05,$df,$dc
  249A: db $d8,$df,$18,$35,$31,$04,$09,$02,$02,$04,$84,$00,$04,$46,$12,$12
  24AA: db $14,$46,$fb,$24,$28,$18,$06,$18,$18,$18,$4d,$01,$00,$00,$01,$02
  24BA: db $02,$06,$0a,$c4,$84,$0a,$51,$24,$24,$24,$f7,$f8,$2c,$24,$28,$06
  24CA: db $18,$18,$18,$18,$0f,$07,$03,$04,$08,$08,$08,$10,$c4,$04,$04,$4a
  24DA: db $12,$12,$12,$17,$f8,$2c,$24,$28,$04,$18,$18,$18,$18,$0f,$07,$03
  24EA: db $04,$08,$08,$08,$10,$c4,$04,$04,$4a,$12,$12,$12,$17,$fb,$30,$24
  24FA: db $28,$06,$18,$18,$18,$18,$03,$05,$03,$04,$08,$08,$08,$10,$c4,$04
  250A: db $04,$4a,$12,$12,$12,$17,$fa,$12,$20,$22,$08,$1f,$1f,$18,$14,$09
  251A: db $04,$02,$02,$08,$08,$0c,$08,$c2,$06,$48,$48,$14,$16,$16,$f7,$f8
  252A: db $10,$18,$12,$16,$18,$18,$18,$0e,$03,$01,$01,$01,$04,$04,$04,$04
  253A: db $08,$08,$08,$0c,$12,$12,$12,$17,$fa,$14,$20,$20,$00,$1f,$1f,$18
  254A: db $18,$0c,$04,$02,$06,$08,$08,$0c,$08,$c2,$06,$48,$48,$14,$16,$16
  255A: db $46,$fa,$24,$1c,$12,$06,$d2,$d2,$d2,$c8,$15,$30,$31,$01,$04,$00
  256A: db $00,$02,$82,$c0,$02,$00,$12,$12,$12,$16,$fa,$20,$20,$12,$08,$d2
  257A: db $d2,$d2,$ce,$15,$30,$31,$01,$04,$00,$00,$00,$82,$c0,$02,$00,$12
  258A: db $12,$12,$16,$fa,$24,$20,$12,$06,$d2,$d2,$d2,$ce,$15,$30,$31,$01
  259A: db $04,$00,$00,$00,$82,$c0,$02,$00,$12,$12,$12,$16,$fa,$1c,$1c,$11
  25AA: db $06,$cc,$d2,$d0,$d2,$17,$30,$31,$01,$04,$00,$00,$00,$80,$c0,$02
  25BA: db $00,$12,$12,$12,$16,$fa,$22,$1e,$12,$06,$d2,$d2,$d2,$ce,$15,$30
  25CA: db $31,$02,$04,$00,$00,$00,$82,$c0,$02,$00,$12,$12,$12,$16,$fa,$1c
  25DA: db $18,$11,$06,$d2,$d2,$d2,$ce,$16,$30,$31,$02,$08,$00,$00,$00,$82
  25EA: db $c2,$02,$04,$12,$12,$12,$16,$fa,$1c,$1c,$11,$06,$cc,$d2,$d0,$d2
  25FA: db $17,$30,$31,$01,$04,$00,$00,$00,$80,$c0,$02,$00,$12,$12,$12,$16
  260A: db $fa,$18,$22,$10,$08,$c8,$d2,$d2,$ce,$19,$30,$31,$72,$04,$00,$00
  261A: db $00,$82,$c0,$02,$00,$12,$12,$12,$16,$fa,$24,$2c,$18,$06,$c8,$c8
  262A: db $c8,$08,$11,$30,$31,$01,$04,$00,$00,$00,$82,$c0,$02,$00,$12,$12
  263A: db $12,$16,$fa,$24,$22,$18,$02,$c8,$c8,$c8,$08,$11,$30,$31,$01,$04
  264A: db $00,$00,$00,$c2,$c0,$02,$00,$12,$12,$12,$16,$f8,$12,$2c,$16,$08
  265A: db $d2,$d2,$d2,$16,$13,$32,$30,$01,$04,$08,$08,$10,$88,$c8,$08,$48
  266A: db $12,$12,$12,$17,$fa,$20,$20,$12,$06,$d4,$d4,$d4,$18,$15,$30,$31
  267A: db $01,$04,$00,$00,$02,$82,$c0,$02,$00,$12,$12,$12,$16,$f8,$0f,$28
  268A: db $18,$08,$d4,$d4,$d4,$18,$13,$32,$30,$01,$04,$04,$04,$08,$82,$c2
  269A: db $02,$42,$12,$12,$12,$16,$fa,$18,$22,$18,$06,$c8,$c8,$c8,$08,$11
  26AA: db $30,$31,$01,$04,$00,$00,$00,$c2,$c0,$02,$00,$12,$12,$12,$15,$fa
  26BA: db $20,$20,$12,$02,$d4,$d4,$d4,$18,$15,$30,$31,$01,$04,$00,$00,$02
  26CA: db $82,$c0,$02,$00,$12,$12,$12,$15,$f8,$0f,$28,$18,$00,$d4,$d4,$d4
  26DA: db $18,$13,$32,$30,$01,$04,$04,$04,$08,$82,$c2,$02,$42,$12,$12,$12
  26EA: db $15,$fa,$24,$12,$1c,$06,$12,$12,$12,$0e,$14,$30,$33,$41,$04,$00
  26FA: db $00,$00,$c2,$82,$82,$40,$12,$12,$12,$17,$fa,$12,$18,$11,$06,$c8
  270A: db $d2,$d0,$d2,$17,$30,$32,$01,$01,$00,$00,$00,$82,$c2,$02,$00,$10
  271A: db $10,$10,$13,$fa,$0c,$10,$08,$08,$08,$10,$12,$10,$13,$30,$32,$01
  272A: db $04,$02,$02,$04,$84,$c4,$04,$04,$14,$12,$12,$16,$fa,$0e,$1d,$12
  273A: db $02,$1d,$1d,$1d,$1c,$10,$30,$31,$01,$06,$04,$04,$0c,$84,$c4,$04
  274A: db $0c,$14,$14,$14,$16,$fb,$20,$22,$18,$08,$18,$18,$18,$4e,$01,$00
  275A: db $00,$01,$02,$02,$06,$0c,$c4,$84,$0a,$11,$24,$24,$24,$f8,$fb,$20
  276A: db $22,$14,$09,$18,$18,$18,$4e,$03,$00,$00,$01,$02,$02,$06,$0c,$c4
  277A: db $84,$0a,$11,$14,$14,$14,$16,$fa,$0d,$1c,$18,$08,$10,$10,$12,$10
  278A: db $13,$30,$32,$01,$04,$02,$02,$02,$84,$c4,$04,$04,$14,$12,$12,$16
  279A: db $fa,$1d,$1e,$0c,$04,$d8,$dc,$d8,$df,$17,$31,$31,$03,$09,$00,$00
  27AA: db $04,$84,$c0,$00,$00,$48,$64,$f4,$07,$fc,$10,$06,$1c,$06,$9f,$9f
  27BA: db $9f,$5f,$03,$01,$06,$02,$18,$0a,$10,$10,$8a,$4d,$cc,$8e,$44,$16
  27CA: db $66,$17,$fa,$1d,$1e,$0c,$04,$d8,$dc,$d8,$df,$17,$31,$31,$03,$09
  27DA: db $00,$00,$04,$84,$c0,$00,$00,$48,$64,$f4,$07,$fb,$18,$20,$18,$06
  27EA: db $9f,$9f,$9f,$5f,$01,$01,$03,$01,$10,$10,$10,$12,$84,$44,$c8,$90
  27FA: db $44,$14,$66,$fa,$fb,$14,$1c,$12,$06,$18,$18,$18,$14,$02,$01,$00
  280A: db $02,$04,$04,$08,$0c,$84,$44,$04,$08,$44,$14,$66,$fa,$e8,$20,$1c
  281A: db $1a,$02,$1f,$1f,$1f,$18,$01,$02,$02,$01,$10,$10,$10,$10,$d2,$12
  282A: db $12,$52,$a4,$a4,$a4,$fa,$fa,$1c,$1c,$11,$06,$cc,$d2,$d0,$d2,$17
  283A: db $30,$31
loc_283c:
  283C: db $01,$04,$00,$00,$00,$80,$c0,$02,$00,$12,$12,$12,$16,$fa,$18,$22
  284C: db $10,$08,$c8,$d2,$d2,$ce,$19,$30,$31,$72,$04,$00,$00,$00,$82,$c0
  285C: db $02,$00,$12,$12,$12,$16,$fa,$1f,$18,$11,$02,$df,$df,$d8,$df,$16
  286C: db $31,$31,$00,$02,$00,$00,$02,$84,$c0,$00,$04,$44,$44,$84,$17,$fb
  287C: db $1c,$14,$28,$03,$1f,$1f,$1f,$1c,$3c,$35,$67,$63,$18,$11,$11,$11
  288C: db $cb,$0c,$0a,$4c,$16,$16,$16,$16,$fa,$1f,$25,$2d,$1a,$5f,$5d,$5d
  289C: db $4a,$52,$04,$26,$04,$0b,$1f,$1f,$1f,$00,$00,$00,$00,$25,$05,$04
  28AC: db $06,$fc,$25,$0e,$1b,$0e,$1f,$0b,$1f,$0b,$72,$72,$11,$02,$07,$1f
  28BC: db $07,$1f,$00,$00,$00,$00,$12,$05,$13,$05,$fa,$24,$0f,$2a,$0e,$10
  28CC: db $1f,$0e,$14,$01,$03,$01,$01,$07,$13,$0c,$1f,$07,$00,$00,$00,$53
  28DC: db $f5,$55,$05,$fa,$24,$3c,$35,$0e,$14,$1f,$1f,$19,$01,$01,$01,$01
  28EC: db $1f,$1f,$1f,$1f,$00,$00,$00,$00,$05,$00,$00,$05,$fa,$29,$32,$1e
  28FC: db $0e,$88,$9e,$9b,$99,$71,$12,$11,$01,$06,$0d,$0d,$12,$0c,$02,$05
  290C: db $01,$15,$78,$18,$06,$f4,$20,$14,$32,$24,$9b,$5f,$1f,$1f,$73,$41
  291C: db $1e,$14,$04,$07,$07,$08,$00,$00,$00,$00,$f3,$f4,$e2,$f4,$fa,$20
  292C: db $55,$31,$0e,$4e,$0f,$0e,$52,$01,$03,$01,$01,$09,$1f,$1f,$1f,$00
  293C: db $00,$00,$00,$18,$0f,$08,$09,$ec,$2c,$0e,$33,$0e,$59,$5c,$5c,$5c
  294C: db $05,$01,$05,$01,$17,$16,$0e,$11,$17,$11,$0b,$0a,$47,$35,$15,$36
  295C: db $f8,$21,$23,$21,$0e,$10,$13,$1a,$01,$73,$01,$01,$01,$0f,$1f,$1f
  296C: db $01,$00,$00,$00,$00,$33,$05,$03,$00,$08,$80,$81,$01,$9e,$34,$fd
  297C: db $00,$00,$00,$80,$82,$01,$56,$35,$fd,$00,$00,$00,$80,$83,$01,$67
  298C: db $37,$fd,$00,$00,$00,$80,$84,$01,$79,$31,$fd,$00,$00,$00,$80,$85
  299C: db $01,$5b,$2d,$fd,$00,$00,$00,$80,$86,$01,$be,$29,$fd,$00,$00,$00
  29AC: db $84,$80,$01,$7e,$37,$09,$00,$00,$00,$84,$87,$01,$cb,$37,$09,$00
  29BC: db $00,$00,$f1,$81,$00,$05,$22,$14,$16,$14,$16,$14,$22,$14,$16,$14
  29CC: db $16,$14,$22,$14,$16,$14,$22,$14,$16,$14,$16,$14,$22,$14,$16,$14
  29DC: db $16,$14,$22,$14,$16,$14,$22,$14,$16,$14,$16,$14,$22,$14,$16,$14
  29EC: db $16,$14,$22,$14,$16,$14,$22,$14,$16,$14,$16,$14,$22,$14,$16,$14
  29FC: db $16,$14,$22,$14,$16,$0f,$f1,$83,$3a,$14,$f1,$81,$00,$05,$16,$14
  2A0C: db $16,$0f,$f1,$83,$35,$14,$f1,$81,$00,$05,$16,$14,$16,$0f,$f1,$83
  2A1C: db $3a,$14,$f1,$81,$00,$05,$16,$0f,$f1,$83,$3c,$14,$f1,$81,$00,$05
  2A2C: db $16,$14,$16,$0f,$f1,$83,$38,$14,$f1,$81,$00,$05,$16,$14,$16,$0f
  2A3C: db $f1,$83,$3c,$14,$f1,$81,$00,$05,$16,$0f,$f1,$83,$3a,$14,$f1,$81
  2A4C: db $00,$05,$16,$14,$16,$0f,$f1,$83,$35,$14,$f1,$81,$00,$05,$16,$14
  2A5C: db $16,$0f,$f1,$83,$3a,$14,$f1,$81,$00,$05,$16,$0f,$f1,$83,$38,$14
  2A6C: db $f1,$81,$00,$05,$16,$0f,$f1,$83,$00,$14,$33,$14,$00,$28,$f1,$80
  2A7C: db $38,$14,$3a,$14,$3a,$3c,$35,$3c,$3a,$28,$3c,$3c,$38,$3c,$3c,$28
  2A8C: db $3a,$3c,$3c,$3c,$3d,$28,$f4,$3d,$a0,$ee,$3a,$3c,$35,$3c,$3a,$28
  2A9C: db $3c,$3c,$38,$3c,$3c,$28,$3a,$3c,$35,$3c,$3a,$28,$38,$3c,$33,$3c
  2AAC: db $f1,$7d,$2c,$14,$2e,$14,$f1,$80,$3a,$3c,$35,$3c,$3a,$28,$3c,$3c
  2ABC: db $38,$3c,$3c,$28,$3a,$3c,$3c,$3c,$3d,$28,$f4,$3d,$a0,$ee,$00,$50
  2ACC: db $00,$14,$35,$14,$38,$14,$3d,$14,$3c,$a0,$f4,$3c,$28,$ee,$3d,$28
  2ADC: db $3c,$14,$38,$28,$35,$14,$33,$28,$38,$14,$35,$3c,$f1,$83,$2c,$14
  2AEC: db $2e,$14,$f1,$80,$35,$a0,$f4,$35,$50,$ee,$00,$14,$35,$14,$38,$14
  2AFC: db $3d,$14,$3c,$a0,$f4,$3c,$28,$ee,$3d,$28,$3c,$14,$38,$28,$35,$14
  2B0C: db $3a,$a0,$f4,$3a,$a0,$3a,$50,$ee,$f1,$83,$00,$14,$33,$14,$00,$14
  2B1C: db $33,$14,$33,$14,$33,$14,$00,$14,$33,$14,$00,$14,$33,$14,$00,$14
  2B2C: db $33,$14,$35,$14,$35,$14,$f1,$80,$00,$3c,$35,$14,$38,$14,$3d,$14
  2B3C: db $3c,$a0,$f4,$3c,$28,$ee,$3d,$28,$3c,$14,$38,$28,$35,$14,$33,$28
  2B4C: db $38,$14,$35,$3c,$f1,$83,$2c,$14,$2e,$14,$f1,$80,$35,$a0,$f4,$35
  2B5C: db $50,$ee,$00,$14,$35,$14,$38,$14,$3d,$14,$3c,$a0,$f4,$3c,$28,$ee
  2B6C: db $3d,$28,$3c,$14,$38,$28,$35,$14,$3a,$a0,$f4,$3a,$a0,$3a,$50,$ee
  2B7C: db $f1,$83,$00,$14,$33,$14,$00,$14,$33,$14,$33,$14,$33,$14,$00,$14
  2B8C: db $33,$14,$00,$14,$33,$14,$00,$14,$33,$14,$f1,$80,$22,$0a,$24,$0a
  2B9C: db $25,$0a,$27,$0a,$22,$0a,$24,$0a,$25,$0a,$27,$0a,$22,$0a,$24,$0a
  2BAC: db $25,$0a,$27,$0a,$22,$0a,$24,$0a,$25,$0a,$27,$0a,$ec,$00,$14,$96
  2BBC: db $2b,$2e,$0a,$2c,$0a,$2e,$0a,$30,$0a,$2e,$0a,$2c,$0a,$2e,$0a,$30
  2BCC: db $0a,$2e,$0a,$2c,$0a,$2e,$0a,$30,$0a,$2e,$0a,$2c,$0a,$2e,$0a,$30
  2BDC: db $0a,$22,$0a,$20,$0a,$22,$0a,$24,$0a,$22,$0a,$20,$0a,$22,$0a,$24
  2BEC: db $0a,$22,$0a,$20,$0a,$22,$0a,$24,$0a,$22,$0a,$20,$0a,$22,$0a,$24
  2BFC: db $0a,$31,$0a,$30,$0a,$31,$0a,$33,$0a,$31,$0a,$30,$0a,$31,$0a,$33
  2C0C: db $0a,$31,$0a,$30,$0a,$31,$0a,$33,$0a,$31,$0a,$30,$0a,$31,$0a,$33
  2C1C: db $0a,$22,$0a,$20,$0a,$22,$0a,$24,$0a,$22,$0a,$20,$0a,$22,$0a,$24
  2C2C: db $0a,$22,$0a,$20,$0a,$22,$0a,$24,$0a,$22,$0a,$20,$0a,$22,$0a,$24
  2C3C: db $0a,$2e,$0a,$2c,$0a,$2e,$0a,$30,$0a,$2e,$0a,$2c,$0a,$2e,$0a,$30
  2C4C: db $0a,$2e,$0a,$2c,$0a,$2e,$0a,$30,$0a,$2e,$0a,$2c,$0a,$2e,$0a,$30
  2C5C: db $0a,$22,$0a,$20,$0a,$22,$0a,$24,$0a,$22,$0a,$20,$0a,$22,$0a,$24
  2C6C: db $0a,$22,$0a,$20,$0a,$22,$0a,$24,$0a,$22,$0a,$20,$0a,$22,$0a,$24
  2C7C: db $0a,$2e,$0a,$2c,$0a,$2e,$0a,$30,$0a,$2e,$0a,$2c,$0a,$2e,$0a,$30
  2C8C: db $0a,$2e,$0a,$2c,$0a,$2e,$0a,$30,$0a,$2e,$0a,$2c,$0a,$2e,$0a,$30
  2C9C: db $0a,$31,$0a,$30,$0a,$31,$0a,$33,$0a,$31,$0a,$30,$0a,$31,$0a,$33
  2CAC: db $0a,$31,$0a,$30,$0a,$31,$0a,$33,$0a,$31,$0a,$30,$0a,$31,$0a,$33
  2CBC: db $0a,$35,$0a,$33,$0a,$35,$0a,$36,$0a,$35,$0a,$33,$0a,$35,$0a,$36
  2CCC: db $0a,$35,$0a,$33,$0a,$35,$0a,$36,$0a,$35,$0a,$33,$0a,$35,$0a,$36
  2CDC: db $0a,$3a,$0a,$38,$0a,$3a,$0a,$3c,$0a,$3a,$0a,$38,$0a,$3a,$0a,$3c
  2CEC: db $0a,$3a,$0a,$38,$0a,$3a,$0a,$3c,$0a,$3a,$0a,$38,$0a,$3a,$0a,$3c
  2CFC: db $0a,$3d,$0a,$3c,$0a,$3d,$0a,$3f,$0a,$3d,$0a,$3c,$0a,$3d,$0a,$3f
  2D0C: db $0a,$3d,$0a,$3c,$0a,$3d,$0a,$3f,$0a,$3d,$0a,$3c,$0a,$3d,$0a,$3f
  2D1C: db $0a,$3d,$0a,$3f,$0a,$3d,$0a,$3f,$0a,$3d,$0a,$3f,$0a,$3d,$0a,$3f
  2D2C: db $0a,$3d,$0a,$3f,$0a,$3d,$0a,$3f,$0a,$3d,$0a,$3f,$0a,$3d,$0a,$3f
  2D3C: db $0a,$f1,$82,$35,$28,$00,$14,$3c,$28,$00,$14,$3d,$28,$3c,$28,$00
  2D4C: db $14,$38,$28,$00,$14,$3a,$28,$ec,$00,$0c,$3d,$2d,$ea,$be,$29,$f1
  2D5C: db $81,$16,$14,$00,$28,$16,$14,$00,$28,$16,$14,$00,$14,$16,$14,$00
  2D6C: db $28,$16,$14,$00,$28,$16,$14,$00,$14,$16,$14,$00,$28,$16,$14,$00
  2D7C: db $28,$16,$14,$00,$14,$16,$14,$00,$28,$16,$14,$00,$28,$16,$14,$00
  2D8C: db $14,$f1,$83,$35,$14,$00,$28,$31,$14,$00,$28,$35,$14,$00,$14,$38
  2D9C: db $14,$00,$28,$33,$14,$00,$28,$38,$14,$00,$14,$35,$14,$00,$28,$31
  2DAC: db $14,$00,$28,$35,$14,$00,$14,$33,$14,$00,$28,$30,$14,$f1,$80,$00
  2DBC: db $28,$33,$14,$35,$14,$35,$3c,$31,$3c,$35,$28,$38,$3c,$33,$3c,$38
  2DCC: db $28,$35,$3c,$38,$3c,$3a,$28,$f4,$3a,$a0,$ee,$35,$3c,$31,$3c,$35
  2DDC: db $28,$38,$3c,$33,$3c,$38,$28,$35,$3c,$31,$3c,$35,$28,$33,$3c,$30
  2DEC: db $3c,$f1,$7d,$20,$14,$22,$14,$f1,$80,$35,$3c,$31,$3c,$35,$28,$38
  2DFC: db $3c,$33,$3c,$38,$28,$35,$3c,$38,$3c,$3a,$28,$f4,$3a,$a0,$ee,$f1
  2E0C: db $82,$29,$0a,$35,$0a,$29,$0a,$35,$0a,$29,$0a,$35,$0a,$29,$0a,$35
  2E1C: db $0a,$29,$0a,$35,$0a,$29,$0a,$35,$0a,$29,$0a,$35,$0a,$29,$0a,$35
  2E2C: db $0a,$29,$0a,$35,$0a,$29,$0a,$35,$0a,$29,$0a,$35,$0a,$29,$0a,$35
  2E3C: db $0a,$29,$0a,$35,$0a,$29,$0a,$35,$0a,$29,$0a,$35,$0a,$29,$0a,$35
  2E4C: db $0a,$27,$0a,$33,$0a,$27,$0a,$33,$0a,$27,$0a,$33,$0a,$27,$0a,$33
  2E5C: db $0a,$27,$0a,$33,$0a,$27,$0a,$33,$0a,$27,$0a,$33,$0a,$27,$0a,$33
  2E6C: db $0a,$27,$0a,$33,$0a,$27,$0a,$33,$0a,$27,$0a,$33,$0a,$27,$0a,$33
  2E7C: db $0a,$27,$0a,$33,$0a,$27,$0a,$33,$0a,$27,$0a,$33,$0a,$27,$0a,$33
  2E8C: db $0a,$29,$0a,$35,$0a,$29,$0a,$35,$0a,$29,$0a,$35,$0a,$29,$0a,$35
  2E9C: db $0a,$29,$0a,$35,$0a,$29,$0a,$35,$0a,$29,$0a,$35,$0a,$29,$0a,$35
  2EAC: db $0a,$29,$0a,$35,$0a,$29,$0a,$35,$0a,$29,$0a,$35,$0a,$29,$0a,$35
  2EBC: db $0a,$30,$0a,$3c,$0a,$30,$0a,$3c,$0a,$30,$0a,$3c,$0a,$30,$0a,$3c
  2ECC: db $0a,$2c,$0a,$38,$0a,$2c,$0a,$38,$0a,$2c,$0a,$38,$0a,$2c,$0a,$38
  2EDC: db $0a,$2c,$0a,$38,$0a,$2c,$0a,$38,$0a,$2c,$0a,$38,$0a,$2c,$0a,$38
  2EEC: db $0a,$2c,$0a,$38,$0a,$2c,$0a,$38,$0a,$2c,$0a,$38,$0a,$2c,$0a,$38
  2EFC: db $0a,$2c,$0a,$38,$0a,$2c,$0a,$38,$0a,$2c,$0a,$38,$0a,$2c,$0a,$38
  2F0C: db $0a,$2e,$0a,$3a,$0a,$2e,$0a,$3a,$0a,$2e,$0a,$3a,$0a,$2e,$0a,$3a
  2F1C: db $0a,$2e,$0a,$3a,$0a,$2e,$0a,$3a,$0a,$2e,$0a,$3a,$0a,$2e,$0a,$3a
  2F2C: db $0a,$f1,$83,$35,$14,$35,$14,$00,$14,$35,$14,$f1,$82,$00,$14,$41
  2F3C: db $14,$3f,$14,$3d,$14,$3c,$28,$3d,$14,$3f,$14,$f4,$3f,$a0,$3f,$14
  2F4C: db $ee,$41,$14,$3f,$14,$3d,$14,$3c,$28,$3d,$14,$3a,$14,$f4,$3a,$a0
  2F5C: db $3a,$14,$ee,$41,$14,$3f,$14,$3d,$14,$3c,$28,$3d,$14,$3f,$14,$f4
  2F6C: db $3f,$a0,$3f,$14,$ee,$41,$14,$3f,$14,$3d,$14,$3c,$28,$3d,$14,$3a
  2F7C: db $64,$f1,$83,$35,$14,$35,$14,$00,$14,$35,$14,$f1,$80,$00,$14,$29
  2F8C: db $14,$2c,$14,$31,$14,$f1,$83,$33,$14,$33,$14,$00,$14,$33,$14,$00
  2F9C: db $14,$33,$14,$00,$14,$33,$14,$33,$14,$33,$14,$00,$14,$33,$14,$00
  2FAC: db $28,$24,$14,$25,$14,$35,$14,$35,$14,$00,$14,$35,$14,$00,$14,$35
  2FBC: db $14,$00,$14,$35,$14,$35,$14,$35,$14,$00,$14,$35,$14,$f1,$82,$00
  2FCC: db $14,$41,$14,$3f,$14,$3d,$14,$3c,$28,$3d,$14,$3f,$14,$f4,$3f,$a0
  2FDC: db $3f,$14,$ee,$41,$14,$3f,$14,$3d,$14,$3c,$28,$3d,$14,$3a,$14,$f4
  2FEC: db $3a,$a0,$3a,$14,$ee,$41,$14,$3f,$14,$3d,$14,$3c,$28,$3d,$14,$3a
  2FFC: db $64,$f1,$80,$00,$05,$22,$0a,$24,$0a,$25,$0a,$27,$0a,$22,$0a,$24
  300C: db $0a,$25,$0a,$27,$0a,$22,$0a,$24,$0a,$25,$0a,$27,$0a,$22,$0a,$24
  301C: db $0a,$25,$0a,$27,$05,$ec,$00,$09,$fd,$2f,$f1,$82,$29,$14,$29,$14
  302C: db $00,$28,$29,$14,$29,$14,$00,$28,$ec,$00,$09,$26,$30,$f1,$80,$00
  303C: db $a0,$00,$05,$22,$0a,$20,$0a,$22,$0a,$24,$0a,$22,$0a,$20,$0a,$22
  304C: db $0a,$24,$0a,$22,$0a,$20,$0a,$22,$0a,$24,$0a,$22,$0a,$20,$0a,$22
  305C: db $0a,$24,$05,$ec,$00,$02,$39,$30,$00,$a0,$00,$05,$2e,$0a,$2c,$0a
  306C: db $2e,$0a,$30,$0a,$2e,$0a,$2c,$0a,$2e,$0a,$30,$0a,$2e,$0a,$2c,$0a
  307C: db $2e,$0a,$30,$0a,$2e,$0a,$2c,$0a,$2e,$0a,$30,$05,$22,$0a,$20,$0a
  308C: db $22,$0a,$24,$0a,$22,$0a,$20,$0a,$22,$0a,$24,$0a,$22,$0a,$20,$0a
  309C: db $22,$0a,$24,$0a,$22,$0a,$20,$0a,$22,$0a,$24,$0a,$2e,$0a,$2c,$0a
  30AC: db $2e,$0a,$30,$0a,$2e,$0a,$2c,$0a,$2e,$0a,$30,$0a,$2e,$0a,$2c,$0a
  30BC: db $2e,$0a,$30,$0a,$2e,$0a,$2c,$0a,$2e,$0a,$30,$0a,$22,$0a,$20,$0a
  30CC: db $22,$0a,$24,$0a,$22,$0a,$20,$0a,$22,$0a,$24,$0a,$22,$0a,$20,$0a
  30DC: db $22,$0a,$24,$0a,$22,$0a,$20,$0a,$22,$0a,$24,$0a,$25,$0a,$24,$0a
  30EC: db $25,$0a,$27,$0a,$25,$0a,$24,$0a,$25,$0a,$27,$0a,$25,$0a,$24,$0a
  30FC: db $25,$0a,$27,$0a,$25,$0a,$24,$0a,$25,$0a,$27,$0a,$22,$0a,$27,$0a
  310C: db $22,$0a,$24,$0a,$22,$0a,$27,$0a,$22,$0a,$24,$0a,$22,$0a,$27,$0a
  311C: db $22,$0a,$24,$0a,$22,$0a,$27,$0a,$22,$0a,$24,$0a,$f1,$85,$3a,$78
  312C: db $41,$28,$3f,$28,$3d,$28,$3c,$28,$3d,$14
DAT_ram_3136:
  3136: db $3c,$28,$3a,$14,$41,$78,$f4,$41,$a0,$ee,$3a,$78,$41,$28,$3f,$28
  3146: db $3d,$28,$3c,$1b,$3d,$1b,$3f,$1a,$41,$a0,$f4,$41,$a0,$ee,$ec,$00
  3156: db $02,$2a,$31,$f1,$82,$00,$05,$35,$28,$00,$14,$3c,$28,$00,$14,$3d
  3166: db $28,$3c,$28,$00,$14,$38,$28,$00,$14,$3a,$23,$ec,$00,$04,$5b,$31
  3176: db $ea,$5b,$2d,$f1,$81,$00,$05,$16,$14,$00,$28,$16,$14,$00,$28,$16
  3186: db $14,$00,$0f,$00,$05,$16,$14,$00,$28,$16,$14,$00,$28,$16,$14,$00
  3196: db $0f,$f1,$7e,$00,$05,$16,$a0,$16,$9b,$f1,$83,$31,$14,$00,$28,$2e
  31A6: db $14,$00,$28,$31,$28,$33,$14,$00,$28,$30,$14,$00,$28,$33,$28,$31
  31B6: db $14,$00,$28,$2e,$14,$00,$28,$31,$28,$30,$14,$00,$28,$2c,$14,$f1
  31C6: db $80,$00,$28,$30,$14,$31,$14,$31,$3c,$2e,$3c,$31,$28,$33,$3c,$30
  31D6: db $3c,$33,$28,$31,$3c,$33,$3c,$36,$28,$f4,$36,$a0,$ee,$31,$3c,$2e
  31E6: db $3c,$31,$28,$33,$3c,$30,$3c,$33,$28,$31,$3c,$2e,$3c,$31,$28,$30
  31F6: db $3c,$2c,$3c,$2c,$14,$2e,$14,$31,$3c,$2e,$3c,$31,$28,$33,$3c,$30
  3206: db $3c,$33,$28,$31,$3c,$33,$3c,$36,$28,$f4,$36,$a0,$ee,$f1,$83,$3a
  3216: db $14,$00,$28,$3a
caseD_1f:
  321A: 14            INC D
  321B: 00            NOP
  321C: 28 3a         JR Z,0x3258
  321E: 14            INC D
  321F: 00            NOP
  3220: 14            INC D
  3221: 3a 14 00      LD A,(0x0014)
  3224: 28 3a         JR Z,0x3260
  3226: 14            INC D
  3227: 00            NOP
  3228: 28 3a         JR Z,0x3264
  322A: 14            INC D
  322B: 00            NOP
  322C: 14            INC D
  322D: 38 14         JR C,0x3243
  322F: 38 14         JR C,0x3245
  3231: 00            NOP
  3232: 14            INC D
  3233: 38 14         JR C,0x3249
  3235: 00            NOP
  3236: 14            INC D
  3237: 38 14         JR C,0x324d
  3239: 00            NOP
  323A: 14            INC D
  323B: 38 14         JR C,0x3251
  323D: 33            INC SP
  323E: 14            INC D
  323F: 33            INC SP
  3240: 14            INC D
  3241: 00            NOP
  3242: 14            INC D
loc_3243:
  3243: 38 14         JR C,0x3259
loc_3245:
  3245: 00            NOP
  3246: 28 27         JR Z,0x326f
  3248: 14            INC D
loc_3249:
  3249: 29            ADD HL,HL
  324A: 14            INC D
  324B: e8            RET PE
  324C: 1f            RRA
loc_324d:
  324D: 34            INC (HL)
  324E: 3a 14 3a      LD A,(0x3a14)
loc_3251:
  3251: 14            INC D
  3252: f1            POP AF
  3253: 80            ADD A,B
  3254: 00            NOP
  3255: 3c            INC A
  3256: 29            ADD HL,HL
  3257: 14            INC D
loc_3258:
  3258: 2c            INC L
loc_3259:
  3259: 14            INC D
  325A: 31 14 f1      LD SP,0xf114
  325D: 83            ADD A,E
  325E: 3a 14 3a      LD A,(0x3a14)
  3261: 14            INC D
  3262: 3a 14 3a      LD A,(0x3a14)
  3265: 14            INC D
  3266: 00            NOP
  3267: 14            INC D
  3268: 3a 14 00      LD A,(0x0014)
  326B: 14            INC D
  326C: 3a 14 38      LD A,(0x3814)
loc_326f:
  326F: 14            INC D
  3270: 38 14         JR C,0x3286
  3272: 00            NOP
  3273: 14            INC D
  3274: 38 14         JR C,0x328a
  3276: 00            NOP
  3277: 14            INC D
  3278: 38 14         JR C,0x328e
  327A: 00            NOP
  327B: 14            INC D
  327C: 38 14         JR C,0x3292
  327E: 33            INC SP
  327F: 14            INC D
  3280: 33            INC SP
  3281: 14            INC D
  3282: 00            NOP
  3283: 14            INC D
  3284: 38 14         JR C,0x329a
loc_3286:
  3286: 00            NOP
  3287: 28 27         JR Z,0x32b0
  3289: 14            INC D
loc_328a:
  328A: 29            ADD HL,HL
  328B: 14            INC D
  328C: e8            RET PE
  328D: 1f            RRA
loc_328e:
  328E: 34            INC (HL)
  328F: f1            POP AF
  3290: 82            ADD A,D
  3291: 00            NOP
loc_3292:
  3292: 05            DEC B
  3293: 3c            INC A
  3294: 28 3d         JR Z,0x32d3
  3296: 14            INC D
  3297: 3a 14 f4      LD A,(0xf414)
loc_329a:
  329A: 3a a0 3a      LD A,(0x3aa0)
  329D: 14            INC D
  329E: ee 41         XOR 0x41
  32A0: 14            INC D
  32A1: 3f            CCF
  32A2: 14            INC D
  32A3: 3d            DEC A
  32A4: 14            INC D
  32A5: 3c            INC A
  32A6: 28 3d         JR Z,0x32e5
  32A8: 14            INC D
  32A9: 3a 5f f1      LD A,(0xf15f)
  32AC: 85            ADD A,L
  32AD: 00            NOP
  32AE: a0            AND B
  32AF: 2e 78         LD L,0x78
  32B1: 35            DEC (HL)
  32B2: 28 33         JR Z,0x32e7
  32B4: 28 31         JR Z,0x32e7
  32B6: 28 30         JR Z,0x32e8
  32B8: 28 31         JR Z,0x32eb
  32BA: 14            INC D
  32BB: 30 28         JR NC,0x32e5
  32BD: 2e 14         LD L,0x14
  32BF: 35            DEC (HL)
  32C0: 78            LD A,B
  32C1: f4 35 a0      CALL P,0xa035
  32C4: ee 2e         XOR 0x2e
  32C6: 78            LD A,B
  32C7: 35            DEC (HL)
  32C8: 28 33         JR Z,0x32fd
  32CA: 28 31         JR Z,0x32fd
  32CC: 28 30         JR Z,0x32fe
  32CE: 1b            DEC DE
  32CF: 31 1b 33      LD SP,0x331b
  32D2: 1a            LD A,(DE)
loc_32d3:
  32D3: 35            DEC (HL)
  32D4: a0            AND B
  32D5: f4 35 a0      CALL P,0xa035
  32D8: ee 3a         XOR 0x3a
  32DA: 78            LD A,B
  32DB: 41            LD B,C
  32DC: 28 3f         JR Z,0x331d
  32DE: 28 3d         JR Z,0x331d
  32E0: 28 3c         JR Z,0x331e
  32E2: 28 3d         JR Z,0x3321
  32E4: 14            INC D
loc_32e5:
  32E5: 3c            INC A
  32E6: 28 3a         JR Z,0x3322
loc_32e8:
  32E8: 14            INC D
  32E9: 41            LD B,C
  32EA: 78            LD A,B
loc_32eb:
  32EB: f4 41 a0      CALL P,0xa041
  32EE: ee 3a         XOR 0x3a
  32F0: 78            LD A,B
  32F1: 41            LD B,C
  32F2: 28 3f         JR Z,0x3333
  32F4: 28 3d         JR Z,0x3333
  32F6: 28 3c         JR Z,0x3334
  32F8: 1b            DEC DE
  32F9: 3d            DEC A
  32FA: 1b            DEC DE
  32FB: 3f            CCF
  32FC: 1a            LD A,(DE)
loc_32fd:
  32FD: 41            LD B,C
loc_32fe:
  32FE: a0            AND B
  32FF: f4 41 a0      CALL P,0xa041
  3302: ee f1         XOR 0xf1
  3304: 82            ADD A,D
  3305: 35            DEC (HL)
  3306: 14            INC D
  3307: 35            DEC (HL)
  3308: 14            INC D
  3309: 00            NOP
  330A: 28 35         JR Z,0x3341
  330C: 14            INC D
  330D: 35            DEC (HL)
loc_330e:
  330E: 14            INC D
  330F: 00            NOP
loc_3310:
  3310: 28 f1         JR Z,0x3303
loc_3312:
  3312: 80            ADD A,B
  3313: 00            NOP
loc_3314:
  3314: a0            AND B
  3315: 22 0a 20      LD (0x200a),HL
loc_3318:
  3318: 0a            LD A,(BC)
loc_3319:
  3319: 22 0a 24      LD (0x240a),HL
loc_331c:
  331C: 0a            LD A,(BC)
loc_331d:
  331D: 22 0a 20      LD (0x200a),HL
loc_3320:
  3320: 0a            LD A,(BC)
loc_3321:
  3321: db $22
loc_3322:
  3322: 0a            LD A,(BC)
  3323: 24            INC H
loc_3324:
  3324: 0a            LD A,(BC)
  3325: 22 0a 20      LD (0x200a),HL
loc_3328:
  3328: 0a            LD A,(BC)
  3329: 22 0a 24      LD (0x240a),HL
loc_332c:
  332C: 0a            LD A,(BC)
  332D: 22 0a 20      LD (0x200a),HL
loc_3330:
  3330: 0a            LD A,(BC)
  3331: 22 0a 24      LD (0x240a),HL
loc_3334:
  3334: 0a            LD A,(BC)
  3335: ec 00 03      CALL PE,0x0300
  3338: 13            INC DE
  3339: 33            INC SP
  333A: 2e 0a         LD L,0xa
  333C: 2c            INC L
  333D: 0a            LD A,(BC)
  333E: 2e 0a         LD L,0xa
  3340: db $30
loc_3341:
  3341: 0a            LD A,(BC)
  3342: 2e 0a         LD L,0xa
  3344: 2c            INC L
  3345: 0a            LD A,(BC)
  3346: 2e 0a         LD L,0xa
  3348: 30 0a         JR NC,0x3354
  334A: 2e 0a         LD L,0xa
  334C: 2c            INC L
  334D: 0a            LD A,(BC)
  334E: 2e 0a         LD L,0xa
  3350: 30 0a         JR NC,0x335c
  3352: 2e 0a         LD L,0xa
loc_3354:
  3354: 2c            INC L
  3355: 0a            LD A,(BC)
  3356: 2e 0a         LD L,0xa
  3358: 30 0a         JR NC,0x3364
  335A: 31 0a 30      LD SP,0x300a
  335D: 0a            LD A,(BC)
  335E: 31 0a 33      LD SP,0x330a
  3361: 0a            LD A,(BC)
  3362: 31 0a 30      LD SP,0x300a
  3365: 0a            LD A,(BC)
  3366: 31 0a 33      LD SP,0x330a
  3369: 0a            LD A,(BC)
  336A: 31 0a 30      LD SP,0x300a
  336D: 0a            LD A,(BC)
  336E: 31 0a 33      LD SP,0x330a
  3371: 0a            LD A,(BC)
  3372: 31 0a 30      LD SP,0x300a
  3375: 0a            LD A,(BC)
  3376: 31 0a 33      LD SP,0x330a
  3379: 0a            LD A,(BC)
  337A: 35            DEC (HL)
  337B: 0a            LD A,(BC)
  337C: 33            INC SP
  337D: 0a            LD A,(BC)
  337E: 35            DEC (HL)
  337F: 0a            LD A,(BC)
  3380: 36 0a         LD (HL),0xa
  3382: 35            DEC (HL)
  3383: 0a            LD A,(BC)
  3384: 33            INC SP
  3385: 0a            LD A,(BC)
  3386: 35            DEC (HL)
  3387: 0a            LD A,(BC)
  3388: 36 0a         LD (HL),0xa
  338A: 35            DEC (HL)
  338B: 0a            LD A,(BC)
  338C: 33            INC SP
  338D: 0a            LD A,(BC)
  338E: 35            DEC (HL)
  338F: 0a            LD A,(BC)
  3390: 36 0a         LD (HL),0xa
  3392: 35            DEC (HL)
  3393: 0a            LD A,(BC)
  3394: 33            INC SP
  3395: 0a            LD A,(BC)
  3396: 35            DEC (HL)
  3397: 0a            LD A,(BC)
  3398: 36 0a         LD (HL),0xa
  339A: 3a 0a 38      LD A,(0x380a)
  339D: 0a            LD A,(BC)
  339E: 3a 0a 3c      LD A,(0x3c0a)
  33A1: 0a            LD A,(BC)
  33A2: 3a 0a 38      LD A,(0x380a)
  33A5: 0a            LD A,(BC)
  33A6: 3a 0a 3c      LD A,(0x3c0a)
  33A9: 0a            LD A,(BC)
  33AA: 3a 0a 38      LD A,(0x380a)
  33AD: 0a            LD A,(BC)
  33AE: 3a 0a 3c      LD A,(0x3c0a)
  33B1: 0a            LD A,(BC)
  33B2: 3a 0a 38      LD A,(0x380a)
  33B5: 0a            LD A,(BC)
  33B6: 3a 0a 3c      LD A,(0x3c0a)
  33B9: 0a            LD A,(BC)
  33BA: 3a 0a 3c      LD A,(0x3c0a)
  33BD: 0a            LD A,(BC)
  33BE: 3a 0a 3c      LD A,(0x3c0a)
  33C1: 0a            LD A,(BC)
  33C2: 3a 0a 3c      LD A,(0x3c0a)
  33C5: 0a            LD A,(BC)
  33C6: 3a 0a 3c      LD A,(0x3c0a)
  33C9: 0a            LD A,(BC)
  33CA: 3a 0a 3c      LD A,(0x3c0a)
  33CD: 0a            LD A,(BC)
  33CE: 3a 0a 3c      LD A,(0x3c0a)
  33D1: 0a            LD A,(BC)
  33D2: 3a 0a 3c      LD A,(0x3c0a)
  33D5: 0a            LD A,(BC)
  33D6: 3a 0a 3c      LD A,(0x3c0a)
  33D9: 0a            LD A,(BC)
  33DA: f1            POP AF
  33DB: 85            ADD A,L
  33DC: 35            DEC (HL)
  33DD: 78            LD A,B
  33DE: 3d            DEC A
  33DF: 28 3c         JR Z,0x341d
  33E1: 28 3a         JR Z,0x341d
  33E3: 28 38         JR Z,0x341d
  33E5: 28 3a         JR Z,0x3421
  33E7: 14            INC D
  33E8: 38 28         JR C,0x3412
  33EA: 35            DEC (HL)
  33EB: 14            INC D
  33EC: 3d            DEC A
  33ED: 78            LD A,B
  33EE: f4 3d a0      CALL P,0xa03d
  33F1: ee 35         XOR 0x35
  33F3: 78            LD A,B
  33F4: 3d            DEC A
  33F5: 28 3c         JR Z,0x3433
  33F7: 28 3a         JR Z,0x3433
  33F9: 28 38         JR Z,0x3433
  33FB: 1b            DEC DE
  33FC: 3a 1b 3c      LD A,(0x3c1b)
  33FF: 1a            LD A,(DE)
  3400: 3d            DEC A
  3401: a0            AND B
  3402: f4 3d a0      CALL P,0xa03d
  3405: ee ec         XOR 0xec
  3407: 00            NOP
  3408: 02            LD (BC),A
  3409: dc 33 f1      CALL C,0xf133
  340C: 7e            LD A,(HL)
  340D: 00            NOP
  340E: 05            DEC B
  340F: 16 a0         LD D,0xa0
  3411: 14            INC D
loc_3412:
  3412: a0            AND B
  3413: 12            LD (DE),A
  3414: a0            AND B
  3415: 14            INC D
  3416: 9b            SBC A,E
  3417: ec 00 02      CALL PE,0x0200
  341A: 0d            DEC C
  341B: 34            INC (HL)
  341C: db $ea
loc_341d:
  341D: 79            LD A,C
  341E: 31 3a 14      LD SP,0x143a
loc_3421:
  3421: 3a 14 00      LD A,(0x0014)
  3424: 14            INC D
  3425: 3a 14 00      LD A,(0x0014)
  3428: 14            INC D
  3429: 3a 14 00      LD A,(0x0014)
  342C: 14            INC D
  342D: 3a 14 3a      LD A,(0x3a14)
  3430: 14            INC D
  3431: 3a 14 00      LD A,(0x0014)
  3434: 14            INC D
  3435: 3a 14 00      LD A,(0x0014)
  3438: 14            INC D
  3439: 3a 14 00      LD A,(0x0014)
  343C: 14            INC D
  343D: 3a 14 38      LD A,(0x3814)
  3440: 14            INC D
  3441: 38 14         JR C,0x3457
  3443: 00            NOP
  3444: 14            INC D
  3445: 38 14         JR C,0x345b
  3447: 00            NOP
  3448: 14            INC D
  3449: 38 14         JR C,0x345f
  344B: 00            NOP
  344C: 14            INC D
  344D: 38 14         JR C,0x3463
  344F: 38 14         JR C,0x3465
  3451: 38 14         JR C,0x3467
  3453: 00            NOP
  3454: 14            INC D
  3455: 38 14         JR C,0x346b
loc_3457:
  3457: 00            NOP
  3458: 28 27         JR Z,0x3481
  345A: 14            INC D
loc_345b:
  345B: 29            ADD HL,HL
  345C: 14            INC D
  345D: 3a 14 3a      LD A,(0x3a14)
  3460: 14            INC D
  3461: 00            NOP
  3462: 14            INC D
loc_3463:
  3463: 3a 14 00      LD A,(0x0014)
  3466: 14            INC D
loc_3467:
  3467: 3a 14 00      LD A,(0x0014)
  346A: 14            INC D
loc_346b:
  346B: 3a 14 3a      LD A,(0x3a14)
  346E: 14            INC D
  346F: 3a 14 00      LD A,(0x0014)
  3472: 14            INC D
  3473: 3a 14 00      LD A,(0x0014)
  3476: 14            INC D
  3477: 3a 14 00      LD A,(0x0014)
  347A: 14            INC D
  347B: 3a 14 38      LD A,(0x3814)
  347E: 14            INC D
  347F: 38 14         JR C,0x3495
loc_3481:
  3481: 00            NOP
  3482: 14            INC D
  3483: 38 14         JR C,0x3499
  3485: 00            NOP
  3486: 14            INC D
  3487: 38 14         JR C,0x349d
  3489: 00            NOP
  348A: 14            INC D
  348B: 38 14         JR C,0x34a1
  348D: 38 14         JR C,0x34a3
  348F: 38 14         JR C,0x34a5
  3491: 00            NOP
  3492: 14            INC D
  3493: 38 14         JR C,0x34a9
loc_3495:
  3495: 00            NOP
  3496: 14            INC D
  3497: 38 14         JR C,0x34ad
loc_3499:
  3499: 00            NOP
  349A: 14            INC D
  349B: 38 14         JR C,0x34b1
loc_349d:
  349D: e9            JP (HL)
loc_349e:
  349E: f1            POP AF
  349F: 7e            LD A,(HL)
  34A0: 00            NOP
loc_34a1:
  34A1: a0            AND B
  34A2: 00            NOP
loc_34a3:
  34A3: a0            AND B
  34A4: 16 a0         LD D,0xa0
  34A6: 16 a0         LD D,0xa0
  34A8: 16 a0         LD D,0xa0
  34AA: 16 28         LD D,0x28
  34AC: 16 78         LD D,0x78
  34AE: 16 a0         LD D,0xa0
  34B0: 16 50         LD D,0x50
  34B2: 00            NOP
  34B3: 28 14         JR Z,0x34c9
  34B5: 14            INC D
  34B6: 16 14         LD D,0x14
  34B8: 16 a0         LD D,0xa0
  34BA: 16 28         LD D,0x28
  34BC: 16 78         LD D,0x78
  34BE: 16 78         LD D,0x78
  34C0: 16 14         LD D,0x14
  34C2: 16 14         LD D,0x14
  34C4: f4 16 a0      CALL P,0xa016
  34C7: ee 16         XOR 0x16
loc_34c9:
  34C9: a0            AND B
  34CA: 16 a0         LD D,0xa0
  34CC: 16 a0         LD D,0xa0
  34CE: 16 50         LD D,0x50
  34D0: 00            NOP
  34D1: 28 14         JR Z,0x34e7
  34D3: 14            INC D
  34D4: 16 14         LD D,0x14
  34D6: f4 16 a0      CALL P,0xa016
  34D9: ee 16         XOR 0x16
  34DB: 28 16         JR Z,0x34f3
  34DD: 78            LD A,B
  34DE: 16 78         LD D,0x78
  34E0: 16 14         LD D,0x14
  34E2: 16 14         LD D,0x14
  34E4: f4 16 a0      CALL P,0xa016
loc_34e7:
  34E7: ee 16         XOR 0x16
  34E9: a0            AND B
  34EA: 16 a0         LD D,0xa0
  34EC: 16 a0         LD D,0xa0
  34EE: 16 50         LD D,0x50
  34F0: 00            NOP
  34F1: 28 14         JR Z,0x3507
loc_34f3:
  34F3: 14            INC D
  34F4: 16 14         LD D,0x14
  34F6: f4 16 a0      CALL P,0xa016
  34F9: ee 16         XOR 0x16
  34FB: 28 16         JR Z,0x3513
  34FD: 78            LD A,B
  34FE: 16 a0         LD D,0xa0
  3500: 16 50         LD D,0x50
  3502: 00            NOP
  3503: 28 14         JR Z,0x3519
  3505: 14            INC D
  3506: db $16
loc_3507:
  3507: 14            INC D
  3508: f4 16 a0      CALL P,0xa016
  350B: ee 16         XOR 0x16
  350D: 28 16         JR Z,0x3525
  350F: 78            LD A,B
  3510: 16 78         LD D,0x78
  3512: db $16
loc_3513:
  3513: 14            INC D
  3514: 16 14         LD D,0x14
  3516: f4 16 a0      CALL P,0xa016
loc_3519:
  3519: ee 16         XOR 0x16
  351B: a0            AND B
  351C: 16 a0         LD D,0xa0
  351E: 16 a0         LD D,0xa0
  3520: 16 50         LD D,0x50
  3522: 00            NOP
  3523: 28 14         JR Z,0x3539
loc_3525:
  3525: 14            INC D
  3526: 16 14         LD D,0x14
  3528: f4 16 a0      CALL P,0xa016
  352B: ee 16         XOR 0x16
  352D: 28 16         JR Z,0x3545
  352F: 78            LD A,B
  3530: 16 a0         LD D,0xa0
  3532: 16 50         LD D,0x50
  3534: 00            NOP
  3535: 28 14         JR Z,0x354b
  3537: 14            INC D
  3538: db $16
loc_3539:
  3539: 14            INC D
  353A: f4 16 a0      CALL P,0xa016
  353D: ee 16         XOR 0x16
  353F: 28 16         JR Z,0x3557
  3541: 78            LD A,B
  3542: 16 a0         LD D,0xa0
  3544: db $16
loc_3545:
  3545: a0            AND B
  3546: 16 a0         LD D,0xa0
  3548: 14            INC D
  3549: a0            AND B
  354A: 12            LD (DE),A
loc_354b:
  354B: a0            AND B
  354C: 14            INC D
  354D: a0            AND B
  354E: ec 00 0e      CALL PE,0x0e00
  3551: 46            LD B,(HL)
  3552: 35            DEC (HL)
  3553: ea 9e 34      JP PE,0x349e
  3556: e8            RET PE
loc_3557:
  3557: cd 36 ec      CALL 0xec36
  355A: 00            NOP
  355B: 07            RLCA
  355C: 56            LD D,(HL)
  355D: 35            DEC (HL)
  355E: e8            RET PE
  355F: e0            RET PO
  3560: 36 e8         LD (HL),0xe8
  3562: cd 36 ec      CALL 0xec36
  3565: 00            NOP
  3566: 02            LD (BC),A
  3567: 61            LD H,C
  3568: 35            DEC (HL)
  3569: e8            RET PE
  356A: ef            RST 0x0028
  356B: 36 e8         LD (HL),0xe8
  356D: cd 36 ec      CALL 0xec36
  3570: 00            NOP
  3571: 04            INC B
  3572: 6c            LD L,H
  3573: 35            DEC (HL)
  3574: e8            RET PE
  3575: e0            RET PO
  3576: 36 e8         LD (HL),0xe8
  3578: cd 36 ec      CALL 0xec36
  357B: 00            NOP
  357C: 02            LD (BC),A
  357D: 77            LD (HL),A
  357E: 35            DEC (HL)
  357F: e8            RET PE
  3580: ef            RST 0x0028
  3581: 36 e8         LD (HL),0xe8
  3583: cd 36 ec      CALL 0xec36
  3586: 00            NOP
  3587: 04            INC B
  3588: 82            ADD A,D
  3589: 35            DEC (HL)
  358A: e8            RET PE
  358B: e0            RET PO
  358C: 36 e8         LD (HL),0xe8
  358E: cd 36 ec      CALL 0xec36
  3591: 00            NOP
  3592: 03            INC BC
  3593: 8d            ADC A,L
  3594: 35            DEC (HL)
  3595: e8            RET PE
  3596: e0            RET PO
  3597: 36 e8         LD (HL),0xe8
  3599: cd 36 ec      CALL 0xec36
  359C: 00            NOP
  359D: 07            RLCA
  359E: 98            SBC A,B
  359F: 35            DEC (HL)
  35A0: e8            RET PE
  35A1: e0            RET PO
  35A2: 36 e8         LD (HL),0xe8
  35A4: cd 36 ec      CALL 0xec36
  35A7: 00            NOP
  35A8: 03            INC BC
  35A9: a3            AND E
  35AA: 35            DEC (HL)
  35AB: e8            RET PE
  35AC: e0            RET PO
  35AD: 36 e8         LD (HL),0xe8
  35AF: cd 36 ec      CALL 0xec36
  35B2: 00            NOP
  35B3: 04            INC B
  35B4: ae            XOR (HL)
  35B5: 35            DEC (HL)
  35B6: f1            POP AF
  35B7: 7e            LD A,(HL)
  35B8: 00            NOP
  35B9: 05            DEC B
  35BA: 16 a0         LD D,0xa0
  35BC: 14            INC D
  35BD: a0            AND B
  35BE: 12            LD (DE),A
  35BF: a0            AND B
  35C0: 14            INC D
  35C1: 9b            SBC A,E
loc_35c2:
  35C2: ec 00 03      CALL PE,0x0300
  35C5: b8            CP B
  35C6: 35            DEC (HL)
  35C7: f1            POP AF
  35C8: 82            ADD A,D
  35C9: 35            DEC (HL)
  35CA: 14            INC D
  35CB: 35            DEC (HL)
  35CC: 14            INC D
  35CD: 00            NOP
  35CE: 28 35         JR Z,0x3605
  35D0: 14            INC D
  35D1: 35            DEC (HL)
  35D2: 14            INC D
  35D3: 00            NOP
  35D4: 28 ec         JR Z,0x35c2
  35D6: 00            NOP
  35D7: 08            EX AF,AF_
  35D8: c9            RET
  35D9: db $35,$f1,$80,$22,$0a,$20,$0a,$22,$0a,$24,$0a,$22,$0a,$20,$0a,$22
  35E9: db $0a,$24,$0a,$22,$0a,$20,$0a,$22,$0a,$24,$0a,$22,$0a,$20,$0a,$22
  35F9: db $0a,$24,$0a,$e8,$00,$37,$e8,$23,$37,$e8,$00,$37
loc_3605:
  3605: 00            NOP
  3606: 05            DEC B
  3607: 2e 0a         LD L,0xa
  3609: 2c            INC L
  360A: 0a            LD A,(BC)
  360B: 2e 0a         LD L,0xa
  360D: 30 0a         JR NC,0x3619
  360F: 2e 0a         LD L,0xa
  3611: 2c            INC L
  3612: 0a            LD A,(BC)
  3613: 2e 0a         LD L,0xa
  3615: 30 0a         JR NC,0x3621
  3617: 2e 0a         LD L,0xa
loc_3619:
  3619: 2c            INC L
  361A: 0a            LD A,(BC)
  361B: 2e 0a         LD L,0xa
  361D: 30 0a         JR NC,0x3629
  361F: 2e 0a         LD L,0xa
loc_3621:
  3621: 2c            INC L
  3622: 0a            LD A,(BC)
  3623: 2e 0a         LD L,0xa
  3625: 30 05         JR NC,0x362c
  3627: e8            RET PE
  3628: 00            NOP
loc_3629:
  3629: 37            SCF
  362A: e8            RET PE
  362B: 46            LD B,(HL)
loc_362c:
  362C: 37            SCF
  362D: ec 00 03      CALL PE,0x0300
  3630: 2a 36 31      LD HL,(0x3136)
  3633: 0a            LD A,(BC)
  3634: 30 0a         JR NC,0x3640
  3636: 31 0a 33      LD SP,0x330a
  3639: 0a            LD A,(BC)
  363A: 31 0a 30      LD SP,0x300a
  363D: 0a            LD A,(BC)
  363E: 31 0a 33      LD SP,0x330a
  3641: 0a            LD A,(BC)
  3642: 31 0a 30      LD SP,0x300a
  3645: 0a            LD A,(BC)
  3646: 31 0a 33      LD SP,0x330a
  3649: 0a            LD A,(BC)
  364A: 31 0a 30      LD SP,0x300a
  364D: 0a            LD A,(BC)
  364E: 31 0a 33      LD SP,0x330a
  3651: 0a            LD A,(BC)
  3652: 35            DEC (HL)
  3653: 0a            LD A,(BC)
  3654: 33            INC SP
  3655: 0a            LD A,(BC)
  3656: 35            DEC (HL)
  3657: 0a            LD A,(BC)
  3658: 36 0a         LD (HL),0xa
  365A: 35            DEC (HL)
  365B: 0a            LD A,(BC)
  365C: 33            INC SP
  365D: 0a            LD A,(BC)
  365E: 35            DEC (HL)
  365F: 0a            LD A,(BC)
  3660: 36 0a         LD (HL),0xa
  3662: 35            DEC (HL)
  3663: 0a            LD A,(BC)
  3664: 33            INC SP
  3665: 0a            LD A,(BC)
  3666: 35            DEC (HL)
  3667: 0a            LD A,(BC)
  3668: 36 0a         LD (HL),0xa
  366A: 35            DEC (HL)
  366B: 0a            LD A,(BC)
  366C: 33            INC SP
  366D: 0a            LD A,(BC)
  366E: 35            DEC (HL)
  366F: 0a            LD A,(BC)
  3670: 36 0a         LD (HL),0xa
  3672: 35            DEC (HL)
  3673: 0a            LD A,(BC)
  3674: 38 0a         JR C,0x3680
  3676: 35            DEC (HL)
  3677: 0a            LD A,(BC)
  3678: 36 0a         LD (HL),0xa
  367A: 35            DEC (HL)
  367B: 0a            LD A,(BC)
  367C: 38 0a         JR C,0x3688
  367E: 35            DEC (HL)
  367F: 0a            LD A,(BC)
loc_3680:
  3680: 36 0a         LD (HL),0xa
  3682: 35            DEC (HL)
  3683: 0a            LD A,(BC)
  3684: 38 0a         JR C,0x3690
  3686: 35            DEC (HL)
  3687: 0a            LD A,(BC)
loc_3688:
  3688: 36 0a         LD (HL),0xa
  368A: 35            DEC (HL)
  368B: 0a            LD A,(BC)
  368C: 38 0a         JR C,0x3698
  368E: 35            DEC (HL)
  368F: 0a            LD A,(BC)
loc_3690:
  3690: 36 0a         LD (HL),0xa
  3692: f1            POP AF
  3693: 85            ADD A,L
  3694: 31 78 3a      LD SP,0x3a78
  3697: 28 38         JR Z,0x36d1
  3699: 28 36         JR Z,0x36d1
  369B: 28 33         JR Z,0x36d0
  369D: 28 36         JR Z,0x36d5
  369F: 14            INC D
  36A0: 33            INC SP
  36A1: 28 31         JR Z,0x36d4
  36A3: 14            INC D
  36A4: 3a 78 f4      LD A,(0xf478)
  36A7: 3a a0 ee      LD A,(0xeea0)
  36AA: 31 78 3a      LD SP,0x3a78
  36AD: 28 38         JR Z,0x36e7
  36AF: 28 36         JR Z,0x36e7
  36B1: 28 33         JR Z,0x36e6
  36B3: 1b            DEC DE
  36B4: 36 1b         LD (HL),0x1b
  36B6: 38 1a         JR C,0x36d2
  36B8: 3a a0 f4      LD A,(0xf4a0)
  36BB: 3a a0 ee      LD A,(0xeea0)
  36BE: ec 00 02      CALL PE,0x0200
  36C1: 94            SUB H
  36C2: 36 00         LD (HL),0x0
  36C4: a0            AND B
  36C5: ec 00 08      CALL PE,0x0800
  36C8: c3 36 ea      JP 0xea36
  36CB: db $56,$35,$f1,$81,$22
loc_36d0:
  36D0: 14            INC D
loc_36d1:
  36D1: 16 14         LD D,0x14
  36D3: 16 14         LD D,0x14
loc_36d5:
  36D5: 22 14 16      LD (0x1614),HL
  36D8: 14            INC D
  36D9: 16 14         LD D,0x14
  36DB: 22 14 16      LD (0x1614),HL
  36DE: 14            INC D
  36DF: e9            JP (HL)
  36E0: db $22,$14,$22,$14,$00,$14
loc_36e6:
  36E6: 22 14 00      LD (0x0014),HL
  36E9: 28 20         JR Z,0x370b
  36EB: 14            INC D
  36EC: 22 14 e9      LD (0xe914),HL
  36EF: 22 14 16      LD (0x1614),HL
  36F2: 14            INC D
  36F3: 16 14         LD D,0x14
  36F5: 22 14 16      LD (0x1614),HL
  36F8: 14            INC D
  36F9: 16 14         LD D,0x14
  36FB: 22 14 00      LD (0x0014),HL
  36FE: 14            INC D
  36FF: e9            JP (HL)
  3700: db $00,$05,$22,$0a,$20,$0a,$22,$0a,$24,$0a,$22
loc_370b:
  370B: 0a            LD A,(BC)
  370C: 20 0a         JR NZ,0x3718
  370E: 22 0a 24      LD (0x240a),HL
  3711: 0a            LD A,(BC)
  3712: 22 0a 20      LD (0x200a),HL
  3715: 0a            LD A,(BC)
  3716: 22 0a 24      LD (0x240a),HL
  3719: 0a            LD A,(BC)
  371A: 22 0a 20      LD (0x200a),HL
  371D: 0a            LD A,(BC)
  371E: 22 0a 24      LD (0x240a),HL
  3721: 05            DEC B
  3722: e9            JP (HL)
  3723: db $00,$05,$31,$0a,$30,$0a,$31,$0a,$33,$0a,$31,$0a,$30,$0a,$31,$0a
  3733: db $33,$0a,$31,$0a,$30,$0a,$31,$0a,$33,$0a,$31,$0a,$30,$0a,$31,$0a
  3743: db $33,$05,$e9,$3a,$0a,$38,$0a,$3a,$0a,$3c,$0a,$3a,$0a,$38,$0a,$3a
  3753: db $0a,$3c,$0a,$3a,$0a,$38,$0a,$3a,$0a,$3c,$0a,$3a,$0a,$38,$0a,$3a
  3763: db $0a,$3c,$0a,$e9,$f1,$84,$22,$14,$22,$0a,$22,$0a,$00,$14,$22,$14
  3773: db $00,$14,$22,$14,$22,$14,$22,$14,$ea,$67,$37,$f5,$e8,$a1,$37,$ec
  3783: db $00,$14,$7f,$37,$80,$a0,$ec,$00,$18,$87,$37,$e8,$a1,$37,$ec,$00
  3793: db $1e,$8e,$37,$e8,$b6,$37,$ec,$00,$1a,$96,$37,$ea,$7e,$37,$89,$14
  37A3: db $80,$28,$89,$14,$80,$14,$89,$0a,$80,$0a,$89,$0a,$80,$0a,$89,$0a
  37B3: db $80,$0a,$e9,$89,$0a,$80,$0a,$89,$0a,$80,$0a,$89,$0a,$80,$1e,$89
  37C3: db $0a,$80,$1e,$89,$0a,$80,$1e,$e9,$f5,$e8,$ef,$37,$ec,$00,$14,$cc
  37D3: db $37,$e8,$04,$38,$ec,$00,$18,$d4,$37,$e8,$ef,$37,$ec,$00,$1e,$dc
  37E3: db $37,$e8,$23,$38,$ec,$00,$1a,$e4,$37,$ea,$cb,$37,$8c,$14,$80,$28
  37F3: db $8c,$14,$80,$14,$8c,$0a,$80,$0a,$8c,$0a,$80,$0a,$8c,$0a,$80,$0a
  3803: db $e9,$8c,$0a,$80,$0a,$8c,$0a
DAT_ram_380a:
  380A: db $8c,$0a,$8c,$0a,$80,$0a,$8c,$0a,$80,$0a
DAT_ram_3814:
  3814: db $80,$14,$8c,$0a,$80,$0a,$8c,$0a,$80,$0a,$8c,$0a,$80,$0a,$e9,$8e
  3824: db $0a,$80,$0a,$8c,$0a,$80,$0a,$8c,$0a,$80,$1e,$8c,$0a,$80,$1e,$8c
  3834: db $0a,$80,$1e,$e9,$ec,$19,$17,$14,$19,$1f,$1f,$0f,$0f,$72,$33,$72
  3844: db $32,$01,$01,$03,$03,$01,$01,$01,$01,$10,$10,$27,$27,$fa,$22,$32
  3854: db $2d,$14,$0d,$0c,$5f,$0e,$41,$41,$45,$41,$09,$0b,$11,$1f,$00,$00
  3864: db $40,$00,$39,$18,$cf,$0a,$fd,$1d,$1e,$18,$18,$4c,$50,$0f,$12,$01
  3874: db $02,$01,$01,$0b,$01,$05,$02,$01,$00,$00,$00,$28,$2a,$29,$19,$fd
  3884: db $1d,$1c,$1a,$1a,$4c,$50,$0f,$12,$01,$02,$01,$01,$0b,$01,$05,$02
  3894: db $01,$00,$00,$00,$28,$2a,$29,$19,$fa,$1e,$2a,$20,$12,$0f,$14,$19
  38A4: db $16,$71,$30,$04,$01,$08,$0a,$0b,$05,$03,$03,$03,$05,$15,$65,$85
  38B4: db $57,$f6,$18,$12,$23,$45,$1f,$1f,$1f,$1f,$0f,$01,$01,$01,$12,$0e
  38C4: db $11,$00,$00,$07,$0a,$09,$f3,$16,$08,$08,$fc,$20,$41,$37,$41,$1f
  38D4: db $18,$1f,$1f,$02,$71,$05,$71,$08,$04,$04,$04,$08,$07,$08,$08,$0f
  38E4: db $8f,$8f,$8f,$ec,$2c,$12,$33,$1a,$59,$5c,$5c,$5c,$05,$01,$05,$01
  38F4: db $17,$16,$0e,$11,$17,$11,$0b,$0a,$47,$35,$15,$36,$f8,$21,$23,$21
  3904: db $1a,$10,$13,$1a,$01,$73,$01,$01,$01,$0f,$1f,$1f,$01,$00,$00,$00
  3914: db $00,$33,$05,$03,$00,$08,$80,$81,$01,$19,$3a,$fd,$00,$00,$00,$80
  3924: db $82,$01,$f8,$3b,$fd,$00,$00,$00,$80,$83,$01,$f3,$3d,$fd,$00,$00
  3934: db $00,$80,$84,$01,$e4,$3c,$fd,$00,$00,$00,$80,$85,$01,$13,$3b,$fd
  3944: db $00,$00,$00,$80,$86,$01,$62,$39,$fd,$00,$00,$00,$84,$80,$01,$a2
  3954: db $3e,$09,$00,$00,$00,$84,$87,$01,$52,$3f,$09,$00,$00,$00,$f1,$61
  3964: db $e8,$eb,$39,$00,$18,$3d,$18,$3c,$18,$3f,$18,$3d,$18,$3c,$18,$3a
  3974: db $18,$38,$18,$3a,$18,$3c,$18,$00,$18,$3d,$78,$00,$18,$3d,$18,$3c
  3984: db $18,$3f,$18,$3d,$18,$3c,$18,$3a,$18,$38,$18,$3a,$18,$3c,$18,$00
  3994: db $18,$3a,$78,$3c,$c0,$f4,$3c,$60,$ee,$3c,$30,$38,$18,$3a,$18,$f4
  39A4: db $3a,$c0,$3a,$c0,$ee,$ec,$00,$02,$67,$39,$e8,$eb,$39,$29,$18,$27
  39B4: db $18,$29,$18,$2a,$18,$2c,$18,$2a,$18,$29,$18,$27,$18,$ec,$00,$14
  39C4: db $b1,$39,$e8,$eb,$39,$46,$24,$46,$24,$46,$18,$48,$30,$44,$30,$48
  39D4: db $24,$46,$9c,$46,$24,$46,$24,$49,$18,$48,$30,$4b,$30,$4d,$c0,$ec
  39E4: db $00,$02,$c9,$39,$ea,$62,$39,$3a,$90,$3d,$0c,$3c,$0c,$3d,$0c,$3f
  39F4: db $0c,$41,$c0,$3f,$90,$38,$30,$3d,$0c,$3c,$0c,$3a,$a8,$3a,$90,$3d
  3A04: db $0c,$3c,$0c,$3d,$0c,$3f,$0c,$41,$c0,$3f,$60,$44,$60,$46,$c0,$ec
DAT_ram_3a14:
  3A14: db $00,$02,$eb,$39,$e9,$f1,$61,$f7,$10,$26,$f7,$18,$26,$e7,$04,$00
  3A24: db $0c,$e8,$e5,$3a,$f1,$61,$f7,$10,$26,$f7,$18,$26,$e7,$04,$00,$18
  3A34: db $31,$18,$30,$18,$33,$18,$31,$18,$30,$18,$2e,$18,$2c,$18,$2e,$18
  3A44: db $30,$18,$00,$18,$31,$78,$00,$18,$31,$18,$30,$18,$33,$18,$31,$18
  3A54: db $30,$18,$2e,$18,$2c,$18,$2e,$18,$30,$18,$00,$18,$2e,$78,$30,$c0
  3A64: db $f4,$30,$60,$ee,$30,$30,$2c,$18,$2e,$18,$f4,$2e,$c0,$ee,$f1,$64
  3A74: db $25,$c0
DAT_ram_3a76:
  3A76: db $ec,$00,$02,$28,$3a,$f1,$61,$f7,$10,$26,$f7,$18,$26,$e8,$e5,$3a
  3A86: db $1d,$18,$1b,$18,$1d,$18,$1e,$18,$20,$18,$1e,$18,$1d,$18,$1b,$18
  3A96: db $ec,$00,$13,$86,$3a,$1d,$18,$1b,$18,$1d
DAT_ram_3aa0:
  3AA0: db $18,$1e,$18,$20,$18,$1e,$18,$1d,$18,$1b,$18,$e8,$e5,$3a,$3a,$24
  3AB0: db $3a,$24,$3a,$18,$3c,$30,$38,$30,$3c,$24,$3a,$9c,$3a,$24,$3a,$24
  3AC0: db $3d,$18,$3c,$30,$3f,$30,$41,$c0,$3a,$24,$3a,$24,$3a,$18,$3c,$30
  3AD0: db $38,$30,$3c,$24,$3a,$9c,$3a,$24,$3a,$24,$3d,$18,$3c,$30,$3f,$30
  3AE0: db $41,$c0,$ea,$25,$3a,$2e,$90,$31,$0c,$30,$0c,$31,$0c,$33,$0c,$35
  3AF0: db $c0,$33,$90,$2c,$30,$31,$0c,$30,$0c,$2e,$a8,$2e,$90,$31,$0c,$30
  3B00: db $0c,$31,$0c,$33,$0c,$35,$c0,$33,$60,$38,$60,$3a,$c0,$ec,$00,$02
  3B10: db $e5,$3a,$e9,$e8,$d2,$3b,$00,$18,$2e,$18,$2c,$18,$2e,$18,$00,$18
  3B20: db $30,$48,$31,$30,$33,$18,$35,$78,$00,$18,$2e,$18,$2c,$18,$2e,$18
  3B30: db $00,$18,$30,$48,$31,$30,$30,$18,$2e,$78,$2c,$c0,$f4,$2c,$60,$ee
  3B40: db $2c,$30,$27,$18,$29,$18,$f4,$29,$c0,$f1,$62,$2c,$18,$2b,$18,$27
  3B50: db $18,$29,$30,$25,$48,$ec,$00,$02,$16,$3b,$e8,$d2,$3b,$f1,$63,$00
  3B60: db $c0,$00,$c0,$30,$90,$2e,$18,$30,$18,$2c,$b4,$2b,$54,$27,$48,$29
  3B70: db $c0,$30,$30,$33,$90,$35,$30,$32,$48,$2e,$48,$32,$30,$30,$c0,$f4
  3B80: db $30,$90,$ee,$00,$30,$00,$c0,$00,$c0,$30,$90,$2e,$18,$30,$18,$2c
  3B90: db $b4,$2b,$54,$27,$48,$29,$c0,$30,$30,$33,$90,$35,$30,$32,$48,$2e
  3BA0: db $48,$32,$30,$30,$c0,$f4,$30,$90,$ee,$00,$30,$e8,$d2,$3b,$f1,$61
  3BB0: db $36,$24,$36,$24,$36,$18,$38,$30,$33,$30,$35,$24,$35,$9c,$36,$24
  3BC0: db $36,$24,$3a,$18,$38,$30,$3c,$30,$3a,$c0,$ec,$00,$02,$ae,$3b,$ea
  3BD0: db $13,$3b,$f1,$64,$2e,$24,$30,$18,$00,$0c,$31,$78,$2e,$24,$30,$18
  3BE0: db $00,$0c,$31,$78,$30,$24,$31,$18,$00,$0c,$33,$48,$2c,$30,$30,$24
  3BF0: db $2e,$9c,$ec,$00,$04,$d2,$3b,$e9,$e8,$be,$3c,$00,$18,$22,$18,$20
  3C00: db $18,$22,$18,$00,$18,$20,$48,$20,$30,$24
DAT_ram_3c0a:
  3C0A: db $18,$25,$78,$f1,$65,$25,$18,$f1,$64,$22,$18,$20,$18,$22,$18,$00
  3C1A: db $18
DAT_ram_3c1b:
  3C1B: db $20,$48,$22,$30,$20,$18,$1d,$78,$1b,$c0,$f4,$1b,$60,$ee,$1b,$30
  3C2B: db $24,$18,$25,$18,$f4,$25,$c0,$ee,$f1,$62,$29,$18,$27,$18,$24,$18
  3C3B: db $25,$30,$22,$48,$ec,$00,$02,$fb,$3b,$e8,$be,$3c,$f1,$63,$00,$c0
  3C4B: db $00,$c0,$00,$06,$30,$90,$2e,$18,$30,$18,$2c,$b4,$2b,$54,$27,$48
  3C5B: db $29,$c0,$30,$30,$33,$90,$35,$30,$32,$48,$2e,$48,$32,$30,$30,$c0
  3C6B: db $f4,$30,$90,$ee,$00,$30,$00,$c0,$00,$c0,$3c,$90,$3a,$18,$3c,$18
  3C7B: db $38,$b4,$37,$54,$33,$48,$35,$c0,$3c,$30,$3f,$90,$41,$30,$3e,$48
  3C8B: db $3a,$48,$3e,$30,$3c,$c0,$f4,$3c,$90,$ee,$00,$2a,$e8,$be,$3c,$f1
  3C9B: db $61,$31,$24,$31,$24,$31,$18,$33,$30,$30,$30,$31,$24,$31,$9c,$31
  3CAB: db $24,$31,$24,$36,$18,$33,$30,$38,$30,$35,$c0,$ec,$00,$02,$9a,$3c
  3CBB: db $ea,$f8,$3b,$f1,$64,$29,$24,$2c,$18,$00,$0c,$2e,$78,$29,$24,$2c
  3CCB: db $18,$00,$0c,$2e,$78,$2c,$24,$2e,$18,$00,$0c,$30,$48,$27,$30,$2c
  3CDB: db $24,$29,$9c,$ec,$00,$04,$be,$3c,$e9,$e8,$7b,$3d,$f1,$64,$00,$18
  3CEB: db $00,$06,$2e,$18,$2c,$18,$2e,$18,$00,$0c,$00,$06,$27,$48,$29,$30
  3CFB: db $2c,$18,$2e,$18,$f1,$62,$22,$20,$24,$20,$25,$20,$f4,$25,$c0,$25
  3D0B: db $c0,$ee,$24,$c0,$25,$60,$27,$60,$29,$c0,$00,$06,$20,$18,$1f,$18
  3D1B: db $1b,$18,$1d,$30,$19,$42,$ec,$00,$02,$e7,$3c,$e8,$7b,$3d,$f1,$62
  3D2B: db $1d,$18,$1d,$18,$1d,$18,$1d,$30,$1d,$18,$1d,$18,$1d,$18,$ec,$00
  3D3B: db $14,$29,$3d,$e8,$7b,$3d,$f1,$65,$1e,$24,$1e,$24,$1e,$18,$20,$24
  3D4B: db $20,$24,$20,$18,$22,$24,$22,$24,$22,$18,$22,$24,$22,$24,$20,$18
  3D5B: db $1e,$24,$1e,$24,$1e,$18,$20,$24,$20,$24,$20,$18,$22,$24,$22,$24
  3D6B: db $22,$18,$22,$24,$22,$24,$22,$18,$ec,$00,$02,$41,$3d,$ea,$e4,$3c
  3D7B: db $f1,$65,$22,$24,$22,$18,$00,$0c,$22,$30,$22,$18,$22,$0c,$20,$24
  3D8B: db $1e,$24,$1e,$18,$00,$0c,$1e,$30,$1e,$18,$1e,$0c,$1e,$24,$20,$24
  3D9B: db $20,$18,$00,$0c,$20,$30,$20,$18,$20,$0c,$20,$24,$22,$24,$22,$18
  3DAB: db $00,$0c,$22,$30,$22,$18,$22,$0c,$20,$24,$22,$24,$22,$18,$00,$0c
  3DBB: db $22,$30,$22,$18,$22,$0c,$20,$24,$1e,$24,$1e,$18,$00,$0c,$1e,$30
  3DCB: db $1e,$18,$20,$0c,$1e,$24,$20,$24,$20,$18,$00,$0c,$20,$30,$20,$18
  3DDB: db $20,$0c,$20,$24,$22,$24,$22,$18,$00,$0c,$22,$30,$22,$18,$22,$0c
  3DEB: db $20,$24,$ec,$00,$02,$7b,$3d,$e9,$e8,$7c,$3e,$f1,$61,$16,$c0,$16
  3DFB: db $60,$f1,$65,$22,$20,$24,$20,$25,$20,$f1,$61,$1e,$78,$f1,$64,$27
  3E0B: db $48,$29,$30,$27,$18,$25,$78,$f1,$61,$14,$c0,$14,$c0,$16,$c0,$f1
  3E1B: db $64,$29,$c0,$ec,$00,$02,$f6,$3d,$e8,$7c,$3e,$f1,$62,$00,$06,$1d
  3E2B: db $18,$1d,$18,$1d,$18,$1d,$30,$1d,$18,$1d,$18,$1d,$12,$ec,$00,$14
  3E3B: db $26,$3e,$e8,$7c,$3e,$f1,$65,$00,$06,$1e,$24,$1e,$24,$1e,$18,$20
  3E4B: db $24,$20,$24,$20,$18,$22,$24,$22,$24,$22,$18,$22,$24,$22,$24,$20
  3E5B: db $18,$1e,$24,$1e,$24,$1e,$18,$20,$24,$20,$24,$20,$18,$22,$24,$22
  3E6B: db $24,$22,$18,$22,$24,$22,$24,$22,$12,$ec,$00,$02,$40,$3e,$ea,$f3
  3E7B: db $3d,$f1,$64,$25,$24,$27,$18,$00,$0c,$29,$78,$25,$24,$27,$18,$00
  3E8B: db $0c,$29,$78,$27,$24,$29,$18,$00,$0c,$2c,$48,$24,$30,$27,$24,$25
  3E9B: db $9c,$ec,$00,$04,$7c,$3e,$e9,$f5,$e8,$f2,$3e,$ec,$00,$2e,$a3,$3e
  3EAB: db $e8,$ff,$3e,$e8,$1c,$3f,$e8,$3d,$3f,$ec,$00,$12,$b1,$3e,$e8,$ff
  3EBB: db $3e,$e8,$1c,$3f,$e8,$f2,$3e,$ec,$00,$07,$bf,$3e,$e8,$1c,$3f,$e8
  3ECB: db $f2,$3e,$ec,$00,$06,$ca,$3e,$e8,$ff,$3e,$e8,$1c,$3f,$e8,$f2,$3e
  3EDB: db $e8,$ff,$3e,$e8,$f2,$3e,$ec,$00,$03,$de,$3e,$e8,$ff,$3e,$e8,$f2
  3EEB: db $3e,$e8,$1c,$3f,$ea,$a2,$3e,$8f,$30,$8f,$30,$8f,$18,$8f,$18,$80
  3EFB: db $0c,$89,$24,$e9,$85,$0c,$85,$0c,$85,$0c,$81,$0c,$89,$0c,$85,$0c
  3F0B: db $85,$0c,$81,$0c,$80,$18,$81,$0c,$80,$0c,$81,$0c,$81,$0c,$80,$18
  3F1B: db $e9,$81,$0c,$81,$0c,$81,$0c,$81,$0c,$89,$0c,$82,$0c,$82,$0c,$82
  3F2B: db $0c,$83,$0c,$83,$0c,$83,$0c,$83,$0c,$83,$0c,$83,$0c,$83,$0c,$80
  3F3B: db $0c,$e9,$85,$0c,$85,$0c,$8f,$0c,$85,$0c,$8f,$0c,$80,$24,$80,$18
  3F4B: db $8f,$18,$80,$18,$8f,$18,$e9,$f5,$e8,$a2,$3f,$ec,$00,$2e,$53,$3f
  3F5B: db $e8,$b9,$3f,$e8,$da,$3f,$e8,$fb,$3f,$ec,$00,$12,$61,$3f,$e8,$b9
  3F6B: db $3f,$e8,$da,$3f,$e8,$a2,$3f,$ec,$00,$07,$6f,$3f,$e8,$da,$3f,$e8
  3F7B: db $a2,$3f,$ec,$00,$06,$7a,$3f,$e8,$b9,$3f,$e8,$da,$3f,$e8,$a2,$3f
  3F8B: db $e8,$b9,$3f,$e8,$a2,$3f,$ec,$00,$03,$8e,$3f,$e8,$b9,$3f,$e8,$a2
  3F9B: db $3f,$e8,$da,$3f,$ea,$52,$3f,$8c,$0c,$8c,$0c,$8c,$0c,$8c,$0c,$87
  3FAB: db $18,$8c,$18,$87,$18,$8c,$18,$80,$0c,$8c,$18,$8c,$0c,$e9,$87,$0c
  3FBB: db $8c,$0c,$8c,$0c,$84,$0c,$87,$0c,$8c,$0c,$8c,$0c,$8c,$0c,$8c,$0c
  3FCB: db $8c,$0c,$87,$0c,$8c,$0c,$87,$0c,$87,$0c,$8c,$0c,$8c,$0c,$e9,$87
  3FDB: db $0c,$8c,$0c,$8c,$0c,$84,$0c,$87,$0c,$8c,$0c,$8c,$0c,$8c,$0c,$8c
  3FEB: db $0c,$8c,$0c,$87,$0c,$87,$0c,$87,$0c,$87,$0c,$8c,$0c,$8c,$0c,$e9
  3FFB: db $87,$18,$8c,$18,$87,$18,$8c,$18,$8c,$18,$87,$18,$80,$18,$87,$18
  400B: db $e9,$fd,$1d,$1d,$17,$17,$4c,$50,$0f,$12,$01,$02,$01,$01,$0b,$01
  401B: db $05,$02,$01,$00,$00,$00,$28,$2a,$29,$19,$fa,$24,$0f,$2a,$0e,$10
  402B: db $1f,$0e,$14,$01,$03,$01,$01,$07,$13,$0c,$1f,$07,$00,$00,$00,$53
  403B: db $f5,$55,$05,$e4,$17,$17,$19,$19,$19,$19,$14,$14,$70,$31,$74,$33
  404B: db $01,$01,$08,$08,$01,$01,$01,$01,$13,$13,$37,$37,$fa,$29,$32,$1e
  405B: db $06,$88,$9e,$9b,$99,$71,$12,$11,$01,$06,$0d,$0d,$12,$0c,$02,$05
  406B: db $01,$15,$78,$18,$06,$08,$80,$81,$01,$a2,$47,$fd,$00,$00,$00,$80
  407B: db $82,$01,$12,$46,$fd,$00,$00,$00,$80,$83,$01,$82,$44,$fd,$00,$00
  408B: db $00,$80,$84,$01,$c8,$48,$fd,$00,$00,$00,$80,$85,$01,$d8,$49,$fd
  409B: db $00,$00,$00,$80,$86,$01,$94,$42,$fd,$00,$00,$00,$80,$80,$01,$b9
  40AB: db $40,$fd,$00,$00,$00,$84,$87,$01,$e3,$4a,$09,$00,$00,$00,$f1,$86
  40BB: db $25,$90,$2f,$30,$2f,$30,$2d,$30,$2f,$30,$31,$30,$2a,$90,$2c,$30
  40CB: db $2a,$60,$29,$60,$25,$90,$2f,$30,$2f,$30,$2d,$30,$2f,$30,$31,$30
  40DB: db $36,$90,$38,$30,$36,$60,$35,$60,$ec,$00,$02,$bb,$40,$36,$c0,$f4
  40EB: db $36,$c0,$36,$c0,$ee,$00,$c0,$25,$90,$2f,$30,$2f,$30,$2d,$30,$2f
  40FB: db $30,$31,$30,$36,$90,$38,$30,$36,$60,$35,$60,$3d,$0c,$3d,$0c,$3d
  410B: db $0c,$3d,$0c,$3d,$0c,$3d,$0c,$3d,$24,$40,$24,$3d,$18,$3d,$0c,$3d
  411B: db $0c,$3d,$0c,$3d,$0c,$3d,$0c,$3d,$0c,$3d,$24,$40,$24,$3d,$18,$3d
  412B: db $0c,$3d,$0c,$3d,$0c,$3d,$0c,$3d,$0c,$3d,$0c,$3d,$24,$40,$24,$3d
  413B: db $18,$3c,$24,$3d,$24,$3f,$90,$00,$30,$ec,$00,$02,$06,$41,$f1,$87
  414B: db $e8,$d9,$41,$28,$0d,$28,$0d,$28,$0e,$f1,$86,$e8,$52,$42,$38,$30
  415B: db $38,$30,$38,$20,$38,$30,$38,$30,$38,$20,$f1,$87,$e8,$d9,$41,$28
  416B: db $0d,$28,$0d,$28,$0e,$ec,$00,$02,$67,$41,$f1,$86,$e8,$52,$42,$38
  417B: db $30,$38,$30,$38,$20,$38,$30,$38,$30,$38,$20,$25,$90,$2f,$30,$2f
  418B: db $30,$2d,$30,$2f,$30,$31,$30,$2a,$90,$2c,$30,$2a,$60,$29,$60,$25
  419B: db $90,$2f,$30,$2f,$30,$2d,$30,$2f,$30,$31,$30,$36,$90,$38,$30,$36
  41AB: db $60,$35,$60,$36,$c0,$f4,$36,$c0,$36,$c0,$ee,$00,$c0,$25,$90,$2f
  41BB: db $30,$2f,$30,$2d,$30,$2f,$30,$31,$30,$36,$90,$38,$30,$36,$60,$35
  41CB: db $60,$36,$c0,$f4,$36,$c0,$36,$c0,$36,$c0,$ee,$ea,$b9,$40,$28,$0d
  41DB: db $28,$0d,$28,$0e,$28,$0d,$28,$0d,$28,$0e,$28,$0d,$28,$0d,$2a,$0e
  41EB: db $2a,$0d,$2a,$0d,$2a,$0e,$2a,$0d,$2a,$0d,$2a,$0e,$2a,$0d,$27,$0d
  41FB: db $27,$0e,$27,$0d,$27,$0d,$27,$0e,$27,$0d,$27,$0d,$27,$0e,$28,$0d
  420B: db $28,$0d,$28,$0e,$28,$0d,$28,$0d,$28,$0e,$28,$0d,$28,$0d,$28,$0e
  421B: db $28,$0d,$28,$0d,$28,$0e,$28,$0d,$28,$0d,$28,$0e,$28,$0d,$2a,$0d
  422B: db $2a,$0e,$2a,$0d,$2a,$0d,$2a,$0e,$2a,$0d,$2a,$0d,$2a,$0e,$27,$0d
  423B: db $27,$0d,$27,$0e,$27,$0d,$27,$0d,$27,$0e,$27,$0d,$27,$0d,$28,$0e
  424B: db $28,$0d,$28,$0d,$28,$0e,$e9,$31,$30,$31,$30,$31,$20,$34,$30,$34
  425B: db $30,$34,$20,$38,$30,$38,$30,$38,$20,$3d,$30,$3d,$30,$3d,$20,$31
  426B: db $30,$31,$30,$31,$20,$34,$30,$34,$30,$34,$20,$38,$30,$38,$30,$38
  427B: db $20,$38,$30,$38,$30,$38,$20,$ec,$00,$02,$52,$42,$38,$30,$38,$30
  428B: db $38,$20,$38,$30,$38,$30,$38,$20,$e9,$f1,$86,$f7,$18,$10,$e7,$04
  429B: db $00,$06,$25,$90,$2f,$30,$2f,$30,$2d,$30,$2f,$30,$31,$30,$2a,$90
  42AB: db $2c,$30,$2a,$60,$29,$60,$25,$90,$2f,$30,$2f,$30,$2d,$30,$2f,$30
  42BB: db $31,$30,$36,$90,$38,$30,$36,$60,$35,$60,$25,$90,$2f,$30,$2f,$30
  42CB: db $2d,$30,$2f,$30,$31,$30,$2a,$90,$2c,$30,$2a,$60,$29,$60,$25,$90
  42DB: db $2f,$30,$2f,$30,$2d,$30,$2f,$30,$31,$30,$36,$90,$38,$30,$36,$60
  42EB: db $35,$5a,$f1,$86,$e7,$00,$25,$90,$2f,$30,$2f,$30,$2d,$30,$2f,$30
  42FB: db $31,$30,$2a,$90,$2c,$30,$2a,$60,$29,$60,$f7,$18,$10,$e7,$04,$00
  430B: db $06,$25,$90,$2f,$30,$2f,$30,$2d,$30,$2f,$30,$31,$30,$36,$90,$38
  431B: db $30,$36,$60,$25,$0c,$27,$0c,$28,$0c,$2a,$0c,$2c,$0c,$2d,$0c,$2f
  432B: db $0c,$31,$0c,$3d,$0c,$3d,$0c,$3d,$0c,$3d,$0c,$3d,$0c,$3d,$0c,$3d
  433B: db $24,$40,$24,$3d,$18,$3d,$0c,$3d,$0c,$3d,$0c,$3d,$0c,$3d,$0c,$3d
  434B: db $0c,$3d,$24,$40,$24,$3d,$18,$3d,$0c,$3d,$0c,$3d,$0c,$3d,$0c,$3d
  435B: db $0c,$3d,$0c,$3d,$24,$40,$24,$3d,$18,$3c,$24,$3d,$1e,$f1,$86,$e7
  436B: db $00,$3f,$60,$31,$0c,$33,$0c,$34,$0c,$36,$0c,$38,$0c,$39,$0c,$3b
  437B: db $0c,$3d,$0c,$f7,$18,$10,$e7,$04,$00,$06,$3d,$0c,$3d,$0c,$3d,$0c
  438B: db $3d,$0c,$3d,$0c,$3d,$0c,$3d,$24,$40,$24,$3d,$18,$3d,$0c,$3d,$0c
  439B: db $3d,$0c,$3d,$0c,$3d,$0c,$3d,$0c,$3d,$24,$40,$24,$3d,$18,$3d,$0c
  43AB: db $3d,$0c,$3d,$0c,$3d,$0c,$3d,$0c,$3d,$0c,$3d,$24,$40,$24,$3d,$18
  43BB: db $3c,$24,$3d,$24,$3f,$90,$00,$2a,$00,$05,$f1,$87,$f7,$18,$14,$e8
  43CB: db $d9,$41,$28,$0d,$28,$0d,$28,$09,$00,$08,$f1,$86,$f7,$18,$10,$e8
  43DB: db $52,$42,$38,$30,$38,$30,$38,$20,$38,$30,$38,$30,$38,$18,$00,$05
  43EB: db $f1,$87,$f7,$18,$14,$e8,$d9,$41,$28,$0d,$28,$0d,$28,$0e,$e8,$d9
  43FB: db $41,$28,$0d,$28,$0d,$28,$09,$00,$08,$f1,$86,$f7,$18,$10,$e8,$52
  440B: db $42,$38,$30,$38,$30,$38,$20,$38,$30,$38,$30,$38,$18,$00,$06,$25
  441B: db $90,$2f,$30,$2f,$30,$2d,$30,$2f,$30,$31,$30,$2a,$90,$2c,$30,$2a
  442B: db $60,$29,$60,$25,$90,$2f,$30,$2f,$30,$2d,$30,$2f,$30,$31,$30,$36
  443B: db $90,$38,$30,$36,$60,$35,$5a,$f1,$86,$e7,$00,$25,$90,$2f,$30,$2f
  444B: db $30,$2d,$30,$2f,$30,$31,$30,$2a,$90,$2c,$30,$2a,$60,$29,$60,$f7
  445B: db $18,$10,$e7,$04,$00,$06,$25,$90,$2f,$30,$2f,$30,$2d,$30,$2f,$30
  446B: db $31,$30,$36,$90,$38,$30,$36,$60,$35,$60,$36,$c0,$f4,$36,$c0,$36
  447B: db $c0,$36,$ba,$ee,$ea,$94,$42,$f1,$87,$00,$c0,$ec,$00,$04,$84,$44
  448B: db $31,$24,$31,$24,$31,$18,$00,$60,$00,$c0,$ec,$00,$02,$8b,$44,$00
  449B: db $c0,$ec,$00,$04,$9a,$44,$31,$24,$31,$24,$31,$18,$00,$60,$00,$c0
  44AB: db $ec,$00,$05,$a1,$44,$31,$24,$31,$24,$31,$18,$00,$c0,$f1,$86,$25
  44BB: db $0c,$27,$0c,$28,$0c,$2a,$0c,$2c,$0c,$2d,$0c,$2f,$0c,$31,$0c,$38
  44CB: db $0c,$38,$0c,$38,$0c,$38,$0c,$38,$0c,$38,$0c,$38,$24,$3d,$24,$38
  44DB: db $18,$38,$0c,$38,$0c,$38,$0c,$38,$0c,$38,$0c,$38,$0c,$38,$24,$3d
  44EB: db $24,$38,$18,$38,$0c,$38,$0c,$38,$0c,$38,$0c,$38,$0c,$38,$0c,$38
  44FB: db $24,$3d,$24,$38,$18,$38,$24,$38,$24,$3c,$90,$00,$30,$ec,$00,$02
  450B: db $ca,$44,$f1,$87,$e8,$45,$45,$f1,$86,$e8,$c4,$45,$f1,$87,$e8,$45
  451B: db $45,$ec,$00,$02,$19,$45,$f1,$86,$e8,$c4,$45,$00,$c0,$ec,$00,$04
  452B: db $26,$45,$f1,$87,$31,$24,$31,$24,$31,$18,$00,$60,$00,$c0,$ec,$00
  453B: db $07,$2f,$45,$00,$c0,$00,$c0,$ea,$82,$44,$25,$0d,$25,$0d,$25,$0e
  454B: db $25,$0d,$25,$0d,$25,$0e,$25,$0d,$25,$0d,$25,$0e,$25,$0d,$25,$0d
  455B: db $25,$0e,$25,$0d,$25,$0d,$25,$0e,$25,$0d,$24,$0d,$24,$0e,$24,$0d
  456B: db $24,$0d,$24,$0e,$24,$0d,$24,$0d,$24,$0e,$25,$0d,$25,$0d,$25,$0e
  457B: db $25,$0d,$25,$0d,$25,$0e,$25,$0d,$25,$0d,$25,$0e,$25,$0d,$25,$0d
  458B: db $25,$0e,$25,$0d,$25,$0d,$25,$0e,$25,$0d,$25,$0d,$25,$0e,$25,$0d
  459B: db $25,$0d,$25,$0e,$25,$0d,$25,$0d,$25,$0e,$24,$0d,$24,$0d,$24,$0e
  45AB: db $24,$0d,$24,$0d,$24,$0e,$24,$0d,$24,$0d,$25,$0e,$25,$0d,$25,$0d
  45BB: db $25,$0e,$25,$0d,$25,$0d,$25,$0e,$e9,$2c,$30,$2c,$30,$2c,$20,$31
  45CB: db $30,$31,$30,$31,$20,$34,$30,$34,$30,$34,$20,$38,$30,$38,$30,$38
  45DB: db $20,$2c,$30,$2c,$30,$2c,$20,$31,$30,$31,$30,$31,$20,$33,$30,$33
  45EB: db $30,$33,$20,$33,$30,$33,$30,$33,$20,$ec,$00,$02,$c4,$45,$33,$30
  45FB: db $33,$30,$33,$20,$33,$30,$33,$30,$33,$20,$33,$30,$33,$30,$33,$20
  460B: db $33,$30,$33,$30,$33,$20,$e9,$f1,$87,$00,$c0,$ec,$00,$04,$14,$46
  461B: db $2d,$24,$2d,$24,$2d,$18,$00,$60,$00,$c0,$ec,$00,$02,$1b,$46,$00
  462B: db $c0,$ec,$00,$04,$2a,$46,$2d,$24,$2d,$24,$2d,$18,$00,$60,$00,$c0
  463B: db $ec,$00,$05,$31,$46,$2d,$24,$2d,$24,$2d,$18,$00,$c0,$f1,$86,$19
  464B: db $0c,$1b,$0c,$1c,$0c,$1e,$0c,$20,$0c,$21,$0c,$23,$0c,$25,$0c,$34
  465B: db $0c,$34,$0c,$34,$0c,$34,$0c,$34,$0c,$34,$0c,$34,$24,$38,$24,$34
  466B: db $18,$34,$0c,$34,$0c,$34,$0c,$34,$0c,$34,$0c,$34,$0c,$34,$24,$38
  467B: db $24,$34,$18,$34,$0c,$34,$0c,$34,$0c,$34,$0c,$34,$0c,$34,$0c,$34
  468B: db $24,$38,$24,$34,$18,$33,$24,$33,$24,$36,$90,$00,$30,$ec,$00,$02
  469B: db $5a,$46,$f1,$87,$e8,$d5,$46,$f1,$86,$e8,$54,$47,$f1,$87,$e8,$d5
  46AB: db $46,$ec,$00,$02,$a9,$46,$f1,$86,$e8,$54,$47,$00,$c0,$ec,$00,$04
  46BB: db $b6,$46,$f1,$87,$2d,$24,$2d,$24,$2d,$18,$00,$60,$00,$c0,$ec,$00
  46CB: db $07,$bf,$46,$00,$c0,$00,$c0,$ea,$12,$46,$20,$0d,$20,$0d,$20,$0e
  46DB: db $20,$0d,$20,$0d,$20,$0e,$20,$0d,$20,$0d,$21,$0e,$21,$0d,$21,$0d
  46EB: db $21,$0e,$21,$0d,$21,$0d,$21,$0e,$21,$0d,$20,$0d,$20,$0e,$20,$0d
  46FB: db $20,$0d,$20,$0e,$20,$0d,$20,$0d,$20,$0e,$20,$0d,$20,$0d,$20,$0e
  470B: db $20,$0d,$20,$0d,$20,$0e,$20,$0d,$20,$0d,$20,$0e,$20,$0d,$20,$0d
  471B: db $20,$0e,$20,$0d,$20,$0d,$20,$0e,$20,$0d,$21,$0d,$21,$0e,$21,$0d
  472B: db $21,$0d,$21,$0e,$21,$0d,$21,$0d,$21,$0e,$20,$0d,$20,$0d,$20,$0e
  473B: db $20,$0d,$20,$0d,$20,$0e,$20,$0d,$20,$0d,$20,$0e,$20,$0d,$20,$0d
  474B: db $20,$0e,$20,$0d,$20,$0d,$20,$0e,$e9,$28,$30,$28,$30,$28,$20,$2c
  475B: db $30,$2c,$30,$2c,$20,$31,$30,$31,$30,$31,$20,$34,$30,$34,$30,$34
  476B: db $20,$28,$30,$28,$30,$28,$20,$2c,$30,$2c,$30,$2c,$20,$31,$30,$31
  477B: db $30,$31,$20,$30,$30,$30,$30,$30,$20,$ec,$00,$02,$54,$47,$31,$30
  478B: db $31,$30,$31,$20,$30,$30,$30,$30,$30,$20,$31,$30,$31,$30,$31,$20
  479B: db $30,$30,$30,$30,$30,$20,$e9,$f1,$87,$00,$c0,$ec,$00,$04,$a4,$47
  47AB: db $2a,$24,$2a,$24,$2a,$18,$00,$60,$00,$c0,$ec,$00,$02,$ab,$47,$00
  47BB: db $c0,$ec,$00,$04,$ba,$47,$2a,$24,$2a,$24,$2a,$18,$00,$60,$00,$c0
  47CB: db $ec,$00,$02,$c1,$47,$f1,$86,$36,$c0,$f4,$36,$c0,$ee,$f1,$87,$2a
  47DB: db $24,$2a,$24,$2a,$18,$00,$60,$00,$c0,$ec,$00,$03,$da,$47,$f1,$86
  47EB: db $31,$0c,$31,$0c,$31,$0c,$31,$0c,$31,$0c,$31,$0c,$31,$24,$34,$24
  47FB: db $31,$18,$31,$0c,$31,$0c,$31,$0c,$31,$0c,$31,$0c,$31,$0c,$31,$24
  480B: db $34,$24,$31,$18,$31,$0c,$31,$0c,$31,$0c,$31,$0c,$31,$0c,$31,$0c
  481B: db $31,$24,$34,$24,$31,$18,$30,$24,$31,$24,$33,$90,$00,$30,$ec,$00
  482B: db $02,$eb,$47,$00,$78,$ec,$00,$07,$2e,$48,$e8,$7a,$48,$00,$78,$ec
  483B: db $00,$0e,$38,$48,$e8,$7a,$48,$00,$c0,$ec,$00,$04,$42,$48,$f1,$87
  484B: db $2a,$24,$2a,$24,$2a,$18,$00,$60,$00,$c0,$ec,$00,$02,$4b,$48,$f1
  485B: db $86,$36,$c0,$f4,$36,$c0,$ee,$f1,$87,$2a,$24,$2a,$24,$2a,$18,$00
  486B: db $60,$00,$c0,$ec,$00,$04,$64,$48,$00,$c0,$00,$c0,$ea,$a2,$47,$25
  487B: db $30,$25,$30,$25,$20,$28,$30,$28,$30,$28,$20,$2c,$30,$2c,$30,$2c
  488B: db $20,$31,$30,$31,$30,$31,$20,$25,$30,$25,$30,$25,$20,$28,$30,$28
  489B: db $30,$28,$20,$2c,$30,$2c,$30,$2c,$20,$2c,$30,$2c,$30,$2c,$20,$ec
  48AB: db $00,$02,$7a,$48,$2c,$30,$2c,$30,$2c,$20,$2c,$30,$2c,$30,$2c,$20
  48BB: db $2c,$30,$2c,$30,$2c,$20,$2c,$30,$2c,$30,$2c,$20,$e9,$f1,$88,$21
  48CB: db $0c,$20,$0c,$21,$0c,$23,$0c,$25,$0c,$23,$0c,$21,$0c,$20,$0c,$21
  48DB: db $0c,$20,$0c,$21,$0c,$23,$0c,$25,$0c,$23,$0c,$21,$0c,$20,$0c,$ec
  48EB: db $00,$18,$ca,$48,$f1,$89,$19,$48,$19,$24,$19,$24,$19,$18,$17,$18
  48FB: db $17,$30,$17,$24,$17,$24,$17,$18,$15,$30,$15,$18,$15,$24,$15,$24
  490B: db $15,$18,$14,$18,$14,$10,$14,$10,$14,$10,$14,$90,$00,$30,$ec,$00
  491B: db $02,$f1,$48,$e8,$59,$49,$e8,$8a,$49,$e8,$59,$49,$ec,$00,$02,$24
  492B: db $49,$e8,$8a,$49,$f1,$88,$21,$0c,$20,$0c,$21,$0c,$23,$0c,$25,$0c
  493B: db $23,$0c,$21,$0c,$20,$0c,$21,$0c,$20,$0c,$21,$0c,$23,$0c,$25,$0c
  494B: db $23,$0c,$21,$0c,$20,$0c,$ec,$00,$14,$31,$49,$ea,$c8,$48,$19,$28
  495B: db $19,$28,$19,$1a,$19,$28,$19,$28,$19,$1b,$19,$28,$19,$28,$19,$1b
  496B: db $19,$28,$19,$28,$19,$1a,$19,$28,$19,$28,$19,$1b,$19,$28,$19,$28
  497B: db $19,$1b,$19,$28,$19,$28,$19,$1a,$19,$28,$19,$28,$19,$0e,$e9,$19
  498B: db $30,$19,$30,$19,$20,$19,$30,$19,$30,$19,$20,$17,$30,$17,$30,$17
  499B: db $20,$17,$30,$17,$30,$17,$20,$15,$30,$15,$30,$15,$20,$15,$30,$15
  49AB: db $30,$15,$20,$14,$30,$14,$30,$14,$20,$14,$30,$14,$30,$14,$20,$ec
  49BB: db $00,$02,$8a,$49,$14,$30,$14,$30,$14,$20,$14,$30,$14,$30,$14,$20
  49CB: db $14,$30,$14,$30,$14,$20,$14,$30,$14,$30,$14,$20,$e9,$f1,$89,$12
  49DB: db $c0,$10,$c0,$0e,$c0,$0d,$c0,$ec,$00,$06,$da,$49,$0d,$48,$0d,$24
  49EB: db $0d,$24,$0d,$18,$17,$18,$17,$30,$17,$24,$17,$24,$17,$18,$00,$30
  49FB: db $00,$c0,$f1,$86,$00,$60,$25,$0c,$27,$0c,$28,$0c,$2a,$0c,$2c,$0c
  4A0B: db $2d,$0c,$2f,$0c,$31,$0c,$f1,$89,$0d,$48,$0d,$24,$0d,$24,$0d,$18
  4A1B: db $17,$18,$17,$30,$17,$24,$17,$24,$17,$18,$00,$30,$00,$c0,$00,$c0
  4A2B: db $00,$78,$ec,$00,$07,$2b,$4a,$0d,$30,$0d,$30,$0d,$20,$0d,$30,$0d
  4A3B: db $30,$0d,$20,$0b,$30,$0b,$30,$0b,$20,$0b,$30,$0b,$30,$0b,$20,$09
  4A4B: db $30,$09,$30,$09,$20,$09,$30,$09,$30,$09,$20,$08,$30,$08,$30,$08
  4A5B: db $20,$08,$30,$08,$30,$08,$20,$ec,$00,$02,$32,$4a,$08,$30,$08,$30
  4A6B: db $08,$20,$08,$30,$08,$30,$08,$20,$08,$30,$08,$30,$08,$20,$08,$30
  4A7B: db $08,$30,$08,$20,$00,$78,$ec,$00,$0e,$7f,$4a,$25,$30,$25,$30,$25
  4A8B: db $20,$25,$30,$25,$30,$25,$20,$23,$30,$23,$30,$23,$20,$23,$30,$23
  4A9B: db $30,$23,$20,$21,$30,$21,$30,$21,$20,$21,$30,$21,$30,$21,$20,$20
  4AAB: db $30,$20,$30,$20,$20,$20,$30,$20,$30,$20,$20,$ec,$00,$02,$86,$4a
  4ABB: db $20,$30,$20,$30,$20,$20,$20,$30,$20,$30,$20,$20,$20,$30,$20,$30
  4ACB: db $20,$20,$20,$30,$20,$30,$20,$20,$1e,$c0,$1c,$c0,$1a,$c0,$19,$c0
  4ADB: db $ec,$00,$05,$d3,$4a,$ea,$d8,$49,$f5,$80,$c0,$ec,$00,$04,$e4,$4a
  4AEB: db $87,$30,$80,$90,$ec,$00,$03,$eb,$4a,$87,$30,$80,$30,$87,$30,$80
  4AFB: db $30,$87,$30,$80,$90,$87,$30,$80,$30,$8c,$0c,$8c,$0c,$8c,$0c,$8c
  4B0B: db $0c,$8c,$0c,$8c,$0c,$8c,$0c,$8c,$0c,$87,$30,$80,$90,$87,$18,$84
  4B1B: db $18,$80,$30,$87,$30,$80,$18,$87,$18,$87,$30,$80,$90,$87,$18,$80
  4B2B: db $78,$87,$18,$80,$18,$87,$18,$80,$48,$87,$18,$80,$48,$87,$18,$80
  4B3B: db $90,$87,$18,$87,$30,$80,$90,$87,$30,$80,$90,$87,$30,$80,$60,$87
  4B4B: db $18,$80,$18,$87,$30,$80,$30,$87,$30,$80,$24,$84,$0c,$87,$30,$80
  4B5B: db $90,$ec,$00,$04,$58,$4b,$84,$18,$80,$30,$84,$24,$84,$24,$84,$18
  4B6B: db $84,$18,$80,$30,$84,$24,$84,$24,$84,$18,$84,$30,$80,$18,$84,$24
  4B7B: db $84,$24,$84,$18,$84,$18,$80,$10,$84,$10,$80,$10,$84,$30,$80,$90
  4B8B: db $ec,$00,$02,$61,$4b,$8c,$28,$8c,$28,$8c,$06,$8c,$07,$8c,$06,$8c
  4B9B: db $07,$8c,$28,$8c,$28,$8c,$06,$8c,$07,$8c,$07,$8c,$07,$8c,$28,$8c
  4BAB: db $28,$8c,$06,$8c,$07,$8c,$07,$8c,$07,$8c,$28,$8c,$28,$8c,$06,$8c
  4BBB: db $07,$8c,$06,$8c,$07,$84,$28,$84,$28,$84,$06,$8c,$07,$8c,$07,$8c
  4BCB: db $07,$84,$28,$84,$28,$84,$06,$8c,$07,$8c,$07,$8c,$07,$84,$28,$84
  4BDB: db $28,$84,$06,$8c,$07,$8c,$06,$8c,$07,$84,$28,$84,$14,$8d,$0a,$80
  4BEB: db $0a,$84,$0e,$8d,$10,$84,$10,$84,$10,$84,$10,$84,$10,$84,$10,$84
  4BFB: db $10,$84,$10,$87,$10,$84,$10,$84,$10,$84,$10,$80,$40,$87,$10,$84
  4C0B: db $10,$84,$10,$84,$10,$84,$10,$84,$10,$84,$10,$84,$10,$87,$10,$84
  4C1B: db $10,$84,$10,$84,$10,$80,$40,$ec,$00,$03,$08,$4c,$8d,$10,$84,$10
  4C2B: db $84,$10,$84,$10,$84,$10,$84,$10,$84,$10,$84,$10,$87,$10,$84,$10
  4C3B: db $84,$10,$84,$10,$80,$40,$87,$10,$84,$10,$84,$10,$84,$10,$84,$10
  4C4B: db $84,$10,$84,$10,$84,$10,$87,$10,$84,$10,$84,$10,$84,$10,$80,$40
  4C5B: db $87,$10,$84,$10,$84,$10,$84,$10,$84,$10,$84,$10,$84,$10,$84,$10
  4C6B: db $87,$10,$84,$10,$84,$10,$84,$10,$80,$40,$87,$10,$84,$10,$84,$10
  4C7B: db $87,$10,$84,$10,$84,$10,$87,$10,$84,$10,$87,$10,$84,$10,$84,$10
  4C8B: db $87,$10,$80,$40,$ec,$00,$03,$75,$4c,$86,$28,$86,$28,$86,$1a,$86
  4C9B: db $28,$86,$28,$86,$1b,$86,$28,$86,$28,$86,$1b,$86,$28,$86,$28,$87
  4CAB: db $1a,$87,$28,$86,$28,$86,$1b,$86,$28,$86,$28,$86,$1b,$86,$28,$86
  4CBB: db $28,$86,$1a,$86,$28,$86,$1e,$87,$0a,$86,$0e,$ec,$00,$02,$94,$4c
  4CCB: db $8d,$10,$84,$10,$84,$10,$84,$10,$84,$10,$84,$10,$84,$10,$84,$10
  4CDB: db $87,$10,$84,$10,$84,$10,$84,$10,$80,$40,$87,$10,$84,$10,$84,$10
  4CEB: db $84,$10,$84,$10,$84,$10,$84,$10,$84,$10,$87,$10,$84,$10,$84,$10
  4CFB: db $84,$10,$80,$40,$ec,$00,$03,$e5,$4c,$8d,$10,$84,$10,$84,$10,$84
  4D0B: db $10,$84,$10,$84,$10,$84,$10,$84,$10,$87,$10,$84,$10,$84,$10,$84
  4D1B: db $10,$80,$40,$87,$10,$84,$10,$84,$10,$84,$10,$84,$10,$84,$10,$84
  4D2B: db $10,$84,$10,$87,$10,$84,$10,$84,$10,$84,$10,$80,$40,$87,$10,$84
  4D3B: db $10,$84,$10,$84,$10,$84,$10,$84,$10,$84,$10,$84,$10,$87,$10,$84
  4D4B: db $10,$84,$10,$84,$10,$80,$40,$87,$10,$84,$10,$84,$10,$87,$10,$84
  4D5B: db $10,$84,$10,$87,$10,$84,$10,$87,$10,$84,$10,$84,$10,$87,$10,$80
  4D6B: db $40,$ec,$00,$03,$52,$4d,$8b,$30,$80,$90,$80,$c0,$ec,$00,$02,$71
  4D7B: db $4d,$8b,$30,$80,$90,$87,$30,$80,$90,$8b,$30,$80,$90,$ec,$00,$03
  4D8B: db $84,$4d,$87,$30,$80,$90,$ec,$00,$0b,$8d,$4d,$ea,$e3,$4a,$fc,$20
  4D9B: db $13,$08,$0c,$52,$4f,$12,$14,$01,$21,$11,$61,$0c,$0a,$0a,$02,$01
  4DAB: db $01,$01,$01,$2a,$5a,$3a,$3a,$fa,$24,$26,$3b,$0c,$9c,$9c,$db,$d9
  4DBB: db $31,$64,$0c,$01,$04,$04,$09,$03,$03,$03,$01,$00,$17,$06,$02,$a5
  4DCB: db $f8,$21,$23,$21,$10,$10,$13,$1a,$01,$73,$01,$01,$01,$0f,$1f,$1f
  4DDB: db $01,$00,$00,$00,$00,$33,$05,$03,$00,$08,$80,$81,$01,$a0,$51,$fd
  4DEB: db $00,$00,$00,$80,$82,$01,$2d,$51,$fd,$00,$00,$00,$80,$83,$01,$08
  4DFB: db $50,$fd,$00,$00,$00,$80,$84,$01,$1b,$52,$fd,$00,$00,$00,$80,$85
  4E0B: db $01,$e4,$4e,$fd,$00,$00,$00,$80,$86,$01,$2d,$4e,$fd,$00,$00,$00
  4E1B: db $84,$80,$01,$6f,$52,$09,$00,$00,$00,$84,$87,$01,$a5,$52,$09,$00
  4E2B: db $00,$00,$f1,$6c,$00,$c0,$00,$c0,$00,$c0,$00,$c0,$3a,$c0,$f4,$3a
  4E3B: db $60,$ee,$38,$60,$35,$c0,$f4,$35,$c0,$ee,$33,$c0,$35,$60,$30,$60
  4E4B: db $30,$c0,$2e,$c0,$3a,$c0,$f4,$3a,$60,$ee,$38,$60,$35,$c0,$f4,$35
  4E5B: db $c0,$ee,$33,$c0,$38,$60,$3c,$60,$3c,$c0,$3a,$c0,$22,$0c,$24,$0c
  4E6B: db $25,$0c,$29,$0c,$22,$0c,$24,$0c,$25,$0c,$29,$0c,$22,$0c,$24,$0c
  4E7B: db $25,$0c,$29,$0c,$22,$0c,$24,$0c,$25,$0c,$29,$0c,$ec,$00,$0f,$67
  4E8B: db $4e,$00,$c0,$ec,$00,$12,$8c,$4e,$3a,$c0,$f4,$3a,$60,$ee,$3c,$60
  4E9B: db $3a,$c0,$f4,$3a,$c0,$ee,$3c,$c0,$38,$60,$3c,$60,$3a,$c0,$f4,$3a
  4EAB: db $c0,$ee,$3a,$c0,$f4,$3a,$60,$ee,$3c,$60,$3d,$c0,$f4,$3d,$c0,$ee
  4EBB: db $3c,$c0,$38,$60,$3c,$60,$3a,$c0,$f4,$3a,$c0,$ee,$3a,$c0,$f4,$3a
  4ECB: db $60,$ee,$3c,$60,$3d,$c0,$f4,$3d,$c0,$ee,$3c,$c0,$38,$60,$3c,$60
  4EDB: db $3a,$c0,$f4,$3a,$c0,$ee,$ea,$2d,$4e,$f1,$6c,$00,$c0,$00,$c0,$00
  4EEB: db $c0,$00,$c0,$35,$c0,$f4,$35,$60,$ee,$33,$60,$31,$c0,$f4,$31,$c0
  4EFB: db $ee,$30,$c0,$30,$60,$2c,$60,$29,$c0,$29,$c0,$35,$c0,$f4,$35,$60
  4F0B: db $ee,$33,$60,$31,$c0,$f4,$31,$c0,$ee,$30,$c0,$33,$60,$38,$60,$35
  4F1B: db $c0,$35,$c0,$3c,$06,$3d,$06,$3c,$06,$3d,$06,$3c,$06,$3d,$06,$3c
  4F2B: db $06,$3d,$06,$3c,$06,$3d,$06,$3c,$06,$3d,$06,$3c,$06,$3d,$06,$3c
  4F3B: db $06,$3d,$06,$3c,$06,$3d,$06,$3c,$06,$3d,$06,$3c,$06,$3d,$06,$3c
  4F4B: db $06,$3d,$06,$00,$30,$3c,$06,$3d,$06,$3c,$06,$3d,$06,$3c,$06,$3d
  4F5B: db $06,$3c,$06,$3d,$06,$3c,$06,$3d,$06,$3c,$06,$3d,$06,$3c,$06,$3d
  4F6B: db $06,$3c,$06,$3d,$06,$3c,$06,$3d,$06,$3c,$06,$3d,$06,$3c,$06,$3d
  4F7B: db $06,$3c,$06,$3d,$06,$3c,$06,$3d,$06,$3c,$06,$3d,$06,$3c,$06,$3d
  4F8B: db $06,$3c,$06,$3d,$06,$00,$c0,$ec,$00,$06,$50,$4f,$2c,$0c,$2e,$0c
  4F9B: db $2e,$0c,$00,$0c,$00,$30,$38,$0c,$3a,$0c,$3a,$0c,$00,$0c,$00,$30
  4FAB: db $ec,$00,$02,$97,$4f,$00,$c0,$ec,$00,$12,$b0,$4f,$35,$c0,$f4,$35
  4FBB: db $60,$ee,$38,$60,$3a,$c0,$f4,$3a,$c0,$ee,$38,$c0,$33,$60,$38,$60
  4FCB: db $35,$c0,$f4,$35,$c0,$ee,$35,$c0,$f4,$35,$60,$ee,$38,$60,$3a,$c0
  4FDB: db $f4,$16,$c0,$ee,$38,$c0,$33,$60,$38,$60,$35,$c0,$f4,$35,$c0,$ee
  4FEB: db $35,$c0,$f4,$35,$60,$ee,$38,$60,$3a,$c0,$f4,$16,$c0,$ee,$38,$c0
  4FFB: db $33,$60,$38,$60,$35,$c0,$f4,$35,$c0,$ee,$ea,$e4,$4e,$f1,$6c,$00
  500B: db $c0,$00,$c0,$00,$c0,$00,$c0,$31,$c0,$f4,$31,$60,$ee,$30,$60,$2e
  501B: db $c0,$f4,$2e,$c0,$ee,$2c,$c0,$2c,$60,$27,$60,$25,$c0,$25,$c0,$31
  502B: db $c0,$f4,$31,$60,$ee,$30,$60,$2e,$c0,$f4,$2e,$c0,$ee,$2c,$c0,$30
  503B: db $60,$33,$60,$31,$c0,$31,$c0,$00,$90,$00,$24,$35,$0c,$34,$96,$00
  504B: db $12,$2e,$06,$00,$06,$2e,$06,$00,$06,$35,$18,$00,$90,$00,$0c,$35
  505B: db $0c,$34,$96,$00,$12,$2e,$06,$00,$06,$2e,$06,$00,$06,$38,$18,$00
  506B: db $90,$00,$0c,$35,$0c,$34,$96,$00,$12,$2e,$06,$00,$06,$2e,$06,$00
  507B: db $06,$35,$18,$00,$90,$00,$0c,$35,$0c,$34,$96,$00,$12,$2e,$06,$00
  508B: db $06,$2e,$06,$00,$06,$38,$18,$00,$90,$00,$0c,$35,$0c,$34,$96,$00
  509B: db $12,$2e,$06,$00,$06,$2e,$06,$00,$06,$35,$18,$00,$90,$00,$0c,$35
  50AB: db $0c,$34,$96,$00,$12,$2e,$06,$00,$06,$2e,$06,$00,$06,$38,$18,$00
  50BB: db $a8,$29,$0c,$29,$0c,$29,$0c,$00,$0c,$00,$30,$35,$0c,$35,$0c,$35
  50CB: db $0c,$00,$0c,$00,$30,$ec,$00,$02,$bc,$50,$00,$c0,$ec,$00,$12,$d5
  50DB: db $50,$31,$c0,$f4,$31,$60,$ee,$33,$60,$36,$c0,$f4,$36,$c0,$ee,$33
  50EB: db $c0,$30,$60,$33,$60,$31,$c0,$f4,$31,$c0,$ee,$31,$c0,$f4,$31,$60
  50FB: db $ee,$33,$60,$36,$c0,$f4,$36,$c0,$ee,$33,$c0,$30,$60,$33,$60,$31
  510B: db $c0,$f4,$31,$c0,$ee,$31,$c0,$f4,$31,$60,$ee,$33,$60,$36,$c0,$f4
  511B: db $36,$c0,$ee,$33,$c0,$30,$60,$33,$60,$31,$c0,$f4,$31,$c0,$ee,$ea
  512B: db $08,$50,$f1,$6b,$00,$c0,$00,$c0,$00,$c0,$00,$c0,$00,$0c,$29,$24
  513B: db $27,$18,$29,$18,$27,$24,$29,$24,$27,$18,$00,$0c,$29,$24,$27,$18
  514B: db $29,$18,$27,$24,$29,$24,$29,$18,$ec,$00,$08,$37,$51,$00,$c0,$ec
  515B: db $00,$0d,$58,$51,$27,$0c,$27,$0c,$27,$0c,$00,$0c,$00,$30,$33,$0c
  516B: db $33,$0c,$33,$0c,$00,$0c,$00,$30,$ec,$00,$02,$5f,$51,$00,$c0,$00
  517B: db $c0,$00,$0c,$29,$24,$27,$18,$29,$18,$27,$24,$29,$24,$27,$18,$00
  518B: db $0c,$29,$24,$27,$18,$29,$18,$27,$24,$29,$24,$29,$18,$ec,$00,$14
  519B: db $7c,$51,$ea,$2d,$51,$f1,$6b,$00,$c0,$00,$c0,$00,$c0,$00,$c0,$00
  51AB: db $0c,$25,$24,$24,$18,$25,$18,$24,$24,$25,$24,$24,$18,$00,$0c,$25
  51BB: db $24,$24,$18,$25,$18,$24,$24,$25,$24,$25,$18,$ec,$00,$08,$aa,$51
  51CB: db $00,$c0,$ec,$00,$11,$cb,$51,$00,$0c,$25,$24,$24,$18,$25,$18,$24
  51DB: db $24,$25,$24,$24,$18,$00,$0c,$25,$24,$24,$18,$25,$18,$24,$24,$25
  51EB: db $24,$25,$18,$ec,$00,$08,$d2,$51,$3a,$0c,$3c,$0c,$3d,$0c,$41,$0c
  51FB: db $3a,$0c,$3c,$0c,$3d,$0c,$41,$0c,$3a,$0c,$3c,$0c,$3d,$0c,$41,$0c
  520B: db $3a,$0c,$3c,$0c,$3d,$0c,$41,$0c,$ec,$00,$18,$f3,$51,$ea,$a0,$51
  521B: db $f1,$6a,$00,$c0,$00,$c0,$00,$c0,$00,$c0,$16,$c0,$f4,$16,$c0,$ee
  522B: db $12,$c0,$f4,$12,$c0,$ee,$14,$c0,$f4,$14,$c0,$ee,$16,$c0,$f4,$16
  523B: db $c0,$ee,$ec,$00,$02,$25,$52,$16,$c0,$f4,$16,$c0,$ee,$ec,$00,$08
  524B: db $42,$52,$16,$c0,$16,$c0,$f4,$16,$c0,$ee,$12,$c0,$f4,$12,$c0,$ee
  525B: db $14,$c0,$f4,$14,$c0,$ee,$16,$c0,$f4,$16,$c0,$ee,$ec,$00,$05,$4f
  526B: db $52,$ea,$1b,$52,$f5,$e8,$8a,$52,$ec,$00,$35,$70,$52,$80,$c0,$ec
  527B: db $00,$08,$78,$52,$e8,$8a,$52,$ec,$00,$10,$7f,$52,$ea,$6f,$52,$8f
  528B: db $30,$8f,$0c,$80,$0c,$8f,$0c,$80,$0c,$8f,$0c,$80,$0c,$8f,$0c,$85
  529B: db $0c,$85,$0c,$80,$0c,$8f,$0c,$80,$0c,$e9,$f5,$e8,$c0,$52,$ec,$00
  52AB: db $35,$a6,$52,$80,$c0,$ec,$00,$08,$ae,$52,$e8,$c0,$52,$ec,$00,$10
  52BB: db $b5,$52,$ea,$a5,$52,$87,$0c,$8b,$0c,$8c,$0c,$8c,$0c,$84,$0c,$80
  52CB: db $24,$87,$0c,$8b,$0c,$8b,$0c,$87,$0c,$87,$0c,$80,$24,$e9,$fc,$1e
  52DB: db $1a,$18,$1a,$14,$18,$18,$16,$32,$31,$61,$01,$04,$06,$04,$06,$02
  52EB: db $06,$04,$08,$12,$16,$12,$16,$fa,$24,$14,$24,$0d,$50,$18,$18,$96
  52FB: db $32,$21,$62,$01,$02,$02,$02,$04,$01,$01,$01,$00,$12,$12,$12,$14
  530B: db $d2,$12,$2b,$15,$0f,$1f,$1f,$1f,$1f,$00,$08,$00,$01,$1f,$0c,$0e
  531B: db $0b,$00,$0c,$0a,$09,$0a,$8b,$38,$1c,$08,$80,$81,$01,$6d,$53,$fd
  532B: db $00,$00,$00,$80,$82,$01,$7c,$53,$fd,$00,$00,$00,$80,$83,$01,$8b
  533B: db $53,$fd,$00,$00,$00,$80,$84,$01,$a4,$53,$fd,$00,$00,$00,$80,$85
  534B: db $01,$b1,$53,$fd,$00,$00,$00,$80,$86,$01,$be,$53,$fd,$00,$00,$00
  535B: db $84,$80,$01,$d7,$53,$00,$00,$00,$00,$84,$87,$01,$ef,$53,$00,$00
  536B: db $00,$00,$f1,$92,$f7,$10,$26,$f7,$18,$26,$e7,$04,$00,$20,$ea,$8d
  537B: db $53,$f1,$92,$f7,$10,$22,$f7,$18,$22,$e7,$04,$00,$10,$ea,$8d,$53
  538B: db $f1,$92,$41,$10,$46,$10,$45,$10,$3f,$10,$44,$10,$43,$10,$3d,$10
  539B: db $42,$10,$41,$10,$42,$18,$00,$c0,$e4,$f1,$93,$29,$30,$27,$30,$25
  53AB: db $30,$26,$18,$00,$c0,$e4,$f1,$93,$22,$30,$20,$30,$1e,$30,$1e,$18
  53BB: db $00,$c0,$e4,$f1,$94,$2e,$10,$2e,$10,$2e,$10,$2c,$10,$2c,$10,$2c
  53CB: db $10,$2a,$10,$2c,$10,$2d,$10,$2f,$18,$00,$c0,$e4,$f5,$89,$10,$89
  53DB: db $10,$89,$10,$89,$10,$89,$10,$89,$10,$89,$10,$89,$10,$89,$10,$8e
  53EB: db $18,$80,$c0,$e4,$f5,$87,$20,$87,$10,$84,$10,$84,$20,$87,$10,$84
  53FB: db $20,$87,$18,$80,$c0,$e4,$fc,$28,$16,$18,$16,$14,$12,$18,$10,$32
  540B: db $31,$61,$01,$04,$06,$04,$06,$02,$06,$04,$08,$12,$16,$12,$16,$fa
  541B: db $1c,$24,$2c,$08,$50,$18,$18,$96,$30,$21,$62,$01,$02,$02,$02,$04
  542B: db $01,$01,$01,$00,$12,$12,$12,$14,$d2,$18,$2b,$15,$0c,$1f,$1f,$1f
  543B: db $1f,$01,$04,$01,$01,$1f,$0c,$0e,$0b,$00,$0c,$0a,$09,$0a,$8b,$38
  544B: db $1c,$c4,$00,$17,$0b,$17,$1e,$12,$1e,$1e,$31,$61,$75,$31,$96,$07
  545B: db $16,$07,$0b,$08,$0b,$08,$53,$47,$54,$47,$fa,$18,$08,$1c,$03,$1f
  546B: db $1f,$18,$1f,$00,$03,$00,$00,$08,$08,$0c,$1f,$00,$06,$48,$0d,$12
  547B: db $12,$12,$16,$fa,$24,$1c,$1c,$04,$1f,$1f,$12,$1d,$00,$02,$00,$00
  548B: db $08,$08,$0c,$1f,$00,$06,$48,$0c,$22,$22,$22,$16,$f8,$24,$18,$16
  549B: db $02,$1c,$1f,$18,$1c,$35,$03,$02,$02,$13,$0d,$13,$1c,$85,$45,$0a
  54AB: db $4f,$5a,$2a,$25,$07,$08,$80,$81,$01,$f9,$54,$fd,$00,$00,$00,$80
  54BB: db $82,$01,$bf,$55,$fd,$00,$00,$00,$80,$83,$01,$5b,$55,$fd,$00,$00
  54CB: db $00,$80,$84,$01,$97,$55,$fd,$00,$00,$00,$80,$85,$01,$08,$55,$fd
  54DB: db $00,$00,$00,$80,$86,$01,$e0,$55,$fd,$00,$00,$00,$80,$80,$01,$2f
  54EB: db $56,$00,$00,$00,$00,$80,$87,$01,$71,$56,$e5,$00,$00,$00,$f1,$95
  54FB: db $f7,$10,$1c,$f7,$18,$1c,$e7,$04,$00,$20,$ea,$99,$55,$f1,$96,$f7
  550B: db $18,$0a,$00,$80,$00,$80,$00,$80,$00,$80,$00,$80,$00,$70,$2e,$08
  551B: db $00,$08,$2e,$80,$f4,$2e,$80,$ee,$3a,$80,$f4,$3a,$60,$ee,$41,$20
  552B: db $f4,$41,$80,$41,$60,$ee,$40,$20,$f4,$40,$80,$40,$60,$ee,$41,$20
  553B: db $f4,$41,$80,$41,$80,$ee,$2e,$80,$f4,$2e,$80,$2e,$80,$2e,$80,$2e
  554B: db $80,$2e,$80,$2e,$80,$2e,$80,$ee,$ec,$00,$02,$41,$55,$ea,$23,$55
  555B: db $f1,$98,$00,$80,$ec,$00,$06,$5d,$55,$00,$10,$3a,$10,$44,$10,$43
  556B: db $10,$3f,$10,$41,$10,$3d,$10,$3f,$10,$38,$10,$3a,$10,$44,$10,$43
  557B: db $10,$3f,$10,$41,$10,$3d,$10,$3f,$10,$38,$10,$3a,$10,$44,$10,$43
  558B: db $10,$3f,$10,$41,$10,$3d,$10,$3f,$10,$ea,$84,$55,$f1,$95,$00,$80
  559B: db $00,$80,$00,$40,$45,$08,$46,$08,$45,$08,$46,$08,$45,$08,$46,$08
  55AB: db $45,$08,$46,$08,$51,$08,$52,$08,$ec,$00,$08,$af,$55,$51,$08,$52
  55BB: db $08,$ea,$b8,$55,$f1,$96,$00,$80,$00,$70,$22,$08,$00,$08,$22,$80
  55CB: db $f4,$22,$80,$22,$80,$22,$80,$22,$80,$22,$80,$22,$80,$f4,$22,$80
  55DB: db $ee,$ee,$ea,$d6,$55,$f1,$97,$00,$80,$00,$80,$00,$80,$00,$80,$e8
  55EB: db $f9,$55,$e8,$14,$56,$e8,$14,$56,$e8,$f9,$55,$ea,$f0,$55,$22,$10
  55FB: db $00,$10,$22,$10,$22,$10,$20,$10,$22,$20,$22,$10,$20,$10,$22,$20
  560B: db $20,$10,$22,$20,$25,$10,$22,$10,$e9,$22,$10,$00,$10,$22,$10,$22
  561B: db $10,$20,$10,$22,$20,$22,$10,$20,$10,$22,$20,$20,$10,$22,$20,$22
  562B: db $10,$22,$10,$e9,$f1,$9a,$00,$80,$00,$60,$22,$10,$22,$10,$00,$80
  563B: db $00,$60,$22,$10,$22,$10,$ec,$00,$03,$39,$56,$f1,$99,$1b,$20,$f7
  564B: db $18,$07,$1b,$20,$f7,$18,$0b,$1b,$20,$f7,$18,$0f,$1b,$20,$f7,$18
  565B: db $13,$1b,$20,$f7,$18,$17,$1b,$20,$f7,$18,$1b,$00,$20,$f1,$9a,$22
  566B: db $10,$22,$10,$ea,$46,$56,$f1,$9b,$f7,$18,$02,$22,$20,$f7,$18,$0a
  567B: db $22,$10,$22,$20,$f7,$18,$1a,$22,$08,$f7,$18,$0e,$22,$08,$f7,$18
  568B: db $0a,$22,$10,$f7,$18,$02,$22,$20,$f7,$18,$04,$22,$30,$f7,$18,$03
  569B: db $22,$20,$f7,$18,$0a,$22,$20,$ea,$73,$56,$fd,$1a,$27,$18,$11,$14
  56AB: db $8c,$0e,$0e,$01,$02,$02,$02,$08,$02,$05,$05,$00,$00,$00,$00,$12
  56BB: db $17,$17,$17,$fb,$28,$32,$28,$06,$5c,$4e,$4b,$4c,$71,$31,$02,$01
  56CB: db $05,$05,$05,$10,$03,$00,$00,$00,$e3,$23,$f3,$17,$e4,$17,$17,$19
  56DB: db $19,$19,$19,$14,$14,$70,$31,$74,$33,$01,$01,$08,$08,$01,$01,$08
  56EB: db $08,$13,$13,$33,$33,$fa,$22,$32,$2d,$06,$0d,$0c,$5f,$0e,$41,$41
  56FB: db $45,$41,$09,$0b,$11,$1f,$00,$00,$40,$00,$39,$18,$cf,$0a,$fa,$20
  570B: db $2a,$23,$0b,$8e,$8f,$8e,$52,$12,$03,$04,$51,$07,$08,$08,$07,$03
  571B: db $02,$03,$04,$13,$53,$f6,$06,$fa,$29,$32,$1e,$06,$88,$9e,$9b,$99
  572B: db $71,$12,$11,$01,$06,$0d,$0d,$12,$0c,$02,$05,$01,$15,$78,$18,$06
  573B: db $08,$80,$81,$01,$69,$5a,$fd,$00,$00,$00,$80,$82,$01,$61,$5b,$fd
  574B: db $00,$00,$00,$80,$83,$01,$f1,$5a,$fd,$00,$00,$00,$80,$84,$01,$8e
  575B: db $58,$fd,$00,$00,$00,$80,$85,$01,$ab,$59,$fd,$00,$00,$00,$80,$86
  576B: db $01,$55,$5c,$fd,$00,$00,$00,$80,$80,$01,$84,$57,$fd,$00,$00,$00
  577B: db $84,$87,$01,$c2,$5c,$09,$00,$00,$00,$f1,$6d,$00,$80,$00,$80,$29
  578B: db $40,$2c,$20,$31,$20,$30,$30,$2e,$10,$2c,$20,$2a,$20,$29,$30,$2a
  579B: db $10,$27,$10,$29,$10,$27,$10,$29,$10,$2c,$80,$29,$40,$2c,$20,$31
  57AB: db $20,$30,$30,$2e,$10,$2c,$20,$2a,$20,$29,$30,$2a,$10,$27,$20,$27
  57BB: db $10,$29,$10,$25,$80,$ec,$00,$02,$8a,$57,$f1,$6e,$3c,$80,$f4,$3c
  57CB: db $80,$ee,$38,$80,$33,$80,$35,$80,$f4,$35,$40,$ee,$3c,$40,$3d,$80
  57DB: db $f4,$3d,$80,$ee,$35,$80,$38,$80,$3c,$80,$3d,$40,$3f,$40,$3a,$80
  57EB: db $3c,$80,$31,$80,$35,$80,$f1,$70,$29,$40,$2c,$20,$31,$20,$30,$30
  57FB: db $2e,$10,$2c,$20,$2a,$20,$29,$30,$2a,$10,$27,$10,$29,$10,$27,$10
  580B: db $29,$10,$2c,$80,$29,$40,$2c,$20,$31,$20,$30,$30,$2e,$10,$2c,$20
  581B: db $2a,$20,$29,$30,$2a,$10,$27,$20,$27,$10,$29,$10,$25,$80,$f1,$6e
  582B: db $2a,$a0,$2a,$20,$2a,$10,$2a,$30,$29,$a0,$29,$20,$29,$10,$29,$30
  583B: db $27,$30,$27,$10,$00,$20,$27,$40,$27,$20,$27,$10,$27,$30,$20,$30
  584B: db $20,$10,$00,$20,$20,$40,$20,$20,$20,$10,$20,$30,$2a,$a0,$2a,$20
  585B: db $2a,$10,$2a,$30,$29,$30,$29,$10,$00,$20,$22,$20,$22,$40,$20,$40
  586B: db $26,$30,$26,$10,$00,$20,$26,$40,$26,$20,$26,$10,$26,$30,$26,$30
  587B: db $26,$10,$00,$20,$26,$40,$26,$20,$26,$10,$26,$30,$25,$80,$00,$c0
  588B: db $00,$c0,$e4,$f1,$6d,$00,$08,$e7,$04,$f7,$10,$33,$f7,$18,$1d,$00
  589B: db $80,$00,$80,$29,$40,$2c,$20,$31,$20,$30,$30,$2e,$10,$2c,$20,$2a
  58AB: db $20,$29,$30,$2a,$10,$27,$10,$29,$10,$27,$10,$29,$10,$2c,$80,$29
  58BB: db $40,$2c,$20,$31,$20,$30,$30,$2e,$10,$2c,$20,$2a,$20,$29,$30,$2a
  58CB: db $10,$27,$20,$27,$10,$29,$10,$25,$80,$ec,$00,$02,$9e,$58,$f1,$6e
  58DB: db $f7,$18,$12,$3c,$80,$f4,$3c,$80,$ee,$38,$80,$33,$80,$35,$80,$f4
  58EB: db $35,$40,$ee,$3c,$40,$3d,$80,$f4,$3d,$80,$ee,$35,$80,$38,$80,$3c
  58FB: db $80,$3d,$40,$3f,$40,$3a,$80,$3c,$80,$31,$80,$35,$80,$f1,$70,$f7
  590B: db $18,$12,$29,$40,$2c,$20,$31,$20,$30,$30,$2e,$10,$2c,$20,$2a,$20
  591B: db $29,$30,$2a,$10,$27,$10,$29,$10,$27,$10,$29,$10,$2c,$80,$29,$40
  592B: db $2c,$20,$31,$20,$30,$30,$2e,$10,$2c,$20,$2a,$20,$29,$30,$2a,$10
  593B: db $27,$20,$27,$10,$29,$10,$25,$80,$f1,$6e,$f7,$18,$12,$2a,$a0,$2a
  594B: db $20,$2a,$10,$2a,$30,$29,$a0,$29,$20,$29,$10,$29,$30,$27,$30,$27
  595B: db $10,$00,$20,$27,$40,$27,$20,$27,$10,$27,$30,$20,$30,$20,$10,$00
  596B: db $20,$20,$40,$20,$20,$20,$10,$20,$30,$2a,$a0,$2a,$20,$2a,$10,$2a
  597B: db $30,$29,$30,$29,$10,$00,$20,$22,$20,$22,$40,$20,$40,$26,$30,$26
  598B: db $10,$00,$20,$26,$40,$26,$20,$26,$10,$26,$30,$26,$30,$26,$10,$00
  599B: db $20,$26,$40,$26,$20,$26,$10,$26,$30,$25,$78,$00,$c0,$00,$c0,$e4
  59AB: db $f1,$71,$00,$80,$ec,$00,$0a,$ad,$59,$29,$40,$2c,$20,$31,$20,$30
  59BB: db $30,$2e,$10,$2c,$20,$2a,$20,$29,$30,$2a,$10,$27,$10,$29,$10,$27
  59CB: db $10,$29,$10,$2c,$80,$29,$40,$2c,$20,$31,$20,$30,$30,$2e,$10,$2c
  59DB: db $20,$2a,$20,$29,$30,$2a,$10,$27,$20,$27,$10,$29,$10,$25,$80,$2e
  59EB: db $80,$30,$80,$31,$30,$30,$10,$31,$20,$33,$20,$31,$20,$30,$20,$2e
  59FB: db $20,$2c,$20,$2e,$80,$30,$80,$31,$30,$30,$10,$31,$20,$33,$20,$35
  5A0B: db $80,$ec,$00,$02,$ea,$59,$00,$80,$ec,$00,$08,$11,$5a,$f1,$70,$2e
  5A1B: db $30,$30,$20,$00,$10,$31,$20,$f4,$31,$80,$ee,$2c,$30,$30,$20,$00
  5A2B: db $10,$31,$80,$35,$20,$36,$80,$f4,$36,$60,$ee,$35,$20,$33,$80,$f4
  5A3B: db $33,$80,$ee,$2e,$30,$30,$20,$00,$10,$31,$20,$f4,$31,$80,$ee,$2c
  5A4B: db $30,$33,$20,$00,$10,$31,$80,$35,$20,$36,$60,$31,$20,$f4,$31,$80
  5A5B: db $31,$80,$ee,$31,$40,$36,$40,$38,$80,$00,$c0,$00,$c0,$e4,$f1,$71
  5A6B: db $00,$80,$ec,$00,$12,$6b,$5a,$2a,$80,$2c,$80,$2e,$30,$2c,$10,$2e
  5A7B: db $20,$30,$20,$2e,$20,$2c,$20,$2a,$20,$29,$20,$2a,$80,$2c,$80,$2e
  5A8B: db $30,$2c,$10,$2e,$20,$30,$20,$31,$80,$ec,$00,$02,$72,$5a,$00,$80
  5A9B: db $ec,$00,$08,$99,$5a,$f1,$70,$2a,$30,$2c,$20,$00,$10,$2e,$20,$f4
  5AAB: db $2e,$80,$ee,$29,$30,$2c,$20,$00,$10,$2c,$80,$31,$20,$31,$80,$f4
  5ABB: db $31,$60,$ee,$31,$20,$30,$80,$f4,$30,$80,$ee,$2a,$30,$2c,$20,$00
  5ACB: db $10,$2e,$20,$f4,$2e,$80,$ee,$27,$30,$30,$20,$00,$10,$2e,$80,$31
  5ADB: db $20,$31,$60,$2d,$20,$f4,$2d,$80,$2d,$80,$ee,$2d,$40,$31,$40,$35
  5AEB: db $80,$00,$c0,$00,$c0,$e4,$f1,$71,$00,$80,$ec,$00,$12,$f3,$5a,$00
  5AFB: db $20,$25,$10,$25,$10,$25,$20,$25,$20,$ec,$00,$10,$fa,$5a,$00,$80
  5B0B: db $ec,$00,$08,$09,$5b,$f1,$70,$25,$30,$27,$20,$00,$10,$2a,$20,$f4
  5B1B: db $2a,$80,$ee,$25,$30,$29,$20,$00,$10,$29,$80,$2c,$20,$2e,$80,$f4
  5B2B: db $2e,$60,$ee,$2c,$20,$2c,$80,$f4,$2c,$80,$ee,$25,$30,$27,$20,$00
  5B3B: db $10,$2a,$20,$f4,$2a,$80,$ee,$24,$30,$2c,$20,$00,$10,$29,$80,$2c
  5B4B: db $20,$2d,$60,$2a,$20,$f4,$2a,$80,$2a,$80,$ee,$2a,$40,$2d,$40,$30
  5B5B: db $80,$00,$c0,$00,$c0,$e4,$f1,$71,$00,$80,$ec,$00,$0a,$63,$5b,$00
  5B6B: db $08,$29,$40,$2c,$20,$31,$20,$30,$30,$2e,$10,$2c,$20,$2a,$20,$29
  5B7B: db $30,$2a,$10,$27,$10,$29,$10,$27,$10,$29,$10,$2c,$80,$29,$40,$2c
  5B8B: db $20,$31,$20,$30,$30,$2e,$10,$2c,$20,$2a,$20,$29,$30,$2a,$10,$27
  5B9B: db $20,$27,$10,$29,$10,$25,$78,$f1,$72,$12,$20,$00,$40,$12,$20,$ec
  5BAB: db $00,$03,$a4,$5b,$12,$20,$12,$10,$12,$10,$12,$20,$12,$20,$ec,$01
  5BBB: db $04,$a4,$5b,$00,$80,$ec,$00,$08,$be,$5b,$f1,$6f,$5c,$10,$5a,$10
  5BCB: db $59,$10,$57,$10,$55,$10,$54,$10,$52,$10,$50,$10,$4e,$10,$4d,$10
  5BDB: db $4b,$10,$49,$10,$48,$10,$46,$10,$44,$10,$42,$10,$41,$10,$3f,$10
  5BEB: db $3d,$10,$3c,$10,$3a,$10,$38,$10,$36,$10,$35,$10,$33,$10,$31,$10
  5BFB: db $30,$10,$2e,$10,$2c,$10,$2a,$10,$29,$10,$27,$10,$29,$10,$2a,$10
  5C0B: db $2c,$10,$2e,$10,$30,$10,$31,$10,$33,$10,$35,$10,$36,$10,$38,$10
  5C1B: db $3a,$10,$3c,$10,$3d,$10,$3f,$10,$41,$10,$42,$10,$44,$10,$46,$10
  5C2B: db $48,$10,$49,$10,$4b,$10,$4d,$10,$4e,$10,$50,$10,$52,$10,$54,$10
  5C3B: db $55,$10,$57,$10,$59,$10,$5a,$10,$5c,$10,$5e,$10,$ec,$00,$02,$c7
  5C4B: db $5b,$60,$40,$00,$40,$00,$c0,$00,$c0,$e4,$f1,$72,$0d,$20,$19,$20
  5C5B: db $0d,$20,$19,$20,$ec,$00,$12,$57,$5c,$1e,$20,$00,$40,$1e,$20,$ec
  5C6B: db $00,$03,$64,$5c,$1e,$20,$1e,$10,$1e,$10,$1e,$20,$1e,$20,$ec,$01
  5C7B: db $04,$64,$5c,$0d,$20,$19,$20,$0d,$20,$19,$20,$ec,$00,$08,$7e,$5c
  5C8B: db $f1,$6f,$00,$80,$ec,$00,$06,$8d,$5c,$3d,$10,$3f,$10,$41,$10,$42
  5C9B: db $10,$44,$10,$46,$10,$48,$10,$49,$10,$4b,$10,$4d,$10,$4e,$10,$50
  5CAB: db $10,$52,$10,$54,$10,$55,$10,$57,$10,$ec,$01,$02,$8d,$5c,$f1,$70
  5CBB: db $2c,$80,$00,$c0,$00,$c0,$e4,$f5,$87,$20,$80,$20,$87,$20,$80,$20
  5CCB: db $87,$20,$80,$20,$87,$20,$86,$10,$86,$10,$87,$20,$86,$20,$87,$20
  5CDB: db $86,$20,$ec,$00,$0f,$d5,$5c,$87,$20,$86,$20,$87,$20,$8d,$10,$8d
  5CEB: db $10,$87,$20,$80,$20,$87,$20,$80,$20,$ec,$00,$07,$ec,$5c,$87,$20
  5CFB: db $80,$20,$87,$20,$86,$10,$86,$10,$ec,$01,$02,$ec,$5c,$87,$20,$86
  5D0B: db $20,$87,$20,$86,$20,$ec,$00,$08,$08,$5d,$8b,$80,$80,$20,$8b,$30
  5D1B: db $8b,$30,$ec,$00,$02,$15,$5d,$8b,$80,$80,$80,$80,$80,$80,$80,$8b
  5D2B: db $80,$80,$20,$8b,$30,$8b,$30,$8b,$60,$8b,$80,$80,$20,$80,$80,$80
  5D3B: db $80,$8b,$10,$8b,$10,$8b,$10,$8b,$10,$8b,$10,$8b,$10,$8b,$10,$8b
  5D4B: db $10,$8b,$10,$8b,$10,$8b,$10,$8b,$10,$8b,$10,$8b,$10,$8b,$10,$8b
  5D5B: db $10,$87,$30,$87,$10,$87,$10,$87,$10,$87,$10,$87,$10,$87,$40,$80
  5D6B: db $40,$80,$c0,$80,$c0,$e4,$fd,$1d,$28,$22,$22,$5e,$52,$1f,$12,$01
  5D7B: db $02,$02,$02,$0b,$01,$05,$02,$01,$00,$00,$00,$28,$2a,$29,$19,$fa
  5D8B: db $24,$26,$3b,$21,$9c,$9c,$db,$d9,$31,$64,$0c,$01,$04,$04,$09,$03
  5D9B: db $03,$03,$01,$00,$17,$06,$02,$a5,$f6,$18,$11,$22,$44,$1f,$1f,$1f
  5DAB: db $1f,$0f,$01,$01,$01,$12,$0e,$11,$00,$00,$07,$0a,$09,$f3,$16,$08
  5DBB: db $08,$fa,$29,$32,$1e,$0a,$88,$9e,$9b,$99,$71,$12,$11,$02,$06,$0d
  5DCB: db $0d,$12,$0c,$02,$05,$01,$15,$78,$18,$06,$fc,$00,$0f,$00,$00,$5f
  5DDB: db $9f,$9f,$5f,$09,$01,$02,$01,$18,$1f,$15,$1f,$51,$d1,$0e,$95,$e5
  5DEB: db $0b,$a7,$09,$08,$80,$81,$01,$f5,$61,$fd,$00,$00,$00,$80,$82,$01
  5DFB: db $e8,$60,$fd,$00,$00,$00,$80,$83,$01,$26,$5f,$fd,$00,$00,$00,$80
  5E0B: db $84,$01,$17,$60,$fd,$00,$00,$00,$80,$85,$01,$b9,$61,$fd,$00,$00
  5E1B: db $00,$80,$86,$01,$37,$5e,$fd,$00,$00,$00,$80,$80,$01,$31,$62,$fd
  5E2B: db $00,$00,$00,$84,$87,$01,$04,$63,$09,$00,$00,$00,$f1,$73,$00,$40
  5E3B: db $00,$40,$00,$40,$00,$40,$38,$40,$f4,$38,$40,$ee,$37,$30,$33,$50
  5E4B: db $36,$30,$33,$50,$32,$30,$31,$30,$3d,$20,$3c,$60,$3c,$10,$3b,$10
  5E5B: db $f4,$3b,$60,$ee,$3a,$08,$44,$08,$44,$10,$00,$40,$00,$40,$00,$40
  5E6B: db $00,$20,$3a,$08,$44,$08,$44,$10,$00,$40,$00,$40,$00,$40,$00,$40
  5E7B: db $3a,$30,$39,$50,$38,$30,$42,$50,$41,$40,$f4,$41,$40,$41,$40,$41
  5E8B: db $40,$ee,$3a,$08,$39,$08,$38,$10,$00,$40,$00,$20,$3a,$08,$39,$08
  5E9B: db $38,$10,$00,$40,$00,$18,$41,$08,$40,$40,$f4,$40,$40,$ee,$3c,$30
  5EAB: db $3f,$50,$3e,$40,$f4,$3e,$40,$3e,$40,$3e,$20,$ee,$3a,$10,$44,$10
  5EBB: db $f4,$44,$40,$44,$40,$44,$40,$44,$20,$ee,$44,$10,$43,$10,$f4,$43
  5ECB: db $40,$43,$40,$43,$40,$43,$40,$ee,$3a,$08,$3a,$08,$3a,$10,$00,$40
  5EDB: db $00,$20,$00,$40,$00,$40,$35,$08,$36,$08,$36,$10,$00,$40,$00,$20
  5EEB: db $00,$40,$00,$40,$35,$10,$3c,$10,$f4,$3c,$40,$3c,$20,$ee,$3b,$40
  5EFB: db $f4,$3b,$40,$ee,$3a,$30,$39,$30,$38,$10,$42,$10,$f4,$42,$40,$42
  5F0B: db $20,$ee,$42,$10,$41,$10,$f4,$41,$40,$41,$40,$41,$40,$41,$40,$ee
  5F1B: db $00,$40,$00,$40,$00,$40,$00,$40,$ea,$37,$5e,$f1,$73,$00,$04,$00
  5F2B: db $40,$00,$40,$00,$40,$00,$40,$38,$40,$f4,$38,$40,$ee,$37,$30,$33
  5F3B: db $50,$36,$30,$33,$50,$32,$30,$31,$30,$3d,$20,$3c,$60,$3c,$10,$3b
  5F4B: db $10,$f4,$3b,$60,$ee,$3a,$08,$44,$08,$44,$10,$00,$40,$00,$40,$00
  5F5B: db $40,$00,$20,$3a,$08,$44,$08,$44,$10,$00,$40,$00,$40,$00,$40,$00
  5F6B: db $40,$3a,$30,$39,$50,$38,$30,$42,$50,$41,$40,$f4,$41,$40,$41,$40
  5F7B: db $41,$40,$ee,$3a,$08,$39,$08,$38,$10,$00,$40,$00,$20,$3a,$08,$39
  5F8B: db $08,$38,$10,$00,$40,$00,$18,$41,$08,$40,$40,$f4,$40,$40,$ee,$3c
  5F9B: db $30,$3f,$50,$3e,$40,$f4,$3e,$40,$3e,$40,$3e,$20,$ee,$3a,$10,$44
  5FAB: db $10,$f4,$44,$40,$44,$40,$44,$40,$44,$20,$ee,$44,$10,$43,$10,$f4
  5FBB: db $43,$40,$43,$40,$43,$40,$43,$40,$ee,$3a,$08,$3a,$08,$3a,$10,$00
  5FCB: db $40,$00,$20,$00,$40,$00,$40,$35,$08,$36,$08,$36,$10,$00,$40,$00
  5FDB: db $20,$00,$40,$00,$40,$35,$10,$3c,$10,$f4,$3c,$40,$3c,$20,$ee,$3b
  5FEB: db $40,$f4,$3b,$40,$ee,$3a,$30,$39,$30,$38,$10,$42,$10,$f4,$42,$40
  5FFB: db $42,$20,$ee,$42,$10,$41,$10,$f4,$41,$40,$41,$40,$41,$40,$41,$40
  600B: db $ee,$00,$40,$00,$40,$00,$40,$00,$3c,$ea,$26,$5f,$f1,$74,$31,$10
  601B: db $32,$10,$31,$10,$32,$10,$31,$10,$32,$10,$31,$10,$32,$10,$ec,$00
  602B: db $08,$19,$60,$31,$10,$33,$10,$34,$10,$31,$10,$33,$10,$34,$10,$31
  603B: db $10,$33,$10,$ec,$00,$04,$2e,$60,$38,$10,$37,$10,$f4,$37,$40,$37
  604B: db $20,$ee,$38,$10,$37,$10,$f4,$37,$40,$37,$20,$ee,$31,$10,$37,$10
  605B: db $31,$10,$37,$10,$31,$10,$37,$10,$31,$10,$37,$10,$ec,$00,$08,$57
  606B: db $60,$31,$10,$33,$10,$34,$10,$31,$10,$33,$10,$34,$10,$31,$10,$33
  607B: db $10,$ec,$00,$04,$6c,$60,$38,$10,$37,$10,$f4,$37,$40,$37,$20,$ee
  608B: db $ec,$00,$04,$81,$60,$31,$10,$33,$10,$34,$10,$31,$10,$33,$10,$34
  609B: db $10,$31,$10,$33,$10,$ec,$00,$04,$90,$60,$33,$10,$34,$10,$31,$10
  60AB: db $38,$10,$37,$10,$36,$10,$33,$10,$34,$10,$33,$10,$34,$10,$31,$10
  60BB: db $38,$10,$37,$10,$36,$10,$33,$10,$34,$10,$31,$10,$3c,$10,$3b,$10
  60CB: db $3a,$10,$39,$10,$38,$10,$37,$10,$36,$10,$35,$10,$34,$10,$33,$10
  60DB: db $32,$10,$31,$10,$30,$10,$2f,$10,$2e,$10,$ea,$17,$60,$f1,$75,$25
  60EB: db $10,$26,$10,$25,$10,$26,$10,$25,$10,$26,$10,$25,$10,$26,$10,$ec
  60FB: db $00,$08,$ea,$60,$25,$10,$27,$10,$28,$10,$25,$10,$27,$10,$28,$10
  610B: db $25,$10,$27,$10,$ec,$00,$04,$ff,$60,$2c,$10,$2b,$10,$f4,$2b,$40
  611B: db $2b,$20,$ee,$2c,$10,$2b,$10,$f4,$2b,$40,$2b,$20,$ee,$25,$10,$2b
  612B: db $10,$25,$10,$2b,$10,$25,$10,$2b,$10,$25,$10,$2b,$10,$ec,$00,$08
  613B: db $28,$61,$25,$10,$27,$10,$28,$10,$25,$10,$27,$10,$28,$10,$25,$10
  614B: db $27,$10,$ec,$00,$04,$3d,$61,$2c,$10,$2b,$10,$f4,$2b,$40,$2b,$20
  615B: db $ee,$ec,$00,$04,$52,$61,$25,$10,$27,$10,$28,$10,$25,$10,$27,$10
  616B: db $28,$10,$25,$10,$27,$10,$ec,$00,$04,$61,$61,$27,$10,$28,$10,$25
  617B: db $10,$2c,$10,$2b,$10,$2a,$10,$27,$10,$28,$10,$27,$10,$28,$10,$25
  618B: db $10,$2c,$10,$2b,$10,$2a,$10,$27,$10,$28,$10,$25,$10,$30,$10,$2f
  619B: db $10,$2e,$10,$2d,$10,$2c,$10,$2b,$10,$2a,$10,$29,$10,$28,$10,$27
  61AB: db $10,$26,$10,$25,$10,$24,$10,$23,$10,$22,$10,$ea,$e8,$60,$f1,$76
  61BB: db $25,$30,$25,$30,$25,$20,$ec,$00,$0e,$bb,$61,$31,$10,$00,$10,$31
  61CB: db $10,$00,$10,$31,$10,$00,$10,$31,$10,$00,$10,$ec,$00,$08,$c6,$61
  61DB: db $25,$30,$25,$30,$25,$20,$ec,$00,$0e,$db,$61,$22,$30,$22,$30,$22
  61EB: db $20,$22,$30,$22,$30,$22,$20,$ea,$b9,$61,$f1,$76,$19,$30,$19,$30
  61FB: db $19,$20,$ec,$00,$0e,$f7,$61,$25,$10,$00,$10,$25,$10,$00,$10,$25
  620B: db $10,$00,$10,$25,$10,$00,$10,$ec,$00,$08,$02,$62,$19,$30,$19,$30
  621B: db $19,$20,$ec,$00,$0e,$17,$62,$16,$30,$16,$30,$16,$20,$16,$30,$16
  622B: db $30,$16,$20,$ea,$f5,$61,$f1,$77,$48,$08,$3d,$08,$48,$10,$00,$60
  623B: db $3d,$08,$33,$08,$3d,$10,$00,$60,$ec,$00,$04,$33,$62,$00,$40,$00
  624B: db $40,$00,$40,$00,$40,$48,$08,$3d,$08,$48,$10,$00,$60,$3d,$08,$33
  625B: db $08,$3d,$10,$00,$60,$48,$08,$3d,$08,$48,$10,$00,$60,$3d,$08,$33
  626B: db $08,$3d,$10,$00,$60,$00,$40,$00,$40,$00,$40,$00,$40,$00,$40,$00
  627B: db $40,$00,$20,$3d,$10,$48,$10,$00,$40,$00,$40,$00,$40,$00,$40,$00
  628B: db $40,$00,$40,$00,$20,$48,$10,$48,$10,$00,$40,$00,$40,$48,$08,$3d
  629B: db $08,$48,$10,$00,$40,$00,$20,$00,$40,$00,$40,$00,$40,$00,$40,$48
  62AB: db $08,$3d,$08,$48,$10,$00,$40,$00,$20,$3d,$10,$00,$20,$48,$10,$00
  62BB: db $10,$00,$30,$00,$40,$00,$40,$00,$40,$00,$40,$48,$08,$3d,$08,$48
  62CB: db $10,$00,$40,$00,$20,$48,$08,$3d,$08,$48,$08,$48,$08,$00,$40,$00
  62DB: db $20,$ec,$00,$02,$d0,$62,$00,$40,$00,$40,$00,$40,$00,$40,$48,$08
  62EB: db $3d,$08,$48,$10,$00,$60,$3d,$08,$33,$08,$3d,$10,$00,$60,$00,$40
  62FB: db $00,$40,$00,$40,$00,$40,$ea,$31,$62,$f5,$8c,$08,$8c,$08,$80,$30
  630B: db $80,$40,$80,$40,$80,$40,$ec,$00,$08,$05,$63,$80,$40,$80,$40,$80
  631B: db $40,$80,$40,$8c,$08,$8c,$08,$80,$30,$80,$40,$80,$40,$80,$40,$80
  632B: db $40,$80,$40,$80,$40,$80,$40,$8c,$08,$8c,$08,$80,$30,$80,$40,$ec
  633B: db $00,$04,$32,$63,$80,$40,$80,$40,$ec,$00,$04,$3f,$63,$8c,$08,$8c
  634B: db $08,$80,$30,$80,$40,$ec,$00,$07,$48,$63,$80,$40,$80,$40,$ea,$04
  635B: db $63,$fd,$20,$1e,$1f,$1a,$1d,$14,$12,$14,$01,$33,$72,$01,$06,$01
  636B: db $05,$02,$01,$02,$02,$02,$24,$17,$17,$17,$fa,$20,$2a,$23,$20,$8e
  637B: db $8f,$8e,$52,$12,$03,$04,$51,$07,$08,$08,$07,$03,$02,$03,$04,$13
  638B: db $53,$f6,$06,$e4,$17,$17,$1a,$1b,$19,$19,$14,$14,$70,$31,$74,$33
  639B: db $01,$01,$08,$08,$01,$01,$01,$01,$13,$13,$37,$37,$fa,$29,$32,$1e
  63AB: db $02,$88,$9e,$9b,$99,$71,$12,$11,$01,$06,$0d,$0d,$12,$0c,$02,$05
  63BB: db $01,$15,$78,$18,$06,$fd,$1b,$12,$12,$1f,$8e,$14,$52,$4c,$01,$01
  63CB: db $01,$01,$08,$0e,$08,$03,$00,$00,$00,$00,$14,$18,$18,$1a,$08,$80
  63DB: db $81,$01,$ec,$68,$fd,$00,$00,$00,$80,$82,$01,$04,$68,$fd,$00,$00
  63EB: db $00,$80,$83,$01,$44,$69,$fd,$00,$00,$00,$80,$84,$01,$c8,$66,$fd
  63FB: db $00,$00,$00,$80,$85,$01,$88,$65,$fd,$00,$00,$00,$80,$86,$01,$ba
  640B: db $6a,$fd,$00,$00,$00,$80,$80,$01,$22,$64,$fd,$00,$00,$00,$84,$87
  641B: db $01,$e7,$6b,$09,$00,$00,$00,$f1,$78,$34,$70,$36,$38,$36,$15,$33
  642B: db $15,$2f,$0e,$33,$2a,$31,$7e,$31,$1c,$33,$1c,$31,$2a,$31,$7e,$31
  643B: db $1c,$31,$1c,$33,$2a,$33,$7e,$33,$1c,$34,$1c,$33,$2a,$31,$b6,$ec
  644B: db $00,$04,$24,$64,$00,$70,$00,$70,$ec,$00,$04,$4f,$64,$f1,$7c,$34
  645B: db $70,$36,$38,$38,$38,$31,$70,$33,$38,$34,$38,$2c,$70,$31,$38,$34
  646B: db $38,$38,$70,$36,$70,$34,$70,$36,$38,$38,$38,$3d,$70,$38,$38,$36
  647B: db $1c,$34,$1c,$33,$38,$34,$1c,$31,$54,$33,$1c,$34,$1c,$33,$70,$38
  648B: db $70,$34,$70,$36,$38,$38,$38,$31,$70,$33,$38,$34,$38,$2c,$70,$31
  649B: db $38,$34,$38,$38,$70,$3c,$70,$f1,$78,$2d,$13,$2d,$13,$2d,$12,$2c
  64AB: db $13,$2c,$13,$2c,$12,$00,$38,$2d,$13,$2d,$13,$2d,$12,$2c,$13,$2c
  64BB: db $13,$2c,$12,$00,$a8,$f1,$7c,$31,$2a,$31,$2a,$31,$1c,$33,$2a,$33
  64CB: db $2a,$33,$1c,$34,$2a,$34,$2a,$34,$1c,$36,$2a,$36,$2a,$36,$1c,$ec
  64DB: db $00,$02,$c2,$64,$34,$70,$f4,$34,$70,$ee,$33,$70,$f4,$33,$70,$ee
  64EB: db $34,$70,$f4,$34,$70,$ee,$35,$70,$f4,$35,$70,$ee,$36,$70,$f4,$36
  64FB: db $70,$ee,$37,$62,$00,$0e,$37,$2a,$33,$2a,$31,$1c,$31,$70,$f4,$31
  650B: db $70,$ee,$30,$d2,$00,$0e,$34,$70,$33,$38,$2f,$1c,$31,$1c,$f4,$31
  651B: db $70,$31,$70,$31,$62,$ee,$00,$0e,$31,$1c,$33,$54,$34,$2a,$34,$2a
  652B: db $34,$1c,$36,$2a,$34,$2a,$33,$1c,$38,$d9,$00,$07,$34,$70,$33,$38
  653B: db $2f,$1c,$31,$1c,$f4,$31,$70,$31,$70,$31,$62,$ee,$00,$0e,$31,$1c
  654B: db $33,$54,$34,$2a,$34,$2a,$34,$1c,$36,$2a,$34,$2a,$33,$1c,$38,$70
  655B: db $f4,$38,$70,$38,$70,$38,$31,$ee,$00,$07,$38,$1c,$36,$1c,$f4,$36
  656B: db $70,$36,$70,$36,$70,$36,$0e,$ee,$00,$0e,$36,$1c,$36,$1c,$38,$1c
  657B: db $f4,$38,$70,$38,$70,$38,$70,$38,$70,$ee,$ea,$22,$64,$f1,$78,$31
  658B: db $70,$33,$38,$33,$15,$2f,$15,$2a,$0e,$2f,$2a,$2d,$7e,$2d,$1c,$2f
  659B: db $1c,$2d,$2a,$2d,$7e,$2d,$1c,$2d,$1c,$2f,$2a,$2f,$7e,$2f,$1c,$31
  65AB: db $1c,$2f,$2a,$2c,$b6,$ec,$00,$04,$8a,$65,$f1,$7a,$3d,$70,$f4,$3d
  65BB: db $70,$ee,$38,$70,$f4,$38,$70,$ee,$3d,$70,$f4,$3d,$70,$ee,$3c,$70
  65CB: db $f4,$3c,$70,$ee,$3d,$70,$f4,$3d,$70,$ee,$38,$70,$f4,$38,$70,$ee
  65DB: db $3d,$70,$f4,$3d,$70,$ee,$3f,$70,$f4,$3f,$70,$ee,$ec,$00,$02,$b7
  65EB: db $65,$f1,$78,$2a,$13,$2a,$13,$2a,$12,$27,$13,$27,$13,$27,$12,$00
  65FB: db $38,$2a,$13,$2a,$13,$2a,$12,$27,$13,$27,$13,$27,$12,$00,$a8,$2c
  660B: db $2a,$2c,$2a,$2c,$1c,$2f,$2a,$2f,$2a,$2f,$1c,$31,$2a,$31,$2a,$31
  661B: db $1c,$33,$2a,$33,$2a,$33,$1c,$ec,$00,$02,$0a,$66,$31,$70,$f4,$31
  662B: db $70,$ee,$30,$70,$f4,$30,$70,$ee,$31,$70,$f4,$31,$70,$ee,$31,$70
  663B: db $f4,$31,$70,$ee,$31,$70,$f4,$31,$70,$ee,$31,$70,$31,$2a,$31,$2a
  664B: db $2d,$1c,$2c,$70,$f4,$2c,$70,$ee,$2a,$70,$f4,$2a,$70,$ee,$31,$70
  665B: db $2f,$38,$2a,$1c,$2c,$1c,$f4,$2c,$70,$2c,$70,$2c,$70,$ee,$2d,$1c
  666B: db $2f,$54,$31,$2a,$31,$2a,$31,$1c,$33,$2a,$31,$2a,$2f,$1c,$34,$70
  667B: db $f4,$34,$70,$ee,$31,$70,$2f,$38,$2a,$1c,$2c,$1c,$f4,$2c,$70,$2c
  668B: db $70,$2c,$70,$ee,$2d,$1c,$2f,$54,$31,$2a,$31,$2a,$31,$1c,$33,$2a
  669B: db $31,$2a,$2f,$1c,$34,$70,$f4,$34,$70,$34,$a8,$ee,$34,$1c,$33,$1c
  66AB: db $f4,$33,$70,$33,$70,$33,$70,$33,$1c,$ee,$33,$1c,$33,$1c,$35,$1c
  66BB: db $f4,$35,$70,$35,$70,$35,$70,$35,$70,$ee,$ea,$88,$65,$f1,$78,$2c
  66CB: db $70,$2f,$38,$2f,$15,$2a,$15,$27,$0e,$2a,$2a,$28,$7e,$28,$1c,$2a
  66DB: db $1c,$28,$2a,$28,$7e,$28,$1c,$28,$1c,$2a,$2a,$2a,$7e,$2a,$1c,$2c
  66EB: db $1c,$2a,$2a,$28,$b6,$ec,$00,$04,$ca,$66,$f1,$7a,$38,$70,$f4,$38
  66FB: db $70,$ee,$33,$70,$f4,$33,$70,$ee,$38,$70,$f4,$38,$70,$ee,$38,$70
  670B: db $f4,$38,$70,$ee,$38,$70,$f4,$38,$70,$ee,$33,$70,$f4,$33,$70,$ee
  671B: db $38,$70,$f4,$38,$70,$ee,$3c,$70,$f4,$3c,$70,$ee,$ec,$00,$02,$f7
  672B: db $66,$f1,$78,$25,$13,$25,$13,$25,$12,$24,$13,$24,$13,$24,$12,$00
  673B: db $38,$25,$13,$25,$13,$25,$12,$24,$13,$24,$13,$24,$12,$00,$a8,$28
  674B: db $2a,$28,$2a,$28,$1c,$2a,$2a,$2a,$2a,$2a,$1c,$2d,$2a,$2d,$2a,$2d
  675B: db $1c,$2f,$2a,$2f,$2a,$2f,$1c,$ec,$00,$02,$4a,$67,$2c,$70,$f4,$2c
  676B: db $70,$ee,$2a,$70,$f4,$2a,$70,$ee,$2c,$70,$f4,$2c,$70,$ee,$2c,$70
  677B: db $f4,$2c,$70,$ee,$2d,$70,$f4,$2d,$70,$ee,$2d,$70,$2d,$2a,$2d,$2a
  678B: db $00,$1c,$00,$70,$00,$70,$00,$70,$00,$70,$2c,$70,$2a,$38,$27,$1c
  679B: db $28,$1c,$f4,$28,$70,$28,$70,$28,$70,$ee,$28,$1c,$2a,$54,$2c,$2a
  67AB: db $2c,$2a,$2c,$1c,$2f,$2a,$2c,$2a,$2a,$1c,$31,$70,$f4,$31,$70,$ee
  67BB: db $2c,$70,$2a,$38,$27,$1c,$28,$1c,$f4,$28,$70,$28,$70,$28,$70,$ee
  67CB: db $28,$1c,$2a,$54,$2c,$2a,$2c,$2a,$2c,$1c,$2f,$2a,$2c,$2a,$2a,$1c
  67DB: db $31,$70,$f4,$31,$70,$31,$a8,$ee,$31,$1c,$2f,$1c,$f4,$2f,$70,$2f
  67EB: db $70,$2f,$70,$2f,$1c,$ee,$2f,$1c,$2f,$1c,$31,$1c,$f4,$31,$70,$31
  67FB: db $70,$31,$70,$31,$70,$ee,$ea,$c8,$66,$f1,$7a,$00,$70,$00,$70,$ec
  680B: db $00,$14,$06,$68,$34,$70,$f4,$34,$70,$ee,$2f,$70,$f4,$2f,$70,$ee
  681B: db $34,$70,$f4,$34,$70,$ee,$33,$70,$f4,$33,$70,$ee,$34,$70,$f4,$34
  682B: db $70,$ee,$2f,$70,$f4,$2f,$70,$ee,$34,$70,$f4,$34,$70,$ee,$36,$70
  683B: db $f4,$36,$70,$ee,$ec,$00,$02,$0f,$68,$f1,$78,$00,$70,$00,$70,$ec
  684B: db $00,$06,$46,$68,$25,$70,$f4,$25,$70,$ee,$27,$70,$f4,$27,$70,$ee
  685B: db $28,$70,$f4,$28,$70,$ee,$29,$70,$f4,$29,$70,$ee,$2a,$70,$f4,$2a
  686B: db $70,$ee,$1f,$70,$1f,$2a,$1f,$2a,$1f,$1c,$20,$70,$f4,$20,$70,$ee
  687B: db $20,$70,$f4,$20,$70,$ee,$25,$70,$23,$54,$21,$1c,$f4,$21,$70,$21
  688B: db $70,$21,$70,$ee,$21,$1c,$23,$54,$25,$2a,$25,$2a,$25,$1c,$23,$2a
  689B: db $23,$2a,$23,$1c,$21,$70,$f4,$21,$70,$ee,$25,$70,$23,$54,$21,$1c
  68AB: db $f4,$21,$70,$21,$70,$21,$70,$ee,$21,$1c,$23,$54,$25,$2a,$25,$2a
  68BB: db $25,$1c,$23,$2a,$23,$2a,$23,$1c,$21,$70,$f4,$21,$70,$21,$a8,$ee
  68CB: db $21,$1c,$23,$1c,$f4,$23,$70,$23,$70,$23,$70,$23,$1c,$ee,$23,$1c
  68DB: db $23,$1c,$25,$1c,$f4,$25,$70,$25,$70,$25,$70,$25,$70,$ee,$ea,$04
  68EB: db $68,$f1,$7a,$00,$70,$00,$70,$ec,$00,$14,$ee,$68,$31,$70,$f4,$31
  68FB: db $70,$ee,$2c,$70,$f4,$2c,$70,$ee,$31,$70,$f4,$31,$70,$ee,$30,$70
  690B: db $f4,$30,$70,$ee,$31,$70,$f4,$31,$70,$ee,$2c,$70,$f4,$2c,$70,$ee
  691B: db $31,$70,$f4,$31,$70,$ee,$33,$70,$f4,$33,$70,$ee,$ec,$00,$02,$f7
  692B: db $68,$00,$70,$00,$70,$ec,$00,$1b,$2c,$69,$f1,$79,$00,$70,$00,$70
  693B: db $31,$70,$f4,$31,$70,$ee,$ea,$ec,$68,$f1,$79,$00,$70,$00,$70,$ec
  694B: db $00,$0a,$46,$69,$3d,$0e,$49,$0e,$47,$0e,$49,$0e,$3d,$0e,$49,$0e
  695B: db $47,$0e,$49,$0e,$3d,$0e,$49,$0e,$47,$0e,$49,$0e,$3d,$0e,$49,$0e
  696B: db $47,$0e,$49,$0e,$ec,$00,$0d,$4f,$69,$3d,$0e,$49,$0e,$48,$0e,$49
  697B: db $0e,$3d,$0e,$49,$0e,$48,$0e,$49,$0e,$3d,$0e,$49,$0e,$48,$0e,$49
  698B: db $0e,$3d,$0e,$49,$0e,$48,$0e,$49,$0e,$3d,$0e,$49,$0e,$47,$0e,$49
  699B: db $0e,$3d,$0e,$49,$0e,$47,$0e,$49,$0e,$3d,$0e,$49,$0e,$47,$0e,$49
  69AB: db $0e,$3d,$0e,$49,$0e,$47,$0e,$49,$0e,$ec,$00,$03,$94,$69,$3d,$0e
  69BB: db $49,$0e,$48,$0e,$49,$0e,$3d,$0e,$49,$0e,$48,$0e,$49,$0e,$3d,$0e
  69CB: db $49,$0e,$48,$0e,$49,$0e,$3d,$0e,$49,$0e,$48,$0e,$49,$0e,$ec,$01
  69DB: db $03,$94,$69,$00,$70,$00,$70,$ec,$00,$06,$de,$69,$3d,$0e,$49,$0e
  69EB: db $47,$0e,$49,$0e,$3d,$0e,$49,$0e,$47,$0e,$49,$0e,$3d,$0e,$49,$0e
  69FB: db $47,$0e,$49,$0e,$3d,$0e,$49,$0e,$47,$0e,$49,$0e,$ec,$00,$06,$e7
  6A0B: db $69,$3d,$0e,$49,$0e,$44,$0e,$49,$0e,$3d,$0e,$49,$0e,$44,$0e,$49
  6A1B: db $0e,$3d,$0e,$49,$0e,$44,$0e,$49,$0e,$3d,$0e,$49,$0e,$44,$0e,$49
  6A2B: db $0e,$3d,$0e,$48,$0e,$44,$0e,$48,$0e,$3d,$0e,$48,$0e,$44,$0e,$48
  6A3B: db $0e,$3d,$0e,$48,$0e,$44,$0e,$48,$0e,$3d,$0e,$48,$0e,$44,$0e,$48
  6A4B: db $0e,$3d,$0e,$49,$0e,$44,$0e,$49,$0e,$3d,$0e,$49,$0e,$44,$0e,$49
  6A5B: db $0e,$3d,$0e,$49,$0e,$47,$0e,$49,$0e,$3d,$0e,$49,$0e,$47,$0e,$49
  6A6B: db $0e,$3d,$0e,$49,$0e,$47,$0e,$49,$0e,$3d,$0e,$49,$0e,$47,$0e,$49
  6A7B: db $0e,$3d,$0e,$49,$0e,$47,$0e,$49,$0e,$3d,$0e,$49,$0e,$47,$0e,$49
  6A8B: db $0e,$ec,$00,$0c,$6c,$6a,$3d,$0e,$49,$0e,$47,$0e,$49,$0e,$3d,$0e
  6A9B: db $49,$0e,$47,$0e,$49,$0e,$3d,$0e,$49,$0e,$47,$0e,$49,$0e,$3d,$0e
  6AAB: db $49,$0e,$47,$0e,$49,$0e,$31,$70,$f4,$31,$70,$ee,$ea,$44,$69,$f1
  6ABB: db $7b,$25,$2a,$25,$0e,$00,$0e,$25,$0e,$00,$0e,$25,$0e,$25,$38,$25
  6ACB: db $13,$25,$13,$25,$12,$21,$2a,$21,$0e,$00,$0e,$21,$0e,$00,$0e,$21
  6ADB: db $0e,$21,$38,$21,$1c,$21,$1c,$21,$2a,$21,$0e,$00,$0e,$21,$0e,$00
  6AEB: db $0e,$21,$0e,$21,$38,$21,$1c,$21,$1c,$23,$2a,$23,$0e,$00,$0e,$23
  6AFB: db $0e,$00,$0e,$23,$0e,$23,$38,$23,$1c,$23,$1c,$25,$2a,$25,$0e,$00
  6B0B: db $0e,$25,$0e,$00,$0e,$25,$0e,$25,$38,$25,$1c,$23,$1c,$ec,$00,$04
  6B1B: db $bc,$6a,$25,$2a,$25,$0e,$00,$0e,$25,$0e,$00,$0e,$25,$0e,$25,$38
  6B2B: db $25,$13,$25,$13,$25,$12,$23,$2a,$23,$0e,$00,$0e,$23,$0e,$00,$0e
  6B3B: db $23,$0e,$23,$38,$23,$13,$23,$13,$23,$12,$21,$2a,$21,$0e,$00,$0e
  6B4B: db $21,$0e,$00,$0e,$21,$0e,$21,$38,$21,$13,$21,$13,$21,$12,$24,$2a
  6B5B: db $24,$0e,$00,$0e,$24,$0e,$00,$0e,$24,$0e,$24,$38,$24,$13,$24,$13
  6B6B: db $24,$12,$25,$2a,$25,$0e,$00,$0e,$25,$0e,$00,$0e,$25,$0e,$25,$38
  6B7B: db $25,$13,$25,$13,$25,$12,$23,$2a,$23,$0e,$00,$0e,$23,$0e,$00,$0e
  6B8B: db $23,$0e,$23,$38,$23,$13,$23,$13,$23,$12,$21,$2a,$21,$0e,$00,$0e
  6B9B: db $21,$0e,$00,$0e,$21,$0e,$21,$38,$21,$13,$21,$13,$21,$12,$20,$2a
  6BAB: db $20,$0e,$00,$0e,$20,$0e,$00,$0e,$20,$0e,$20,$38,$20,$13,$20,$13
  6BBB: db $20,$12,$ec,$00,$02,$1d,$6b,$00,$70,$00,$70,$00,$70,$00,$70,$25
  6BCB: db $2a,$25,$2a,$25,$1c,$25,$2a,$25,$2a,$25,$1c,$ec,$00,$04,$ca,$6b
  6BDB: db $00,$70,$00,$70,$ec,$00,$17,$db,$6b,$ea,$ba,$6a,$f5,$87,$1c,$86
  6BEB: db $1c,$87,$1c,$86,$0e,$86,$0e,$87,$1c,$86,$1c,$87,$1c,$86,$0e,$86
  6BFB: db $0e,$ec,$00,$24,$e8,$6b,$80,$70,$8d,$13,$8d,$13,$8d,$12,$86,$13
  6C0B: db $86,$13,$86,$12,$80,$70,$8d,$13,$8d,$13,$8d,$12,$86,$13,$86,$13
  6C1B: db $86,$12,$87,$1c,$86,$1c,$87,$1c,$86,$0e,$86,$0e,$87,$1c,$86,$1c
  6C2B: db $87,$1c,$86,$0e,$86,$0e,$ec,$00,$04,$1d,$6c,$87,$38,$87,$1c,$80
  6C3B: db $1c,$87,$1c,$80,$1c,$87,$1c,$80,$1c,$ec,$00,$08,$36,$6c,$80,$70
  6C4B: db $80,$70,$80,$70,$80,$70,$80,$70,$87,$1c,$8b,$c4,$80,$70,$80,$70
  6C5B: db $80,$70,$8b,$1c,$8b,$1c,$8b,$1c,$8b,$1c,$8b,$1c,$8b,$1c,$8b,$1c
  6C6B: db $8b,$1c,$80,$70,$80,$70,$80,$70,$87,$1c,$8b,$c4,$80,$70,$8b,$0e
  6C7B: db $8b,$0e,$8b,$0e,$8b,$0e,$8b,$0e,$8b,$0e,$8b,$0e,$8b,$0e,$8b,$0e
  6C8B: db $8b,$0e,$8b,$0e,$8b,$0e,$8b,$0e,$8b,$0e,$8b,$0e,$8b,$0e,$8b,$0e
  6C9B: db $8b,$0e,$8b,$0e,$8b,$0e,$8b,$0e,$8b,$0e,$8b,$0e,$8b,$0e,$8b,$0e
  6CAB: db $8b,$0e,$8b,$0e,$8b,$0e,$87,$1c,$8b,$8c,$80,$70,$80,$70,$80,$70
  6CBB: db $80,$70,$80,$70,$80,$70,$80,$70,$ea,$e7,$6b,$fa,$20,$2a,$23,$12
  6CCB: db $8e,$8f,$8e,$52,$12,$03,$04,$51,$07,$08,$08,$07,$03,$02,$03,$04
  6CDB: db $13,$53,$f6,$06,$ec,$32,$39,$14,$14,$18,$1a,$18,$1a,$3c,$04,$04
  6CEB: db $01,$0e,$0e,$0a,$08,$00,$00,$00,$00,$f7,$f6,$f7,$f6,$fa,$29,$32
  6CFB: db $1e,$08,$88,$9e,$9b,$99,$71,$12,$11,$01,$06,$0d,$0d,$12,$0c,$02
  6D0B: db $05,$01,$15,$78,$18,$06,$08,$80,$81,$01,$64,$6f,$fd,$00,$00,$00
  6D1B: db $80,$82,$01,$1f,$6f,$fd,$00,$00,$00,$80,$83,$01,$bc,$6e,$fd,$00
  6D2B: db $00,$00,$80,$84,$01,$63,$6e,$fd,$00,$00,$00,$80,$85,$01,$db,$6d
  6D3B: db $fd,$00,$00,$00,$80,$86,$01,$5a,$6d,$fd,$00,$00,$00,$80,$80,$01
  6D4B: db $b0,$6f,$09,$00,$00,$00,$84,$87,$01,$dd,$6f,$09,$00,$00,$00,$f1
  6D5B: db $8a,$40,$06,$3e,$06,$3d,$06,$3b,$06,$39,$06,$00,$12,$34,$06,$32
  6D6B: db $06,$31,$06,$2f,$06,$2d,$06,$00,$12,$00,$60,$4c,$06,$4a,$06,$49
  6D7B: db $06,$47,$06,$45,$06,$00,$12,$40,$06,$3e,$06,$3d,$06,$3b,$06,$39
  6D8B: db $06,$00,$12,$00,$60,$40,$18,$39,$18,$3b,$18,$3e,$18,$3e,$06,$3d
  6D9B: db $12,$3b,$18,$39,$18,$38,$18,$39,$18,$38,$18,$39,$18,$3b,$18,$3d
  6DAB: db $60,$40,$18,$39,$18,$3b,$18,$3e,$18,$3e,$06,$3d,$12,$3b,$18,$39
  6DBB: db $18,$38,$18,$39,$18,$38,$18,$39,$0c,$38,$0c,$39,$0c,$3b,$0c,$39
  6DCB: db $60,$ec,$00,$02,$90,$6d,$00,$c0,$ec,$00,$10,$d1,$6d,$ea,$5a,$6d
  6DDB: db $f1,$8a,$00,$06,$e7,$04,$f7,$18,$19,$40,$06,$3e,$06,$3d,$06,$3b
  6DEB: db $06,$39,$06,$00,$12,$34,$06,$32,$06,$31,$06,$2f,$06,$2d,$06,$00
  6DFB: db $12,$00,$60,$4c,$06,$4a,$06,$49,$06,$47,$06,$45,$06,$00,$12,$40
  6E0B: db $06,$3e,$06,$3d,$06,$3b,$06,$39,$06,$00,$12,$00,$60,$40,$18,$39
  6E1B: db $18,$3b,$18,$3e,$18,$3e,$06,$3d,$12,$3b,$18,$39,$18,$38,$18,$39
  6E2B: db $18,$38,$18,$39,$18,$3b,$18,$3d,$60,$40,$18,$39,$18,$3b,$18,$3e
  6E3B: db $18,$3e,$06,$3d,$12,$3b,$18,$39,$18,$38,$18,$39,$18,$38,$18,$39
  6E4B: db $0c,$38,$0c,$39,$0c,$3b,$0c,$39,$60,$ec,$00,$02,$18,$6e,$00,$c0
  6E5B: db $ec,$00,$10,$59,$6e,$ea,$e4,$6d,$f1,$8b,$00,$c0,$ec,$00,$0a,$65
  6E6B: db $6e,$2e,$0c,$2c,$0c,$2e,$0c,$31,$0c,$30,$0c,$00,$0c,$2c,$0c,$00
  6E7B: db $0c,$2e,$0c,$2c,$0c,$2e,$0c,$31,$0c,$30,$0c,$00,$0c,$2c,$0c,$00
  6E8B: db $0c,$2e,$0c,$00,$18,$35,$9c,$ec,$00,$02,$6c,$6e,$2e,$48,$2e,$18
  6E9B: db $30,$18,$00,$18,$2c,$24,$00,$0c,$2e,$48,$2e,$18,$30,$12,$00,$12
  6EAB: db $33,$06,$00,$36,$ec,$00,$02,$97,$6e,$ec,$01,$02,$6c,$6e,$ea,$63
  6EBB: db $6e,$f1,$8b,$00,$06,$e7,$04,$f7,$10,$1b,$f7,$18,$1b,$00,$c0,$ec
  6ECB: db $00,$0a,$c8,$6e,$2e,$0c,$2c,$0c,$2e,$0c,$31,$0c,$30,$0c,$00,$0c
  6EDB: db $2c,$0c,$00,$0c,$2e,$0c,$2c,$0c,$2e,$0c,$31,$0c,$30,$0c,$00,$0c
  6EEB: db $2c,$0c,$00,$0c,$2e,$0c,$00,$18,$35,$9c,$ec,$00,$02,$cf,$6e,$2e
  6EFB: db $48,$2e,$18,$30,$18,$00,$18,$2c,$24,$00,$0c,$2e,$48,$2e,$18,$30
  6F0B: db $12,$00,$12,$33,$06,$00,$36,$ec,$00,$02,$fa,$6e,$ec,$01,$02,$cf
  6F1B: db $6e,$ea,$c8,$6e,$f1,$8c,$00,$c0,$ec,$00,$0a,$21,$6f,$22,$12,$00
  6F2B: db $06,$22,$12,$00,$06,$22,$12,$00,$06,$22,$12,$00,$06,$22,$12,$00
  6F3B: db $06,$22,$12,$00,$06,$22,$12,$00,$06,$22,$12,$00,$06,$ec,$00,$04
  6F4B: db $28,$6f,$2a,$48,$2a,$18,$2c,$0c,$00,$0c,$00,$48,$ec,$00,$04,$4d
  6F5B: db $6f,$ec,$01,$02,$28,$6f,$ea,$1f,$6f,$f1,$8c,$00,$06,$e7,$04,$f7
  6F6B: db $18,$0f,$00,$c0,$ec,$00,$0a,$6d,$6f,$22,$12,$00,$06,$22,$12,$00
  6F7B: db $06,$22,$12,$00,$06,$22,$12,$00,$06,$22,$12,$00,$06,$22,$12,$00
  6F8B: db $06,$22,$12,$00,$06,$22,$12,$00,$06,$ec,$00,$04,$74,$6f,$2a,$48
  6F9B: db $2a,$18,$2c,$0c,$00,$0c,$00,$48,$ec,$00,$04,$99,$6f,$ec,$01,$02
  6FAB: db $74,$6f,$ea,$6d,$6f,$f5,$80,$c0,$ec,$00,$05,$b1,$6f,$80,$90,$81
  6FBB: db $0c,$81,$0c,$82,$0c,$80,$0c,$80,$c0,$ec,$00,$03,$c2,$6f,$80,$90
  6FCB: db $81,$0c,$81,$0c,$82,$0c,$80,$0c,$80,$c0,$ec,$00,$10,$d3,$6f,$ea
  6FDB: db $b0,$6f,$f5,$80,$c0,$80,$c0,$87,$30,$80,$18,$87,$0c,$80,$0c,$87
  6FEB: db $0c,$80,$24,$84,$18,$80,$18,$ec,$00,$08,$e2,$6f,$8b,$18,$8b,$18
  6FFB: db $8b,$18,$8b,$18,$8b,$18,$8b,$18,$8b,$18,$8b,$18,$ec,$00,$04,$f7
  700B: db $6f,$80,$c0,$80,$90,$87,$0c,$87,$0c,$87,$0c,$87,$0c,$ec,$00,$02
  701B: db $0c,$70,$ec,$01,$02,$f7,$6f,$ea,$dd,$6f,$cd,$48,$17,$17,$17,$1f
  702B: db $1f,$1f,$1f,$2e,$7c,$74,$39,$0a,$0a,$0a,$0a,$0c,$0c,$0c,$0c,$f5
  703B: db $f7,$f5,$f6,$06,$80,$81,$01,$3a,$71,$fd,$00,$00,$00,$80,$82,$01
  704B: db $08,$71,$fd,$00,$00,$00,$80,$83,$01,$e2,$70,$fd,$00,$00,$00,$80
  705B: db $84,$01,$7e,$71,$fd,$00,$00,$00,$80,$85,$01,$a5,$70,$fd,$00,$00
  706B: db $00,$80,$86,$01,$75,$70,$fd,$00,$00,$00,$f1,$8d,$35,$1c,$3d,$1c
  707B: db $3c,$1c,$3d,$1c,$3f,$1c,$3d,$1c,$3c,$1c,$3d,$1c,$ec,$00,$08,$77
  708B: db $70,$35,$2a,$2e,$2a,$31,$1c,$30,$2a,$33,$2a,$38,$1c,$3a,$38,$f4
  709B: db $3a,$38,$3a,$38,$3a,$38,$ee,$ea,$77,$70,$f1,$8d,$00,$07,$e7,$04
  70AB: db $f7,$10,$1b,$f7,$08,$1b,$f7,$18,$1b,$29,$1c,$31,$1c,$30,$1c,$31
  70BB: db $1c,$33,$1c,$31,$1c,$30,$1c,$31,$1c,$ec,$00,$08,$b4,$70,$35,$2a
  70CB: db $2e,$2a,$31,$1c,$30,$2a,$33,$2a,$38,$1c,$3a,$38,$f4,$3a,$38,$3a
  70DB: db $38,$3a,$31,$ee,$ea,$b4,$70,$f1,$8d,$35,$38,$f4,$35,$38,$ee,$ec
  70EB: db $00,$10,$e4,$70,$2a,$38,$f4,$2a,$38,$ee,$27,$38,$f4,$27,$38,$ee
  70FB: db $26,$38,$f4,$26,$38,$26,$38,$26,$38,$ee,$ea,$e2,$70,$f1,$8d,$29
  710B: db $38,$f4,$29,$38,$29,$38,$29,$38,$29,$38,$29,$38,$29,$38,$29,$38
  711B: db $ee,$ec,$00,$04,$0a,$71,$29,$38,$f4,$29,$38,$ee,$24,$38,$f4,$24
  712B: db $38,$ee,$22,$38,$f4,$22,$38,$22,$38,$22,$38,$ee,$ea,$08,$71,$f1
  713B: db $8d,$25,$38,$f4,$25,$38,$25,$38,$25,$38,$25,$38,$25,$38,$25,$38
  714B: db $25,$38,$ee,$24,$38,$f4,$24,$38,$24,$38,$24,$38,$24,$38,$24,$38
  715B: db $24,$38,$24,$38,$ee,$ec,$00,$02,$3c,$71,$25,$38,$f4,$25,$38,$ee
  716B: db $20,$38,$f4,$20,$38,$ee,$1d,$38,$f4,$1d,$38,$1d,$38,$1d,$38,$ee
  717B: db $ea,$3a,$71,$f1,$8d,$22,$38,$f4,$22,$38,$22,$38,$22,$38,$22,$38
  718B: db $22,$38,$22,$38,$22,$38,$ee,$20,$38,$f4,$20,$38,$20,$38,$20,$38
  719B: db $20,$38,$20,$38,$20,$38,$20,$38,$ee,$ec,$00,$02,$80,$71,$22,$38
  71AB: db $f4,$22,$38,$ee,$1d,$38,$f4,$1d,$38,$ee,$1d,$38,$f4,$1d,$38,$1d
  71BB: db $38,$1d,$38,$ee,$ea,$7e,$71,$f6,$18,$12,$13,$20,$1f,$1f,$1f,$1f
  71CB: db $0f,$01,$01,$01,$12,$0e,$11,$00,$00,$07,$0a,$09,$f3,$16,$08,$08
  71DB: db $fa,$20,$2a,$23,$11,$8e,$8f,$8e,$52,$12,$03,$04,$51,$07,$08,$08
  71EB: db $07,$03,$02,$03,$04,$13,$53,$f7,$07,$fc,$17,$30,$15,$16,$1f,$1f
  71FB: db $1f,$1f,$06,$02,$02,$02,$0e,$1f,$8e,$8e,$00,$00,$07,$03,$25,$26
  720B: db $06,$07,$fa,$29,$32,$1e,$0a,$88,$9e,$9b,$99,$71,$12,$11,$01,$06
  721B: db $0d,$0d,$12,$0c,$02,$05,$01,$15,$78,$18,$06,$08,$80,$81,$01,$c8
  722B: db $73,$fd,$00,$00,$00,$80,$82,$01,$81,$73,$fd,$00,$00,$00,$80,$83
  723B: db $01,$3a,$73,$fd,$00,$00,$00,$80,$84,$01,$f3,$72,$fd,$00,$00,$00
  724B: db $80,$85,$01,$ae,$72,$fd,$00,$00,$00,$80,$86,$01,$0b,$74,$fd,$00
  725B: db $00,$00,$80,$80,$01,$6f,$72,$fd,$00,$00,$00,$84,$87,$01,$62,$74
  726B: db $09,$00,$00,$00,$f1,$8e,$34,$40,$34,$15,$33,$15,$34,$16,$36,$40
  727B: db $2f,$40,$38,$b0,$38,$10,$38,$15,$37,$15,$38,$16,$3b,$30,$39,$30
  728B: db $31,$a0,$30,$60,$30,$10,$3b,$40,$39,$40,$3b,$30,$38,$20,$f4,$38
  729B: db $c0,$38,$80,$38,$80,$38,$80,$38,$80,$38,$80,$38,$80,$38,$c0,$ee
  72AB: db $00,$40,$e4,$f1,$8e,$28,$40,$28,$15,$27,$15,$28,$16,$2a,$40,$23
  72BB: db $40,$2c,$b0,$2c,$10,$2c,$15,$2b,$15,$2c,$16,$2f,$30,$2d,$30,$25
  72CB: db $a0,$24,$60,$24,$10,$2f,$40,$2d,$40,$2f,$10,$f1,$8f,$33,$80,$f4
  72DB: db $33,$80,$ee,$31,$80,$34,$80,$33,$80,$f4,$33,$80,$ee,$31,$80,$f4
  72EB: db $31,$80,$ee,$31,$c0,$00,$40,$e4,$f1,$90,$34,$40,$34,$40,$36,$40
  72FB: db $36,$40,$36,$40,$36,$40,$35,$40,$35,$40,$34,$40,$34,$40,$34,$40
  730B: db $34,$40,$34,$40,$34,$40,$34,$40,$34,$40,$33,$40,$33,$40,$33,$40
  731B: db $33,$40,$34,$40,$34,$40,$34,$40,$34,$40,$33,$40,$33,$40,$33,$40
  732B: db $33,$40,$34,$40,$34,$40,$34,$40,$34,$40,$35,$c0,$00,$40,$e4,$f1
  733B: db $90,$31,$40,$31,$40,$33,$40,$33,$40,$33,$40,$33,$40,$33,$40,$33
  734B: db $40,$31,$40,$31,$40,$31,$40,$31,$40,$30,$40,$30,$40,$2f,$40,$2f
  735B: db $40,$2f,$40,$2f,$40,$2f,$40,$2f,$40,$31,$40,$31,$40,$31,$40,$31
  736B: db $40,$2f,$40,$2f,$40,$2f,$40,$2f,$40,$31,$40,$31,$40,$31,$40,$31
  737B: db $40,$31,$c0,$00,$40,$e4,$f1,$90,$2d,$40,$2d,$40,$2f,$40,$2f,$40
  738B: db $2f,$40,$2f,$40,$2f,$40,$2f,$40,$2d,$40,$2d,$40,$2d,$40,$2d,$40
  739B: db $2d,$40,$2d,$40,$2d,$40,$2d,$40,$2c,$40,$2c,$40,$2c,$40,$2c,$40
  73AB: db $2d,$40,$2d,$40,$2d,$40,$2d,$40,$2c,$40,$2c,$40,$2c,$40,$2c,$40
  73BB: db $2d,$40,$2d,$40,$2d,$40,$2d,$40,$2c,$c0,$00,$40,$e4,$f1,$90,$00
  73CB: db $80,$00,$80,$2c,$40,$2c,$40,$2c,$40,$2c,$40,$2a,$40,$2a,$40,$2a
  73DB: db $40,$2a,$40,$2a,$40,$2a,$40,$2a,$40,$2a,$40,$28,$40,$28,$40,$28
  73EB: db $40,$28,$40,$2a,$40,$2a,$40,$2a,$40,$2a,$40,$28,$40,$28,$40,$28
  73FB: db $40,$28,$40,$2a,$40,$2a,$40,$2a,$40,$2a,$40,$00,$80,$00,$80,$e4
  740B: db $f1,$91,$28,$40,$00,$30,$31,$10,$2f,$40,$00,$40,$2a,$40,$00,$30
  741B: db $31,$10,$2f,$15,$00,$15,$31,$16,$31,$15,$2f,$15,$2d,$16,$25,$15
  742B: db $25,$15,$25,$16,$00,$40,$2c,$30,$2a,$20,$00,$20,$28,$10,$2a,$40
  743B: db $00,$40,$00,$30,$2a,$10,$2c,$15,$00,$15,$2d,$16,$f1,$8e,$3b,$20
  744B: db $38,$20,$f4,$38,$c0,$38,$80,$38,$80,$38,$80,$38,$80,$38,$80,$38
  745B: db $80,$38,$c0,$ee,$00,$40,$e4,$f5,$8c,$40,$8c,$10,$80,$20,$8c,$10
  746B: db $8c,$40,$8c,$10,$80,$20,$8c,$10,$8c,$40,$8c,$10,$80,$20,$8c,$10
  747B: db $8c,$10,$80,$30,$8c,$15,$8c,$15,$8c,$16,$8c,$40,$8c,$10,$80,$20
  748B: db $8c,$10,$8c,$40,$8c,$10,$80,$20,$8c,$10,$8c,$40,$8c,$10,$80,$20
  749B: db $8c,$10,$8c,$40,$8c,$10,$80,$20,$8c,$10,$8b,$40,$8c,$10,$80,$20
  74AB: db $8c,$10,$8c,$10,$80,$30,$8c,$15,$8c,$15,$8c,$16,$8b,$40,$8c,$10
  74BB: db $80,$20,$8c,$10,$8c,$10,$80,$30,$8c,$15,$8c,$15,$8c,$16,$8b,$40
  74CB: db $8c,$10,$80,$20,$8c,$10,$8c,$40,$8c,$10,$80,$20,$8c,$10,$8b,$20
  74DB: db $80,$10,$8c,$10,$8c,$10,$80,$20,$8c,$10,$8b,$20,$80,$20,$86,$15
  74EB: db $86,$15,$86,$16,$87,$40,$80,$c0,$e4,$fd,$1d,$1e,$18,$18,$5e,$52
  74FB: db $1f,$12,$01,$02,$02,$02,$0b,$01,$05,$02,$01,$00,$00,$00,$28,$2a
  750B: db $29,$19,$fa,$24,$26,$3b,$04,$9c,$9c,$db,$d9,$31,$64,$0c,$01,$04
  751B: db $04,$09,$03,$03,$03,$01,$00,$17,$06,$02,$a5,$08,$80,$81,$01,$94
  752B: db $7a,$fd,$00,$00,$00,$80,$82,$01,$b9,$78,$fd,$00,$00,$00,$80,$83
  753B: db $01,$74,$76,$fd,$00,$00,$00,$80,$84,$01,$f3,$79,$fd,$00,$00,$00
  754B: db $80,$85,$01,$86,$77,$fd,$00,$00,$00,$80,$86,$01,$6f,$75,$fd,$00
  755B: db $00,$00,$84,$80,$01,$3c,$7b,$09,$00,$00,$00,$84,$87,$01,$51,$7c
  756B: db $09,$00,$00,$00,$f1,$9c,$31,$28,$35,$28,$38,$28,$3d,$14,$41,$78
  757B: db $3d,$14,$00,$14,$42,$3c,$41,$28,$3f,$14,$3d,$14,$00,$14,$3f,$14
  758B: db $f4,$3f,$50,$3f,$3c,$ee,$00,$14,$31,$28,$35,$28,$38,$28,$3d,$14
  759B: db $41,$78,$3d,$14,$00,$14,$42,$3c,$41,$28,$3f,$14,$3d,$14,$3f,$14
  75AB: db $3d,$14,$f4,$3d,$78,$ee,$00,$14,$41,$28,$41,$14,$41,$14,$41,$14
  75BB: db $41,$14,$3d,$14,$3a,$14,$44,$14,$f4,$44,$78,$ee,$00,$14,$46,$28
  75CB: db $46,$14,$44,$14,$00,$14,$41,$14,$3f,$14,$3d,$14,$3a,$28,$3a,$14
  75DB: db $3d,$14,$00,$14,$3f,$14,$00,$14,$38,$14,$41,$28,$41,$14,$3f,$14
  75EB: db $00,$14,$3d,$28,$00,$14,$41,$28,$41,$14,$3f,$14,$00,$14,$3d,$28
  75FB: db $00,$14,$42,$28,$42,$14,$42,$14,$00,$14,$42,$14,$41,$14,$42,$14
  760B: db $44,$28,$44,$14,$44,$14,$00,$14,$3f,$28,$00,$14,$41,$28,$41,$14
  761B: db $3f,$14,$00,$14,$3d,$28,$00,$14,$41,$28,$41,$14,$3f,$14,$00,$14
  762B: db $3d,$28,$00,$14,$3a,$28,$3a,$14,$3d,$14,$00,$14,$3c,$14,$3a,$14
  763B: db $3c,$14,$3d,$50,$f4,$3d,$3c,$ee,$00,$14,$3a,$28,$3a,$14,$3d,$14
  764B: db $00,$14,$3c,$14,$3a,$14,$3c,$14,$3d,$50,$f4,$3d,$3c,$ee,$00,$14
  765B: db $3a,$28,$3a,$14,$3d,$14,$00,$14,$3c,$14,$3a,$14,$3c,$14,$3d,$50
  766B: db $f4,$3d,$50,$3d,$14,$ee,$ea,$6f,$75,$f1,$9c,$00,$05,$e7,$04,$f7
  767B: db $10,$26,$f7,$08,$20,$f7,$18,$20,$31,$28,$35,$28,$38,$28,$3d,$14
  768B: db $41,$78,$3d,$14,$00,$14,$42,$3c,$41,$28,$3f,$14,$3d,$14,$00,$14
  769B: db $3f,$14,$f4,$3f,$50,$3f,$3c,$ee,$00,$14,$31,$28,$35,$28,$38,$28
  76AB: db $3d,$14,$41,$78,$3d,$14,$00,$14,$42,$3c,$41,$28,$3f,$14,$3d,$14
  76BB: db $3f,$14,$3d,$14,$f4,$3d,$78,$ee,$00,$14,$41,$28,$41,$14,$41,$14
  76CB: db $41,$14,$41,$14,$3d,$14,$3a,$14,$44,$14,$f4,$44,$78,$ee,$00,$14
  76DB: db $46,$28,$46,$14,$44,$14,$00,$14,$41,$14,$3f,$14,$3d,$14,$3a,$28
  76EB: db $3a,$14,$3d,$14,$00,$14,$3f,$14,$00,$14,$38,$14,$41,$28,$41,$14
  76FB: db $3f,$14,$00,$14,$3d,$28,$00,$14,$41,$28,$41,$14,$3f,$14,$00,$14
  770B: db $3d,$28,$00,$14,$42,$28,$42,$14,$42,$14,$00,$14,$42,$14,$41,$14
  771B: db $42,$14,$44,$28,$44,$14,$44,$14,$00,$14,$3f,$28,$00,$14,$41,$28
  772B: db $41,$14,$3f,$14,$00,$14,$3d,$28,$00,$14,$41,$28,$41,$14,$3f,$14
  773B: db $00,$14,$3d,$28,$00,$14,$3a,$28,$3a,$14,$3d,$14,$00,$14,$3c,$14
  774B: db $3a,$14,$3c,$14,$3d,$50,$f4,$3d,$3c,$ee,$00,$14,$3a,$28,$3a,$14
  775B: db $3d,$14,$00,$14,$3c,$14,$3a,$14,$3c,$14,$3d,$50,$f4,$3d,$3c,$ee
  776B: db $00,$14,$3a,$28,$3a,$14,$3d,$14,$00,$14,$3c,$14,$3a,$14,$3c,$14
  777B: db $3d,$50,$f4,$3d,$50,$3d,$14,$ee,$ea,$83,$76,$f1,$9d,$25,$14,$31
  778B: db $14,$25,$14,$31,$14,$25,$14,$31,$14,$25,$14,$22,$28,$2e,$14,$22
  779B: db $14,$2e,$14,$22,$14,$2e,$14,$22,$14,$1e,$28,$2a,$14,$1e,$14,$2a
  77AB: db $14,$1e,$14,$2a,$14,$1e,$14,$20,$28,$2c,$14,$20,$14,$2c,$14,$2c
  77BB: db $14,$2c,$14,$2e,$14,$30,$14,$25,$14,$31,$14,$25,$14,$31,$14,$25
  77CB: db $14,$31,$14,$25,$14,$22,$28,$2e,$14,$22,$14,$2e,$14,$22,$14,$2e
  77DB: db $14,$22,$14,$2a,$28,$2a,$14,$2a,$14,$00,$14,$2c,$14,$2c,$14,$2c
  77EB: db $14,$31,$28,$31,$14,$31,$14,$00,$14,$31,$28,$00,$14,$2a,$50,$f4
  77FB: db $2a,$50,$ee,$29,$28,$29,$14,$29,$14,$00,$14,$29,$28,$00,$14,$2a
  780B: db $28,$2a,$14,$2a,$14,$00,$14,$2a,$28,$2a,$14,$2a,$28,$2a,$14,$2a
  781B: db $14,$00,$14,$2c,$28,$00,$14,$25,$28,$31,$14,$25,$14,$31,$14,$25
  782B: db $14,$31,$14,$25,$14,$31,$14,$25,$14,$31,$14,$25,$14,$31,$14,$25
  783B: db $14,$31,$14,$25,$14,$1e,$28,$2a,$14,$1e,$14,$2a,$14,$1e,$14,$2a
  784B: db $14,$1e,$14,$20,$28,$2c,$14,$20,$14,$2c,$14,$20,$14,$2c,$14,$20
  785B: db $14,$25,$28,$31,$14,$25,$14,$31,$14,$25,$14,$25,$14,$25,$14,$25
  786B: db $28,$31,$14,$25,$14,$31,$14,$25,$14,$31,$14,$25,$14,$1e,$28,$2a
  787B: db $14,$1e,$14,$2a,$14,$20,$14,$2c,$14,$20,$14,$31,$28,$31,$14,$31
  788B: db $14,$00,$14,$31,$28,$00,$14,$2a,$64,$2c,$28,$00,$14,$31,$28,$31
  789B: db $14,$31,$14,$00,$14,$31,$28,$00,$14,$2a,$64,$2c,$28,$00,$14,$31
  78AB: db $28,$31,$14,$31,$14,$00,$14,$31,$28,$00,$28,$ea,$86,$77,$f1,$9d
  78BB: db $00,$05,$e7,$04,$f7,$18,$0c,$25,$14,$31,$14,$25,$14,$31,$14,$25
  78CB: db $14,$31,$14,$25,$14,$22,$28,$2e,$14,$22,$14,$2e,$14,$22,$14,$2e
  78DB: db $14,$22,$14,$1e,$28,$2a,$14,$1e,$14,$2a,$14,$1e,$14,$2a,$14,$1e
  78EB: db $14,$20,$28,$2c,$14,$20,$14,$2c,$14,$2c,$14,$2c,$14,$2e,$14,$30
  78FB: db $14,$25,$14,$31,$14,$25,$14,$31,$14,$25,$14,$31,$14,$25,$14,$22
  790B: db $28,$2e,$14,$22,$14,$2e,$14,$22,$14,$2e,$14,$22,$14,$2a,$28,$2a
  791B: db $14,$2a,$14,$00,$14,$2c,$14,$2c,$14,$2c,$14,$31,$28,$31,$14,$31
  792B: db $14,$00,$14,$31,$28,$00,$14,$2a,$50,$f4,$2a,$50,$ee,$29,$28,$29
  793B: db $14,$29,$14,$00,$14,$29,$28,$00,$14,$2a,$28,$2a,$14,$2a,$14,$00
  794B: db $14,$2a,$28,$2a,$14,$2a,$28,$2a,$14,$2a,$14,$00,$14,$2c,$28,$00
  795B: db $14,$25,$28,$31,$14,$25,$14,$31,$14,$25,$14,$31,$14,$25,$14,$31
  796B: db $14,$25,$14,$31,$14,$25,$14,$31,$14,$25,$14,$31,$14,$25,$14,$1e
  797B: db $28,$2a,$14,$1e,$14,$2a,$14,$1e,$14,$2a,$14,$1e,$14,$20,$28,$2c
  798B: db $14,$20,$14,$2c,$14,$20,$14,$2c,$14,$20,$14,$25,$28,$31,$14,$25
  799B: db $14,$31,$14,$25,$14,$25,$14,$25,$14,$25,$28,$31,$14,$25,$14,$31
  79AB: db $14,$25,$14,$31,$14,$25,$14,$1e,$28,$2a,$14,$1e,$14,$2a,$14,$20
  79BB: db $14,$2c,$14,$20,$14,$31,$28,$31,$14,$31,$14,$00,$14,$31,$28,$00
  79CB: db $14,$2a,$64,$2c,$28,$00,$14,$31,$28,$31,$14,$31,$14,$00,$14,$31
  79DB: db $28,$00,$14,$2a,$64,$2c,$28,$00,$14,$31,$28,$31,$14,$31,$14,$00
  79EB: db $14,$31,$28,$00,$28,$ea,$c2,$78,$f1,$9d,$00,$50,$00,$50,$ec,$00
  79FB: db $03,$f5,$79,$00,$50,$20,$14,$20,$14,$22,$14,$24,$14,$00,$50,$00
  7A0B: db $50,$00,$50,$00,$3c,$1e,$28,$1e,$14,$1e,$14,$00,$14,$20,$14,$20
  7A1B: db $14,$20,$14,$25,$28,$25,$14,$25,$14,$00,$14,$25,$28,$00,$14,$1e
  7A2B: db $50,$f4,$1e,$50,$ee,$1d,$28,$1d,$14,$1d,$14,$00,$14,$1d,$28,$00
  7A3B: db $14,$1e,$28,$1e,$14,$1e,$14,$00,$14,$1e,$28,$1e,$14,$1e,$28,$1e
  7A4B: db $14,$1e,$14,$00,$14,$20,$28,$00,$28,$00,$50,$00,$50,$ec,$00,$06
  7A5B: db $54,$7a,$00,$50,$00,$3c,$25,$28,$25,$14,$25,$14,$00,$14,$25,$28
  7A6B: db $00,$14,$1e,$64,$20,$28,$00,$14,$25,$28,$25,$14,$25,$14,$00,$14
  7A7B: db $25,$28,$00,$14,$1e,$64,$20,$28,$00,$14,$25,$28,$25,$14,$25,$14
  7A8B: db $00,$14,$25,$28,$00,$28,$ea,$f3,$79,$f1,$9d,$00,$05,$e7,$04,$f7
  7A9B: db $18,$0c,$00,$50,$00,$50,$ec,$00,$03,$9d,$7a,$00,$50,$20,$14,$20
  7AAB: db $14,$22,$14,$24,$14,$00,$50,$00,$50,$00,$50,$00,$3c,$1e,$28,$1e
  7ABB: db $14,$1e,$14,$00,$14,$20,$14,$20,$14,$20,$14,$25,$28,$25,$14,$25
  7ACB: db $14,$00,$14,$25,$28,$00,$14,$1e,$50,$f4,$1e,$50,$ee,$1d,$28,$1d
  7ADB: db $14,$1d,$14,$00,$14,$1d,$28,$00,$14,$1e,$28,$1e,$14,$1e,$14,$00
  7AEB: db $14,$1e,$28,$1e,$14,$1e,$28,$1e,$14,$1e,$14,$00,$14,$20,$28,$00
  7AFB: db $28,$00,$50,$00,$50,$ec,$00,$06,$fc,$7a,$00,$50,$00,$3c,$25,$28
  7B0B: db $25,$14,$25,$14,$00,$14,$25,$28,$00,$14,$1e,$64,$20,$28,$00,$14
  7B1B: db $25,$28,$25,$14,$25,$14,$00,$14,$25,$28,$00,$14,$1e,$64,$20,$28
  7B2B: db $00,$14,$25,$28,$25,$14,$25,$14,$00,$14,$25,$28,$00,$28,$ea,$9d
  7B3B: db $7a,$f5,$85,$14,$85,$14,$89,$14,$85,$14,$ec,$00,$0f,$3d,$7b,$85
  7B4B: db $14,$89,$28,$89,$14,$85,$14,$85,$14,$85,$14,$85,$14,$85,$14,$85
  7B5B: db $14,$85,$14,$85,$14,$81,$14,$81,$0a,$81,$0a,$82,$14,$82,$14,$83
  7B6B: db $14,$83,$14,$85,$14,$89,$14,$85,$14,$85,$14,$89,$14,$85,$14,$81
  7B7B: db $14,$81,$0a,$81,$0a,$82,$0a,$83,$0a,$83,$0a,$83,$0a,$85,$14,$85
  7B8B: db $14,$89,$14,$85,$14,$85,$14,$85,$14,$89,$14,$85,$14,$85,$14,$85
  7B9B: db $14,$89,$14,$85,$14,$85,$14,$85,$14,$89,$14,$85,$14,$85,$14,$85
  7BAB: db $14,$89,$14,$85,$14,$85,$14,$89,$28,$89,$14,$85,$14,$85,$14,$89
  7BBB: db $14,$85,$14,$85,$14,$85,$14,$89,$14,$85,$14,$85,$14,$85,$14,$89
  7BCB: db $14,$85,$14,$85,$14,$89,$28,$89,$14,$85,$14,$85,$14,$89,$14,$85
  7BDB: db $14,$85,$14,$85,$14,$89,$14,$85,$14,$85,$14,$85,$14,$89,$14,$85
  7BEB: db $14,$85,$14,$85,$14,$81,$0a,$81,$0a,$82,$0a,$83,$0a,$85,$14,$85
  7BFB: db $14,$89,$14,$85,$14,$85,$14,$85,$14,$89,$14,$85,$14,$85,$14,$85
  7C0B: db $14,$89,$14,$85,$14,$85,$14,$89,$28,$89,$14,$85,$14,$85,$14,$89
  7C1B: db $14,$85,$14,$85,$14,$85,$14,$89,$14,$85,$14,$85,$14,$85,$14,$89
  7C2B: db $14,$85,$14,$85,$14,$89,$28,$89,$14,$85,$14,$85,$14,$89,$14,$85
  7C3B: db $14,$85,$14,$85,$14,$89,$14,$85,$14,$85,$14,$8f,$14,$8f,$14,$8f
  7C4B: db $14,$89,$50,$ea,$3c,$7b,$f5,$87,$28,$84,$14,$87,$14,$ec,$00,$0e
  7C5B: db $52,$7c,$87,$28,$84,$3c,$87,$28,$87,$14,$87,$3c,$87,$0a,$87,$0a
  7C6B: db $84,$50,$8c,$14,$8c,$14,$8c,$14,$8c,$14,$8c,$14,$8c,$14,$87,$0a
  7C7B: db $87,$0a,$87,$14,$87,$28,$84,$14,$87,$14,$ec,$00,$06,$7f,$7c,$87
  7C8B: db $14,$84,$3c,$87,$28,$87,$14,$87,$28,$84,$14,$87,$14,$87,$28,$84
  7C9B: db $14,$87,$14,$87,$14,$84,$3c,$87,$28,$87,$14,$87,$28,$84,$14,$87
  7CAB: db $14,$ec,$00,$06,$a6,$7c,$87,$14,$84,$3c,$87,$28,$87,$14,$87,$28
  7CBB: db $84,$14,$87,$14,$87,$28,$84,$14,$87,$14,$87,$14,$84,$3c,$87,$28
  7CCB: db $87,$14,$87,$28,$84,$14,$87,$14,$87,$28,$84,$14,$87,$28,$80,$3c
  7CDB: db $87,$50,$ea,$51,$7c
  ; 7CE0 a 7FFF: preenchido com $ff
