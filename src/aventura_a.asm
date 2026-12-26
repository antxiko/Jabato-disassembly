; ==========================================================================
; JABATO - MSX (Dinamic) - la base de datos de la primera parte
; ==========================================================================

	org 00100h


; ===== LA CABECERA =====
DATA_cabecera:
; version 1 de DAAD
	defb 001h	; 0100
; el ordenador (4, MSX) y el idioma (1, espaniol)
	defb 041h	; 0101
; la palabra vacia, _
	defb 05fh	; 0102
; cuantos hay: objetos 24, localidades 45, mensajes 243, mensajes del sistema 63 y procesos 40
	defb 018h,02dh,0f3h,03fh,028h	; 0103
; donde esta: letras
	defw 00901h	; 0108
; donde esta: procesos
	defw 06ab9h	; 010a
; donde esta: textos de objetos
	defw 04719h	; 010c
; donde esta: textos de localidades
	defw 04f30h	; 010e
; donde esta: textos de mensajes
	defw 0442eh	; 0110
; donde esta: textos de sistema
	defw 00d72h	; 0112
; donde esta: conexiones
	defw 05037h	; 0114
; donde esta: vocabulario
	defw 00120h	; 0116
; donde esta: donde
	defw 050d9h	; 0118
; donde esta: nombres
	defw 05091h	; 011a
; donde esta: pesos
	defw 050c1h	; 011c
; donde esta: el final
	defw 06b09h	; 011e

; ===== EL VOCABULARIO: cinco letras (al reves de bits), numero y clase =====
DATA_vocabulario:
; ABAJO: verbo 6
	defb 0beh,0bdh,0beh,0b5h,0b0h,006h,000h	; 0120
; ABRE: verbo 30
	defb 0beh,0bdh,0adh,0bah,0dfh,01eh,000h	; 0127
; ABRIR: verbo 30
	defb 0beh,0bdh,0adh,0b6h,0adh,01eh,000h	; 012e
; ABRO: verbo 30
	defb 0beh,0bdh,0adh,0b0h,0dfh,01eh,000h	; 0135
; ACABA: verbo 19
	defb 0beh,0bch,0beh,0bdh,0beh,013h,000h	; 013c
; ACABO: verbo 19
	defb 0beh,0bch,0beh,0bdh,0b0h,013h,000h	; 0143
; ACERC: verbo 56
	defb 0beh,0bch,0bah,0adh,0bch,038h,000h	; 014a
; AD: verbo 66
	defb 0beh,0bbh,0dfh,0dfh,0dfh,042h,000h	; 0151
; ADELA: nombre 1
	defb 0beh,0bbh,0bah,0b3h,0beh,001h,002h	; 0158
; ADIX: nombre 88
	defb 0beh,0bbh,0b6h,0a7h,0dfh,058h,002h	; 015f
; ADOQU: nombre 59
	defb 0beh,0bbh,0b0h,0aeh,0aah,03bh,002h	; 0166
; ALCAN: verbo 15
	defb 0beh,0b3h,0bch,0beh,0b1h,00fh,000h	; 016d
; ANCIA: nombre 90
	defb 0beh,0b1h,0bch,0b6h,0beh,05ah,002h	; 0174
; ANILL: nombre 79
	defb 0beh,0b1h,0b6h,0b3h,0b3h,04fh,002h	; 017b
; ANTIP: nombre 83
	defb 0beh,0b1h,0abh,0b6h,0afh,053h,002h	; 0182
; ANTOR: nombre 50
	defb 0beh,0b1h,0abh,0b0h,0adh,032h,002h	; 0189
; APAGA: verbo 39
	defb 0beh,0afh,0beh,0b8h,0beh,027h,000h	; 0190
; APAGO: verbo 39
	defb 0beh,0afh,0beh,0b8h,0b0h,027h,000h	; 0197
; APPIA: nombre 92
	defb 0beh,0afh,0afh,0b6h,0beh,05ch,002h	; 019e
; ARENA: nombre 80
	defb 0beh,0adh,0bah,0b1h,0beh,050h,002h	; 01a5
; ARRAN: verbo 15
	defb 0beh,0adh,0adh,0beh,0b1h,00fh,000h	; 01ac
; ARRIB: verbo 5
	defb 0beh,0adh,0adh,0b6h,0bdh,005h,000h	; 01b3
; ARROJ: verbo 33
	defb 0beh,0adh,0adh,0b0h,0b5h,021h,000h	; 01ba
; ATACA: verbo 37
	defb 0beh,0abh,0beh,0bch,0beh,025h,000h	; 01c1
; ATACO: verbo 37
	defb 0beh,0abh,0beh,0bch,0b0h,025h,000h	; 01c8
; AVE: verbo 29
	defb 0beh,0a9h,0bah,0dfh,0dfh,01dh,000h	; 01cf
; AYUDA: verbo 41
	defb 0beh,0a6h,0aah,0bbh,0beh,029h,000h	; 01d6
; BAJAR: verbo 6
	defb 0bdh,0beh,0b5h,0beh,0adh,006h,000h	; 01dd
; BAJO: verbo 6
	defb 0bdh,0beh,0b5h,0b0h,0dfh,006h,000h	; 01e4
; BARCO: nombre 100
	defb 0bdh,0beh,0adh,0bch,0b0h,064h,002h	; 01eb
; BARRO: nombre 109
	defb 0bdh,0beh,0adh,0adh,0b0h,06dh,002h	; 01f2
; BEBER: verbo 59
	defb 0bdh,0bah,0bdh,0bah,0adh,03bh,000h	; 01f9
; BEBO: verbo 59
	defb 0bdh,0bah,0bdh,0b0h,0dfh,03bh,000h	; 0200
; BESAR: verbo 49
	defb 0bdh,0bah,0ach,0beh,0adh,031h,000h	; 0207
; BESO: nombre 101
	defb 0bdh,0bah,0ach,0b0h,0dfh,065h,002h	; 020e
; BUENA: nombre 73
	defb 0bdh,0aah,0bah,0b1h,0beh,049h,002h	; 0215
; BUENO: nombre 73
	defb 0bdh,0aah,0bah,0b1h,0b0h,049h,002h	; 021c
; CáRCE: nombre 80
	defb 0bch,0eah,0adh,0bch,0bah,050h,002h	; 0223
; CABRó: nombre 63
	defb 0bch,0beh,0bdh,0adh,0e7h,03fh,002h	; 022a
; CABRO: nombre 63
	defb 0bch,0beh,0bdh,0adh,0b0h,03fh,002h	; 0231
; CADAV: nombre 58
	defb 0bch,0beh,0bbh,0beh,0a9h,03ah,002h	; 0238
; CANTA: verbo 65
	defb 0bch,0beh,0b1h,0abh,0beh,041h,000h	; 023f
; CAPIT: nombre 105
	defb 0bch,0beh,0afh,0b6h,0abh,069h,002h	; 0246
; CARAV: nombre 113
	defb 0bch,0beh,0adh,0beh,0a9h,071h,002h	; 024d
; CARCE: nombre 53
	defb 0bch,0beh,0adh,0bch,0bah,035h,002h	; 0254
; CARGA: verbo 26
	defb 0bch,0beh,0adh,0b8h,0beh,01ah,000h	; 025b
; CARGO: verbo 26
	defb 0bch,0beh,0adh,0b8h,0b0h,01ah,000h	; 0262
; CASA: nombre 80
	defb 0bch,0beh,0ach,0beh,0dfh,050h,002h	; 0269
; CAZAR: verbo 15
	defb 0bch,0beh,0a5h,0beh,0adh,00fh,000h	; 0270
; CAZO: verbo 15
	defb 0bch,0beh,0a5h,0b0h,0dfh,00fh,000h	; 0277
; CELDA: nombre 80
	defb 0bch,0bah,0b3h,0bbh,0beh,050h,002h	; 027e
; CERRA: verbo 31
	defb 0bch,0bah,0adh,0adh,0beh,01fh,000h	; 0285
; CERVE: nombre 77
	defb 0bch,0bah,0adh,0a9h,0bah,04dh,002h	; 028c
; CHISQ: nombre 72
	defb 0bch,0b7h,0b6h,0ach,0aeh,048h,002h	; 0293
; CIERR: verbo 31
	defb 0bch,0b6h,0bah,0adh,0adh,01fh,000h	; 029a
; CINTU: nombre 57
	defb 0bch,0b6h,0b1h,0abh,0aah,039h,002h	; 02a1
; CIRCO: nombre 93
	defb 0bch,0b6h,0adh,0bch,0b0h,05dh,002h	; 02a8
; COÑO: nombre 63
	defb 0bch,0b0h,0e4h,0b0h,0dfh,03fh,002h	; 02af
; COBAR: nombre 63
	defb 0bch,0b0h,0bdh,0beh,0adh,03fh,002h	; 02b6
; COGER: verbo 15
	defb 0bch,0b0h,0b8h,0bah,0adh,00fh,000h	; 02bd
; COJO: verbo 15
	defb 0bch,0b0h,0b5h,0b0h,0dfh,00fh,000h	; 02c4
; COLIS: nombre 93
	defb 0bch,0b0h,0b3h,0b6h,0ach,05dh,002h	; 02cb
; COLUM: nombre 80
	defb 0bch,0b0h,0b3h,0aah,0b2h,050h,002h	; 02d2
; COMER: verbo 58
	defb 0bch,0b0h,0b2h,0bah,0adh,03ah,000h	; 02d9
; COMO: verbo 58
	defb 0bch,0b0h,0b2h,0b0h,0dfh,03ah,000h	; 02e0
; COMPR: verbo 34
	defb 0bch,0b0h,0b2h,0afh,0adh,022h,000h	; 02e7
; CONMI: nombre 75
	defb 0bch,0b0h,0b1h,0b2h,0b6h,04bh,002h	; 02ee
; CONTA: verbo 64
	defb 0bch,0b0h,0b1h,0abh,0beh,040h,000h	; 02f5
; CONTE: verbo 29
	defb 0bch,0b0h,0b1h,0abh,0bah,01dh,000h	; 02fc
; CORRE: nombre 80
	defb 0bch,0b0h,0adh,0adh,0bah,050h,002h	; 0303
; CUáLE: nombre 69
	defb 0bch,0aah,0eah,0b3h,0bah,045h,002h	; 030a
; CUALE: nombre 69
	defb 0bch,0aah,0beh,0b3h,0bah,045h,002h	; 0311
; CUENT: verbo 64
	defb 0bch,0aah,0bah,0b1h,0abh,040h,000h	; 0318
; CULO: nombre 63
	defb 0bch,0aah,0b3h,0b0h,0dfh,03fh,002h	; 031f
; DAME: verbo 43
	defb 0bbh,0beh,0b2h,0bah,0dfh,02bh,000h	; 0326
; DAR: verbo 48
	defb 0bbh,0beh,0adh,0dfh,0dfh,030h,000h	; 032d
; DARLE: verbo 48
	defb 0bbh,0beh,0adh,0b3h,0bah,030h,000h	; 0334
; DARSE: verbo 48
	defb 0bbh,0beh,0adh,0ach,0bah,030h,000h	; 033b
; DECIR: verbo 29
	defb 0bbh,0bah,0bch,0b6h,0adh,01dh,000h	; 0342
; DEJAR: verbo 16
	defb 0bbh,0bah,0b5h,0beh,0adh,010h,000h	; 0349
; DEJO: verbo 16
	defb 0bbh,0bah,0b5h,0b0h,0dfh,010h,000h	; 0350
; DELAN: nombre 1
	defb 0bbh,0bah,0b3h,0beh,0b1h,001h,002h	; 0357
; DENAR: nombre 67
	defb 0bbh,0bah,0b1h,0beh,0adh,043h,002h	; 035e
; DENTR: preposicion 253
	defb 0bbh,0bah,0b1h,0abh,0adh,0fdh,004h	; 0365
; DEREC: nombre 3
	defb 0bbh,0bah,0adh,0bah,0bch,003h,002h	; 036c
; DES: verbo 43
	defb 0bbh,0bah,0ach,0dfh,0dfh,02bh,000h	; 0373
; DESC: verbo 18
	defb 0bbh,0bah,0ach,0bch,0dfh,012h,000h	; 037a
; DESCR: verbo 18
	defb 0bbh,0bah,0ach,0bch,0adh,012h,000h	; 0381
; DIGO: verbo 29
	defb 0bbh,0b6h,0b8h,0b0h,0dfh,01dh,000h	; 0388
; DINER: nombre 67
	defb 0bbh,0b6h,0b1h,0bah,0adh,043h,002h	; 038f
; DORMI: verbo 40
	defb 0bbh,0b0h,0adh,0b2h,0b6h,028h,000h	; 0396
; DOY: verbo 48
	defb 0bbh,0b0h,0a6h,0dfh,0dfh,030h,000h	; 039d
; DRUID: nombre 90
	defb 0bbh,0adh,0aah,0b6h,0bbh,05ah,002h	; 03a4
; DUERM: verbo 40
	defb 0bbh,0aah,0bah,0adh,0b2h,028h,000h	; 03ab
; E: nombre 3
	defb 0bah,0dfh,0dfh,0dfh,0dfh,003h,002h	; 03b2
; ECHAR: verbo 21
	defb 0bah,0bch,0b7h,0beh,0adh,015h,000h	; 03b9
; ECHO: verbo 21
	defb 0bah,0bch,0b7h,0b0h,0dfh,015h,000h	; 03c0
; EDIFI: nombre 80
	defb 0bah,0bbh,0b6h,0b9h,0b6h,050h,002h	; 03c7
; EJéRC: nombre 107
	defb 0bah,0b5h,0e9h,0adh,0bch,06bh,002h	; 03ce
; EJERC: nombre 107
	defb 0bah,0b5h,0bah,0adh,0bch,06bh,002h	; 03d5
; ELEGI: verbo 15
	defb 0bah,0b3h,0bah,0b8h,0b6h,00fh,000h	; 03dc
; ELIJO: verbo 15
	defb 0bah,0b3h,0b6h,0b5h,0b0h,00fh,000h	; 03e3
; ELLO: pronombre 1
	defb 0bah,0b3h,0b3h,0b0h,0dfh,001h,006h	; 03ea
; ENCAP: nombre 69
	defb 0bah,0b1h,0bch,0beh,0afh,045h,002h	; 03f1
; ENCEN: verbo 38
	defb 0bah,0b1h,0bch,0bah,0b1h,026h,000h	; 03f8
; ENCIE: verbo 38
	defb 0bah,0b1h,0bch,0b6h,0bah,026h,000h	; 03ff
; ENFER: verbo 44
	defb 0bah,0b1h,0b9h,0bah,0adh,02ch,000h	; 0406
; ENTON: conjuncion 254
	defb 0bah,0b1h,0abh,0b0h,0b1h,0feh,005h	; 040d
; ENTRA: verbo 7
	defb 0bah,0b1h,0abh,0adh,0beh,007h,000h	; 0414
; ENTRO: verbo 7
	defb 0bah,0b1h,0abh,0adh,0b0h,007h,000h	; 041b
; ENVEN: verbo 47
	defb 0bah,0b1h,0a9h,0bah,0b1h,02fh,000h	; 0422
; ESCAP: verbo 63
	defb 0bah,0ach,0bch,0beh,0afh,03fh,000h	; 0429
; ESCLA: nombre 64
	defb 0bah,0ach,0bch,0b3h,0beh,040h,002h	; 0430
; ESCOG: verbo 15
	defb 0bah,0ach,0bch,0b0h,0b8h,00fh,000h	; 0437
; ESCOJ: verbo 15
	defb 0bah,0ach,0bch,0b0h,0b5h,00fh,000h	; 043e
; ESCON: verbo 46
	defb 0bah,0ach,0bch,0b0h,0b1h,02eh,000h	; 0445
; ESCUC: verbo 60
	defb 0bah,0ach,0bch,0aah,0bch,03ch,000h	; 044c
; ESPAR: nombre 64
	defb 0bah,0ach,0afh,0beh,0adh,040h,002h	; 0453
; ESPER: verbo 40
	defb 0bah,0ach,0afh,0bah,0adh,028h,000h	; 045a
; ESQUE: nombre 58
	defb 0bah,0ach,0aeh,0aah,0bah,03ah,002h	; 0461
; ESTE: nombre 3
	defb 0bah,0ach,0abh,0bah,0dfh,003h,002h	; 0468
; ESTER: nombre 90
	defb 0bah,0ach,0abh,0bah,0adh,05ah,002h	; 046f
; EX: verbo 20
	defb 0bah,0a7h,0dfh,0dfh,0dfh,014h,000h	; 0476
; EXAM: verbo 20
	defb 0bah,0a7h,0beh,0b2h,0dfh,014h,000h	; 047d
; EXAMI: verbo 20
	defb 0bah,0a7h,0beh,0b2h,0b6h,014h,000h	; 0484
; EXTRA: nombre 69
	defb 0bah,0a7h,0abh,0adh,0beh,045h,002h	; 048b
; FIAMB: nombre 58
	defb 0b9h,0b6h,0beh,0b2h,0bdh,03ah,002h	; 0492
; FIDEO: nombre 66
	defb 0b9h,0b6h,0bbh,0bah,0b0h,042h,002h	; 0499
; FIN: verbo 19
	defb 0b9h,0b6h,0b1h,0dfh,0dfh,013h,000h	; 04a0
; FINGI: verbo 44
	defb 0b9h,0b6h,0b1h,0b8h,0b6h,02ch,000h	; 04a7
; GLADI: nombre 64
	defb 0b8h,0b3h,0beh,0bbh,0b6h,040h,002h	; 04ae
; GOLPE: verbo 37
	defb 0b8h,0b0h,0b3h,0afh,0bah,025h,000h	; 04b5
; GRABA: verbo 25
	defb 0b8h,0adh,0beh,0bdh,0beh,019h,000h	; 04bc
; GRABO: verbo 25
	defb 0b8h,0adh,0beh,0bdh,0b0h,019h,000h	; 04c3
; GRITA: verbo 32
	defb 0b8h,0adh,0b6h,0abh,0beh,020h,000h	; 04ca
; GRITO: verbo 32
	defb 0b8h,0adh,0b6h,0abh,0b0h,020h,000h	; 04d1
; GUARD: nombre 60
	defb 0b8h,0aah,0beh,0adh,0bbh,03ch,002h	; 04d8
; HABIT: nombre 80
	defb 0b7h,0beh,0bdh,0b6h,0abh,050h,002h	; 04df
; HABLA: verbo 29
	defb 0b7h,0beh,0bdh,0b3h,0beh,01dh,000h	; 04e6
; HABLO: nombre 52
	defb 0b7h,0beh,0bdh,0b3h,0b0h,034h,002h	; 04ed
; HEBIL: nombre 57
	defb 0b7h,0bah,0bdh,0b6h,0b3h,039h,002h	; 04f4
; HOLA: nombre 73
	defb 0b7h,0b0h,0b3h,0beh,0dfh,049h,002h	; 04fb
; HUEVO: nombre 63
	defb 0b7h,0aah,0bah,0a9h,0b0h,03fh,002h	; 0502
; I: verbo 17
	defb 0b6h,0dfh,0dfh,0dfh,0dfh,011h,000h	; 0509
; IDIOT: nombre 63
	defb 0b6h,0bbh,0b6h,0b0h,0abh,03fh,002h	; 0510
; IMBEC: nombre 63
	defb 0b6h,0b2h,0bdh,0bah,0bch,03fh,002h	; 0517
; INSUL: verbo 45
	defb 0b6h,0b1h,0ach,0aah,0b3h,02dh,000h	; 051e
; INTER: preposicion 253
	defb 0b6h,0b1h,0abh,0bah,0adh,0fdh,004h	; 0525
; INVEN: verbo 17
	defb 0b6h,0b1h,0a9h,0bah,0b1h,011h,000h	; 052c
; IR: verbo 52
	defb 0b6h,0adh,0dfh,0dfh,0dfh,034h,000h	; 0533
; IRME: verbo 52
	defb 0b6h,0adh,0b2h,0bah,0dfh,034h,000h	; 053a
; IZQUI: nombre 4
	defb 0b6h,0a5h,0aeh,0aah,0b6h,004h,002h	; 0541
; JABAT: nombre 115
	defb 0b5h,0beh,0bdh,0beh,0abh,073h,002h	; 0548
; JARRA: nombre 77
	defb 0b5h,0beh,0adh,0adh,0beh,04dh,002h	; 054f
; JAULA: nombre 95
	defb 0b5h,0beh,0aah,0b3h,0beh,05fh,002h	; 0556
; JEFE: nombre 88
	defb 0b5h,0bah,0b9h,0bah,0dfh,058h,002h	; 055d
; JILIP: nombre 63
	defb 0b5h,0b6h,0b3h,0b6h,0afh,03fh,002h	; 0564
; JODER: nombre 63
	defb 0b5h,0b0h,0bbh,0bah,0adh,03fh,002h	; 056b
; JODES: nombre 63
	defb 0b5h,0b0h,0bbh,0bah,0ach,03fh,002h	; 0572
; LADRI: nombre 59
	defb 0b3h,0beh,0bbh,0adh,0b6h,03bh,002h	; 0579
; LANZA: verbo 33
	defb 0b3h,0beh,0b1h,0a5h,0beh,021h,000h	; 0580
; LANZO: verbo 33
	defb 0b3h,0beh,0b1h,0a5h,0b0h,021h,000h	; 0587
; LEVAN: verbo 61
	defb 0b3h,0bah,0a9h,0beh,0b1h,03dh,000h	; 058e
; LLAMA: verbo 32
	defb 0b3h,0b3h,0beh,0b2h,0beh,020h,000h	; 0595
; LLAMO: verbo 32
	defb 0b3h,0b3h,0beh,0b2h,0b0h,020h,000h	; 059c
; LLAVE: nombre 55
	defb 0b3h,0b3h,0beh,0a9h,0bah,037h,002h	; 05a3
; LOAD: verbo 26
	defb 0b3h,0b0h,0beh,0bbh,0dfh,01ah,000h	; 05aa
; LORO: nombre 87
	defb 0b3h,0b0h,0adh,0b0h,0dfh,057h,002h	; 05b1
; LUCHA: verbo 37
	defb 0b3h,0aah,0bch,0b7h,0beh,025h,000h	; 05b8
; LUCHO: verbo 37
	defb 0b3h,0aah,0bch,0b7h,0b0h,025h,000h	; 05bf
; LUEGO: conjuncion 254
	defb 0b3h,0aah,0bah,0b8h,0b0h,0feh,005h	; 05c6
; LUGAR: nombre 80
	defb 0b3h,0aah,0b8h,0beh,0adh,050h,002h	; 05cd
; M: verbo 18
	defb 0b2h,0dfh,0dfh,0dfh,0dfh,012h,000h	; 05d4
; MANOL: nombre 104
	defb 0b2h,0beh,0b1h,0b0h,0b3h,068h,002h	; 05db
; MARMO: nombre 80
	defb 0b2h,0beh,0adh,0b2h,0b0h,050h,002h	; 05e2
; MATA: verbo 37
	defb 0b2h,0beh,0abh,0beh,0dfh,025h,000h	; 05e9
; MATAL: verbo 37
	defb 0b2h,0beh,0abh,0beh,0b3h,025h,000h	; 05f0
; MATAR: verbo 37
	defb 0b2h,0beh,0abh,0beh,0adh,025h,000h	; 05f7
; MECHE: nombre 72
	defb 0b2h,0bah,0bch,0b7h,0bah,048h,002h	; 05fe
; MESA: nombre 110
	defb 0b2h,0bah,0ach,0beh,0dfh,06eh,002h	; 0605
; METER: verbo 23
	defb 0b2h,0bah,0abh,0bah,0adh,017h,000h	; 060c
; METO: verbo 23
	defb 0b2h,0bah,0abh,0b0h,0dfh,017h,000h	; 0613
; MIRAR: verbo 18
	defb 0b2h,0b6h,0adh,0beh,0adh,012h,000h	; 061a
; MIRO: verbo 18
	defb 0b2h,0b6h,0adh,0b0h,0dfh,012h,000h	; 0621
; MONED: nombre 67
	defb 0b2h,0b0h,0b1h,0bah,0bbh,043h,002h	; 0628
; MOVER: verbo 61
	defb 0b2h,0b0h,0a9h,0bah,0adh,03dh,000h	; 062f
; MUERT: nombre 58
	defb 0b2h,0aah,0bah,0adh,0abh,03ah,002h	; 0636
; MUEVO: verbo 61
	defb 0b2h,0aah,0bah,0a9h,0b0h,03dh,000h	; 063d
; N: nombre 1
	defb 0b1h,0dfh,0dfh,0dfh,0dfh,001h,002h	; 0644
; NOMBR: verbo 32
	defb 0b1h,0b0h,0b2h,0bdh,0adh,020h,000h	; 064b
; NORTE: nombre 1
	defb 0b1h,0b0h,0adh,0abh,0bah,001h,002h	; 0652
; O: nombre 4
	defb 0b0h,0dfh,0dfh,0dfh,0dfh,004h,002h	; 0659
; OBURR: nombre 89
	defb 0b0h,0bdh,0aah,0adh,0adh,059h,002h	; 0660
; OCULT: verbo 46
	defb 0b0h,0bch,0aah,0b3h,0abh,02eh,000h	; 0667
; OESTE: nombre 4
	defb 0b0h,0bah,0ach,0abh,0bah,004h,002h	; 066e
; OIGO: verbo 60
	defb 0b0h,0b6h,0b8h,0b0h,0dfh,03ch,000h	; 0675
; OIR: verbo 60
	defb 0b0h,0b6h,0adh,0dfh,0dfh,03ch,000h	; 067c
; PíO: nombre 86
	defb 0afh,0e8h,0b0h,0dfh,0dfh,056h,002h	; 0683
; PAGAR: verbo 57
	defb 0afh,0beh,0b8h,0beh,0adh,039h,000h	; 068a
; PAGO: verbo 57
	defb 0afh,0beh,0b8h,0b0h,0dfh,039h,000h	; 0691
; PALIZ: nombre 63
	defb 0afh,0beh,0b3h,0b6h,0a5h,03fh,002h	; 0698
; PANTE: nombre 94
	defb 0afh,0beh,0b1h,0abh,0bah,05eh,002h	; 069f
; PARAJ: nombre 114
	defb 0afh,0beh,0adh,0beh,0b5h,072h,002h	; 06a6
; PARED: nombre 70
	defb 0afh,0beh,0adh,0bah,0bbh,046h,002h	; 06ad
; PATIO: nombre 80
	defb 0afh,0beh,0abh,0b6h,0b0h,050h,002h	; 06b4
; PEDIR: verbo 43
	defb 0afh,0bah,0bbh,0b6h,0adh,02bh,000h	; 06bb
; PETAC: nombre 51
	defb 0afh,0bah,0abh,0beh,0bch,033h,002h	; 06c2
; PIDO: verbo 43
	defb 0afh,0b6h,0bbh,0b0h,0dfh,02bh,000h	; 06c9
; PIO: nombre 86
	defb 0afh,0b6h,0b0h,0dfh,0dfh,056h,002h	; 06d0
; PIQUE: nombre 116
	defb 0afh,0b6h,0aeh,0aah,0bah,074h,002h	; 06d7
; POCIó: nombre 83
	defb 0afh,0b0h,0bch,0b6h,0e7h,053h,002h	; 06de
; POCIO: nombre 83
	defb 0afh,0b0h,0bch,0b6h,0b0h,053h,002h	; 06e5
; POLVO: nombre 78
	defb 0afh,0b0h,0b3h,0a9h,0b0h,04eh,002h	; 06ec
; PONER: verbo 21
	defb 0afh,0b0h,0b1h,0bah,0adh,015h,000h	; 06f3
; PONGO: verbo 21
	defb 0afh,0b0h,0b1h,0b8h,0b0h,015h,000h	; 06fa
; PREGU: verbo 29
	defb 0afh,0adh,0bah,0b8h,0aah,01dh,000h	; 0701
; PRESO: nombre 58
	defb 0afh,0adh,0bah,0ach,0b0h,03ah,002h	; 0708
; PUERT: nombre 54
	defb 0afh,0aah,0bah,0adh,0abh,036h,002h	; 070f
; PUJAR: verbo 34
	defb 0afh,0aah,0b5h,0beh,0adh,022h,000h	; 0716
; PUTA: nombre 63
	defb 0afh,0aah,0abh,0beh,0dfh,03fh,002h	; 071d
; QUESO: nombre 84
	defb 0aeh,0aah,0bah,0ach,0b0h,054h,002h	; 0724
; QUITA: verbo 22
	defb 0aeh,0aah,0b6h,0abh,0beh,016h,000h	; 072b
; QUITO: verbo 22
	defb 0aeh,0aah,0b6h,0abh,0b0h,016h,000h	; 0732
; RAM: nombre 76
	defb 0adh,0beh,0b2h,0dfh,0dfh,04ch,002h	; 0739
; RASCA: verbo 36
	defb 0adh,0beh,0ach,0bch,0beh,024h,000h	; 0740
; RASCO: verbo 36
	defb 0adh,0beh,0ach,0bch,0b0h,024h,000h	; 0747
; RATóN: nombre 96
	defb 0adh,0beh,0abh,0e7h,0b1h,060h,002h	; 074e
; RATA: nombre 97
	defb 0adh,0beh,0abh,0beh,0dfh,061h,002h	; 0755
; RATON: nombre 96
	defb 0adh,0beh,0abh,0b0h,0b1h,060h,002h	; 075c
; REJA: nombre 111
	defb 0adh,0bah,0b5h,0beh,0dfh,06fh,002h	; 0763
; REJAS: nombre 111
	defb 0adh,0bah,0b5h,0beh,0ach,06fh,002h	; 076a
; REPET: verbo 53
	defb 0adh,0bah,0afh,0bah,0abh,035h,000h	; 0771
; REPIT: verbo 53
	defb 0adh,0bah,0afh,0b6h,0abh,035h,000h	; 0778
; RESPO: verbo 29
	defb 0adh,0bah,0ach,0afh,0b0h,01dh,000h	; 077f
; ROMPE: verbo 55
	defb 0adh,0b0h,0b2h,0afh,0bah,037h,000h	; 0786
; ROMPO: verbo 55
	defb 0adh,0b0h,0b2h,0afh,0b0h,037h,000h	; 078d
; ROPA: nombre 68
	defb 0adh,0b0h,0afh,0beh,0dfh,044h,002h	; 0794
; ROPAS: nombre 68
	defb 0adh,0b0h,0afh,0beh,0ach,044h,002h	; 079b
; ROSA: nombre 82
	defb 0adh,0b0h,0ach,0beh,0dfh,052h,002h	; 07a2
; SíGUE: verbo 42
	defb 0ach,0e8h,0b8h,0aah,0bah,02ah,000h	; 07a9
; S: nombre 2
	defb 0ach,0dfh,0dfh,0dfh,0dfh,002h,002h	; 07b0
; SACAR: verbo 24
	defb 0ach,0beh,0bch,0beh,0adh,018h,000h	; 07b7
; SACO: verbo 24
	defb 0ach,0beh,0bch,0b0h,0dfh,018h,000h	; 07be
; SALA: nombre 80
	defb 0ach,0beh,0b3h,0beh,0dfh,050h,002h	; 07c5
; SALGO: verbo 8
	defb 0ach,0beh,0b3h,0b8h,0b0h,008h,000h	; 07cc
; SALID: verbo 50
	defb 0ach,0beh,0b3h,0b6h,0bbh,032h,000h	; 07d3
; SALIR: verbo 8
	defb 0ach,0beh,0b3h,0b6h,0adh,008h,000h	; 07da
; SALTA: verbo 51
	defb 0ach,0beh,0b3h,0abh,0beh,033h,000h	; 07e1
; SALTO: verbo 51
	defb 0ach,0beh,0b3h,0abh,0b0h,033h,000h	; 07e8
; SALUD: verbo 29
	defb 0ach,0beh,0b3h,0aah,0bbh,01dh,000h	; 07ef
; SAVE: verbo 25
	defb 0ach,0beh,0a9h,0bah,0dfh,019h,000h	; 07f6
; SEGUI: verbo 42
	defb 0ach,0bah,0b8h,0aah,0b6h,02ah,000h	; 07fd
; SESTE: nombre 67
	defb 0ach,0bah,0ach,0abh,0bah,043h,002h	; 0804
; SIGUE: verbo 42
	defb 0ach,0b6h,0b8h,0aah,0bah,02ah,000h	; 080b
; SOLTA: verbo 62
	defb 0ach,0b0h,0b3h,0abh,0beh,03eh,000h	; 0812
; SUBIR: verbo 5
	defb 0ach,0aah,0bdh,0b6h,0adh,005h,000h	; 0819
; SUBO: verbo 5
	defb 0ach,0aah,0bdh,0b0h,0dfh,005h,000h	; 0820
; SUELT: verbo 62
	defb 0ach,0aah,0bah,0b3h,0abh,03eh,000h	; 0827
; SUJET: nombre 104
	defb 0ach,0aah,0b5h,0bah,0abh,068h,002h	; 082e
; SUR: nombre 2
	defb 0ach,0aah,0adh,0dfh,0dfh,002h,002h	; 0835
; TAL: nombre 73
	defb 0abh,0beh,0b3h,0dfh,0dfh,049h,002h	; 083c
; TALIS: nombre 56
	defb 0abh,0beh,0b3h,0b6h,0ach,038h,002h	; 0843
; TAURU: nombre 65
	defb 0abh,0beh,0aah,0adh,0aah,041h,002h	; 084a
; TE: nombre 85
	defb 0abh,0bah,0dfh,0dfh,0dfh,055h,002h	; 0851
; TEMPL: nombre 80
	defb 0abh,0bah,0b2h,0afh,0b3h,050h,002h	; 0858
; TEN: verbo 48
	defb 0abh,0bah,0b1h,0dfh,0dfh,030h,000h	; 085f
; TIRAR: verbo 33
	defb 0abh,0b6h,0adh,0beh,0adh,021h,000h	; 0866
; TIRO: verbo 33
	defb 0abh,0b6h,0adh,0b0h,0dfh,021h,000h	; 086d
; TOCA: verbo 65
	defb 0abh,0b0h,0bch,0beh,0dfh,041h,000h	; 0874
; TOCAR: verbo 49
	defb 0abh,0b0h,0bch,0beh,0adh,031h,000h	; 087b
; TODAS: nombre 61
	defb 0abh,0b0h,0bbh,0beh,0ach,03dh,002h	; 0882
; TODO: nombre 61
	defb 0abh,0b0h,0bbh,0b0h,0dfh,03dh,002h	; 0889
; TOMA: verbo 48
	defb 0abh,0b0h,0b2h,0beh,0dfh,030h,000h	; 0890
; TONTO: nombre 63
	defb 0abh,0b0h,0b1h,0abh,0b0h,03fh,002h	; 0897
; TRAS: conjuncion 254
	defb 0abh,0adh,0beh,0ach,0dfh,0feh,005h	; 089e
; VAMON: verbo 35
	defb 0a9h,0beh,0b2h,0b0h,0b1h,023h,000h	; 08a5
; VAMOS: verbo 35
	defb 0a9h,0beh,0b2h,0b0h,0ach,023h,000h	; 08ac
; VEN: verbo 35
	defb 0a9h,0bah,0b1h,0dfh,0dfh,023h,000h	; 08b3
; VENIR: verbo 35
	defb 0a9h,0bah,0b1h,0b6h,0adh,023h,000h	; 08ba
; VENTA: nombre 111
	defb 0a9h,0bah,0b1h,0abh,0beh,06fh,002h	; 08c1
; VENTE: verbo 35
	defb 0a9h,0bah,0b1h,0abh,0bah,023h,000h	; 08c8
; VESTí: nombre 112
	defb 0a9h,0bah,0ach,0abh,0e8h,070h,002h	; 08cf
; VESTA: nombre 81
	defb 0a9h,0bah,0ach,0abh,0beh,051h,002h	; 08d6
; VESTI: nombre 112
	defb 0a9h,0bah,0ach,0abh,0b6h,070h,002h	; 08dd
; VIENE: verbo 35
	defb 0a9h,0b6h,0bah,0b1h,0bah,023h,000h	; 08e4
; VOY: verbo 52
	defb 0a9h,0b0h,0a6h,0dfh,0dfh,034h,000h	; 08eb
; X: verbo 50
	defb 0a7h,0dfh,0dfh,0dfh,0dfh,032h,000h	; 08f2
; Y: conjuncion 254
	defb 0a6h,0dfh,0dfh,0dfh,0dfh,0feh,005h	; 08f9
; fin del vocabulario
	defb 000h	; 0900

; ===== LOS 128 TROZOS DE TEXTO QUE SE REPITEN: el bit 7 marca la ultima letra =====
DATA_trozos:
; el primero esta vacio
	defb 0ffh	; 0901
; 128: "o de "
	defb 06fh,020h,064h,065h,0a0h	; 0902
; 129: "a de "
	defb 061h,020h,064h,065h,0a0h	; 0907
; 130: " está"
	defb 020h,065h,073h,074h,095h	; 090c
; 131: "s de "
	defb 073h,020h,064h,065h,0a0h	; 0911
; 132: " la "
	defb 020h,06ch,061h,0a0h	; 0916
; 133: " el "
	defb 020h,065h,06ch,0a0h	; 091a
; 134: " te "
	defb 020h,074h,065h,0a0h	; 091e
; 135: " un "
	defb 020h,075h,06eh,0a0h	; 0922
; 136: "as "
	defb 061h,073h,0a0h	; 0926
; 137: " de"
	defb 020h,064h,0e5h	; 0929
; 138: "os "
	defb 06fh,073h,0a0h	; 092c
; 139: "es "
	defb 065h,073h,0a0h	; 092f
; 140: "ado"
	defb 061h,064h,0efh	; 0932
; 141: "ent"
	defb 065h,06eh,0f4h	; 0935
; 142: " co"
	defb 020h,063h,0efh	; 0938
; 143: "ero"
	defb 065h,072h,0efh	; 093b
; 144: "a "
	defb 061h,0a0h	; 093e
; 145: "o "
	defb 06fh,0a0h	; 0940
; 146: "e "
	defb 065h,0a0h	; 0942
; 147: "ar"
	defb 061h,0f2h	; 0944
; 148: "es"
	defb 065h,0f3h	; 0946
; 149: "er"
	defb 065h,0f2h	; 0948
; 150: "an"
	defb 061h,0eeh	; 094a
; 151: "a."
	defb 061h,0aeh	; 094c
; 152: "en"
	defb 065h,0eeh	; 094e
; 153: "al"
	defb 061h,0ech	; 0950
; 154: "as"
	defb 061h,0f3h	; 0952
; 155: "di"
	defb 064h,0e9h	; 0954
; 156: ", "
	defb 02ch,0a0h	; 0956
; 157: "or"
	defb 06fh,0f2h	; 0958
; 158: "n "
	defb 06eh,0a0h	; 095a
; 159: "id"
	defb 069h,0e4h	; 095c
; 160: "el"
	defb 065h,0ech	; 095e
; 161: "ci"
	defb 063h,0e9h	; 0960
; 162: "nt"
	defb 06eh,0f4h	; 0962
; 163: "ad"
	defb 061h,0e4h	; 0964
; 164: "s "
	defb 073h,0a0h	; 0966
; 165: ""."
	defb 022h,0aeh	; 0968
; 166: "qu"
	defb 071h,0f5h	; 096a
; 167: "l "
	defb 06ch,0a0h	; 096c
; 168: ".."
	defb 02eh,0aeh	; 096e
; 169: "y "
	defb 079h,0a0h	; 0970
; 170: "ur"
	defb 075h,0f2h	; 0972
; 171: "os"
	defb 06fh,0f3h	; 0974
; 172: "o."
	defb 06fh,0aeh	; 0976
; 173: "re"
	defb 072h,0e5h	; 0978
; 174: "am"
	defb 061h,0edh	; 097a
; 175: "ch"
	defb 063h,0e8h	; 097c
; 176: "ll"
	defb 06ch,0ech	; 097e
; 177: "te"
	defb 074h,0e5h	; 0980
; 178: "pu"
	defb 070h,0f5h	; 0982
; 179: "ón"
	defb 018h,0eeh	; 0984
; 180: "on"
	defb 06fh,0eeh	; 0986
; 181: "in"
	defb 069h,0eeh	; 0988
; 182: "ro"
	defb 072h,0efh	; 098a
; 183: "ti"
	defb 074h,0e9h	; 098c
; 184: "Es"
	defb 045h,0f3h	; 098e
; 185: "ab"
	defb 061h,0e2h	; 0990
; 186: "ri"
	defb 072h,0e9h	; 0992
; 187: "ac"
	defb 061h,0e3h	; 0994
; 188: "at"
	defb 061h,0f4h	; 0996
; 189: "tá"
	defb 074h,095h	; 0998
; 190: "tu"
	defb 074h,0f5h	; 099a
; 191: "mp"
	defb 06dh,0f0h	; 099c
; 192: "gu"
	defb 067h,0f5h	; 099e
; 193: "ed"
	defb 065h,0e4h	; 09a0
; 194: ": "
	defb 03ah,0a0h	; 09a2
; 195: "av"
	defb 061h,0f6h	; 09a4
; 196: "ir"
	defb 069h,0f2h	; 09a6
; 197: ". "
	defb 02eh,0a0h	; 09a8
; 198: "un"
	defb 075h,0eeh	; 09aa
; 199: "ol"
	defb 06fh,0ech	; 09ac
; 200: "ce"
	defb 063h,0e5h	; 09ae
; 201: "su"
	defb 073h,0f5h	; 09b0
; 202: "to"
	defb 074h,0efh	; 09b2
; 203: "um"
	defb 075h,0edh	; 09b4
; 204: "ag"
	defb 061h,0e7h	; 09b6
; 205: "ca"
	defb 063h,0e1h	; 09b8
; 206: "tr"
	defb 074h,0f2h	; 09ba
; 207: "is"
	defb 069h,0f3h	; 09bc
; 208: "pi"
	defb 070h,0e9h	; 09be
; 209: "po"
	defb 070h,0efh	; 09c0
; 210: "ra"
	defb 072h,0e1h	; 09c2
; 211: "et"
	defb 065h,0f4h	; 09c4
; 212: "om"
	defb 06fh,0edh	; 09c6
; 213: "li"
	defb 06ch,0e9h	; 09c8
; 214: "ug"
	defb 075h,0e7h	; 09ca
; 215: "Un"
	defb 055h,0eeh	; 09cc
; 216: "ev"
	defb 065h,0f6h	; 09ce
; 217: "má"
	defb 06dh,095h	; 09d0
; 218: " s"
	defb 020h,0f3h	; 09d2
; 219: "ta"
	defb 074h,0e1h	; 09d4
; 220: "de"
	defb 064h,0e5h	; 09d6
; 221: "us"
	defb 075h,0f3h	; 09d8
; 222: "Ta"
	defb 054h,0e1h	; 09da
; 223: " n"
	defb 020h,0eeh	; 09dc
; 224: "la"
	defb 06ch,0e1h	; 09de
; 225: "si"
	defb 073h,0e9h	; 09e0
; 226: "ha"
	defb 068h,0e1h	; 09e2
; 227: "cl"
	defb 063h,0ech	; 09e4
; 228: "it"
	defb 069h,0f4h	; 09e6
; 229: "mu"
	defb 06dh,0f5h	; 09e8
; 230: "vi"
	defb 076h,0e9h	; 09ea
; 231: "!""
	defb 021h,0a2h	; 09ec
; 232: ""
	defb 07fh,0ffh	; 09ee
; 233: "se"
	defb 073h,0e5h	; 09f0
; 234: "ez"
	defb 065h,0fah	; 09f2
; 235: " l"
	defb 020h,0ech	; 09f4
; 236: "ob"
	defb 06fh,0e2h	; 09f6
; 237: "cu"
	defb 063h,0f5h	; 09f8
; 238: "eb"
	defb 065h,0e2h	; 09fa
; 239: "aj"
	defb 061h,0eah	; 09fc
; 240: "co"
	defb 063h,0efh	; 09fe
; 241: " m"
	defb 020h,0edh	; 0a00
; 242: "ín"
	defb 017h,0eeh	; 0a02
; 243: " p"
	defb 020h,0f0h	; 0a04
; 244: "do"
	defb 064h,0efh	; 0a06
; 245: "lu"
	defb 06ch,0f5h	; 0a08
; 246: "ni"
	defb 06eh,0e9h	; 0a0a
; 247: "bu"
	defb 062h,0f5h	; 0a0c
; 248: "ec"
	defb 065h,0e3h	; 0a0e
; 249: "le"
	defb 06ch,0e5h	; 0a10
; 250: "fi"
	defb 066h,0e9h	; 0a12
; 251: "ig"
	defb 069h,0e7h	; 0a14
; 252: "En"
	defb 045h,0eeh	; 0a16
; 253: "ru"
	defb 072h,0f5h	; 0a18
; 254: "hu"
	defb 068h,0f5h	; 0a1a
; 255: "."
	defb 02eh,0ffh	; 0a1c

; ===== LOS MENSAJES DEL SISTEMA: los textos, con los bits al reves =====
DATA_mensajes_del_sistema_0:
; sistema 0: No se vé nada.
	defb 0b1h,090h,0dfh,08ch,09ah,0dfh,089h,0e9h,0dfh,091h,09eh,09bh,09eh,0d1h,0f5h	; 0a1e
; sistema 1: / Aquí hay 
	defb 0f2h,0beh,08eh,08ah,0e8h,0dfh,097h,09eh,086h,0dfh,0f5h	; 0a2d
; sistema 2: 
	defb 0f5h	; 0a38
; sistema 3: ir al 
	defb 096h,08dh,0dfh,09eh,093h,0dfh,0f5h	; 0a39
; sistema 4: . 
	defb 0d1h,0dfh,0f5h	; 0a40
; sistema 5: 
	defb 0f5h	; 0a43
; sistema 6: / No es necesario para jugar la aventura. / 
	defb 0f2h,0b1h,090h,0dfh,09ah,08ch,0dfh,091h,09ah,09ch,09ah,08ch,09eh,08dh,096h,090h	; 0a44
	defb 0dfh,08fh,09eh,08dh,09eh,0dfh,095h,08ah,098h,09eh,08dh,0dfh,093h,09eh,0dfh,09eh	; 0a54
	defb 089h,09ah,091h,08bh,08ah,08dh,09eh,0d1h,0f2h,0f5h	; 0a64
; sistema 7: No puedes 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,0f5h	; 0a6e
; sistema 8: No puedes hacerlo.
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,097h,09eh,09ch,09ah,08dh,093h	; 0a79
	defb 090h,0d1h,0f5h	; 0a89
; sistema 9: Tienes 
	defb 0abh,096h,09ah,091h,09ah,08ch,0dfh,0f5h	; 0a8c
; sistema 10: No tienes nada.
	defb 0b1h,090h,0dfh,08bh,096h,09ah,091h,09ah,08ch,0dfh,091h,09eh,09bh,09eh,0d1h,0f5h	; 0a94
; sistema 11: Tienes puesto 
	defb 0abh,096h,09ah,091h,09ah,08ch,0dfh,08fh,08ah,09ah,08ch,08bh,090h,0dfh,0f5h	; 0aa4
; sistema 12: ¿Estás seguro?
	defb 0edh,0bah,08ch,08bh,0eah,08ch,0dfh,08ch,09ah,098h,08ah,08dh,090h,0c0h,0f5h	; 0ab3
; sistema 13: ¿Vas a jugar otra vez?
	defb 0edh,0a9h,09eh,08ch,0dfh,09eh,0dfh,095h,08ah,098h,09eh,08dh,0dfh,090h,08bh,08dh	; 0ac2
	defb 09eh,0dfh,089h,09ah,085h,0c0h,0f5h	; 0ad2
; sistema 14: Adiós...
	defb 0beh,09bh,096h,0e7h,08ch,0d1h,0d1h,0d1h,0f5h	; 0ad9
; sistema 15: Vale. / 
	defb 0a9h,09eh,093h,09ah,0d1h,0f2h,0f5h	; 0ae2
; sistema 16: 
	defb 0f5h	; 0ae9
; sistema 17: Has hecho 
	defb 0b7h,09eh,08ch,0dfh,097h,09ah,09ch,097h,090h,0dfh,0f5h	; 0aea
; sistema 18: jugada
	defb 0dfh,095h,08ah,098h,09eh,09bh,09eh,0f5h	; 0af5
; sistema 19: s
	defb 08ch,0f5h	; 0afd
; sistema 20: . / 
	defb 0d1h,0f2h,0f5h	; 0aff
; sistema 21: 
	defb 0f5h	; 0b02
; sistema 22: 
	defb 0f5h	; 0b03
; sistema 23: No lo llevas puesto.
	defb 0b1h,090h,0dfh,093h,090h,0dfh,093h,093h,09ah,089h,09eh,08ch,0dfh,08fh,08ah,09ah	; 0b04
	defb 08ch,08bh,090h,0d1h,0f5h	; 0b14
; sistema 24: No puedes. Llevas _.
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0d1h,0dfh,0b3h,093h,09ah,089h,09eh	; 0b19
	defb 08ch,0dfh,0a0h,0d1h,0f5h	; 0b29
; sistema 25: Ya tenías _.
	defb 0a6h,09eh,0dfh,08bh,09ah,091h,0e8h,09eh,08ch,0dfh,0a0h,0d1h,0f5h	; 0b2e
; sistema 26: ¡Aquí no hay de eso!
	defb 0eeh,0beh,08eh,08ah,0e8h,0dfh,091h,090h,0dfh,097h,09eh,086h,0dfh,09bh,09ah,0dfh	; 0b3b
	defb 09ah,08ch,090h,0deh,0f5h	; 0b4b
; sistema 27: Ya no puedes llevar más trastos.
	defb 0a6h,09eh,0dfh,091h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,093h,093h,09ah	; 0b50
	defb 089h,09eh,08dh,0dfh,092h,0eah,08ch,0dfh,08bh,08dh,09eh,08ch,08bh,090h,08ch,0d1h	; 0b60
	defb 0f5h	; 0b70
; sistema 28: Pero... ¡si no lo tienes!
	defb 0afh,09ah,08dh,090h,0d1h,0d1h,0d1h,0dfh,0eeh,08ch,096h,0dfh,091h,090h,0dfh,093h	; 0b71
	defb 090h,0dfh,08bh,096h,09ah,091h,09ah,08ch,0deh,0f5h	; 0b81
; sistema 29: Ya llevabas _.
	defb 0a6h,09eh,0dfh,093h,093h,09ah,089h,09eh,09dh,09eh,08ch,0dfh,0a0h,0d1h,0f5h	; 0b8b
; sistema 30: S
	defb 0ach,0f5h	; 0b9a
; sistema 31: N
	defb 0b1h,0f5h	; 0b9c
; sistema 32: (más...)
	defb 0dfh,0d7h,092h,0eah,08ch,0d1h,0d1h,0d1h,0d6h,0f5h	; 0b9e
; sistema 33: / > 
	defb 0f2h,0c1h,0dfh,0f5h	; 0ba8
; sistema 34: 
	defb 0f5h	; 0bac
; sistema 35: 
	defb 0f5h	; 0bad
; sistema 36: / Has cogido _.
	defb 0f2h,0b7h,09eh,08ch,0dfh,09ch,090h,098h,096h,09bh,090h,0dfh,0a0h,0d1h,0f5h	; 0bae
; sistema 37: / Te has puesto _.
	defb 0f2h,0abh,09ah,0dfh,097h,09eh,08ch,0dfh,08fh,08ah,09ah,08ch,08bh,090h,0dfh,0a0h	; 0bbd
	defb 0d1h,0f5h	; 0bcd
; sistema 38: / Te has quitado _.
	defb 0f2h,0abh,09ah,0dfh,097h,09eh,08ch,0dfh,08eh,08ah,096h,08bh,09eh,09bh,090h,0dfh	; 0bcf
	defb 0a0h,0d1h,0f5h	; 0bdf
; sistema 39: / Has dejado _.
	defb 0f2h,0b7h,09eh,08ch,0dfh,09bh,09ah,095h,09eh,09bh,090h,0dfh,0a0h,0d1h,0f5h	; 0be2
; sistema 40: No te puedes poner _.
	defb 0b1h,090h,0dfh,08bh,09ah,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,08fh,090h,091h	; 0bf1
	defb 09ah,08dh,0dfh,0a0h,0d1h,0f5h	; 0c01
; sistema 41: No puedes quitarte _.
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,08eh,08ah,096h,08bh,09eh,08dh	; 0c07
	defb 08bh,09ah,0dfh,0a0h,0d1h,0f5h	; 0c17
; sistema 42: No te puedes quitar _, porque tienes las manos llenas.
	defb 0b1h,090h,0dfh,08bh,09ah,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,08eh,08ah,096h	; 0c1d
	defb 08bh,09eh,08dh,0dfh,0a0h,0d3h,0dfh,08fh,090h,08dh,08eh,08ah,09ah,0dfh,08bh,096h	; 0c2d
	defb 09ah,091h,09ah,08ch,0dfh,093h,09eh,08ch,0dfh,092h,09eh,091h,090h,08ch,0dfh,093h	; 0c3d
	defb 093h,09ah,091h,09eh,08ch,0d1h,0f5h	; 0c4d
; sistema 43: / @ pesa demasiado.
	defb 0f2h,0bfh,0dfh,08fh,09ah,08ch,09eh,0dfh,09bh,09ah,092h,09eh,08ch,096h,09eh,09bh	; 0c54
	defb 090h,0d1h,0f5h	; 0c64
; sistema 44: @ está en 
	defb 0bfh,0dfh,09ah,08ch,08bh,0eah,0dfh,09ah,091h,0dfh,0f5h	; 0c67
; sistema 45: / @ no está en 
	defb 0f2h,0bfh,0dfh,091h,090h,0dfh,09ah,08ch,08bh,0eah,0dfh,09ah,091h,0dfh,0f5h	; 0c72
; sistema 46: , 
	defb 0d3h,0dfh,0f5h	; 0c81
; sistema 47: y 
	defb 0dfh,086h,0dfh,0f5h	; 0c84
; sistema 48: . / 
	defb 0d1h,0f2h,0f5h	; 0c88
; sistema 49: No tienes _.
	defb 0b1h,090h,0dfh,08bh,096h,09ah,091h,09ah,08ch,0dfh,0a0h,0d1h,0f5h	; 0c8b
; sistema 50: @ no lo llevas.
	defb 0bfh,0dfh,091h,090h,0dfh,093h,090h,0dfh,093h,093h,09ah,089h,09eh,08ch,0d1h,0f5h	; 0c98
; sistema 51: . / 
	defb 0d1h,0f2h,0f5h	; 0ca8
; sistema 52: No hay nada de eso en 
	defb 0b1h,090h,0dfh,097h,09eh,086h,0dfh,091h,09eh,09bh,09eh,0dfh,09bh,09ah,0dfh,09ah	; 0cab
	defb 08ch,090h,0dfh,09ah,091h,0dfh,0f5h	; 0cbb
; sistema 53: 
	defb 0f5h	; 0cc2
; sistema 54: C
	defb 0bch,0f5h	; 0cc3
; sistema 55: D
	defb 0bbh,0f5h	; 0cc5
; sistema 56: Disco no preparado. Pulsa una tecla para repetir. / 
	defb 0bbh,096h,08ch,09ch,090h,0dfh,091h,090h,0dfh,08fh,08dh,09ah,08fh,09eh,08dh,09eh	; 0cc7
	defb 09bh,090h,0d1h,0dfh,0afh,08ah,093h,08ch,09eh,0dfh,08ah,091h,09eh,0dfh,08bh,09ah	; 0cd7
	defb 09ch,093h,09eh,0dfh,08fh,09eh,08dh,09eh,0dfh,08dh,09ah,08fh,09ah,08bh,096h,08dh	; 0ce7
	defb 0d1h,0f2h,0f5h	; 0cf7
; sistema 57: Error de entrada/salida. / 
	defb 0bah,08dh,08dh,090h,08dh,0dfh,09bh,09ah,0dfh,09ah,091h,08bh,08dh,09eh,09bh,09eh	; 0cfa
	defb 0d0h,08ch,09eh,093h,096h,09bh,09eh,0d1h,0f2h,0f5h	; 0d0a
; sistema 58: Disco lleno. / 
	defb 0bbh,096h,08ch,09ch,090h,0dfh,093h,093h,09ah,091h,090h,0d1h,0f2h,0f5h	; 0d14
; sistema 59: Nombre erróneo. / 
	defb 0b1h,090h,092h,09dh,08dh,09ah,0dfh,09ah,08dh,08dh,0e7h,091h,09ah,090h,0d1h,0f2h	; 0d22
	defb 0f5h	; 0d32
; sistema 60: Nombre del fichero:
	defb 0b1h,090h,092h,09dh,08dh,09ah,0dfh,09bh,09ah,093h,0dfh,099h,096h,09ch,097h,09ah	; 0d33
	defb 08dh,090h,0c5h,0f5h	; 0d43
; sistema 61: Prepara la cinta... / 
	defb 0afh,08dh,09ah,08fh,09eh,08dh,09eh,0dfh,093h,09eh,0dfh,09ch,096h,091h,08bh,09eh	; 0d47
	defb 0d1h,0d1h,0d1h,0f2h,0f5h	; 0d57
; sistema 62: ¿Cinta o Disco? (C/D)
	defb 0edh,0bch,096h,091h,08bh,09eh,0dfh,090h,0dfh,0bbh,096h,08ch,09ch,090h,0c0h,0dfh	; 0d5c
	defb 0d7h,0bch,0d0h,0bbh,0d6h,0f5h	; 0d6c

; ===== LOS MENSAJES DEL SISTEMA: donde esta cada texto =====
DATA_mensajes_del_sistema:
; donde empieza cada uno
	defw 00a1eh,00a2dh,00a38h,00a39h,00a40h,00a43h,00a44h,00a6eh	; 0d72
	defw 00a79h,00a8ch,00a94h,00aa4h,00ab3h,00ac2h,00ad9h,00ae2h	; 0d82
	defw 00ae9h,00aeah,00af5h,00afdh,00affh,00b02h,00b03h,00b04h	; 0d92
	defw 00b19h,00b2eh,00b3bh,00b50h,00b71h,00b8bh,00b9ah,00b9ch	; 0da2
	defw 00b9eh,00ba8h,00bach,00badh,00baeh,00bbdh,00bcfh,00be2h	; 0db2
	defw 00bf1h,00c07h,00c1dh,00c54h,00c67h,00c72h,00c81h,00c84h	; 0dc2
	defw 00c88h,00c8bh,00c98h,00ca8h,00cabh,00cc2h,00cc3h,00cc5h	; 0dd2
	defw 00cc7h,00cfah,00d14h,00d22h,00d33h,00d47h,00d5ch	; 0de2

; ===== LOS MENSAJES: los textos, con los bits al reves =====
DATA_mensajes_0:
; mensaje 0: No ves nada especial.
	defb 0b1h,090h,0dfh,089h,09ah,08ch,0dfh,091h,09eh,09bh,09eh,0dfh,09ah,08ch,08fh,09ah	; 0df0
	defb 09ch,096h,09eh,093h,0d1h,0f5h	; 0e00
; mensaje 1: Ya lo estaba.
	defb 0a6h,09eh,0dfh,093h,090h,0dfh,09ah,08ch,08bh,09eh,09dh,09eh,0d1h,0f5h	; 0e06
; mensaje 2: Da una fuerte luz parpadeante y mucho humo.
	defb 0bbh,09eh,0dfh,08ah,091h,09eh,0dfh,099h,08ah,09ah,08dh,08bh,09ah,0dfh,093h,08ah	; 0e14
	defb 085h,0dfh,08fh,09eh,08dh,08fh,09eh,09bh,09ah,09eh,091h,08bh,09ah,0dfh,086h,0dfh	; 0e24
	defb 092h,08ah,09ch,097h,090h,0dfh,097h,08ah,092h,090h,0d1h,0f5h	; 0e34
; mensaje 3: / El carcelero se acerca a vigilar lo que haces.
	defb 0f2h,0bah,093h,0dfh,09ch,09eh,08dh,09ch,09ah,093h,09ah,08dh,090h,0dfh,08ch,09ah	; 0e40
	defb 0dfh,09eh,09ch,09ah,08dh,09ch,09eh,0dfh,09eh,0dfh,089h,096h,098h,096h,093h,09eh	; 0e50
	defb 08dh,0dfh,093h,090h,0dfh,08eh,08ah,09ah,0dfh,097h,09eh,09ch,09ah,08ch,0d1h,0f5h	; 0e60
; mensaje 4: El carcelero dice: "
	defb 0bah,093h,0dfh,09ch,09eh,08dh,09ch,09ah,093h,09ah,08dh,090h,0dfh,09bh,096h,09ch	; 0e70
	defb 09ah,0c5h,0dfh,0ddh,0f5h	; 0e80
; mensaje 5: ¡Cállate de una vez, hommo hispánicus!"
	defb 0eeh,0bch,0eah,093h,093h,09eh,08bh,09ah,0dfh,09bh,09ah,0dfh,08ah,091h,09eh,0dfh	; 0e85
	defb 089h,09ah,085h,0d3h,0dfh,097h,090h,092h,092h,090h,0dfh,097h,096h,08ch,08fh,0eah	; 0e95
	defb 091h,096h,09ch,08ah,08ch,0deh,0ddh,0f5h	; 0ea5
; mensaje 6: ¡Eres un paliza!"
	defb 0eeh,0bah,08dh,09ah,08ch,0dfh,08ah,091h,0dfh,08fh,09eh,093h,096h,085h,09eh,0deh	; 0ead
	defb 0ddh,0f5h	; 0ebd
; mensaje 7: No te entiendo".
	defb 0b1h,090h,0dfh,08bh,09ah,0dfh,09ah,091h,08bh,096h,09ah,091h,09bh,090h,0ddh,0d1h	; 0ebf
	defb 0f5h	; 0ecf
; mensaje 8: Tus deseos no son mis ordenes".
	defb 0abh,08ah,08ch,0dfh,09bh,09ah,08ch,09ah,090h,08ch,0dfh,091h,090h,0dfh,08ch,090h	; 0ed0
	defb 091h,0dfh,092h,096h,08ch,0dfh,090h,08dh,09bh,09ah,091h,09ah,08ch,0ddh,0d1h,0f5h	; 0ee0
; mensaje 9: Puedes ponerte _ cuando quieras.
	defb 0afh,08ah,09ah,09bh,09ah,08ch,0dfh,08fh,090h,091h,09ah,08dh,08bh,09ah,0dfh,0a0h	; 0ef0
	defb 0dfh,09ch,08ah,09eh,091h,09bh,090h,0dfh,08eh,08ah,096h,09ah,08dh,09eh,08ch,0d1h	; 0f00
	defb 0f5h	; 0f10
; mensaje 10: @ no tiene nada de especial.
	defb 0bfh,0dfh,091h,090h,0dfh,08bh,096h,09ah,091h,09ah,0dfh,091h,09eh,09bh,09eh,0dfh	; 0f11
	defb 09bh,09ah,0dfh,09ah,08ch,08fh,09ah,09ch,096h,09eh,093h,0d1h,0f5h	; 0f21
; mensaje 11: Puedes meter cosas en _.
	defb 0afh,08ah,09ah,09bh,09ah,08ch,0dfh,092h,09ah,08bh,09ah,08dh,0dfh,09ch,090h,08ch	; 0f2e
	defb 09eh,08ch,0dfh,09ah,091h,0dfh,0a0h,0d1h,0f5h	; 0f3e
; mensaje 12: La puerta está cerrada.
	defb 0b3h,09eh,0dfh,08fh,08ah,09ah,08dh,08bh,09eh,0dfh,09ah,08ch,08bh,0eah,0dfh,09ch	; 0f47
	defb 09ah,08dh,08dh,09eh,09bh,09eh,0d1h,0f5h	; 0f57
; mensaje 13: La puerta está abierta.
	defb 0b3h,09eh,0dfh,08fh,08ah,09ah,08dh,08bh,09eh,0dfh,09ah,08ch,08bh,0eah,0dfh,09eh	; 0f5f
	defb 09dh,096h,09ah,08dh,08bh,09eh,0d1h,0f5h	; 0f6f
; mensaje 14: Cautelosamente y con mucha desconfianza el carcelero se acerca.
	defb 0bch,09eh,08ah,08bh,09ah,093h,090h,08ch,09eh,092h,09ah,091h,08bh,09ah,0dfh,086h	; 0f77
	defb 0dfh,09ch,090h,091h,0dfh,092h,08ah,09ch,097h,09eh,0dfh,09bh,09ah,08ch,09ch,090h	; 0f87
	defb 091h,099h,096h,09eh,091h,085h,09eh,0dfh,09ah,093h,0dfh,09ch,09eh,08dh,09ch,09ah	; 0f97
	defb 093h,09ah,08dh,090h,0dfh,08ch,09ah,0dfh,09eh,09ch,09ah,08dh,09ch,09eh,0d1h,0f5h	; 0fa7
; mensaje 15: Intrigado, pero codicioso, el carcelero lo coge y se pone a observarlo.
	defb 0b6h,091h,08bh,08dh,096h,098h,09eh,09bh,090h,0d3h,0dfh,08fh,09ah,08dh,090h,0dfh	; 0fb7
	defb 09ch,090h,09bh,096h,09ch,096h,090h,08ch,090h,0d3h,0dfh,09ah,093h,0dfh,09ch,09eh	; 0fc7
	defb 08dh,09ch,09ah,093h,09ah,08dh,090h,0dfh,093h,090h,0dfh,09ch,090h,098h,09ah,0dfh	; 0fd7
	defb 086h,0dfh,08ch,09ah,0dfh,08fh,090h,091h,09ah,0dfh,09eh,0dfh,090h,09dh,08ch,09ah	; 0fe7
	defb 08dh,089h,09eh,08dh,093h,090h,0d1h,0f5h	; 0ff7
; mensaje 16: Mi nombre no te interesa. Cállate o te arrepentirás".
	defb 0b2h,096h,0dfh,091h,090h,092h,09dh,08dh,09ah,0dfh,091h,090h,0dfh,08bh,09ah,0dfh	; 0fff
	defb 096h,091h,08bh,09ah,08dh,09ah,08ch,09eh,0d1h,0dfh,0bch,0eah,093h,093h,09eh,08bh	; 100f
	defb 09ah,0dfh,090h,0dfh,08bh,09ah,0dfh,09eh,08dh,08dh,09ah,08fh,09ah,091h,08bh,096h	; 101f
	defb 08dh,0eah,08ch,0ddh,0d1h,0f5h	; 102f
; mensaje 17: No está aquí.
	defb 0b1h,090h,0dfh,09ah,08ch,08bh,0eah,0dfh,09eh,08eh,08ah,0e8h,0d1h,0f5h	; 1035
; mensaje 18: Acabas de cometer un carcelericidio. 
	defb 0beh,09ch,09eh,09dh,09eh,08ch,0dfh,09bh,09ah,0dfh,09ch,090h,092h,09ah,08bh,09ah	; 1043
	defb 08dh,0dfh,08ah,091h,0dfh,09ch,09eh,08dh,09ch,09ah,093h,09ah,08dh,096h,09ch,096h	; 1053
	defb 09bh,096h,090h,0d1h,0dfh,0f5h	; 1063
; mensaje 19: Las llaves caen tintineando (plink-piticlín) a su lado.
	defb 0b3h,09eh,08ch,0dfh,093h,093h,09eh,089h,09ah,08ch,0dfh,09ch,09eh,09ah,091h,0dfh	; 1069
	defb 08bh,096h,091h,08bh,096h,091h,09ah,09eh,091h,09bh,090h,0dfh,0d7h,08fh,093h,096h	; 1079
	defb 091h,094h,0d2h,08fh,096h,08bh,096h,09ch,093h,0e8h,091h,0d6h,0dfh,09eh,0dfh,08ch	; 1089
	defb 08ah,0dfh,093h,09eh,09bh,090h,0d1h,0f5h	; 1099
; mensaje 20: Especifica con quién quieres hablar.
	defb 0bah,08ch,08fh,09ah,09ch,096h,099h,096h,09ch,09eh,0dfh,09ch,090h,091h,0dfh,08eh	; 10a1
	defb 08ah,096h,0e9h,091h,0dfh,08eh,08ah,096h,09ah,08dh,09ah,08ch,0dfh,097h,09eh,09dh	; 10b1
	defb 093h,09eh,08dh,0d1h,0f5h	; 10c1
; mensaje 21: No me insultes, cabrito".
	defb 0b1h,090h,0dfh,092h,09ah,0dfh,096h,091h,08ch,08ah,093h,08bh,09ah,08ch,0d3h,0dfh	; 10c6
	defb 09ch,09eh,09dh,08dh,096h,08bh,090h,0ddh,0d1h,0f5h	; 10d6
; mensaje 22: / Aburrido de observarte, el carcelero se aleja de nuevo.
	defb 0f2h,0beh,09dh,08ah,08dh,08dh,096h,09bh,090h,0dfh,09bh,09ah,0dfh,090h,09dh,08ch	; 10e0
	defb 09ah,08dh,089h,09eh,08dh,08bh,09ah,0d3h,0dfh,09ah,093h,0dfh,09ch,09eh,08dh,09ch	; 10f0
	defb 09ah,093h,09ah,08dh,090h,0dfh,08ch,09ah,0dfh,09eh,093h,09ah,095h,09eh,0dfh,09bh	; 1100
	defb 09ah,0dfh,091h,08ah,09ah,089h,090h,0d1h,0f5h	; 1110
; mensaje 23: Usando el cinturón como un lazo, consigues coger _.
	defb 0aah,08ch,09eh,091h,09bh,090h,0dfh,09ah,093h,0dfh,09ch,096h,091h,08bh,08ah,08dh	; 1119
	defb 0e7h,091h,0dfh,09ch,090h,092h,090h,0dfh,08ah,091h,0dfh,093h,09eh,085h,090h,0d3h	; 1129
	defb 0dfh,09ch,090h,091h,08ch,096h,098h,08ah,09ah,08ch,0dfh,09ch,090h,098h,09ah,08dh	; 1139
	defb 0dfh,0a0h,0d1h,0f5h	; 1149
; mensaje 24: Lo siento, no puedo llevarte hasta allí.
	defb 0b3h,090h,0dfh,08ch,096h,09ah,091h,08bh,090h,0d3h,0dfh,091h,090h,0dfh,08fh,08ah	; 114d
	defb 09ah,09bh,090h,0dfh,093h,093h,09ah,089h,09eh,08dh,08bh,09ah,0dfh,097h,09eh,08ch	; 115d
	defb 08bh,09eh,0dfh,09eh,093h,093h,0e8h,0d1h,0f5h	; 116d
; mensaje 25: Es el ejército cartaginés, fuertemente armado, con la moral muy alta y que cuenta además con los pesos pesados de sus elefantes.
	defb 0bah,08ch,0dfh,09ah,093h,0dfh,09ah,095h,0e9h,08dh,09ch,096h,08bh,090h,0dfh,09ch	; 1176
	defb 09eh,08dh,08bh,09eh,098h,096h,091h,0e9h,08ch,0d3h,0dfh,099h,08ah,09ah,08dh,08bh	; 1186
	defb 09ah,092h,09ah,091h,08bh,09ah,0dfh,09eh,08dh,092h,09eh,09bh,090h,0d3h,0dfh,09ch	; 1196
	defb 090h,091h,0dfh,093h,09eh,0dfh,092h,090h,08dh,09eh,093h,0dfh,092h,08ah,086h,0dfh	; 11a6
	defb 09eh,093h,08bh,09eh,0dfh,086h,0dfh,08eh,08ah,09ah,0dfh,09ch,08ah,09ah,091h,08bh	; 11b6
	defb 09eh,0dfh,09eh,09bh,09ah,092h,0eah,08ch,0dfh,09ch,090h,091h,0dfh,093h,090h,08ch	; 11c6
	defb 0dfh,08fh,09ah,08ch,090h,08ch,0dfh,08fh,09ah,08ch,09eh,09bh,090h,08ch,0dfh,09bh	; 11d6
	defb 09ah,0dfh,08ch,08ah,08ch,0dfh,09ah,093h,09ah,099h,09eh,091h,08bh,09ah,08ch,0d1h	; 11e6
	defb 0f5h	; 11f6
; mensaje 26: Lo examinas con atención, pero no te revela nada importante.
	defb 0b3h,090h,0dfh,09ah,087h,09eh,092h,096h,091h,09eh,08ch,0dfh,09ch,090h,091h,0dfh	; 11f7
	defb 09eh,08bh,09ah,091h,09ch,096h,0e7h,091h,0d3h,0dfh,08fh,09ah,08dh,090h,0dfh,091h	; 1207
	defb 090h,0dfh,08bh,09ah,0dfh,08dh,09ah,089h,09ah,093h,09eh,0dfh,091h,09eh,09bh,09eh	; 1217
	defb 0dfh,096h,092h,08fh,090h,08dh,08bh,09eh,091h,08bh,09ah,0d1h,0f5h	; 1227
; mensaje 27: Has tirado _.
	defb 0b7h,09eh,08ch,0dfh,08bh,096h,08dh,09eh,09bh,090h,0dfh,0a0h,0d1h,0f5h	; 1234
; mensaje 28: Se le ha caído el precioso talismán al suelo.
	defb 0ach,09ah,0dfh,093h,09ah,0dfh,097h,09eh,0dfh,09ch,09eh,0e8h,09bh,090h,0dfh,09ah	; 1242
	defb 093h,0dfh,08fh,08dh,09ah,09ch,096h,090h,08ch,090h,0dfh,08bh,09eh,093h,096h,08ch	; 1252
	defb 092h,0eah,091h,0dfh,09eh,093h,0dfh,08ch,08ah,09ah,093h,090h,0d1h,0f5h	; 1262
; mensaje 29: El carcelero se acerca, con cara de pocos amigos, a ver qué quieres.
	defb 0bah,093h,0dfh,09ch,09eh,08dh,09ch,09ah,093h,09ah,08dh,090h,0dfh,08ch,09ah,0dfh	; 1270
	defb 09eh,09ch,09ah,08dh,09ch,09eh,0d3h,0dfh,09ch,090h,091h,0dfh,09ch,09eh,08dh,09eh	; 1280
	defb 0dfh,09bh,09ah,0dfh,08fh,090h,09ch,090h,08ch,0dfh,09eh,092h,096h,098h,090h,08ch	; 1290
	defb 0d3h,0dfh,09eh,0dfh,089h,09ah,08dh,0dfh,08eh,08ah,0e9h,0dfh,08eh,08ah,096h,09ah	; 12a0
	defb 08dh,09ah,08ch,0d1h,0f5h	; 12b0
; mensaje 30: Yace muerto en el suelo, o séase que es difícil que responda.
	defb 0a6h,09eh,09ch,09ah,0dfh,092h,08ah,09ah,08dh,08bh,090h,0dfh,09ah,091h,0dfh,09ah	; 12b5
	defb 093h,0dfh,08ch,08ah,09ah,093h,090h,0d3h,0dfh,090h,0dfh,08ch,0e9h,09eh,08ch,09ah	; 12c5
	defb 0dfh,08eh,08ah,09ah,0dfh,09ah,08ch,0dfh,09bh,096h,099h,0e8h,09ch,096h,093h,0dfh	; 12d5
	defb 08eh,08ah,09ah,0dfh,08dh,09ah,08ch,08fh,090h,091h,09bh,09eh,0d1h,0f5h	; 12e5
; mensaje 31: Es un preso fallecido por inanición y ya bastante pasadito. Poco queda de sus ropas medio desechas, pero lleva un raído cinturón de cuero.
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,08fh,08dh,09ah,08ch,090h,0dfh,099h,09eh,093h,093h	; 12f3
	defb 09ah,09ch,096h,09bh,090h,0dfh,08fh,090h,08dh,0dfh,096h,091h,09eh,091h,096h,09ch	; 1303
	defb 096h,0e7h,091h,0dfh,086h,0dfh,086h,09eh,0dfh,09dh,09eh,08ch,08bh,09eh,091h,08bh	; 1313
	defb 09ah,0dfh,08fh,09eh,08ch,09eh,09bh,096h,08bh,090h,0d1h,0dfh,0afh,090h,09ch,090h	; 1323
	defb 0dfh,08eh,08ah,09ah,09bh,09eh,0dfh,09bh,09ah,0dfh,08ch,08ah,08ch,0dfh,08dh,090h	; 1333
	defb 08fh,09eh,08ch,0dfh,092h,09ah,09bh,096h,090h,0dfh,09bh,09ah,08ch,09ah,09ch,097h	; 1343
	defb 09eh,08ch,0d3h,0dfh,08fh,09ah,08dh,090h,0dfh,093h,093h,09ah,089h,09eh,0dfh,08ah	; 1353
	defb 091h,0dfh,08dh,09eh,0e8h,09bh,090h,0dfh,09ch,096h,091h,08bh,08ah,08dh,0e7h,091h	; 1363
	defb 0dfh,09bh,09ah,0dfh,09ch,08ah,09ah,08dh,090h,0d1h,0f5h	; 1373
; mensaje 32: Insistes en tu necrófilo empeño y ves un pasadito y descinturonado fiambre.
	defb 0b6h,091h,08ch,096h,08ch,08bh,09ah,08ch,0dfh,09ah,091h,0dfh,08bh,08ah,0dfh,091h	; 137e
	defb 09ah,09ch,08dh,0e7h,099h,096h,093h,090h,0dfh,09ah,092h,08fh,09ah,0e5h,090h,0dfh	; 138e
	defb 086h,0dfh,089h,09ah,08ch,0dfh,08ah,091h,0dfh,08fh,09eh,08ch,09eh,09bh,096h,08bh	; 139e
	defb 090h,0dfh,086h,0dfh,09bh,09ah,08ch,09ch,096h,091h,08bh,08ah,08dh,090h,091h,09eh	; 13ae
	defb 09bh,090h,0dfh,099h,096h,09eh,092h,09dh,08dh,09ah,0d1h,0f5h	; 13be
; mensaje 33: Con muy poca consideración le quitas al muerto _.
	defb 0bch,090h,091h,0dfh,092h,08ah,086h,0dfh,08fh,090h,09ch,09eh,0dfh,09ch,090h,091h	; 13ca
	defb 08ch,096h,09bh,09ah,08dh,09eh,09ch,096h,0e7h,091h,0dfh,093h,09ah,0dfh,08eh,08ah	; 13da
	defb 096h,08bh,09eh,08ch,0dfh,09eh,093h,0dfh,092h,08ah,09ah,08dh,08bh,090h,0dfh,0a0h	; 13ea
	defb 0d1h,0f5h	; 13fa
; mensaje 34: Mugrientas y fétidas paredes te rodean. Como toda ventilación hay solo un ventanuco. Un adoquín de la pared llama tu atención.
	defb 0b2h,08ah,098h,08dh,096h,09ah,091h,08bh,09eh,08ch,0dfh,086h,0dfh,099h,0e9h,08bh	; 13fc
	defb 096h,09bh,09eh,08ch,0dfh,08fh,09eh,08dh,09ah,09bh,09ah,08ch,0dfh,08bh,09ah,0dfh	; 140c
	defb 08dh,090h,09bh,09ah,09eh,091h,0d1h,0dfh,0bch,090h,092h,090h,0dfh,08bh,090h,09bh	; 141c
	defb 09eh,0dfh,089h,09ah,091h,08bh,096h,093h,09eh,09ch,096h,0e7h,091h,0dfh,097h,09eh	; 142c
	defb 086h,0dfh,08ch,090h,093h,090h,0dfh,08ah,091h,0dfh,089h,09ah,091h,08bh,09eh,091h	; 143c
	defb 08ah,09ch,090h,0d1h,0dfh,0aah,091h,0dfh,09eh,09bh,090h,08eh,08ah,0e8h,091h,0dfh	; 144c
	defb 09bh,09ah,0dfh,093h,09eh,0dfh,08fh,09eh,08dh,09ah,09bh,0dfh,093h,093h,09eh,092h	; 145c
	defb 09eh,0dfh,08bh,08ah,0dfh,09eh,08bh,09ah,091h,09ch,096h,0e7h,091h,0d1h,0f5h	; 146c
; mensaje 35: Lo intentas, pero solo con las manos no lo conseguirás.
	defb 0b3h,090h,0dfh,096h,091h,08bh,09ah,091h,08bh,09eh,08ch,0d3h,0dfh,08fh,09ah,08dh	; 147b
	defb 090h,0dfh,08ch,090h,093h,090h,0dfh,09ch,090h,091h,0dfh,093h,09eh,08ch,0dfh,092h	; 148b
	defb 09eh,091h,090h,08ch,0dfh,091h,090h,0dfh,093h,090h,0dfh,09ch,090h,091h,08ch,09ah	; 149b
	defb 098h,08ah,096h,08dh,0eah,08ch,0d1h,0f5h	; 14ab
; mensaje 36: Utilizando la fuerte hebilla consigues desprender el adoquín.
	defb 0aah,08bh,096h,093h,096h,085h,09eh,091h,09bh,090h,0dfh,093h,09eh,0dfh,099h,08ah	; 14b3
	defb 09ah,08dh,08bh,09ah,0dfh,097h,09ah,09dh,096h,093h,093h,09eh,0dfh,09ch,090h,091h	; 14c3
	defb 08ch,096h,098h,08ah,09ah,08ch,0dfh,09bh,09ah,08ch,08fh,08dh,09ah,091h,09bh,09ah	; 14d3
	defb 08dh,0dfh,09ah,093h,0dfh,09eh,09bh,090h,08eh,08ah,0e8h,091h,0d1h,0f5h	; 14e3
; mensaje 37: Está medio incrustado en la pared. No parece estar muy firme.
	defb 0bah,08ch,08bh,0eah,0dfh,092h,09ah,09bh,096h,090h,0dfh,096h,091h,09ch,08dh,08ah	; 14f1
	defb 08ch,08bh,09eh,09bh,090h,0dfh,09ah,091h,0dfh,093h,09eh,0dfh,08fh,09eh,08dh,09ah	; 1501
	defb 09bh,0d1h,0dfh,0b1h,090h,0dfh,08fh,09eh,08dh,09ah,09ch,09ah,0dfh,09ah,08ch,08bh	; 1511
	defb 09eh,08dh,0dfh,092h,08ah,086h,0dfh,099h,096h,08dh,092h,09ah,0d1h,0f5h	; 1521
; mensaje 38: / Los gladiadores se disponen a luchar. El público ruge de excitación.
	defb 0f2h,0b3h,090h,08ch,0dfh,098h,093h,09eh,09bh,096h,09eh,09bh,090h,08dh,09ah,08ch	; 152f
	defb 0dfh,08ch,09ah,0dfh,09bh,096h,08ch,08fh,090h,091h,09ah,091h,0dfh,09eh,0dfh,093h	; 153f
	defb 08ah,09ch,097h,09eh,08dh,0d1h,0dfh,0bah,093h,0dfh,08fh,0e6h,09dh,093h,096h,09ch	; 154f
	defb 090h,0dfh,08dh,08ah,098h,09ah,0dfh,09bh,09ah,0dfh,09ah,087h,09ch,096h,08bh,09eh	; 155f
	defb 09ch,096h,0e7h,091h,0d1h,0f5h	; 156f
; mensaje 39: / La lucha es desesperada y muy igualada porque ambos saben lo que le espera al perdedor.
	defb 0f2h,0b3h,09eh,0dfh,093h,08ah,09ch,097h,09eh,0dfh,09ah,08ch,0dfh,09bh,09ah,08ch	; 1575
	defb 09ah,08ch,08fh,09ah,08dh,09eh,09bh,09eh,0dfh,086h,0dfh,092h,08ah,086h,0dfh,096h	; 1585
	defb 098h,08ah,09eh,093h,09eh,09bh,09eh,0dfh,08fh,090h,08dh,08eh,08ah,09ah,0dfh,09eh	; 1595
	defb 092h,09dh,090h,08ch,0dfh,08ch,09eh,09dh,09ah,091h,0dfh,093h,090h,0dfh,08eh,08ah	; 15a5
	defb 09ah,0dfh,093h,09ah,0dfh,09ah,08ch,08fh,09ah,08dh,09eh,0dfh,09eh,093h,0dfh,08fh	; 15b5
	defb 09ah,08dh,09bh,09ah,09bh,090h,08dh,0d1h,0f5h	; 15c5
; mensaje 40: / Tras un terrible duelo, ha vencido el gladiador llamado Taurus. La canalla que llena el circo pide la muerte del derrotado. El noble
; ganador se niega a matar a su leal contrincante, por ello... ¡lo van a vender como vil esclavo!
	defb 0f2h,0abh,08dh,09eh,08ch,0dfh,08ah,091h,0dfh,08bh,09ah,08dh,08dh,096h,09dh,093h	; 15ce
	defb 09ah,0dfh,09bh,08ah,09ah,093h,090h,0d3h,0dfh,097h,09eh,0dfh,089h,09ah,091h,09ch	; 15de
	defb 096h,09bh,090h,0dfh,09ah,093h,0dfh,098h,093h,09eh,09bh,096h,09eh,09bh,090h,08dh	; 15ee
	defb 0dfh,093h,093h,09eh,092h,09eh,09bh,090h,0dfh,0abh,09eh,08ah,08dh,08ah,08ch,0d1h	; 15fe
	defb 0dfh,0b3h,09eh,0dfh,09ch,09eh,091h,09eh,093h,093h,09eh,0dfh,08eh,08ah,09ah,0dfh	; 160e
	defb 093h,093h,09ah,091h,09eh,0dfh,09ah,093h,0dfh,09ch,096h,08dh,09ch,090h,0dfh,08fh	; 161e
	defb 096h,09bh,09ah,0dfh,093h,09eh,0dfh,092h,08ah,09ah,08dh,08bh,09ah,0dfh,09bh,09ah	; 162e
	defb 093h,0dfh,09bh,09ah,08dh,08dh,090h,08bh,09eh,09bh,090h,0d1h,0dfh,0bah,093h,0dfh	; 163e
	defb 091h,090h,09dh,093h,09ah,0dfh,098h,09eh,091h,09eh,09bh,090h,08dh,0dfh,08ch,09ah	; 164e
	defb 0dfh,091h,096h,09ah,098h,09eh,0dfh,09eh,0dfh,092h,09eh,08bh,09eh,08dh,0dfh,09eh	; 165e
	defb 0dfh,08ch,08ah,0dfh,093h,09ah,09eh,093h,0dfh,09ch,090h,091h,08bh,08dh,096h,091h	; 166e
	defb 09ch,09eh,091h,08bh,09ah,0d3h,0dfh,08fh,090h,08dh,0dfh,09ah,093h,093h,090h,0d1h	; 167e
	defb 0d1h,0d1h,0dfh,0eeh,093h,090h,0dfh,089h,09eh,091h,0dfh,09eh,0dfh,089h,09ah,091h	; 168e
	defb 09bh,09ah,08dh,0dfh,09ch,090h,092h,090h,0dfh,089h,096h,093h,0dfh,09ah,08ch,09ch	; 169e
	defb 093h,09eh,089h,090h,0deh,0f5h	; 16ae
; mensaje 41: / En un lugar cercano, hacia el Sur, está a punto de comenzar la subasta de esclavos.
	defb 0f2h,0bah,091h,0dfh,08ah,091h,0dfh,093h,08ah,098h,09eh,08dh,0dfh,09ch,09ah,08dh	; 16b4
	defb 09ch,09eh,091h,090h,0d3h,0dfh,097h,09eh,09ch,096h,09eh,0dfh,09ah,093h,0dfh,0ach	; 16c4
	defb 08ah,08dh,0d3h,0dfh,09ah,08ch,08bh,0eah,0dfh,09eh,0dfh,08fh,08ah,091h,08bh,090h	; 16d4
	defb 0dfh,09bh,09ah,0dfh,09ch,090h,092h,09ah,091h,085h,09eh,08dh,0dfh,093h,09eh,0dfh	; 16e4
	defb 08ch,08ah,09dh,09eh,08ch,08bh,09eh,0dfh,09bh,09ah,0dfh,09ah,08ch,09ch,093h,09eh	; 16f4
	defb 089h,090h,08ch,0d1h,0f5h	; 1704
; mensaje 42: / ¡Subastum iniciatum est!
	defb 0f2h,0eeh,0ach,08ah,09dh,09eh,08ch,08bh,08ah,092h,0dfh,096h,091h,096h,09ch,096h	; 1709
	defb 09eh,08bh,08ah,092h,0dfh,09ah,08ch,08bh,0deh,0f5h	; 1719
; mensaje 43: Taurus, tu viejo amigo, está entre los esclavos.
	defb 0abh,09eh,08ah,08dh,08ah,08ch,0d3h,0dfh,08bh,08ah,0dfh,089h,096h,09ah,095h,090h	; 1723
	defb 0dfh,09eh,092h,096h,098h,090h,0d3h,0dfh,09ah,08ch,08bh,0eah,0dfh,09ah,091h,08bh	; 1733
	defb 08dh,09ah,0dfh,093h,090h,08ch,0dfh,09ah,08ch,09ch,093h,09eh,089h,090h,08ch,0d1h	; 1743
	defb 0f5h	; 1753
; mensaje 44: / Taurus dice: "
	defb 0f2h,0abh,09eh,08ah,08dh,08ah,08ch,0dfh,09bh,096h,09ch,09ah,0c5h,0dfh,0ddh,0f5h	; 1754
; mensaje 45: Jabato, nunca olvido un favor".
	defb 0b5h,09eh,09dh,09eh,08bh,090h,0d3h,0dfh,091h,08ah,091h,09ch,09eh,0dfh,090h,093h	; 1764
	defb 089h,096h,09bh,090h,0dfh,08ah,091h,0dfh,099h,09eh,089h,090h,08dh,0ddh,0d1h,0f5h	; 1774
; mensaje 46: Tienes muchos dineros.
	defb 0abh,096h,09ah,091h,09ah,08ch,0dfh,092h,08ah,09ch,097h,090h,08ch,0dfh,09bh,096h	; 1784
	defb 091h,09ah,08dh,090h,08ch,0d1h,0f5h	; 1794
; mensaje 47: Tras un arduo regateo, consigues comprarlo.
	defb 0abh,08dh,09eh,08ch,0dfh,08ah,091h,0dfh,09eh,08dh,09bh,08ah,090h,0dfh,08dh,09ah	; 179b
	defb 098h,09eh,08bh,09ah,090h,0d3h,0dfh,09ch,090h,091h,08ch,096h,098h,08ah,09ah,08ch	; 17ab
	defb 0dfh,09ch,090h,092h,08fh,08dh,09eh,08dh,093h,090h,0d1h,0f5h	; 17bb
; mensaje 48: Fideo dice: "
	defb 0b9h,096h,09bh,09ah,090h,0dfh,09bh,096h,09ch,09ah,0c5h,0dfh,0ddh,0f5h	; 17c7
; mensaje 49: Vale, Jabato". 
	defb 0a9h,09eh,093h,09ah,0d3h,0dfh,0b5h,09eh,09dh,09eh,08bh,090h,0ddh,0d1h,0dfh,0f5h	; 17d5
; mensaje 50: / Ha llegado Fideo.
	defb 0f2h,0b7h,09eh,0dfh,093h,093h,09ah,098h,09eh,09bh,090h,0dfh,0b9h,096h,09bh,09ah	; 17e5
	defb 090h,0d1h,0f5h	; 17f5
; mensaje 51: No seas guarrete.
	defb 0b1h,090h,0dfh,08ch,09ah,09eh,08ch,0dfh,098h,08ah,09eh,08dh,08dh,09ah,08bh,09ah	; 17f8
	defb 0d1h,0f5h	; 1808
; mensaje 52: / Al darse cuenta de tu intento de fuga llama a los guardias. Tu fea conducta se paga en éstos lares con la crucifixión. Una penita.
	defb 0f2h,0beh,093h,0dfh,09bh,09eh,08dh,08ch,09ah,0dfh,09ch,08ah,09ah,091h,08bh,09eh	; 180a
	defb 0dfh,09bh,09ah,0dfh,08bh,08ah,0dfh,096h,091h,08bh,09ah,091h,08bh,090h,0dfh,09bh	; 181a
	defb 09ah,0dfh,099h,08ah,098h,09eh,0dfh,093h,093h,09eh,092h,09eh,0dfh,09eh,0dfh,093h	; 182a
	defb 090h,08ch,0dfh,098h,08ah,09eh,08dh,09bh,096h,09eh,08ch,0d1h,0dfh,0abh,08ah,0dfh	; 183a
	defb 099h,09ah,09eh,0dfh,09ch,090h,091h,09bh,08ah,09ch,08bh,09eh,0dfh,08ch,09ah,0dfh	; 184a
	defb 08fh,09eh,098h,09eh,0dfh,09ah,091h,0dfh,0e9h,08ch,08bh,090h,08ch,0dfh,093h,09eh	; 185a
	defb 08dh,09ah,08ch,0dfh,09ch,090h,091h,0dfh,093h,09eh,0dfh,09ch,08dh,08ah,09ch,096h	; 186a
	defb 099h,096h,087h,096h,0e7h,091h,0d1h,0dfh,0aah,091h,09eh,0dfh,08fh,09ah,091h,096h	; 187a
	defb 08bh,09eh,0d1h,0f5h	; 188a
; mensaje 53: Hola amigo Cuáles, he de pedirte un favor".
	defb 0b7h,090h,093h,09eh,0dfh,09eh,092h,096h,098h,090h,0dfh,0bch,08ah,0eah,093h,09ah	; 188e
	defb 08ch,0d3h,0dfh,097h,09ah,0dfh,09bh,09ah,0dfh,08fh,09ah,09bh,096h,08dh,08bh,09ah	; 189e
	defb 0dfh,08ah,091h,0dfh,099h,09eh,089h,090h,08dh,0ddh,0d1h,0f5h	; 18ae
; mensaje 54: / Un extraño encapuchado te mira fijamente.
	defb 0f2h,0aah,091h,0dfh,09ah,087h,08bh,08dh,09eh,0e5h,090h,0dfh,09ah,091h,09ch,09eh	; 18ba
	defb 08fh,08ah,09ch,097h,09eh,09bh,090h,0dfh,08bh,09ah,0dfh,092h,096h,08dh,09eh,0dfh	; 18ca
	defb 099h,096h,095h,09eh,092h,09ah,091h,08bh,09ah,0d1h,0f5h	; 18da
; mensaje 55: El encapuchado dice: "Ego, Cuáles de Mileto, salutavit".
	defb 0bah,093h,0dfh,09ah,091h,09ch,09eh,08fh,08ah,09ch,097h,09eh,09bh,090h,0dfh,09bh	; 18e5
	defb 096h,09ch,09ah,0c5h,0dfh,0ddh,0bah,098h,090h,0d3h,0dfh,0bch,08ah,0eah,093h,09ah	; 18f5
	defb 08ch,0dfh,09bh,09ah,0dfh,0b2h,096h,093h,09ah,08bh,090h,0d3h,0dfh,08ch,09eh,093h	; 1905
	defb 08ah,08bh,09eh,089h,096h,08bh,0ddh,0d1h,0f5h	; 1915
; mensaje 56: Es el típico matón con cerebro de mosquito y cara de orangután con hemorroides.
	defb 0bah,08ch,0dfh,09ah,093h,0dfh,08bh,0e8h,08fh,096h,09ch,090h,0dfh,092h,09eh,08bh	; 191e
	defb 0e7h,091h,0dfh,09ch,090h,091h,0dfh,09ch,09ah,08dh,09ah,09dh,08dh,090h,0dfh,09bh	; 192e
	defb 09ah,0dfh,092h,090h,08ch,08eh,08ah,096h,08bh,090h,0dfh,086h,0dfh,09ch,09eh,08dh	; 193e
	defb 09eh,0dfh,09bh,09ah,0dfh,090h,08dh,09eh,091h,098h,08ah,08bh,0eah,091h,0dfh,09ch	; 194e
	defb 090h,091h,0dfh,097h,09ah,092h,090h,08dh,08dh,090h,096h,09bh,09ah,08ch,0d1h,0f5h	; 195e
; mensaje 57: Un imponente gladiador te impide el paso.
	defb 0dfh,0aah,091h,0dfh,096h,092h,08fh,090h,091h,09ah,091h,08bh,09ah,0dfh,098h,093h	; 196e
	defb 09eh,09bh,096h,09eh,09bh,090h,08dh,0dfh,08bh,09ah,0dfh,096h,092h,08fh,096h,09bh	; 197e
	defb 09ah,0dfh,09ah,093h,0dfh,08fh,09eh,08ch,090h,0d1h,0f5h	; 198e
; mensaje 58: / Espartus dice: "
	defb 0f2h,0bah,08ch,08fh,09eh,08dh,08bh,08ah,08ch,0dfh,09bh,096h,09ch,09ah,0c5h,0dfh	; 1999
	defb 0ddh,0f5h	; 19a9
; mensaje 59: No dejaré pasar a nadie".
	defb 0b1h,090h,0dfh,09bh,09ah,095h,09eh,08dh,0e9h,0dfh,08fh,09eh,08ch,09eh,08dh,0dfh	; 19ab
	defb 09eh,0dfh,091h,09eh,09bh,096h,09ah,0ddh,0d1h,0f5h	; 19bb
; mensaje 60: ¡Tú lo has querido!" /  / Y tras una corta lucha, acaba con tu vida.
	defb 0eeh,0abh,0e6h,0dfh,093h,090h,0dfh,097h,09eh,08ch,0dfh,08eh,08ah,09ah,08dh,096h	; 19c5
	defb 09bh,090h,0deh,0ddh,0f2h,0f2h,0a6h,0dfh,08bh,08dh,09eh,08ch,0dfh,08ah,091h,09eh	; 19d5
	defb 0dfh,09ch,090h,08dh,08bh,09eh,0dfh,093h,08ah,09ch,097h,09eh,0d3h,0dfh,09eh,09ch	; 19e5
	defb 09eh,09dh,09eh,0dfh,09ch,090h,091h,0dfh,08bh,08ah,0dfh,089h,096h,09bh,09eh,0d1h	; 19f5
	defb 0f5h	; 1a05
; mensaje 61: Un personajillo de rostro familiar te sonríe bobaliconamente.
	defb 0dfh,0aah,091h,0dfh,08fh,09ah,08dh,08ch,090h,091h,09eh,095h,096h,093h,093h,090h	; 1a06
	defb 0dfh,09bh,09ah,0dfh,08dh,090h,08ch,08bh,08dh,090h,0dfh,099h,09eh,092h,096h,093h	; 1a16
	defb 096h,09eh,08dh,0dfh,08bh,09ah,0dfh,08ch,090h,091h,08dh,0e8h,09ah,0dfh,09dh,090h	; 1a26
	defb 09dh,09eh,093h,096h,09ch,090h,091h,09eh,092h,09ah,091h,08bh,09ah,0d1h,0f5h	; 1a36
; mensaje 62: Me alegro de verte. ¿Qué te cuentas?" 
	defb 0b2h,09ah,0dfh,09eh,093h,09ah,098h,08dh,090h,0dfh,09bh,09ah,0dfh,089h,09ah,08dh	; 1a45
	defb 08bh,09ah,0d1h,0dfh,0edh,0aeh,08ah,0e9h,0dfh,08bh,09ah,0dfh,09ch,08ah,09ah,091h	; 1a55
	defb 08bh,09eh,08ch,0c0h,0ddh,0dfh,0f5h	; 1a65
; mensaje 63: ¡Repítelo!
	defb 0eeh,0adh,09ah,08fh,0e8h,08bh,09ah,093h,090h,0deh,0f5h	; 1a6c
; mensaje 64: ¡Ni que fueras un maestro cerrajero! Con la hebilla ni hablar.
	defb 0eeh,0b1h,096h,0dfh,08eh,08ah,09ah,0dfh,099h,08ah,09ah,08dh,09eh,08ch,0dfh,08ah	; 1a77
	defb 091h,0dfh,092h,09eh,09ah,08ch,08bh,08dh,090h,0dfh,09ch,09ah,08dh,08dh,09eh,095h	; 1a87
	defb 09ah,08dh,090h,0deh,0dfh,0bch,090h,091h,0dfh,093h,09eh,0dfh,097h,09ah,09dh,096h	; 1a97
	defb 093h,093h,09eh,0dfh,091h,096h,0dfh,097h,09eh,09dh,093h,09eh,08dh,0d1h,0f5h	; 1aa7
; mensaje 65: Cuero viejo, bastante deteriorado y con una gran hebilla metálica.
	defb 0bch,08ah,09ah,08dh,090h,0dfh,089h,096h,09ah,095h,090h,0d3h,0dfh,09dh,09eh,08ch	; 1ab6
	defb 08bh,09eh,091h,08bh,09ah,0dfh,09bh,09ah,08bh,09ah,08dh,096h,090h,08dh,09eh,09bh	; 1ac6
	defb 090h,0dfh,086h,0dfh,09ch,090h,091h,0dfh,08ah,091h,09eh,0dfh,098h,08dh,09eh,091h	; 1ad6
	defb 0dfh,097h,09ah,09dh,096h,093h,093h,09eh,0dfh,092h,09ah,08bh,0eah,093h,096h,09ch	; 1ae6
	defb 09eh,0d1h,0f5h	; 1af6
; mensaje 66: ¡Plám! ¡trás! ¡pumba! Montas un follón de cuidado, pero nada.
	defb 0eeh,0afh,093h,0eah,092h,0deh,0dfh,0eeh,08bh,08dh,0eah,08ch,0deh,0dfh,0eeh,08fh	; 1af9
	defb 08ah,092h,09dh,09eh,0deh,0dfh,0b2h,090h,091h,08bh,09eh,08ch,0dfh,08ah,091h,0dfh	; 1b09
	defb 099h,090h,093h,093h,0e7h,091h,0dfh,09bh,09ah,0dfh,09ch,08ah,096h,09bh,09eh,09bh	; 1b19
	defb 090h,0d3h,0dfh,08fh,09ah,08dh,090h,0dfh,091h,09eh,09bh,09eh,0d1h,0f5h	; 1b29
; mensaje 67: @ ha caído fuera, en el vestíbulo, y aunque tienes los brazos bastante alargados por la tortura, no llegas.
	defb 0bfh,0dfh,097h,09eh,0dfh,09ch,09eh,0e8h,09bh,090h,0dfh,099h,08ah,09ah,08dh,09eh	; 1b37
	defb 0d3h,0dfh,09ah,091h,0dfh,09ah,093h,0dfh,089h,09ah,08ch,08bh,0e8h,09dh,08ah,093h	; 1b47
	defb 090h,0d3h,0dfh,086h,0dfh,09eh,08ah,091h,08eh,08ah,09ah,0dfh,08bh,096h,09ah,091h	; 1b57
	defb 09ah,08ch,0dfh,093h,090h,08ch,0dfh,09dh,08dh,09eh,085h,090h,08ch,0dfh,09dh,09eh	; 1b67
	defb 08ch,08bh,09eh,091h,08bh,09ah,0dfh,09eh,093h,09eh,08dh,098h,09eh,09bh,090h,08ch	; 1b77
	defb 0dfh,08fh,090h,08dh,0dfh,093h,09eh,0dfh,08bh,090h,08dh,08bh,08ah,08dh,09eh,0d3h	; 1b87
	defb 0dfh,091h,090h,0dfh,093h,093h,09ah,098h,09eh,08ch,0d1h,0f5h	; 1b97
; mensaje 68: ¡Quieto, miserable extranjero!"
	defb 0eeh,0aeh,08ah,096h,09ah,08bh,090h,0d3h,0dfh,092h,096h,08ch,09ah,08dh,09eh,09dh	; 1ba3
	defb 093h,09ah,0dfh,09ah,087h,08bh,08dh,09eh,091h,095h,09ah,08dh,090h,0deh,0ddh,0f5h	; 1bb3
; mensaje 69: Vale, parto raudo".
	defb 0a9h,09eh,093h,09ah,0d3h,0dfh,08fh,09eh,08dh,08bh,090h,0dfh,08dh,09eh,08ah,09bh	; 1bc3
	defb 090h,0ddh,0d1h,0f5h	; 1bd3
; mensaje 70: ¡Deberías comprarlo, amicus est!"
	defb 0eeh,0bbh,09ah,09dh,09ah,08dh,0e8h,09eh,08ch,0dfh,09ch,090h,092h,08fh,08dh,09eh	; 1bd7
	defb 08dh,093h,090h,0d3h,0dfh,09eh,092h,096h,09ch,08ah,08ch,0dfh,09ah,08ch,08bh,0deh	; 1be7
	defb 0ddh,0f5h	; 1bf7
; mensaje 71: Fideo está aquí.
	defb 0dfh,0b9h,096h,09bh,09ah,090h,0dfh,09ah,08ch,08bh,0eah,0dfh,09eh,08eh,08ah,0e8h	; 1bf9
	defb 0d1h,0f5h	; 1c09
; mensaje 72: Un amigo mío que vive cerca del Panteón podría prestarnos dinero, pero no sé cómo llegar hasta allí".
	defb 0aah,091h,0dfh,09eh,092h,096h,098h,090h,0dfh,092h,0e8h,090h,0dfh,08eh,08ah,09ah	; 1c0b
	defb 0dfh,089h,096h,089h,09ah,0dfh,09ch,09ah,08dh,09ch,09eh,0dfh,09bh,09ah,093h,0dfh	; 1c1b
	defb 0afh,09eh,091h,08bh,09ah,0e7h,091h,0dfh,08fh,090h,09bh,08dh,0e8h,09eh,0dfh,08fh	; 1c2b
	defb 08dh,09ah,08ch,08bh,09eh,08dh,091h,090h,08ch,0dfh,09bh,096h,091h,09ah,08dh,090h	; 1c3b
	defb 0d3h,0dfh,08fh,09ah,08dh,090h,0dfh,091h,090h,0dfh,08ch,0e9h,0dfh,09ch,0e7h,092h	; 1c4b
	defb 090h,0dfh,093h,093h,09ah,098h,09eh,08dh,0dfh,097h,09eh,08ch,08bh,09eh,0dfh,09eh	; 1c5b
	defb 093h,093h,0e8h,0ddh,0d1h,0f5h	; 1c6b
; mensaje 73: ¿Hacia dónde, compañero?"
	defb 0edh,0b7h,09eh,09ch,096h,09eh,0dfh,09bh,0e7h,091h,09bh,09ah,0d3h,0dfh,09ch,090h	; 1c71
	defb 092h,08fh,09eh,0e5h,09ah,08dh,090h,0c0h,0ddh,0f5h	; 1c81
; mensaje 74: Estas crueles luchas de gladiadores son prueba fehaciente de que el Imperio decae. Lo malo es que como tarde mucho en decaer..."
	defb 0bah,08ch,08bh,09eh,08ch,0dfh,09ch,08dh,08ah,09ah,093h,09ah,08ch,0dfh,093h,08ah	; 1c8b
	defb 09ch,097h,09eh,08ch,0dfh,09bh,09ah,0dfh,098h,093h,09eh,09bh,096h,09eh,09bh,090h	; 1c9b
	defb 08dh,09ah,08ch,0dfh,08ch,090h,091h,0dfh,08fh,08dh,08ah,09ah,09dh,09eh,0dfh,099h	; 1cab
	defb 09ah,097h,09eh,09ch,096h,09ah,091h,08bh,09ah,0dfh,09bh,09ah,0dfh,08eh,08ah,09ah	; 1cbb
	defb 0dfh,09ah,093h,0dfh,0b6h,092h,08fh,09ah,08dh,096h,090h,0dfh,09bh,09ah,09ch,09eh	; 1ccb
	defb 09ah,0d1h,0dfh,0b3h,090h,0dfh,092h,09eh,093h,090h,0dfh,09ah,08ch,0dfh,08eh,08ah	; 1cdb
	defb 09ah,0dfh,09ch,090h,092h,090h,0dfh,08bh,09eh,08dh,09bh,09ah,0dfh,092h,08ah,09ch	; 1ceb
	defb 097h,090h,0dfh,09ah,091h,0dfh,09bh,09ah,09ch,09eh,09ah,08dh,0d1h,0d1h,0d1h,0ddh	; 1cfb
	defb 0f5h	; 1d0b
; mensaje 75: Ave, tu", y levanta una mano en señal de amistad.
	defb 0beh,089h,09ah,0d3h,0dfh,08bh,08ah,0ddh,0d3h,0dfh,086h,0dfh,093h,09ah,089h,09eh	; 1d0c
	defb 091h,08bh,09eh,0dfh,08ah,091h,09eh,0dfh,092h,09eh,091h,090h,0dfh,09ah,091h,0dfh	; 1d1c
	defb 08ch,09ah,0e5h,09eh,093h,0dfh,09bh,09ah,0dfh,09eh,092h,096h,08ch,08bh,09eh,09bh	; 1d2c
	defb 0d1h,0f5h	; 1d3c
; mensaje 76: No sé cómo llegar hasta allí. 
	defb 0b1h,090h,0dfh,08ch,0e9h,0dfh,09ch,0e7h,092h,090h,0dfh,093h,093h,09ah,098h,09eh	; 1d3e
	defb 08dh,0dfh,097h,09eh,08ch,08bh,09eh,0dfh,09eh,093h,093h,0e8h,0d1h,0dfh,0f5h	; 1d4e
; mensaje 77: Reposas un rato. Luego la historia continúa.
	defb 0adh,09ah,08fh,090h,08ch,09eh,08ch,0dfh,08ah,091h,0dfh,08dh,09eh,08bh,090h,0d1h	; 1d5d
	defb 0dfh,0b3h,08ah,09ah,098h,090h,0dfh,093h,09eh,0dfh,097h,096h,08ch,08bh,090h,08dh	; 1d6d
	defb 096h,09eh,0dfh,09ch,090h,091h,08bh,096h,091h,0e6h,09eh,0d1h,0f5h	; 1d7d
; mensaje 78: ¡Jabato, amigo mío, libérame!"
	defb 0eeh,0b5h,09eh,09dh,09eh,08bh,090h,0d3h,0dfh,09eh,092h,096h,098h,090h,0dfh,092h	; 1d8a
	defb 0e8h,090h,0d3h,0dfh,093h,096h,09dh,0e9h,08dh,09eh,092h,09ah,0deh,0ddh,0f5h	; 1d9a
; mensaje 79: La vestal dice: "
	defb 0b3h,09eh,0dfh,089h,09ah,08ch,08bh,09eh,093h,0dfh,09bh,096h,09ch,09ah,0c5h,0dfh	; 1da9
	defb 0ddh,0f5h	; 1db9
; mensaje 80: Su presencia aquí es una profanación. ¡Márchese!"
	defb 0ach,08ah,0dfh,08fh,08dh,09ah,08ch,09ah,091h,09ch,096h,09eh,0dfh,09eh,08eh,08ah	; 1dbb
	defb 0e8h,0dfh,09ah,08ch,0dfh,08ah,091h,09eh,0dfh,08fh,08dh,090h,099h,09eh,091h,09eh	; 1dcb
	defb 09ch,096h,0e7h,091h,0d1h,0dfh,0eeh,0b2h,0eah,08dh,09ch,097h,09ah,08ch,09ah,0deh	; 1ddb
	defb 0ddh,0f5h	; 1deb
; mensaje 81: Hay una Vestal que te mira sorprendida.
	defb 0dfh,0b7h,09eh,086h,0dfh,08ah,091h,09eh,0dfh,0a9h,09ah,08ch,08bh,09eh,093h,0dfh	; 1ded
	defb 08eh,08ah,09ah,0dfh,08bh,09ah,0dfh,092h,096h,08dh,09eh,0dfh,08ch,090h,08dh,08fh	; 1dfd
	defb 08dh,09ah,091h,09bh,096h,09bh,09eh,0d1h,0f5h	; 1e0d
; mensaje 82: Libérate.
	defb 0b3h,096h,09dh,0e9h,08dh,09eh,08bh,09ah,0d1h,0f5h	; 1e16
; mensaje 83: JABATO vs IMPERIO
	defb 0b5h,0beh,0bdh,0beh,0abh,0b0h,0dfh,089h,08ch,0dfh,0b6h,0b2h,0afh,0bah,0adh,0b6h	; 1e20
	defb 0b0h,0f5h	; 1e30
; mensaje 84: Andrés Samudio
	defb 0beh,091h,09bh,08dh,0e9h,08ch,0dfh,0ach,09eh,092h,08ah,09bh,096h,090h,0f5h	; 1e32
; mensaje 85: Manolo González
	defb 0b2h,09eh,091h,090h,093h,090h,0dfh,0b8h,090h,091h,085h,0eah,093h,09ah,085h,0f5h	; 1e41
; mensaje 86: Juan Antonio Darder
	defb 0b5h,08ah,09eh,091h,0dfh,0beh,091h,08bh,090h,091h,096h,090h,0dfh,0bbh,09eh,08dh	; 1e51
	defb 09bh,09ah,08dh,0f5h	; 1e61
; mensaje 87: Carlos Marqués     
	defb 0bch,09eh,08dh,093h,090h,08ch,0dfh,0b2h,09eh,08dh,08eh,08ah,0e9h,08ch,0dfh,0dfh	; 1e65
	defb 0dfh,0dfh,0dfh,0f5h	; 1e75
; mensaje 88: Paco Zarco    
	defb 0afh,09eh,09ch,090h,0dfh,0a5h,09eh,08dh,09ch,090h,0dfh,0dfh,0dfh,0dfh,0f5h	; 1e79
; mensaje 89: Dirección:
	defb 0bbh,096h,08dh,09ah,09ch,09ch,096h,0e7h,091h,0c5h,0f5h	; 1e88
; mensaje 90: Programación:
	defb 0afh,08dh,090h,098h,08dh,09eh,092h,09eh,09ch,096h,0e7h,091h,0c5h,0f5h	; 1e93
; mensaje 91: Gráficos:    
	defb 0b8h,08dh,0eah,099h,096h,09ch,090h,08ch,0c5h,0dfh,0dfh,0dfh,0dfh,0f5h	; 1ea1
; mensaje 92: En Roma un esclavo cuesta mucho dinero, y tú no tienes.
	defb 0bah,091h,0dfh,0adh,090h,092h,09eh,0dfh,08ah,091h,0dfh,09ah,08ch,09ch,093h,09eh	; 1eaf
	defb 089h,090h,0dfh,09ch,08ah,09ah,08ch,08bh,09eh,0dfh,092h,08ah,09ch,097h,090h,0dfh	; 1ebf
	defb 09bh,096h,091h,09ah,08dh,090h,0d3h,0dfh,086h,0dfh,08bh,0e6h,0dfh,091h,090h,0dfh	; 1ecf
	defb 08bh,096h,09ah,091h,09ah,08ch,0d1h,0f5h	; 1edf
; mensaje 93: Taurus emite un potente grito y se lanza a la lucha. Los dos colosos se traban en mortal combate. {12}Por fin la fuerza y astucia de nuestro
; amigo se impone y de un golpe consigue vencer al otro gladiador.
	defb 0abh,09eh,08ah,08dh,08ah,08ch,0dfh,09ah,092h,096h,08bh,09ah,0dfh,08ah,091h,0dfh	; 1ee7
	defb 08fh,090h,08bh,09ah,091h,08bh,09ah,0dfh,098h,08dh,096h,08bh,090h,0dfh,086h,0dfh	; 1ef7
	defb 08ch,09ah,0dfh,093h,09eh,091h,085h,09eh,0dfh,09eh,0dfh,093h,09eh,0dfh,093h,08ah	; 1f07
	defb 09ch,097h,09eh,0d1h,0dfh,0b3h,090h,08ch,0dfh,09bh,090h,08ch,0dfh,09ch,090h,093h	; 1f17
	defb 090h,08ch,090h,08ch,0dfh,08ch,09ah,0dfh,08bh,08dh,09eh,09dh,09eh,091h,0dfh,09ah	; 1f27
	defb 091h,0dfh,092h,090h,08dh,08bh,09eh,093h,0dfh,09ch,090h,092h,09dh,09eh,08bh,09ah	; 1f37
	defb 0d1h,0dfh,0f3h,0afh,090h,08dh,0dfh,099h,096h,091h,0dfh,093h,09eh,0dfh,099h,08ah	; 1f47
	defb 09ah,08dh,085h,09eh,0dfh,086h,0dfh,09eh,08ch,08bh,08ah,09ch,096h,09eh,0dfh,09bh	; 1f57
	defb 09ah,0dfh,091h,08ah,09ah,08ch,08bh,08dh,090h,0dfh,09eh,092h,096h,098h,090h,0dfh	; 1f67
	defb 08ch,09ah,0dfh,096h,092h,08fh,090h,091h,09ah,0dfh,086h,0dfh,09bh,09ah,0dfh,08ah	; 1f77
	defb 091h,0dfh,098h,090h,093h,08fh,09ah,0dfh,09ch,090h,091h,08ch,096h,098h,08ah,09ah	; 1f87
	defb 0dfh,089h,09ah,091h,09ch,09ah,08dh,0dfh,09eh,093h,0dfh,090h,08bh,08dh,090h,0dfh	; 1f97
	defb 098h,093h,09eh,09bh,096h,09eh,09bh,090h,08dh,0d1h,0f5h	; 1fa7
; mensaje 94: Cuáles, ¿tienes algún dinero?. Escucha a cambio una melodía de nuestra tierra..."
	defb 0bch,08ah,0eah,093h,09ah,08ch,0d3h,0dfh,0edh,08bh,096h,09ah,091h,09ah,08ch,0dfh	; 1fb2
	defb 09eh,093h,098h,0e6h,091h,0dfh,09bh,096h,091h,09ah,08dh,090h,0c0h,0d1h,0dfh,0bah	; 1fc2
	defb 08ch,09ch,08ah,09ch,097h,09eh,0dfh,09eh,0dfh,09ch,09eh,092h,09dh,096h,090h,0dfh	; 1fd2
	defb 08ah,091h,09eh,0dfh,092h,09ah,093h,090h,09bh,0e8h,09eh,0dfh,09bh,09ah,0dfh,091h	; 1fe2
	defb 08ah,09ah,08ch,08bh,08dh,09eh,0dfh,08bh,096h,09ah,08dh,08dh,09eh,0d1h,0d1h,0d1h	; 1ff2
	defb 0ddh,0f5h	; 2002
; mensaje 95: Tras soportar el horrendo ruido, Cuáles susurra todo tembloroso: "Fi..Fideo, gr..gracias por tu canto, toma el dinero y déjame en paz".
	defb 0abh,08dh,09eh,08ch,0dfh,08ch,090h,08fh,090h,08dh,08bh,09eh,08dh,0dfh,09ah,093h	; 2004
	defb 0dfh,097h,090h,08dh,08dh,09ah,091h,09bh,090h,0dfh,08dh,08ah,096h,09bh,090h,0d3h	; 2014
	defb 0dfh,0bch,08ah,0eah,093h,09ah,08ch,0dfh,08ch,08ah,08ch,08ah,08dh,08dh,09eh,0dfh	; 2024
	defb 08bh,090h,09bh,090h,0dfh,08bh,09ah,092h,09dh,093h,090h,08dh,090h,08ch,090h,0c5h	; 2034
	defb 0dfh,0ddh,0b9h,096h,0d1h,0d1h,0b9h,096h,09bh,09ah,090h,0d3h,0dfh,098h,08dh,0d1h	; 2044
	defb 0d1h,098h,08dh,09eh,09ch,096h,09eh,08ch,0dfh,08fh,090h,08dh,0dfh,08bh,08ah,0dfh	; 2054
	defb 09ch,09eh,091h,08bh,090h,0d3h,0dfh,08bh,090h,092h,09eh,0dfh,09ah,093h,0dfh,09bh	; 2064
	defb 096h,091h,09ah,08dh,090h,0dfh,086h,0dfh,09bh,0e9h,095h,09eh,092h,09ah,0dfh,09ah	; 2074
	defb 091h,0dfh,08fh,09eh,085h,0ddh,0d1h,0f5h	; 2084
; mensaje 96: Lo siento Jabato, pero no puedo hacerlo".
	defb 0b3h,090h,0dfh,08ch,096h,09ah,091h,08bh,090h,0dfh,0b5h,09eh,09dh,09eh,08bh,090h	; 208c
	defb 0d3h,0dfh,08fh,09ah,08dh,090h,0dfh,091h,090h,0dfh,08fh,08ah,09ah,09bh,090h,0dfh	; 209c
	defb 097h,09eh,09ch,09ah,08dh,093h,090h,0ddh,0d1h,0f5h	; 20ac
; mensaje 97: Toma _, Jabato".
	defb 0abh,090h,092h,09eh,0dfh,0a0h,0d3h,0dfh,0b5h,09eh,09dh,09eh,08bh,090h,0ddh,0d1h	; 20b6
	defb 0f5h	; 20c6
; mensaje 98: Es de color dorado, tiene poderes mágicos.
	defb 0bah,08ch,0dfh,09bh,09ah,0dfh,09ch,090h,093h,090h,08dh,0dfh,09bh,090h,08dh,09eh	; 20c7
	defb 09bh,090h,0d3h,0dfh,08bh,096h,09ah,091h,09ah,0dfh,08fh,090h,09bh,09ah,08dh,09ah	; 20d7
	defb 08ch,0dfh,092h,0eah,098h,096h,09ch,090h,08ch,0d1h,0f5h	; 20e7
; mensaje 99: / A lo lejos, un corpulento carcelero se pasea por los pasillos.
	defb 0f2h,0beh,0dfh,093h,090h,0dfh,093h,09ah,095h,090h,08ch,0d3h,0dfh,08ah,091h,0dfh	; 20f2
	defb 09ch,090h,08dh,08fh,08ah,093h,09ah,091h,08bh,090h,0dfh,09ch,09eh,08dh,09ch,09ah	; 2102
	defb 093h,09ah,08dh,090h,0dfh,08ch,09ah,0dfh,08fh,09eh,08ch,09ah,09eh,0dfh,08fh,090h	; 2112
	defb 08dh,0dfh,093h,090h,08ch,0dfh,08fh,09eh,08ch,096h,093h,093h,090h,08ch,0d1h,0f5h	; 2122
; mensaje 100: / El carcelero te observa desde el otro lado de los barrotes.
	defb 0f2h,0bah,093h,0dfh,09ch,09eh,08dh,09ch,09ah,093h,09ah,08dh,090h,0dfh,08bh,09ah	; 2132
	defb 0dfh,090h,09dh,08ch,09ah,08dh,089h,09eh,0dfh,09bh,09ah,08ch,09bh,09ah,0dfh,09ah	; 2142
	defb 093h,0dfh,090h,08bh,08dh,090h,0dfh,093h,09eh,09bh,090h,0dfh,09bh,09ah,0dfh,093h	; 2152
	defb 090h,08ch,0dfh,09dh,09eh,08dh,08dh,090h,08bh,09ah,08ch,0d1h,0f5h	; 2162
; mensaje 101: Hábilmente, lo ocultas tras tu espalda para que el carcelero no se de cuenta de que lo tienes.
	defb 0b7h,0eah,09dh,096h,093h,092h,09ah,091h,08bh,09ah,0d3h,0dfh,093h,090h,0dfh,090h	; 216f
	defb 09ch,08ah,093h,08bh,09eh,08ch,0dfh,08bh,08dh,09eh,08ch,0dfh,08bh,08ah,0dfh,09ah	; 217f
	defb 08ch,08fh,09eh,093h,09bh,09eh,0dfh,08fh,09eh,08dh,09eh,0dfh,08eh,08ah,09ah,0dfh	; 218f
	defb 09ah,093h,0dfh,09ch,09eh,08dh,09ch,09ah,093h,09ah,08dh,090h,0dfh,091h,090h,0dfh	; 219f
	defb 08ch,09ah,0dfh,09bh,09ah,0dfh,09ch,08ah,09ah,091h,08bh,09eh,0dfh,09bh,09ah,0dfh	; 21af
	defb 08eh,08ah,09ah,0dfh,093h,090h,0dfh,08bh,096h,09ah,091h,09ah,08ch,0d1h,0f5h	; 21bf
; mensaje 102: No profanes los muertos.
	defb 0b1h,090h,0dfh,08fh,08dh,090h,099h,09eh,091h,09ah,08ch,0dfh,093h,090h,08ch,0dfh	; 21ce
	defb 092h,08ah,09ah,08dh,08bh,090h,08ch,0d1h,0f5h	; 21de
; mensaje 103: (C) 1989 Aventuras A.D.
	defb 0d7h,0bch,0d6h,0dfh,0ceh,0c6h,0c7h,0c6h,0dfh,0beh,089h,09ah,091h,08bh,08ah,08dh	; 21e7
	defb 09eh,08ch,0dfh,0beh,0d1h,0bbh,0d1h,0f5h	; 21f7
; mensaje 104: 
	defb 0f5h	; 21ff
; mensaje 105: Sin que los guardias, medio ebrios, se dieran cuenta, has puesto los polvos en una jarra de cerveza.
	defb 0ach,096h,091h,0dfh,08eh,08ah,09ah,0dfh,093h,090h,08ch,0dfh,098h,08ah,09eh,08dh	; 2200
	defb 09bh,096h,09eh,08ch,0d3h,0dfh,092h,09ah,09bh,096h,090h,0dfh,09ah,09dh,08dh,096h	; 2210
	defb 090h,08ch,0d3h,0dfh,08ch,09ah,0dfh,09bh,096h,09ah,08dh,09eh,091h,0dfh,09ch,08ah	; 2220
	defb 09ah,091h,08bh,09eh,0d3h,0dfh,097h,09eh,08ch,0dfh,08fh,08ah,09ah,08ch,08bh,090h	; 2230
	defb 0dfh,093h,090h,08ch,0dfh,08fh,090h,093h,089h,090h,08ch,0dfh,09ah,091h,0dfh,08ah	; 2240
	defb 091h,09eh,0dfh,095h,09eh,08dh,08dh,09eh,0dfh,09bh,09ah,0dfh,09ch,09ah,08dh,089h	; 2250
	defb 09ah,085h,09eh,0d1h,0f5h	; 2260
; mensaje 106: Tropiezas en la oscuridad, el suelo es muy irregular y te das un mal golpe. Te has desnucado.
	defb 0dfh,0abh,08dh,090h,08fh,096h,09ah,085h,09eh,08ch,0dfh,09ah,091h,0dfh,093h,09eh	; 2265
	defb 0dfh,090h,08ch,09ch,08ah,08dh,096h,09bh,09eh,09bh,0d3h,0dfh,09ah,093h,0dfh,08ch	; 2275
	defb 08ah,09ah,093h,090h,0dfh,09ah,08ch,0dfh,092h,08ah,086h,0dfh,096h,08dh,08dh,09ah	; 2285
	defb 098h,08ah,093h,09eh,08dh,0dfh,086h,0dfh,08bh,09ah,0dfh,09bh,09eh,08ch,0dfh,08ah	; 2295
	defb 091h,0dfh,092h,09eh,093h,0dfh,098h,090h,093h,08fh,09ah,0d1h,0dfh,0abh,09ah,0dfh	; 22a5
	defb 097h,09eh,08ch,0dfh,09bh,09ah,08ch,091h,08ah,09ch,09eh,09bh,090h,0d1h,0f5h	; 22b5
; mensaje 107: Son polvos somníferos.
	defb 0ach,090h,091h,0dfh,08fh,090h,093h,089h,090h,08ch,0dfh,08ch,090h,092h,091h,0e8h	; 22c4
	defb 099h,09ah,08dh,090h,08ch,0d1h,0f5h	; 22d4
; mensaje 108: Es una petaca muy amplia.
	defb 0bah,08ch,0dfh,08ah,091h,09eh,0dfh,08fh,09ah,08bh,09eh,09ch,09eh,0dfh,092h,08ah	; 22db
	defb 086h,0dfh,09eh,092h,08fh,093h,096h,09eh,0d1h,0f5h	; 22eb
; mensaje 109: Examinando _... / 
	defb 0bah,087h,09eh,092h,096h,091h,09eh,091h,09bh,090h,0dfh,0a0h,0d1h,0d1h,0d1h,0f2h	; 22f5
	defb 0f5h	; 2305
; mensaje 110: Es una amplia estancia.
	defb 0bah,08ch,0dfh,08ah,091h,09eh,0dfh,09eh,092h,08fh,093h,096h,09eh,0dfh,09ah,08ch	; 2306
	defb 08bh,09eh,091h,09ch,096h,09eh,0d1h,0f5h	; 2316
; mensaje 111: Dentro de ella hay 
	defb 0bbh,09ah,091h,08bh,08dh,090h,0dfh,09bh,09ah,0dfh,09ah,093h,093h,09eh,0dfh,097h	; 231e
	defb 09eh,086h,0dfh,0f5h	; 232e
; mensaje 112: El exgorila está espatarrao en el suelo y sólo lleva puestas sus ropas de romano.
	defb 0bah,093h,0dfh,09ah,087h,098h,090h,08dh,096h,093h,09eh,0dfh,09ah,08ch,08bh,0eah	; 2332
	defb 0dfh,09ah,08ch,08fh,09eh,08bh,09eh,08dh,08dh,09eh,090h,0dfh,09ah,091h,0dfh,09ah	; 2342
	defb 093h,0dfh,08ch,08ah,09ah,093h,090h,0dfh,086h,0dfh,08ch,0e7h,093h,090h,0dfh,093h	; 2352
	defb 093h,09ah,089h,09eh,0dfh,08fh,08ah,09ah,08ch,08bh,09eh,08ch,0dfh,08ch,08ah,08ch	; 2362
	defb 0dfh,08dh,090h,08fh,09eh,08ch,0dfh,09bh,09ah,0dfh,08dh,090h,092h,09eh,091h,090h	; 2372
	defb 0d1h,0f5h	; 2382
; mensaje 113: El conductor dice: "Si no pagáis no os llevaré a ninguna parte". Y te ignora.
	defb 0bah,093h,0dfh,09ch,090h,091h,09bh,08ah,09ch,08bh,090h,08dh,0dfh,09bh,096h,09ch	; 2384
	defb 09ah,0c5h,0dfh,0ddh,0ach,096h,0dfh,091h,090h,0dfh,08fh,09eh,098h,0eah,096h,08ch	; 2394
	defb 0dfh,091h,090h,0dfh,090h,08ch,0dfh,093h,093h,09ah,089h,09eh,08dh,0e9h,0dfh,09eh	; 23a4
	defb 0dfh,091h,096h,091h,098h,08ah,091h,09eh,0dfh,08fh,09eh,08dh,08bh,09ah,0ddh,0d1h	; 23b4
	defb 0dfh,0a6h,0dfh,08bh,09ah,0dfh,096h,098h,091h,090h,08dh,09eh,0d1h,0f5h	; 23c4
; mensaje 114: Fideo convence a su amigo el caravanero. Subís y la caravana se pone en marcha.
	defb 0b9h,096h,09bh,09ah,090h,0dfh,09ch,090h,091h,089h,09ah,091h,09ch,09ah,0dfh,09eh	; 23d2
	defb 0dfh,08ch,08ah,0dfh,09eh,092h,096h,098h,090h,0dfh,09ah,093h,0dfh,09ch,09eh,08dh	; 23e2
	defb 09eh,089h,09eh,091h,09ah,08dh,090h,0d1h,0dfh,0ach,08ah,09dh,0e8h,08ch,0dfh,086h	; 23f2
	defb 0dfh,093h,09eh,0dfh,09ch,09eh,08dh,09eh,089h,09eh,091h,09eh,0dfh,08ch,09ah,0dfh	; 2402
	defb 08fh,090h,091h,09ah,0dfh,09ah,091h,0dfh,092h,09eh,08dh,09ch,097h,09eh,0d1h,0f5h	; 2412
; mensaje 115: / Fideo reconoce a su amigo Manolaco, el conductor de la caravana, y ambos comienzan a recordar viejos tiempos.
	defb 0f2h,0b9h,096h,09bh,09ah,090h,0dfh,08dh,09ah,09ch,090h,091h,090h,09ch,09ah,0dfh	; 2422
	defb 09eh,0dfh,08ch,08ah,0dfh,09eh,092h,096h,098h,090h,0dfh,0b2h,09eh,091h,090h,093h	; 2432
	defb 09eh,09ch,090h,0d3h,0dfh,09ah,093h,0dfh,09ch,090h,091h,09bh,08ah,09ch,08bh,090h	; 2442
	defb 08dh,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,09ch,09eh,08dh,09eh,089h,09eh,091h,09eh	; 2452
	defb 0d3h,0dfh,086h,0dfh,09eh,092h,09dh,090h,08ch,0dfh,09ch,090h,092h,096h,09ah,091h	; 2462
	defb 085h,09eh,091h,0dfh,09eh,0dfh,08dh,09ah,09ch,090h,08dh,09bh,09eh,08dh,0dfh,089h	; 2472
	defb 096h,09ah,095h,090h,08ch,0dfh,08bh,096h,09ah,092h,08fh,090h,08ch,0d1h,0f5h	; 2482
; mensaje 116: / Son los típicos guardianes carcelarios, rudos y de poco cerebro. Están frente a varias jarras de cerveza.
	defb 0f2h,0ach,090h,091h,0dfh,093h,090h,08ch,0dfh,08bh,0e8h,08fh,096h,09ch,090h,08ch	; 2491
	defb 0dfh,098h,08ah,09eh,08dh,09bh,096h,09eh,091h,09ah,08ch,0dfh,09ch,09eh,08dh,09ch	; 24a1
	defb 09ah,093h,09eh,08dh,096h,090h,08ch,0d3h,0dfh,08dh,08ah,09bh,090h,08ch,0dfh,086h	; 24b1
	defb 0dfh,09bh,09ah,0dfh,08fh,090h,09ch,090h,0dfh,09ch,09ah,08dh,09ah,09dh,08dh,090h	; 24c1
	defb 0d1h,0dfh,0bah,08ch,08bh,0eah,091h,0dfh,099h,08dh,09ah,091h,08bh,09ah,0dfh,09eh	; 24d1
	defb 0dfh,089h,09eh,08dh,096h,09eh,08ch,0dfh,095h,09eh,08dh,08dh,09eh,08ch,0dfh,09bh	; 24e1
	defb 09ah,0dfh,09ch,09ah,08dh,089h,09ah,085h,09eh,0d1h,0f5h	; 24f1
; mensaje 117: Uno de ellos tiene un llamativo anillo.
	defb 0dfh,0aah,091h,090h,0dfh,09bh,09ah,0dfh,09ah,093h,093h,090h,08ch,0dfh,08bh,096h	; 24fc
	defb 09ah,091h,09ah,0dfh,08ah,091h,0dfh,093h,093h,09eh,092h,09eh,08bh,096h,089h,090h	; 250c
	defb 0dfh,09eh,091h,096h,093h,093h,090h,0d1h,0f5h	; 251c
; mensaje 118: Admirada por tu delicadeza, la bella vestal te deja pasar, y se va a plantarla.
	defb 0beh,09bh,092h,096h,08dh,09eh,09bh,09eh,0dfh,08fh,090h,08dh,0dfh,08bh,08ah,0dfh	; 2525
	defb 09bh,09ah,093h,096h,09ch,09eh,09bh,09ah,085h,09eh,0d3h,0dfh,093h,09eh,0dfh,09dh	; 2535
	defb 09ah,093h,093h,09eh,0dfh,089h,09ah,08ch,08bh,09eh,093h,0dfh,08bh,09ah,0dfh,09bh	; 2545
	defb 09ah,095h,09eh,0dfh,08fh,09eh,08ch,09eh,08dh,0d3h,0dfh,086h,0dfh,08ch,09ah,0dfh	; 2555
	defb 089h,09eh,0dfh,09eh,0dfh,08fh,093h,09eh,091h,08bh,09eh,08dh,093h,09eh,0d1h,0f5h	; 2565
; mensaje 119: No sé de dónde quieres sacar eso.
	defb 0b1h,090h,0dfh,08ch,0e9h,0dfh,09bh,09ah,0dfh,09bh,0e7h,091h,09bh,09ah,0dfh,08eh	; 2575
	defb 08ah,096h,09ah,08dh,09ah,08ch,0dfh,08ch,09eh,09ch,09eh,08dh,0dfh,09ah,08ch,090h	; 2585
	defb 0d1h,0f5h	; 2595
; mensaje 120: / Beben y ríen despreocupados. Te han confundido con un carcelero.
	defb 0f2h,0bdh,09ah,09dh,09ah,091h,0dfh,086h,0dfh,08dh,0e8h,09ah,091h,0dfh,09bh,09ah	; 2597
	defb 08ch,08fh,08dh,09ah,090h,09ch,08ah,08fh,09eh,09bh,090h,08ch,0d1h,0dfh,0abh,09ah	; 25a7
	defb 0dfh,097h,09eh,091h,0dfh,09ch,090h,091h,099h,08ah,091h,09bh,096h,09bh,090h,0dfh	; 25b7
	defb 09ch,090h,091h,0dfh,08ah,091h,0dfh,09ch,09eh,08dh,09ch,09ah,093h,09ah,08dh,090h	; 25c7
	defb 0d1h,0f5h	; 25d7
; mensaje 121: Los tres están totalmente drogados. Se escuchan fuertes ronquidos.
	defb 0dfh,0b3h,090h,08ch,0dfh,08bh,08dh,09ah,08ch,0dfh,09ah,08ch,08bh,0eah,091h,0dfh	; 25d9
	defb 08bh,090h,08bh,09eh,093h,092h,09ah,091h,08bh,09ah,0dfh,09bh,08dh,090h,098h,09eh	; 25e9
	defb 09bh,090h,08ch,0d1h,0dfh,0ach,09ah,0dfh,09ah,08ch,09ch,08ah,09ch,097h,09eh,091h	; 25f9
	defb 0dfh,099h,08ah,09ah,08dh,08bh,09ah,08ch,0dfh,08dh,090h,091h,08eh,08ah,096h,09bh	; 2609
	defb 090h,08ch,0d1h,0f5h	; 2619
; mensaje 122: / La caravana transcurre lentamente por 
	defb 0f2h,0b3h,09eh,0dfh,09ch,09eh,08dh,09eh,089h,09eh,091h,09eh,0dfh,08bh,08dh,09eh	; 261d
	defb 091h,08ch,09ch,08ah,08dh,08dh,09ah,0dfh,093h,09ah,091h,08bh,09eh,092h,09ah,091h	; 262d
	defb 08bh,09ah,0dfh,08fh,090h,08dh,0dfh,0f5h	; 263d
; mensaje 123: los bellos campos cargados de tumbas de la Etruria.
	defb 093h,090h,08ch,0dfh,09dh,09ah,093h,093h,090h,08ch,0dfh,09ch,09eh,092h,08fh,090h	; 2645
	defb 08ch,0dfh,09ch,09eh,08dh,098h,09eh,09bh,090h,08ch,0dfh,09bh,09ah,0dfh,08bh,08ah	; 2655
	defb 092h,09dh,09eh,08ch,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,0bah,08bh,08dh,08ah,08dh	; 2665
	defb 096h,09eh,0d1h,0f5h	; 2675
; mensaje 124: las agrestes montañas de la Liguria.
	defb 093h,09eh,08ch,0dfh,09eh,098h,08dh,09ah,08ch,08bh,09ah,08ch,0dfh,092h,090h,091h	; 2679
	defb 08bh,09eh,0e5h,09eh,08ch,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,0b3h,096h,098h,08ah	; 2689
	defb 08dh,096h,09eh,0d1h,0f5h	; 2699
; mensaje 125: los bellos pueblos de la Aquitania.
	defb 093h,090h,08ch,0dfh,09dh,09ah,093h,093h,090h,08ch,0dfh,08fh,08ah,09ah,09dh,093h	; 269e
	defb 090h,08ch,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,0beh,08eh,08ah,096h,08bh,09eh,091h	; 26ae
	defb 096h,09eh,0d1h,0f5h	; 26be
; mensaje 126: el seco paisaje del Sur de la Galia francesa. / {12}El largo viaje ha concluído.
	defb 09ah,093h,0dfh,08ch,09ah,09ch,090h,0dfh,08fh,09eh,096h,08ch,09eh,095h,09ah,0dfh	; 26c2
	defb 09bh,09ah,093h,0dfh,0ach,08ah,08dh,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,0b8h,09eh	; 26d2
	defb 093h,096h,09eh,0dfh,099h,08dh,09eh,091h,09ch,09ah,08ch,09eh,0d1h,0f2h,0f3h,0bah	; 26e2
	defb 093h,0dfh,093h,09eh,08dh,098h,090h,0dfh,089h,096h,09eh,095h,09ah,0dfh,097h,09eh	; 26f2
	defb 0dfh,09ch,090h,091h,09ch,093h,08ah,0e8h,09bh,090h,0d1h,0f5h	; 2702
; mensaje 127: Fideo grita: "¡No salgas de la caravana, Jabato!" / Sales de la caravana en marcha, caes rodando y un te partes el cráneo con la consecuente
; pérdida de masita encefálica.
	defb 0b9h,096h,09bh,09ah,090h,0dfh,098h,08dh,096h,08bh,09eh,0c5h,0dfh,0ddh,0eeh,0b1h	; 270e
	defb 090h,0dfh,08ch,09eh,093h,098h,09eh,08ch,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,09ch	; 271e
	defb 09eh,08dh,09eh,089h,09eh,091h,09eh,0d3h,0dfh,0b5h,09eh,09dh,09eh,08bh,090h,0deh	; 272e
	defb 0ddh,0f2h,0ach,09eh,093h,09ah,08ch,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,09ch,09eh	; 273e
	defb 08dh,09eh,089h,09eh,091h,09eh,0dfh,09ah,091h,0dfh,092h,09eh,08dh,09ch,097h,09eh	; 274e
	defb 0d3h,0dfh,09ch,09eh,09ah,08ch,0dfh,08dh,090h,09bh,09eh,091h,09bh,090h,0dfh,086h	; 275e
	defb 0dfh,08ah,091h,0dfh,08bh,09ah,0dfh,08fh,09eh,08dh,08bh,09ah,08ch,0dfh,09ah,093h	; 276e
	defb 0dfh,09ch,08dh,0eah,091h,09ah,090h,0dfh,09ch,090h,091h,0dfh,093h,09eh,0dfh,09ch	; 277e
	defb 090h,091h,08ch,09ah,09ch,08ah,09ah,091h,08bh,09ah,0dfh,08fh,0e9h,08dh,09bh,096h	; 278e
	defb 09bh,09eh,0dfh,09bh,09ah,0dfh,092h,09eh,08ch,096h,08bh,09eh,0dfh,09ah,091h,09ch	; 279e
	defb 09ah,099h,0eah,093h,096h,09ch,09eh,0d1h,0f5h	; 27ae
; mensaje 128: Los lelos guelelos galos os agalan a los tres y os llevan por la fuerza...
	defb 0b3h,090h,08ch,0dfh,093h,09ah,093h,090h,08ch,0dfh,098h,08ah,09ah,093h,09ah,093h	; 27b7
	defb 090h,08ch,0dfh,098h,09eh,093h,090h,08ch,0dfh,090h,08ch,0dfh,09eh,098h,09eh,093h	; 27c7
	defb 09eh,091h,0dfh,09eh,0dfh,093h,090h,08ch,0dfh,08bh,08dh,09ah,08ch,0dfh,086h,0dfh	; 27d7
	defb 090h,08ch,0dfh,093h,093h,09ah,089h,09eh,091h,0dfh,08fh,090h,08dh,0dfh,093h,09eh	; 27e7
	defb 0dfh,099h,08ah,09ah,08dh,085h,09eh,0d1h,0d1h,0d1h,0f5h	; 27f7
; mensaje 129: Tras unos momentos de confusión aparece el jefe de la tribu, ADix, quien te dice con típico acento galo: "
	defb 0abh,08dh,09eh,08ch,0dfh,08ah,091h,090h,08ch,0dfh,092h,090h,092h,09ah,091h,08bh	; 2802
	defb 090h,08ch,0dfh,09bh,09ah,0dfh,09ch,090h,091h,099h,08ah,08ch,096h,0e7h,091h,0dfh	; 2812
	defb 09eh,08fh,09eh,08dh,09ah,09ch,09ah,0dfh,09ah,093h,0dfh,095h,09ah,099h,09ah,0dfh	; 2822
	defb 09bh,09ah,0dfh,093h,09eh,0dfh,08bh,08dh,096h,09dh,08ah,0d3h,0dfh,0beh,0bbh,096h	; 2832
	defb 087h,0d3h,0dfh,08eh,08ah,096h,09ah,091h,0dfh,08bh,09ah,0dfh,09bh,096h,09ch,09ah	; 2842
	defb 0dfh,09ch,090h,091h,0dfh,08bh,0e8h,08fh,096h,09ch,090h,0dfh,09eh,09ch,09ah,091h	; 2852
	defb 08bh,090h,0dfh,098h,09eh,093h,090h,0c5h,0dfh,0ddh,0f5h	; 2862
; mensaje 130: ADix dice: "
	defb 0beh,0bbh,096h,087h,0dfh,09bh,096h,09ch,09ah,0c5h,0dfh,0ddh,0f5h	; 286d
; mensaje 131: Te lo digo y no me entiendes, te repito y no comprendes. 
	defb 0abh,09ah,0dfh,093h,090h,0dfh,09bh,096h,098h,090h,0dfh,086h,0dfh,091h,090h,0dfh	; 287a
	defb 092h,09ah,0dfh,09ah,091h,08bh,096h,09ah,091h,09bh,09ah,08ch,0d3h,0dfh,08bh,09ah	; 288a
	defb 0dfh,08dh,09ah,08fh,096h,08bh,090h,0dfh,086h,0dfh,091h,090h,0dfh,09ch,090h,092h	; 289a
	defb 08fh,08dh,09ah,091h,09bh,09ah,08ch,0d1h,0dfh,0f5h	; 28aa
; mensaje 132: ¿Quién es el patrono de los pollos? 
	defb 0edh,0aeh,08ah,096h,0e9h,091h,0dfh,09ah,08ch,0dfh,09ah,093h,0dfh,08fh,09eh,08bh	; 28b4
	defb 08dh,090h,091h,090h,0dfh,09bh,09ah,0dfh,093h,090h,08ch,0dfh,08fh,090h,093h,093h	; 28c4
	defb 090h,08ch,0c0h,0dfh,0f5h	; 28d4
; mensaje 133: Verde como el campo, campo no es: Habla como el hombre, hombre no es. 
	defb 0a9h,09ah,08dh,09bh,09ah,0dfh,09ch,090h,092h,090h,0dfh,09ah,093h,0dfh,09ch,09eh	; 28d9
	defb 092h,08fh,090h,0d3h,0dfh,09ch,09eh,092h,08fh,090h,0dfh,091h,090h,0dfh,09ah,08ch	; 28e9
	defb 0c5h,0dfh,0b7h,09eh,09dh,093h,09eh,0dfh,09ch,090h,092h,090h,0dfh,09ah,093h,0dfh	; 28f9
	defb 097h,090h,092h,09dh,08dh,09ah,0d3h,0dfh,097h,090h,092h,09dh,08dh,09ah,0dfh,091h	; 2909
	defb 090h,0dfh,09ah,08ch,0d1h,0dfh,0f5h	; 2919
; mensaje 134: Dime la respuesta".
	defb 0bbh,096h,092h,09ah,0dfh,093h,09eh,0dfh,08dh,09ah,08ch,08fh,08ah,09ah,08ch,08bh	; 2920
	defb 09eh,0ddh,0d1h,0f5h	; 2930
; mensaje 135: ¡Pero qué asnus! No has acertado mis adivinanzas. Me voy defraudado". Y el mago Druidax Estereofónix se aleja hacia un santuario cercano.
	defb 0eeh,0afh,09ah,08dh,090h,0dfh,08eh,08ah,0e9h,0dfh,09eh,08ch,091h,08ah,08ch,0deh	; 2934
	defb 0dfh,0b1h,090h,0dfh,097h,09eh,08ch,0dfh,09eh,09ch,09ah,08dh,08bh,09eh,09bh,090h	; 2944
	defb 0dfh,092h,096h,08ch,0dfh,09eh,09bh,096h,089h,096h,091h,09eh,091h,085h,09eh,08ch	; 2954
	defb 0d1h,0dfh,0b2h,09ah,0dfh,089h,090h,086h,0dfh,09bh,09ah,099h,08dh,09eh,08ah,09bh	; 2964
	defb 09eh,09bh,090h,0ddh,0d1h,0dfh,0a6h,0dfh,09ah,093h,0dfh,092h,09eh,098h,090h,0dfh	; 2974
	defb 0bbh,08dh,08ah,096h,09bh,09eh,087h,0dfh,0bah,08ch,08bh,09ah,08dh,09ah,090h,099h	; 2984
	defb 0e7h,091h,096h,087h,0dfh,08ch,09ah,0dfh,09eh,093h,09ah,095h,09eh,0dfh,097h,09eh	; 2994
	defb 09ch,096h,09eh,0dfh,08ah,091h,0dfh,08ch,09eh,091h,08bh,08ah,09eh,08dh,096h,090h	; 29a4
	defb 0dfh,09ch,09ah,08dh,09ch,09eh,091h,090h,0d1h,0f5h	; 29b4
; mensaje 136: Oui, mon Dieu! Deux points pour l'Spagne..."
	defb 0b0h,08ah,096h,0d3h,0dfh,092h,090h,091h,0dfh,0bbh,096h,09ah,08ah,0deh,0dfh,0bbh	; 29be
	defb 09ah,08ah,087h,0dfh,08fh,090h,096h,091h,08bh,08ch,0dfh,08fh,090h,08ah,08dh,0dfh	; 29ce
	defb 093h,0d8h,0ach,08fh,09eh,098h,091h,09ah,0d1h,0d1h,0d1h,0ddh,0f5h	; 29de
; mensaje 137: Estereofónix dice: "
	defb 0bah,08ch,08bh,09ah,08dh,09ah,090h,099h,0e7h,091h,096h,087h,0dfh,09bh,096h,09ch	; 29eb
	defb 09ah,0c5h,0dfh,0ddh,0f5h	; 29fb
; mensaje 138: Con su fuerza aumentada por la mágica poción, Taurus arremete contra Oburrix. El galo se defiende como puede, pero al final gime de dolor y
; pide compasión. Taurus ríe y con una patada en las enormes posaderas le perdona la vida.
	defb 0bch,090h,091h,0dfh,08ch,08ah,0dfh,099h,08ah,09ah,08dh,085h,09eh,0dfh,09eh,08ah	; 2a00
	defb 092h,09ah,091h,08bh,09eh,09bh,09eh,0dfh,08fh,090h,08dh,0dfh,093h,09eh,0dfh,092h	; 2a10
	defb 0eah,098h,096h,09ch,09eh,0dfh,08fh,090h,09ch,096h,0e7h,091h,0d3h,0dfh,0abh,09eh	; 2a20
	defb 08ah,08dh,08ah,08ch,0dfh,09eh,08dh,08dh,09ah,092h,09ah,08bh,09ah,0dfh,09ch,090h	; 2a30
	defb 091h,08bh,08dh,09eh,0dfh,0b0h,09dh,08ah,08dh,08dh,096h,087h,0d1h,0dfh,0bah,093h	; 2a40
	defb 0dfh,098h,09eh,093h,090h,0dfh,08ch,09ah,0dfh,09bh,09ah,099h,096h,09ah,091h,09bh	; 2a50
	defb 09ah,0dfh,09ch,090h,092h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,0d3h,0dfh,08fh,09ah	; 2a60
	defb 08dh,090h,0dfh,09eh,093h,0dfh,099h,096h,091h,09eh,093h,0dfh,098h,096h,092h,09ah	; 2a70
	defb 0dfh,09bh,09ah,0dfh,09bh,090h,093h,090h,08dh,0dfh,086h,0dfh,08fh,096h,09bh,09ah	; 2a80
	defb 0dfh,09ch,090h,092h,08fh,09eh,08ch,096h,0e7h,091h,0d1h,0dfh,0abh,09eh,08ah,08dh	; 2a90
	defb 08ah,08ch,0dfh,08dh,0e8h,09ah,0dfh,086h,0dfh,09ch,090h,091h,0dfh,08ah,091h,09eh	; 2aa0
	defb 0dfh,08fh,09eh,08bh,09eh,09bh,09eh,0dfh,09ah,091h,0dfh,093h,09eh,08ch,0dfh,09ah	; 2ab0
	defb 091h,090h,08dh,092h,09ah,08ch,0dfh,08fh,090h,08ch,09eh,09bh,09ah,08dh,09eh,08ch	; 2ac0
	defb 0dfh,093h,09ah,0dfh,08fh,09ah,08dh,09bh,090h,091h,09eh,0dfh,093h,09eh,0dfh,089h	; 2ad0
	defb 096h,09bh,09eh,0d1h,0f5h	; 2ae0
; mensaje 139: Oburrix arremete contra Taurus. Este se defiende como puede de la mole humana, pero al final gime de dolor y pide compasión. Oburrix ríe, le
; da una patada en la espinilla a Taurus y éste cae revolcándose al suelo.
	defb 0b0h,09dh,08ah,08dh,08dh,096h,087h,0dfh,09eh,08dh,08dh,09ah,092h,09ah,08bh,09ah	; 2ae5
	defb 0dfh,09ch,090h,091h,08bh,08dh,09eh,0dfh,0abh,09eh,08ah,08dh,08ah,08ch,0d1h,0dfh	; 2af5
	defb 0bah,08ch,08bh,09ah,0dfh,08ch,09ah,0dfh,09bh,09ah,099h,096h,09ah,091h,09bh,09ah	; 2b05
	defb 0dfh,09ch,090h,092h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,0dfh,09bh,09ah,0dfh,093h	; 2b15
	defb 09eh,0dfh,092h,090h,093h,09ah,0dfh,097h,08ah,092h,09eh,091h,09eh,0d3h,0dfh,08fh	; 2b25
	defb 09ah,08dh,090h,0dfh,09eh,093h,0dfh,099h,096h,091h,09eh,093h,0dfh,098h,096h,092h	; 2b35
	defb 09ah,0dfh,09bh,09ah,0dfh,09bh,090h,093h,090h,08dh,0dfh,086h,0dfh,08fh,096h,09bh	; 2b45
	defb 09ah,0dfh,09ch,090h,092h,08fh,09eh,08ch,096h,0e7h,091h,0d1h,0dfh,0b0h,09dh,08ah	; 2b55
	defb 08dh,08dh,096h,087h,0dfh,08dh,0e8h,09ah,0d3h,0dfh,093h,09ah,0dfh,09bh,09eh,0dfh	; 2b65
	defb 08ah,091h,09eh,0dfh,08fh,09eh,08bh,09eh,09bh,09eh,0dfh,09ah,091h,0dfh,093h,09eh	; 2b75
	defb 0dfh,09ah,08ch,08fh,096h,091h,096h,093h,093h,09eh,0dfh,09eh,0dfh,0abh,09eh,08ah	; 2b85
	defb 08dh,08ah,08ch,0dfh,086h,0dfh,0e9h,08ch,08bh,09ah,0dfh,09ch,09eh,09ah,0dfh,08dh	; 2b95
	defb 09ah,089h,090h,093h,09ch,0eah,091h,09bh,090h,08ch,09ah,0dfh,09eh,093h,0dfh,08ch	; 2ba5
	defb 08ah,09ah,093h,090h,0d1h,0f5h	; 2bb5
; mensaje 140: Has acertado todas. Como premio, ten esta poción". Estereofónix te ofrece una poción mágica.
	defb 0b7h,09eh,08ch,0dfh,09eh,09ch,09ah,08dh,08bh,09eh,09bh,090h,0dfh,08bh,090h,09bh	; 2bbb
	defb 09eh,08ch,0d1h,0dfh,0bch,090h,092h,090h,0dfh,08fh,08dh,09ah,092h,096h,090h,0d3h	; 2bcb
	defb 0dfh,08bh,09ah,091h,0dfh,09ah,08ch,08bh,09eh,0dfh,08fh,090h,09ch,096h,0e7h,091h	; 2bdb
	defb 0ddh,0d1h,0dfh,0bah,08ch,08bh,09ah,08dh,09ah,090h,099h,0e7h,091h,096h,087h,0dfh	; 2beb
	defb 08bh,09ah,0dfh,090h,099h,08dh,09ah,09ch,09ah,0dfh,08ah,091h,09eh,0dfh,08fh,090h	; 2bfb
	defb 09ch,096h,0e7h,091h,0dfh,092h,0eah,098h,096h,09ch,09eh,0d1h,0f5h	; 2c0b
; mensaje 141: ¿Por qué me miras con esa cara? ¿No te gusto?"
	defb 0edh,0afh,090h,08dh,0dfh,08eh,08ah,0e9h,0dfh,092h,09ah,0dfh,092h,096h,08dh,09eh	; 2c18
	defb 08ch,0dfh,09ch,090h,091h,0dfh,09ah,08ch,09eh,0dfh,09ch,09eh,08dh,09eh,0c0h,0dfh	; 2c28
	defb 0edh,0b1h,090h,0dfh,08bh,09ah,0dfh,098h,08ah,08ch,08bh,090h,0c0h,0ddh,0f5h	; 2c38
; mensaje 142: Es una joven y bella muchacha.
	defb 0bah,08ch,0dfh,08ah,091h,09eh,0dfh,095h,090h,089h,09ah,091h,0dfh,086h,0dfh,09dh	; 2c47
	defb 09ah,093h,093h,09eh,0dfh,092h,08ah,09ch,097h,09eh,09ch,097h,09eh,0d1h,0f5h	; 2c57
; mensaje 143: Muy sorprendida por tu desmedida acción, la joven te suelta una sonora bofetada.
	defb 0b2h,08ah,086h,0dfh,08ch,090h,08dh,08fh,08dh,09ah,091h,09bh,096h,09bh,09eh,0dfh	; 2c66
	defb 08fh,090h,08dh,0dfh,08bh,08ah,0dfh,09bh,09ah,08ch,092h,09ah,09bh,096h,09bh,09eh	; 2c76
	defb 0dfh,09eh,09ch,09ch,096h,0e7h,091h,0d3h,0dfh,093h,09eh,0dfh,095h,090h,089h,09ah	; 2c86
	defb 091h,0dfh,08bh,09ah,0dfh,08ch,08ah,09ah,093h,08bh,09eh,0dfh,08ah,091h,09eh,0dfh	; 2c96
	defb 08ch,090h,091h,090h,08dh,09eh,0dfh,09dh,090h,099h,09ah,08bh,09eh,09bh,09eh,0d1h	; 2ca6
	defb 0f5h	; 2cb6
; mensaje 144: Oyes a Fideo que grita: "¡Jaby, socorro, tengo miedo!"
	defb 0dfh,0b0h,086h,09ah,08ch,0dfh,09eh,0dfh,0b9h,096h,09bh,09ah,090h,0dfh,08eh,08ah	; 2cb7
	defb 09ah,0dfh,098h,08dh,096h,08bh,09eh,0c5h,0dfh,0ddh,0eeh,0b5h,09eh,09dh,086h,0d3h	; 2cc7
	defb 0dfh,08ch,090h,09ch,090h,08dh,08dh,090h,0d3h,0dfh,08bh,09ah,091h,098h,090h,0dfh	; 2cd7
	defb 092h,096h,09ah,09bh,090h,0deh,0ddh,0f5h	; 2ce7
; mensaje 145: Cállate, Fideo, me tienes hasta los coquitos".
	defb 0bch,0eah,093h,093h,09eh,08bh,09ah,0d3h,0dfh,0b9h,096h,09bh,09ah,090h,0d3h,0dfh	; 2cef
	defb 092h,09ah,0dfh,08bh,096h,09ah,091h,09ah,08ch,0dfh,097h,09eh,08ch,08bh,09eh,0dfh	; 2cff
	defb 093h,090h,08ch,0dfh,09ch,090h,08eh,08ah,096h,08bh,090h,08ch,0ddh,0d1h,0f5h	; 2d0f
; mensaje 146: No hay ninguna salida
	defb 0b1h,090h,0dfh,097h,09eh,086h,0dfh,091h,096h,091h,098h,08ah,091h,09eh,0dfh,08ch	; 2d1e
	defb 09eh,093h,096h,09bh,09eh,0f5h	; 2d2e
; mensaje 147: Norte
	defb 0b1h,090h,08dh,08bh,09ah,0f5h	; 2d34
; mensaje 148: Sur
	defb 0ach,08ah,08dh,0f5h	; 2d3a
; mensaje 149: Este
	defb 0bah,08ch,08bh,09ah,0f5h	; 2d3e
; mensaje 150: Oeste
	defb 0b0h,09ah,08ch,08bh,09ah,0f5h	; 2d43
; mensaje 151: Subir
	defb 0ach,08ah,09dh,096h,08dh,0f5h	; 2d49
; mensaje 152: Bajar
	defb 0bdh,09eh,095h,09eh,08dh,0f5h	; 2d4f
; mensaje 153: Entrar
	defb 0bah,091h,08bh,08dh,09eh,08dh,0f5h	; 2d55
; mensaje 154: Salir
	defb 0ach,09eh,093h,096h,08dh,0f5h	; 2d5c
; mensaje 155: PRESENTAN
	defb 0afh,0adh,0bah,0ach,0bah,0b1h,0abh,0beh,0b1h,0f5h	; 2d62
; mensaje 156: / El gigante queda muerto en medio de la calzada.
	defb 0f2h,0bah,093h,0dfh,098h,096h,098h,09eh,091h,08bh,09ah,0dfh,08eh,08ah,09ah,09bh	; 2d6c
	defb 09eh,0dfh,092h,08ah,09ah,08dh,08bh,090h,0dfh,09ah,091h,0dfh,092h,09ah,09bh,096h	; 2d7c
	defb 090h,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,09ch,09eh,093h,085h,09eh,09bh,09eh,0d1h	; 2d8c
	defb 0f5h	; 2d9c
; mensaje 157: / El jefe de la tribu, al ver las ropas que llevas, exclama: "¡Eres un maldito romano!"
	defb 0f2h,0bah,093h,0dfh,095h,09ah,099h,09ah,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,08bh	; 2d9d
	defb 08dh,096h,09dh,08ah,0d3h,0dfh,09eh,093h,0dfh,089h,09ah,08dh,0dfh,093h,09eh,08ch	; 2dad
	defb 0dfh,08dh,090h,08fh,09eh,08ch,0dfh,08eh,08ah,09ah,0dfh,093h,093h,09ah,089h,09eh	; 2dbd
	defb 08ch,0d3h,0dfh,09ah,087h,09ch,093h,09eh,092h,09eh,0c5h,0dfh,0ddh,0eeh,0bah,08dh	; 2dcd
	defb 09ah,08ch,0dfh,08ah,091h,0dfh,092h,09eh,093h,09bh,096h,08bh,090h,0dfh,08dh,090h	; 2ddd
	defb 092h,09eh,091h,090h,0deh,0ddh,0f5h	; 2ded
; mensaje 158: ¡Exacto! De eso se trata.
	defb 0eeh,0bah,087h,09eh,09ch,08bh,090h,0deh,0dfh,0bbh,09ah,0dfh,09ah,08ch,090h,0dfh	; 2df4
	defb 08ch,09ah,0dfh,08bh,08dh,09eh,08bh,09eh,0d1h,0f5h	; 2e04
; mensaje 159: Las salidas posibles son 
	defb 0b3h,09eh,08ch,0dfh,08ch,09eh,093h,096h,09bh,09eh,08ch,0dfh,08fh,090h,08ch,096h	; 2e0e
	defb 09dh,093h,09ah,08ch,0dfh,08ch,090h,091h,0dfh,0f5h	; 2e1e
; mensaje 160: .
	defb 0d1h,0f5h	; 2e28
; mensaje 161: , 
	defb 0d3h,0dfh,0f5h	; 2e2a
; mensaje 162: y 
	defb 0dfh,086h,0dfh,0f5h	; 2e2d
; mensaje 163: La única salida es 
	defb 0b3h,09eh,0dfh,0e6h,091h,096h,09ch,09eh,0dfh,08ch,09eh,093h,096h,09bh,09eh,0dfh	; 2e31
	defb 09ah,08ch,0dfh,0f5h	; 2e41
; mensaje 164: 
	defb 0f5h	; 2e45
; mensaje 165: ¡Para pasar debemos deshacernos de él!"
	defb 0eeh,0afh,09eh,08dh,09eh,0dfh,08fh,09eh,08ch,09eh,08dh,0dfh,09bh,09ah,09dh,09ah	; 2e46
	defb 092h,090h,08ch,0dfh,09bh,09ah,08ch,097h,09eh,09ch,09ah,08dh,091h,090h,08ch,0dfh	; 2e56
	defb 09bh,09ah,0dfh,0e9h,093h,0deh,0ddh,0f5h	; 2e66
; mensaje 166: Aquí están tus dos amigos.
	defb 0dfh,0beh,08eh,08ah,0e8h,0dfh,09ah,08ch,08bh,0eah,091h,0dfh,08bh,08ah,08ch,0dfh	; 2e6e
	defb 09bh,090h,08ch,0dfh,09eh,092h,096h,098h,090h,08ch,0d1h,0f5h	; 2e7e
; mensaje 167: Aquí está Taurus.
	defb 0dfh,0beh,08eh,08ah,0e8h,0dfh,09ah,08ch,08bh,0eah,0dfh,0abh,09eh,08ah,08dh,08ah	; 2e8a
	defb 08ch,0d1h,0f5h	; 2e9a
; mensaje 168: ¡Has quemado la petaca!
	defb 0eeh,0b7h,09eh,08ch,0dfh,08eh,08ah,09ah,092h,09eh,09bh,090h,0dfh,093h,09eh,0dfh	; 2e9d
	defb 08fh,09ah,08bh,09eh,09ch,09eh,0deh,0f5h	; 2ead
; mensaje 169: ¡Tiene las llaves de las celdas!
	defb 0eeh,0abh,096h,09ah,091h,09ah,0dfh,093h,09eh,08ch,0dfh,093h,093h,09eh,089h,09ah	; 2eb5
	defb 08ch,0dfh,09bh,09ah,0dfh,093h,09eh,08ch,0dfh,09ch,09ah,093h,09bh,09eh,08ch,0deh	; 2ec5
	defb 0f5h	; 2ed5
; mensaje 170: Es un líquido repulsivo.
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,093h,0e8h,08eh,08ah,096h,09bh,090h,0dfh,08dh,09ah	; 2ed6
	defb 08fh,08ah,093h,08ch,096h,089h,090h,0d1h,0f5h	; 2ee6
; mensaje 171: Olorosa, vaporosa y muy hermosa.
	defb 0b0h,093h,090h,08dh,090h,08ch,09eh,0d3h,0dfh,089h,09eh,08fh,090h,08dh,090h,08ch	; 2eef
	defb 09eh,0dfh,086h,0dfh,092h,08ah,086h,0dfh,097h,09ah,08dh,092h,090h,08ch,09eh,0d1h	; 2eff
	defb 0f5h	; 2f0f
; mensaje 172: Hay algunas llenas y otras vacías.
	defb 0b7h,09eh,086h,0dfh,09eh,093h,098h,08ah,091h,09eh,08ch,0dfh,093h,093h,09ah,091h	; 2f10
	defb 09eh,08ch,0dfh,086h,0dfh,090h,08bh,08dh,09eh,08ch,0dfh,089h,09eh,09ch,0e8h,09eh	; 2f20
	defb 08ch,0d1h,0f5h	; 2f30
; mensaje 173: ¡Foetidus!
	defb 0eeh,0b9h,090h,09ah,08bh,096h,09bh,08ah,08ch,0deh,0f5h	; 2f33
; mensaje 174: No gracias. No necesito nada".
	defb 0b1h,090h,0dfh,098h,08dh,09eh,09ch,096h,09eh,08ch,0d1h,0dfh,0b1h,090h,0dfh,091h	; 2f3e
	defb 09ah,09ch,09ah,08ch,096h,08bh,090h,0dfh,091h,09eh,09bh,09eh,0ddh,0d1h,0f5h	; 2f4e
; mensaje 175: Son varias caravanas, una de ellas la dirije un malencarado sujeto.
	defb 0ach,090h,091h,0dfh,089h,09eh,08dh,096h,09eh,08ch,0dfh,09ch,09eh,08dh,09eh,089h	; 2f5d
	defb 09eh,091h,09eh,08ch,0d3h,0dfh,08ah,091h,09eh,0dfh,09bh,09ah,0dfh,09ah,093h,093h	; 2f6d
	defb 09eh,08ch,0dfh,093h,09eh,0dfh,09bh,096h,08dh,096h,095h,09ah,0dfh,08ah,091h,0dfh	; 2f7d
	defb 092h,09eh,093h,09ah,091h,09ch,09eh,08dh,09eh,09bh,090h,0dfh,08ch,08ah,095h,09ah	; 2f8d
	defb 08bh,090h,0d1h,0f5h	; 2f9d
; mensaje 176: Es un lugar muy tranquilo y fresco, cercano a un gran santuario Galo.
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,093h,08ah,098h,09eh,08dh,0dfh,092h,08ah,086h,0dfh	; 2fa1
	defb 08bh,08dh,09eh,091h,08eh,08ah,096h,093h,090h,0dfh,086h,0dfh,099h,08dh,09ah,08ch	; 2fb1
	defb 09ch,090h,0d3h,0dfh,09ch,09ah,08dh,09ch,09eh,091h,090h,0dfh,09eh,0dfh,08ah,091h	; 2fc1
	defb 0dfh,098h,08dh,09eh,091h,0dfh,08ch,09eh,091h,08bh,08ah,09eh,08dh,096h,090h,0dfh	; 2fd1
	defb 0b8h,09eh,093h,090h,0d1h,0f5h	; 2fe1
; mensaje 177: ¡Ay, viajero! Si yo te contara...", y emite una sonrisita sarcástica.
	defb 0eeh,0beh,086h,0d3h,0dfh,089h,096h,09eh,095h,09ah,08dh,090h,0deh,0dfh,0ach,096h	; 2fe7
	defb 0dfh,086h,090h,0dfh,08bh,09ah,0dfh,09ch,090h,091h,08bh,09eh,08dh,09eh,0d1h,0d1h	; 2ff7
	defb 0d1h,0ddh,0d3h,0dfh,086h,0dfh,09ah,092h,096h,08bh,09ah,0dfh,08ah,091h,09eh,0dfh	; 3007
	defb 08ch,090h,091h,08dh,096h,08ch,096h,08bh,09eh,0dfh,08ch,09eh,08dh,09ch,0eah,08ch	; 3017
	defb 08bh,096h,09ch,09eh,0d1h,0f5h	; 3027
; mensaje 178: ¿Por qué no subimos?"
	defb 0edh,0afh,090h,08dh,0dfh,08eh,08ah,0e9h,0dfh,091h,090h,0dfh,08ch,08ah,09dh,096h	; 302d
	defb 092h,090h,08ch,0c0h,0ddh,0f5h	; 303d
; mensaje 179: Está muy lejos.
	defb 0bah,08ch,08bh,0eah,0dfh,092h,08ah,086h,0dfh,093h,09ah,095h,090h,08ch,0d1h,0f5h	; 3043
; mensaje 180: En la jaula no está.
	defb 0bah,091h,0dfh,093h,09eh,0dfh,095h,09eh,08ah,093h,09eh,0dfh,091h,090h,0dfh,09ah	; 3053
	defb 08ch,08bh,0eah,0d1h,0f5h	; 3063
; mensaje 181: Yo paso, no es asunto mío".
	defb 0a6h,090h,0dfh,08fh,09eh,08ch,090h,0d3h,0dfh,091h,090h,0dfh,09ah,08ch,0dfh,09eh	; 3068
	defb 08ch,08ah,091h,08bh,090h,0dfh,092h,0e8h,090h,0ddh,0d1h,0f5h	; 3078
; mensaje 182: ¡Puaj, huele asqueroso!", y se la zampa de un trago.
	defb 0eeh,0afh,08ah,09eh,095h,0d3h,0dfh,097h,08ah,09ah,093h,09ah,0dfh,09eh,08ch,08eh	; 3084
	defb 08ah,09ah,08dh,090h,08ch,090h,0deh,0ddh,0d3h,0dfh,086h,0dfh,08ch,09ah,0dfh,093h	; 3094
	defb 09eh,0dfh,085h,09eh,092h,08fh,09eh,0dfh,09bh,09ah,0dfh,08ah,091h,0dfh,08bh,08dh	; 30a4
	defb 09eh,098h,090h,0d1h,0f5h	; 30b4
; mensaje 183: Lo examinas con atención y descubres que... ¡eres tú!
	defb 0b3h,090h,0dfh,09ah,087h,09eh,092h,096h,091h,09eh,08ch,0dfh,09ch,090h,091h,0dfh	; 30b9
	defb 09eh,08bh,09ah,091h,09ch,096h,0e7h,091h,0dfh,086h,0dfh,09bh,09ah,08ch,09ch,08ah	; 30c9
	defb 09dh,08dh,09ah,08ch,0dfh,08eh,08ah,09ah,0d1h,0d1h,0d1h,0dfh,0eeh,09ah,08dh,09ah	; 30d9
	defb 08ch,0dfh,08bh,0e6h,0deh,0f5h	; 30e9
; mensaje 184: {11}Agradecemos la colaboración totalmente interesada de Juan José Muñoz Falcó (Yiepp) por su vital ayuda en los ambientantes textos, Eva
; Samitier Cáceres (que no de Badajoz) por su constante fonomanía, Timoteo Juan Gilberts (staggerer in the nit) por sus siete mil ochocientas
; cuarenta y cinco versiones diarias del DAAD y por no poner más de tres veces seguidas la cinta de Caruso. {12}{11}... a Mocodore por los
; mejores sistemas de disco. / ... a IBEME por todos los cuatro colores de CaGA. / ... a Amistrad por sus neveras. / ... a Mesekis por su
; facilidad de acceso a pantalla. / ... a Soltari por su ROM Versión 2. /  / Por cierto, si has conseguido el juego pirateado... ¡¡ Nuestra
; maldición te seguirá eternamente !! {12}{11}También se agradece la inspiración (en algún caso absorbente) de las agraciadas y cimbreantes
; musas Marta, Nuria e Irene. /  / Ingredientes de una paella valenciana para tres personas: Arroz ZOZ, cuchara de madera y buen hambre, regada
; con rosado Utiel-Requena. {12}{11}Y ahora una serie de pensamientos profundos por parte del Equipo AD... /  / Hola. (Mr. Darder) /  /
; Computer illiteracy is not terminal. (Timbo) {12}{11}El vacío de la existencia no me compromete a nada. (Charlie) /  / La insoportable
; levedad del ser es la muestra etérea de los místicos caminos que conducen a la nada cósmica que nos rodea opresivamente... (Juajito) /  / Ji,
; ji, ji, ji (Supervisator) {12}{11}Cada contratiempo tiene su consecuencia, inmediata o a largo plazo, por lo que no debemos asombrarnos ante
; estas adversidades. (Balolito) /  / Adiós. (Mr. Darder) /  /  / ¡Borrad inmediatamente todo esto! (Andy baby) {12}{11}Bueeeno...
	defb 0f4h,0beh,098h,08dh,09eh,09bh,09ah,09ch,09ah,092h,090h,08ch,0dfh,093h,09eh,0dfh	; 30ef
	defb 09ch,090h,093h,09eh,09dh,090h,08dh,09eh,09ch,096h,0e7h,091h,0dfh,08bh,090h,08bh	; 30ff
	defb 09eh,093h,092h,09ah,091h,08bh,09ah,0dfh,096h,091h,08bh,09ah,08dh,09ah,08ch,09eh	; 310f
	defb 09bh,09eh,0dfh,09bh,09ah,0dfh,0b5h,08ah,09eh,091h,0dfh,0b5h,090h,08ch,0e9h,0dfh	; 311f
	defb 0b2h,08ah,0e5h,090h,085h,0dfh,0b9h,09eh,093h,09ch,0e7h,0dfh,0d7h,0a6h,096h,09ah	; 312f
	defb 08fh,08fh,0d6h,0dfh,08fh,090h,08dh,0dfh,08ch,08ah,0dfh,089h,096h,08bh,09eh,093h	; 313f
	defb 0dfh,09eh,086h,08ah,09bh,09eh,0dfh,09ah,091h,0dfh,093h,090h,08ch,0dfh,09eh,092h	; 314f
	defb 09dh,096h,09ah,091h,08bh,09eh,091h,08bh,09ah,08ch,0dfh,08bh,09ah,087h,08bh,090h	; 315f
	defb 08ch,0d3h,0dfh,0bah,089h,09eh,0dfh,0ach,09eh,092h,096h,08bh,096h,09ah,08dh,0dfh	; 316f
	defb 0bch,0eah,09ch,09ah,08dh,09ah,08ch,0dfh,0d7h,08eh,08ah,09ah,0dfh,091h,090h,0dfh	; 317f
	defb 09bh,09ah,0dfh,0bdh,09eh,09bh,09eh,095h,090h,085h,0d6h,0dfh,08fh,090h,08dh,0dfh	; 318f
	defb 08ch,08ah,0dfh,09ch,090h,091h,08ch,08bh,09eh,091h,08bh,09ah,0dfh,099h,090h,091h	; 319f
	defb 090h,092h,09eh,091h,0e8h,09eh,0d3h,0dfh,0abh,096h,092h,090h,08bh,09ah,090h,0dfh	; 31af
	defb 0b5h,08ah,09eh,091h,0dfh,0b8h,096h,093h,09dh,09ah,08dh,08bh,08ch,0dfh,0d7h,08ch	; 31bf
	defb 08bh,09eh,098h,098h,09ah,08dh,09ah,08dh,0dfh,096h,091h,0dfh,08bh,097h,09ah,0dfh	; 31cf
	defb 091h,096h,08bh,0d6h,0dfh,08fh,090h,08dh,0dfh,08ch,08ah,08ch,0dfh,08ch,096h,09ah	; 31df
	defb 08bh,09ah,0dfh,092h,096h,093h,0dfh,090h,09ch,097h,090h,09ch,096h,09ah,091h,08bh	; 31ef
	defb 09eh,08ch,0dfh,09ch,08ah,09eh,08dh,09ah,091h,08bh,09eh,0dfh,086h,0dfh,09ch,096h	; 31ff
	defb 091h,09ch,090h,0dfh,089h,09ah,08dh,08ch,096h,090h,091h,09ah,08ch,0dfh,09bh,096h	; 320f
	defb 09eh,08dh,096h,09eh,08ch,0dfh,09bh,09ah,093h,0dfh,0bbh,0beh,0beh,0bbh,0dfh,086h	; 321f
	defb 0dfh,08fh,090h,08dh,0dfh,091h,090h,0dfh,08fh,090h,091h,09ah,08dh,0dfh,092h,0eah	; 322f
	defb 08ch,0dfh,09bh,09ah,0dfh,08bh,08dh,09ah,08ch,0dfh,089h,09ah,09ch,09ah,08ch,0dfh	; 323f
	defb 08ch,09ah,098h,08ah,096h,09bh,09eh,08ch,0dfh,093h,09eh,0dfh,09ch,096h,091h,08bh	; 324f
	defb 09eh,0dfh,09bh,09ah,0dfh,0bch,09eh,08dh,08ah,08ch,090h,0d1h,0dfh,0f3h,0f4h,0d1h	; 325f
	defb 0d1h,0d1h,0dfh,09eh,0dfh,0b2h,090h,09ch,090h,09bh,090h,08dh,09ah,0dfh,08fh,090h	; 326f
	defb 08dh,0dfh,093h,090h,08ch,0dfh,092h,09ah,095h,090h,08dh,09ah,08ch,0dfh,08ch,096h	; 327f
	defb 08ch,08bh,09ah,092h,09eh,08ch,0dfh,09bh,09ah,0dfh,09bh,096h,08ch,09ch,090h,0d1h	; 328f
	defb 0f2h,0d1h,0d1h,0d1h,0dfh,09eh,0dfh,0b6h,0bdh,0bah,0b2h,0bah,0dfh,08fh,090h,08dh	; 329f
	defb 0dfh,08bh,090h,09bh,090h,08ch,0dfh,093h,090h,08ch,0dfh,09ch,08ah,09eh,08bh,08dh	; 32af
	defb 090h,0dfh,09ch,090h,093h,090h,08dh,09ah,08ch,0dfh,09bh,09ah,0dfh,0bch,09eh,0b8h	; 32bf
	defb 0beh,0d1h,0f2h,0d1h,0d1h,0d1h,0dfh,09eh,0dfh,0beh,092h,096h,08ch,08bh,08dh,09eh	; 32cf
	defb 09bh,0dfh,08fh,090h,08dh,0dfh,08ch,08ah,08ch,0dfh,091h,09ah,089h,09ah,08dh,09eh	; 32df
	defb 08ch,0d1h,0f2h,0d1h,0d1h,0d1h,0dfh,09eh,0dfh,0b2h,09ah,08ch,09ah,094h,096h,08ch	; 32ef
	defb 0dfh,08fh,090h,08dh,0dfh,08ch,08ah,0dfh,099h,09eh,09ch,096h,093h,096h,09bh,09eh	; 32ff
	defb 09bh,0dfh,09bh,09ah,0dfh,09eh,09ch,09ch,09ah,08ch,090h,0dfh,09eh,0dfh,08fh,09eh	; 330f
	defb 091h,08bh,09eh,093h,093h,09eh,0d1h,0f2h,0d1h,0d1h,0d1h,0dfh,09eh,0dfh,0ach,090h	; 331f
	defb 093h,08bh,09eh,08dh,096h,0dfh,08fh,090h,08dh,0dfh,08ch,08ah,0dfh,0adh,0b0h,0b2h	; 332f
	defb 0dfh,0a9h,09ah,08dh,08ch,096h,0e7h,091h,0dfh,0cdh,0d1h,0f2h,0f2h,0afh,090h,08dh	; 333f
	defb 0dfh,09ch,096h,09ah,08dh,08bh,090h,0d3h,0dfh,08ch,096h,0dfh,097h,09eh,08ch,0dfh	; 334f
	defb 09ch,090h,091h,08ch,09ah,098h,08ah,096h,09bh,090h,0dfh,09ah,093h,0dfh,095h,08ah	; 335f
	defb 09ah,098h,090h,0dfh,08fh,096h,08dh,09eh,08bh,09ah,09eh,09bh,090h,0d1h,0d1h,0d1h	; 336f
	defb 0dfh,0eeh,0eeh,0dfh,0b1h,08ah,09ah,08ch,08bh,08dh,09eh,0dfh,092h,09eh,093h,09bh	; 337f
	defb 096h,09ch,096h,0e7h,091h,0dfh,08bh,09ah,0dfh,08ch,09ah,098h,08ah,096h,08dh,0eah	; 338f
	defb 0dfh,09ah,08bh,09ah,08dh,091h,09eh,092h,09ah,091h,08bh,09ah,0dfh,0deh,0deh,0dfh	; 339f
	defb 0f3h,0f4h,0abh,09eh,092h,09dh,096h,0e9h,091h,0dfh,08ch,09ah,0dfh,09eh,098h,08dh	; 33af
	defb 09eh,09bh,09ah,09ch,09ah,0dfh,093h,09eh,0dfh,096h,091h,08ch,08fh,096h,08dh,09eh	; 33bf
	defb 09ch,096h,0e7h,091h,0dfh,0d7h,09ah,091h,0dfh,09eh,093h,098h,0e6h,091h,0dfh,09ch	; 33cf
	defb 09eh,08ch,090h,0dfh,09eh,09dh,08ch,090h,08dh,09dh,09ah,091h,08bh,09ah,0d6h,0dfh	; 33df
	defb 09bh,09ah,0dfh,093h,09eh,08ch,0dfh,09eh,098h,08dh,09eh,09ch,096h,09eh,09bh,09eh	; 33ef
	defb 08ch,0dfh,086h,0dfh,09ch,096h,092h,09dh,08dh,09ah,09eh,091h,08bh,09ah,08ch,0dfh	; 33ff
	defb 092h,08ah,08ch,09eh,08ch,0dfh,0b2h,09eh,08dh,08bh,09eh,0d3h,0dfh,0b1h,08ah,08dh	; 340f
	defb 096h,09eh,0dfh,09ah,0dfh,0b6h,08dh,09ah,091h,09ah,0d1h,0f2h,0f2h,0b6h,091h,098h	; 341f
	defb 08dh,09ah,09bh,096h,09ah,091h,08bh,09ah,08ch,0dfh,09bh,09ah,0dfh,08ah,091h,09eh	; 342f
	defb 0dfh,08fh,09eh,09ah,093h,093h,09eh,0dfh,089h,09eh,093h,09ah,091h,09ch,096h,09eh	; 343f
	defb 091h,09eh,0dfh,08fh,09eh,08dh,09eh,0dfh,08bh,08dh,09ah,08ch,0dfh,08fh,09ah,08dh	; 344f
	defb 08ch,090h,091h,09eh,08ch,0c5h,0dfh,0beh,08dh,08dh,090h,085h,0dfh,0a5h,0b0h,0a5h	; 345f
	defb 0d3h,0dfh,09ch,08ah,09ch,097h,09eh,08dh,09eh,0dfh,09bh,09ah,0dfh,092h,09eh,09bh	; 346f
	defb 09ah,08dh,09eh,0dfh,086h,0dfh,09dh,08ah,09ah,091h,0dfh,097h,09eh,092h,09dh,08dh	; 347f
	defb 09ah,0d3h,0dfh,08dh,09ah,098h,09eh,09bh,09eh,0dfh,09ch,090h,091h,0dfh,08dh,090h	; 348f
	defb 08ch,09eh,09bh,090h,0dfh,0aah,08bh,096h,09ah,093h,0d2h,0adh,09ah,08eh,08ah,09ah	; 349f
	defb 091h,09eh,0d1h,0dfh,0f3h,0f4h,0a6h,0dfh,09eh,097h,090h,08dh,09eh,0dfh,08ah,091h	; 34af
	defb 09eh,0dfh,08ch,09ah,08dh,096h,09ah,0dfh,09bh,09ah,0dfh,08fh,09ah,091h,08ch,09eh	; 34bf
	defb 092h,096h,09ah,091h,08bh,090h,08ch,0dfh,08fh,08dh,090h,099h,08ah,091h,09bh,090h	; 34cf
	defb 08ch,0dfh,08fh,090h,08dh,0dfh,08fh,09eh,08dh,08bh,09ah,0dfh,09bh,09ah,093h,0dfh	; 34df
	defb 0bah,08eh,08ah,096h,08fh,090h,0dfh,0beh,0bbh,0d1h,0d1h,0d1h,0f2h,0f2h,0b7h,090h	; 34ef
	defb 093h,09eh,0d1h,0dfh,0d7h,0b2h,08dh,0d1h,0dfh,0bbh,09eh,08dh,09bh,09ah,08dh,0d6h	; 34ff
	defb 0f2h,0f2h,0bch,090h,092h,08fh,08ah,08bh,09ah,08dh,0dfh,096h,093h,093h,096h,08bh	; 350f
	defb 09ah,08dh,09eh,09ch,086h,0dfh,096h,08ch,0dfh,091h,090h,08bh,0dfh,08bh,09ah,08dh	; 351f
	defb 092h,096h,091h,09eh,093h,0d1h,0dfh,0d7h,0abh,096h,092h,09dh,090h,0d6h,0dfh,0f3h	; 352f
	defb 0f4h,0bah,093h,0dfh,089h,09eh,09ch,0e8h,090h,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh	; 353f
	defb 09ah,087h,096h,08ch,08bh,09ah,091h,09ch,096h,09eh,0dfh,091h,090h,0dfh,092h,09ah	; 354f
	defb 0dfh,09ch,090h,092h,08fh,08dh,090h,092h,09ah,08bh,09ah,0dfh,09eh,0dfh,091h,09eh	; 355f
	defb 09bh,09eh,0d1h,0dfh,0d7h,0bch,097h,09eh,08dh,093h,096h,09ah,0d6h,0f2h,0f2h,0b3h	; 356f
	defb 09eh,0dfh,096h,091h,08ch,090h,08fh,090h,08dh,08bh,09eh,09dh,093h,09ah,0dfh,093h	; 357f
	defb 09ah,089h,09ah,09bh,09eh,09bh,0dfh,09bh,09ah,093h,0dfh,08ch,09ah,08dh,0dfh,09ah	; 358f
	defb 08ch,0dfh,093h,09eh,0dfh,092h,08ah,09ah,08ch,08bh,08dh,09eh,0dfh,09ah,08bh,0e9h	; 359f
	defb 08dh,09ah,09eh,0dfh,09bh,09ah,0dfh,093h,090h,08ch,0dfh,092h,0e8h,08ch,08bh,096h	; 35af
	defb 09ch,090h,08ch,0dfh,09ch,09eh,092h,096h,091h,090h,08ch,0dfh,08eh,08ah,09ah,0dfh	; 35bf
	defb 09ch,090h,091h,09bh,08ah,09ch,09ah,091h,0dfh,09eh,0dfh,093h,09eh,0dfh,091h,09eh	; 35cf
	defb 09bh,09eh,0dfh,09ch,0e7h,08ch,092h,096h,09ch,09eh,0dfh,08eh,08ah,09ah,0dfh,091h	; 35df
	defb 090h,08ch,0dfh,08dh,090h,09bh,09ah,09eh,0dfh,090h,08fh,08dh,09ah,08ch,096h,089h	; 35ef
	defb 09eh,092h,09ah,091h,08bh,09ah,0d1h,0d1h,0d1h,0dfh,0d7h,0b5h,08ah,09eh,095h,096h	; 35ff
	defb 08bh,090h,0d6h,0f2h,0f2h,0b5h,096h,0d3h,0dfh,095h,096h,0d3h,0dfh,095h,096h,0d3h	; 360f
	defb 0dfh,095h,096h,0dfh,0d7h,0ach,08ah,08fh,09ah,08dh,089h,096h,08ch,09eh,08bh,090h	; 361f
	defb 08dh,0d6h,0dfh,0f3h,0f4h,0bch,09eh,09bh,09eh,0dfh,09ch,090h,091h,08bh,08dh,09eh	; 362f
	defb 08bh,096h,09ah,092h,08fh,090h,0dfh,08bh,096h,09ah,091h,09ah,0dfh,08ch,08ah,0dfh	; 363f
	defb 09ch,090h,091h,08ch,09ah,09ch,08ah,09ah,091h,09ch,096h,09eh,0d3h,0dfh,096h,091h	; 364f
	defb 092h,09ah,09bh,096h,09eh,08bh,09eh,0dfh,090h,0dfh,09eh,0dfh,093h,09eh,08dh,098h	; 365f
	defb 090h,0dfh,08fh,093h,09eh,085h,090h,0d3h,0dfh,08fh,090h,08dh,0dfh,093h,090h,0dfh	; 366f
	defb 08eh,08ah,09ah,0dfh,091h,090h,0dfh,09bh,09ah,09dh,09ah,092h,090h,08ch,0dfh,09eh	; 367f
	defb 08ch,090h,092h,09dh,08dh,09eh,08dh,091h,090h,08ch,0dfh,09eh,091h,08bh,09ah,0dfh	; 368f
	defb 09ah,08ch,08bh,09eh,08ch,0dfh,09eh,09bh,089h,09ah,08dh,08ch,096h,09bh,09eh,09bh	; 369f
	defb 09ah,08ch,0d1h,0dfh,0d7h,0bdh,09eh,093h,090h,093h,096h,08bh,090h,0d6h,0f2h,0f2h	; 36af
	defb 0beh,09bh,096h,0e7h,08ch,0d1h,0dfh,0d7h,0b2h,08dh,0d1h,0dfh,0bbh,09eh,08dh,09bh	; 36bf
	defb 09ah,08dh,0d6h,0f2h,0f2h,0f2h,0eeh,0bdh,090h,08dh,08dh,09eh,09bh,0dfh,096h,091h	; 36cf
	defb 092h,09ah,09bh,096h,09eh,08bh,09eh,092h,09ah,091h,08bh,09ah,0dfh,08bh,090h,09bh	; 36df
	defb 090h,0dfh,09ah,08ch,08bh,090h,0deh,0dfh,0d7h,0beh,091h,09bh,086h,0dfh,09dh,09eh	; 36ef
	defb 09dh,086h,0d6h,0dfh,0f3h,0f4h,0bdh,08ah,09ah,09ah,09ah,091h,090h,0d1h,0d1h,0d1h	; 36ff
	defb 0f5h	; 370f
; mensaje 185: 
	defb 0f5h	; 3710
; mensaje 186: Los guardias se dan cuenta de que eres un preso, y te pillan.
	defb 0b3h,090h,08ch,0dfh,098h,08ah,09eh,08dh,09bh,096h,09eh,08ch,0dfh,08ch,09ah,0dfh	; 3711
	defb 09bh,09eh,091h,0dfh,09ch,08ah,09ah,091h,08bh,09eh,0dfh,09bh,09ah,0dfh,08eh,08ah	; 3721
	defb 09ah,0dfh,09ah,08dh,09ah,08ch,0dfh,08ah,091h,0dfh,08fh,08dh,09ah,08ch,090h,0d3h	; 3731
	defb 0dfh,086h,0dfh,08bh,09ah,0dfh,08fh,096h,093h,093h,09eh,091h,0d1h,0f5h	; 3741
; mensaje 187: Si quegeis salig de aquí con vida, tu amigo el fogtachón debegá luchag contga Obuggix".
	defb 0ach,096h,0dfh,08eh,08ah,09ah,098h,09ah,096h,08ch,0dfh,08ch,09eh,093h,096h,098h	; 374f
	defb 0dfh,09bh,09ah,0dfh,09eh,08eh,08ah,0e8h,0dfh,09ch,090h,091h,0dfh,089h,096h,09bh	; 375f
	defb 09eh,0d3h,0dfh,08bh,08ah,0dfh,09eh,092h,096h,098h,090h,0dfh,09ah,093h,0dfh,099h	; 376f
	defb 090h,098h,08bh,09eh,09ch,097h,0e7h,091h,0dfh,09bh,09ah,09dh,09ah,098h,0eah,0dfh	; 377f
	defb 093h,08ah,09ch,097h,09eh,098h,0dfh,09ch,090h,091h,08bh,098h,09eh,0dfh,0b0h,09dh	; 378f
	defb 08ah,098h,098h,096h,087h,0ddh,0d1h,0f5h	; 379f
; mensaje 188: ¡El ratón se ha escapado!
	defb 0eeh,0bah,093h,0dfh,08dh,09eh,08bh,0e7h,091h,0dfh,08ch,09ah,0dfh,097h,09eh,0dfh	; 37a7
	defb 09ah,08ch,09ch,09eh,08fh,09eh,09bh,090h,0deh,0f5h	; 37b7
; mensaje 189: / El ratón sale pitando al oir el menor ruido.
	defb 0f2h,0bah,093h,0dfh,08dh,09eh,08bh,0e7h,091h,0dfh,08ch,09eh,093h,09ah,0dfh,08fh	; 37c1
	defb 096h,08bh,09eh,091h,09bh,090h,0dfh,09eh,093h,0dfh,090h,096h,08dh,0dfh,09ah,093h	; 37d1
	defb 0dfh,092h,09ah,091h,090h,08dh,0dfh,08dh,08ah,096h,09bh,090h,0d1h,0f5h	; 37e1
; mensaje 190: El gran ejército de Aníbal está sitiando la fortaleza de Saguntum.
	defb 0dfh,0bah,093h,0dfh,098h,08dh,09eh,091h,0dfh,09ah,095h,0e9h,08dh,09ch,096h,08bh	; 37ef
	defb 090h,0dfh,09bh,09ah,0dfh,0beh,091h,0e8h,09dh,09eh,093h,0dfh,09ah,08ch,08bh,0eah	; 37ff
	defb 0dfh,08ch,096h,08bh,096h,09eh,091h,09bh,090h,0dfh,093h,09eh,0dfh,099h,090h,08dh	; 380f
	defb 08bh,09eh,093h,09ah,085h,09eh,0dfh,09bh,09ah,0dfh,0ach,09eh,098h,08ah,091h,08bh	; 381f
	defb 08ah,092h,0d1h,0f5h	; 382f
; mensaje 191: Los cartagineses te identifican y gritan: "¡Ahí hay un romano!" Sorprendido, intentas huir, pero tras unos instantes de persecución acaban
; con tu vida.
	defb 0b3h,090h,08ch,0dfh,09ch,09eh,08dh,08bh,09eh,098h,096h,091h,09ah,08ch,09ah,08ch	; 3833
	defb 0dfh,08bh,09ah,0dfh,096h,09bh,09ah,091h,08bh,096h,099h,096h,09ch,09eh,091h,0dfh	; 3843
	defb 086h,0dfh,098h,08dh,096h,08bh,09eh,091h,0c5h,0dfh,0ddh,0eeh,0beh,097h,0e8h,0dfh	; 3853
	defb 097h,09eh,086h,0dfh,08ah,091h,0dfh,08dh,090h,092h,09eh,091h,090h,0deh,0ddh,0dfh	; 3863
	defb 0ach,090h,08dh,08fh,08dh,09ah,091h,09bh,096h,09bh,090h,0d3h,0dfh,096h,091h,08bh	; 3873
	defb 09ah,091h,08bh,09eh,08ch,0dfh,097h,08ah,096h,08dh,0d3h,0dfh,08fh,09ah,08dh,090h	; 3883
	defb 0dfh,08bh,08dh,09eh,08ch,0dfh,08ah,091h,090h,08ch,0dfh,096h,091h,08ch,08bh,09eh	; 3893
	defb 091h,08bh,09ah,08ch,0dfh,09bh,09ah,0dfh,08fh,09ah,08dh,08ch,09ah,09ch,08ah,09ch	; 38a3
	defb 096h,0e7h,091h,0dfh,09eh,09ch,09eh,09dh,09eh,091h,0dfh,09ch,090h,091h,0dfh,08bh	; 38b3
	defb 08ah,0dfh,089h,096h,09bh,09eh,0d1h,0f5h	; 38c3
; mensaje 192: Fideo fanfarronea sobre su valiente y forzuda actuación, y para celebrarlo, desentona una canción.
	defb 0dfh,0b9h,096h,09bh,09ah,090h,0dfh,099h,09eh,091h,099h,09eh,08dh,08dh,090h,091h	; 38cb
	defb 09ah,09eh,0dfh,08ch,090h,09dh,08dh,09ah,0dfh,08ch,08ah,0dfh,089h,09eh,093h,096h	; 38db
	defb 09ah,091h,08bh,09ah,0dfh,086h,0dfh,099h,090h,08dh,085h,08ah,09bh,09eh,0dfh,09eh	; 38eb
	defb 09ch,08bh,08ah,09eh,09ch,096h,0e7h,091h,0d3h,0dfh,086h,0dfh,08fh,09eh,08dh,09eh	; 38fb
	defb 0dfh,09ch,09ah,093h,09ah,09dh,08dh,09eh,08dh,093h,090h,0d3h,0dfh,09bh,09ah,08ch	; 390b
	defb 09ah,091h,08bh,090h,091h,09eh,0dfh,08ah,091h,09eh,0dfh,09ch,09eh,091h,09ch,096h	; 391b
	defb 0e7h,091h,0d1h,0f5h	; 392b
; mensaje 193: Fideo está cantando y tañendo su lira.
	defb 0b9h,096h,09bh,09ah,090h,0dfh,09ah,08ch,08bh,0eah,0dfh,09ch,09eh,091h,08bh,09eh	; 392f
	defb 091h,09bh,090h,0dfh,086h,0dfh,08bh,09eh,0e5h,09ah,091h,09bh,090h,0dfh,08ch,08ah	; 393f
	defb 0dfh,093h,096h,08dh,09eh,0d1h,0f5h	; 394f
; mensaje 194: El paso ante la gran puerta que conduce al interior del puerto está rodeado por piquetes en huelga de los Altius Fornius del Mare Nostrum.
	defb 0bah,093h,0dfh,08fh,09eh,08ch,090h,0dfh,09eh,091h,08bh,09ah,0dfh,093h,09eh,0dfh	; 3956
	defb 098h,08dh,09eh,091h,0dfh,08fh,08ah,09ah,08dh,08bh,09eh,0dfh,08eh,08ah,09ah,0dfh	; 3966
	defb 09ch,090h,091h,09bh,08ah,09ch,09ah,0dfh,09eh,093h,0dfh,096h,091h,08bh,09ah,08dh	; 3976
	defb 096h,090h,08dh,0dfh,09bh,09ah,093h,0dfh,08fh,08ah,09ah,08dh,08bh,090h,0dfh,09ah	; 3986
	defb 08ch,08bh,0eah,0dfh,08dh,090h,09bh,09ah,09eh,09bh,090h,0dfh,08fh,090h,08dh,0dfh	; 3996
	defb 08fh,096h,08eh,08ah,09ah,08bh,09ah,08ch,0dfh,09ah,091h,0dfh,097h,08ah,09ah,093h	; 39a6
	defb 098h,09eh,0dfh,09bh,09ah,0dfh,093h,090h,08ch,0dfh,0beh,093h,08bh,096h,08ah,08ch	; 39b6
	defb 0dfh,0b9h,090h,08dh,091h,096h,08ah,08ch,0dfh,09bh,09ah,093h,0dfh,0b2h,09eh,08dh	; 39c6
	defb 09ah,0dfh,0b1h,090h,08ch,08bh,08dh,08ah,092h,0d1h,0f5h	; 39d6
; mensaje 195: Muy cabreado, Taurus se arroja violentamente contra la puerta y la deja toda despendolada. Los piquetes, impresionados, se retiran
; prudentemente.
	defb 0b2h,08ah,086h,0dfh,09ch,09eh,09dh,08dh,09ah,09eh,09bh,090h,0d3h,0dfh,0abh,09eh	; 39e1
	defb 08ah,08dh,08ah,08ch,0dfh,08ch,09ah,0dfh,09eh,08dh,08dh,090h,095h,09eh,0dfh,089h	; 39f1
	defb 096h,090h,093h,09ah,091h,08bh,09eh,092h,09ah,091h,08bh,09ah,0dfh,09ch,090h,091h	; 3a01
	defb 08bh,08dh,09eh,0dfh,093h,09eh,0dfh,08fh,08ah,09ah,08dh,08bh,09eh,0dfh,086h,0dfh	; 3a11
	defb 093h,09eh,0dfh,09bh,09ah,095h,09eh,0dfh,08bh,090h,09bh,09eh,0dfh,09bh,09ah,08ch	; 3a21
	defb 08fh,09ah,091h,09bh,090h,093h,09eh,09bh,09eh,0d1h,0dfh,0b3h,090h,08ch,0dfh,08fh	; 3a31
	defb 096h,08eh,08ah,09ah,08bh,09ah,08ch,0d3h,0dfh,096h,092h,08fh,08dh,09ah,08ch,096h	; 3a41
	defb 090h,091h,09eh,09bh,090h,08ch,0d3h,0dfh,08ch,09ah,0dfh,08dh,09ah,08bh,096h,08dh	; 3a51
	defb 09eh,091h,0dfh,08fh,08dh,08ah,09bh,09ah,091h,08bh,09ah,092h,09ah,091h,08bh,09ah	; 3a61
	defb 0d1h,0f5h	; 3a71
; mensaje 196: Gracias, Jabato".
	defb 0b8h,08dh,09eh,09ch,096h,09eh,08ch,0d3h,0dfh,0b5h,09eh,09dh,09eh,08bh,090h,0ddh	; 3a73
	defb 0d1h,0f5h	; 3a83
; mensaje 197: Jaby, me estoy aburriendo".
	defb 0b5h,09eh,09dh,086h,0d3h,0dfh,092h,09ah,0dfh,09ah,08ch,08bh,090h,086h,0dfh,09eh	; 3a85
	defb 09dh,08ah,08dh,08dh,096h,09ah,091h,09bh,090h,0ddh,0d1h,0f5h	; 3a95
; mensaje 198: Es un velero muy marinero.
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,089h,09ah,093h,09ah,08dh,090h,0dfh,092h,08ah,086h	; 3aa1
	defb 0dfh,092h,09eh,08dh,096h,091h,09ah,08dh,090h,0d1h,0f5h	; 3ab1
; mensaje 199: Te desahogas dando un potente grito que sobresalta al personal.
	defb 0abh,09ah,0dfh,09bh,09ah,08ch,09eh,097h,090h,098h,09eh,08ch,0dfh,09bh,09eh,091h	; 3abc
	defb 09bh,090h,0dfh,08ah,091h,0dfh,08fh,090h,08bh,09ah,091h,08bh,09ah,0dfh,098h,08dh	; 3acc
	defb 096h,08bh,090h,0dfh,08eh,08ah,09ah,0dfh,08ch,090h,09dh,08dh,09ah,08ch,09eh,093h	; 3adc
	defb 08bh,09eh,0dfh,09eh,093h,0dfh,08fh,09ah,08dh,08ch,090h,091h,09eh,093h,0d1h,0f5h	; 3aec
; mensaje 200: Intentas esconder el ya escondido adoquín y te montas un lío. Lo piensas mejor y dejas de hacer el tonto.
	defb 0b6h,091h,08bh,09ah,091h,08bh,09eh,08ch,0dfh,09ah,08ch,09ch,090h,091h,09bh,09ah	; 3afc
	defb 08dh,0dfh,09ah,093h,0dfh,086h,09eh,0dfh,09ah,08ch,09ch,090h,091h,09bh,096h,09bh	; 3b0c
	defb 090h,0dfh,09eh,09bh,090h,08eh,08ah,0e8h,091h,0dfh,086h,0dfh,08bh,09ah,0dfh,092h	; 3b1c
	defb 090h,091h,08bh,09eh,08ch,0dfh,08ah,091h,0dfh,093h,0e8h,090h,0d1h,0dfh,0b3h,090h	; 3b2c
	defb 0dfh,08fh,096h,09ah,091h,08ch,09eh,08ch,0dfh,092h,09ah,095h,090h,08dh,0dfh,086h	; 3b3c
	defb 0dfh,09bh,09ah,095h,09eh,08ch,0dfh,09bh,09ah,0dfh,097h,09eh,09ch,09ah,08dh,0dfh	; 3b4c
	defb 09ah,093h,0dfh,08bh,090h,091h,08bh,090h,0d1h,0f5h	; 3b5c
; mensaje 201: Intentas esconder el adoquín y resulta que como no lo tienes no lo puedes esconder, so listo.
	defb 0b6h,091h,08bh,09ah,091h,08bh,09eh,08ch,0dfh,09ah,08ch,09ch,090h,091h,09bh,09ah	; 3b66
	defb 08dh,0dfh,09ah,093h,0dfh,09eh,09bh,090h,08eh,08ah,0e8h,091h,0dfh,086h,0dfh,08dh	; 3b76
	defb 09ah,08ch,08ah,093h,08bh,09eh,0dfh,08eh,08ah,09ah,0dfh,09ch,090h,092h,090h,0dfh	; 3b86
	defb 091h,090h,0dfh,093h,090h,0dfh,08bh,096h,09ah,091h,09ah,08ch,0dfh,091h,090h,0dfh	; 3b96
	defb 093h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,09ah,08ch,09ch,090h,091h,09bh	; 3ba6
	defb 09ah,08dh,0d3h,0dfh,08ch,090h,0dfh,093h,096h,08ch,08bh,090h,0d1h,0f5h	; 3bb6
; mensaje 202: Y yo quiero ser el César...no te fastidia el hommo hispánicus, ¡jo jo jo!"
	defb 0a6h,0dfh,086h,090h,0dfh,08eh,08ah,096h,09ah,08dh,090h,0dfh,08ch,09ah,08dh,0dfh	; 3bc4
	defb 09ah,093h,0dfh,0bch,0e9h,08ch,09eh,08dh,0d1h,0d1h,0d1h,091h,090h,0dfh,08bh,09ah	; 3bd4
	defb 0dfh,099h,09eh,08ch,08bh,096h,09bh,096h,09eh,0dfh,09ah,093h,0dfh,097h,090h,092h	; 3be4
	defb 092h,090h,0dfh,097h,096h,08ch,08fh,0eah,091h,096h,09ch,08ah,08ch,0d3h,0dfh,0eeh	; 3bf4
	defb 095h,090h,0dfh,095h,090h,0dfh,095h,090h,0deh,0ddh,0f5h	; 3c04
; mensaje 203: ¡Pero... si ya estás aquí!
	defb 0eeh,0afh,09ah,08dh,090h,0d1h,0d1h,0d1h,0dfh,08ch,096h,0dfh,086h,09eh,0dfh,09ah	; 3c0f
	defb 08ch,08bh,0eah,08ch,0dfh,09eh,08eh,08ah,0e8h,0deh,0f5h	; 3c1f
; mensaje 204: Sé galante con las damas.
	defb 0ach,0e9h,0dfh,098h,09eh,093h,09eh,091h,08bh,09ah,0dfh,09ch,090h,091h,0dfh,093h	; 3c2a
	defb 09eh,08ch,0dfh,09bh,09eh,092h,09eh,08ch,0d1h,0f5h	; 3c3a
; mensaje 205: Fideo tiene 
	defb 0b9h,096h,09bh,09ah,090h,0dfh,08bh,096h,09ah,091h,09ah,0dfh,0f5h	; 3c44
; mensaje 206: Es un griego bastante siniestro y desconfiado.
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,098h,08dh,096h,09ah,098h,090h,0dfh,09dh,09eh,08ch	; 3c51
	defb 08bh,09eh,091h,08bh,09ah,0dfh,08ch,096h,091h,096h,09ah,08ch,08bh,08dh,090h,0dfh	; 3c61
	defb 086h,0dfh,09bh,09ah,08ch,09ch,090h,091h,099h,096h,09eh,09bh,090h,0d1h,0f5h	; 3c71
; mensaje 207: / Los guardias empiezan a emborracharse...
	defb 0f2h,0b3h,090h,08ch,0dfh,098h,08ah,09eh,08dh,09bh,096h,09eh,08ch,0dfh,09ah,092h	; 3c80
	defb 08fh,096h,09ah,085h,09eh,091h,0dfh,09eh,0dfh,09ah,092h,09dh,090h,08dh,08dh,09eh	; 3c90
	defb 09ch,097h,09eh,08dh,08ch,09ah,0d1h,0d1h,0d1h,0f5h	; 3ca0
; mensaje 208: ¡Burrus est! Non correctum nin nadam parecidum".
	defb 0eeh,0bdh,08ah,08dh,08dh,08ah,08ch,0dfh,09ah,08ch,08bh,0deh,0dfh,0b1h,090h,091h	; 3caa
	defb 0dfh,09ch,090h,08dh,08dh,09ah,09ch,08bh,08ah,092h,0dfh,091h,096h,091h,0dfh,091h	; 3cba
	defb 09eh,09bh,09eh,092h,0dfh,08fh,09eh,08dh,09ah,09ch,096h,09bh,08ah,092h,0ddh,0d1h	; 3cca
	defb 0f5h	; 3cda
; mensaje 209: Admirado, ADix os dice: "Os habeigs ganado la libegtad. Mis hombges os acompañagán hasta Hispania".{12} / Y tras varias horas de viaje, os
; abandonan en Saguntum.
	defb 0beh,09bh,092h,096h,08dh,09eh,09bh,090h,0d3h,0dfh,0beh,0bbh,096h,087h,0dfh,090h	; 3cdb
	defb 08ch,0dfh,09bh,096h,09ch,09ah,0c5h,0dfh,0ddh,0b0h,08ch,0dfh,097h,09eh,09dh,09ah	; 3ceb
	defb 096h,098h,08ch,0dfh,098h,09eh,091h,09eh,09bh,090h,0dfh,093h,09eh,0dfh,093h,096h	; 3cfb
	defb 09dh,09ah,098h,08bh,09eh,09bh,0d1h,0dfh,0b2h,096h,08ch,0dfh,097h,090h,092h,09dh	; 3d0b
	defb 098h,09ah,08ch,0dfh,090h,08ch,0dfh,09eh,09ch,090h,092h,08fh,09eh,0e5h,09eh,098h	; 3d1b
	defb 0eah,091h,0dfh,097h,09eh,08ch,08bh,09eh,0dfh,0b7h,096h,08ch,08fh,09eh,091h,096h	; 3d2b
	defb 09eh,0ddh,0d1h,0f3h,0f2h,0a6h,0dfh,08bh,08dh,09eh,08ch,0dfh,089h,09eh,08dh,096h	; 3d3b
	defb 09eh,08ch,0dfh,097h,090h,08dh,09eh,08ch,0dfh,09bh,09ah,0dfh,089h,096h,09eh,095h	; 3d4b
	defb 09ah,0d3h,0dfh,090h,08ch,0dfh,09eh,09dh,09eh,091h,09bh,090h,091h,09eh,091h,0dfh	; 3d5b
	defb 09ah,091h,0dfh,0ach,09eh,098h,08ah,091h,08bh,08ah,092h,0d1h,0f5h	; 3d6b
; mensaje 210: Manolaco es un sujeto de muy difícil descripción.
	defb 0b2h,09eh,091h,090h,093h,09eh,09ch,090h,0dfh,09ah,08ch,0dfh,08ah,091h,0dfh,08ch	; 3d78
	defb 08ah,095h,09ah,08bh,090h,0dfh,09bh,09ah,0dfh,092h,08ah,086h,0dfh,09bh,096h,099h	; 3d88
	defb 0e8h,09ch,096h,093h,0dfh,09bh,09ah,08ch,09ch,08dh,096h,08fh,09ch,096h,0e7h,091h	; 3d98
	defb 0d1h,0f5h	; 3da8
; mensaje 211: El capitán dice: "
	defb 0bah,093h,0dfh,09ch,09eh,08fh,096h,08bh,0eah,091h,0dfh,09bh,096h,09ch,09ah,0c5h	; 3daa
	defb 0dfh,0ddh,0f5h	; 3dba
; mensaje 212: Para subir al barco, deberéis pagarme".
	defb 0afh,09eh,08dh,09eh,0dfh,08ch,08ah,09dh,096h,08dh,0dfh,09eh,093h,0dfh,09dh,09eh	; 3dbd
	defb 08dh,09ch,090h,0d3h,0dfh,09bh,09ah,09dh,09ah,08dh,0e9h,096h,08ch,0dfh,08fh,09eh	; 3dcd
	defb 098h,09eh,08dh,092h,09ah,0ddh,0d1h,0f5h	; 3ddd
; mensaje 213: Gracias. Ya podéis subir a mi barco".
	defb 0b8h,08dh,09eh,09ch,096h,09eh,08ch,0d1h,0dfh,0a6h,09eh,0dfh,08fh,090h,09bh,0e9h	; 3de5
	defb 096h,08ch,0dfh,08ch,08ah,09dh,096h,08dh,0dfh,09eh,0dfh,092h,096h,0dfh,09dh,09eh	; 3df5
	defb 08dh,09ch,090h,0ddh,0d1h,0f5h	; 3e05
; mensaje 214: 
	defb 0f5h	; 3e0b
; mensaje 215: No hay nada dentro.
	defb 0b1h,090h,0dfh,097h,09eh,086h,0dfh,091h,09eh,09bh,09eh,0dfh,09bh,09ah,091h,08bh	; 3e0c
	defb 08dh,090h,0d1h,0f5h	; 3e1c
; mensaje 216: De Aníbal el punto flaco / son los gordos elefantes. / Y en el sótano de abajo / hay ratones de Levante.
	defb 0bbh,09ah,0dfh,0beh,091h,0e8h,09dh,09eh,093h,0dfh,09ah,093h,0dfh,08fh,08ah,091h	; 3e20
	defb 08bh,090h,0dfh,099h,093h,09eh,09ch,090h,0f2h,08ch,090h,091h,0dfh,093h,090h,08ch	; 3e30
	defb 0dfh,098h,090h,08dh,09bh,090h,08ch,0dfh,09ah,093h,09ah,099h,09eh,091h,08bh,09ah	; 3e40
	defb 08ch,0d1h,0f2h,0a6h,0dfh,09ah,091h,0dfh,09ah,093h,0dfh,08ch,0e7h,08bh,09eh,091h	; 3e50
	defb 090h,0dfh,09bh,09ah,0dfh,09eh,09dh,09eh,095h,090h,0f2h,097h,09eh,086h,0dfh,08dh	; 3e60
	defb 09eh,08bh,090h,091h,09ah,08ch,0dfh,09bh,09ah,0dfh,0b3h,09ah,089h,09eh,091h,08bh	; 3e70
	defb 09ah,0d1h,0f5h	; 3e80
; mensaje 217: 
	defb 0f5h	; 3e83
; mensaje 218: 
	defb 0f5h	; 3e84
; mensaje 219: LIBERTAD
	defb 0b3h,0b6h,0bdh,0bah,0adh,0abh,0beh,0bbh,0f5h	; 3e85
; mensaje 220: 
	defb 0dfh,0f5h	; 3e8e
; mensaje 221: El orgulloso anciano te observa. En su inteligente rostro se adivina una mala uva impresionante.
	defb 0bah,093h,0dfh,090h,08dh,098h,08ah,093h,093h,090h,08ch,090h,0dfh,09eh,091h,09ch	; 3e90
	defb 096h,09eh,091h,090h,0dfh,08bh,09ah,0dfh,090h,09dh,08ch,09ah,08dh,089h,09eh,0d1h	; 3ea0
	defb 0dfh,0bah,091h,0dfh,08ch,08ah,0dfh,096h,091h,08bh,09ah,093h,096h,098h,09ah,091h	; 3eb0
	defb 08bh,09ah,0dfh,08dh,090h,08ch,08bh,08dh,090h,0dfh,08ch,09ah,0dfh,09eh,09bh,096h	; 3ec0
	defb 089h,096h,091h,09eh,0dfh,08ah,091h,09eh,0dfh,092h,09eh,093h,09eh,0dfh,08ah,089h	; 3ed0
	defb 09eh,0dfh,096h,092h,08fh,08dh,09ah,08ch,096h,090h,091h,09eh,091h,08bh,09ah,0d1h	; 3ee0
	defb 0f5h	; 3ef0
; mensaje 222: Los asustados elefantes se lanzan en estampida arrasando el campamento y provocando la huída de los soldados.
	defb 0b3h,090h,08ch,0dfh,09eh,08ch,08ah,08ch,08bh,09eh,09bh,090h,08ch,0dfh,09ah,093h	; 3ef1
	defb 09ah,099h,09eh,091h,08bh,09ah,08ch,0dfh,08ch,09ah,0dfh,093h,09eh,091h,085h,09eh	; 3f01
	defb 091h,0dfh,09ah,091h,0dfh,09ah,08ch,08bh,09eh,092h,08fh,096h,09bh,09eh,0dfh,09eh	; 3f11
	defb 08dh,08dh,09eh,08ch,09eh,091h,09bh,090h,0dfh,09ah,093h,0dfh,09ch,09eh,092h,08fh	; 3f21
	defb 09eh,092h,09ah,091h,08bh,090h,0dfh,086h,0dfh,08fh,08dh,090h,089h,090h,09ch,09eh	; 3f31
	defb 091h,09bh,090h,0dfh,093h,09eh,0dfh,097h,08ah,0e8h,09bh,09eh,0dfh,09bh,09ah,0dfh	; 3f41
	defb 093h,090h,08ch,0dfh,08ch,090h,093h,09bh,09eh,09bh,090h,08ch,0d1h,0f5h	; 3f51
; mensaje 223: / Publio Cornelio Escipión te entrega un puñado de dinero y luego se une a la juerga.
	defb 0f2h,0afh,08ah,09dh,093h,096h,090h,0dfh,0bch,090h,08dh,091h,09ah,093h,096h,090h	; 3f5f
	defb 0dfh,0bah,08ch,09ch,096h,08fh,096h,0e7h,091h,0dfh,08bh,09ah,0dfh,09ah,091h,08bh	; 3f6f
	defb 08dh,09ah,098h,09eh,0dfh,08ah,091h,0dfh,08fh,08ah,0e5h,09eh,09bh,090h,0dfh,09bh	; 3f7f
	defb 09ah,0dfh,09bh,096h,091h,09ah,08dh,090h,0dfh,086h,0dfh,093h,08ah,09ah,098h,090h	; 3f8f
	defb 0dfh,08ch,09ah,0dfh,08ah,091h,09ah,0dfh,09eh,0dfh,093h,09eh,0dfh,095h,08ah,09ah	; 3f9f
	defb 08dh,098h,09eh,0d1h,0f5h	; 3faf
; mensaje 224: Varias flechas parten raudas y certeras dando buena cuenta de vuestro grupo.
	defb 0a9h,09eh,08dh,096h,09eh,08ch,0dfh,099h,093h,09ah,09ch,097h,09eh,08ch,0dfh,08fh	; 3fb4
	defb 09eh,08dh,08bh,09ah,091h,0dfh,08dh,09eh,08ah,09bh,09eh,08ch,0dfh,086h,0dfh,09ch	; 3fc4
	defb 09ah,08dh,08bh,09ah,08dh,09eh,08ch,0dfh,09bh,09eh,091h,09bh,090h,0dfh,09dh,08ah	; 3fd4
	defb 09ah,091h,09eh,0dfh,09ch,08ah,09ah,091h,08bh,09eh,0dfh,09bh,09ah,0dfh,089h,08ah	; 3fe4
	defb 09ah,08ch,08bh,08dh,090h,0dfh,098h,08dh,08ah,08fh,090h,0d1h,0f5h	; 3ff4
; mensaje 225: Al bajar de la caravana, esta prosigue su viaje y os deja en este paraje...
	defb 0dfh,0beh,093h,0dfh,09dh,09eh,095h,09eh,08dh,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh	; 4001
	defb 09ch,09eh,08dh,09eh,089h,09eh,091h,09eh,0d3h,0dfh,09ah,08ch,08bh,09eh,0dfh,08fh	; 4011
	defb 08dh,090h,08ch,096h,098h,08ah,09ah,0dfh,08ch,08ah,0dfh,089h,096h,09eh,095h,09ah	; 4021
	defb 0dfh,086h,0dfh,090h,08ch,0dfh,09bh,09ah,095h,09eh,0dfh,09ah,091h,0dfh,09ah,08ch	; 4031
	defb 08bh,09ah,0dfh,08fh,09eh,08dh,09eh,095h,09ah,0d1h,0d1h,0d1h,0f5h	; 4041
; mensaje 226: Un anciano se aproxima, y con débil voz dice: "Cuidado forasteros, sin responder a mis adivinanzas duraréis poco en éste lugar".
	defb 0aah,091h,0dfh,09eh,091h,09ch,096h,09eh,091h,090h,0dfh,08ch,09ah,0dfh,09eh,08fh	; 404e
	defb 08dh,090h,087h,096h,092h,09eh,0d3h,0dfh,086h,0dfh,09ch,090h,091h,0dfh,09bh,0e9h	; 405e
	defb 09dh,096h,093h,0dfh,089h,090h,085h,0dfh,09bh,096h,09ch,09ah,0c5h,0dfh,0ddh,0bch	; 406e
	defb 08ah,096h,09bh,09eh,09bh,090h,0dfh,099h,090h,08dh,09eh,08ch,08bh,09ah,08dh,090h	; 407e
	defb 08ch,0d3h,0dfh,08ch,096h,091h,0dfh,08dh,09ah,08ch,08fh,090h,091h,09bh,09ah,08dh	; 408e
	defb 0dfh,09eh,0dfh,092h,096h,08ch,0dfh,09eh,09bh,096h,089h,096h,091h,09eh,091h,085h	; 409e
	defb 09eh,08ch,0dfh,09bh,08ah,08dh,09eh,08dh,0e9h,096h,08ch,0dfh,08fh,090h,09ch,090h	; 40ae
	defb 0dfh,09ah,091h,0dfh,0e9h,08ch,08bh,09ah,0dfh,093h,08ah,098h,09eh,08dh,0ddh,0d1h	; 40be
	defb 0f5h	; 40ce
; mensaje 227: @ es un objeto hecho por el hombre, y por lo tanto pagano".
	defb 0bfh,0dfh,09ah,08ch,0dfh,08ah,091h,0dfh,090h,09dh,095h,09ah,08bh,090h,0dfh,097h	; 40cf
	defb 09ah,09ch,097h,090h,0dfh,08fh,090h,08dh,0dfh,09ah,093h,0dfh,097h,090h,092h,09dh	; 40df
	defb 08dh,09ah,0d3h,0dfh,086h,0dfh,08fh,090h,08dh,0dfh,093h,090h,0dfh,08bh,09eh,091h	; 40ef
	defb 08bh,090h,0dfh,08fh,09eh,098h,09eh,091h,090h,0ddh,0d1h,0f5h	; 40ff
; mensaje 228: Buen provecho. / Fideo entona un bello canto sobre un aventurero que no pudo acabar su aventura...
	defb 0bdh,08ah,09ah,091h,0dfh,08fh,08dh,090h,089h,09ah,09ch,097h,090h,0d1h,0f2h,0b9h	; 410b
	defb 096h,09bh,09ah,090h,0dfh,09ah,091h,08bh,090h,091h,09eh,0dfh,08ah,091h,0dfh,09dh	; 411b
	defb 09ah,093h,093h,090h,0dfh,09ch,09eh,091h,08bh,090h,0dfh,08ch,090h,09dh,08dh,09ah	; 412b
	defb 0dfh,08ah,091h,0dfh,09eh,089h,09ah,091h,08bh,08ah,08dh,09ah,08dh,090h,0dfh,08eh	; 413b
	defb 08ah,09ah,0dfh,091h,090h,0dfh,08fh,08ah,09bh,090h,0dfh,09eh,09ch,09eh,09dh,09eh	; 414b
	defb 08dh,0dfh,08ch,08ah,0dfh,09eh,089h,09ah,091h,08bh,08ah,08dh,09eh,0d1h,0d1h,0d1h	; 415b
	defb 0f5h	; 416b
; mensaje 229: Enhorabuena, por fin has abandonado los dominios del Imperio Romano. / En compañía de tus fieles amigos te diriges hacia nuevas aventuras en
; el continente Negro... / Fideo no comparte la alegría general y dice sepulcralmente: "¡Inexes 
	defb 0bah,091h,097h,090h,08dh,09eh,09dh,08ah,09ah,091h,09eh,0d3h,0dfh,08fh,090h,08dh	; 416c
	defb 0dfh,099h,096h,091h,0dfh,097h,09eh,08ch,0dfh,09eh,09dh,09eh,091h,09bh,090h,091h	; 417c
	defb 09eh,09bh,090h,0dfh,093h,090h,08ch,0dfh,09bh,090h,092h,096h,091h,096h,090h,08ch	; 418c
	defb 0dfh,09bh,09ah,093h,0dfh,0b6h,092h,08fh,09ah,08dh,096h,090h,0dfh,0adh,090h,092h	; 419c
	defb 09eh,091h,090h,0d1h,0f2h,0bah,091h,0dfh,09ch,090h,092h,08fh,09eh,0e5h,0e8h,09eh	; 41ac
	defb 0dfh,09bh,09ah,0dfh,08bh,08ah,08ch,0dfh,099h,096h,09ah,093h,09ah,08ch,0dfh,09eh	; 41bc
	defb 092h,096h,098h,090h,08ch,0dfh,08bh,09ah,0dfh,09bh,096h,08dh,096h,098h,09ah,08ch	; 41cc
	defb 0dfh,097h,09eh,09ch,096h,09eh,0dfh,091h,08ah,09ah,089h,09eh,08ch,0dfh,09eh,089h	; 41dc
	defb 09ah,091h,08bh,08ah,08dh,09eh,08ch,0dfh,09ah,091h,0dfh,09ah,093h,0dfh,09ch,090h	; 41ec
	defb 091h,08bh,096h,091h,09ah,091h,08bh,09ah,0dfh,0b1h,09ah,098h,08dh,090h,0d1h,0d1h	; 41fc
	defb 0d1h,0f2h,0b9h,096h,09bh,09ah,090h,0dfh,091h,090h,0dfh,09ch,090h,092h,08fh,09eh	; 420c
	defb 08dh,08bh,09ah,0dfh,093h,09eh,0dfh,09eh,093h,09ah,098h,08dh,0e8h,09eh,0dfh,098h	; 421c
	defb 09ah,091h,09ah,08dh,09eh,093h,0dfh,086h,0dfh,09bh,096h,09ch,09ah,0dfh,08ch,09ah	; 422c
	defb 08fh,08ah,093h,09ch,08dh,09eh,093h,092h,09ah,091h,08bh,09ah,0c5h,0dfh,0ddh,0eeh	; 423c
	defb 0b6h,091h,09ah,087h,09ah,08ch,0dfh,0f5h	; 424c
; mensaje 230: Con cara de asco te bebes el humeante brebaje.
	defb 0bch,090h,091h,0dfh,09ch,09eh,08dh,09eh,0dfh,09bh,09ah,0dfh,09eh,08ch,09ch,090h	; 4254
	defb 0dfh,08bh,09ah,0dfh,09dh,09ah,09dh,09ah,08ch,0dfh,09ah,093h,0dfh,097h,08ah,092h	; 4264
	defb 09ah,09eh,091h,08bh,09ah,0dfh,09dh,08dh,09ah,09dh,09eh,095h,09ah,0d1h,0f5h	; 4274
; mensaje 231: Es de madera.
	defb 0bah,08ch,0dfh,09bh,09ah,0dfh,092h,09eh,09bh,09ah,08dh,09eh,0d1h,0f5h	; 4283
; mensaje 232: Es un circular anillo de dedo.
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,09ch,096h,08dh,09ch,08ah,093h,09eh,08dh,0dfh,09eh	; 4291
	defb 091h,096h,093h,093h,090h,0dfh,09bh,09ah,0dfh,09bh,09ah,09bh,090h,0d1h,0f5h	; 42a1
; mensaje 233: Es majestuosamente virginal.
	defb 0bah,08ch,0dfh,092h,09eh,095h,09ah,08ch,08bh,08ah,090h,08ch,09eh,092h,09ah,091h	; 42b0
	defb 08bh,09ah,0dfh,089h,096h,08dh,098h,096h,091h,09eh,093h,0d1h,0f5h	; 42c0
; mensaje 234: Es un circo romano, del siglo I después de Jesucristo.
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,09ch,096h,08dh,09ch,090h,0dfh,08dh,090h,092h,09eh	; 42cd
	defb 091h,090h,0d3h,0dfh,09bh,09ah,093h,0dfh,08ch,096h,098h,093h,090h,0dfh,0b6h,0dfh	; 42dd
	defb 09bh,09ah,08ch,08fh,08ah,0e9h,08ch,0dfh,09bh,09ah,0dfh,0b5h,09ah,08ch,08ah,09ch	; 42ed
	defb 08dh,096h,08ch,08bh,090h,0d1h,0f5h	; 42fd
; mensaje 235: Es un lóbrego y deprimente lugar.
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,093h,0e7h,09dh,08dh,09ah,098h,090h,0dfh,086h,0dfh	; 4304
	defb 09bh,09ah,08fh,08dh,096h,092h,09ah,091h,08bh,09ah,0dfh,093h,08ah,098h,09eh,08dh	; 4314
	defb 0d1h,0f5h	; 4324
; mensaje 236: Son de metal.
	defb 0ach,090h,091h,0dfh,09bh,09ah,0dfh,092h,09ah,08bh,09eh,093h,0d1h,0f5h	; 4326
; mensaje 237: A través de ella ves una populosa ciudad.
	defb 0beh,0dfh,08bh,08dh,09eh,089h,0e9h,08ch,0dfh,09bh,09ah,0dfh,09ah,093h,093h,09eh	; 4334
	defb 0dfh,089h,09ah,08ch,0dfh,08ah,091h,09eh,0dfh,08fh,090h,08fh,08ah,093h,090h,08ch	; 4344
	defb 09eh,0dfh,09ch,096h,08ah,09bh,09eh,09bh,0d1h,0f5h	; 4354
; mensaje 238: Es un lugar fresco y apacible, dedicado por entero a la diosa Vesta.
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,093h,08ah,098h,09eh,08dh,0dfh,099h,08dh,09ah,08ch	; 435e
	defb 09ch,090h,0dfh,086h,0dfh,09eh,08fh,09eh,09ch,096h,09dh,093h,09ah,0d3h,0dfh,09bh	; 436e
	defb 09ah,09bh,096h,09ch,09eh,09bh,090h,0dfh,08fh,090h,08dh,0dfh,09ah,091h,08bh,09ah	; 437e
	defb 08dh,090h,0dfh,09eh,0dfh,093h,09eh,0dfh,09bh,096h,090h,08ch,09eh,0dfh,0a9h,09ah	; 438e
	defb 08ch,08bh,09eh,0d1h,0f5h	; 439e
; mensaje 239: No sé cuál de todas.
	defb 0b1h,090h,0dfh,08ch,0e9h,0dfh,09ch,08ah,0eah,093h,0dfh,09bh,09ah,0dfh,08bh,090h	; 43a3
	defb 09bh,09eh,08ch,0d1h,0f5h	; 43b3
; mensaje 240: Oyes los latidos de tu desbocado corazón.
	defb 0b0h,086h,09ah,08ch,0dfh,093h,090h,08ch,0dfh,093h,09eh,08bh,096h,09bh,090h,08ch	; 43b8
	defb 0dfh,09bh,09ah,0dfh,08bh,08ah,0dfh,09bh,09ah,08ch,09dh,090h,09ch,09eh,09bh,090h	; 43c8
	defb 0dfh,09ch,090h,08dh,09eh,085h,0e7h,091h,0d1h,0f5h	; 43d8
; mensaje 241: Fretha!" y Taurus le tapa rápidamente la boca.
	defb 0b9h,08dh,09ah,08bh,097h,09eh,0deh,0ddh,0dfh,086h,0dfh,0abh,09eh,08ah,08dh,08ah	; 43e2
	defb 08ch,0dfh,093h,09ah,0dfh,08bh,09eh,08fh,09eh,0dfh,08dh,0eah,08fh,096h,09bh,09eh	; 43f2
	defb 092h,09ah,091h,08bh,09ah,0dfh,093h,09eh,0dfh,09dh,090h,09ch,09eh,0d1h,0f5h	; 4402
; mensaje 242: Loxiko!" y Taurus le sonríe.
	defb 0b3h,090h,087h,096h,094h,090h,0deh,0ddh,0dfh,086h,0dfh,0abh,09eh,08ah,08dh,08ah	; 4411
	defb 08ch,0dfh,093h,09ah,0dfh,08ch,090h,091h,08dh,0e8h,09ah,0d1h,0f5h	; 4421

; ===== LOS MENSAJES: donde esta cada texto =====
DATA_mensajes:
; donde empieza cada uno
	defw 00df0h,00e06h,00e14h,00e40h,00e70h,00e85h,00eadh,00ebfh	; 442e
	defw 00ed0h,00ef0h,00f11h,00f2eh,00f47h,00f5fh,00f77h,00fb7h	; 443e
	defw 00fffh,01035h,01043h,01069h,010a1h,010c6h,010e0h,01119h	; 444e
	defw 0114dh,01176h,011f7h,01234h,01242h,01270h,012b5h,012f3h	; 445e
	defw 0137eh,013cah,013fch,0147bh,014b3h,014f1h,0152fh,01575h	; 446e
	defw 015ceh,016b4h,01709h,01723h,01754h,01764h,01784h,0179bh	; 447e
	defw 017c7h,017d5h,017e5h,017f8h,0180ah,0188eh,018bah,018e5h	; 448e
	defw 0191eh,0196eh,01999h,019abh,019c5h,01a06h,01a45h,01a6ch	; 449e
	defw 01a77h,01ab6h,01af9h,01b37h,01ba3h,01bc3h,01bd7h,01bf9h	; 44ae
	defw 01c0bh,01c71h,01c8bh,01d0ch,01d3eh,01d5dh,01d8ah,01da9h	; 44be
	defw 01dbbh,01dedh,01e16h,01e20h,01e32h,01e41h,01e51h,01e65h	; 44ce
	defw 01e79h,01e88h,01e93h,01ea1h,01eafh,01ee7h,01fb2h,02004h	; 44de
	defw 0208ch,020b6h,020c7h,020f2h,02132h,0216fh,021ceh,021e7h	; 44ee
	defw 021ffh,02200h,02265h,022c4h,022dbh,022f5h,02306h,0231eh	; 44fe
	defw 02332h,02384h,023d2h,02422h,02491h,024fch,02525h,02575h	; 450e
	defw 02597h,025d9h,0261dh,02645h,02679h,0269eh,026c2h,0270eh	; 451e
	defw 027b7h,02802h,0286dh,0287ah,028b4h,028d9h,02920h,02934h	; 452e
	defw 029beh,029ebh,02a00h,02ae5h,02bbbh,02c18h,02c47h,02c66h	; 453e
	defw 02cb7h,02cefh,02d1eh,02d34h,02d3ah,02d3eh,02d43h,02d49h	; 454e
	defw 02d4fh,02d55h,02d5ch,02d62h,02d6ch,02d9dh,02df4h,02e0eh	; 455e
	defw 02e28h,02e2ah,02e2dh,02e31h,02e45h,02e46h,02e6eh,02e8ah	; 456e
	defw 02e9dh,02eb5h,02ed6h,02eefh,02f10h,02f33h,02f3eh,02f5dh	; 457e
	defw 02fa1h,02fe7h,0302dh,03043h,03053h,03068h,03084h,030b9h	; 458e
	defw 030efh,03710h,03711h,0374fh,037a7h,037c1h,037efh,03833h	; 459e
	defw 038cbh,0392fh,03956h,039e1h,03a73h,03a85h,03aa1h,03abch	; 45ae
	defw 03afch,03b66h,03bc4h,03c0fh,03c2ah,03c44h,03c51h,03c80h	; 45be
	defw 03caah,03cdbh,03d78h,03daah,03dbdh,03de5h,03e0bh,03e0ch	; 45ce
	defw 03e20h,03e83h,03e84h,03e85h,03e8eh,03e90h,03ef1h,03f5fh	; 45de
	defw 03fb4h,04001h,0404eh,040cfh,0410bh,0416ch,04254h,04283h	; 45ee
	defw 04291h,042b0h,042cdh,04304h,04326h,04334h,0435eh,043a3h	; 45fe
	defw 043b8h,043e2h,04411h	; 460e

; ===== LOS OBJETOS: los textos, con los bits al reves =====
DATA_nombres_de_objetos_0:
; objeto 0: Una antorcha flameante.
	defb 0aah,091h,09eh,0dfh,09eh,091h,08bh,090h,08dh,09ch,097h,09eh,0dfh,099h,093h,09eh	; 4614
	defb 092h,09ah,09eh,091h,08bh,09ah,0d1h,0f5h	; 4624
; objeto 1: Una antorcha apagada.
	defb 0aah,091h,09eh,0dfh,09eh,091h,08bh,090h,08dh,09ch,097h,09eh,0dfh,09eh,08fh,09eh	; 462c
	defb 098h,09eh,09bh,09eh,0d1h,0f5h	; 463c
; objeto 2: Una petaca.
	defb 0aah,091h,09eh,0dfh,08fh,09ah,08bh,09eh,09ch,09eh,0d1h,0f5h	; 4642
; objeto 3: Un llavero.
	defb 0aah,091h,0dfh,093h,093h,09eh,089h,09ah,08dh,090h,0d1h,0f5h	; 464e
; objeto 4: Un talismán.
	defb 0aah,091h,0dfh,08bh,09eh,093h,096h,08ch,092h,0eah,091h,0d1h,0f5h	; 465a
; objeto 5: Un adoquín.
	defb 0aah,091h,0dfh,09eh,09bh,090h,08eh,08ah,0e8h,091h,0d1h,0f5h	; 4667
; objeto 6: Un cinturón.
	defb 0aah,091h,0dfh,09ch,096h,091h,08bh,08ah,08dh,0e7h,091h,0d1h,0f5h	; 4673
; objeto 7: Un montón de dinero.
	defb 0aah,091h,0dfh,092h,090h,091h,08bh,0e7h,091h,0dfh,09bh,09ah,0dfh,09bh,096h,091h	; 4680
	defb 09ah,08dh,090h,0d1h,0f5h	; 4690
; objeto 8: Unas ropas de romano.
	defb 0aah,091h,09eh,08ch,0dfh,08dh,090h,08fh,09eh,08ch,0dfh,09bh,09ah,0dfh,08dh,090h	; 4695
	defb 092h,09eh,091h,090h,0d1h,0f5h	; 46a5
; objeto 9: Una rosa roja.
	defb 0aah,091h,09eh,0dfh,08dh,090h,08ch,09eh,0dfh,08dh,090h,095h,09eh,0d1h,0f5h	; 46ab
; objeto 10: Un chisquero.
	defb 0aah,091h,0dfh,09ch,097h,096h,08ch,08eh,08ah,09ah,08dh,090h,0d1h,0f5h	; 46ba
; objeto 11: Unos polvos.
	defb 0aah,091h,090h,08ch,0dfh,08fh,090h,093h,089h,090h,08ch,0d1h,0f5h	; 46c8
; objeto 12: Un anillo.
	defb 0aah,091h,0dfh,09eh,091h,096h,093h,093h,090h,0d1h,0f5h	; 46d5
; objeto 13: Una jaula.
	defb 0aah,091h,09eh,0dfh,095h,09eh,08ah,093h,09eh,0d1h,0f5h	; 46e0
; objeto 14: Un queso.
	defb 0aah,091h,0dfh,08eh,08ah,09ah,08ch,090h,0d1h,0f5h	; 46eb
; objeto 15: Una poción mágica.
	defb 0aah,091h,09eh,0dfh,08fh,090h,09ch,096h,0e7h,091h,0dfh,092h,0eah,098h,096h,09ch	; 46f5
	defb 09eh,0d1h,0f5h	; 4705
; objeto 16: Un ratón.
	defb 0aah,091h,0dfh,08dh,09eh,08bh,0e7h,091h,0d1h,0f5h	; 4708
; objeto 17: 
	defb 0f5h	; 4712
; objeto 18: 
	defb 0f5h	; 4713
; objeto 19: 
	defb 0f5h	; 4714
; objeto 20: 
	defb 0f5h	; 4715
; objeto 21: 
	defb 0f5h	; 4716
; objeto 22: 
	defb 0f5h	; 4717
; objeto 23: 
	defb 0f5h	; 4718

; ===== LOS OBJETOS: donde esta cada texto =====
DATA_nombres_de_objetos:
; donde empieza cada uno
	defw 04614h,0462ch,04642h,0464eh,0465ah,04667h,04673h,04680h	; 4719
	defw 04695h,046abh,046bah,046c8h,046d5h,046e0h,046ebh,046f5h	; 4729
	defw 04708h,04712h,04713h,04714h,04715h,04716h,04717h,04718h	; 4739

; ===== LAS LOCALIDADES: los textos, con los bits al reves =====
DATA_localidades_0:
; localidad 0: 
	defb 0f5h	; 4749
; localidad 1: 
	defb 0f5h	; 474a
; localidad 2: Interior de la petaca.
	defb 0b6h,05dh,06ah,096h,062h,076h,07bh,08fh,02ch,044h,068h,0f5h	; 474b
; localidad 3: De momento estás en una fría celda, junto a un fiambre bastante deteriorado. Tras los barrotes de tu puerta ves un lóbrego vestíbulo.
	defb 0bbh,06dh,092h,02bh,072h,090h,07dh,05bh,067h,0dfh,039h,06fh,099h,08dh,0e8h,06fh	; 4757
	defb 09ch,05fh,09bh,09eh,063h,095h,08ah,05dh,06eh,09eh,078h,005h,051h,09dh,08dh,06dh	; 4767
	defb 09dh,065h,08bh,069h,04eh,076h,08bh,06ah,096h,062h,073h,03ah,0abh,08dh,077h,093h	; 4777
	defb 075h,09dh,06ch,049h,04eh,07ch,041h,0dfh,04dh,06ah,08bh,06fh,089h,06bh,078h,093h	; 4787
	defb 0e7h,09dh,052h,098h,06eh,089h,06bh,08bh,0e8h,008h,093h,053h,0f5h	; 4797
; localidad 4: El vestíbulo de la cárcel es poco acogedor. Sobre todo para el carcelero que yace muerto en el suelo. Además de tu celda, hay dos más, una a
; la derecha y otra a la izquierda. Hacia el Sur se oyen ruidos.
	defb 0bah,058h,089h,06bh,08bh,0e8h,008h,093h,07fh,093h,06fh,09ch,0eah,08dh,09ch,05fh	; 47a4
	defb 0dfh,074h,02eh,09ch,06eh,044h,090h,098h,03eh,062h,03ah,0ach,013h,08dh,06dh,035h	; 47b4
	defb 09bh,06eh,08fh,06ch,09eh,07ah,09ch,06ch,09ch,05fh,070h,0dfh,059h,06dh,086h,044h	; 47c4
	defb 06dh,01ah,06ah,08bh,06eh,067h,07ah,036h,05fh,053h,0dfh,0beh,023h,026h,07ch,041h	; 47d4
	defb 0dfh,09ch,05fh,09bh,09eh,063h,01dh,056h,09bh,075h,026h,08ch,063h,039h,06fh,09eh	; 47e4
	defb 07bh,09bh,06ah,09ah,050h,06fh,056h,090h,031h,06fh,09eh,07bh,096h,085h,059h,096h	; 47f4
	defb 06ah,09bh,068h,0dfh,0b7h,09eh,05eh,09eh,07ah,0ach,055h,025h,06dh,090h,086h,067h	; 4804
	defb 0dfh,002h,060h,054h,0d1h,0f5h	; 4814
; localidad 5: Estás en el espartano cuartelillo de los guardas. Como único mueble destaca una mesa de noble madera que en estos momentos solo tiene varias
; jarras de cerveza.
	defb 047h,042h,05bh,067h,07ah,06bh,08fh,06ch,08bh,069h,06eh,012h,06ch,08bh,05fh,096h	; 481a
	defb 04fh,07fh,093h,075h,03fh,06ch,09bh,065h,03ah,0bch,02bh,06eh,0e6h,009h,09ch,06eh	; 482a
	defb 01ah,011h,006h,076h,08ch,08bh,044h,06fh,039h,06fh,092h,06bh,07eh,091h,013h,093h	; 483a
	defb 06dh,092h,05ch,06ah,06fh,059h,06dh,067h,0dfh,06bh,08bh,075h,092h,02bh,072h,075h	; 484a
	defb 08ch,038h,06eh,048h,067h,06dh,089h,06ch,096h,077h,095h,06ch,02dh,07ch,09ch,06ah	; 485a
	defb 089h,015h,068h,0f5h	; 486a
; localidad 6: Estás en un tortuoso y fétido corredor dentro de la cárcel.
	defb 047h,042h,05bh,067h,078h,08bh,062h,041h,054h,06eh,056h,099h,0e9h,08bh,060h,090h	; 486e
	defb 071h,08dh,052h,09bh,062h,076h,05dh,08dh,07fh,093h,06fh,09ch,0eah,08dh,09ch,05fh	; 487e
	defb 0d1h,0f5h	; 488e
; localidad 7: Estás en un corredor fétido y tortuoso dentro de la cárcel.
	defb 047h,042h,05bh,067h,078h,09ch,062h,052h,09bh,062h,0dfh,099h,0e9h,08bh,060h,06eh	; 4890
	defb 056h,08bh,062h,041h,054h,090h,076h,05dh,08dh,07fh,093h,06fh,09ch,0eah,08dh,09ch	; 48a0
	defb 05fh,0d1h,0f5h	; 48b0
; localidad 8: Estás en un fétido y tortuoso corredor dentro de la cárcel.
	defb 047h,042h,05bh,067h,078h,099h,0e9h,08bh,060h,06eh,056h,08bh,062h,041h,054h,090h	; 48b3
	defb 071h,08dh,052h,09bh,062h,076h,05dh,08dh,07fh,093h,06fh,09ch,0eah,08dh,09ch,05fh	; 48c3
	defb 0d1h,0f5h	; 48d3
; localidad 9: Estás en el exterior de la cárcel. Ves varias avenidas de la bella Roma Imperial.
	defb 047h,042h,05bh,067h,07ah,09ah,087h,08bh,06ah,096h,062h,076h,07bh,09ch,0eah,08dh	; 48d5
	defb 09ch,05fh,03ah,0a9h,074h,089h,06ch,096h,077h,03ch,067h,060h,09eh,07ch,093h,06fh	; 48e5
	defb 09dh,05fh,093h,06fh,0adh,02bh,06fh,0b6h,040h,06ah,096h,066h,0d1h,0f5h	; 48f5
; localidad 10: Estás frente a la Casa de las Vestales, bello edificio de corte clásico que da cobijo a éstas sacerdotisas.
	defb 047h,042h,05bh,099h,08dh,072h,06dh,09eh,07bh,0bch,065h,07eh,093h,077h,0a9h,06bh	; 4903
	defb 08bh,066h,06bh,063h,09dh,05fh,093h,06eh,09ah,064h,005h,05eh,07fh,09ch,062h,08bh	; 4913
	defb 06dh,01ch,0eah,01eh,09ch,06eh,059h,06dh,09bh,09eh,071h,09dh,096h,095h,06eh,06fh	; 4923
	defb 0e9h,08ch,08bh,077h,08ch,044h,06ah,00bh,048h,08ch,065h,0d1h,0f5h	; 4933
; localidad 11: Estás ante el mayor monumento de Roma: El Coliseo. Numerosos pasillos y pasadizos te conducen al interior. Dentro podrás admirar la fuerza y
; agilidad de los gladiadores.
	defb 047h,042h,05bh,069h,04eh,07ah,092h,09eh,086h,062h,00eh,04bh,034h,072h,07fh,0adh	; 4940
	defb 02bh,09eh,03dh,0bah,058h,0bch,038h,030h,09ah,053h,0dfh,0b1h,034h,070h,08ch,075h	; 4950
	defb 08fh,065h,096h,04fh,075h,056h,08fh,065h,09eh,064h,085h,054h,079h,09ch,04bh,09bh	; 4960
	defb 08ah,09ch,067h,0dfh,066h,0dfh,096h,05dh,06ah,096h,062h,03ah,0bbh,072h,08dh,06eh	; 4970
	defb 02eh,09bh,08dh,0eah,05bh,05ch,092h,03bh,06ch,07bh,099h,08ah,06ah,085h,06fh,056h	; 4980
	defb 033h,096h,093h,060h,05ch,076h,014h,075h,098h,01fh,064h,073h,08dh,06bh,0d1h,0f5h	; 4990
; localidad 12: Desde las seis filas de escalinatas del Coliseo, los espectadores tienen una buena vista de los dramas que ocurren en la arena.
	defb 0bbh,06bh,09bh,06dh,093h,077h,016h,096h,05bh,005h,01fh,07ch,06bh,09ch,066h,04ah	; 49a0
	defb 043h,077h,09bh,05fh,0dfh,0bch,038h,030h,09ah,090h,063h,093h,075h,06bh,08fh,007h	; 49b0
	defb 08bh,073h,08dh,074h,048h,067h,067h,0dfh,039h,06fh,008h,067h,06fh,089h,030h,08bh	; 49c0
	defb 07eh,093h,075h,09bh,08dh,051h,077h,059h,06dh,090h,09ch,055h,08dh,067h,0dfh,067h	; 49d0
	defb 07bh,06ch,067h,068h,0f5h	; 49e0
; localidad 13: 
	defb 0f5h	; 49e5
; localidad 14: Entras en otra fría celda y te encuentras con otro fiambre medio putrefacto.
	defb 0bah,05dh,08dh,077h,067h,0dfh,090h,031h,06fh,099h,08dh,0e8h,06fh,09ch,05fh,09bh	; 49e6
	defb 06fh,086h,079h,067h,012h,072h,08dh,077h,00fh,061h,090h,031h,06eh,005h,051h,09dh	; 49f6
	defb 08dh,06dh,092h,09ah,064h,06eh,04dh,08bh,052h,099h,044h,08bh,053h,0f5h	; 4a06
; localidad 15: Ahora entras en una celda, pero está vacía, sin ningún oloroso habitante.
	defb 0beh,097h,062h,06fh,072h,08dh,077h,067h,0dfh,039h,06fh,09ch,05fh,09bh,09eh,063h	; 4a14
	defb 08fh,070h,07dh,0dfh,089h,044h,0e8h,09eh,063h,01eh,061h,091h,04ah,098h,0e6h,061h	; 4a24
	defb 038h,062h,054h,06eh,097h,046h,01bh,069h,04eh,0d1h,0f5h	; 4a34
; localidad 16: La sala de subastas de esclavos es un triste lugar que huele a sudor, miseria y doliente humanidad.
	defb 0b3h,06fh,08ch,066h,07eh,036h,09dh,065h,024h,07ch,06bh,01ch,03ch,075h,06bh,078h	; 4a3f
	defb 08bh,045h,08ch,08bh,06dh,093h,029h,06ch,0dfh,059h,06dh,001h,05fh,06dh,06fh,036h	; 4a4f
	defb 09bh,062h,063h,092h,030h,06ah,096h,06fh,056h,09bh,038h,096h,072h,06dh,097h,034h	; 4a5f
	defb 069h,060h,05ch,0d1h,0f5h	; 4a6f
; localidad 17: Ante el templo de todos los dioses del Olimpo y maravilla de la arquitectura romana: El Panteón de Agripa.
	defb 0beh,05dh,09ah,07ah,04eh,040h,093h,07fh,035h,09bh,075h,093h,075h,064h,054h,06bh	; 4a74
	defb 076h,058h,0b0h,02ah,040h,06eh,056h,092h,06ch,03ch,096h,04fh,07eh,093h,06fh,06ch	; 4a84
	defb 059h,096h,04eh,09ch,08bh,055h,06fh,049h,092h,069h,09eh,03dh,0bah,058h,0afh,069h	; 4a94
	defb 04eh,04ch,076h,0dfh,0beh,098h,045h,08fh,068h,0f5h	; 4aa4
; localidad 18: El interior del Panteón consiste en una inmensa bóveda que recibe la luz por un orificio superior.
	defb 0bah,058h,096h,05dh,06ah,096h,062h,076h,058h,0afh,069h,04eh,04ch,071h,091h,08ch	; 4aae
	defb 030h,08bh,06dh,067h,0dfh,039h,06fh,04ah,092h,067h,08ch,06fh,09dh,0e7h,089h,03eh	; 4abe
	defb 06fh,059h,06dh,052h,05eh,09dh,09ah,07bh,00ah,085h,00ch,062h,078h,062h,096h,005h	; 4ace
	defb 05eh,06eh,036h,08fh,06ah,096h,062h,0d1h,0f5h	; 4ade
; localidad 19: La Via Appia es la más importante calzada de comunicación entre la Ciudad Eterna y sus provincias.
	defb 0b3h,06fh,0a9h,096h,06fh,0beh,08fh,02fh,06fh,06bh,07bh,026h,05bh,096h,040h,062h	; 4ae7
	defb 08bh,069h,08bh,06dh,09ch,066h,085h,05ch,07eh,09ch,02bh,039h,096h,032h,05eh,0e7h	; 4af7
	defb 061h,072h,052h,07bh,0bch,096h,08ah,09bh,05ch,0dfh,0bah,08bh,06ah,091h,06fh,056h	; 4b07
	defb 036h,05bh,08fh,049h,089h,04ah,05eh,065h,0d1h,0f5h	; 4b17
; localidad 20: Estás junto a la tumba de la patricia Cecilia Metella, el más bello monumento de la Via Appia.
	defb 047h,042h,05bh,095h,08ah,05dh,06eh,09eh,07bh,041h,092h,09dh,07eh,093h,06fh,08fh	; 4b21
	defb 043h,045h,05eh,06fh,0bch,09ah,05eh,02ah,06fh,0b2h,02ch,05fh,01fh,0d3h,07ah,026h	; 4b31
	defb 05bh,09dh,05fh,093h,06eh,092h,04bh,034h,072h,07fh,093h,06fh,0a9h,096h,06fh,0beh	; 4b41
	defb 08fh,02fh,068h,0f5h	; 4b51
; localidad 21: Ya estás en las afueras de Roma y alejándote de ella por la Via Appia.
	defb 0a6h,09eh,07dh,05bh,067h,014h,077h,09eh,099h,08ah,06ah,09eh,07ch,0adh,02bh,06fh	; 4b55
	defb 056h,066h,09ah,095h,0eah,091h,00bh,04eh,076h,0dfh,05fh,093h,06fh,08fh,062h,07bh	; 4b65
	defb 0a9h,096h,06fh,0beh,08fh,02fh,068h,0f5h	; 4b75
; localidad 22: Imprudentemente te has introducido en el inviolable patio de las intocables Vestales.
	defb 0b6h,040h,002h,09bh,072h,09ah,092h,072h,09ah,079h,097h,077h,096h,05dh,049h,09bh	; 4b7d
	defb 08ah,09ch,060h,06eh,067h,07ah,04ah,019h,038h,046h,093h,06dh,08fh,09eh,048h,07fh	; 4b8d
	defb 093h,077h,096h,05dh,090h,09ch,046h,093h,074h,0a9h,06bh,08bh,066h,06bh,0d1h,0f5h	; 4b9d
; localidad 23: 
	defb 0f5h	; 4bad
; localidad 24: 
	defb 0f5h	; 4bae
; localidad 25: 
	defb 0f5h	; 4baf
; localidad 26: Sufres un poco mientras la vida se te va escapando dulcemente. Al final del proceso, muerto eres. / 
	defb 0ach,08ah,099h,08dh,06bh,078h,02eh,09ch,06eh,092h,096h,072h,08dh,065h,07bh,089h	; 4bb0
	defb 060h,06fh,016h,079h,089h,06fh,06bh,032h,08fh,069h,09bh,06eh,09bh,08ah,093h,037h	; 4bc0
	defb 092h,072h,09ah,03ah,0beh,058h,099h,04ah,066h,076h,058h,08fh,049h,09ch,06bh,090h	; 4bd0
	defb 063h,01ah,06ah,08bh,06eh,06ah,06bh,0d1h,0f2h,0f5h	; 4be0
; localidad 27: 
	defb 0f5h	; 4bea
; localidad 28: Todo el lugar vibra de actividad, pues hay varias caravanas a punto de partir. Un malencarado sujeto dirige toda la operación.
	defb 0abh,090h,00bh,07ah,093h,029h,06ch,0dfh,019h,09dh,08dh,07eh,044h,048h,089h,060h	; 4beb
	defb 05ch,063h,04dh,074h,01dh,056h,089h,06ch,096h,077h,09ch,06ch,03ch,069h,077h,06fh	; 4bfb
	defb 04dh,05dh,07fh,08fh,06ch,048h,08dh,03ah,0aah,061h,092h,066h,067h,09ch,06ch,073h	; 4c0b
	defb 0dfh,036h,095h,02ch,06eh,064h,045h,098h,06dh,035h,09bh,09eh,07bh,090h,08fh,06ah	; 4c1b
	defb 09eh,05eh,04ch,0d1h,0f5h	; 4c2b
; localidad 29: Estás un poco apretujado dentro de uno de los carromatos de la caravana.
	defb 047h,042h,08ch,078h,02eh,09ch,06eh,09eh,08fh,052h,041h,095h,073h,076h,05dh,08dh	; 4c30
	defb 07fh,039h,07fh,093h,075h,09ch,06ch,049h,092h,043h,090h,07ch,093h,06fh,09ch,06ch	; 4c40
	defb 03ch,069h,068h,0f5h	; 4c50
; localidad 30: Llegas a un sereno y bucólico paraje de la Galia, cercano a la guarnición romana de Massilia.
	defb 0b3h,006h,098h,077h,09eh,078h,08ch,06ah,067h,06eh,056h,008h,09ch,0e7h,02ah,09ch	; 4c54
	defb 06eh,08fh,06ch,010h,09ah,076h,07bh,0b8h,066h,096h,09eh,063h,09ch,06ah,09ch,069h	; 4c64
	defb 06eh,09eh,07bh,03fh,06ch,009h,05eh,0e7h,061h,049h,092h,069h,07eh,0b2h,065h,01eh	; 4c74
	defb 02ah,068h,0f5h	; 4c84
; localidad 31: Estás profanando uno de los más sagrados santuarios megalíticos de los galos.
	defb 047h,042h,05bh,08fh,049h,099h,069h,069h,09bh,06eh,039h,07fh,093h,075h,026h,05bh	; 4c87
	defb 08ch,033h,08dh,05ch,075h,08ch,069h,041h,06ch,096h,075h,092h,09ah,098h,066h,0e8h	; 4c97
	defb 048h,00fh,07ch,093h,075h,098h,066h,054h,0d1h,0f5h	; 4ca7
; localidad 32: 
	defb 0f5h	; 4cb1
; localidad 33: Estás en la taberna de Monte Picayum, elegante hostal hispánicus. Un agradable fuego caldea la estancia.
	defb 047h,042h,05bh,067h,07bh,08bh,046h,06ah,091h,07eh,0b2h,090h,05dh,06dh,0afh,096h	; 4cb2
	defb 032h,086h,034h,063h,05fh,09ah,098h,069h,08bh,06dh,097h,054h,08bh,066h,0dfh,097h	; 4cc2
	defb 030h,08fh,0eah,009h,09ch,022h,03ah,0aah,061h,033h,08dh,05ch,046h,093h,06dh,099h	; 4cd2
	defb 08ah,09ah,098h,06eh,09ch,066h,023h,09eh,07bh,06bh,08bh,069h,05eh,068h,0f5h	; 4ce2
; localidad 34: El tenebroso, mohoso y soso sótano de la taberna está en un estado de abandono lamentable, muy propicio para refugio de todo tipo de
; alimañas.
	defb 0bah,058h,08bh,067h,011h,08dh,054h,090h,063h,092h,090h,097h,054h,06eh,056h,08ch	; 4cf1
	defb 054h,06eh,08ch,0e7h,08bh,069h,07fh,093h,06fh,08bh,046h,06ah,091h,09eh,07dh,0dfh	; 4d01
	defb 067h,078h,06bh,08bh,05ch,07fh,046h,069h,09bh,04bh,06eh,093h,051h,072h,046h,006h	; 4d11
	defb 063h,01ah,056h,08fh,049h,02fh,05eh,06eh,08fh,06ch,06fh,052h,099h,029h,096h,07fh	; 4d21
	defb 035h,09bh,06eh,048h,08fh,07fh,066h,096h,092h,09eh,0e5h,065h,0d1h,0f5h	; 4d31
; localidad 35: 
	defb 0f5h	; 4d3f
; localidad 36: 
	defb 0f5h	; 4d40
; localidad 37: La fortaleza de Saguntum está rodeada por una amplia y rica vega.
	defb 0b3h,06fh,099h,062h,08bh,066h,015h,07eh,0ach,09eh,03fh,05dh,034h,07dh,0dfh,049h	; 4d41
	defb 023h,05ch,06fh,08fh,062h,0dfh,039h,06fh,051h,08fh,02ah,06fh,056h,045h,09ch,06fh	; 4d51
	defb 089h,09ah,098h,068h,0f5h	; 4d61
; localidad 38: Te encuentras en el interior de la fortaleza. Aunque la población local mantiene el ánimo, se nota por doquier el cruel rastro de la guerra.
; Agradecidos, los saguntinos os vitorean.
	defb 0abh,06dh,067h,012h,072h,08dh,077h,067h,07ah,096h,05dh,06ah,096h,062h,076h,07bh	; 4d66
	defb 099h,062h,08bh,066h,015h,068h,0dfh,0beh,039h,059h,09ah,07bh,02eh,09dh,01fh,05eh	; 4d76
	defb 0e7h,061h,093h,090h,09ch,066h,00eh,069h,048h,067h,09ah,07ah,0eah,009h,092h,090h	; 4d86
	defb 063h,08ch,06dh,091h,090h,08bh,06fh,08fh,062h,0dfh,00bh,059h,096h,06ah,07ah,09ch	; 4d96
	defb 002h,05fh,0dfh,08dh,065h,031h,07fh,093h,06fh,03fh,06ah,08dh,068h,0dfh,0beh,098h	; 4da6
	defb 08dh,05ch,007h,060h,054h,063h,093h,075h,08ch,09eh,03fh,05dh,04ah,075h,075h,089h	; 4db6
	defb 01bh,062h,09ah,069h,0d1h,0f5h	; 4dc6
; localidad 39: Estás justo ante las puertas de acceso al interior del puerto. Cerca quedan los Altius Fornius del Mare Nostrum.
	defb 047h,042h,05bh,095h,022h,08bh,06eh,069h,08bh,06dh,093h,077h,04dh,06ah,024h,07ch	; 4dcc
	defb 044h,09ch,06bh,06eh,066h,0dfh,096h,05dh,06ah,096h,062h,076h,058h,04dh,06ah,08bh	; 4ddc
	defb 053h,0dfh,0bch,06ah,09ch,06fh,059h,03eh,069h,014h,075h,0beh,093h,048h,08ah,05bh	; 4dec
	defb 0b9h,062h,009h,022h,076h,058h,0b2h,06ch,06dh,0b1h,054h,031h,034h,0d1h,0f5h	; 4dfc
; localidad 40: Estás ante uno de los muchos barcos que se aprestan a partir de éste ocupado puerto marino. El capitán del barco te observa.
	defb 047h,042h,05bh,069h,08bh,06dh,039h,07fh,093h,075h,01ah,050h,075h,09dh,06ch,09ch	; 4e0b
	defb 075h,059h,06dh,08ch,06dh,09eh,08fh,08dh,06bh,08bh,069h,0dfh,06fh,08fh,06ch,048h	; 4e1b
	defb 08dh,076h,0dfh,0e9h,08ch,08bh,06dh,090h,012h,08fh,073h,0dfh,04dh,06ah,08bh,06eh	; 4e2b
	defb 092h,06ch,04ah,053h,0dfh,0bah,058h,032h,02fh,042h,091h,076h,058h,09dh,06ch,00fh	; 4e3b
	defb 079h,013h,08ch,06ah,089h,068h,0f5h	; 4e4b
; localidad 41: Por fin estás dentro del barco, libre del yugo opresor del Imperio y rumbo a Africa. Por tu mente pasan gratos recuerdos de tiempos más
; felices junto a tu amada Claudia y tu corazón se acelera al saberla más cercana.
	defb 0afh,062h,0dfh,099h,04ah,07dh,08ch,076h,05dh,049h,076h,058h,09dh,06ch,00fh,063h	; 4e52
	defb 02ah,09dh,052h,076h,058h,086h,029h,06eh,090h,08fh,08dh,06bh,062h,076h,058h,0b6h	; 4e62
	defb 040h,06ah,096h,06eh,056h,08dh,034h,09dh,06eh,06fh,0beh,099h,045h,09ch,068h,0dfh	; 4e72
	defb 0afh,062h,0dfh,041h,00eh,072h,06dh,08fh,065h,069h,0dfh,098h,08dh,043h,075h,052h	; 4e82
	defb 012h,06ah,00bh,07ch,048h,09ah,040h,075h,026h,05bh,099h,05fh,096h,09ch,074h,095h	; 4e92
	defb 08ah,05dh,06eh,06fh,041h,0dfh,051h,05ch,06fh,0bch,01fh,08ah,064h,06fh,056h,041h	; 4ea2
	defb 071h,02dh,085h,0e7h,061h,08ch,06dh,044h,05fh,06ah,06fh,066h,025h,046h,06ah,093h	; 4eb2
	defb 06fh,026h,05bh,09ch,06ah,09ch,069h,068h,0f5h	; 4ec2
; localidad 42: El poblado de la tribu gala tiene una amplia plazoleta central rodeada por fuertes construcciones de variados estilos. El fortachón Oburrix
; mira a Taurus con evidente cabreo.
	defb 0bah,058h,02eh,09dh,093h,05ch,07fh,093h,06fh,08bh,045h,008h,0dfh,098h,066h,06fh	; 4ecb
	defb 048h,067h,06dh,039h,06fh,051h,08fh,02ah,06fh,08fh,01fh,085h,038h,02ch,06fh,09ch	; 4edb
	defb 072h,08dh,066h,0dfh,049h,023h,05ch,06fh,08fh,062h,0dfh,099h,08ah,06ah,08bh,074h	; 4eeb
	defb 09ch,04bh,08ch,031h,08ah,09ch,05eh,04bh,09ah,07ch,089h,06ch,096h,05ch,075h,06bh	; 4efb
	defb 048h,093h,054h,03ah,0bah,058h,099h,062h,024h,050h,0e7h,061h,0b0h,09dh,055h,045h	; 4f0b
	defb 087h,00eh,03bh,06fh,06fh,021h,055h,022h,071h,061h,027h,060h,072h,06dh,09ch,046h	; 4f1b
	defb 052h,053h,0f5h	; 4f2b
; localidad 43: 
	defb 0f5h	; 4f2e
; localidad 44: 
	defb 0f5h	; 4f2f

; ===== LAS LOCALIDADES: donde esta cada texto =====
DATA_localidades:
; donde empieza cada uno
	defw 04749h,0474ah,0474bh,04757h,047a4h,0481ah,0486eh,04890h	; 4f30
	defw 048b3h,048d5h,04903h,04940h,049a0h,049e5h,049e6h,04a14h	; 4f40
	defw 04a3fh,04a74h,04aaeh,04ae7h,04b21h,04b55h,04b7dh,04badh	; 4f50
	defw 04baeh,04bafh,04bb0h,04beah,04bebh,04c30h,04c54h,04c87h	; 4f60
	defw 04cb1h,04cb2h,04cf1h,04d3fh,04d40h,04d41h,04d66h,04dcch	; 4f70
	defw 04e0bh,04e52h,04ecbh,04f2eh,04f2fh	; 4f80
; desde 0: nada
	defb 0ffh	; 4f8a
; desde 1: nada
	defb 0ffh	; 4f8b
; desde 2: nada
	defb 0ffh	; 4f8c
; desde 3: SALGO a 4
	defb 008h,004h,0ffh	; 4f8d
; desde 4: ADELA a 3, S a 5, DEREC a 14, IZQUI a 15
	defb 001h,003h,002h,005h,003h,00eh,004h,00fh,0ffh	; 4f90
; desde 5: ADELA a 4, S a 6
	defb 001h,004h,002h,006h,0ffh	; 4f99
; desde 6: ADELA a 5, S a 7, DEREC a 7, IZQUI a 6
	defb 001h,005h,002h,007h,003h,007h,004h,006h,0ffh	; 4f9e
; desde 7: ADELA a 6, S a 6, DEREC a 8, IZQUI a 7
	defb 001h,006h,002h,006h,003h,008h,004h,007h,0ffh	; 4fa7
; desde 8: ADELA a 8, S a 9, DEREC a 6, IZQUI a 7
	defb 001h,008h,002h,009h,003h,006h,004h,007h,0ffh	; 4fb0
; desde 9: ADELA a 8, S a 17, DEREC a 10, IZQUI a 11
	defb 001h,008h,002h,011h,003h,00ah,004h,00bh,0ffh	; 4fb9
; desde 10: S a 19, ENTRA a 22, IZQUI a 9
	defb 002h,013h,007h,016h,004h,009h,0ffh	; 4fc2
; desde 11: DEREC a 9, ENTRA a 12
	defb 003h,009h,007h,00ch,0ffh	; 4fc9
; desde 12: SALGO a 11, S a 16
	defb 008h,00bh,002h,010h,0ffh	; 4fce
; desde 13: nada
	defb 0ffh	; 4fd3
; desde 14: SALGO a 4
	defb 008h,004h,0ffh	; 4fd4
; desde 15: SALGO a 4
	defb 008h,004h,0ffh	; 4fd7
; desde 16: ADELA a 12
	defb 001h,00ch,0ffh	; 4fda
; desde 17: ADELA a 9, ENTRA a 18
	defb 001h,009h,007h,012h,0ffh	; 4fdd
; desde 18: SALGO a 17
	defb 008h,011h,0ffh	; 4fe2
; desde 19: ADELA a 10, S a 20
	defb 001h,00ah,002h,014h,0ffh	; 4fe5
; desde 20: ADELA a 19, S a 21
	defb 001h,013h,002h,015h,0ffh	; 4fea
; desde 21: S a 28, ADELA a 20
	defb 002h,01ch,001h,014h,0ffh	; 4fef
; desde 22: SALGO a 10
	defb 008h,00ah,0ffh	; 4ff4
; desde 23: nada
	defb 0ffh	; 4ff7
; desde 24: nada
	defb 0ffh	; 4ff8
; desde 25: nada
	defb 0ffh	; 4ff9
; desde 26: nada
	defb 0ffh	; 4ffa
; desde 27: nada
	defb 0ffh	; 4ffb
; desde 28: ARRIB a 29, ADELA a 21, DEREC a 21, IZQUI a 21
	defb 005h,01dh,001h,015h,003h,015h,004h,015h,0ffh	; 4ffc
; desde 29: ABAJO a 30
	defb 006h,01eh,0ffh	; 5005
; desde 30: IZQUI a 31
	defb 004h,01fh,0ffh	; 5008
; desde 31: DEREC a 30
	defb 003h,01eh,0ffh	; 500b
; desde 32: nada
	defb 0ffh	; 500e
; desde 33: S a 37, ABAJO a 34
	defb 002h,025h,006h,022h,0ffh	; 500f
; desde 34: ARRIB a 33
	defb 005h,021h,0ffh	; 5014
; desde 35: nada
	defb 0ffh	; 5017
; desde 36: nada
	defb 0ffh	; 5018
; desde 37: DEREC a 39, ADELA a 33, ARRIB a 38, ENTRA a 38
	defb 003h,027h,001h,021h,005h,026h,007h,026h,0ffh	; 5019
; desde 38: ABAJO a 37, SALGO a 37
	defb 006h,025h,008h,025h,0ffh	; 5022
; desde 39: IZQUI a 37, ENTRA a 40
	defb 004h,025h,007h,028h,0ffh	; 5027
; desde 40: SALGO a 39, ENTRA a 41, ARRIB a 41
	defb 008h,027h,007h,029h,005h,029h,0ffh	; 502c
; desde 41: nada
	defb 0ffh	; 5033
; desde 42: nada
	defb 0ffh	; 5034
; desde 43: nada
	defb 0ffh	; 5035
; desde 44: nada
	defb 0ffh	; 5036

; ===== LAS CONEXIONES: palabra y localidad =====
DATA_conexiones:
; donde empieza la de cada localidad
	defw 04f8ah,04f8bh,04f8ch,04f8dh,04f90h,04f99h,04f9eh,04fa7h	; 5037
	defw 04fb0h,04fb9h,04fc2h,04fc9h,04fceh,04fd3h,04fd4h,04fd7h	; 5047
	defw 04fdah,04fddh,04fe2h,04fe5h,04feah,04fefh,04ff4h,04ff7h	; 5057
	defw 04ff8h,04ff9h,04ffah,04ffbh,04ffch,05005h,05008h,0500bh	; 5067
	defw 0500eh,0500fh,05014h,05017h,05018h,05019h,05022h,05027h	; 5077
	defw 0502ch,05033h,05034h,05035h,05036h	; 5087

; ===== EL NOMBRE Y EL ADJETIVO DE CADA OBJETO =====
DATA_palabras_de_objetos:
	defb 032h,0ffh	; 5091
	defb 032h,0ffh	; 5093
	defb 033h,0ffh	; 5095
	defb 037h,0ffh	; 5097
	defb 038h,0ffh	; 5099
	defb 03bh,0ffh	; 509b
	defb 039h,0ffh	; 509d
	defb 043h,0ffh	; 509f
	defb 044h,0ffh	; 50a1
	defb 052h,0ffh	; 50a3
	defb 048h,0ffh	; 50a5
	defb 04eh,0ffh	; 50a7
	defb 04fh,0ffh	; 50a9
	defb 05fh,0ffh	; 50ab
	defb 054h,0ffh	; 50ad
	defb 053h,0ffh	; 50af
	defb 060h,0ffh	; 50b1
	defb 0ffh,0ffh	; 50b3
	defb 0ffh,0ffh	; 50b5
	defb 0ffh,0ffh	; 50b7
	defb 0ffh,0ffh	; 50b9
	defb 0ffh,0ffh	; 50bb
	defb 0ffh,0ffh	; 50bd
	defb 0ffh,0ffh	; 50bf

; ===== LO QUE PESA: bit 6, guarda cosas; bit 7, se puede poner =====
DATA_pesos:
	defb 009h,009h,045h,004h,086h,014h,085h,005h,085h,001h,003h,001h,082h,049h,003h,003h	; 50c1
	defb 003h,000h,000h,000h,000h,000h,000h,045h	; 50d1

; ===== DONDE EMPIEZA CADA OBJETO: 252 en ninguna parte, 253 puesto, 254 encima =====
DATA_donde_empiezan:
; 0 Una antorcha flameante.: en ninguna parte
; 1 Una antorcha apagada.: 4
; 2 Una petaca.: 15
; 3 Un llavero.: en ninguna parte
; 4 Un talismán.: puesto
; 5 Un adoquín.: en ninguna parte
; 6 Un cinturón.: en ninguna parte
; 7 Un montón de dinero.: en ninguna parte
; 8 Unas ropas de romano.: en ninguna parte
; 9 Una rosa roja.: 19
; 10 Un chisquero.: 14
; 11 Unos polvos.: 2
; 12 Un anillo.: en ninguna parte
; 13 Una jaula.: 37
; 14 Un queso.: 33
; 15 Una poción mágica.: en ninguna parte
; 16 Un ratón.: 34
; 17 : en ninguna parte
; 18 : en ninguna parte
; 19 : en ninguna parte
; 20 : en ninguna parte
; 21 : en ninguna parte
; 22 : en ninguna parte
; 23 : en ninguna parte
	defb 0fch,004h,00fh,0fch,0fdh,0fch,0fch,0fch,0fch,013h,00eh,002h,0fch,025h,021h,0fch	; 50d9
	defb 022h,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0ffh	; 50e9
; 0, _ _: AT 31; NEWLINE; MESSAGE 128; GOTO 42; ANYKEY; DESC
	defb 000h,01fh,034h,026h,080h,025h,02ah,018h,013h,0ffh	; 50f2
; 0, _ _: CLS
	defb 01dh,0ffh	; 50fc
; 0, _ HABLO: LET 33,29; COPYFF 44,34
	defb 033h,021h,01dh,03bh,02ch,022h,0ffh	; 50fe
; 0, IR APPIA: NOTZERO 150; ATLT 19; GOTO 19; DESC
	defb 00ch,096h,003h,013h,025h,013h,013h,0ffh	; 5105
; 0, IR APPIA: NOTZERO 150; MESSAGE 203; DONE
	defb 00ch,096h,026h,0cbh,016h,0ffh	; 510d
; 0, IR CIRCO: NOTZERO 151; NOTAT 11; GOTO 11; DESC
	defb 00ch,097h,001h,00bh,025h,00bh,013h,0ffh	; 5113
; 0, IR CIRCO: NOTZERO 151; MESSAGE 203; DONE
	defb 00ch,097h,026h,0cbh,016h,0ffh	; 511b
; 0, IR PANTE: NOTZERO 152; NOTAT 17; GOTO 17; DESC
	defb 00ch,098h,001h,011h,025h,011h,013h,0ffh	; 5121
; 0, IR PANTE: NOTZERO 152; MESSAGE 203; DONE
	defb 00ch,098h,026h,0cbh,016h,0ffh	; 5129
; 0, IR APPIA: MESSAGE 179; DONE
	defb 026h,0b3h,016h,0ffh	; 512f
; 0, IR CIRCO: MESSAGE 179; DONE
	defb 026h,0b3h,016h,0ffh	; 5133
; 0, IR PANTE: MESSAGE 179; DONE
	defb 026h,0b3h,016h,0ffh	; 5137
; 0, IR _: GT 34,8; MESSAGE 24; DONE
	defb 00eh,022h,008h,026h,018h,016h,0ffh	; 513b
; 0, IR _: COPYFF 34,33
	defb 03bh,022h,021h,0ffh	; 5142
; 0, I _: ZERO 1; NOTWORN 4; NOTWORN 6; NOTWORN 8; SYSMESS 10; DONE
	defb 00bh,001h,007h,004h,007h,006h,007h,008h,036h,00ah,016h,0ffh	; 5146
; 0, I _: NOTZERO 0; ABSENT 0; SYSMESS 0; DONE
	defb 00ch,000h,005h,000h,036h,000h,016h,0ffh	; 5152
; 0, I _: NOTZERO 1; SYSMESS 9; LISTAT 254
	defb 00ch,001h,036h,009h,04ah,0feh,0ffh	; 515a
; 0, I _: NOTWORN 4; NOTWORN 6; NOTWORN 8; DONE
	defb 007h,004h,007h,006h,007h,008h,016h,0ffh	; 5161
; 0, I _: SYSMESS 11; LISTAT 253; DONE
	defb 036h,00bh,04ah,0fdh,016h,0ffh	; 5169
; 0, DEJAR TODAS: DOALL 254
	defb 055h,0feh,0ffh	; 516f
; 0, DEJAR ADOQU: CLEAR 64
	defb 030h,040h,0ffh	; 5172
; 0, DEJAR _: AUTOD; DONE
	defb 020h,016h,0ffh	; 5175
; 0, RASCA _: AT 3; LET 33,15; LET 34,59; LET 44,57
	defb 000h,003h,033h,021h,00fh,033h,022h,03bh,033h,02ch,039h,0ffh	; 5178
; 0, ALCAN TODAS: DOALL 255
	defb 055h,0ffh,0ffh	; 5184
; 0, QUITA CINTU: AT 3; ISAT 6,252; LET 33,15
	defb 000h,003h,037h,006h,0fch,033h,021h,00fh,0ffh	; 5187
; 0, QUITA ANILL: AT 5; ISAT 12,252; LET 33,15
	defb 000h,005h,037h,00ch,0fch,033h,021h,00fh,0ffh	; 5190
; 0, ALCAN CINTU: AT 3; ISAT 6,252; WHATO; MESSAGE 33; PLACE 6,254; DONE
	defb 000h,003h,037h,006h,0fch,064h,026h,021h,02eh,006h,0feh,016h,0ffh	; 5199
; 0, ALCAN RATóN: PRESENT 16; MESSAGE 35; DONE
	defb 004h,010h,026h,023h,016h,0ffh	; 51a6
; 0, ALCAN ANILL: AT 5; ISAT 12,252; PLACE 12,5; ZERO 5; PROCESS 13
	defb 000h,005h,037h,00ch,0fch,02eh,00ch,005h,00bh,005h,04bh,00dh,0ffh	; 51ac
; 0, ALCAN CERVE: AT 5; PROCESS 13
	defb 000h,005h,04bh,00dh,0ffh	; 51b9
; 0, ALCAN CINTU: NOUN2 59; LET 34,59; LET 44,57
	defb 045h,03bh,033h,022h,03bh,033h,02ch,039h,0ffh	; 51be
; 0, ALCAN PARED: NOUN2 57; LET 34,59
	defb 045h,039h,033h,022h,03bh,0ffh	; 51c7
; 0, SACAR ADOQU: AT 3; LET 33,15
	defb 000h,003h,033h,021h,00fh,0ffh	; 51cd
; 0, ALCAN ADOQU: CLEAR 64
	defb 030h,040h,0ffh	; 51d3
; 0, ALCAN ADOQU: NOUN2 57; AT 3; CARRIED 6; ISAT 5,252; PLACE 5,254; MESSAGE 36; DONE
	defb 045h,039h,000h,003h,008h,006h,037h,005h,0fch,02eh,005h,0feh,026h,024h,016h,0ffh	; 51d6
; 0, ALCAN ADOQU: ISAT 5,252; MESSAGE 35; DONE
	defb 037h,005h,0fch,026h,023h,016h,0ffh	; 51e6
; 0, ACERC _: AT 3; NOUN2 57; LET 33,15
	defb 000h,003h,045h,039h,033h,021h,00fh,0ffh	; 51ed
; 0, ALCAN _: AT 3; WHATO; NOUN2 57; CARRIED 6; LT 51,17; EQ 54,4; PLACE @51,254; MESSAGE 23; DONE
	defb 000h,003h,064h,045h,039h,008h,006h,00fh,033h,011h,00dh,036h,004h,0aeh,033h,0feh	; 51f5
	defb 026h,017h,016h,0ffh	; 5205
; 0, ALCAN _: AT 3; LT 51,17; EQ 54,4; MESSAGE 67; DONE
	defb 000h,003h,00fh,033h,011h,00dh,036h,004h,026h,043h,016h,0ffh	; 5209
; 0, QUITA ROPA: AT 4; ISAT 8,252; LET 33,15
	defb 000h,004h,037h,008h,0fch,033h,021h,00fh,0ffh	; 5215
; 0, QUITA ROPA: AT 3; LET 33,15
	defb 000h,003h,033h,021h,00fh,0ffh	; 521e
; 0, ALCAN ROPA: AT 4; ISAT 8,252; PLACE 8,254; WHATO; MESSAGE 33; DONE
	defb 000h,004h,037h,008h,0fch,02eh,008h,0feh,064h,026h,021h,016h,0ffh	; 5224
; 0, ALCAN ROPA: AT 3; NOUN2 53; ISAT 8,252; WHATO; MESSAGE 67; DONE
	defb 000h,003h,045h,035h,037h,008h,0fch,064h,026h,043h,016h,0ffh	; 5231
; 0, ALCAN ROPA: AT 3; MESSAGE 102; DONE
	defb 000h,003h,026h,066h,016h,0ffh	; 523d
; 0, ALCAN CADAV: AT 3; MESSAGE 102; DONE
	defb 000h,003h,026h,066h,016h,0ffh	; 5243
; 0, ALCAN CADAV: AT 14; MESSAGE 102; DONE
	defb 000h,00eh,026h,066h,016h,0ffh	; 5249
; 0, ALCAN _: AUTOG; DONE
	defb 01fh,016h,0ffh	; 524f
; 0, BESAR CADAV: ATLT 5; MESSAGE 102; DONE
	defb 003h,005h,026h,066h,016h,0ffh	; 5252
; 0, LEVAN CADAV: AT 3; MESSAGE 102; DONE
	defb 000h,003h,026h,066h,016h,0ffh	; 5258
; 0, LEVAN CADAV: AT 14; MESSAGE 102; DONE
	defb 000h,00eh,026h,066h,016h,0ffh	; 525e
; 0, _ BESO: LET 33,49
	defb 033h,021h,031h,0ffh	; 5264
; 0, BESAR _: AT 10; ZERO 73; MESSAGE 143; DONE
	defb 000h,00ah,00bh,049h,026h,08fh,016h,0ffh	; 5268
; 0, DAR ROSA: AT 10; ZERO 73; CARRIED 9; PLACE 9,0; MESSAGE 118; SET 73; DONE
	defb 000h,00ah,00bh,049h,008h,009h,02eh,009h,000h,026h,076h,02fh,049h,016h,0ffh	; 5270
; 0, DAR _: AT 10; ZERO 73; WHATO; LT 51,17; CARRIED @51; MES 79; MESSAGE 227; DONE
	defb 000h,00ah,00bh,049h,064h,00fh,033h,011h,088h,033h,04dh,04fh,026h,0e3h,016h,0ffh	; 527f
; 0, DAR ANTIP: NOUN2 65; CARRIED 15; PLACE 15,0; SET 109; MES 44; MESSAGE 182; DONE
	defb 045h,041h,008h,00fh,02eh,00fh,000h,02fh,06dh,04dh,02ch,026h,0b6h,016h,0ffh	; 528f
; 0, PAGAR _: LET 33,48; COPYFF 34,44; LET 34,67
	defb 033h,021h,030h,03bh,022h,02ch,033h,022h,043h,0ffh	; 529e
; 0, DAR _: NOUN2 65; MES 44; MESSAGE 174; DONE
	defb 045h,041h,04dh,02ch,026h,0aeh,016h,0ffh	; 52a8
; 0, DAR _: NOUN2 66; WHATO; MES 48; LT 51,17; GT 51,1; CARRIED @51; PLACE @51,23; MESSAGE 196; DONE
	defb 045h,042h,064h,04dh,030h,00fh,033h,011h,00eh,033h,001h,088h,033h,0aeh,033h,017h	; 52b0
	defb 026h,0c4h,016h,0ffh	; 52c0
; 0, DAR _: NOUN2 66; MESSAGE 96; DONE
	defb 045h,042h,026h,060h,016h,0ffh	; 52c4
; 0, DAR DENAR: AT 40; CARRIED 7; ZERO 115; DESTROY 7; SET 115; MES 211; MESSAGE 213; DONE
	defb 000h,028h,008h,007h,00bh,073h,02bh,007h,02fh,073h,04dh,0d3h,026h,0d5h,016h,0ffh	; 52ca
; 0, DAR _: NOTDONE
	defb 067h,0ffh	; 52da
; 0, BEBER ANTIP: CARRIED 15; PLACE 15,0; MESSAGE 230; DONE
	defb 008h,00fh,02eh,00fh,000h,026h,0e6h,016h,0ffh	; 52dc
; 0, COMPR ESCLA: LET 34,65
	defb 033h,022h,041h,0ffh	; 52e5
; 0, COMPR TAURU: CARRIED 7; GT 65,8; AT 16; SET 66; DESTROY 7; MESSAGE 47; MES 44; MESSAGE 45; DONE
	defb 008h,007h,00eh,041h,008h,000h,010h,02fh,042h,02bh,007h,026h,02fh,04dh,02ch,026h	; 52e9
	defb 02dh,016h,0ffh	; 52f9
; 0, COMPR TAURU: GT 65,8; ZERO 66; AT 16; MESSAGE 92; DONE
	defb 00eh,041h,008h,00bh,042h,000h,010h,026h,05ch,016h,0ffh	; 52fc
; 0, ENCEN ANTOR: PRESENT 0; MESSAGE 1; DONE
	defb 004h,000h,026h,001h,016h,0ffh	; 5307
; 0, ENCEN ANTOR: PRESENT 1; CARRIED 10; SWAP 0,1; NOTZERO 0; DESC
	defb 004h,001h,008h,00ah,02dh,000h,001h,00ch,000h,013h,0ffh	; 530d
; 0, ENCEN ANTOR: PRESENT 0; MESSAGE 2; DONE
	defb 004h,000h,026h,002h,016h,0ffh	; 5318
; 0, APAGA ANTOR: PRESENT 1; MESSAGE 1; DONE
	defb 004h,001h,026h,001h,016h,0ffh	; 531e
; 0, APAGA ANTOR: PRESENT 0; SWAP 1,0; NOTZERO 0; DESC
	defb 004h,000h,02dh,001h,000h,00ch,000h,013h,0ffh	; 5324
; 0, APAGA ANTOR: PRESENT 1; OK
	defb 004h,001h,017h,0ffh	; 532d
; 0, QUITA TODAS: DOALL 253
	defb 055h,0fdh,0ffh	; 5331
; 0, QUITA ROPA: NOTWORN 8; MESSAGE 51; DONE
	defb 007h,008h,026h,033h,016h,0ffh	; 5334
; 0, QUITA _: AUTOR; DONE
	defb 022h,016h,0ffh	; 533a
; 0, METER POLVO: NOUN2 77; AT 5; LET 33,47
	defb 045h,04dh,000h,005h,033h,021h,02fh,0ffh	; 533d
; 0, METER CERVE: NOUN2 78; AT 5; LET 33,47
	defb 045h,04eh,000h,005h,033h,021h,02fh,0ffh	; 5345
; 0, ECHAR POLVO: AT 5; LET 33,47
	defb 000h,005h,033h,021h,02fh,0ffh	; 534d
; 0, ECHAR CERVE: NOUN2 78; AT 5; LET 33,47
	defb 045h,04eh,000h,005h,033h,021h,02fh,0ffh	; 5353
; 0, ENVEN _: AT 5; CARRIED 11; DESTROY 11; SET 78; MESSAGE 105; ANYKEY; DESC
	defb 000h,005h,008h,00bh,02bh,00bh,02fh,04eh,026h,069h,018h,013h,0ffh	; 535b
; 0, ENVEN _: CARRIED 11; LET 51,11; AUTOD; DESTROY 11; DONE
	defb 008h,00bh,033h,033h,00bh,020h,02bh,00bh,016h,0ffh	; 5368
; 0, METER _: SAME 34,44; NOTDONE
	defb 04ch,022h,02ch,067h,0ffh	; 5372
; 0, METER ANTOR: NOUN2 51; CARRIED 2; CARRIED 0; AUTOP 2; MESSAGE 168; DESTROY 2; DOALL 2; PUTO 255; DONE
	defb 045h,033h,008h,002h,008h,000h,068h,002h,026h,0a8h,02bh,002h,055h,002h,066h,0ffh	; 5377
	defb 016h,0ffh	; 5387
; 0, METER TODAS: CARRIED 2; DOALL 254
	defb 008h,002h,055h,0feh,0ffh	; 5389
; 0, METER ANTOR: NOUN2 51; CARRIED 0; NOTDONE
	defb 045h,033h,008h,000h,067h,0ffh	; 538e
; 0, METER _: NOUN2 51; CARRIED 2; AUTOP 2; DONE
	defb 045h,033h,008h,002h,068h,002h,016h,0ffh	; 5394
; 0, METER _: NOUN2 95; NOTZERO 108; MESSAGE 12; DONE
	defb 045h,05fh,00ch,06ch,026h,00ch,016h,0ffh	; 539c
; 0, METER _: NOUN2 95; CARRIED 13; AUTOP 13; DONE
	defb 045h,05fh,008h,00dh,068h,00dh,016h,0ffh	; 53a4
; 0, SACAR TODAS: NOUN2 51; CARRIED 2; DOALL 2
	defb 045h,033h,008h,002h,055h,002h,0ffh	; 53ac
; 0, SACAR _: NOUN2 51; CARRIED 2; AUTOT 2; DONE
	defb 045h,033h,008h,002h,069h,002h,016h,0ffh	; 53b3
; 0, SACAR _: NOUN2 95; NOTZERO 108; MESSAGE 12; DONE
	defb 045h,05fh,00ch,06ch,026h,00ch,016h,0ffh	; 53bb
; 0, SACAR TODAS: NOUN2 95; CARRIED 13; DOALL 13
	defb 045h,05fh,008h,00dh,055h,00dh,0ffh	; 53c3
; 0, SACAR _: NOUN2 95; CARRIED 13; AUTOT 13; DONE
	defb 045h,05fh,008h,00dh,069h,00dh,016h,0ffh	; 53ca
; 0, SACAR _: NOUN2 95; CARRIED 13; MESSAGE 180; DONE
	defb 045h,05fh,008h,00dh,026h,0b4h,016h,0ffh	; 53d2
; 0, SACAR _: MESSAGE 119; DONE
	defb 026h,077h,016h,0ffh	; 53da
; 0, ECHAR TODAS: DOALL 254
	defb 055h,0feh,0ffh	; 53de
; 0, ECHAR _: AUTOW; DONE
	defb 021h,016h,0ffh	; 53e1
; 0, ACABA _: QUIT; TURNS; END
	defb 014h,01bh,015h,0ffh	; 53e4
; 0, ACABA _: DESC
	defb 013h,0ffh	; 53e8
; 0, GRABA RAM: RAMSAVE; SYSMESS 15; ANYKEY; DESC
	defb 03eh,036h,00fh,018h,013h,0ffh	; 53ea
; 0, GRABA _: SAVE; DESC
	defb 019h,013h,0ffh	; 53f0
; 0, CARGA _: NOTEQ 34,76; LOAD
	defb 04fh,022h,04ch,01ah,0ffh	; 53f3
; 0, CARGA RAM: RAMLOAD 248
	defb 03fh,0f8h,0ffh	; 53f8
; 0, CARGA RAM: NOTDONE
	defb 067h,0ffh	; 53fb
; 0, CARGA _: DESC
	defb 013h,0ffh	; 53fd
; 0, GRABA _: DESC
	defb 013h,0ffh	; 53ff
; 0, ESCUC _: MESSAGE 240; DONE
	defb 026h,0f0h,016h,0ffh	; 5401
; 0, EX _: CLEAR 101
	defb 030h,065h,0ffh	; 5405
; 0, CONTA DENAR: LET 33,20; SET 101
	defb 033h,021h,014h,02fh,065h,0ffh	; 5408
; 0, DESC _: PREP 253; LET 33,20
	defb 044h,0fdh,033h,021h,014h,0ffh	; 540e
; 0, DESC _: LT 34,255; LET 33,20
	defb 00fh,022h,0ffh,033h,021h,014h,0ffh	; 5414
; 0, EX _: NOTZERO 0; ABSENT 0; SYSMESS 0; DONE
	defb 00ch,000h,005h,000h,036h,000h,016h,0ffh	; 541b
; 0, EX _: CLEAR 79; EQ 34,61; SET 79; SET 77; DOALL 254; ZERO 77; ANYKEY
	defb 030h,04fh,00dh,022h,03dh,02fh,04fh,02fh,04dh,055h,0feh,00bh,04dh,018h,0ffh	; 5423
; 0, EX _: CLS; NOTZERO 79; WHATO; MESSAGE 109
	defb 01dh,00ch,04fh,064h,026h,06dh,0ffh	; 5432
; 0, EX _: CLEAR 77; PROCESS 3
	defb 030h,04dh,04bh,003h,0ffh	; 5439
; 0, EX _: DONE
	defb 016h,0ffh	; 543e
; 0, DESC _: DESC
	defb 013h,0ffh	; 5440
; 0, DAME FIDEO: NOUN2 67; MES 48; PROCESS 12; DONE
	defb 045h,043h,04dh,030h,04bh,00ch,016h,0ffh	; 5442
; 0, DAME DENAR: NOUN2 66; MES 48; PROCESS 12; DONE
	defb 045h,042h,04dh,030h,04bh,00ch,016h,0ffh	; 544a
; 0, DAME FIDEO: PROCESS 7; DONE
	defb 04bh,007h,016h,0ffh	; 5452
; 0, _ _: CLEAR 122; EQ 33,255; SET 122; LET 33,29
	defb 030h,07ah,00dh,021h,0ffh,02fh,07ah,033h,021h,01dh,0ffh	; 5456
; 0, AVE _: ATLT 5; EQ 34,255; LET 34,53
	defb 003h,005h,00dh,022h,0ffh,033h,022h,035h,0ffh	; 5461
; 0, AVE CARCE: PROCESS 4; DONE
	defb 04bh,004h,016h,0ffh	; 546a
; 0, AVE FIDEO: PROCESS 7; DONE
	defb 04bh,007h,016h,0ffh	; 546e
; 0, AVE TAURU: PROCESS 6; DONE
	defb 04bh,006h,016h,0ffh	; 5472
; 0, AVE CUáLE: MESSAGE 55; DONE
	defb 026h,037h,016h,0ffh	; 5476
; 0, AVE ANCIA: PROCESS 28; DONE
	defb 04bh,01ch,016h,0ffh	; 547a
; 0, AVE ADIX: PROCESS 29; DONE
	defb 04bh,01dh,016h,0ffh	; 547e
; 0, AVE MANOL: AT 28; MESSAGE 113; DONE
	defb 000h,01ch,026h,071h,016h,0ffh	; 5482
; 0, AVE ESCLA: AT 20; LET 34,60
	defb 000h,014h,033h,022h,03ch,0ffh	; 5488
; 0, AVE ESCLA: AT 20; NOTZERO 69; MESSAGE 156; DONE
	defb 000h,014h,00ch,045h,026h,09ch,016h,0ffh	; 548e
; 0, AVE ESCLA: AT 20; ZERO 69; MES 58; MESSAGE 59; DONE
	defb 000h,014h,00bh,045h,04dh,03ah,026h,03bh,016h,0ffh	; 5496
; 0, AVE _: NOTZERO 122; SET 33
	defb 00ch,07ah,02fh,021h,0ffh	; 54a0
; 0, AVE _: AT 5; ZERO 5; MESSAGE 120; DONE
	defb 000h,005h,00bh,005h,026h,078h,016h,0ffh	; 54a5
; 0, AVE _: AT 20; ZERO 69; MES 58; MESSAGE 59; DONE
	defb 000h,014h,00bh,045h,04dh,03ah,026h,03bh,016h,0ffh	; 54ad
; 0, AVE _: AT 22; PROCESS 7; DONE
	defb 000h,016h,04bh,007h,016h,0ffh	; 54b7
; 0, AVE _: AT 30; ZERO 110; PROCESS 28; DONE
	defb 000h,01eh,00bh,06eh,04bh,01ch,016h,0ffh	; 54bd
; 0, AVE _: AT 18; MESSAGE 55; DONE
	defb 000h,012h,026h,037h,016h,0ffh	; 54c5
; 0, AVE _: AT 10; ZERO 73; PROCESS 9; DONE
	defb 000h,00ah,00bh,049h,04bh,009h,016h,0ffh	; 54cb
; 0, AVE _: AT 40; ZERO 115; MES 211; MESSAGE 212; DONE
	defb 000h,028h,00bh,073h,04dh,0d3h,026h,0d4h,016h,0ffh	; 54d3
; 0, AVE _: SAME 38,67; PROCESS 7; DONE
	defb 04ch,026h,043h,04bh,007h,016h,0ffh	; 54dd
; 0, AVE _: AT 16; PROCESS 6; DONE
	defb 000h,010h,04bh,006h,016h,0ffh	; 54e4
; 0, AVE _: NOTZERO 66; PROCESS 6; DONE
	defb 00ch,042h,04bh,006h,016h,0ffh	; 54ea
; 0, AVE _: MESSAGE 20; DONE
	defb 026h,014h,016h,0ffh	; 54f0
; 0, ENTRA ARENA: AT 4; COPYFF 44,34
	defb 000h,004h,03bh,02ch,022h,0ffh	; 54f4
; 0, ENTRA PUERT: AT 4; COPYFF 44,34
	defb 000h,004h,03bh,02ch,022h,0ffh	; 54fa
; 0, ENTRA _: AT 4; COPYFF 34,33
	defb 000h,004h,03bh,022h,021h,0ffh	; 5500
; 0, ENTRA _: AT 40; PROCESS 37; DONE
	defb 000h,028h,04bh,025h,016h,0ffh	; 5506
; 0, ARRIB _: AT 40; PROCESS 37; DONE
	defb 000h,028h,04bh,025h,016h,0ffh	; 550c
; 0, S _: AT 3; LET 33,8
	defb 000h,003h,033h,021h,008h,0ffh	; 5512
; 0, DEREC _: AT 15; LET 33,8
	defb 000h,00fh,033h,021h,008h,0ffh	; 5518
; 0, IZQUI _: AT 14; LET 33,8
	defb 000h,00eh,033h,021h,008h,0ffh	; 551e
; 0, SALGO _: AT 29; LET 33,6
	defb 000h,01dh,033h,021h,006h,0ffh	; 5524
; 0, ARRIB _: AT 37; LET 33,7
	defb 000h,025h,033h,021h,007h,0ffh	; 552a
; 0, ADELA _: AT 4; ZERO 60; MESSAGE 12; DONE
	defb 000h,004h,00bh,03ch,026h,00ch,016h,0ffh	; 5530
; 0, ADELA _: AT 6; CLEAR 0; GOTO 5; DESC
	defb 000h,006h,030h,000h,025h,005h,013h,0ffh	; 5538
; 0, ADELA _: AT 9; SET 0; GOTO 6; DESC
	defb 000h,009h,02fh,000h,025h,006h,013h,0ffh	; 5540
; 0, S _: AT 5; ZERO 5; PROCESS 13
	defb 000h,005h,00bh,005h,04bh,00dh,0ffh	; 5548
; 0, S _: AT 5; SET 0; GOTO 6; DESC
	defb 000h,005h,02fh,000h,025h,006h,013h,0ffh	; 554f
; 0, S _: AT 8; CLEAR 0; GOTO 9; DESC
	defb 000h,008h,030h,000h,025h,009h,013h,0ffh	; 5557
; 0, S _: AT 20; ZERO 69; MES 58; MESSAGE 59; DONE
	defb 000h,014h,00bh,045h,04dh,03ah,026h,03bh,016h,0ffh	; 555f
; 0, DEREC _: AT 4; ZERO 62; MESSAGE 12; DONE
	defb 000h,004h,00bh,03eh,026h,00ch,016h,0ffh	; 5569
; 0, IZQUI _: AT 4; ZERO 61; MESSAGE 12; DONE
	defb 000h,004h,00bh,03dh,026h,00ch,016h,0ffh	; 5571
; 0, SALGO _: AT 3; ZERO 60; MESSAGE 12; DONE
	defb 000h,003h,00bh,03ch,026h,00ch,016h,0ffh	; 5579
; 0, SALGO _: AT 14; ZERO 62; MESSAGE 12; DONE
	defb 000h,00eh,00bh,03eh,026h,00ch,016h,0ffh	; 5581
; 0, SALGO _: AT 15; ZERO 61; MESSAGE 12; DONE
	defb 000h,00fh,00bh,03dh,026h,00ch,016h,0ffh	; 5589
; 0, ABAJO _: AT 29; LT 90,4; MESSAGE 127; PROCESS 14
	defb 000h,01dh,00fh,05ah,004h,026h,07fh,04bh,00eh,0ffh	; 5591
; 0, ABAJO _: AT 33; SET 0; GOTO 34; DESC
	defb 000h,021h,02fh,000h,025h,022h,013h,0ffh	; 559b
; 0, ARRIB _: AT 34; CLEAR 0; GOTO 33; DESC
	defb 000h,022h,030h,000h,025h,021h,013h,0ffh	; 55a3
; 0, ENTRA _: AT 10; ZERO 73; MES 79; MESSAGE 80; DONE
	defb 000h,00ah,00bh,049h,04dh,04fh,026h,050h,016h,0ffh	; 55ab
; 0, ENTRA _: AT 37; ZERO 111; MESSAGE 191; PROCESS 14
	defb 000h,025h,00bh,06fh,026h,0bfh,04bh,00eh,0ffh	; 55b5
; 0, ENTRA _: AT 39; ZERO 113; MESSAGE 194; DONE
	defb 000h,027h,00bh,071h,026h,0c2h,016h,0ffh	; 55be
; 0, ARRIB _: AT 28; SAME 67,38; SET 64; MESSAGE 114; ANYKEY; GOTO 29; DESC
	defb 000h,01ch,04ch,043h,026h,02fh,040h,026h,072h,018h,025h,01dh,013h,0ffh	; 55c6
; 0, ARRIB _: AT 28; MESSAGE 113; DONE
	defb 000h,01ch,026h,071h,016h,0ffh	; 55d4
; 0, SOLTA RATóN: PRESENT 13; NOTZERO 108; ISAT 16,13; CLEAR 108; MESSAGE 13; DONE
	defb 004h,00dh,00ch,06ch,037h,010h,00dh,030h,06ch,026h,00dh,016h,0ffh	; 55da
; 0, ABRE _: SET 63
	defb 02fh,03fh,0ffh	; 55e7
; 0, CERRA _: CLEAR 63; LET 33,30
	defb 030h,03fh,033h,021h,01eh,0ffh	; 55ea
; 0, ABRE JAULA: PRESENT 13; NOTSAME 108,63; MESSAGE 1; DONE
	defb 004h,00dh,050h,06ch,03fh,026h,001h,016h,0ffh	; 55f0
; 0, ABRE JAULA: PRESENT 13; NOTZERO 63; CLEAR 108; MESSAGE 13; DONE
	defb 004h,00dh,00ch,03fh,030h,06ch,026h,00dh,016h,0ffh	; 55f9
; 0, ABRE JAULA: PRESENT 13; SET 108; MESSAGE 12; DONE
	defb 004h,00dh,02fh,06ch,026h,00ch,016h,0ffh	; 5603
; 0, ABRE TODAS: NOUN2 80; AT 4; COPYFF 34,44; LET 34,54
	defb 045h,050h,000h,004h,03bh,022h,02ch,033h,022h,036h,0ffh	; 560b
; 0, ABRE TODAS: NOUN2 54; AT 4; COPYFF 34,44; LET 34,54
	defb 045h,036h,000h,004h,03bh,022h,02ch,033h,022h,036h,0ffh	; 5616
; 0, ABRE _: LT 34,5; COPYFF 34,44; LET 34,54
	defb 00fh,022h,005h,03bh,022h,02ch,033h,022h,036h,0ffh	; 5621
; 0, ABRE _: EQ 34,255; LET 34,54
	defb 00dh,022h,0ffh,033h,022h,036h,0ffh	; 562b
; 0, ABRE ARENA: LET 34,54
	defb 033h,022h,036h,0ffh	; 5632
; 0, ABRE CINTU: COPYFF 34,44; LET 34,54
	defb 03bh,022h,02ch,033h,022h,036h,0ffh	; 5636
; 0, ABRE PUERT: AT 3; SAME 63,60; MESSAGE 1; DONE
	defb 000h,003h,04ch,03fh,03ch,026h,001h,016h,0ffh	; 563d
; 0, ABRE PUERT: NOUN2 57; AT 3; MESSAGE 64; DONE
	defb 045h,039h,000h,003h,026h,040h,016h,0ffh	; 5646
; 0, ABRE PUERT: AT 14; SAME 63,62; MESSAGE 1; DONE
	defb 000h,00eh,04ch,03fh,03eh,026h,001h,016h,0ffh	; 564e
; 0, ABRE PUERT: AT 15; SAME 63,61; MESSAGE 1; DONE
	defb 000h,00fh,04ch,03fh,03dh,026h,001h,016h,0ffh	; 5657
; 0, ABRE PUERT: NOUN2 1; AT 4; SAME 63,60; MESSAGE 1; DONE
	defb 045h,001h,000h,004h,04ch,03fh,03ch,026h,001h,016h,0ffh	; 5660
; 0, ABRE PUERT: NOUN2 3; AT 4; SAME 63,62; MESSAGE 1; DONE
	defb 045h,003h,000h,004h,04ch,03fh,03eh,026h,001h,016h,0ffh	; 566b
; 0, ABRE PUERT: NOUN2 4; AT 4; SAME 63,61; MESSAGE 1; DONE
	defb 045h,004h,000h,004h,04ch,03fh,03dh,026h,001h,016h,0ffh	; 5676
; 0, ABRE PUERT: AT 3; NOTZERO 75; MES 4; MESSAGE 68; DONE
	defb 000h,003h,00ch,04bh,04dh,004h,026h,044h,016h,0ffh	; 5681
; 0, ABRE PUERT: AT 3; CARRIED 3; COPYFF 63,60
	defb 000h,003h,008h,003h,03bh,03fh,03ch,0ffh	; 568b
; 0, ABRE PUERT: AT 15; CARRIED 3; COPYFF 63,61
	defb 000h,00fh,008h,003h,03bh,03fh,03dh,0ffh	; 5693
; 0, ABRE PUERT: AT 14; CARRIED 3; COPYFF 63,62
	defb 000h,00eh,008h,003h,03bh,03fh,03eh,0ffh	; 569b
; 0, ABRE PUERT: AT 4; CARRIED 3; NOUN2 1; COPYFF 63,60
	defb 000h,004h,008h,003h,045h,001h,03bh,03fh,03ch,0ffh	; 56a3
; 0, ABRE PUERT: AT 4; CARRIED 3; NOUN2 3; COPYFF 63,62
	defb 000h,004h,008h,003h,045h,003h,03bh,03fh,03eh,0ffh	; 56ad
; 0, ABRE PUERT: AT 4; CARRIED 3; NOUN2 4; COPYFF 63,61
	defb 000h,004h,008h,003h,045h,004h,03bh,03fh,03dh,0ffh	; 56b7
; 0, ABRE PUERT: AT 4; CARRIED 3; NOUN2 61; COPYFF 63,60; COPYFF 63,61; COPYFF 63,62; OK
	defb 000h,004h,008h,003h,045h,03dh,03bh,03fh,03ch,03bh,03fh,03dh,03bh,03fh,03eh,017h	; 56c1
	defb 0ffh	; 56d1
; 0, ABRE PUERT: AT 4; EQ 44,255; MESSAGE 239; DONE
	defb 000h,004h,00dh,02ch,0ffh,026h,0efh,016h,0ffh	; 56d2
; 0, ABRE PUERT: NOTAT 3; NOTAT 4; NOTAT 14; NOTAT 15; NOTDONE
	defb 001h,003h,001h,004h,001h,00eh,001h,00fh,067h,0ffh	; 56db
; 0, ABRE PUERT: NOTCARR 3; NOTDONE
	defb 009h,003h,067h,0ffh	; 56e5
; 0, ABRE PUERT: NOTZERO 63; MESSAGE 13; DONE
	defb 00ch,03fh,026h,00dh,016h,0ffh	; 56e9
; 0, ABRE PUERT: MESSAGE 12; DONE
	defb 026h,00ch,016h,0ffh	; 56ef
; 0, ARROJ TALIS: AT 3; CARRIED 4; ZERO 76; PLACE 4,252; SET 75; MESSAGE 15; DONE
	defb 000h,003h,008h,004h,00bh,04ch,02eh,004h,0fch,02fh,04bh,026h,00fh,016h,0ffh	; 56f3
; 0, ATACA CARCE: AT 3; NOTZERO 76; MESSAGE 30; DONE
	defb 000h,003h,00ch,04ch,026h,01eh,016h,0ffh	; 5702
; 0, ATACA CARCE: NOUN2 59; LET 33,33; LET 34,59
	defb 045h,03bh,033h,021h,021h,033h,022h,03bh,0ffh	; 570a
; 0, ATACA ADOQU: NOUN2 53; LET 33,33
	defb 045h,035h,033h,021h,021h,0ffh	; 5713
; 0, ATACA _: AT 3; NOTZERO 76; MESSAGE 66; DONE
	defb 000h,003h,00ch,04ch,026h,042h,016h,0ffh	; 5719
; 0, ATACA _: AT 3; ZERO 75; ZERO 76; MESSAGE 66; MESSAGE 29; SET 75; DONE
	defb 000h,003h,00bh,04bh,00bh,04ch,026h,042h,026h,01dh,02fh,04bh,016h,0ffh	; 5721
; 0, ATACA _: AT 3; MESSAGE 66; MES 4; MESSAGE 6; DONE
	defb 000h,003h,026h,042h,04dh,004h,026h,006h,016h,0ffh	; 572f
; 0, ARROJ ADOQU: AT 3; NOTZERO 75; CARRIED 5; ISAT 4,252; CLEAR 64; PLACE 5,4; SET 76; CLEAR 75; MESSAGE 18; PLACE 3,4; MESSAGE 19; PLACE 4,4; MESSAGE 28;
; DONE
	defb 000h,003h,00ch,04bh,008h,005h,037h,004h,0fch,030h,040h,02eh,005h,004h,02fh,04ch	; 5739
	defb 030h,04bh,026h,012h,02eh,003h,004h,026h,013h,02eh,004h,004h,026h,01ch,016h,0ffh	; 5749
; 0, ARROJ ADOQU: AT 3; NOTZERO 75; CARRIED 5; CLEAR 64; PLACE 5,4; SET 76; CLEAR 75; MESSAGE 18; PLACE 3,4; MESSAGE 19; DONE
	defb 000h,003h,00ch,04bh,008h,005h,030h,040h,02eh,005h,004h,02fh,04ch,030h,04bh,026h	; 5759
	defb 012h,02eh,003h,004h,026h,013h,016h,0ffh	; 5769
; 0, ARROJ _: WHATO; EQ 54,254; PUTO 255; MESSAGE 27; DONE
	defb 064h,00dh,036h,0feh,066h,0ffh,026h,01bh,016h,0ffh	; 5771
; 0, ARROJ _: NOTDONE
	defb 067h,0ffh	; 577b
; 0, INSUL _: AT 3; ZERO 76; MESSAGE 29; MES 4; MESSAGE 21; SET 75; DONE
	defb 000h,003h,00bh,04ch,026h,01dh,04dh,004h,026h,015h,02fh,04bh,016h,0ffh	; 577d
; 0, INSUL _: AT 3; MESSAGE 30; DONE
	defb 000h,003h,026h,01eh,016h,0ffh	; 578b
; 0, INSUL _: SAME 67,38; MESSAGE 21; DONE
	defb 04ch,043h,026h,026h,015h,016h,0ffh	; 5791
; 0, INSUL _: NOTZERO 66; MESSAGE 21; DONE
	defb 00ch,042h,026h,015h,016h,0ffh	; 5798
; 0, INSUL _: MESSAGE 17; DONE
	defb 026h,011h,016h,0ffh	; 579e
; 0, GRITA _: NOTZERO 75; MES 4; MESSAGE 5; DONE
	defb 00ch,04bh,04dh,004h,026h,005h,016h,0ffh	; 57a2
; 0, GRITA _: AT 3; ZERO 75; ZERO 76; MESSAGE 29; SET 75; DONE
	defb 000h,003h,00bh,04bh,00bh,04ch,026h,01dh,02fh,04bh,016h,0ffh	; 57aa
; 0, GRITA CARCE: MESSAGE 30; DONE
	defb 026h,01eh,016h,0ffh	; 57b6
; 0, GRITA _: MESSAGE 199; DONE
	defb 026h,0c7h,016h,0ffh	; 57ba
; 0, ENFER _: AT 3; ZERO 76; MESSAGE 14; SET 75; DONE
	defb 000h,003h,00bh,04ch,026h,00eh,02fh,04bh,016h,0ffh	; 57be
; 0, ESCON ADOQU: AT 3; CARRIED 5; ZERO 64; SET 64; MESSAGE 101; DONE
	defb 000h,003h,008h,005h,00bh,040h,02fh,040h,026h,065h,016h,0ffh	; 57c8
; 0, ESCON ADOQU: AT 3; CARRIED 5; NOTZERO 64; MESSAGE 200; DONE
	defb 000h,003h,008h,005h,00ch,040h,026h,0c8h,016h,0ffh	; 57d4
; 0, ESCON ADOQU: AT 3; PRESENT 5; MESSAGE 201; DONE
	defb 000h,003h,004h,005h,026h,0c9h,016h,0ffh	; 57de
; 0, ATACA _: AT 3; NOTZERO 75; MES 4; MESSAGE 68; MESSAGE 52; PROCESS 14
	defb 000h,003h,00ch,04bh,04dh,004h,026h,044h,026h,034h,04bh,00eh,0ffh	; 57e6
; 0, ATACA _: AT 5; PROCESS 13
	defb 000h,005h,04bh,00dh,0ffh	; 57f3
; 0, ATACA _: AT 20; ZERO 69; MES 58; MESSAGE 60; PROCESS 14
	defb 000h,014h,00bh,045h,04dh,03ah,026h,03ch,04bh,00eh,0ffh	; 57f8
; 0, ATACA _: AT 42; MESSAGE 224; PROCESS 14
	defb 000h,02ah,026h,0e0h,04bh,00eh,0ffh	; 5803
; 0, DORMI _: MESSAGE 77; DONE
	defb 026h,04dh,016h,0ffh	; 580a
; 0, AYUDA _: PROCESS 10; DONE
	defb 04bh,00ah,016h,0ffh	; 580e
; 0, COMER QUESO: PRESENT 14; DESTROY 14; MESSAGE 228; DONE
	defb 004h,00eh,02bh,00eh,026h,0e4h,016h,0ffh	; 5812
; 0, _ CABRó: AT 10; NOUN2 81; ZERO 73; MESSAGE 143; DONE
	defb 000h,00ah,045h,051h,00bh,049h,026h,08fh,016h,0ffh	; 581a
; 0, _ CABRó: MESSAGE 63; DONE
	defb 026h,03fh,016h,0ffh	; 5824
; 0, ESCAP _: MESSAGE 158; DONE
	defb 026h,09eh,016h,0ffh	; 5828
; 0, SALID _: PROCESS 23; DONE
	defb 04bh,017h,016h,0ffh	; 582c
; 0, AD _: MESSAGE 184; DONE
	defb 026h,0b8h,016h,0ffh	; 5830
; 0, _ _: GT 33,8; NOTDONE
	defb 00eh,021h,008h,067h,0ffh	; 5834
; 0, _ _: MOVE 38; DESC
	defb 06ah,026h,013h,0ffh	; 5839
; 0, _ _: SYSMESS 7; LT 33,5; SYSMESS 3
	defb 036h,007h,00fh,021h,005h,036h,003h,0ffh	; 583d
; 0, _ _: COPYFF 33,200; PLUS 200,146; MES @200; SYSMESS 4; NEWTEXT; PROCESS 23
	defb 03bh,021h,0c8h,031h,0c8h,092h,0cdh,0c8h,036h,004h,05ch,04bh,017h,0ffh	; 5845

; ----- proceso 0: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_0:
; _ _
	defb 0ffh,0ffh,0f2h,050h	; 5853
; _ _
	defb 0ffh,0ffh,0fch,050h	; 5857
; _ HABLO
	defb 0ffh,034h,0feh,050h	; 585b
; IR APPIA
	defb 034h,05ch,005h,051h	; 585f
; IR APPIA
	defb 034h,05ch,00dh,051h	; 5863
; IR CIRCO
	defb 034h,05dh,013h,051h	; 5867
; IR CIRCO
	defb 034h,05dh,01bh,051h	; 586b
; IR PANTE
	defb 034h,05eh,021h,051h	; 586f
; IR PANTE
	defb 034h,05eh,029h,051h	; 5873
; IR APPIA
	defb 034h,05ch,02fh,051h	; 5877
; IR CIRCO
	defb 034h,05dh,033h,051h	; 587b
; IR PANTE
	defb 034h,05eh,037h,051h	; 587f
; IR _
	defb 034h,0ffh,03bh,051h	; 5883
; IR _
	defb 034h,0ffh,042h,051h	; 5887
; I _
	defb 011h,0ffh,046h,051h	; 588b
; I _
	defb 011h,0ffh,052h,051h	; 588f
; I _
	defb 011h,0ffh,05ah,051h	; 5893
; I _
	defb 011h,0ffh,061h,051h	; 5897
; I _
	defb 011h,0ffh,069h,051h	; 589b
; DEJAR TODAS
	defb 010h,03dh,06fh,051h	; 589f
; DEJAR ADOQU
	defb 010h,03bh,072h,051h	; 58a3
; DEJAR _
	defb 010h,0ffh,075h,051h	; 58a7
; RASCA _
	defb 024h,0ffh,078h,051h	; 58ab
; ALCAN TODAS
	defb 00fh,03dh,084h,051h	; 58af
; QUITA CINTU
	defb 016h,039h,087h,051h	; 58b3
; QUITA ANILL
	defb 016h,04fh,090h,051h	; 58b7
; ALCAN CINTU
	defb 00fh,039h,099h,051h	; 58bb
; ALCAN RATóN
	defb 00fh,060h,0a6h,051h	; 58bf
; ALCAN ANILL
	defb 00fh,04fh,0ach,051h	; 58c3
; ALCAN CERVE
	defb 00fh,04dh,0b9h,051h	; 58c7
; ALCAN CINTU
	defb 00fh,039h,0beh,051h	; 58cb
; ALCAN PARED
	defb 00fh,046h,0c7h,051h	; 58cf
; SACAR ADOQU
	defb 018h,03bh,0cdh,051h	; 58d3
; ALCAN ADOQU
	defb 00fh,03bh,0d3h,051h	; 58d7
; ALCAN ADOQU
	defb 00fh,03bh,0d6h,051h	; 58db
; ALCAN ADOQU
	defb 00fh,03bh,0e6h,051h	; 58df
; ACERC _
	defb 038h,0ffh,0edh,051h	; 58e3
; ALCAN _
	defb 00fh,0ffh,0f5h,051h	; 58e7
; ALCAN _
	defb 00fh,0ffh,009h,052h	; 58eb
; QUITA ROPA
	defb 016h,044h,015h,052h	; 58ef
; QUITA ROPA
	defb 016h,044h,01eh,052h	; 58f3
; ALCAN ROPA
	defb 00fh,044h,024h,052h	; 58f7
; ALCAN ROPA
	defb 00fh,044h,031h,052h	; 58fb
; ALCAN ROPA
	defb 00fh,044h,03dh,052h	; 58ff
; ALCAN CADAV
	defb 00fh,03ah,043h,052h	; 5903
; ALCAN CADAV
	defb 00fh,03ah,049h,052h	; 5907
; ALCAN _
	defb 00fh,0ffh,04fh,052h	; 590b
; BESAR CADAV
	defb 031h,03ah,052h,052h	; 590f
; LEVAN CADAV
	defb 03dh,03ah,058h,052h	; 5913
; LEVAN CADAV
	defb 03dh,03ah,05eh,052h	; 5917
; _ BESO
	defb 0ffh,065h,064h,052h	; 591b
; BESAR _
	defb 031h,0ffh,068h,052h	; 591f
; DAR ROSA
	defb 030h,052h,070h,052h	; 5923
; DAR _
	defb 030h,0ffh,07fh,052h	; 5927
; DAR ANTIP
	defb 030h,053h,08fh,052h	; 592b
; PAGAR _
	defb 039h,0ffh,09eh,052h	; 592f
; DAR _
	defb 030h,0ffh,0a8h,052h	; 5933
; DAR _
	defb 030h,0ffh,0b0h,052h	; 5937
; DAR _
	defb 030h,0ffh,0c4h,052h	; 593b
; DAR DENAR
	defb 030h,043h,0cah,052h	; 593f
; DAR _
	defb 030h,0ffh,0dah,052h	; 5943
; BEBER ANTIP
	defb 03bh,053h,0dch,052h	; 5947
; COMPR ESCLA
	defb 022h,040h,0e5h,052h	; 594b
; COMPR TAURU
	defb 022h,041h,0e9h,052h	; 594f
; COMPR TAURU
	defb 022h,041h,0fch,052h	; 5953
; ENCEN ANTOR
	defb 026h,032h,007h,053h	; 5957
; ENCEN ANTOR
	defb 026h,032h,00dh,053h	; 595b
; ENCEN ANTOR
	defb 026h,032h,018h,053h	; 595f
; APAGA ANTOR
	defb 027h,032h,01eh,053h	; 5963
; APAGA ANTOR
	defb 027h,032h,024h,053h	; 5967
; APAGA ANTOR
	defb 027h,032h,02dh,053h	; 596b
; QUITA TODAS
	defb 016h,03dh,031h,053h	; 596f
; QUITA ROPA
	defb 016h,044h,034h,053h	; 5973
; QUITA _
	defb 016h,0ffh,03ah,053h	; 5977
; METER POLVO
	defb 017h,04eh,03dh,053h	; 597b
; METER CERVE
	defb 017h,04dh,045h,053h	; 597f
; ECHAR POLVO
	defb 015h,04eh,04dh,053h	; 5983
; ECHAR CERVE
	defb 015h,04dh,053h,053h	; 5987
; ENVEN _
	defb 02fh,0ffh,05bh,053h	; 598b
; ENVEN _
	defb 02fh,0ffh,068h,053h	; 598f
; METER _
	defb 017h,0ffh,072h,053h	; 5993
; METER ANTOR
	defb 017h,032h,077h,053h	; 5997
; METER TODAS
	defb 017h,03dh,089h,053h	; 599b
; METER ANTOR
	defb 017h,032h,08eh,053h	; 599f
; METER _
	defb 017h,0ffh,094h,053h	; 59a3
; METER _
	defb 017h,0ffh,09ch,053h	; 59a7
; METER _
	defb 017h,0ffh,0a4h,053h	; 59ab
; SACAR TODAS
	defb 018h,03dh,0ach,053h	; 59af
; SACAR _
	defb 018h,0ffh,0b3h,053h	; 59b3
; SACAR _
	defb 018h,0ffh,0bbh,053h	; 59b7
; SACAR TODAS
	defb 018h,03dh,0c3h,053h	; 59bb
; SACAR _
	defb 018h,0ffh,0cah,053h	; 59bf
; SACAR _
	defb 018h,0ffh,0d2h,053h	; 59c3
; SACAR _
	defb 018h,0ffh,0dah,053h	; 59c7
; ECHAR TODAS
	defb 015h,03dh,0deh,053h	; 59cb
; ECHAR _
	defb 015h,0ffh,0e1h,053h	; 59cf
; ACABA _
	defb 013h,0ffh,0e4h,053h	; 59d3
; ACABA _
	defb 013h,0ffh,0e8h,053h	; 59d7
; GRABA RAM
	defb 019h,04ch,0eah,053h	; 59db
; GRABA _
	defb 019h,0ffh,0f0h,053h	; 59df
; CARGA _
	defb 01ah,0ffh,0f3h,053h	; 59e3
; CARGA RAM
	defb 01ah,04ch,0f8h,053h	; 59e7
; CARGA RAM
	defb 01ah,04ch,0fbh,053h	; 59eb
; CARGA _
	defb 01ah,0ffh,0fdh,053h	; 59ef
; GRABA _
	defb 019h,0ffh,0ffh,053h	; 59f3
; ESCUC _
	defb 03ch,0ffh,001h,054h	; 59f7
; EX _
	defb 014h,0ffh,005h,054h	; 59fb
; CONTA DENAR
	defb 040h,043h,008h,054h	; 59ff
; DESC _
	defb 012h,0ffh,00eh,054h	; 5a03
; DESC _
	defb 012h,0ffh,014h,054h	; 5a07
; EX _
	defb 014h,0ffh,01bh,054h	; 5a0b
; EX _
	defb 014h,0ffh,023h,054h	; 5a0f
; EX _
	defb 014h,0ffh,032h,054h	; 5a13
; EX _
	defb 014h,0ffh,039h,054h	; 5a17
; EX _
	defb 014h,0ffh,03eh,054h	; 5a1b
; DESC _
	defb 012h,0ffh,040h,054h	; 5a1f
; DAME FIDEO
	defb 02bh,042h,042h,054h	; 5a23
; DAME DENAR
	defb 02bh,043h,04ah,054h	; 5a27
; DAME FIDEO
	defb 02bh,042h,052h,054h	; 5a2b
; _ _
	defb 0ffh,0ffh,056h,054h	; 5a2f
; AVE _
	defb 01dh,0ffh,061h,054h	; 5a33
; AVE CARCE
	defb 01dh,035h,06ah,054h	; 5a37
; AVE FIDEO
	defb 01dh,042h,06eh,054h	; 5a3b
; AVE TAURU
	defb 01dh,041h,072h,054h	; 5a3f
; AVE CUáLE
	defb 01dh,045h,076h,054h	; 5a43
; AVE ANCIA
	defb 01dh,05ah,07ah,054h	; 5a47
; AVE ADIX
	defb 01dh,058h,07eh,054h	; 5a4b
; AVE MANOL
	defb 01dh,068h,082h,054h	; 5a4f
; AVE ESCLA
	defb 01dh,040h,088h,054h	; 5a53
; AVE ESCLA
	defb 01dh,040h,08eh,054h	; 5a57
; AVE ESCLA
	defb 01dh,040h,096h,054h	; 5a5b
; AVE _
	defb 01dh,0ffh,0a0h,054h	; 5a5f
; AVE _
	defb 01dh,0ffh,0a5h,054h	; 5a63
; AVE _
	defb 01dh,0ffh,0adh,054h	; 5a67
; AVE _
	defb 01dh,0ffh,0b7h,054h	; 5a6b
; AVE _
	defb 01dh,0ffh,0bdh,054h	; 5a6f
; AVE _
	defb 01dh,0ffh,0c5h,054h	; 5a73
; AVE _
	defb 01dh,0ffh,0cbh,054h	; 5a77
; AVE _
	defb 01dh,0ffh,0d3h,054h	; 5a7b
; AVE _
	defb 01dh,0ffh,0ddh,054h	; 5a7f
; AVE _
	defb 01dh,0ffh,0e4h,054h	; 5a83
; AVE _
	defb 01dh,0ffh,0eah,054h	; 5a87
; AVE _
	defb 01dh,0ffh,0f0h,054h	; 5a8b
; ENTRA ARENA
	defb 007h,050h,0f4h,054h	; 5a8f
; ENTRA PUERT
	defb 007h,036h,0fah,054h	; 5a93
; ENTRA _
	defb 007h,0ffh,000h,055h	; 5a97
; ENTRA _
	defb 007h,0ffh,006h,055h	; 5a9b
; ARRIB _
	defb 005h,0ffh,00ch,055h	; 5a9f
; S _
	defb 002h,0ffh,012h,055h	; 5aa3
; DEREC _
	defb 003h,0ffh,018h,055h	; 5aa7
; IZQUI _
	defb 004h,0ffh,01eh,055h	; 5aab
; SALGO _
	defb 008h,0ffh,024h,055h	; 5aaf
; ARRIB _
	defb 005h,0ffh,02ah,055h	; 5ab3
; ADELA _
	defb 001h,0ffh,030h,055h	; 5ab7
; ADELA _
	defb 001h,0ffh,038h,055h	; 5abb
; ADELA _
	defb 001h,0ffh,040h,055h	; 5abf
; S _
	defb 002h,0ffh,048h,055h	; 5ac3
; S _
	defb 002h,0ffh,04fh,055h	; 5ac7
; S _
	defb 002h,0ffh,057h,055h	; 5acb
; S _
	defb 002h,0ffh,05fh,055h	; 5acf
; DEREC _
	defb 003h,0ffh,069h,055h	; 5ad3
; IZQUI _
	defb 004h,0ffh,071h,055h	; 5ad7
; SALGO _
	defb 008h,0ffh,079h,055h	; 5adb
; SALGO _
	defb 008h,0ffh,081h,055h	; 5adf
; SALGO _
	defb 008h,0ffh,089h,055h	; 5ae3
; ABAJO _
	defb 006h,0ffh,091h,055h	; 5ae7
; ABAJO _
	defb 006h,0ffh,09bh,055h	; 5aeb
; ARRIB _
	defb 005h,0ffh,0a3h,055h	; 5aef
; ENTRA _
	defb 007h,0ffh,0abh,055h	; 5af3
; ENTRA _
	defb 007h,0ffh,0b5h,055h	; 5af7
; ENTRA _
	defb 007h,0ffh,0beh,055h	; 5afb
; ARRIB _
	defb 005h,0ffh,0c6h,055h	; 5aff
; ARRIB _
	defb 005h,0ffh,0d4h,055h	; 5b03
; SOLTA RATóN
	defb 03eh,060h,0dah,055h	; 5b07
; ABRE _
	defb 01eh,0ffh,0e7h,055h	; 5b0b
; CERRA _
	defb 01fh,0ffh,0eah,055h	; 5b0f
; ABRE JAULA
	defb 01eh,05fh,0f0h,055h	; 5b13
; ABRE JAULA
	defb 01eh,05fh,0f9h,055h	; 5b17
; ABRE JAULA
	defb 01eh,05fh,003h,056h	; 5b1b
; ABRE TODAS
	defb 01eh,03dh,00bh,056h	; 5b1f
; ABRE TODAS
	defb 01eh,03dh,016h,056h	; 5b23
; ABRE _
	defb 01eh,0ffh,021h,056h	; 5b27
; ABRE _
	defb 01eh,0ffh,02bh,056h	; 5b2b
; ABRE ARENA
	defb 01eh,050h,032h,056h	; 5b2f
; ABRE CINTU
	defb 01eh,039h,036h,056h	; 5b33
; ABRE PUERT
	defb 01eh,036h,03dh,056h	; 5b37
; ABRE PUERT
	defb 01eh,036h,046h,056h	; 5b3b
; ABRE PUERT
	defb 01eh,036h,04eh,056h	; 5b3f
; ABRE PUERT
	defb 01eh,036h,057h,056h	; 5b43
; ABRE PUERT
	defb 01eh,036h,060h,056h	; 5b47
; ABRE PUERT
	defb 01eh,036h,06bh,056h	; 5b4b
; ABRE PUERT
	defb 01eh,036h,076h,056h	; 5b4f
; ABRE PUERT
	defb 01eh,036h,081h,056h	; 5b53
; ABRE PUERT
	defb 01eh,036h,08bh,056h	; 5b57
; ABRE PUERT
	defb 01eh,036h,093h,056h	; 5b5b
; ABRE PUERT
	defb 01eh,036h,09bh,056h	; 5b5f
; ABRE PUERT
	defb 01eh,036h,0a3h,056h	; 5b63
; ABRE PUERT
	defb 01eh,036h,0adh,056h	; 5b67
; ABRE PUERT
	defb 01eh,036h,0b7h,056h	; 5b6b
; ABRE PUERT
	defb 01eh,036h,0c1h,056h	; 5b6f
; ABRE PUERT
	defb 01eh,036h,0d2h,056h	; 5b73
; ABRE PUERT
	defb 01eh,036h,0dbh,056h	; 5b77
; ABRE PUERT
	defb 01eh,036h,0e5h,056h	; 5b7b
; ABRE PUERT
	defb 01eh,036h,0e9h,056h	; 5b7f
; ABRE PUERT
	defb 01eh,036h,0efh,056h	; 5b83
; ARROJ TALIS
	defb 021h,038h,0f3h,056h	; 5b87
; ATACA CARCE
	defb 025h,035h,002h,057h	; 5b8b
; ATACA CARCE
	defb 025h,035h,00ah,057h	; 5b8f
; ATACA ADOQU
	defb 025h,03bh,013h,057h	; 5b93
; ATACA _
	defb 025h,0ffh,019h,057h	; 5b97
; ATACA _
	defb 025h,0ffh,021h,057h	; 5b9b
; ATACA _
	defb 025h,0ffh,02fh,057h	; 5b9f
; ARROJ ADOQU
	defb 021h,03bh,039h,057h	; 5ba3
; ARROJ ADOQU
	defb 021h,03bh,059h,057h	; 5ba7
; ARROJ _
	defb 021h,0ffh,071h,057h	; 5bab
; ARROJ _
	defb 021h,0ffh,07bh,057h	; 5baf
; INSUL _
	defb 02dh,0ffh,07dh,057h	; 5bb3
; INSUL _
	defb 02dh,0ffh,08bh,057h	; 5bb7
; INSUL _
	defb 02dh,0ffh,091h,057h	; 5bbb
; INSUL _
	defb 02dh,0ffh,098h,057h	; 5bbf
; INSUL _
	defb 02dh,0ffh,09eh,057h	; 5bc3
; GRITA _
	defb 020h,0ffh,0a2h,057h	; 5bc7
; GRITA _
	defb 020h,0ffh,0aah,057h	; 5bcb
; GRITA CARCE
	defb 020h,035h,0b6h,057h	; 5bcf
; GRITA _
	defb 020h,0ffh,0bah,057h	; 5bd3
; ENFER _
	defb 02ch,0ffh,0beh,057h	; 5bd7
; ESCON ADOQU
	defb 02eh,03bh,0c8h,057h	; 5bdb
; ESCON ADOQU
	defb 02eh,03bh,0d4h,057h	; 5bdf
; ESCON ADOQU
	defb 02eh,03bh,0deh,057h	; 5be3
; ATACA _
	defb 025h,0ffh,0e6h,057h	; 5be7
; ATACA _
	defb 025h,0ffh,0f3h,057h	; 5beb
; ATACA _
	defb 025h,0ffh,0f8h,057h	; 5bef
; ATACA _
	defb 025h,0ffh,003h,058h	; 5bf3
; DORMI _
	defb 028h,0ffh,00ah,058h	; 5bf7
; AYUDA _
	defb 029h,0ffh,00eh,058h	; 5bfb
; COMER QUESO
	defb 03ah,054h,012h,058h	; 5bff
; _ CABRó
	defb 0ffh,03fh,01ah,058h	; 5c03
; _ CABRó
	defb 0ffh,03fh,024h,058h	; 5c07
; ESCAP _
	defb 03fh,0ffh,028h,058h	; 5c0b
; SALID _
	defb 032h,0ffh,02ch,058h	; 5c0f
; AD _
	defb 042h,0ffh,030h,058h	; 5c13
; _ _
	defb 0ffh,0ffh,034h,058h	; 5c17
; _ _
	defb 0ffh,0ffh,039h,058h	; 5c1b
; _ _
	defb 0ffh,0ffh,03dh,058h	; 5c1f
; _ _
	defb 0ffh,0ffh,045h,058h	; 5c23
; fin del proceso 0
	defb 000h,000h	; 5c27
; 1, _ _: AT 0; SET 108; LET 125,3; LET 126,78; LET 127,117; LET 128,114; LET 129,105; LET 130,97; LET 131,3; PROCESS 22; PROMPT 5; LET 53,64; ABILITY
; 7,50; LET 93,43; TIME 10,1; PROCESS 35; INPUT 2,5; GOTO 3; DESC
	defb 000h,000h,02fh,06ch,033h,07dh,003h,033h,07eh,04eh,033h,07fh,075h,033h,080h,072h	; 5c29
	defb 033h,081h,069h,033h,082h,061h,033h,083h,003h,04bh,016h,056h,005h,033h,035h,040h	; 5c39
	defb 05dh,007h,032h,033h,05dh,02bh,053h,00ah,001h,04bh,023h,060h,002h,005h,025h,003h	; 5c49
	defb 013h,0ffh	; 5c59
; 1, _ _: SET 92; NOTZERO 40; CLEAR 92
	defb 02fh,05ch,00ch,028h,030h,05ch,0ffh	; 5c5b
; 1, _ _: ZERO 40; WINDOW 0; CLS; WINDOW 1
	defb 00bh,028h,04eh,000h,01dh,04eh,001h,0ffh	; 5c62
; 1, _ _: AT 20; ZERO 69; MES 57; WINDOW 0; PICTURE 45; CLEAR 92; WINDOW 1
	defb 000h,014h,00bh,045h,04dh,039h,04eh,000h,054h,02dh,030h,05ch,04eh,001h,0ffh	; 5c6a
; 1, _ _: AT 20; NOTZERO 69; MES 156
	defb 000h,014h,00ch,045h,04dh,09ch,0ffh	; 5c79
; 1, _ _: AT 26; END
	defb 000h,01ah,015h,0ffh	; 5c80
; 1, _ _: AT 3; ZERO 76; ZERO 75; MES 99
	defb 000h,003h,00bh,04ch,00bh,04bh,04dh,063h,0ffh	; 5c84
; 1, _ _: AT 3; ZERO 76; NOTZERO 75; MES 100
	defb 000h,003h,00bh,04ch,00ch,04bh,04dh,064h,0ffh	; 5c8d
; 1, _ _: AT 10; ZERO 73; MES 81
	defb 000h,00ah,00bh,049h,04dh,051h,0ffh	; 5c96
; 1, _ _: AT 14; ZERO 62; NEWLINE; MES 12
	defb 000h,00eh,00bh,03eh,034h,04dh,00ch,0ffh	; 5c9d
; 1, _ _: AT 15; ZERO 61; NEWLINE; MES 12
	defb 000h,00fh,00bh,03dh,034h,04dh,00ch,0ffh	; 5ca5
; 1, _ _: AT 16; GT 65,9; ZERO 66; MES 220; MES 43
	defb 000h,010h,00eh,041h,009h,00bh,042h,04dh,0dch,04dh,02bh,0ffh	; 5cad
; 1, _ _: AT 12; GT 65,3; LT 65,6; MES 39; WINDOW 0; PICTURE 23; CLEAR 92; WINDOW 1
	defb 000h,00ch,00eh,041h,003h,00fh,041h,006h,04dh,027h,04eh,000h,054h,017h,030h,05ch	; 5cb9
	defb 04eh,001h,0ffh	; 5cc9
; 1, _ _: AT 5; ZERO 5; WINDOW 0; PICTURE 25; CLEAR 92; WINDOW 1
	defb 000h,005h,00bh,005h,04eh,000h,054h,019h,030h,05ch,04eh,001h,0ffh	; 5ccc
; 1, _ _: AT 5; ZERO 5; WORN 8; MES 120
	defb 000h,005h,00bh,005h,006h,008h,04dh,078h,0ffh	; 5cd9
; 1, _ _: AT 5; NOTZERO 5; MES 121; WINDOW 0; PICTURE 25; CLEAR 92; WINDOW 1
	defb 000h,005h,00ch,005h,04dh,079h,04eh,000h,054h,019h,030h,05ch,04eh,001h,0ffh	; 5ce2
; 1, _ _: AT 30; ZERO 110; NOTZERO 119; MES 220; MES 221
	defb 000h,01eh,00bh,06eh,00ch,077h,04dh,0dch,04dh,0ddh,0ffh	; 5cf1
; 1, _ _: AT 30; ZERO 119; MESSAGE 225; LET 119,1; SET 110; ANYKEY; CLS; SET 119; CLEAR 110; MES 226; SET 102
	defb 000h,01eh,00bh,077h,026h,0e1h,033h,077h,001h,02fh,06eh,018h,01dh,02fh,077h,030h	; 5cfc
	defb 06eh,04dh,0e2h,02fh,066h,0ffh	; 5d0c
; 1, _ _: AT 37; ZERO 111; MES 190
	defb 000h,025h,00bh,06fh,04dh,0beh,0ffh	; 5d12
; 1, _ _: AT 39; ZERO 113; MES 220; MES 194
	defb 000h,027h,00bh,071h,04dh,0dch,04dh,0c2h,0ffh	; 5d19
; 1, _ _: AT 39; NOTZERO 113; MES 220; MES 13
	defb 000h,027h,00ch,071h,04dh,0dch,04dh,00dh,0ffh	; 5d22
; 1, _ _: AT 41; ANYKEY; CLS; MES 229; NOTCARR 12; NOTWORN 12; MESSAGE 241; END
	defb 000h,029h,018h,01dh,04dh,0e5h,009h,00ch,007h,00ch,026h,0f1h,015h,0ffh	; 5d2b
; 1, _ _: AT 41; MESSAGE 242; END
	defb 000h,029h,026h,0f2h,015h,0ffh	; 5d39
; 1, _ _: PROCESS 11
	defb 04bh,00bh,0ffh	; 5d3f
; 1, _ _: AT 38; NOTZERO 112; MES 220; MES 193
	defb 000h,026h,00ch,070h,04dh,0dch,04dh,0c1h,0ffh	; 5d42
; 1, _ _: AT 38; ZERO 118; MES 192; SET 118
	defb 000h,026h,00bh,076h,04dh,0c0h,02fh,076h,0ffh	; 5d4b
; 1, _ _: AT 18; ZERO 68; MES 54
	defb 000h,012h,00bh,044h,04dh,036h,0ffh	; 5d54
; 1, _ _: NOTZERO 0; ABSENT 0; CLEAR 92; WINDOW 0; CLS; WINDOW 1
	defb 00ch,000h,005h,000h,030h,05ch,04eh,000h,01dh,04eh,001h,0ffh	; 5d5b
; 1, _ _: AT 8; ABSENT 0; MESSAGE 106; PROCESS 14
	defb 000h,008h,005h,000h,026h,06ah,04bh,00eh,0ffh	; 5d67
; 1, _ _: AT 34; ABSENT 0; MESSAGE 106; PROCESS 14
	defb 000h,022h,005h,000h,026h,06ah,04bh,00eh,0ffh	; 5d70
; 1, _ _: ATGT 1; ZERO 0; ABSENT 0; LISTOBJ
	defb 002h,001h,00bh,000h,005h,000h,03ch,0ffh	; 5d79
; 1, _ _: ATGT 1; PRESENT 0; LISTOBJ
	defb 002h,001h,004h,000h,03ch,0ffh	; 5d81
; 1, _ _: PROCESS 21; WINDOW 1
	defb 04bh,015h,04eh,001h,0ffh	; 5d87

; ----- proceso 1: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_1:
; _ _
	defb 0ffh,0ffh,029h,05ch	; 5d8c
; _ _
	defb 0ffh,0ffh,05bh,05ch	; 5d90
; _ _
	defb 0ffh,0ffh,062h,05ch	; 5d94
; _ _
	defb 0ffh,0ffh,06ah,05ch	; 5d98
; _ _
	defb 0ffh,0ffh,079h,05ch	; 5d9c
; _ _
	defb 0ffh,0ffh,080h,05ch	; 5da0
; _ _
	defb 0ffh,0ffh,084h,05ch	; 5da4
; _ _
	defb 0ffh,0ffh,08dh,05ch	; 5da8
; _ _
	defb 0ffh,0ffh,096h,05ch	; 5dac
; _ _
	defb 0ffh,0ffh,09dh,05ch	; 5db0
; _ _
	defb 0ffh,0ffh,0a5h,05ch	; 5db4
; _ _
	defb 0ffh,0ffh,0adh,05ch	; 5db8
; _ _
	defb 0ffh,0ffh,0b9h,05ch	; 5dbc
; _ _
	defb 0ffh,0ffh,0cch,05ch	; 5dc0
; _ _
	defb 0ffh,0ffh,0d9h,05ch	; 5dc4
; _ _
	defb 0ffh,0ffh,0e2h,05ch	; 5dc8
; _ _
	defb 0ffh,0ffh,0f1h,05ch	; 5dcc
; _ _
	defb 0ffh,0ffh,0fch,05ch	; 5dd0
; _ _
	defb 0ffh,0ffh,012h,05dh	; 5dd4
; _ _
	defb 0ffh,0ffh,019h,05dh	; 5dd8
; _ _
	defb 0ffh,0ffh,022h,05dh	; 5ddc
; _ _
	defb 0ffh,0ffh,02bh,05dh	; 5de0
; _ _
	defb 0ffh,0ffh,039h,05dh	; 5de4
; _ _
	defb 0ffh,0ffh,03fh,05dh	; 5de8
; _ _
	defb 0ffh,0ffh,042h,05dh	; 5dec
; _ _
	defb 0ffh,0ffh,04bh,05dh	; 5df0
; _ _
	defb 0ffh,0ffh,054h,05dh	; 5df4
; _ _
	defb 0ffh,0ffh,05bh,05dh	; 5df8
; _ _
	defb 0ffh,0ffh,067h,05dh	; 5dfc
; _ _
	defb 0ffh,0ffh,070h,05dh	; 5e00
; _ _
	defb 0ffh,0ffh,079h,05dh	; 5e04
; _ _
	defb 0ffh,0ffh,081h,05dh	; 5e08
; _ _
	defb 0ffh,0ffh,087h,05dh	; 5e0c
; fin del proceso 1
	defb 000h,000h	; 5e10
; 2, _ _: AT 28; SAME 38,67; ZERO 89; MES 115; SET 89
	defb 000h,01ch,04ch,026h,043h,00bh,059h,04dh,073h,02fh,059h,0ffh	; 5e12
; 2, _ _: COPYOF 16,106; COPYOF 13,107; SAME 106,107; NOTSAME 38,106; ISAT 14,13; ZERO 108; PLACE 16,13; DESTROY 14
	defb 038h,010h,06ah,038h,00dh,06bh,04ch,06ah,06bh,050h,026h,06ah,037h,00eh,00dh,00bh	; 5e1e
	defb 06ch,02eh,010h,00dh,02bh,00eh,0ffh	; 5e2e
; 2, _ _: ISAT 16,13; CARRIED 13; ZERO 108; COPYFO 38,16; NEWLINE; MESSAGE 188
	defb 037h,010h,00dh,008h,00dh,00bh,06ch,03ah,026h,010h,034h,026h,0bch,0ffh	; 5e35
; 2, _ _: AT 37; ZERO 111; PRESENT 16; SET 111; PLACE 16,34; MESSAGE 222; ANYKEY; DESC
	defb 000h,025h,00bh,06fh,004h,010h,02fh,06fh,02eh,010h,022h,026h,0deh,018h,013h,0ffh	; 5e43
; 2, _ _: AT 37; ZERO 7; WORN 8; MESSAGE 191; PROCESS 14
	defb 000h,025h,00bh,007h,006h,008h,026h,0bfh,04bh,00eh,0ffh	; 5e53
; 2, _ _: NOTAT 37; LET 7,4
	defb 001h,025h,033h,007h,004h,0ffh	; 5e5e
; 2, _ _: AT 38; NOTZERO 112; CHANCE 40; MES 44; MESSAGE 145
	defb 000h,026h,00ch,070h,00ah,028h,04dh,02ch,026h,091h,0ffh	; 5e64
; 2, _ _: PRESENT 16; MESSAGE 189; PLACE 16,34; AT 34; PLACE 16,33
	defb 004h,010h,026h,0bdh,02eh,010h,022h,000h,022h,02eh,010h,021h,0ffh	; 5e6f
; 2, _ _: AT 19; SET 150
	defb 000h,013h,02fh,096h,0ffh	; 5e7c
; 2, _ _: AT 11; SET 151
	defb 000h,00bh,02fh,097h,0ffh	; 5e81
; 2, _ _: AT 12; PROCESS 33
	defb 000h,00ch,04bh,021h,0ffh	; 5e86
; 2, _ _: AT 17; SET 152
	defb 000h,011h,02fh,098h,0ffh	; 5e8b
; 2, _ _: AT 30; ZERO 110; PROCESS 31
	defb 000h,01eh,00bh,06eh,04bh,01fh,0ffh	; 5e90
; 2, _ _: AT 42; PROCESS 32
	defb 000h,02ah,04bh,020h,0ffh	; 5e97
; 2, _ _: PROCESS 5; CLEAR 100; PROCESS 8
	defb 04bh,005h,030h,064h,04bh,008h,0ffh	; 5e9c
; 2, _ _: AT 38; ZERO 112; MESSAGE 223; CREATE 7; SET 112
	defb 000h,026h,00bh,070h,026h,0dfh,02ch,007h,02fh,070h,0ffh	; 5ea3
; 2, _ _: AT 18; SAME 38,67; EQ 68,2; NEWLINE; MESSAGE 193; MESSAGE 95; SET 68; PLACE 7,23
	defb 000h,012h,04ch,026h,043h,00dh,044h,002h,034h,026h,0c1h,026h,05fh,02fh,044h,02eh	; 5eae
	defb 007h,017h,0ffh	; 5ebe
; 2, _ _: AT 18; SAME 38,67; EQ 68,1; LET 68,2; NEWLINE; MES 48; MESSAGE 94
	defb 000h,012h,04ch,026h,043h,00dh,044h,001h,033h,044h,002h,034h,04dh,030h,026h,05eh	; 5ec1
	defb 0ffh	; 5ed1
; 2, _ _: AT 18; SAME 38,67; ZERO 68; LET 68,1; NEWLINE; MES 48; MESSAGE 53
	defb 000h,012h,04ch,026h,043h,00bh,044h,033h,044h,001h,034h,04dh,030h,026h,035h,0ffh	; 5ed2
; 2, _ _: AT 5; ZERO 5; NOTWORN 8; MES 220; PROCESS 13
	defb 000h,005h,00bh,005h,007h,008h,04dh,0dch,04bh,00dh,0ffh	; 5ee2
; 2, _ _: AT 5; MINUS 78,1; EQ 78,251; SET 5; DESC
	defb 000h,005h,032h,04eh,001h,00dh,04eh,0fbh,02fh,005h,013h,0ffh	; 5eed
; 2, _ _: AT 5; EQ 78,253; MESSAGE 207
	defb 000h,005h,00dh,04eh,0fdh,026h,0cfh,0ffh	; 5ef9
; 2, _ _: AT 3; NOTZERO 75; PRESENT 5; ZERO 64; MES 4; MESSAGE 68; MESSAGE 52; PROCESS 14
	defb 000h,003h,00ch,04bh,004h,005h,00bh,040h,04dh,004h,026h,044h,026h,034h,04bh,00eh	; 5f01
	defb 0ffh	; 5f11
; 2, _ _: AT 3; ZERO 75; ZERO 76; CHANCE 2; SET 75; MESSAGE 3
	defb 000h,003h,00bh,04bh,00bh,04ch,00ah,002h,02fh,04bh,026h,003h,0ffh	; 5f12
; 2, _ _: AT 3; NOTZERO 75; MINUS 75,1; LT 75,250; CLEAR 75; MESSAGE 22
	defb 000h,003h,00ch,04bh,032h,04bh,001h,00fh,04bh,0fah,030h,04bh,026h,016h,0ffh	; 5f1f
; 2, _ _: AT 16; ZERO 66; PLUS 65,1; EQ 65,9; MESSAGE 42
	defb 000h,010h,00bh,042h,031h,041h,001h,00dh,041h,009h,026h,02ah,0ffh	; 5f2e
; 2, _ _: AT 29; PLUS 90,1; LT 90,5; LET 91,122; ADD 90,91; MES 122; MESSAGE @91
	defb 000h,01dh,031h,05ah,001h,00fh,05ah,005h,033h,05bh,07ah,047h,05ah,05bh,04dh,07ah	; 5f3b
	defb 0a6h,05bh,0ffh	; 5f4b

; ----- proceso 2: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_2:
; _ _
	defb 0ffh,0ffh,012h,05eh	; 5f4e
; _ _
	defb 0ffh,0ffh,01eh,05eh	; 5f52
; _ _
	defb 0ffh,0ffh,035h,05eh	; 5f56
; _ _
	defb 0ffh,0ffh,043h,05eh	; 5f5a
; _ _
	defb 0ffh,0ffh,053h,05eh	; 5f5e
; _ _
	defb 0ffh,0ffh,05eh,05eh	; 5f62
; _ _
	defb 0ffh,0ffh,064h,05eh	; 5f66
; _ _
	defb 0ffh,0ffh,06fh,05eh	; 5f6a
; _ _
	defb 0ffh,0ffh,07ch,05eh	; 5f6e
; _ _
	defb 0ffh,0ffh,081h,05eh	; 5f72
; _ _
	defb 0ffh,0ffh,086h,05eh	; 5f76
; _ _
	defb 0ffh,0ffh,08bh,05eh	; 5f7a
; _ _
	defb 0ffh,0ffh,090h,05eh	; 5f7e
; _ _
	defb 0ffh,0ffh,097h,05eh	; 5f82
; _ _
	defb 0ffh,0ffh,09ch,05eh	; 5f86
; _ _
	defb 0ffh,0ffh,0a3h,05eh	; 5f8a
; _ _
	defb 0ffh,0ffh,0aeh,05eh	; 5f8e
; _ _
	defb 0ffh,0ffh,0c1h,05eh	; 5f92
; _ _
	defb 0ffh,0ffh,0d2h,05eh	; 5f96
; _ _
	defb 0ffh,0ffh,0e2h,05eh	; 5f9a
; _ _
	defb 0ffh,0ffh,0edh,05eh	; 5f9e
; _ _
	defb 0ffh,0ffh,0f9h,05eh	; 5fa2
; _ _
	defb 0ffh,0ffh,001h,05fh	; 5fa6
; _ _
	defb 0ffh,0ffh,012h,05fh	; 5faa
; _ _
	defb 0ffh,0ffh,01fh,05fh	; 5fae
; _ _
	defb 0ffh,0ffh,02eh,05fh	; 5fb2
; _ _
	defb 0ffh,0ffh,03bh,05fh	; 5fb6
; fin del proceso 2
	defb 000h,000h	; 5fba
; 3, _ _: WHATO
	defb 064h,0ffh	; 5fbc
; 3, _ CADAV: AT 3; ISAT 6,252; MESSAGE 31; DONE
	defb 000h,003h,037h,006h,0fch,026h,01fh,016h,0ffh	; 5fbe
; 3, _ CADAV: AT 3; MESSAGE 32; DONE
	defb 000h,003h,026h,020h,016h,0ffh	; 5fc7
; 3, _ CADAV: AT 14; MESSAGE 32; DONE
	defb 000h,00eh,026h,020h,016h,0ffh	; 5fcd
; 3, _ CADAV: AT 20; LET 34,60
	defb 000h,014h,033h,022h,03ch,0ffh	; 5fd3
; 3, _ ARENA: AT 3; ISAT 5,252; MESSAGE 34; DONE
	defb 000h,003h,037h,005h,0fch,026h,022h,016h,0ffh	; 5fd9
; 3, _ ARENA: AT 9; MESSAGE 235; DONE
	defb 000h,009h,026h,0ebh,016h,0ffh	; 5fe2
; 3, _ CARCE: AT 9; MESSAGE 235; DONE
	defb 000h,009h,026h,0ebh,016h,0ffh	; 5fe8
; 3, _ CADAV: AT 4; LET 34,53
	defb 000h,004h,033h,022h,035h,0ffh	; 5fee
; 3, _ CARCE: ATGT 4; MESSAGE 17; DONE
	defb 002h,004h,026h,011h,016h,0ffh	; 5ff4
; 3, _ CARCE: ZERO 76; MESSAGE 56; DONE
	defb 00bh,04ch,026h,038h,016h,0ffh	; 5ffa
; 3, _ CARCE: LET 77,105; ISAT 8,252; MES 18; MESSAGE 112; DONE
	defb 033h,04dh,069h,037h,008h,0fch,04dh,012h,026h,070h,016h,0ffh	; 6000
; 3, _ CARCE: MESSAGE 18; DONE
	defb 026h,012h,016h,0ffh	; 600c
; 3, _ LLAVE: PRESENT 3; MESSAGE 169; DONE
	defb 004h,003h,026h,0a9h,016h,0ffh	; 6010
; 3, _ ANTIP: PRESENT 15; MESSAGE 170; DONE
	defb 004h,00fh,026h,0aah,016h,0ffh	; 6016
; 3, _ ROSA: PRESENT 9; MESSAGE 171; DONE
	defb 004h,009h,026h,0abh,016h,0ffh	; 601c
; 3, _ DENAR: PRESENT 7; NOTZERO 101; MESSAGE 46; DONE
	defb 004h,007h,00ch,065h,026h,02eh,016h,0ffh	; 6022
; 3, _ DENAR: PRESENT 7; MESSAGE 46; DONE
	defb 004h,007h,026h,02eh,016h,0ffh	; 602a
; 3, _ PETAC: PRESENT 2; MESSAGE 108; PREP 253; WEIGH 2,120; GT 120,5; MES 111; LISTAT 2; DONE
	defb 004h,002h,026h,06ch,044h,0fdh,059h,002h,078h,00eh,078h,005h,04dh,06fh,04ah,002h	; 6030
	defb 016h,0ffh	; 6040
; 3, _ PETAC: PREP 253; PRESENT 2; MESSAGE 215; EQ 44,104; LET 132,81; DONE
	defb 044h,0fdh,004h,002h,026h,0d7h,00dh,02ch,068h,033h,084h,051h,016h,0ffh	; 6042
; 3, _ JAULA: PRESENT 13; ZERO 108; MESSAGE 13
	defb 004h,00dh,00bh,06ch,026h,00dh,0ffh	; 6050
; 3, _ JAULA: PRESENT 13; NOTZERO 108; MESSAGE 12
	defb 004h,00dh,00ch,06ch,026h,00ch,0ffh	; 6057
; 3, _ JAULA: PRESENT 13; WEIGH 13,120; GT 120,9; MES 111; LISTAT 13; DONE
	defb 004h,00dh,059h,00dh,078h,00eh,078h,009h,04dh,06fh,04ah,00dh,016h,0ffh	; 605e
; 3, _ JAULA: PRESENT 13; MESSAGE 215; DONE
	defb 004h,00dh,026h,0d7h,016h,0ffh	; 606c
; 3, _ PARED: AT 3; ISAT 5,252; MESSAGE 34; DONE
	defb 000h,003h,037h,005h,0fch,026h,022h,016h,0ffh	; 6072
; 3, _ VESTí: AT 3; ZERO 76; ZERO 75; MESSAGE 99; DONE
	defb 000h,003h,00bh,04ch,00bh,04bh,026h,063h,016h,0ffh	; 607b
; 3, _ VESTí: AT 3; ZERO 76; NOTZERO 75; MESSAGE 100; DONE
	defb 000h,003h,00bh,04ch,00ch,04bh,026h,064h,016h,0ffh	; 6085
; 3, _ VESTí: ATLT 5; MESSAGE 110; DONE
	defb 003h,005h,026h,06eh,016h,0ffh	; 608f
; 3, _ ARENA: AT 3; ISAT 5,252; MESSAGE 34; DONE
	defb 000h,003h,037h,005h,0fch,026h,022h,016h,0ffh	; 6095
; 3, _ ARENA: AT 3; LET 34,54
	defb 000h,003h,033h,022h,036h,0ffh	; 609e
; 3, _ ARENA: AT 10; MESSAGE 233; DONE
	defb 000h,00ah,026h,0e9h,016h,0ffh	; 60a4
; 3, _ ARENA: AT 22; MESSAGE 238; DONE
	defb 000h,016h,026h,0eeh,016h,0ffh	; 60aa
; 3, _ ARENA: ATGT 10; ATLT 13; LET 34,93
	defb 002h,00ah,003h,00dh,033h,022h,05dh,0ffh	; 60b0
; 3, _ ARENA: ATGT 16; ATLT 19; LET 34,94
	defb 002h,010h,003h,013h,033h,022h,05eh,0ffh	; 60b8
; 3, _ ARENA: AT 16; MESSAGE 235; DONE
	defb 000h,010h,026h,0ebh,016h,0ffh	; 60c0
; 3, _ CIRCO: ATGT 10; ATLT 13; MESSAGE 234; DONE
	defb 002h,00ah,003h,00dh,026h,0eah,016h,0ffh	; 60c6
; 3, _ BARRO: ATLT 5; MESSAGE 236; DONE
	defb 003h,005h,026h,0ech,016h,0ffh	; 60ce
; 3, _ BARRO: AT 14; MESSAGE 236; DONE
	defb 000h,00eh,026h,0ech,016h,0ffh	; 60d4
; 3, _ BARRO: AT 15; MESSAGE 236; DONE
	defb 000h,00fh,026h,0ech,016h,0ffh	; 60da
; 3, _ REJA: AT 3; MESSAGE 237; DONE
	defb 000h,003h,026h,0edh,016h,0ffh	; 60e0
; 3, _ REJA: ATGT 13; ATLT 16; MESSAGE 237; DONE
	defb 002h,00dh,003h,010h,026h,0edh,016h,0ffh	; 60e6
; 3, _ PUERT: NOUN2 3; AT 4; NOTZERO 62; MESSAGE 13; DONE
	defb 045h,003h,000h,004h,00ch,03eh,026h,00dh,016h,0ffh	; 60ee
; 3, _ PUERT: NOUN2 3; AT 4; MESSAGE 12; DONE
	defb 045h,003h,000h,004h,026h,00ch,016h,0ffh	; 60f8
; 3, _ PUERT: AT 14; ZERO 62; MESSAGE 12; DONE
	defb 000h,00eh,00bh,03eh,026h,00ch,016h,0ffh	; 6100
; 3, _ PUERT: AT 14; MESSAGE 13; DONE
	defb 000h,00eh,026h,00dh,016h,0ffh	; 6108
; 3, _ PUERT: NOUN2 4; AT 4; NOTZERO 61; MESSAGE 13; DONE
	defb 045h,004h,000h,004h,00ch,03dh,026h,00dh,016h,0ffh	; 610e
; 3, _ PUERT: NOUN2 4; AT 4; MESSAGE 12; DONE
	defb 045h,004h,000h,004h,026h,00ch,016h,0ffh	; 6118
; 3, _ PUERT: AT 15; ZERO 61; MESSAGE 12; DONE
	defb 000h,00fh,00bh,03dh,026h,00ch,016h,0ffh	; 6120
; 3, _ PUERT: AT 15; MESSAGE 13; DONE
	defb 000h,00fh,026h,00dh,016h,0ffh	; 6128
; 3, _ PUERT: ATLT 5; ZERO 60; MESSAGE 12; DONE
	defb 003h,005h,00bh,03ch,026h,00ch,016h,0ffh	; 612e
; 3, _ PUERT: ATLT 5; MESSAGE 13; DONE
	defb 003h,005h,026h,00dh,016h,0ffh	; 6136
; 3, _ ADOQU: AT 3; ISAT 5,252; MESSAGE 37; DONE
	defb 000h,003h,037h,005h,0fch,026h,025h,016h,0ffh	; 613c
; 3, _ ADOQU: PRESENT 5
	defb 004h,005h,0ffh	; 6145
; 3, _ TALIS: PRESENT 4; MESSAGE 98; WORN 4; DONE
	defb 004h,004h,026h,062h,006h,004h,016h,0ffh	; 6148
; 3, _ ANTOR: PRESENT 0; MESSAGE 2; DONE
	defb 004h,000h,026h,002h,016h,0ffh	; 6150
; 3, _ CINTU: AT 3; ISAT 6,252; MESSAGE 65; DONE
	defb 000h,003h,037h,006h,0fch,026h,041h,016h,0ffh	; 6156
; 3, _ CINTU: PRESENT 6; MESSAGE 65; WORN 6; DONE
	defb 004h,006h,026h,041h,006h,006h,016h,0ffh	; 615f
; 3, _ POLVO: PRESENT 11; MESSAGE 107; DONE
	defb 004h,00bh,026h,06bh,016h,0ffh	; 6167
; 3, _ CERVE: AT 5; MESSAGE 172; DONE
	defb 000h,005h,026h,0ach,016h,0ffh	; 616d
; 3, _ MESA: AT 5; MESSAGE 231; DONE
	defb 000h,005h,026h,0e7h,016h,0ffh	; 6173
; 3, _ ANILL: AT 5; ISAT 12,252; MESSAGE 232; DONE
	defb 000h,005h,037h,00ch,0fch,026h,0e8h,016h,0ffh	; 6179
; 3, _ ANILL: PRESENT 12; MESSAGE 232
	defb 004h,00ch,026h,0e8h,0ffh	; 6182
; 3, _ GUARD: AT 5; NOTZERO 5; MES 116; MES 121; ISAT 12,252; MESSAGE 117; DONE
	defb 000h,005h,00ch,005h,04dh,074h,04dh,079h,037h,00ch,0fch,026h,075h,016h,0ffh	; 6187
; 3, _ GUARD: AT 5; MES 116; MES 120; ISAT 12,252; MESSAGE 117
	defb 000h,005h,04dh,074h,04dh,078h,037h,00ch,0fch,026h,075h,0ffh	; 6196
; 3, _ GUARD: AT 5; DONE
	defb 000h,005h,016h,0ffh	; 61a2
; 3, _ GUARD: AT 20; LET 34,64
	defb 000h,014h,033h,022h,040h,0ffh	; 61a6
; 3, _ ESCLA: AT 20; NOTZERO 69; MESSAGE 156; DONE
	defb 000h,014h,00ch,045h,026h,09ch,016h,0ffh	; 61ac
; 3, _ ESCLA: AT 12; GT 65,1; LT 65,8; MESSAGE 39; DONE
	defb 000h,00ch,00eh,041h,001h,00fh,041h,008h,026h,027h,016h,0ffh	; 61b4
; 3, _ JABAT: MESSAGE 183; DONE
	defb 026h,0b7h,016h,0ffh	; 61c0
; 3, _ TAURU: ZERO 66; AT 16; GT 65,8; LET 34,64
	defb 00bh,042h,000h,010h,00eh,041h,008h,033h,022h,040h,0ffh	; 61c4
; 3, _ ESCLA: AT 16; GT 65,8; ZERO 66; MESSAGE 43; DONE
	defb 000h,010h,00eh,041h,008h,00bh,042h,026h,02bh,016h,0ffh	; 61cf
; 3, _ MANOL: SAME 34,44; MESSAGE 90; MESSAGE 85; DONE
	defb 04ch,022h,02ch,026h,05ah,026h,055h,016h,0ffh	; 61da
; 3, _ MANOL: AT 28; MESSAGE 210; DONE
	defb 000h,01ch,026h,0d2h,016h,0ffh	; 61e3
; 3, _ CARAV: AT 28; MESSAGE 175; DONE
	defb 000h,01ch,026h,0afh,016h,0ffh	; 61e9
; 3, _ ANCIA: AT 30; ZERO 110; MESSAGE 221; DONE
	defb 000h,01eh,00bh,06eh,026h,0ddh,016h,0ffh	; 61ef
; 3, _ ANCIA: MESSAGE 17; DONE
	defb 026h,011h,016h,0ffh	; 61f7
; 3, _ PARAJ: AT 30; MESSAGE 176; DONE
	defb 000h,01eh,026h,0b0h,016h,0ffh	; 61fb
; 3, _ TAURU: NOTZERO 66; MES 44; MESSAGE 141; DONE
	defb 00ch,042h,04dh,02ch,026h,08dh,016h,0ffh	; 6201
; 3, _ TAURU: MESSAGE 17; DONE
	defb 026h,011h,016h,0ffh	; 6209
; 3, _ FIDEO: SAME 67,38; MES 48; MESSAGE 141; WEIGH 23,120; GT 120,5; MES 205; LISTAT 23
	defb 04ch,043h,026h,04dh,030h,026h,08dh,059h,017h,078h,00eh,078h,005h,04dh,0cdh,04ah	; 620d
	defb 017h,0ffh	; 621d
; 3, _ FIDEO: SAME 67,38; DONE
	defb 04ch,043h,026h,016h,0ffh	; 621f
; 3, _ FIDEO: MESSAGE 17; DONE
	defb 026h,011h,016h,0ffh	; 6224
; 3, _ VESTA: AT 10; ZERO 73; MESSAGE 142; DONE
	defb 000h,00ah,00bh,049h,026h,08eh,016h,0ffh	; 6228
; 3, _ VESTA: MESSAGE 17; DONE
	defb 026h,011h,016h,0ffh	; 6230
; 3, _ CUáLE: AT 18; MESSAGE 206; DONE
	defb 000h,012h,026h,0ceh,016h,0ffh	; 6234
; 3, _ EJéRC: AT 37; ZERO 111; MESSAGE 25; DONE
	defb 000h,025h,00bh,06fh,026h,019h,016h,0ffh	; 623a
; 3, _ BARCO: AT 40; MESSAGE 198; DONE
	defb 000h,028h,026h,0c6h,016h,0ffh	; 6242
; 3, _ _: EQ 51,255; MESSAGE 26; DONE
	defb 00dh,033h,0ffh,026h,01ah,016h,0ffh	; 6248
; 3, _ _: ABSENT @51; AUTOG; DONE
	defb 085h,033h,01fh,016h,0ffh	; 624f
; 3, _ _: NOTZERO 56; MESSAGE 11; DONE
	defb 00ch,038h,026h,00bh,016h,0ffh	; 6254
; 3, _ _: NOTZERO 57; GT 54,253; MESSAGE 9; DONE
	defb 00ch,039h,00eh,036h,0fdh,026h,009h,016h,0ffh	; 625a
; 3, _ _: MESSAGE 10
	defb 026h,00ah,0ffh	; 6263

; ----- proceso 3: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_3:
; _ _
	defb 0ffh,0ffh,0bch,05fh	; 6266
; _ CADAV
	defb 0ffh,03ah,0beh,05fh	; 626a
; _ CADAV
	defb 0ffh,03ah,0c7h,05fh	; 626e
; _ CADAV
	defb 0ffh,03ah,0cdh,05fh	; 6272
; _ CADAV
	defb 0ffh,03ah,0d3h,05fh	; 6276
; _ ARENA
	defb 0ffh,050h,0d9h,05fh	; 627a
; _ ARENA
	defb 0ffh,050h,0e2h,05fh	; 627e
; _ CARCE
	defb 0ffh,035h,0e8h,05fh	; 6282
; _ CADAV
	defb 0ffh,03ah,0eeh,05fh	; 6286
; _ CARCE
	defb 0ffh,035h,0f4h,05fh	; 628a
; _ CARCE
	defb 0ffh,035h,0fah,05fh	; 628e
; _ CARCE
	defb 0ffh,035h,000h,060h	; 6292
; _ CARCE
	defb 0ffh,035h,00ch,060h	; 6296
; _ LLAVE
	defb 0ffh,037h,010h,060h	; 629a
; _ ANTIP
	defb 0ffh,053h,016h,060h	; 629e
; _ ROSA
	defb 0ffh,052h,01ch,060h	; 62a2
; _ DENAR
	defb 0ffh,043h,022h,060h	; 62a6
; _ DENAR
	defb 0ffh,043h,02ah,060h	; 62aa
; _ PETAC
	defb 0ffh,033h,030h,060h	; 62ae
; _ PETAC
	defb 0ffh,033h,042h,060h	; 62b2
; _ JAULA
	defb 0ffh,05fh,050h,060h	; 62b6
; _ JAULA
	defb 0ffh,05fh,057h,060h	; 62ba
; _ JAULA
	defb 0ffh,05fh,05eh,060h	; 62be
; _ JAULA
	defb 0ffh,05fh,06ch,060h	; 62c2
; _ PARED
	defb 0ffh,046h,072h,060h	; 62c6
; _ VESTí
	defb 0ffh,070h,07bh,060h	; 62ca
; _ VESTí
	defb 0ffh,070h,085h,060h	; 62ce
; _ VESTí
	defb 0ffh,070h,08fh,060h	; 62d2
; _ ARENA
	defb 0ffh,050h,095h,060h	; 62d6
; _ ARENA
	defb 0ffh,050h,09eh,060h	; 62da
; _ ARENA
	defb 0ffh,050h,0a4h,060h	; 62de
; _ ARENA
	defb 0ffh,050h,0aah,060h	; 62e2
; _ ARENA
	defb 0ffh,050h,0b0h,060h	; 62e6
; _ ARENA
	defb 0ffh,050h,0b8h,060h	; 62ea
; _ ARENA
	defb 0ffh,050h,0c0h,060h	; 62ee
; _ CIRCO
	defb 0ffh,05dh,0c6h,060h	; 62f2
; _ BARRO
	defb 0ffh,06dh,0ceh,060h	; 62f6
; _ BARRO
	defb 0ffh,06dh,0d4h,060h	; 62fa
; _ BARRO
	defb 0ffh,06dh,0dah,060h	; 62fe
; _ REJA
	defb 0ffh,06fh,0e0h,060h	; 6302
; _ REJA
	defb 0ffh,06fh,0e6h,060h	; 6306
; _ PUERT
	defb 0ffh,036h,0eeh,060h	; 630a
; _ PUERT
	defb 0ffh,036h,0f8h,060h	; 630e
; _ PUERT
	defb 0ffh,036h,000h,061h	; 6312
; _ PUERT
	defb 0ffh,036h,008h,061h	; 6316
; _ PUERT
	defb 0ffh,036h,00eh,061h	; 631a
; _ PUERT
	defb 0ffh,036h,018h,061h	; 631e
; _ PUERT
	defb 0ffh,036h,020h,061h	; 6322
; _ PUERT
	defb 0ffh,036h,028h,061h	; 6326
; _ PUERT
	defb 0ffh,036h,02eh,061h	; 632a
; _ PUERT
	defb 0ffh,036h,036h,061h	; 632e
; _ ADOQU
	defb 0ffh,03bh,03ch,061h	; 6332
; _ ADOQU
	defb 0ffh,03bh,045h,061h	; 6336
; _ TALIS
	defb 0ffh,038h,048h,061h	; 633a
; _ ANTOR
	defb 0ffh,032h,050h,061h	; 633e
; _ CINTU
	defb 0ffh,039h,056h,061h	; 6342
; _ CINTU
	defb 0ffh,039h,05fh,061h	; 6346
; _ POLVO
	defb 0ffh,04eh,067h,061h	; 634a
; _ CERVE
	defb 0ffh,04dh,06dh,061h	; 634e
; _ MESA
	defb 0ffh,06eh,073h,061h	; 6352
; _ ANILL
	defb 0ffh,04fh,079h,061h	; 6356
; _ ANILL
	defb 0ffh,04fh,082h,061h	; 635a
; _ GUARD
	defb 0ffh,03ch,087h,061h	; 635e
; _ GUARD
	defb 0ffh,03ch,096h,061h	; 6362
; _ GUARD
	defb 0ffh,03ch,0a2h,061h	; 6366
; _ GUARD
	defb 0ffh,03ch,0a6h,061h	; 636a
; _ ESCLA
	defb 0ffh,040h,0ach,061h	; 636e
; _ ESCLA
	defb 0ffh,040h,0b4h,061h	; 6372
; _ JABAT
	defb 0ffh,073h,0c0h,061h	; 6376
; _ TAURU
	defb 0ffh,041h,0c4h,061h	; 637a
; _ ESCLA
	defb 0ffh,040h,0cfh,061h	; 637e
; _ MANOL
	defb 0ffh,068h,0dah,061h	; 6382
; _ MANOL
	defb 0ffh,068h,0e3h,061h	; 6386
; _ CARAV
	defb 0ffh,071h,0e9h,061h	; 638a
; _ ANCIA
	defb 0ffh,05ah,0efh,061h	; 638e
; _ ANCIA
	defb 0ffh,05ah,0f7h,061h	; 6392
; _ PARAJ
	defb 0ffh,072h,0fbh,061h	; 6396
; _ TAURU
	defb 0ffh,041h,001h,062h	; 639a
; _ TAURU
	defb 0ffh,041h,009h,062h	; 639e
; _ FIDEO
	defb 0ffh,042h,00dh,062h	; 63a2
; _ FIDEO
	defb 0ffh,042h,01fh,062h	; 63a6
; _ FIDEO
	defb 0ffh,042h,024h,062h	; 63aa
; _ VESTA
	defb 0ffh,051h,028h,062h	; 63ae
; _ VESTA
	defb 0ffh,051h,030h,062h	; 63b2
; _ CUáLE
	defb 0ffh,045h,034h,062h	; 63b6
; _ EJéRC
	defb 0ffh,06bh,03ah,062h	; 63ba
; _ BARCO
	defb 0ffh,064h,042h,062h	; 63be
; _ _
	defb 0ffh,0ffh,048h,062h	; 63c2
; _ _
	defb 0ffh,0ffh,04fh,062h	; 63c6
; _ _
	defb 0ffh,0ffh,054h,062h	; 63ca
; _ _
	defb 0ffh,0ffh,05ah,062h	; 63ce
; _ _
	defb 0ffh,0ffh,063h,062h	; 63d2
; fin del proceso 3
	defb 000h,000h	; 63d6
; 4, _ _: NOTZERO 76; MESSAGE 30; DONE
	defb 00ch,04ch,026h,01eh,016h,0ffh	; 63d8
; 4, _ _: ZERO 75; MESSAGE 17; DONE
	defb 00bh,04bh,026h,011h,016h,0ffh	; 63de
; 4, _ _: MES 4; PARSE; MESSAGE 7; DONE
	defb 04dh,004h,049h,026h,007h,016h,0ffh	; 63e4
; 4, SALGO _: MESSAGE 202; DONE
	defb 026h,0cah,016h,0ffh	; 63eb
; 4, _ PUERT: MESSAGE 6; DONE
	defb 026h,006h,016h,0ffh	; 63ef
; 4, _ _: LT 33,9; MESSAGE 8; DONE
	defb 00fh,021h,009h,026h,008h,016h,0ffh	; 63f3
; 4, _ CABRó: MESSAGE 21; DONE
	defb 026h,015h,016h,0ffh	; 63fa
; 4, GRITA _: MESSAGE 16; DONE
	defb 026h,010h,016h,0ffh	; 63fe
; 4, _ TE: MESSAGE 16; DONE
	defb 026h,010h,016h,0ffh	; 6402
; 4, _ _: MESSAGE 5
	defb 026h,005h,0ffh	; 6406

; ----- proceso 4: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_4:
; _ _
	defb 0ffh,0ffh,0d8h,063h	; 6409
; _ _
	defb 0ffh,0ffh,0deh,063h	; 640d
; _ _
	defb 0ffh,0ffh,0e4h,063h	; 6411
; SALGO _
	defb 008h,0ffh,0ebh,063h	; 6415
; _ PUERT
	defb 0ffh,036h,0efh,063h	; 6419
; _ _
	defb 0ffh,0ffh,0f3h,063h	; 641d
; _ CABRó
	defb 0ffh,03fh,0fah,063h	; 6421
; GRITA _
	defb 020h,0ffh,0feh,063h	; 6425
; _ TE
	defb 0ffh,055h,002h,064h	; 6429
; _ _
	defb 0ffh,0ffh,006h,064h	; 642d
; fin del proceso 4
	defb 000h,000h	; 6431
; 5, _ _: ZERO 66; DONE
	defb 00bh,042h,016h,0ffh	; 6433
; 5, _ _: CHANCE 1; ZERO 92; SET 92; NEWLINE; MES 44; MESSAGE 45
	defb 00ah,001h,00bh,05ch,02fh,05ch,034h,04dh,02ch,026h,02dh,0ffh	; 6437

; ----- proceso 5: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_5:
; _ _
	defb 0ffh,0ffh,033h,064h	; 6443
; _ _
	defb 0ffh,0ffh,037h,064h	; 6447
; fin del proceso 5
	defb 000h,000h	; 644b
; 6, _ _: ZERO 66; NOTAT 16; MESSAGE 17; DONE
	defb 00bh,042h,001h,010h,026h,011h,016h,0ffh	; 644d
; 6, _ _: MES 44; ZERO 66; MESSAGE 78; DONE
	defb 04dh,02ch,00bh,042h,026h,04eh,016h,0ffh	; 6455
; 6, _ _: PARSE
	defb 049h,0ffh	; 645d
; 6, ATACA _: AT 20; ZERO 69; MESSAGE 49; MESSAGE 93; SET 69; DONE
	defb 000h,014h,00bh,045h,026h,031h,026h,05dh,02fh,045h,016h,0ffh	; 645f
; 6, ATACA _: AT 42; MESSAGE 49; PROCESS 30; DONE
	defb 000h,02ah,026h,031h,04bh,01eh,016h,0ffh	; 646b
; 6, ATACA PIQUE: LET 33,30
	defb 033h,021h,01eh,0ffh	; 6473
; 6, ROMPE _: LET 33,30
	defb 033h,021h,01eh,0ffh	; 6477
; 6, ATACA _: LET 33,30
	defb 033h,021h,01eh,0ffh	; 647b
; 6, ABRE _: AT 39; ZERO 113; MESSAGE 49; MESSAGE 195; SET 113; ANYKEY; DESC
	defb 000h,027h,00bh,071h,026h,031h,026h,0c3h,02fh,071h,018h,013h,0ffh	; 647f
; 6, ATACA _: MESSAGE 96; DONE
	defb 026h,060h,016h,0ffh	; 648c
; 6, VAMON _: MESSAGE 49; DONE
	defb 026h,031h,016h,0ffh	; 6490
; 6, SíGUE _: MESSAGE 49; DONE
	defb 026h,031h,016h,0ffh	; 6494
; 6, CANTA _: MESSAGE 181; DONE
	defb 026h,0b5h,016h,0ffh	; 6498
; 6, _ CABRó: MESSAGE 21; DONE
	defb 026h,015h,016h,0ffh	; 649c
; 6, DAME _: MESSAGE 96; DONE
	defb 026h,060h,016h,0ffh	; 64a0
; 6, BEBER ANTIP: LET 33,48
	defb 033h,021h,030h,0ffh	; 64a4
; 6, DAR ANTIP: PRESENT 15; PLACE 15,0; SET 109; MESSAGE 182; DONE
	defb 004h,00fh,02eh,00fh,000h,02fh,06dh,026h,0b6h,016h,0ffh	; 64a8
; 6, _ BUENA: MESSAGE 75; DONE
	defb 026h,04bh,016h,0ffh	; 64b3
; 6, _ _: MESSAGE 7
	defb 026h,007h,0ffh	; 64b7

; ----- proceso 6: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_6:
; _ _
	defb 0ffh,0ffh,04dh,064h	; 64ba
; _ _
	defb 0ffh,0ffh,055h,064h	; 64be
; _ _
	defb 0ffh,0ffh,05dh,064h	; 64c2
; ATACA _
	defb 025h,0ffh,05fh,064h	; 64c6
; ATACA _
	defb 025h,0ffh,06bh,064h	; 64ca
; ATACA PIQUE
	defb 025h,074h,073h,064h	; 64ce
; ROMPE _
	defb 037h,0ffh,077h,064h	; 64d2
; ATACA _
	defb 025h,0ffh,07bh,064h	; 64d6
; ABRE _
	defb 01eh,0ffh,07fh,064h	; 64da
; ATACA _
	defb 025h,0ffh,08ch,064h	; 64de
; VAMON _
	defb 023h,0ffh,090h,064h	; 64e2
; SíGUE _
	defb 02ah,0ffh,094h,064h	; 64e6
; CANTA _
	defb 041h,0ffh,098h,064h	; 64ea
; _ CABRó
	defb 0ffh,03fh,09ch,064h	; 64ee
; DAME _
	defb 02bh,0ffh,0a0h,064h	; 64f2
; BEBER ANTIP
	defb 03bh,053h,0a4h,064h	; 64f6
; DAR ANTIP
	defb 030h,053h,0a8h,064h	; 64fa
; _ BUENA
	defb 0ffh,049h,0b3h,064h	; 64fe
; _ _
	defb 0ffh,0ffh,0b7h,064h	; 6502
; fin del proceso 6
	defb 000h,000h	; 6506
; 7, _ _: NOTSAME 38,67; MESSAGE 17; DONE
	defb 050h,026h,043h,026h,011h,016h,0ffh	; 6508
; 7, _ _: PARSE
	defb 049h,0ffh	; 650f
; 7, _ _: NOUN2 63; MES 48; MESSAGE 21; DONE
	defb 045h,03fh,04dh,030h,026h,015h,016h,0ffh	; 6511
; 7, DAR CABRó: MES 48; MESSAGE 21; DONE
	defb 04dh,030h,026h,015h,016h,0ffh	; 6519
; 7, _ _: MES 48
	defb 04dh,030h,0ffh	; 651f
; 7, _ DENAR: ZERO 68; NOTAT 17; NOTAT 18; MESSAGE 72; DONE
	defb 00bh,044h,001h,011h,001h,012h,026h,048h,016h,0ffh	; 6522
; 7, DAME _: PROCESS 12; DONE
	defb 04bh,00ch,016h,0ffh	; 652c
; 7, CANTA _: MESSAGE 49; MES 193; DONE
	defb 026h,031h,04dh,0c1h,016h,0ffh	; 6530
; 7, _ CABRó: CHANCE 50; MESSAGE 6; DONE
	defb 00ah,032h,026h,006h,016h,0ffh	; 6536
; 7, _ CABRó: MESSAGE 21; DONE
	defb 026h,015h,016h,0ffh	; 653c
; 7, DAR _: WHATO; LT 51,17; GT 51,1; CARRIED @51; PLACE @51,23; MESSAGE 196; DONE
	defb 064h,00fh,033h,011h,00eh,033h,001h,088h,033h,0aeh,033h,017h,026h,0c4h,016h,0ffh	; 6540
; 7, DAR _: MESSAGE 96; DONE
	defb 026h,060h,016h,0ffh	; 6550
; 7, ATACA _: MESSAGE 96; DONE
	defb 026h,060h,016h,0ffh	; 6554
; 7, VAMON CONMI: LET 33,42
	defb 033h,021h,02ah,0ffh	; 6558
; 7, VAMON _: GT 34,8; LET 33,42
	defb 00eh,022h,008h,033h,021h,02ah,0ffh	; 655c
; 7, SíGUE _: SET 74; MESSAGE 49; DONE
	defb 02fh,04ah,026h,031h,016h,0ffh	; 6563
; 7, _ _: LT 33,9; ATGT 28; MESSAGE 8; SET 74; DONE
	defb 00fh,021h,009h,002h,01ch,026h,008h,02fh,04ah,016h,0ffh	; 6569
; 7, _ _: LT 33,9; CLEAR 74; COPYFF 33,70; SET 71; MESSAGE 69; DONE
	defb 00fh,021h,009h,030h,04ah,03bh,021h,046h,02fh,047h,026h,045h,016h,0ffh	; 6574
; 7, _ BUENA: MESSAGE 75; DONE
	defb 026h,04bh,016h,0ffh	; 6582
; 7, _ _: AT 16; GT 65,8; ZERO 66; MESSAGE 70; DONE
	defb 000h,010h,00eh,041h,008h,00bh,042h,026h,046h,016h,0ffh	; 6586
; 7, _ _: AT 12; MESSAGE 74; DONE
	defb 000h,00ch,026h,04ah,016h,0ffh	; 6591
; 7, AYUDA _: AT 20; ZERO 69; MESSAGE 165; DONE
	defb 000h,014h,00bh,045h,026h,0a5h,016h,0ffh	; 6597
; 7, AYUDA _: AT 28; MESSAGE 178; DONE
	defb 000h,01ch,026h,0b2h,016h,0ffh	; 659f
; 7, AYUDA _: MESSAGE 181; DONE
	defb 026h,0b5h,016h,0ffh	; 65a5
; 7, _ _: ZERO 71; ZERO 74; MESSAGE 73; DONE
	defb 00bh,047h,00bh,04ah,026h,049h,016h,0ffh	; 65a9
; 7, _ _: MESSAGE 7
	defb 026h,007h,0ffh	; 65b1

; ----- proceso 7: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_7:
; _ _
	defb 0ffh,0ffh,008h,065h	; 65b4
; _ _
	defb 0ffh,0ffh,00fh,065h	; 65b8
; _ _
	defb 0ffh,0ffh,011h,065h	; 65bc
; DAR CABRó
	defb 030h,03fh,019h,065h	; 65c0
; _ _
	defb 0ffh,0ffh,01fh,065h	; 65c4
; _ DENAR
	defb 0ffh,043h,022h,065h	; 65c8
; DAME _
	defb 02bh,0ffh,02ch,065h	; 65cc
; CANTA _
	defb 041h,0ffh,030h,065h	; 65d0
; _ CABRó
	defb 0ffh,03fh,036h,065h	; 65d4
; _ CABRó
	defb 0ffh,03fh,03ch,065h	; 65d8
; DAR _
	defb 030h,0ffh,040h,065h	; 65dc
; DAR _
	defb 030h,0ffh,050h,065h	; 65e0
; ATACA _
	defb 025h,0ffh,054h,065h	; 65e4
; VAMON CONMI
	defb 023h,04bh,058h,065h	; 65e8
; VAMON _
	defb 023h,0ffh,05ch,065h	; 65ec
; SíGUE _
	defb 02ah,0ffh,063h,065h	; 65f0
; _ _
	defb 0ffh,0ffh,069h,065h	; 65f4
; _ _
	defb 0ffh,0ffh,074h,065h	; 65f8
; _ BUENA
	defb 0ffh,049h,082h,065h	; 65fc
; _ _
	defb 0ffh,0ffh,086h,065h	; 6600
; _ _
	defb 0ffh,0ffh,091h,065h	; 6604
; AYUDA _
	defb 029h,0ffh,097h,065h	; 6608
; AYUDA _
	defb 029h,0ffh,09fh,065h	; 660c
; AYUDA _
	defb 029h,0ffh,0a5h,065h	; 6610
; _ _
	defb 0ffh,0ffh,0a9h,065h	; 6614
; _ _
	defb 0ffh,0ffh,0b1h,065h	; 6618
; fin del proceso 7
	defb 000h,000h	; 661c
; 8, _ _: ZERO 67; DONE
	defb 00bh,043h,016h,0ffh	; 661e
; 8, _ _: NOTZERO 74; COPYFF 38,67
	defb 00ch,04ah,03bh,026h,043h,0ffh	; 6622
; 8, _ _: NOTSAME 38,67; EQ 67,20; DONE
	defb 050h,026h,043h,00dh,043h,014h,016h,0ffh	; 6628
; 8, _ _: LT 67,9; CLEAR 74; LET 67,9; DONE
	defb 00fh,043h,009h,030h,04ah,033h,043h,009h,016h,0ffh	; 6630
; 8, _ _: NOTZERO 74; ATLT 28; NOTAT 12; CHANCE 1; NEWLINE; MES 48; MES 197; CLEAR 74
	defb 00ch,04ah,003h,01ch,001h,00ch,00ah,001h,034h,04dh,030h,04dh,0c5h,030h,04ah,0ffh	; 663a
; 8, _ _: AT 28; SAME 38,67; SET 74
	defb 000h,01ch,04ch,026h,043h,02fh,04ah,0ffh	; 664a
; 8, _ _: EQ 67,28; DONE
	defb 00dh,043h,01ch,016h,0ffh	; 6652
; 8, _ _: SAME 38,67; DONE
	defb 04ch,026h,043h,016h,0ffh	; 6657
; 8, _ _: ATGT 18; ATLT 22; DONE
	defb 002h,012h,003h,016h,016h,0ffh	; 665c
; 8, _ _: ZERO 71; RANDOM 33; PROCESS 39
	defb 00bh,047h,05fh,021h,04bh,027h,0ffh	; 6662
; 8, _ _: NOTZERO 71; COPYFF 70,33
	defb 00ch,047h,03bh,046h,021h,0ffh	; 6669
; 8, _ _: CLEAR 71; MOVE 67; SET 71; ZERO 100; SAME 38,67; MESSAGE 50
	defb 030h,047h,06ah,043h,02fh,047h,00bh,064h,04ch,026h,043h,026h,032h,0ffh	; 666f

; ----- proceso 8: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_8:
; _ _
	defb 0ffh,0ffh,01eh,066h	; 667d
; _ _
	defb 0ffh,0ffh,022h,066h	; 6681
; _ _
	defb 0ffh,0ffh,028h,066h	; 6685
; _ _
	defb 0ffh,0ffh,030h,066h	; 6689
; _ _
	defb 0ffh,0ffh,03ah,066h	; 668d
; _ _
	defb 0ffh,0ffh,04ah,066h	; 6691
; _ _
	defb 0ffh,0ffh,052h,066h	; 6695
; _ _
	defb 0ffh,0ffh,057h,066h	; 6699
; _ _
	defb 0ffh,0ffh,05ch,066h	; 669d
; _ _
	defb 0ffh,0ffh,062h,066h	; 66a1
; _ _
	defb 0ffh,0ffh,069h,066h	; 66a5
; _ _
	defb 0ffh,0ffh,06fh,066h	; 66a9
; fin del proceso 8
	defb 000h,000h	; 66ad
; 9, _ _: PARSE
	defb 049h,0ffh	; 66af
; 9, DAR ROSA: CARRIED 9; PLACE 9,0; MESSAGE 118; SET 73; DONE
	defb 008h,009h,02eh,009h,000h,026h,076h,02fh,049h,016h,0ffh	; 66b1
; 9, _ _: MES 79
	defb 04dh,04fh,0ffh	; 66bc
; 9, _ CABRó: MESSAGE 21; DONE
	defb 026h,015h,016h,0ffh	; 66bf
; 9, _ _: MESSAGE 80
	defb 026h,050h,0ffh	; 66c3

; ----- proceso 9: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_9:
; _ _
	defb 0ffh,0ffh,0afh,066h	; 66c6
; DAR ROSA
	defb 030h,052h,0b1h,066h	; 66ca
; _ _
	defb 0ffh,0ffh,0bch,066h	; 66ce
; _ CABRó
	defb 0ffh,03fh,0bfh,066h	; 66d2
; _ _
	defb 0ffh,0ffh,0c3h,066h	; 66d6
; fin del proceso 9
	defb 000h,000h	; 66da
; 10, _ _: AT 10; ZERO 73; MESSAGE 204; DONE
	defb 000h,00ah,00bh,049h,026h,0cch,016h,0ffh	; 66dc
; 10, _ _: ATGT 32; ATLT 38; ZERO 111; MESSAGE 216; DONE
	defb 002h,020h,003h,026h,00bh,06fh,026h,0d8h,016h,0ffh	; 66e4
; 10, _ _: MESSAGE 82
	defb 026h,052h,0ffh	; 66ee

; ----- proceso 10: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_10:
; _ _
	defb 0ffh,0ffh,0dch,066h	; 66f1
; _ _
	defb 0ffh,0ffh,0e4h,066h	; 66f5
; _ _
	defb 0ffh,0ffh,0eeh,066h	; 66f9
; fin del proceso 10
	defb 000h,000h	; 66fd
; 11, _ _: AT 22; ZERO 67; MESSAGE 61; MES 48; MES 62; LET 67,22; DONE
	defb 000h,016h,00bh,043h,026h,03dh,04dh,030h,04dh,03eh,033h,043h,016h,016h,0ffh	; 66ff
; 11, _ _: SET 100; PROCESS 8; NOTSAME 67,38; ZERO 66; DONE
	defb 02fh,064h,04bh,008h,050h,043h,026h,00bh,042h,016h,0ffh	; 670e
; 11, _ _: NOTSAME 67,38; MES 167; DONE
	defb 050h,043h,026h,04dh,0a7h,016h,0ffh	; 6719
; 11, _ _: NOTZERO 0; ABSENT 0; MES 144; NOTZERO 66; CHANCE 70; NEWLINE; MES 44; MES 145
	defb 00ch,000h,005h,000h,04dh,090h,00ch,042h,00ah,046h,034h,04dh,02ch,04dh,091h,0ffh	; 6720
; 11, _ _: NOTZERO 0; ABSENT 0; DONE
	defb 00ch,000h,005h,000h,016h,0ffh	; 6730
; 11, _ _: ZERO 66; MES 71
	defb 00bh,042h,04dh,047h,0ffh	; 6736
; 11, _ _: NOTZERO 66; MES 166
	defb 00ch,042h,04dh,0a6h,0ffh	; 673b
; 11, _ _: ZERO 71; ZERO 74; NEWLINE; MES 48; MES 73
	defb 00bh,047h,00bh,04ah,034h,04dh,030h,04dh,049h,0ffh	; 6740

; ----- proceso 11: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_11:
; _ _
	defb 0ffh,0ffh,0ffh,066h	; 674a
; _ _
	defb 0ffh,0ffh,00eh,067h	; 674e
; _ _
	defb 0ffh,0ffh,019h,067h	; 6752
; _ _
	defb 0ffh,0ffh,020h,067h	; 6756
; _ _
	defb 0ffh,0ffh,030h,067h	; 675a
; _ _
	defb 0ffh,0ffh,036h,067h	; 675e
; _ _
	defb 0ffh,0ffh,03bh,067h	; 6762
; _ _
	defb 0ffh,0ffh,040h,067h	; 6766
; fin del proceso 11
	defb 000h,000h	; 676a
; 12, _ _: WHATO; LT 51,17; EQ 54,23; CREATE @51; MESSAGE 97; AUTOG; DONE
	defb 064h,00fh,033h,011h,00dh,036h,017h,0ach,033h,026h,061h,01fh,016h,0ffh	; 676c
; 12, _ _: MESSAGE 96
	defb 026h,060h,0ffh	; 677a

; ----- proceso 12: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_12:
; _ _
	defb 0ffh,0ffh,06ch,067h	; 677d
; _ _
	defb 0ffh,0ffh,07ah,067h	; 6781
; fin del proceso 12
	defb 000h,000h	; 6785
; 13, _ _: MESSAGE 186; PROCESS 14
	defb 026h,0bah,04bh,00eh,0ffh	; 6787

; ----- proceso 13: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_13:
; _ _
	defb 0ffh,0ffh,087h,067h	; 678c
; fin del proceso 13
	defb 000h,000h	; 6790
; 14, _ _: WINDOW 1; ANYKEY; GOTO 26; DESC
	defb 04eh,001h,018h,025h,01ah,013h,0ffh	; 6792

; ----- proceso 14: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_14:
; _ _
	defb 0ffh,0ffh,092h,067h	; 6799
; fin del proceso 14
	defb 000h,000h	; 679d
; 15, _ _: WINDOW 7; CLS
	defb 04eh,007h,01dh,0ffh	; 679f

; ----- proceso 15: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_15:
; _ _
	defb 0ffh,0ffh,09fh,067h	; 67a3
; fin del proceso 15
	defb 000h,000h	; 67a7
DATA_proceso_16:
; fin del proceso 16
	defb 000h,000h	; 67a9
DATA_proceso_17:
; fin del proceso 17
	defb 000h,000h	; 67ab
DATA_proceso_18:
; fin del proceso 18
	defb 000h,000h	; 67ad
; 19, _ _: WINDOW 1
	defb 04eh,001h,0ffh	; 67af

; ----- proceso 19: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_19:
; _ _
	defb 0ffh,0ffh,0afh,067h	; 67b2
; fin del proceso 19
	defb 000h,000h	; 67b6
DATA_proceso_20:
; fin del proceso 20
	defb 000h,000h	; 67b8
; 21, _ _: WINDOW 0; ZERO 92; DONE
	defb 04eh,000h,00bh,05ch,016h,0ffh	; 67ba
; 21, _ _: CLS; AT 20; PICTURE 19; DONE
	defb 01dh,000h,014h,054h,013h,016h,0ffh	; 67c0
; 21, _ _: AT 12; PICTURE 11; DONE
	defb 000h,00ch,054h,00bh,016h,0ffh	; 67c7
; 21, _ _: AT 41; PICTURE 40; DONE
	defb 000h,029h,054h,028h,016h,0ffh	; 67cd
; 21, _ _: PICTURE 32
	defb 054h,020h,0ffh	; 67d3

; ----- proceso 21: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_21:
; _ _
	defb 0ffh,0ffh,0bah,067h	; 67d6
; _ _
	defb 0ffh,0ffh,0c0h,067h	; 67da
; _ _
	defb 0ffh,0ffh,0c7h,067h	; 67de
; _ _
	defb 0ffh,0ffh,0cdh,067h	; 67e2
; _ _
	defb 0ffh,0ffh,0d3h,067h	; 67e6
; fin del proceso 21
	defb 000h,000h	; 67ea
; 22, _ _: WINDOW 3; PICTURE 56; WINDOW 5; PRINTAT 8,12; MESSAGE 83; PRINTAT 10,16; MESSAGE 219; PRINTAT 12,15; MESSAGE 89; PRINTAT 13,13; MESSAGE 84;
; PRINTAT 14,14; MESSAGE 90; PRINTAT 15,13; MESSAGE 85; PRINTAT 16,16; MESSAGE 91; PRINTAT 17,13; MESSAGE 87; PRINTAT 18,11; MESSAGE 86;
; PRINTAT 19,15; MESSAGE 88; PRINTAT 21,9; MESSAGE 103; ANYKEY
	defb 04eh,003h,054h,038h,04eh,005h,063h,008h,00ch,026h,053h,063h,00ah,010h,026h,0dbh	; 67ec
	defb 063h,00ch,00fh,026h,059h,063h,00dh,00dh,026h,054h,063h,00eh,00eh,026h,05ah,063h	; 67fc
	defb 00fh,00dh,026h,055h,063h,010h,010h,026h,05bh,063h,011h,00dh,026h,057h,063h,012h	; 680c
	defb 00bh,026h,056h,063h,013h,00fh,026h,058h,063h,015h,009h,026h,067h,018h,0ffh	; 681c
; 22, _ _: WINDOW 7; CLS
	defb 04eh,007h,01dh,0ffh	; 682b

; ----- proceso 22: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_22:
; _ _
	defb 0ffh,0ffh,0ech,067h	; 682f
; _ _
	defb 0ffh,0ffh,02bh,068h	; 6833
; fin del proceso 22
	defb 000h,000h	; 6837
; 23, _ _: NOTZERO 0; ABSENT 0; SYSMESS 0; DONE
	defb 00ch,000h,005h,000h,036h,000h,016h,0ffh	; 6839
; 23, _ _: CLEAR 201; LET 200,146; LET 33,1; PROCESS 24; GT 201,1; MES 162
	defb 030h,0c9h,033h,0c8h,092h,033h,021h,001h,04bh,018h,00eh,0c9h,001h,04dh,0a2h,0ffh	; 6841
; 23, _ _: EQ 201,1; MES 163
	defb 00dh,0c9h,001h,04dh,0a3h,0ffh	; 6851
; 23, _ _: MES @200; MESSAGE 160
	defb 0cdh,0c8h,026h,0a0h,0ffh	; 6857

; ----- proceso 23: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_23:
; _ _
	defb 0ffh,0ffh,039h,068h	; 685c
; _ _
	defb 0ffh,0ffh,041h,068h	; 6860
; _ _
	defb 0ffh,0ffh,051h,068h	; 6864
; _ _
	defb 0ffh,0ffh,057h,068h	; 6868
; fin del proceso 23
	defb 000h,000h	; 686c
; 24, _ _: COPYFF 38,202; MOVE 202; PROCESS 25
	defb 03bh,026h,0cah,06ah,0cah,04bh,019h,0ffh	; 686e
; 24, _ _: PLUS 33,1; LT 33,9; REDO
	defb 031h,021h,001h,00fh,021h,009h,06ch,0ffh	; 6876

; ----- proceso 24: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_24:
; _ _
	defb 0ffh,0ffh,06eh,068h	; 687e
; _ _
	defb 0ffh,0ffh,076h,068h	; 6882
; fin del proceso 24
	defb 000h,000h	; 6886
; 25, _ _: EQ 201,1; MES 159
	defb 00dh,0c9h,001h,04dh,09fh,0ffh	; 6888
; 25, _ _: GT 201,1; MES 161
	defb 00eh,0c9h,001h,04dh,0a1h,0ffh	; 688e
; 25, _ _: NOTZERO 201; MES @200
	defb 00ch,0c9h,0cdh,0c8h,0ffh	; 6894
; 25, _ _: COPYFF 33,200; PLUS 200,146; PLUS 201,1
	defb 03bh,021h,0c8h,031h,0c8h,092h,031h,0c9h,001h,0ffh	; 6899

; ----- proceso 25: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_25:
; _ _
	defb 0ffh,0ffh,088h,068h	; 68a3
; _ _
	defb 0ffh,0ffh,08eh,068h	; 68a7
; _ _
	defb 0ffh,0ffh,094h,068h	; 68ab
; _ _
	defb 0ffh,0ffh,099h,068h	; 68af
; fin del proceso 25
	defb 000h,000h	; 68b3
DATA_proceso_26:
; fin del proceso 26
	defb 000h,000h	; 68b5
; 27, _ _: WINDOW 3; PICTURE 56
	defb 04eh,003h,054h,038h,0ffh	; 68b7

; ----- proceso 27: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_27:
; _ _
	defb 0ffh,0ffh,0b7h,068h	; 68bc
; fin del proceso 27
	defb 000h,000h	; 68c0
; 28, _ _: NOTAT 30; MESSAGE 17; DONE
	defb 001h,01eh,026h,011h,016h,0ffh	; 68c2
; 28, _ _: NOTZERO 110; MESSAGE 17; DONE
	defb 00ch,06eh,026h,011h,016h,0ffh	; 68c8
; 28, _ _: PARSE
	defb 049h,0ffh	; 68ce
; 28, _ TE: EQ 97,1; SET 102; DONE
	defb 00dh,061h,001h,02fh,066h,016h,0ffh	; 68d0
; 28, _ PíO: EQ 97,2; SET 102; DONE
	defb 00dh,061h,002h,02fh,066h,016h,0ffh	; 68d7
; 28, _ LORO: EQ 97,3; SET 102; DONE
	defb 00dh,061h,003h,02fh,066h,016h,0ffh	; 68de
; 28, _ _: MES 137
	defb 04dh,089h,0ffh	; 68e5
; 28, REPET _: LT 97,4; LET 98,130; ADD 97,98; MES @98; MESSAGE 134; LET 6,6; DONE
	defb 00fh,061h,004h,033h,062h,082h,047h,061h,062h,0cdh,062h,026h,086h,033h,006h,006h	; 68e8
	defb 016h,0ffh	; 68f8
; 28, _ CABRó: MESSAGE 21; DONE
	defb 026h,015h,016h,0ffh	; 68fa
; 28, _ BUENA: MESSAGE 75; DONE
	defb 026h,04bh,016h,0ffh	; 68fe
; 28, AYUDA _: MESSAGE 177; DONE
	defb 026h,0b1h,016h,0ffh	; 6902
; 28, _ _: ZERO 102; MESSAGE 208; DONE
	defb 00bh,066h,026h,0d0h,016h,0ffh	; 6906
; 28, _ _: MESSAGE 7
	defb 026h,007h,0ffh	; 690c

; ----- proceso 28: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_28:
; _ _
	defb 0ffh,0ffh,0c2h,068h	; 690f
; _ _
	defb 0ffh,0ffh,0c8h,068h	; 6913
; _ _
	defb 0ffh,0ffh,0ceh,068h	; 6917
; _ TE
	defb 0ffh,055h,0d0h,068h	; 691b
; _ PíO
	defb 0ffh,056h,0d7h,068h	; 691f
; _ LORO
	defb 0ffh,057h,0deh,068h	; 6923
; _ _
	defb 0ffh,0ffh,0e5h,068h	; 6927
; REPET _
	defb 035h,0ffh,0e8h,068h	; 692b
; _ CABRó
	defb 0ffh,03fh,0fah,068h	; 692f
; _ BUENA
	defb 0ffh,049h,0feh,068h	; 6933
; AYUDA _
	defb 029h,0ffh,002h,069h	; 6937
; _ _
	defb 0ffh,0ffh,006h,069h	; 693b
; _ _
	defb 0ffh,0ffh,00ch,069h	; 693f
; fin del proceso 28
	defb 000h,000h	; 6943
; 29, _ _: NOTAT 42; MESSAGE 17; DONE
	defb 001h,02ah,026h,011h,016h,0ffh	; 6945
; 29, _ _: MES 130; PARSE
	defb 04dh,082h,049h,0ffh	; 694b
; 29, _ CABRó: MESSAGE 21; DONE
	defb 026h,015h,016h,0ffh	; 694f
; 29, _ BUENA: MESSAGE 75; DONE
	defb 026h,04bh,016h,0ffh	; 6953
; 29, _ _: MESSAGE 187
	defb 026h,0bbh,0ffh	; 6957

; ----- proceso 29: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_29:
; _ _
	defb 0ffh,0ffh,045h,069h	; 695a
; _ _
	defb 0ffh,0ffh,04bh,069h	; 695e
; _ CABRó
	defb 0ffh,03fh,04fh,069h	; 6962
; _ BUENA
	defb 0ffh,049h,053h,069h	; 6966
; _ _
	defb 0ffh,0ffh,057h,069h	; 696a
; fin del proceso 29
	defb 000h,000h	; 696e
; 30, _ _: NOTZERO 109; MESSAGE 138; ANYKEY; CLS; MESSAGE 209; ANYKEY; GOTO 33; DESC
	defb 00ch,06dh,026h,08ah,018h,01dh,026h,0d1h,018h,025h,021h,013h,0ffh	; 6970
; 30, _ _: MESSAGE 139; MESSAGE 224; PROCESS 14
	defb 026h,08bh,026h,0e0h,04bh,00eh,0ffh	; 697d

; ----- proceso 30: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_30:
; _ _
	defb 0ffh,0ffh,070h,069h	; 6984
; _ _
	defb 0ffh,0ffh,07dh,069h	; 6988
; fin del proceso 30
	defb 000h,000h	; 698c
; 31, _ _: ZERO 110; NOTZERO 97; ZERO 102; ZERO 6; NEWLINE; MES 137; MESSAGE 135; SET 110; DONE
	defb 00bh,06eh,00ch,061h,00bh,066h,00bh,006h,034h,04dh,089h,026h,087h,02fh,06eh,016h	; 698e
	defb 0ffh	; 699e
; 31, _ _: NOTZERO 102; LT 97,4; PLUS 97,1; NEWLINE; MES 137; GT 97,1; LT 97,4; MESSAGE 136; ANYKEY; CLS; MES 137
	defb 00ch,066h,00fh,061h,004h,031h,061h,001h,034h,04dh,089h,00eh,061h,001h,00fh,061h	; 699f
	defb 004h,026h,088h,018h,01dh,04dh,089h,0ffh	; 69af
; 31, _ _: NOTZERO 102; LT 97,4; LET 98,130; ADD 97,98; MES @98; MESSAGE 134; LET 6,6; CLEAR 102; DONE
	defb 00ch,066h,00fh,061h,004h,033h,062h,082h,047h,061h,062h,0cdh,062h,026h,086h,033h	; 69b7
	defb 006h,006h,030h,066h,016h,0ffh	; 69c7
; 31, _ _: NOTZERO 102; ZERO 109; ISAT 15,252; MESSAGE 140; CREATE 15; ZERO 109; SET 102
	defb 00ch,066h,00bh,06dh,037h,00fh,0fch,026h,08ch,02ch,00fh,00bh,06dh,02fh,066h,0ffh	; 69cd

; ----- proceso 31: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_31:
; _ _
	defb 0ffh,0ffh,08eh,069h	; 69dd
; _ _
	defb 0ffh,0ffh,09fh,069h	; 69e1
; _ _
	defb 0ffh,0ffh,0b7h,069h	; 69e5
; _ _
	defb 0ffh,0ffh,0cdh,069h	; 69e9
; fin del proceso 31
	defb 000h,000h	; 69ed
; 32, _ _: WORN 8; MESSAGE 157; MESSAGE 224; PROCESS 14
	defb 006h,008h,026h,09dh,026h,0e0h,04bh,00eh,0ffh	; 69ef
; 32, _ _: ZERO 96; ANYKEY; CLS; SET 96; MES 129; MESSAGE 187; LET 6,6; DONE
	defb 00bh,060h,018h,01dh,02fh,060h,04dh,081h,026h,0bbh,033h,006h,006h,016h,0ffh	; 69f8
; 32, _ _: ZERO 6; NEWLINE; PROCESS 30
	defb 00bh,006h,034h,04bh,01eh,0ffh	; 6a07

; ----- proceso 32: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_32:
; _ _
	defb 0ffh,0ffh,0efh,069h	; 6a0d
; _ _
	defb 0ffh,0ffh,0f8h,069h	; 6a11
; _ _
	defb 0ffh,0ffh,007h,06ah	; 6a15
; fin del proceso 32
	defb 000h,000h	; 6a19
; 33, _ _: PLUS 65,1; EQ 65,2; MESSAGE 38
	defb 031h,041h,001h,00dh,041h,002h,026h,026h,0ffh	; 6a1b
; 33, _ _: EQ 65,3; MESSAGE 39; WINDOW 0; PICTURE 23; WINDOW 1
	defb 00dh,041h,003h,026h,027h,04eh,000h,054h,017h,04eh,001h,0ffh	; 6a24
; 33, _ _: EQ 65,7; MESSAGE 40
	defb 00dh,041h,007h,026h,028h,0ffh	; 6a30
; 33, _ _: EQ 65,8; MESSAGE 41; WINDOW 0; PICTURE 11; WINDOW 1
	defb 00dh,041h,008h,026h,029h,04eh,000h,054h,00bh,04eh,001h,0ffh	; 6a36

; ----- proceso 33: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_33:
; _ _
	defb 0ffh,0ffh,01bh,06ah	; 6a42
; _ _
	defb 0ffh,0ffh,024h,06ah	; 6a46
; _ _
	defb 0ffh,0ffh,030h,06ah	; 6a4a
; _ _
	defb 0ffh,0ffh,036h,06ah	; 6a4e
; fin del proceso 33
	defb 000h,000h	; 6a52
DATA_proceso_34:
; fin del proceso 34
	defb 000h,000h	; 6a54
; 35, _ _: WINDOW 2; MODE 2; WINAT 22,0; WINSIZE 4,80; CLS; WINDOW 1; WINAT 15,0; WINSIZE 8,80; CLS; WINDOW 0; WINAT 0,0; WINSIZE 40,31; CLS
	defb 04eh,002h,051h,002h,052h,016h,000h,06bh,004h,050h,01dh,04eh,001h,052h,00fh,000h	; 6a56
	defb 06bh,008h,050h,01dh,04eh,000h,052h,000h,000h,06bh,028h,01fh,01dh,0ffh	; 6a66

; ----- proceso 35: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_35:
; _ _
	defb 0ffh,0ffh,056h,06ah	; 6a74
; fin del proceso 35
	defb 000h,000h	; 6a78
; 36, _ _: WINDOW 0; CLS
	defb 04eh,000h,01dh,0ffh	; 6a7a
; 36, _ _: PROCESS 35
	defb 04bh,023h,0ffh	; 6a7e

; ----- proceso 36: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_36:
; _ _
	defb 0ffh,0ffh,07ah,06ah	; 6a81
; _ _
	defb 0ffh,0ffh,07eh,06ah	; 6a85
; fin del proceso 36
	defb 000h,000h	; 6a89
; 37, _ _: ZERO 115; MES 211; MESSAGE 212; DONE
	defb 00bh,073h,04dh,0d3h,026h,0d4h,016h,0ffh	; 6a8b
; 37, _ _: GOTO 41; DESC
	defb 025h,029h,013h,0ffh	; 6a93

; ----- proceso 37: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_37:
; _ _
	defb 0ffh,0ffh,08bh,06ah	; 6a97
; _ _
	defb 0ffh,0ffh,093h,06ah	; 6a9b
; fin del proceso 37
	defb 000h,000h	; 6a9f
DATA_proceso_38:
; fin del proceso 38
	defb 000h,000h	; 6aa1
; 39, _ _: GT 33,7; MINUS 33,8; REDO
	defb 00eh,021h,007h,032h,021h,008h,06ch,0ffh	; 6aa3
; 39, _ _: PLUS 33,1
	defb 031h,021h,001h,0ffh	; 6aab

; ----- proceso 39: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_39:
; _ _
	defb 0ffh,0ffh,0a3h,06ah	; 6aaf
; _ _
	defb 0ffh,0ffh,0abh,06ah	; 6ab3
; fin del proceso 39
	defb 000h,000h	; 6ab7

; ===== LOS PROCESOS =====
DATA_procesos:
; donde empieza cada uno
	defw 05853h,05d8ch,05f4eh,06266h,06409h,06443h,064bah,065b4h	; 6ab9
	defw 0667dh,066c6h,066f1h,0674ah,0677dh,0678ch,06799h,067a3h	; 6ac9
	defw 067a9h,067abh,067adh,067b2h,067b8h,067d6h,0682fh,0685ch	; 6ad9
	defw 0687eh,068a3h,068b5h,068bch,0690fh,0695ah,06984h,069ddh	; 6ae9
	defw 06a0dh,06a42h,06a54h,06a74h,06a81h,06a97h,06aa1h,06aafh	; 6af9
