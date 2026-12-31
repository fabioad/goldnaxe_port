* Golden Axe (Sega System 16B): Tabelas da sequencia de atracao, musicas, bancos de tiles e letras do letreiro
* $028D8 a $02F5F
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 028D8
    dc.w    $4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71,$4E71; 028E8
    dc.w    $4E71,$4E71                                 ; 028F8
loc_028FC:
    dc.w    $012C,$01C2,$00F0                           ; 028FC
tabela_02902:
    dc.l    sub_00C6A
    dc.l    sub_00CAA
    dc.l    sub_00BF8
    dc.l    sub_00C1E
    dc.l    sub_00C44
loc_02916:
    dc.w    $8916,$0004,$1801,$5C05,$01C3,$1601,$1A18,$00A2; 02916
    dc.w    $1802,$2916,$033A,$0D01,$7008,$0324,$0801,$3418; 02926
    dc.w    $024B,$1403,$AC18,$0282,$1701,$5418,$01B2,$0E03; 02936
loc_02946:
    dc.w    $0000,$296A,$0000,$29BA,$0013,$0100,$0000,$2974; 02946
    dc.w    $0000,$29C4,$0014,$0055,$0000,$297E,$0000,$29CE; 02956
    dc.w    $0015,$01AB                                 ; 02966
script_0296A:
* script de 8 bytes por passo, 1 passos
    dc.w    1
    dc.b    $01,$00,$00,$02,$00,$00,$01,$C2                     ; dur 1 dx 2 dy 0 quadro 450
script_02974:
* script de 8 bytes por passo, 1 passos
    dc.w    1
    dc.b    $01,$00,$FF,$FB,$00,$00,$01,$C3                     ; dur 1 dx -5 dy 0 quadro 451
script_0297E:
* script de 8 bytes por passo, 1 passos
    dc.w    1
    dc.b    $01,$00,$FF,$FB,$00,$00,$01,$C4                     ; dur 1 dx -5 dy 0 quadro 452
script_02988:
* script de 8 bytes por passo, 6 passos
    dc.w    6
    dc.b    $04,$00,$00,$00,$00,$00,$00,$00                     ; dur 4 dx 0 dy 0 quadro 0
    dc.b    $04,$00,$00,$00,$00,$00,$02,$46                     ; dur 4 dx 0 dy 0 quadro 582
    dc.b    $03,$01,$00,$00,$FF,$FC,$02,$46                     ; dur 3 dx 0 dy -4 quadro 582
    dc.b    $04,$00,$00,$00,$FF,$F8,$02,$47                     ; dur 4 dx 0 dy -8 quadro 583
    dc.b    $03,$01,$00,$00,$FF,$F4,$02,$47                     ; dur 3 dx 0 dy -12 quadro 583
    dc.b    $03,$00,$00,$00,$FF,$F0,$02,$48                     ; dur 3 dx 0 dy -16 quadro 584
script_029BA:
* script de 8 bytes por passo, 1 passos
    dc.w    1
    dc.b    $01,$00,$00,$02,$00,$00,$01,$C2                     ; dur 1 dx 2 dy 0 quadro 450
script_029C4:
* script de 8 bytes por passo, 1 passos
    dc.w    1
    dc.b    $01,$00,$FF,$FB,$00,$00,$01,$C3                     ; dur 1 dx -5 dy 0 quadro 451
script_029CE:
* script de 8 bytes por passo, 1 passos
    dc.w    1
    dc.b    $01,$00,$FF,$FB,$00,$00,$01,$C4                     ; dur 1 dx -5 dy 0 quadro 452
loc_029D8:
    dc.b    'TWUXSVTW'                                  ; 029D8
    dc.w    $0000,$2A00,$0000,$2A10,$0000,$29F0,$0000,$2A00; 029E0
    dc.w    $01C5,$01C6,$01C7,$01C8,$01C9,$01CA,$01CB,$01CC; 029F0
    dc.w    $01CD,$01CE,$01CF,$01D0,$01D1,$01D2,$01D3,$01D4; 02A00
    dc.w    $01D5,$01D6,$01D7,$01D8,$01D9,$01DA,$01DB,$01DC; 02A10
loc_02A20:
    dc.b    ' SELECT PLAYER '                           ; 02A20
    dc.b    $00                                         ; 02A2F
loc_02A30:
    dc.w    $C1C3,$C8CB,$C0C1                           ; 02A30
loc_02A36:
    dc.w    $C0C0,$C0C0,$C2C2                           ; 02A36
loc_02A3C:
    dc.w    $0006,$577E,$0006,$5C54,$0006,$60E2,$0006,$6558; 02A3C
    dc.w    $0006,$69F4                                 ; 02A4C
loc_02A50:
    dc.w    $0102,$0203,$0301                           ; 02A50
loc_02A56:
    dc.w    $026C,$8200,$5449,$4D45,$20FF               ; 02A56
loc_02A60:
    dc.w    $0554,$8200,$4741,$4D45,$20FF               ; 02A60
loc_02A6A:
    dc.w    $054E,$8200                                 ; 02A6A
    dc.b    'ADVERTISE 1'                               ; 02A6E
    dc.b    $FF                                         ; 02A79
loc_02A7A:
    dc.w    $054E,$8200                                 ; 02A7A
    dc.b    'ADVERTISE 2'                               ; 02A7E
    dc.b    $FF                                         ; 02A89
loc_02A8A:
    dc.w    $054E,$8200                                 ; 02A8A
    dc.b    'ADVERTISE 3'                               ; 02A8E
    dc.b    $FF                                         ; 02A99
    dc.w    $054E,$8200                                 ; 02A9A
    dc.b    'ADVERTISE 4'                               ; 02A9E
    dc.b    $FF                                         ; 02AA9
loc_02AAA:
    dc.w    $0000,$2ABA,$0000,$2AF4,$0000,$2B2E,$0000,$2B68; 02AAA
    dc.w    $0000,$075A,$0000,$0710,$0000,$07AC,$0000,$07CA; 02ABA
    dc.w    $0000,$07B6,$0000,$07D0,$0000,$07C0,$0000,$07D6; 02ACA
    dc.w    $0000,$07DC,$0000,$0710,$0000,$0798,$0000,$0754; 02ADA
    dc.w    $0000,$0710,$0000,$07A2,$FFFF,$0000,$07A2,$0000; 02AEA
    dc.w    $0710,$0000,$07AC,$0000,$07CA,$0000,$07B6,$0000; 02AFA
    dc.w    $07D0,$0000,$07C0,$0000,$07D6,$0000,$07DC,$0000; 02B0A
    dc.w    $0710,$0000,$0798,$0000,$0710,$0000,$0754,$0000; 02B1A
    dc.w    $0710,$FFFF,$0000,$07A2,$0000,$075A,$0000,$0710; 02B2A
    dc.w    $0000,$07AC,$0000,$07CA,$0000,$07B6,$0000,$07D0; 02B3A
    dc.w    $0000,$07C0,$0000,$07D6,$0000,$07DC,$0000,$0710; 02B4A
    dc.w    $0000,$0798,$0000,$075A,$0000,$0710,$FFFF,$0000; 02B5A
    dc.w    $07A2,$0000,$0710,$0000,$07AC,$0000,$07CA,$0000; 02B6A
    dc.w    $07B6,$0000,$07D0,$0000,$07C0,$0000,$07D6,$0000; 02B7A
    dc.w    $07DC,$0000,$0710,$0000,$0798,$0000,$0710,$FFFF; 02B8A
loc_02B9A:
    dc.b    '  '                                        ; 02B9A
loc_02B9C:
    dc.b    'INSERT COIN  '                             ; 02B9C
loc_02BA9:
    dc.b    'INSERT MORE COIN'                          ; 02BA9
loc_02BB9:
    dc.b    '2 CREDITS 1 PLAY'                          ; 02BB9
loc_02BC9:
    dc.b    '1 PLAYER START ONLY'                       ; 02BC9
loc_02BDC:
    dc.b    '1 OR 2 PLAYER START'                       ; 02BDC
loc_02BEF:
    dc.b    '    '                                      ; 02BEF
loc_02BF3:
    dc.b    'GAME OVER    '                             ; 02BF3
loc_02C00:
    dc.b    'ROUND UP'                                  ; 02C00
loc_02C08:
    dc.b    'READY'                                     ; 02C08
loc_02C0D:
    dc.b    'PUSH 1P START'                             ; 02C0D
loc_02C1A:
    dc.b    'PUSH 2P START             '                ; 02C1A
loc_02C34:
    dc.b    'CONTINUE? '                                ; 02C34
loc_02C3E:
    dc.w    $C2C3,$C4C5,$C6C7,$C8C9,$CA00               ; 02C3E
loc_02C48:
    dc.w    $0201,$0305                                 ; 02C48
loc_02C4C:
    dc.w    $3020,$4050                                 ; 02C4C
loc_02C50:
    dc.w    $0000,$0000,$0000,$0000,$3C42,$9DA1,$A19D,$423C; 02C50
    dc.w    $7FFF,$C0FE,$7F03,$FFFE,$7FFF,$C0FF,$FFC0,$FF7F; 02C60
    dc.w    $7FFF,$C0CF,$CFC3,$FF7F,$3C3C,$6666,$66C3,$DFDF; 02C70
    dc.w    $0000,$0000,$0000,$0000,$1838,$3818,$1818,$3C3C; 02C80
    dc.w    $3CFF,$C3FF,$3E0C,$1818,$3CFF,$C37E,$FFC3,$7E3C; 02C90
    dc.w    $3CFF,$C3FF,$3E0C,$1818                     ; 02CA0
loc_02CA8:
    dc.w    $0000,$2CBC,$0000,$2CE2,$0000,$2D0A,$0000,$2D0A; 02CA8
    dc.w    $0000,$2D0A,$064A,$0800,$000D,$422E,$432E,$3139; 02CB8
    dc.w    $3839,$2E31,$2E32,$3720,$074C,$0600,$000B   ; 02CC8
    dc.b    'UENO FOREST '                              ; 02CD6
    dc.w    $064A,$0800,$000D,$422E,$432E,$3139,$3839,$2E31; 02CE2
    dc.w    $2E32,$3820,$074A,$0600,$000D               ; 02CF2
    dc.b    'TURTLE VILLAGE'                            ; 02CFC
    dc.w    $064A,$0800,$000D,$422E,$432E,$3139,$3839,$2E31; 02D0A
    dc.w    $2E32,$3920,$0750,$0600,$0007               ; 02D1A
    dc.b    'AXE CITY'                                  ; 02D24
loc_02D2C:
    dc.w    $0646,$0900,$0003,$0011,$3334,$6A6B,$2D2E,$2F30; 02D2C
    dc.w    $3132,$3334,$3536,$3738,$393A,$436C,$6D6E,$3E3F; 02D3C
    dc.b    $40                                         ; 02D4C
    dc.b    'AB2CDEFGHGIR'                              ; 02D4D
    dc.b    $6F                                         ; 02D59
    dc.w    $7071                                       ; 02D5A
    dc.b    'MNOPQ2RSTUVWXY'                            ; 02D5C
    dc.w    $6272,$7374,$5D5E,$5F60,$6132,$6263,$6465,$6667; 02D6A
    dc.w    $6869                                       ; 02D7A
loc_02D7C:
    dc.w    $0646,$0900,$0003,$0011,$292A,$2B2C,$2D2E,$2F30; 02D7C
    dc.w    $3132,$3334,$3536,$3738,$393A,$323B,$3C3D,$3E3F; 02D8C
    dc.b    $40                                         ; 02D9C
    dc.b    'AB2CDEFGHGI2JKLMNOPQ2RSTUVWXY2Z'           ; 02D9D
    dc.w    $5B5C,$5D5E,$5F60,$6132,$6263,$6465,$6667,$6869; 02DBC
loc_02DCC:
    dc.w    $0000,$3CDF,$78AD,$469C,$047A,$0258,$0000,$5BBA; 02DCC
    dc.w    $0000,$000C,$7ACF,$08AD,$068B,$7469,$7247,$0245; 02DDC
    dc.w    $0000,$0ACF,$768B,$0369,$0147,$0000,$26A9,$5386; 02DEC
    dc.w    $0000,$0ACF,$768B,$0369,$0147,$0000,$26A9,$5386; 02DFC
    dc.b    'GOLDEN AXE '                               ; 02E0C
    dc.b    $00                                         ; 02E17
loc_02E18:
    dc.w    $F2F2,$F2F2,$F2F3,$0EF4                     ; 02E18
    dc.b    $02                                         ; 02E20
    dc.b    'W A R N I N G'                             ; 02E21
    dc.w    $F2F2,$F2F4                                 ; 02E2E
    dc.b    $04                                         ; 02E32
    dc.b    ' THIS GAME IS TO BE USED ONLY IN JAPAN.'   ; 02E33
    dc.w    $F2F2                                       ; 02E5A
    dc.b    ' EXPORT,SALES,DISTRIBUTION AND/OR'         ; 02E5C
    dc.b    $F2                                         ; 02E7D
    dc.b    $F2                                         ; 02E7E
    dc.b    ' OPERATION OUTSIDE THIS AREA MAY'          ; 02E7F
    dc.b    $F2                                         ; 02E9F
    dc.b    $F2                                         ; 02EA0
    dc.b    ' CONSTITUTE A VIOLATION OF INTERNATIONAL'  ; 02EA1
    dc.b    $F2                                         ; 02EC9
    dc.b    $F2                                         ; 02ECA
    dc.b    ' LAWS ON COPYRIGHTS AND/OR INDUSTRIAL'     ; 02ECB
    dc.w    $F2F2                                       ; 02EF0
    dc.b    ' PROPERTY RIGHTS AND SUBJECT THE'          ; 02EF2
    dc.w    $F2F2                                       ; 02F12
    dc.b    ' VIOLATING PARTY TO LEGAL PROCEEDINGS.'    ; 02F14
    dc.w    $F2F2,$F2F3,$12F4                           ; 02F3A
    dc.b    $00                                         ; 02F40
    dc.b    'SEGA ENTERPRISES,LTD.'                     ; 02F41
    dc.w    $F100,$4E71,$4E71,$4E71,$4E71               ; 02F56
