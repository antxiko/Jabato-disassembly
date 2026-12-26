; ==========================================================================
; JABATO - MSX (Dinamic) - la base de datos de la segunda parte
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
; cuantos hay: objetos 17, localidades 56, mensajes 228, mensajes del sistema 63 y procesos 42
	defb 011h,038h,0e4h,03fh,02ah	; 0103
; donde esta: letras
	defw 00924h	; 0108
; donde esta: procesos
	defw 06ebeh	; 010a
; donde esta: textos de objetos
	defw 048c6h	; 010c
; donde esta: textos de localidades
	defw 0538fh	; 010e
; donde esta: textos de mensajes
	defw 045f1h	; 0110
; donde esta: textos de sistema
	defw 00dbah	; 0112
; donde esta: conexiones
	defw 05513h	; 0114
; donde esta: vocabulario
	defw 00120h	; 0116
; donde esta: donde
	defw 055b6h	; 0118
; donde esta: nombres
	defw 05583h	; 011a
; donde esta: pesos
	defw 055a5h	; 011c
; donde esta: el final
	defw 06f12h	; 011e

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
; ACOMP: verbo 60
	defb 0beh,0bch,0b0h,0b2h,0afh,03ch,000h	; 014a
; AD: nombre 108
	defb 0beh,0bbh,0dfh,0dfh,0dfh,06ch,002h	; 0151
; ADELA: nombre 1
	defb 0beh,0bbh,0bah,0b3h,0beh,001h,002h	; 0158
; ADOQU: nombre 101
	defb 0beh,0bbh,0b0h,0aeh,0aah,065h,002h	; 015f
; AGUA: nombre 123
	defb 0beh,0b8h,0aah,0beh,0dfh,07bh,002h	; 0166
; ALDAB: nombre 107
	defb 0beh,0b3h,0bbh,0beh,0bdh,06bh,002h	; 016d
; ALEJA: nombre 104
	defb 0beh,0b3h,0bah,0b5h,0beh,068h,002h	; 0174
; ALLí: verbo 52
	defb 0beh,0b3h,0b3h,0e8h,0dfh,034h,000h	; 017b
; ALLI: verbo 52
	defb 0beh,0b3h,0b3h,0b6h,0dfh,034h,000h	; 0182
; ANCIA: nombre 106
	defb 0beh,0b1h,0bch,0b6h,0beh,06ah,002h	; 0189
; ANILL: nombre 79
	defb 0beh,0b1h,0b6h,0b3h,0b3h,04fh,002h	; 0190
; ANK: nombre 105
	defb 0beh,0b1h,0b4h,0dfh,0dfh,069h,002h	; 0197
; ANTIP: nombre 83
	defb 0beh,0b1h,0abh,0b6h,0afh,053h,002h	; 019e
; ANTOR: nombre 50
	defb 0beh,0b1h,0abh,0b0h,0adh,032h,002h	; 01a5
; APAGA: verbo 39
	defb 0beh,0afh,0beh,0b8h,0beh,027h,000h	; 01ac
; APAGO: verbo 39
	defb 0beh,0afh,0beh,0b8h,0b0h,027h,000h	; 01b3
; ARRAN: verbo 15
	defb 0beh,0adh,0adh,0beh,0b1h,00fh,000h	; 01ba
; ARRIB: verbo 5
	defb 0beh,0adh,0adh,0b6h,0bdh,005h,000h	; 01c1
; ARROJ: verbo 33
	defb 0beh,0adh,0adh,0b0h,0b5h,021h,000h	; 01c8
; ATACA: verbo 37
	defb 0beh,0abh,0beh,0bch,0beh,025h,000h	; 01cf
; ATACO: verbo 37
	defb 0beh,0abh,0beh,0bch,0b0h,025h,000h	; 01d6
; AYUDA: verbo 41
	defb 0beh,0a6h,0aah,0bbh,0beh,029h,000h	; 01dd
; BAILA: verbo 66
	defb 0bdh,0beh,0b6h,0b3h,0beh,042h,000h	; 01e4
; BAILO: verbo 66
	defb 0bdh,0beh,0b6h,0b3h,0b0h,042h,000h	; 01eb
; BAJAR: verbo 6
	defb 0bdh,0beh,0b5h,0beh,0adh,006h,000h	; 01f2
; BAJO: verbo 6
	defb 0bdh,0beh,0b5h,0b0h,0dfh,006h,000h	; 01f9
; BARCA: nombre 100
	defb 0bdh,0beh,0adh,0bch,0beh,064h,002h	; 0200
; BARQU: nombre 125
	defb 0bdh,0beh,0adh,0aeh,0aah,07dh,002h	; 0207
; BEBER: verbo 58
	defb 0bdh,0bah,0bdh,0bah,0adh,03ah,000h	; 020e
; BEBO: verbo 58
	defb 0bdh,0bah,0bdh,0b0h,0dfh,03ah,000h	; 0215
; BESAR: verbo 49
	defb 0bdh,0bah,0ach,0beh,0adh,031h,000h	; 021c
; BESO: verbo 49
	defb 0bdh,0bah,0ach,0b0h,0dfh,031h,000h	; 0223
; BOCA: nombre 130
	defb 0bdh,0b0h,0bch,0beh,0dfh,082h,002h	; 022a
; BOTEL: nombre 123
	defb 0bdh,0b0h,0abh,0bah,0b3h,07bh,002h	; 0231
; BUENA: nombre 73
	defb 0bdh,0aah,0bah,0b1h,0beh,049h,002h	; 0238
; BUENO: nombre 73
	defb 0bdh,0aah,0bah,0b1h,0b0h,049h,002h	; 023f
; CABRó: nombre 63
	defb 0bch,0beh,0bdh,0adh,0e7h,03fh,002h	; 0246
; CABRO: nombre 63
	defb 0bch,0beh,0bdh,0adh,0b0h,03fh,002h	; 024d
; CADáV: nombre 58
	defb 0bch,0beh,0bbh,0eah,0a9h,03ah,002h	; 0254
; CADAV: nombre 58
	defb 0bch,0beh,0bbh,0beh,0a9h,03ah,002h	; 025b
; CADEN: nombre 136
	defb 0bch,0beh,0bbh,0bah,0b1h,088h,002h	; 0262
; CANTA: verbo 66
	defb 0bch,0beh,0b1h,0abh,0beh,042h,000h	; 0269
; CANTO: verbo 66
	defb 0bch,0beh,0b1h,0abh,0b0h,042h,000h	; 0270
; CARGA: verbo 26
	defb 0bch,0beh,0adh,0b8h,0beh,01ah,000h	; 0277
; CARGO: verbo 26
	defb 0bch,0beh,0adh,0b8h,0b0h,01ah,000h	; 027e
; CARTO: nombre 120
	defb 0bch,0beh,0adh,0abh,0b0h,078h,002h	; 0285
; CATAF: nombre 128
	defb 0bch,0beh,0abh,0beh,0b9h,080h,002h	; 028c
; CAVAR: verbo 64
	defb 0bch,0beh,0a9h,0beh,0adh,040h,000h	; 0293
; CAVO: verbo 64
	defb 0bch,0beh,0a9h,0b0h,0dfh,040h,000h	; 029a
; CAZAR: verbo 15
	defb 0bch,0beh,0a5h,0beh,0adh,00fh,000h	; 02a1
; CAZO: verbo 15
	defb 0bch,0beh,0a5h,0b0h,0dfh,00fh,000h	; 02a8
; CERRA: verbo 31
	defb 0bch,0bah,0adh,0adh,0beh,01fh,000h	; 02af
; CESAR: nombre 102
	defb 0bch,0bah,0ach,0beh,0adh,066h,002h	; 02b6
; CHATS: nombre 67
	defb 0bch,0b7h,0beh,0abh,0ach,043h,002h	; 02bd
; CHISQ: nombre 72
	defb 0bch,0b7h,0b6h,0ach,0aeh,048h,002h	; 02c4
; CIERR: verbo 31
	defb 0bch,0b6h,0bah,0adh,0adh,01fh,000h	; 02cb
; CINTU: nombre 57
	defb 0bch,0b6h,0b1h,0abh,0aah,039h,002h	; 02d2
; CLAUD: nombre 114
	defb 0bch,0b3h,0beh,0aah,0bbh,072h,002h	; 02d9
; COÑO: nombre 63
	defb 0bch,0b0h,0e4h,0b0h,0dfh,03fh,002h	; 02e0
; COCOD: nombre 127
	defb 0bch,0b0h,0bch,0b0h,0bbh,07fh,002h	; 02e7
; COGE: verbo 15
	defb 0bch,0b0h,0b8h,0bah,0dfh,00fh,000h	; 02ee
; COGER: verbo 15
	defb 0bch,0b0h,0b8h,0bah,0adh,00fh,000h	; 02f5
; COJO: verbo 15
	defb 0bch,0b0h,0b5h,0b0h,0dfh,00fh,000h	; 02fc
; COMPR: verbo 34
	defb 0bch,0b0h,0b2h,0afh,0adh,022h,000h	; 0303
; CONMI: nombre 75
	defb 0bch,0b0h,0b1h,0b2h,0b6h,04bh,002h	; 030a
; CONTA: verbo 29
	defb 0bch,0b0h,0b1h,0abh,0beh,01dh,000h	; 0311
; CONTE: verbo 29
	defb 0bch,0b0h,0b1h,0abh,0bah,01dh,000h	; 0318
; CRIA: nombre 109
	defb 0bch,0adh,0b6h,0beh,0dfh,06dh,002h	; 031f
; CUENT: verbo 29
	defb 0bch,0aah,0bah,0b1h,0abh,01dh,000h	; 0326
; CULO: nombre 63
	defb 0bch,0aah,0b3h,0b0h,0dfh,03fh,002h	; 032d
; DóNDE: verbo 52
	defb 0bbh,0e7h,0b1h,0bbh,0bah,034h,000h	; 0334
; DAME: verbo 43
	defb 0bbh,0beh,0b2h,0bah,0dfh,02bh,000h	; 033b
; DAR: verbo 48
	defb 0bbh,0beh,0adh,0dfh,0dfh,030h,000h	; 0342
; DARLE: verbo 48
	defb 0bbh,0beh,0adh,0b3h,0bah,030h,000h	; 0349
; DECIR: verbo 29
	defb 0bbh,0bah,0bch,0b6h,0adh,01dh,000h	; 0350
; DEJA: verbo 16
	defb 0bbh,0bah,0b5h,0beh,0dfh,010h,000h	; 0357
; DEJAM: verbo 16
	defb 0bbh,0bah,0b5h,0beh,0b2h,010h,000h	; 035e
; DEJAR: verbo 16
	defb 0bbh,0bah,0b5h,0beh,0adh,010h,000h	; 0365
; DEJO: verbo 16
	defb 0bbh,0bah,0b5h,0b0h,0dfh,010h,000h	; 036c
; DELAN: nombre 1
	defb 0bbh,0bah,0b3h,0beh,0b1h,001h,002h	; 0373
; DENTR: preposicion 253
	defb 0bbh,0bah,0b1h,0abh,0adh,0fdh,004h	; 037a
; DEREC: nombre 3
	defb 0bbh,0bah,0adh,0bah,0bch,003h,002h	; 0381
; DES: verbo 43
	defb 0bbh,0bah,0ach,0dfh,0dfh,02bh,000h	; 0388
; DIGO: verbo 29
	defb 0bbh,0b6h,0b8h,0b0h,0dfh,01dh,000h	; 038f
; DINER: nombre 67
	defb 0bbh,0b6h,0b1h,0bah,0adh,043h,002h	; 0396
; DONDE: verbo 52
	defb 0bbh,0b0h,0b1h,0bbh,0bah,034h,000h	; 039d
; DORMI: verbo 40
	defb 0bbh,0b0h,0adh,0b2h,0b6h,028h,000h	; 03a4
; DOY: verbo 48
	defb 0bbh,0b0h,0a6h,0dfh,0dfh,030h,000h	; 03ab
; DUERM: verbo 40
	defb 0bbh,0aah,0bah,0adh,0b2h,028h,000h	; 03b2
; E: nombre 3
	defb 0bah,0dfh,0dfh,0dfh,0dfh,003h,002h	; 03b9
; ECHAR: verbo 21
	defb 0bah,0bch,0b7h,0beh,0adh,015h,000h	; 03c0
; ECHO: verbo 21
	defb 0bah,0bch,0b7h,0b0h,0dfh,015h,000h	; 03c7
; ELLO: pronombre 1
	defb 0bah,0b3h,0b3h,0b0h,0dfh,001h,006h	; 03ce
; ENCEN: verbo 38
	defb 0bah,0b1h,0bch,0bah,0b1h,026h,000h	; 03d5
; ENCIE: verbo 38
	defb 0bah,0b1h,0bch,0b6h,0bah,026h,000h	; 03dc
; ENTON: conjuncion 254
	defb 0bah,0b1h,0abh,0b0h,0b1h,0feh,005h	; 03e3
; ENTRA: verbo 7
	defb 0bah,0b1h,0abh,0adh,0beh,007h,000h	; 03ea
; ENTRO: verbo 7
	defb 0bah,0b1h,0abh,0adh,0b0h,007h,000h	; 03f1
; ESCAR: nombre 119
	defb 0bah,0ach,0bch,0beh,0adh,077h,002h	; 03f8
; ESPAD: nombre 135
	defb 0bah,0ach,0afh,0beh,0bbh,087h,002h	; 03ff
; ESPER: verbo 40
	defb 0bah,0ach,0afh,0bah,0adh,028h,000h	; 0406
; ESTAT: nombre 129
	defb 0bah,0ach,0abh,0beh,0abh,081h,002h	; 040d
; ESTE: nombre 3
	defb 0bah,0ach,0abh,0bah,0dfh,003h,002h	; 0414
; EX: verbo 20
	defb 0bah,0a7h,0dfh,0dfh,0dfh,014h,000h	; 041b
; EXAM: verbo 20
	defb 0bah,0a7h,0beh,0b2h,0dfh,014h,000h	; 0422
; EXAMI: verbo 20
	defb 0bah,0a7h,0beh,0b2h,0b6h,014h,000h	; 0429
; FIDEO: nombre 66
	defb 0b9h,0b6h,0bbh,0bah,0b0h,042h,002h	; 0430
; FIN: verbo 19
	defb 0b9h,0b6h,0b1h,0dfh,0dfh,013h,000h	; 0437
; FRETH: nombre 133
	defb 0b9h,0adh,0bah,0abh,0b7h,085h,002h	; 043e
; GéNER: nombre 138
	defb 0b8h,0e9h,0b1h,0bah,0adh,08ah,002h	; 0445
; GENER: nombre 138
	defb 0b8h,0bah,0b1h,0bah,0adh,08ah,002h	; 044c
; GENTE: nombre 112
	defb 0b8h,0bah,0b1h,0abh,0bah,070h,002h	; 0453
; GILIP: nombre 63
	defb 0b8h,0b6h,0b3h,0b6h,0afh,03fh,002h	; 045a
; GOLPE: verbo 37
	defb 0b8h,0b0h,0b3h,0afh,0bah,025h,000h	; 0461
; GRABA: verbo 25
	defb 0b8h,0adh,0beh,0bdh,0beh,019h,000h	; 0468
; GRABO: verbo 25
	defb 0b8h,0adh,0beh,0bdh,0b0h,019h,000h	; 046f
; GRACI: nombre 131
	defb 0b8h,0adh,0beh,0bch,0b6h,083h,002h	; 0476
; GRAND: nombre 116
	defb 0b8h,0adh,0beh,0b1h,0bbh,074h,002h	; 047d
; GRITA: verbo 32
	defb 0b8h,0adh,0b6h,0abh,0beh,020h,000h	; 0484
; GRITO: verbo 32
	defb 0b8h,0adh,0b6h,0abh,0b0h,020h,000h	; 048b
; HABIT: nombre 80
	defb 0b7h,0beh,0bdh,0b6h,0abh,050h,002h	; 0492
; HABLA: verbo 29
	defb 0b7h,0beh,0bdh,0b3h,0beh,01dh,000h	; 0499
; HABLO: nombre 52
	defb 0b7h,0beh,0bdh,0b3h,0b0h,034h,002h	; 04a0
; HEBIL: nombre 57
	defb 0b7h,0bah,0bdh,0b6h,0b3h,039h,002h	; 04a7
; HOLA: nombre 73
	defb 0b7h,0b0h,0b3h,0beh,0dfh,049h,002h	; 04ae
; HUEVO: nombre 63
	defb 0b7h,0aah,0bah,0a9h,0b0h,03fh,002h	; 04b5
; I: verbo 17
	defb 0b6h,0dfh,0dfh,0dfh,0dfh,011h,000h	; 04bc
; IDIOT: nombre 63
	defb 0b6h,0bbh,0b6h,0b0h,0abh,03fh,002h	; 04c3
; IMBEC: nombre 63
	defb 0b6h,0b2h,0bdh,0bah,0bch,03fh,002h	; 04ca
; INCLI: verbo 56
	defb 0b6h,0b1h,0bch,0b3h,0b6h,038h,000h	; 04d1
; INEXE: nombre 132
	defb 0b6h,0b1h,0bah,0a7h,0bah,084h,002h	; 04d8
; INSUL: verbo 45
	defb 0b6h,0b1h,0ach,0aah,0b3h,02dh,000h	; 04df
; INTER: preposicion 253
	defb 0b6h,0b1h,0abh,0bah,0adh,0fdh,004h	; 04e6
; INTRO: verbo 23
	defb 0b6h,0b1h,0abh,0adh,0b0h,017h,000h	; 04ed
; INVEN: verbo 17
	defb 0b6h,0b1h,0a9h,0bah,0b1h,011h,000h	; 04f4
; IR: verbo 52
	defb 0b6h,0adh,0dfh,0dfh,0dfh,034h,000h	; 04fb
; IRME: verbo 52
	defb 0b6h,0adh,0b2h,0bah,0dfh,034h,000h	; 0502
; IZQUI: nombre 4
	defb 0b6h,0a5h,0aeh,0aah,0b6h,004h,002h	; 0509
; JABAT: nombre 108
	defb 0b5h,0beh,0bdh,0beh,0abh,06ch,002h	; 0510
; JILIP: nombre 63
	defb 0b5h,0b6h,0b3h,0b6h,0afh,03fh,002h	; 0517
; JODER: nombre 63
	defb 0b5h,0b0h,0bbh,0bah,0adh,03fh,002h	; 051e
; JODES: nombre 63
	defb 0b5h,0b0h,0bbh,0bah,0ach,03fh,002h	; 0525
; KEFRE: nombre 117
	defb 0b4h,0bah,0b9h,0adh,0bah,075h,002h	; 052c
; KEOPS: nombre 116
	defb 0b4h,0bah,0b0h,0afh,0ach,074h,002h	; 0533
; KEPHE: nombre 115
	defb 0b4h,0bah,0afh,0b7h,0bah,073h,002h	; 053a
; LANZA: verbo 33
	defb 0b3h,0beh,0b1h,0a5h,0beh,021h,000h	; 0541
; LANZO: verbo 33
	defb 0b3h,0beh,0b1h,0a5h,0b0h,021h,000h	; 0548
; LEVAN: verbo 54
	defb 0b3h,0bah,0a9h,0beh,0b1h,036h,000h	; 054f
; LIBER: verbo 16
	defb 0b3h,0b6h,0bdh,0bah,0adh,010h,000h	; 0556
; LIRA: nombre 126
	defb 0b3h,0b6h,0adh,0beh,0dfh,07eh,002h	; 055d
; LLAMA: verbo 32
	defb 0b3h,0b3h,0beh,0b2h,0beh,020h,000h	; 0564
; LLAMO: verbo 32
	defb 0b3h,0b3h,0beh,0b2h,0b0h,020h,000h	; 056b
; LLEGA: verbo 52
	defb 0b3h,0b3h,0bah,0b8h,0beh,034h,000h	; 0572
; LLEVA: verbo 60
	defb 0b3h,0b3h,0bah,0a9h,0beh,03ch,000h	; 0579
; LLEVO: verbo 17
	defb 0b3h,0b3h,0bah,0a9h,0b0h,011h,000h	; 0580
; LOAD: verbo 26
	defb 0b3h,0b0h,0beh,0bbh,0dfh,01ah,000h	; 0587
; LOSA: nombre 128
	defb 0b3h,0b0h,0ach,0beh,0dfh,080h,002h	; 058e
; LOXIK: nombre 137
	defb 0b3h,0b0h,0a7h,0b6h,0b4h,089h,002h	; 0595
; LUCHA: verbo 37
	defb 0b3h,0aah,0bch,0b7h,0beh,025h,000h	; 059c
; LUCHO: verbo 37
	defb 0b3h,0aah,0bch,0b7h,0b0h,025h,000h	; 05a3
; LUEGO: conjuncion 254
	defb 0b3h,0aah,0bah,0b8h,0b0h,0feh,005h	; 05aa
; M: verbo 18
	defb 0b2h,0dfh,0dfh,0dfh,0dfh,012h,000h	; 05b1
; MARCA: nombre 134
	defb 0b2h,0beh,0adh,0bch,0beh,086h,002h	; 05b8
; MARTT: nombre 110
	defb 0b2h,0beh,0adh,0abh,0abh,06eh,002h	; 05bf
; MATA: verbo 37
	defb 0b2h,0beh,0abh,0beh,0dfh,025h,000h	; 05c6
; MATAR: verbo 37
	defb 0b2h,0beh,0abh,0beh,0adh,025h,000h	; 05cd
; MATO: verbo 37
	defb 0b2h,0beh,0abh,0b0h,0dfh,025h,000h	; 05d4
; MECHE: nombre 72
	defb 0b2h,0bah,0bch,0b7h,0bah,048h,002h	; 05db
; MENEA: verbo 57
	defb 0b2h,0bah,0b1h,0bah,0beh,039h,000h	; 05e2
; MENEO: verbo 57
	defb 0b2h,0bah,0b1h,0bah,0b0h,039h,000h	; 05e9
; MERCA: nombre 138
	defb 0b2h,0bah,0adh,0bch,0beh,08ah,002h	; 05f0
; METER: verbo 23
	defb 0b2h,0bah,0abh,0bah,0adh,017h,000h	; 05f7
; METO: verbo 23
	defb 0b2h,0bah,0abh,0b0h,0dfh,017h,000h	; 05fe
; MICER: nombre 117
	defb 0b2h,0b6h,0bch,0bah,0adh,075h,002h	; 0605
; MIRAR: verbo 18
	defb 0b2h,0b6h,0adh,0beh,0adh,012h,000h	; 060c
; MIRO: verbo 18
	defb 0b2h,0b6h,0adh,0b0h,0dfh,012h,000h	; 0613
; MOMIA: nombre 58
	defb 0b2h,0b0h,0b2h,0b6h,0beh,03ah,002h	; 061a
; MONED: nombre 67
	defb 0b2h,0b0h,0b1h,0bah,0bbh,043h,002h	; 0621
; MORON: nombre 103
	defb 0b2h,0b0h,0adh,0b0h,0b1h,067h,002h	; 0628
; MOSTR: verbo 67
	defb 0b2h,0b0h,0ach,0abh,0adh,043h,000h	; 062f
; MOVER: verbo 57
	defb 0b2h,0b0h,0a9h,0bah,0adh,039h,000h	; 0636
; MUERT: nombre 58
	defb 0b2h,0aah,0bah,0adh,0abh,03ah,002h	; 063d
; MUEST: verbo 67
	defb 0b2h,0aah,0bah,0ach,0abh,043h,000h	; 0644
; MUEVE: verbo 57
	defb 0b2h,0aah,0bah,0a9h,0bah,039h,000h	; 064b
; MUEVO: verbo 57
	defb 0b2h,0aah,0bah,0a9h,0b0h,039h,000h	; 0652
; N: nombre 1
	defb 0b1h,0dfh,0dfh,0dfh,0dfh,001h,002h	; 0659
; NADA: verbo 65
	defb 0b1h,0beh,0bbh,0beh,0dfh,041h,000h	; 0660
; NADAR: verbo 65
	defb 0b1h,0beh,0bbh,0beh,0adh,041h,000h	; 0667
; NADO: verbo 65
	defb 0b1h,0beh,0bbh,0b0h,0dfh,041h,000h	; 066e
; NOMBR: verbo 32
	defb 0b1h,0b0h,0b2h,0bdh,0adh,020h,000h	; 0675
; NORTE: nombre 1
	defb 0b1h,0b0h,0adh,0abh,0bah,001h,002h	; 067c
; O: nombre 4
	defb 0b0h,0dfh,0dfh,0dfh,0dfh,004h,002h	; 0683
; OESTE: nombre 4
	defb 0b0h,0bah,0ach,0abh,0bah,004h,002h	; 068a
; PADRE: nombre 63
	defb 0afh,0beh,0bbh,0adh,0bah,03fh,002h	; 0691
; PAGAR: verbo 34
	defb 0afh,0beh,0b8h,0beh,0adh,022h,000h	; 0698
; PAGO: verbo 34
	defb 0afh,0beh,0b8h,0b0h,0dfh,022h,000h	; 069f
; PALA: nombre 121
	defb 0afh,0beh,0b3h,0beh,0dfh,079h,002h	; 06a6
; PALIZ: nombre 63
	defb 0afh,0beh,0b3h,0b6h,0a5h,03fh,002h	; 06ad
; PEDIR: verbo 43
	defb 0afh,0bah,0bbh,0b6h,0adh,02bh,000h	; 06b4
; PEQUE: nombre 117
	defb 0afh,0bah,0aeh,0aah,0bah,075h,002h	; 06bb
; PETAC: nombre 51
	defb 0afh,0bah,0abh,0beh,0bch,033h,002h	; 06c2
; PIDO: verbo 43
	defb 0afh,0b6h,0bbh,0b0h,0dfh,02bh,000h	; 06c9
; PIRáM: nombre 118
	defb 0afh,0b6h,0adh,0eah,0b2h,076h,002h	; 06d0
; PIRAM: nombre 118
	defb 0afh,0b6h,0adh,0beh,0b2h,076h,002h	; 06d7
; POCIó: nombre 83
	defb 0afh,0b0h,0bch,0b6h,0e7h,053h,002h	; 06de
; POCIO: nombre 83
	defb 0afh,0b0h,0bch,0b6h,0b0h,053h,002h	; 06e5
; PONER: verbo 63
	defb 0afh,0b0h,0b1h,0bah,0adh,03fh,000h	; 06ec
; PONGO: verbo 63
	defb 0afh,0b0h,0b1h,0b8h,0b0h,03fh,000h	; 06f3
; POR: preposicion 230
	defb 0afh,0b0h,0adh,0dfh,0dfh,0e6h,004h	; 06fa
; PORQU: preposicion 230
	defb 0afh,0b0h,0adh,0aeh,0aah,0e6h,004h	; 0701
; PREGU: verbo 29
	defb 0afh,0adh,0bah,0b8h,0aah,01dh,000h	; 0708
; PRESO: nombre 58
	defb 0afh,0adh,0bah,0ach,0b0h,03ah,002h	; 070f
; PUERT: nombre 54
	defb 0afh,0aah,0bah,0adh,0abh,036h,002h	; 0716
; PUTA: nombre 63
	defb 0afh,0aah,0abh,0beh,0dfh,03fh,002h	; 071d
; QUé: preposicion 230
	defb 0aeh,0aah,0e9h,0dfh,0dfh,0e6h,004h	; 0724
; QUE: preposicion 230
	defb 0aeh,0aah,0bah,0dfh,0dfh,0e6h,004h	; 072b
; QUEDA: verbo 40
	defb 0aeh,0aah,0bah,0bbh,0beh,028h,000h	; 0732
; QUESO: nombre 84
	defb 0aeh,0aah,0bah,0ach,0b0h,054h,002h	; 0739
; QUIER: verbo 43
	defb 0aeh,0aah,0b6h,0bah,0adh,02bh,000h	; 0740
; QUITA: verbo 22
	defb 0aeh,0aah,0b6h,0abh,0beh,016h,000h	; 0747
; QUITO: verbo 22
	defb 0aeh,0aah,0b6h,0abh,0b0h,016h,000h	; 074e
; RAM: nombre 76
	defb 0adh,0beh,0b2h,0dfh,0dfh,04ch,002h	; 0755
; RASCA: verbo 36
	defb 0adh,0beh,0ach,0bch,0beh,024h,000h	; 075c
; RASCO: verbo 36
	defb 0adh,0beh,0ach,0bch,0b0h,024h,000h	; 0763
; RATóN: nombre 96
	defb 0adh,0beh,0abh,0e7h,0b1h,060h,002h	; 076a
; RATON: nombre 96
	defb 0adh,0beh,0abh,0b0h,0b1h,060h,002h	; 0771
; REDES: verbo 18
	defb 0adh,0bah,0bbh,0bah,0ach,012h,000h	; 0778
; REPET: verbo 53
	defb 0adh,0bah,0afh,0bah,0abh,035h,000h	; 077f
; REPIT: verbo 53
	defb 0adh,0bah,0afh,0b6h,0abh,035h,000h	; 0786
; RESPO: verbo 29
	defb 0adh,0bah,0ach,0afh,0b0h,01dh,000h	; 078d
; ROMPE: verbo 37
	defb 0adh,0b0h,0b2h,0afh,0bah,025h,000h	; 0794
; ROSA: nombre 82
	defb 0adh,0b0h,0ach,0beh,0dfh,052h,002h	; 079b
; SíGUE: verbo 42
	defb 0ach,0e8h,0b8h,0aah,0bah,02ah,000h	; 07a2
; S: nombre 2
	defb 0ach,0dfh,0dfh,0dfh,0dfh,002h,002h	; 07a9
; SACA: verbo 24
	defb 0ach,0beh,0bch,0beh,0dfh,018h,000h	; 07b0
; SACAR: verbo 24
	defb 0ach,0beh,0bch,0beh,0adh,018h,000h	; 07b7
; SACO: verbo 24
	defb 0ach,0beh,0bch,0b0h,0dfh,018h,000h	; 07be
; SALGO: verbo 8
	defb 0ach,0beh,0b3h,0b8h,0b0h,008h,000h	; 07c5
; SALID: verbo 50
	defb 0ach,0beh,0b3h,0b6h,0bbh,032h,000h	; 07cc
; SALIR: verbo 8
	defb 0ach,0beh,0b3h,0b6h,0adh,008h,000h	; 07d3
; SALTA: verbo 51
	defb 0ach,0beh,0b3h,0abh,0beh,033h,000h	; 07da
; SALTO: verbo 51
	defb 0ach,0beh,0b3h,0abh,0b0h,033h,000h	; 07e1
; SANGR: nombre 111
	defb 0ach,0beh,0b1h,0b8h,0adh,06fh,002h	; 07e8
; SARCO: nombre 128
	defb 0ach,0beh,0adh,0bch,0b0h,080h,002h	; 07ef
; SAVE: verbo 25
	defb 0ach,0beh,0a9h,0bah,0dfh,019h,000h	; 07f6
; SEGUI: verbo 42
	defb 0ach,0bah,0b8h,0aah,0b6h,02ah,000h	; 07fd
; SENTA: verbo 56
	defb 0ach,0bah,0b1h,0abh,0beh,038h,000h	; 0804
; SIENT: verbo 56
	defb 0ach,0b6h,0bah,0b1h,0abh,038h,000h	; 080b
; SIGUE: verbo 42
	defb 0ach,0b6h,0b8h,0aah,0bah,02ah,000h	; 0812
; SOLO: nombre 108
	defb 0ach,0b0h,0b3h,0b0h,0dfh,06ch,002h	; 0819
; SOLTA: verbo 16
	defb 0ach,0b0h,0b3h,0abh,0beh,010h,000h	; 0820
; SUBIR: verbo 5
	defb 0ach,0aah,0bdh,0b6h,0adh,005h,000h	; 0827
; SUBO: verbo 5
	defb 0ach,0aah,0bdh,0b0h,0dfh,005h,000h	; 082e
; SUELT: verbo 16
	defb 0ach,0aah,0bah,0b3h,0abh,010h,000h	; 0835
; SUR: nombre 2
	defb 0ach,0aah,0adh,0dfh,0dfh,002h,002h	; 083c
; Tú: nombre 110
	defb 0abh,0e6h,0dfh,0dfh,0dfh,06eh,002h	; 0843
; TAL: nombre 73
	defb 0abh,0beh,0b3h,0dfh,0dfh,049h,002h	; 084a
; TALIS: nombre 56
	defb 0abh,0beh,0b3h,0b6h,0ach,038h,002h	; 0851
; TAURU: nombre 65
	defb 0abh,0beh,0aah,0adh,0aah,041h,002h	; 0858
; TEN: verbo 48
	defb 0abh,0bah,0b1h,0dfh,0dfh,030h,000h	; 085f
; TIRAR: verbo 33
	defb 0abh,0b6h,0adh,0beh,0adh,021h,000h	; 0866
; TIRO: verbo 33
	defb 0abh,0b6h,0adh,0b0h,0dfh,021h,000h	; 086d
; TOCA: verbo 66
	defb 0abh,0b0h,0bch,0beh,0dfh,042h,000h	; 0874
; TODO: nombre 61
	defb 0abh,0b0h,0bbh,0b0h,0dfh,03dh,002h	; 087b
; TOMA: verbo 48
	defb 0abh,0b0h,0b2h,0beh,0dfh,030h,000h	; 0882
; TOME: verbo 48
	defb 0abh,0b0h,0b2h,0bah,0dfh,030h,000h	; 0889
; TONTO: nombre 63
	defb 0abh,0b0h,0b1h,0abh,0b0h,03fh,002h	; 0890
; TRAFI: nombre 113
	defb 0abh,0adh,0beh,0b9h,0b6h,071h,002h	; 0897
; TRAS: conjuncion 254
	defb 0abh,0adh,0beh,0ach,0dfh,0feh,005h	; 089e
; TU: nombre 110
	defb 0abh,0aah,0dfh,0dfh,0dfh,06eh,002h	; 08a5
; TUARE: nombre 122
	defb 0abh,0aah,0beh,0adh,0bah,07ah,002h	; 08ac
; TUMBA: nombre 128
	defb 0abh,0aah,0b2h,0bdh,0beh,080h,002h	; 08b3
; TUMBO: verbo 56
	defb 0abh,0aah,0b2h,0bdh,0b0h,038h,000h	; 08ba
; VACIA: verbo 62
	defb 0a9h,0beh,0bch,0b6h,0beh,03eh,000h	; 08c1
; VALLE: nombre 124
	defb 0a9h,0beh,0b3h,0b3h,0bah,07ch,002h	; 08c8
; VAMON: verbo 35
	defb 0a9h,0beh,0b2h,0b0h,0b1h,023h,000h	; 08cf
; VAMOS: verbo 35
	defb 0a9h,0beh,0b2h,0b0h,0ach,023h,000h	; 08d6
; VAMPI: nombre 110
	defb 0a9h,0beh,0b2h,0afh,0b6h,06eh,002h	; 08dd
; VEN: verbo 35
	defb 0a9h,0bah,0b1h,0dfh,0dfh,023h,000h	; 08e4
; VENDE: nombre 97
	defb 0a9h,0bah,0b1h,0bbh,0bah,061h,002h	; 08eb
; VENIR: verbo 35
	defb 0a9h,0bah,0b1h,0b6h,0adh,023h,000h	; 08f2
; VENTE: verbo 35
	defb 0a9h,0bah,0b1h,0abh,0bah,023h,000h	; 08f9
; VIENE: verbo 35
	defb 0a9h,0b6h,0bah,0b1h,0bah,023h,000h	; 0900
; VOY: verbo 52
	defb 0a9h,0b0h,0a6h,0dfh,0dfh,034h,000h	; 0907
; X: verbo 50
	defb 0a7h,0dfh,0dfh,0dfh,0dfh,032h,000h	; 090e
; Y: conjuncion 254
	defb 0a6h,0dfh,0dfh,0dfh,0dfh,0feh,005h	; 0915
; YO: nombre 108
	defb 0a6h,0b0h,0dfh,0dfh,0dfh,06ch,002h	; 091c
; fin del vocabulario
	defb 000h	; 0923

; ===== LOS 128 TROZOS DE TEXTO QUE SE REPITEN: el bit 7 marca la ultima letra =====
DATA_trozos:
; el primero esta vacio
	defb 0ffh	; 0924
; 128: " del "
	defb 020h,064h,065h,06ch,0a0h	; 0925
; 129: "Fideo"
	defb 046h,069h,064h,065h,0efh	; 092a
; 130: " de "
	defb 020h,064h,065h,0a0h	; 092f
; 131: " la "
	defb 020h,06ch,061h,0a0h	; 0933
; 132: " el "
	defb 020h,065h,06ch,0a0h	; 0937
; 133: " est"
	defb 020h,065h,073h,0f4h	; 093b
; 134: "entr"
	defb 065h,06eh,074h,0f2h	; 093f
; 135: " se "
	defb 020h,073h,065h,0a0h	; 0943
; 136: "as "
	defb 061h,073h,0a0h	; 0947
; 137: "es "
	defb 065h,073h,0a0h	; 094a
; 138: "te "
	defb 074h,065h,0a0h	; 094d
; 139: "os "
	defb 06fh,073h,0a0h	; 0950
; 140: "ado"
	defb 061h,064h,0efh	; 0953
; 141: "a "
	defb 061h,0a0h	; 0956
; 142: "o "
	defb 06fh,0a0h	; 0958
; 143: "en"
	defb 065h,0eeh	; 095a
; 144: "er"
	defb 065h,0f2h	; 095c
; 145: "es"
	defb 065h,0f3h	; 095e
; 146: "ar"
	defb 061h,0f2h	; 0960
; 147: "an"
	defb 061h,0eeh	; 0962
; 148: "e "
	defb 065h,0a0h	; 0964
; 149: "or"
	defb 06fh,0f2h	; 0966
; 150: "al"
	defb 061h,0ech	; 0968
; 151: ", "
	defb 02ch,0a0h	; 096a
; 152: "a."
	defb 061h,0aeh	; 096c
; 153: "y "
	defb 079h,0a0h	; 096e
; 154: "n "
	defb 06eh,0a0h	; 0970
; 155: "as"
	defb 061h,0f3h	; 0972
; 156: ".."
	defb 02eh,0aeh	; 0974
; 157: "co"
	defb 063h,0efh	; 0976
; 158: "ad"
	defb 061h,0e4h	; 0978
; 159: ""."
	defb 022h,0aeh	; 097a
; 160: "ll"
	defb 06ch,0ech	; 097c
; 161: "in"
	defb 069h,0eeh	; 097e
; 162: "tu"
	defb 074h,0f5h	; 0980
; 163: "tr"
	defb 074h,0f2h	; 0982
; 164: "di"
	defb 064h,0e9h	; 0984
; 165: "o."
	defb 06fh,0aeh	; 0986
; 166: "id"
	defb 069h,0e4h	; 0988
; 167: "qu"
	defb 071h,0f5h	; 098a
; 168: "l "
	defb 06ch,0a0h	; 098c
; 169: "ed"
	defb 065h,0e4h	; 098e
; 170: "te"
	defb 074h,0e5h	; 0990
; 171: "s "
	defb 073h,0a0h	; 0992
; 172: "ab"
	defb 061h,0e2h	; 0994
; 173: "on"
	defb 06fh,0eeh	; 0996
; 174: "os"
	defb 06fh,0f3h	; 0998
; 175: "at"
	defb 061h,0f4h	; 099a
; 176: "ci"
	defb 063h,0e9h	; 099c
; 177: "ir"
	defb 069h,0f2h	; 099e
; 178: "ch"
	defb 063h,0e8h	; 09a0
; 179: "au"
	defb 061h,0f5h	; 09a2
; 180: "re"
	defb 072h,0e5h	; 09a4
; 181: "un"
	defb 075h,0eeh	; 09a6
; 182: "am"
	defb 061h,0edh	; 09a8
; 183: "ti"
	defb 074h,0e9h	; 09aa
; 184: "cu"
	defb 063h,0f5h	; 09ac
; 185: "le"
	defb 06ch,0e5h	; 09ae
; 186: "aj"
	defb 061h,0eah	; 09b0
; 187: "ri"
	defb 072h,0e9h	; 09b2
; 188: "st"
	defb 073h,0f4h	; 09b4
; 189: "ru"
	defb 072h,0f5h	; 09b6
; 190: "ha"
	defb 068h,0e1h	; 09b8
; 191: "eg"
	defb 065h,0e7h	; 09ba
; 192: "su"
	defb 073h,0f5h	; 09bc
; 193: "ón"
	defb 018h,0eeh	; 09be
; 194: "pu"
	defb 070h,0f5h	; 09c0
; 195: "á "
	defb 015h,0a0h	; 09c2
; 196: "om"
	defb 06fh,0edh	; 09c4
; 197: ". "
	defb 02eh,0a0h	; 09c6
; 198: "ta"
	defb 074h,0e1h	; 09c8
; 199: "ag"
	defb 061h,0e7h	; 09ca
; 200: "ic"
	defb 069h,0e3h	; 09cc
; 201: "ep"
	defb 065h,0f0h	; 09ce
; 202: "ol"
	defb 06fh,0ech	; 09d0
; 203: "ez"
	defb 065h,0fah	; 09d2
; 204: "ca"
	defb 063h,0e1h	; 09d4
; 205: "el"
	defb 065h,0ech	; 09d6
; 206: "pi"
	defb 070h,0e9h	; 09d8
; 207: "ev"
	defb 065h,0f6h	; 09da
; 208: "to"
	defb 074h,0efh	; 09dc
; 209: "Un"
	defb 055h,0eeh	; 09de
; 210: "ac"
	defb 061h,0e3h	; 09e0
; 211: "e:"
	defb 065h,0bah	; 09e2
; 212: "mb"
	defb 06dh,0e2h	; 09e4
; 213: "eb"
	defb 065h,0e2h	; 09e6
; 214: "Mu"
	defb 04dh,0f5h	; 09e8
; 215: "il"
	defb 069h,0ech	; 09ea
; 216: "ec"
	defb 065h,0e3h	; 09ec
; 217: "e."
	defb 065h,0aeh	; 09ee
; 218: "ro"
	defb 072h,0efh	; 09f0
; 219: " l"
	defb 020h,0ech	; 09f2
; 220: """
	defb 07fh,0a2h	; 09f4
; 221: "!""
	defb 021h,0a2h	; 09f6
; 222: "af"
	defb 061h,0e6h	; 09f8
; 223: "av"
	defb 061h,0f6h	; 09fa
; 224: "gi"
	defb 067h,0e9h	; 09fc
; 225: "do"
	defb 064h,0efh	; 09fe
; 226: "pe"
	defb 070h,0e5h	; 0a00
; 227: "so"
	defb 073h,0efh	; 0a02
; 228: "is"
	defb 069h,0f3h	; 0a04
; 229: "rr"
	defb 072h,0f2h	; 0a06
; 230: "mu"
	defb 06dh,0f5h	; 0a08
; 231: "mp"
	defb 06dh,0f0h	; 0a0a
; 232: "rí"
	defb 072h,097h	; 0a0c
; 233: "Cl"
	defb 043h,0ech	; 0a0e
; 234: "."
	defb 02eh,0ffh	; 0a10
; 235: "gr"
	defb 067h,0f2h	; 0a12
; 236: " s"
	defb 020h,0f3h	; 0a14
; 237: " n"
	defb 020h,0eeh	; 0a16
; 238: "tú"
	defb 074h,099h	; 0a18
; 239: "Re"
	defb 052h,0e5h	; 0a1a
; 240: "En"
	defb 045h,0eeh	; 0a1c
; 241: "iz"
	defb 069h,0fah	; 0a1e
; 242: "bl"
	defb 062h,0ech	; 0a20
; 243: " m"
	defb 020h,0edh	; 0a22
; 244: "ug"
	defb 075h,0e7h	; 0a24
; 245: " c"
	defb 020h,0e3h	; 0a26
; 246: "Ti"
	defb 054h,0e9h	; 0a28
; 247: "Es"
	defb 045h,0f3h	; 0a2a
; 248: "ej"
	defb 065h,0eah	; 0a2c
; 249: "it"
	defb 069h,0f4h	; 0a2e
; 250: "si"
	defb 073h,0e9h	; 0a30
; 251: "of"
	defb 06fh,0e6h	; 0a32
; 252: "et"
	defb 065h,0f4h	; 0a34
; 253: "Tu"
	defb 054h,0f5h	; 0a36
; 254: "az"
	defb 061h,0fah	; 0a38
; 255: "dz"
	defb 064h,0fah	; 0a3a

; ===== LOS MENSAJES DEL SISTEMA: los textos, con los bits al reves =====
DATA_mensajes_del_sistema_0:
; sistema 0: No se ve nada. / 
	defb 0b1h,090h,0dfh,08ch,09ah,0dfh,089h,09ah,0dfh,091h,09eh,09bh,09eh,0d1h,0f2h,0f5h	; 0a3c
; sistema 1: / Aquí hay 
	defb 0f2h,0beh,08eh,08ah,0e8h,0dfh,097h,09eh,086h,0dfh,0f5h	; 0a4c
; sistema 2: 
	defb 0f5h	; 0a57
; sistema 3: ir al 
	defb 096h,08dh,0dfh,09eh,093h,0dfh,0f5h	; 0a58
; sistema 4: . 
	defb 0d1h,0dfh,0f5h	; 0a5f
; sistema 5: 
	defb 0f5h	; 0a62
; sistema 6: / No es necesario para jugar la aventura. / 
	defb 0f2h,0b1h,090h,0dfh,09ah,08ch,0dfh,091h,09ah,09ch,09ah,08ch,09eh,08dh,096h,090h	; 0a63
	defb 0dfh,08fh,09eh,08dh,09eh,0dfh,095h,08ah,098h,09eh,08dh,0dfh,093h,09eh,0dfh,09eh	; 0a73
	defb 089h,09ah,091h,08bh,08ah,08dh,09eh,0d1h,0f2h,0f5h	; 0a83
; sistema 7: No puedes 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,0f5h	; 0a8d
; sistema 8: No puedes hacerlo. / 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,097h,09eh,09ch,09ah,08dh,093h	; 0a98
	defb 090h,0d1h,0f2h,0f5h	; 0aa8
; sistema 9: Tienes 
	defb 0abh,096h,09ah,091h,09ah,08ch,0dfh,0f5h	; 0aac
; sistema 10: No tienes nada. / 
	defb 0b1h,090h,0dfh,08bh,096h,09ah,091h,09ah,08ch,0dfh,091h,09eh,09bh,09eh,0d1h,0f2h	; 0ab4
	defb 0f5h	; 0ac4
; sistema 11: Llevas puesto 
	defb 0b3h,093h,09ah,089h,09eh,08ch,0dfh,08fh,08ah,09ah,08ch,08bh,090h,0dfh,0f5h	; 0ac5
; sistema 12: ¿Estás seguro?
	defb 0edh,0bah,08ch,08bh,0eah,08ch,0dfh,08ch,09ah,098h,08ah,08dh,090h,0c0h,0f5h	; 0ad4
; sistema 13: ¿Vas a jugar otra vez?
	defb 0edh,0a9h,09eh,08ch,0dfh,09eh,0dfh,095h,08ah,098h,09eh,08dh,0dfh,090h,08bh,08dh	; 0ae3
	defb 09eh,0dfh,089h,09ah,085h,0c0h,0f5h	; 0af3
; sistema 14: Adios...
	defb 0beh,09bh,096h,090h,08ch,0d1h,0d1h,0d1h,0f5h	; 0afa
; sistema 15: Vale. / 
	defb 0a9h,09eh,093h,09ah,0d1h,0f2h,0f5h	; 0b03
; sistema 16: 
	defb 0f5h	; 0b0a
; sistema 17: Has hecho 
	defb 0b7h,09eh,08ch,0dfh,097h,09ah,09ch,097h,090h,0dfh,0f5h	; 0b0b
; sistema 18: jugada
	defb 0dfh,095h,08ah,098h,09eh,09bh,09eh,0f5h	; 0b16
; sistema 19: s
	defb 08ch,0f5h	; 0b1e
; sistema 20: . / 
	defb 0d1h,0f2h,0f5h	; 0b20
; sistema 21: 
	defb 0f5h	; 0b23
; sistema 22: 
	defb 0f5h	; 0b24
; sistema 23: No lo llevas puesto. / 
	defb 0b1h,090h,0dfh,093h,090h,0dfh,093h,093h,09ah,089h,09eh,08ch,0dfh,08fh,08ah,09ah	; 0b25
	defb 08ch,08bh,090h,0d1h,0f2h,0f5h	; 0b35
; sistema 24: No puedes. Llevas _ puesto. / 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0d1h,0dfh,0b3h,093h,09ah,089h,09eh	; 0b3b
	defb 08ch,0dfh,0a0h,0dfh,08fh,08ah,09ah,08ch,08bh,090h,0d1h,0f2h,0f5h	; 0b4b
; sistema 25: Ya tenías _. / 
	defb 0a6h,09eh,0dfh,08bh,09ah,091h,0e8h,09eh,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 0b58
; sistema 26: ¡Aquí no hay de eso! / 
	defb 0eeh,0beh,08eh,08ah,0e8h,0dfh,091h,090h,0dfh,097h,09eh,086h,0dfh,09bh,09ah,0dfh	; 0b66
	defb 09ah,08ch,090h,0deh,0f2h,0f5h	; 0b76
; sistema 27: Ya no puedes llevar más trastos. / 
	defb 0a6h,09eh,0dfh,091h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,093h,093h,09ah	; 0b7c
	defb 089h,09eh,08dh,0dfh,092h,0eah,08ch,0dfh,08bh,08dh,09eh,08ch,08bh,090h,08ch,0d1h	; 0b8c
	defb 0f2h,0f5h	; 0b9c
; sistema 28: Pero... ¡si no lo tienes! / 
	defb 0afh,09ah,08dh,090h,0d1h,0d1h,0d1h,0dfh,0eeh,08ch,096h,0dfh,091h,090h,0dfh,093h	; 0b9e
	defb 090h,0dfh,08bh,096h,09ah,091h,09ah,08ch,0deh,0f2h,0f5h	; 0bae
; sistema 29: Ya llevabas puesto _. / 
	defb 0a6h,09eh,0dfh,093h,093h,09ah,089h,09eh,09dh,09eh,08ch,0dfh,08fh,08ah,09ah,08ch	; 0bb9
	defb 08bh,090h,0dfh,0a0h,0d1h,0f2h,0f5h	; 0bc9
; sistema 30: S
	defb 0ach,0f5h	; 0bd0
; sistema 31: N
	defb 0b1h,0f5h	; 0bd2
; sistema 32: (más...)
	defb 0dfh,0d7h,092h,0eah,08ch,0d1h,0d1h,0d1h,0d6h,0f5h	; 0bd4
; sistema 33: / > 
	defb 0f2h,0c1h,0dfh,0f5h	; 0bde
; sistema 34: 
	defb 0f5h	; 0be2
; sistema 35: 
	defb 0f5h	; 0be3
; sistema 36: Has cogido _. / 
	defb 0b7h,09eh,08ch,0dfh,09ch,090h,098h,096h,09bh,090h,0dfh,0a0h,0d1h,0f2h,0f5h	; 0be4
; sistema 37: Te has puesto _. / 
	defb 0abh,09ah,0dfh,097h,09eh,08ch,0dfh,08fh,08ah,09ah,08ch,08bh,090h,0dfh,0a0h,0d1h	; 0bf3
	defb 0f2h,0f5h	; 0c03
; sistema 38: Te has quitado _. / 
	defb 0abh,09ah,0dfh,097h,09eh,08ch,0dfh,08eh,08ah,096h,08bh,09eh,09bh,090h,0dfh,0a0h	; 0c05
	defb 0d1h,0f2h,0f5h	; 0c15
; sistema 39: Has dejado _. / 
	defb 0b7h,09eh,08ch,0dfh,09bh,09ah,095h,09eh,09bh,090h,0dfh,0a0h,0d1h,0f2h,0f5h	; 0c18
; sistema 40: No te puedes poner _. / 
	defb 0b1h,090h,0dfh,08bh,09ah,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,08fh,090h,091h	; 0c27
	defb 09ah,08dh,0dfh,0a0h,0d1h,0f2h,0f5h	; 0c37
; sistema 41: No puedes quitarte _. / 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,08eh,08ah,096h,08bh,09eh,08dh	; 0c3e
	defb 08bh,09ah,0dfh,0a0h,0d1h,0f2h,0f5h	; 0c4e
; sistema 42: No te puedes quitar _, porque tienes las manos llenas. / 
	defb 0b1h,090h,0dfh,08bh,09ah,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,08eh,08ah,096h	; 0c55
	defb 08bh,09eh,08dh,0dfh,0a0h,0d3h,0dfh,08fh,090h,08dh,08eh,08ah,09ah,0dfh,08bh,096h	; 0c65
	defb 09ah,091h,09ah,08ch,0dfh,093h,09eh,08ch,0dfh,092h,09eh,091h,090h,08ch,0dfh,093h	; 0c75
	defb 093h,09ah,091h,09eh,08ch,0d1h,0f2h,0f5h	; 0c85
; sistema 43: @ pesa demasiado. / 
	defb 0bfh,0dfh,08fh,09ah,08ch,09eh,0dfh,09bh,09ah,092h,09eh,08ch,096h,09eh,09bh,090h	; 0c8d
	defb 0d1h,0f2h,0f5h	; 0c9d
; sistema 44: @ está en 
	defb 0bfh,0dfh,09ah,08ch,08bh,0eah,0dfh,09ah,091h,0dfh,0f5h	; 0ca0
; sistema 45: / @ no está en 
	defb 0f2h,0bfh,0dfh,091h,090h,0dfh,09ah,08ch,08bh,0eah,0dfh,09ah,091h,0dfh,0f5h	; 0cab
; sistema 46: , 
	defb 0d3h,0dfh,0f5h	; 0cba
; sistema 47: y 
	defb 0dfh,086h,0dfh,0f5h	; 0cbd
; sistema 48: . / 
	defb 0d1h,0f2h,0f5h	; 0cc1
; sistema 49: No tienes _. / 
	defb 0b1h,090h,0dfh,08bh,096h,09ah,091h,09ah,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 0cc4
; sistema 50: @ no lo llevas puesto. / 
	defb 0bfh,0dfh,091h,090h,0dfh,093h,090h,0dfh,093h,093h,09ah,089h,09eh,08ch,0dfh,08fh	; 0cd2
	defb 08ah,09ah,08ch,08bh,090h,0d1h,0f2h,0f5h	; 0ce2
; sistema 51: . / 
	defb 0d1h,0f2h,0f5h	; 0cea
; sistema 52: No hay nada de eso en 
	defb 0b1h,090h,0dfh,097h,09eh,086h,0dfh,091h,09eh,09bh,09eh,0dfh,09bh,09ah,0dfh,09ah	; 0ced
	defb 08ch,090h,0dfh,09ah,091h,0dfh,0f5h	; 0cfd
; sistema 53: nada. / 
	defb 091h,09eh,09bh,09eh,0d1h,0f2h,0f5h	; 0d04
; sistema 54: C
	defb 0bch,0f5h	; 0d0b
; sistema 55: D
	defb 0bbh,0f5h	; 0d0d
; sistema 56: Disco no preparado. Pulsa una tecla para repetir. / 
	defb 0bbh,096h,08ch,09ch,090h,0dfh,091h,090h,0dfh,08fh,08dh,09ah,08fh,09eh,08dh,09eh	; 0d0f
	defb 09bh,090h,0d1h,0dfh,0afh,08ah,093h,08ch,09eh,0dfh,08ah,091h,09eh,0dfh,08bh,09ah	; 0d1f
	defb 09ch,093h,09eh,0dfh,08fh,09eh,08dh,09eh,0dfh,08dh,09ah,08fh,09ah,08bh,096h,08dh	; 0d2f
	defb 0d1h,0f2h,0f5h	; 0d3f
; sistema 57: Error de entrada/salida. / 
	defb 0bah,08dh,08dh,090h,08dh,0dfh,09bh,09ah,0dfh,09ah,091h,08bh,08dh,09eh,09bh,09eh	; 0d42
	defb 0d0h,08ch,09eh,093h,096h,09bh,09eh,0d1h,0f2h,0f5h	; 0d52
; sistema 58: Disco lleno. / 
	defb 0bbh,096h,08ch,09ch,090h,0dfh,093h,093h,09ah,091h,090h,0d1h,0f2h,0f5h	; 0d5c
; sistema 59: Nombre erróneo. / 
	defb 0b1h,090h,092h,09dh,08dh,09ah,0dfh,09ah,08dh,08dh,0e7h,091h,09ah,090h,0d1h,0f2h	; 0d6a
	defb 0f5h	; 0d7a
; sistema 60: Nombre del fichero:
	defb 0b1h,090h,092h,09dh,08dh,09ah,0dfh,09bh,09ah,093h,0dfh,099h,096h,09ch,097h,09ah	; 0d7b
	defb 08dh,090h,0c5h,0f5h	; 0d8b
; sistema 61: Prepara la cinta... / 
	defb 0afh,08dh,09ah,08fh,09eh,08dh,09eh,0dfh,093h,09eh,0dfh,09ch,096h,091h,08bh,09eh	; 0d8f
	defb 0d1h,0d1h,0d1h,0f2h,0f5h	; 0d9f
; sistema 62: ¿Cinta o Disco? (C/D)
	defb 0edh,0bch,096h,091h,08bh,09eh,0dfh,090h,0dfh,0bbh,096h,08ch,09ch,090h,0c0h,0dfh	; 0da4
	defb 0d7h,0bch,0d0h,0bbh,0d6h,0f5h	; 0db4

; ===== LOS MENSAJES DEL SISTEMA: donde esta cada texto =====
DATA_mensajes_del_sistema:
; donde empieza cada uno
	defw 00a3ch,00a4ch,00a57h,00a58h,00a5fh,00a62h,00a63h,00a8dh	; 0dba
	defw 00a98h,00aach,00ab4h,00ac5h,00ad4h,00ae3h,00afah,00b03h	; 0dca
	defw 00b0ah,00b0bh,00b16h,00b1eh,00b20h,00b23h,00b24h,00b25h	; 0dda
	defw 00b3bh,00b58h,00b66h,00b7ch,00b9eh,00bb9h,00bd0h,00bd2h	; 0dea
	defw 00bd4h,00bdeh,00be2h,00be3h,00be4h,00bf3h,00c05h,00c18h	; 0dfa
	defw 00c27h,00c3eh,00c55h,00c8dh,00ca0h,00cabh,00cbah,00cbdh	; 0e0a
	defw 00cc1h,00cc4h,00cd2h,00ceah,00cedh,00d04h,00d0bh,00d0dh	; 0e1a
	defw 00d0fh,00d42h,00d5ch,00d6ah,00d7bh,00d8fh,00da4h	; 0e2a

; ===== LOS MENSAJES: los textos, con los bits al reves =====
DATA_mensajes_0:
; mensaje 0: / El interior de la tumba sólo contiene una momia.
	defb 0f2h,0bah,093h,0dfh,096h,091h,08bh,09ah,08dh,096h,090h,08dh,0dfh,09bh,09ah,0dfh	; 0e38
	defb 093h,09eh,0dfh,08bh,08ah,092h,09dh,09eh,0dfh,08ch,0e7h,093h,090h,0dfh,09ch,090h	; 0e48
	defb 091h,08bh,096h,09ah,091h,09ah,0dfh,08ah,091h,09eh,0dfh,092h,090h,092h,096h,09eh	; 0e58
	defb 0d1h,0f5h	; 0e68
; mensaje 1: Ya lo estaba, listillo.
	defb 0a6h,09eh,0dfh,093h,090h,0dfh,09ah,08ch,08bh,09eh,09dh,09eh,0d3h,0dfh,093h,096h	; 0e6a
	defb 08ch,08bh,096h,093h,093h,090h,0d1h,0f5h	; 0e7a
; mensaje 2: Da una fuerte luz y bastante humo.
	defb 0bbh,09eh,0dfh,08ah,091h,09eh,0dfh,099h,08ah,09ah,08dh,08bh,09ah,0dfh,093h,08ah	; 0e82
	defb 085h,0dfh,086h,0dfh,09dh,09eh,08ch,08bh,09eh,091h,08bh,09ah,0dfh,097h,08ah,092h	; 0e92
	defb 090h,0d1h,0f5h	; 0ea2
; mensaje 3: Los precios son muy altos y el género poco interesante.
	defb 0b3h,090h,08ch,0dfh,08fh,08dh,09ah,09ch,096h,090h,08ch,0dfh,08ch,090h,091h,0dfh	; 0ea5
	defb 092h,08ah,086h,0dfh,09eh,093h,08bh,090h,08ch,0dfh,086h,0dfh,09ah,093h,0dfh,098h	; 0eb5
	defb 0e9h,091h,09ah,08dh,090h,0dfh,08fh,090h,09ch,090h,0dfh,096h,091h,08bh,09ah,08dh	; 0ec5
	defb 09ah,08ch,09eh,091h,08bh,09ah,0d1h,0f5h	; 0ed5
; mensaje 4: El vendedor, sonriente, te dice: "
	defb 0bah,093h,0dfh,089h,09ah,091h,09bh,09ah,09bh,090h,08dh,0d3h,0dfh,08ch,090h,091h	; 0edd
	defb 08dh,096h,09ah,091h,08bh,09ah,0d3h,0dfh,08bh,09ah,0dfh,09bh,096h,09ch,09ah,0c5h	; 0eed
	defb 0dfh,0ddh,0f5h	; 0efd
; mensaje 5: Este sitio me deprime. Vuelvo a Alejandría".
	defb 0bah,08ch,08bh,09ah,0dfh,08ch,096h,08bh,096h,090h,0dfh,092h,09ah,0dfh,09bh,09ah	; 0f00
	defb 08fh,08dh,096h,092h,09ah,0d1h,0dfh,0a9h,08ah,09ah,093h,089h,090h,0dfh,09eh,0dfh	; 0f10
	defb 0beh,093h,09ah,095h,09eh,091h,09bh,08dh,0e8h,09eh,0ddh,0d1h,0f5h	; 0f20
; mensaje 6: ¡Me ofendes profundamente!"
	defb 0eeh,0b2h,09ah,0dfh,090h,099h,09ah,091h,09bh,09ah,08ch,0dfh,08fh,08dh,090h,099h	; 0f2d
	defb 08ah,091h,09bh,09eh,092h,09ah,091h,08bh,09ah,0deh,0ddh,0f5h	; 0f3d
; mensaje 7: No entiendo".
	defb 0b1h,090h,0dfh,09ah,091h,08bh,096h,09ah,091h,09bh,090h,0ddh,0d1h,0f5h	; 0f49
; mensaje 8: Los vampiros de Morona son muy peligrosos si no se les entiende. Tambien sé que en Egipto una bellísima joven fue apresada por la Terrible
; Reina".
	defb 0b3h,090h,08ch,0dfh,089h,09eh,092h,08fh,096h,08dh,090h,08ch,0dfh,09bh,09ah,0dfh	; 0f57
	defb 0b2h,090h,08dh,090h,091h,09eh,0dfh,08ch,090h,091h,0dfh,092h,08ah,086h,0dfh,08fh	; 0f67
	defb 09ah,093h,096h,098h,08dh,090h,08ch,090h,08ch,0dfh,08ch,096h,0dfh,091h,090h,0dfh	; 0f77
	defb 08ch,09ah,0dfh,093h,09ah,08ch,0dfh,09ah,091h,08bh,096h,09ah,091h,09bh,09ah,0d1h	; 0f87
	defb 0dfh,0abh,09eh,092h,09dh,096h,09ah,091h,0dfh,08ch,0e9h,0dfh,08eh,08ah,09ah,0dfh	; 0f97
	defb 09ah,091h,0dfh,0bah,098h,096h,08fh,08bh,090h,0dfh,08ah,091h,09eh,0dfh,09dh,09ah	; 0fa7
	defb 093h,093h,0e8h,08ch,096h,092h,09eh,0dfh,095h,090h,089h,09ah,091h,0dfh,099h,08ah	; 0fb7
	defb 09ah,0dfh,09eh,08fh,08dh,09ah,08ch,09eh,09bh,09eh,0dfh,08fh,090h,08dh,0dfh,093h	; 0fc7
	defb 09eh,0dfh,0abh,09ah,08dh,08dh,096h,09dh,093h,09ah,0dfh,0adh,09ah,096h,091h,09eh	; 0fd7
	defb 0ddh,0d1h,0f5h	; 0fe7
; mensaje 9: Puedes ponerte _ cuando quieras.
	defb 0afh,08ah,09ah,09bh,09ah,08ch,0dfh,08fh,090h,091h,09ah,08dh,08bh,09ah,0dfh,0a0h	; 0fea
	defb 0dfh,09ch,08ah,09eh,091h,09bh,090h,0dfh,08eh,08ah,096h,09ah,08dh,09eh,08ch,0d1h	; 0ffa
	defb 0f5h	; 100a
; mensaje 10: Este objeto no tiene nada de especial.
	defb 0bah,08ch,08bh,09ah,0dfh,090h,09dh,095h,09ah,08bh,090h,0dfh,091h,090h,0dfh,08bh	; 100b
	defb 096h,09ah,091h,09ah,0dfh,091h,09eh,09bh,09eh,0dfh,09bh,09ah,0dfh,09ah,08ch,08fh	; 101b
	defb 09ah,09ch,096h,09eh,093h,0d1h,0f5h	; 102b
; mensaje 11: Puedes meter cosas dentro de _.
	defb 0afh,08ah,09ah,09bh,09ah,08ch,0dfh,092h,09ah,08bh,09ah,08dh,0dfh,09ch,090h,08ch	; 1032
	defb 09eh,08ch,0dfh,09bh,09ah,091h,08bh,08dh,090h,0dfh,09bh,09ah,0dfh,0a0h,0d1h,0f5h	; 1042
; mensaje 12: El vendedor te enseña un artesanal chisquero egipcio, que te deja por 2 debens.
	defb 0bah,093h,0dfh,089h,09ah,091h,09bh,09ah,09bh,090h,08dh,0dfh,08bh,09ah,0dfh,09ah	; 1052
	defb 091h,08ch,09ah,0e5h,09eh,0dfh,08ah,091h,0dfh,09eh,08dh,08bh,09ah,08ch,09eh,091h	; 1062
	defb 09eh,093h,0dfh,09ch,097h,096h,08ch,08eh,08ah,09ah,08dh,090h,0dfh,09ah,098h,096h	; 1072
	defb 08fh,09ch,096h,090h,0d3h,0dfh,08eh,08ah,09ah,0dfh,08bh,09ah,0dfh,09bh,09ah,095h	; 1082
	defb 09eh,0dfh,08fh,090h,08dh,0dfh,0cdh,0dfh,09bh,09ah,09dh,09ah,091h,08ch,0d1h,0f5h	; 1092
; mensaje 13: chats, y tú sólo tienes 
	defb 0dfh,09ch,097h,09eh,08bh,08ch,0d3h,0dfh,086h,0dfh,08bh,0e6h,0dfh,08ch,0e7h,093h	; 10a2
	defb 090h,0dfh,08bh,096h,09ah,091h,09ah,08ch,0dfh,0f5h	; 10b2
; mensaje 14: El venerable anciano murmura: "
	defb 0bah,093h,0dfh,089h,09ah,091h,09ah,08dh,09eh,09dh,093h,09ah,0dfh,09eh,091h,09ch	; 10bc
	defb 096h,09eh,091h,090h,0dfh,092h,08ah,08dh,092h,08ah,08dh,09eh,0c5h,0dfh,0ddh,0f5h	; 10cc
; mensaje 15: Un anciano te observa, intrigado por tu evidente aspecto ibérico.
	defb 0dfh,0aah,091h,0dfh,09eh,091h,09ch,096h,09eh,091h,090h,0dfh,08bh,09ah,0dfh,090h	; 10dc
	defb 09dh,08ch,09ah,08dh,089h,09eh,0d3h,0dfh,096h,091h,08bh,08dh,096h,098h,09eh,09bh	; 10ec
	defb 090h,0dfh,08fh,090h,08dh,0dfh,08bh,08ah,0dfh,09ah,089h,096h,09bh,09ah,091h,08bh	; 10fc
	defb 09ah,0dfh,09eh,08ch,08fh,09ah,09ch,08bh,090h,0dfh,096h,09dh,0e9h,08dh,096h,09ch	; 110c
	defb 090h,0d1h,0f5h	; 111c
; mensaje 16: Una visita a las cuevas de Morona les haría mucho bien a éstos extranjeros".
	defb 0aah,091h,09eh,0dfh,089h,096h,08ch,096h,08bh,09eh,0dfh,09eh,0dfh,093h,09eh,08ch	; 111f
	defb 0dfh,09ch,08ah,09ah,089h,09eh,08ch,0dfh,09bh,09ah,0dfh,0b2h,090h,08dh,090h,091h	; 112f
	defb 09eh,0dfh,093h,09ah,08ch,0dfh,097h,09eh,08dh,0e8h,09eh,0dfh,092h,08ah,09ch,097h	; 113f
	defb 090h,0dfh,09dh,096h,09ah,091h,0dfh,09eh,0dfh,0e9h,08ch,08bh,090h,08ch,0dfh,09ah	; 114f
	defb 087h,08bh,08dh,09eh,091h,095h,09ah,08dh,090h,08ch,0ddh,0d1h,0f5h	; 115f
; mensaje 17: No está aquí.
	defb 0b1h,090h,0dfh,09ah,08ch,08bh,0eah,0dfh,09eh,08eh,08ah,0e8h,0d1h,0f5h	; 116c
; mensaje 18: Tienes 
	defb 0abh,096h,09ah,091h,09ah,08ch,0dfh,0f5h	; 117a
; mensaje 19: chats.
	defb 0dfh,09ch,097h,09eh,08bh,08ch,0d1h,0f5h	; 1182
; mensaje 20: Nadie te hace caso.
	defb 0b1h,09eh,09bh,096h,09ah,0dfh,08bh,09ah,0dfh,097h,09eh,09ch,09ah,0dfh,09ch,09eh	; 118a
	defb 08ch,090h,0d1h,0f5h	; 119a
; mensaje 21: No insultes, recontracabrito".
	defb 0b1h,090h,0dfh,096h,091h,08ch,08ah,093h,08bh,09ah,08ch,0d3h,0dfh,08dh,09ah,09ch	; 119e
	defb 090h,091h,08bh,08dh,09eh,09ch,09eh,09dh,08dh,096h,08bh,090h,0ddh,0d1h,0f5h	; 11ae
; mensaje 22: El anciano observa con aprobación tu violáceo cuello (especialidad Marttus).
	defb 0dfh,0bah,093h,0dfh,09eh,091h,09ch,096h,09eh,091h,090h,0dfh,090h,09dh,08ch,09ah	; 11bd
	defb 08dh,089h,09eh,0dfh,09ch,090h,091h,0dfh,09eh,08fh,08dh,090h,09dh,09eh,09ch,096h	; 11cd
	defb 0e7h,091h,0dfh,08bh,08ah,0dfh,089h,096h,090h,093h,0eah,09ch,09ah,090h,0dfh,09ch	; 11dd
	defb 08ah,09ah,093h,093h,090h,0dfh,0d7h,09ah,08ch,08fh,09ah,09ch,096h,09eh,093h,096h	; 11ed
	defb 09bh,09eh,09bh,0dfh,0b2h,09eh,08dh,08bh,08bh,08ah,08ch,0d6h,0d1h,0f5h	; 11fd
; mensaje 23: Fuerte yugular, viajero, ha sobrevivido al vampiro. Recuerda lo alucinado, o de poco habrá servido".
	defb 0b9h,08ah,09ah,08dh,08bh,09ah,0dfh,086h,08ah,098h,08ah,093h,09eh,08dh,0d3h,0dfh	; 120b
	defb 089h,096h,09eh,095h,09ah,08dh,090h,0d3h,0dfh,097h,09eh,0dfh,08ch,090h,09dh,08dh	; 121b
	defb 09ah,089h,096h,089h,096h,09bh,090h,0dfh,09eh,093h,0dfh,089h,09eh,092h,08fh,096h	; 122b
	defb 08dh,090h,0d1h,0dfh,0adh,09ah,09ch,08ah,09ah,08dh,09bh,09eh,0dfh,093h,090h,0dfh	; 123b
	defb 09eh,093h,08ah,09ch,096h,091h,09eh,09bh,090h,0d3h,0dfh,090h,0dfh,09bh,09ah,0dfh	; 124b
	defb 08fh,090h,09ch,090h,0dfh,097h,09eh,09dh,08dh,0eah,0dfh,08ch,09ah,08dh,089h,096h	; 125b
	defb 09bh,090h,0ddh,0d1h,0f5h	; 126b
; mensaje 24: Lo siento, no sé llevarte hasta allí.
	defb 0b3h,090h,0dfh,08ch,096h,09ah,091h,08bh,090h,0d3h,0dfh,091h,090h,0dfh,08ch,0e9h	; 1270
	defb 0dfh,093h,093h,09ah,089h,09eh,08dh,08bh,09ah,0dfh,097h,09eh,08ch,08bh,09eh,0dfh	; 1280
	defb 09eh,093h,093h,0e8h,0d1h,0f5h	; 1290
; mensaje 25: Una de las estatuas mueve lentamente la boca.
	defb 0aah,091h,09eh,0dfh,09bh,09ah,0dfh,093h,09eh,08ch,0dfh,09ah,08ch,08bh,09eh,08bh	; 1296
	defb 08ah,09eh,08ch,0dfh,092h,08ah,09ah,089h,09ah,0dfh,093h,09ah,091h,08bh,09eh,092h	; 12a6
	defb 09ah,091h,08bh,09ah,0dfh,093h,09eh,0dfh,09dh,090h,09ch,09eh,0d1h,0f5h	; 12b6
; mensaje 26: El examinarlo no revela nada importante.
	defb 0bah,093h,0dfh,09ah,087h,09eh,092h,096h,091h,09eh,08dh,093h,090h,0dfh,091h,090h	; 12c4
	defb 0dfh,08dh,09ah,089h,09ah,093h,09eh,0dfh,091h,09eh,09bh,09eh,0dfh,096h,092h,08fh	; 12d4
	defb 090h,08dh,08bh,09eh,091h,08bh,09ah,0d1h,0f5h	; 12e4
; mensaje 27: Has tirado _.
	defb 0b7h,09eh,08ch,0dfh,08bh,096h,08dh,09eh,09bh,090h,0dfh,0a0h,0d1h,0f5h	; 12ed
; mensaje 28: La puerta está firmemente cerrada. 
	defb 0b3h,09eh,0dfh,08fh,08ah,09ah,08dh,08bh,09eh,0dfh,09ah,08ch,08bh,0eah,0dfh,099h	; 12fb
	defb 096h,08dh,092h,09ah,092h,09ah,091h,08bh,09ah,0dfh,09ch,09ah,08dh,08dh,09eh,09bh	; 130b
	defb 09eh,0d1h,0dfh,0f5h	; 131b
; mensaje 29: Es una maciza puerta con un siniestro aldabón en cada hoja.
	defb 0bah,08ch,0dfh,08ah,091h,09eh,0dfh,092h,09eh,09ch,096h,085h,09eh,0dfh,08fh,08ah	; 131f
	defb 09ah,08dh,08bh,09eh,0dfh,09ch,090h,091h,0dfh,08ah,091h,0dfh,08ch,096h,091h,096h	; 132f
	defb 09ah,08ch,08bh,08dh,090h,0dfh,09eh,093h,09bh,09eh,09dh,0e7h,091h,0dfh,09ah,091h	; 133f
	defb 0dfh,09ch,09eh,09bh,09eh,0dfh,097h,090h,095h,09eh,0d1h,0f5h	; 134f
; mensaje 30: Su espíritu no contesta.
	defb 0ach,08ah,0dfh,09ah,08ch,08fh,0e8h,08dh,096h,08bh,08ah,0dfh,091h,090h,0dfh,09ch	; 135b
	defb 090h,091h,08bh,09ah,08ch,08bh,09eh,0d1h,0f5h	; 136b
; mensaje 31: Tienen forma de calavera. Pueden moverse para llamar.
	defb 0abh,096h,09ah,091h,09ah,091h,0dfh,099h,090h,08dh,092h,09eh,0dfh,09bh,09ah,0dfh	; 1374
	defb 09ch,09eh,093h,09eh,089h,09ah,08dh,09eh,0d1h,0dfh,0afh,08ah,09ah,09bh,09ah,091h	; 1384
	defb 0dfh,092h,090h,089h,09ah,08dh,08ch,09ah,0dfh,08fh,09eh,08dh,09eh,0dfh,093h,093h	; 1394
	defb 09eh,092h,09eh,08dh,0d1h,0f5h	; 13a4
; mensaje 32: Las puertas se abren con tétrico chirrido, dejando entrever las tinieblas que guardan...
	defb 0b3h,09eh,08ch,0dfh,08fh,08ah,09ah,08dh,08bh,09eh,08ch,0dfh,08ch,09ah,0dfh,09eh	; 13aa
	defb 09dh,08dh,09ah,091h,0dfh,09ch,090h,091h,0dfh,08bh,0e9h,08bh,08dh,096h,09ch,090h	; 13ba
	defb 0dfh,09ch,097h,096h,08dh,08dh,096h,09bh,090h,0d3h,0dfh,09bh,09ah,095h,09eh,091h	; 13ca
	defb 09bh,090h,0dfh,09ah,091h,08bh,08dh,09ah,089h,09ah,08dh,0dfh,093h,09eh,08ch,0dfh	; 13da
	defb 08bh,096h,091h,096h,09ah,09dh,093h,09eh,08ch,0dfh,08eh,08ah,09ah,0dfh,098h,08ah	; 13ea
	defb 09eh,08dh,09bh,09eh,091h,0d1h,0d1h,0d1h,0f5h	; 13fa
; mensaje 33: Con sanguinolenta gula, Marttus muerde tu cuello y succiona ávido tu valerosa sangre. Te adormeces más y más... sueñas...
	defb 0bch,090h,091h,0dfh,08ch,09eh,091h,098h,08ah,096h,091h,090h,093h,09ah,091h,08bh	; 1403
	defb 09eh,0dfh,098h,08ah,093h,09eh,0d3h,0dfh,0b2h,09eh,08dh,08bh,08bh,08ah,08ch,0dfh	; 1413
	defb 092h,08ah,09ah,08dh,09bh,09ah,0dfh,08bh,08ah,0dfh,09ch,08ah,09ah,093h,093h,090h	; 1423
	defb 0dfh,086h,0dfh,08ch,08ah,09ch,09ch,096h,090h,091h,09eh,0dfh,0eah,089h,096h,09bh	; 1433
	defb 090h,0dfh,08bh,08ah,0dfh,089h,09eh,093h,09ah,08dh,090h,08ch,09eh,0dfh,08ch,09eh	; 1443
	defb 091h,098h,08dh,09ah,0d1h,0dfh,0abh,09ah,0dfh,09eh,09bh,090h,08dh,092h,09ah,09ch	; 1453
	defb 09ah,08ch,0dfh,092h,0eah,08ch,0dfh,086h,0dfh,092h,0eah,08ch,0d1h,0d1h,0d1h,0dfh	; 1463
	defb 08ch,08ah,09ah,0e5h,09eh,08ch,0d1h,0d1h,0d1h,0f5h	; 1473
; mensaje 34: La estatua, con cavernosa voz, ruge: "Sólo entrará un alma cada vez".
	defb 0b3h,09eh,0dfh,09ah,08ch,08bh,09eh,08bh,08ah,09eh,0d3h,0dfh,09ch,090h,091h,0dfh	; 147d
	defb 09ch,09eh,089h,09ah,08dh,091h,090h,08ch,09eh,0dfh,089h,090h,085h,0d3h,0dfh,08dh	; 148d
	defb 08ah,098h,09ah,0c5h,0dfh,0ddh,0ach,0e7h,093h,090h,0dfh,09ah,091h,08bh,08dh,09eh	; 149d
	defb 08dh,0eah,0dfh,08ah,091h,0dfh,09eh,093h,092h,09eh,0dfh,09ch,09eh,09bh,09eh,0dfh	; 14ad
	defb 089h,09ah,085h,0ddh,0d1h,0f5h	; 14bd
; mensaje 35: El vampiro dice: "
	defb 0bah,093h,0dfh,089h,09eh,092h,08fh,096h,08dh,090h,0dfh,09bh,096h,09ch,09ah,0c5h	; 14c3
	defb 0dfh,0ddh,0f5h	; 14d3
; mensaje 36: La estatua, con un sonoro eructo, se traga _. / 
	defb 0b3h,09eh,0dfh,09ah,08ch,08bh,09eh,08bh,08ah,09eh,0d3h,0dfh,09ch,090h,091h,0dfh	; 14d6
	defb 08ah,091h,0dfh,08ch,090h,091h,090h,08dh,090h,0dfh,09ah,08dh,08ah,09ch,08bh,090h	; 14e6
	defb 0d3h,0dfh,08ch,09ah,0dfh,08bh,08dh,09eh,098h,09eh,0dfh,0a0h,0d1h,0f2h,0f5h	; 14f6
; mensaje 37: Furiosa, vomita repulsivamente _ entre espesas babas.
	defb 0b9h,08ah,08dh,096h,090h,08ch,09eh,0d3h,0dfh,089h,090h,092h,096h,08bh,09eh,0dfh	; 1505
	defb 08dh,09ah,08fh,08ah,093h,08ch,096h,089h,09eh,092h,09ah,091h,08bh,09ah,0dfh,0a0h	; 1515
	defb 0dfh,09ah,091h,08bh,08dh,09ah,0dfh,09ah,08ch,08fh,09ah,08ch,09eh,08ch,0dfh,09dh	; 1525
	defb 09eh,09dh,09eh,08ch,0d1h,0f5h	; 1535
; mensaje 38: La aventura ha terminado para tí. / 
	defb 0b3h,09eh,0dfh,09eh,089h,09ah,091h,08bh,08ah,08dh,09eh,0dfh,097h,09eh,0dfh,08bh	; 153b
	defb 09ah,08dh,092h,096h,091h,09eh,09bh,090h,0dfh,08fh,09eh,08dh,09eh,0dfh,08bh,0e8h	; 154b
	defb 0d1h,0f2h,0f5h	; 155b
; mensaje 39: Tu amigo se adentra en la cueva...
	defb 0abh,08ah,0dfh,09eh,092h,096h,098h,090h,0dfh,08ch,09ah,0dfh,09eh,09bh,09ah,091h	; 155e
	defb 08bh,08dh,09eh,0dfh,09ah,091h,0dfh,093h,09eh,0dfh,09ch,08ah,09ah,089h,09eh,0d1h	; 156e
	defb 0d1h,0d1h,0f5h	; 157e
; mensaje 40: Se escuchan ruidos de lucha... un tambaleante Taurus sale cubierto de arañazos y perseguido por una nube de alados seres. El agonizante
; gigante
	defb 0ach,09ah,0dfh,09ah,08ch,09ch,08ah,09ch,097h,09eh,091h,0dfh,08dh,08ah,096h,09bh	; 1581
	defb 090h,08ch,0dfh,09bh,09ah,0dfh,093h,08ah,09ch,097h,09eh,0d1h,0d1h,0d1h,0dfh,08ah	; 1591
	defb 091h,0dfh,08bh,09eh,092h,09dh,09eh,093h,09ah,09eh,091h,08bh,09ah,0dfh,0abh,09eh	; 15a1
	defb 08ah,08dh,08ah,08ch,0dfh,08ch,09eh,093h,09ah,0dfh,09ch,08ah,09dh,096h,09ah,08dh	; 15b1
	defb 08bh,090h,0dfh,09bh,09ah,0dfh,09eh,08dh,09eh,0e5h,09eh,085h,090h,08ch,0dfh,086h	; 15c1
	defb 0dfh,08fh,09ah,08dh,08ch,09ah,098h,08ah,096h,09bh,090h,0dfh,08fh,090h,08dh,0dfh	; 15d1
	defb 08ah,091h,09eh,0dfh,091h,08ah,09dh,09ah,0dfh,09bh,09ah,0dfh,09eh,093h,09eh,09bh	; 15e1
	defb 090h,08ch,0dfh,08ch,09ah,08dh,09ah,08ch,0d1h,0dfh,0bah,093h,0dfh,09eh,098h,090h	; 15f1
	defb 091h,096h,085h,09eh,091h,08bh,09ah,0dfh,098h,096h,098h,09eh,091h,08bh,09ah,0f5h	; 1601
; mensaje 41: Segundos después sale Fideo corriendo delante de una nube de viscosas y aleteantes criaturas. El asustado bardo
	defb 0ach,09ah,098h,08ah,091h,09bh,090h,08ch,0dfh,09bh,09ah,08ch,08fh,08ah,0e9h,08ch	; 1611
	defb 0dfh,08ch,09eh,093h,09ah,0dfh,0b9h,096h,09bh,09ah,090h,0dfh,09ch,090h,08dh,08dh	; 1621
	defb 096h,09ah,091h,09bh,090h,0dfh,09bh,09ah,093h,09eh,091h,08bh,09ah,0dfh,09bh,09ah	; 1631
	defb 0dfh,08ah,091h,09eh,0dfh,091h,08ah,09dh,09ah,0dfh,09bh,09ah,0dfh,089h,096h,08ch	; 1641
	defb 09ch,090h,08ch,09eh,08ch,0dfh,086h,0dfh,09eh,093h,09ah,08bh,09ah,09eh,091h,08bh	; 1651
	defb 09ah,08ch,0dfh,09ch,08dh,096h,09eh,08bh,08ah,08dh,09eh,08ch,0d1h,0dfh,0bah,093h	; 1661
	defb 0dfh,09eh,08ch,08ah,08ch,08bh,09eh,09bh,090h,0dfh,09dh,09eh,08dh,09bh,090h,0f5h	; 1671
; mensaje 42: grita: "¡Ayúdame...Jab...!" Los seres os envuelven, hay un breve pataleo y... en pocos momentos estáis muertos.
	defb 0dfh,098h,08dh,096h,08bh,09eh,0c5h,0dfh,0ddh,0eeh,0beh,086h,0e6h,09bh,09eh,092h	; 1681
	defb 09ah,0d1h,0d1h,0d1h,0b5h,09eh,09dh,0d1h,0d1h,0d1h,0deh,0ddh,0dfh,0b3h,090h,08ch	; 1691
	defb 0dfh,08ch,09ah,08dh,09ah,08ch,0dfh,090h,08ch,0dfh,09ah,091h,089h,08ah,09ah,093h	; 16a1
	defb 089h,09ah,091h,0d3h,0dfh,097h,09eh,086h,0dfh,08ah,091h,0dfh,09dh,08dh,09ah,089h	; 16b1
	defb 09ah,0dfh,08fh,09eh,08bh,09eh,093h,09ah,090h,0dfh,086h,0d1h,0d1h,0d1h,0dfh,09ah	; 16c1
	defb 091h,0dfh,08fh,090h,09ch,090h,08ch,0dfh,092h,090h,092h,09ah,091h,08bh,090h,08ch	; 16d1
	defb 0dfh,09ah,08ch,08bh,0eah,096h,08ch,0dfh,092h,08ah,09ah,08dh,08bh,090h,08ch,0d1h	; 16e1
	defb 0f5h	; 16f1
; mensaje 43: / De improviso, el engendrillo de las grutas se abalanza sobre tu cuello y con una feroz mueca asesina te desgarra la yugular. Mueres
; desangrado.
	defb 0f2h,0bbh,09ah,0dfh,096h,092h,08fh,08dh,090h,089h,096h,08ch,090h,0d3h,0dfh,09ah	; 16f2
	defb 093h,0dfh,09ah,091h,098h,09ah,091h,09bh,08dh,096h,093h,093h,090h,0dfh,09bh,09ah	; 1702
	defb 0dfh,093h,09eh,08ch,0dfh,098h,08dh,08ah,08bh,09eh,08ch,0dfh,08ch,09ah,0dfh,09eh	; 1712
	defb 09dh,09eh,093h,09eh,091h,085h,09eh,0dfh,08ch,090h,09dh,08dh,09ah,0dfh,08bh,08ah	; 1722
	defb 0dfh,09ch,08ah,09ah,093h,093h,090h,0dfh,086h,0dfh,09ch,090h,091h,0dfh,08ah,091h	; 1732
	defb 09eh,0dfh,099h,09ah,08dh,090h,085h,0dfh,092h,08ah,09ah,09ch,09eh,0dfh,09eh,08ch	; 1742
	defb 09ah,08ch,096h,091h,09eh,0dfh,08bh,09ah,0dfh,09bh,09ah,08ch,098h,09eh,08dh,08dh	; 1752
	defb 09eh,0dfh,093h,09eh,0dfh,086h,08ah,098h,08ah,093h,09eh,08dh,0d1h,0dfh,0b2h,08ah	; 1762
	defb 09ah,08dh,09ah,08ch,0dfh,09bh,09ah,08ch,09eh,091h,098h,08dh,09eh,09bh,090h,0d1h	; 1772
	defb 0f5h	; 1782
; mensaje 44: Taurus dice: "
	defb 0abh,09eh,08ah,08dh,08ah,08ch,0dfh,09bh,096h,09ch,09ah,0c5h,0dfh,0ddh,0f5h	; 1783
; mensaje 45: Jabato, eres mi mejor amigo".
	defb 0b5h,09eh,09dh,09eh,08bh,090h,0d3h,0dfh,09ah,08dh,09ah,08ch,0dfh,092h,096h,0dfh	; 1792
	defb 092h,09ah,095h,090h,08dh,0dfh,09eh,092h,096h,098h,090h,0ddh,0d1h,0f5h	; 17a2
; mensaje 46: ¡Socorro Jabato....la cría..!" Demasiado tarde. Tu amigo Fideo, con el cuello desgarrado por los afilados dientecillos, muere ante tus ojos.
; El traidor ser retorna volando a Morona.
	defb 0eeh,0ach,090h,09ch,090h,08dh,08dh,090h,0dfh,0b5h,09eh,09dh,09eh,08bh,090h,0d1h	; 17b0
	defb 0d1h,0d1h,0d1h,093h,09eh,0dfh,09ch,08dh,0e8h,09eh,0d1h,0d1h,0deh,0ddh,0dfh,0bbh	; 17c0
	defb 09ah,092h,09eh,08ch,096h,09eh,09bh,090h,0dfh,08bh,09eh,08dh,09bh,09ah,0d1h,0dfh	; 17d0
	defb 0abh,08ah,0dfh,09eh,092h,096h,098h,090h,0dfh,0b9h,096h,09bh,09ah,090h,0d3h,0dfh	; 17e0
	defb 09ch,090h,091h,0dfh,09ah,093h,0dfh,09ch,08ah,09ah,093h,093h,090h,0dfh,09bh,09ah	; 17f0
	defb 08ch,098h,09eh,08dh,08dh,09eh,09bh,090h,0dfh,08fh,090h,08dh,0dfh,093h,090h,08ch	; 1800
	defb 0dfh,09eh,099h,096h,093h,09eh,09bh,090h,08ch,0dfh,09bh,096h,09ah,091h,08bh,09ah	; 1810
	defb 09ch,096h,093h,093h,090h,08ch,0d3h,0dfh,092h,08ah,09ah,08dh,09ah,0dfh,09eh,091h	; 1820
	defb 08bh,09ah,0dfh,08bh,08ah,08ch,0dfh,090h,095h,090h,08ch,0d1h,0dfh,0bah,093h,0dfh	; 1830
	defb 08bh,08dh,09eh,096h,09bh,090h,08dh,0dfh,08ch,09ah,08dh,0dfh,08dh,09ah,08bh,090h	; 1840
	defb 08dh,091h,09eh,0dfh,089h,090h,093h,09eh,091h,09bh,090h,0dfh,09eh,0dfh,0b2h,090h	; 1850
	defb 08dh,090h,091h,09eh,0d1h,0f5h	; 1860
; mensaje 47: Fideo yace muerto. 
	defb 0dfh,0b9h,096h,09bh,09ah,090h,0dfh,086h,09eh,09ch,09ah,0dfh,092h,08ah,09ah,08dh	; 1866
	defb 08bh,090h,0d1h,0dfh,0f5h	; 1876
; mensaje 48: Fideo dice: "
	defb 0b9h,096h,09bh,09ah,090h,0dfh,09bh,096h,09ch,09ah,0c5h,0dfh,0ddh,0f5h	; 187b
; mensaje 49: Vale, Jabato". 
	defb 0a9h,09eh,093h,09ah,0d3h,0dfh,0b5h,09eh,09dh,09eh,08bh,090h,0ddh,0d1h,0dfh,0f5h	; 1889
; mensaje 50: / Ha llegado Fideo.
	defb 0f2h,0b7h,09eh,0dfh,093h,093h,09ah,098h,09eh,09bh,090h,0dfh,0b9h,096h,09bh,09ah	; 1899
	defb 090h,0d1h,0f5h	; 18a9
; mensaje 51: Eres tú mismo.
	defb 0bah,08dh,09ah,08ch,0dfh,08bh,0e6h,0dfh,092h,096h,08ch,092h,090h,0d1h,0f5h	; 18ac
; mensaje 52: Pobre Fideo, pobre".
	defb 0afh,090h,09dh,08dh,09ah,0dfh,0b9h,096h,09bh,09ah,090h,0d3h,0dfh,08fh,090h,09dh	; 18bb
	defb 08dh,09ah,0ddh,0d1h,0f5h	; 18cb
; mensaje 53: A lo lejos se oyen los gritos del perdido Fideo clamando auxilio...
	defb 0beh,0dfh,093h,090h,0dfh,093h,09ah,095h,090h,08ch,0dfh,08ch,09ah,0dfh,090h,086h	; 18d0
	defb 09ah,091h,0dfh,093h,090h,08ch,0dfh,098h,08dh,096h,08bh,090h,08ch,0dfh,09bh,09ah	; 18e0
	defb 093h,0dfh,08fh,09ah,08dh,09bh,096h,09bh,090h,0dfh,0b9h,096h,09bh,09ah,090h,0dfh	; 18f0
	defb 09ch,093h,09eh,092h,09eh,091h,09bh,090h,0dfh,09eh,08ah,087h,096h,093h,096h,090h	; 1900
	defb 0d1h,0d1h,0d1h,0f5h	; 1910
; mensaje 54: / Una anciana y decrépita vampira te ofrece un hediondo puchero de humeante sangre en la que flotan gelatinosos coágulos. 
	defb 0f2h,0aah,091h,09eh,0dfh,09eh,091h,09ch,096h,09eh,091h,09eh,0dfh,086h,0dfh,09bh	; 1914
	defb 09ah,09ch,08dh,0e9h,08fh,096h,08bh,09eh,0dfh,089h,09eh,092h,08fh,096h,08dh,09eh	; 1924
	defb 0dfh,08bh,09ah,0dfh,090h,099h,08dh,09ah,09ch,09ah,0dfh,08ah,091h,0dfh,097h,09ah	; 1934
	defb 09bh,096h,090h,091h,09bh,090h,0dfh,08fh,08ah,09ch,097h,09ah,08dh,090h,0dfh,09bh	; 1944
	defb 09ah,0dfh,097h,08ah,092h,09ah,09eh,091h,08bh,09ah,0dfh,08ch,09eh,091h,098h,08dh	; 1954
	defb 09ah,0dfh,09ah,091h,0dfh,093h,09eh,0dfh,08eh,08ah,09ah,0dfh,099h,093h,090h,08bh	; 1964
	defb 09eh,091h,0dfh,098h,09ah,093h,09eh,08bh,096h,091h,090h,08ch,090h,08ch,0dfh,09ch	; 1974
	defb 090h,0eah,098h,08ah,093h,090h,08ch,0d1h,0dfh,0f5h	; 1984
; mensaje 55: Has infringido un terrible ritual de estos horrendos seres. La anciana, muy ofendida, emite su famoso chirrido ultrasónico. El ruido
; despierta a toda la camada. Te miran, la baba chorrea ansiosa de sus abiertas fauces... vuelan hacia tí... es el fin.
	defb 0b7h,09eh,08ch,0dfh,096h,091h,099h,08dh,096h,091h,098h,096h,09bh,090h,0dfh,08ah	; 198e
	defb 091h,0dfh,08bh,09ah,08dh,08dh,096h,09dh,093h,09ah,0dfh,08dh,096h,08bh,08ah,09eh	; 199e
	defb 093h,0dfh,09bh,09ah,0dfh,09ah,08ch,08bh,090h,08ch,0dfh,097h,090h,08dh,08dh,09ah	; 19ae
	defb 091h,09bh,090h,08ch,0dfh,08ch,09ah,08dh,09ah,08ch,0d1h,0dfh,0b3h,09eh,0dfh,09eh	; 19be
	defb 091h,09ch,096h,09eh,091h,09eh,0d3h,0dfh,092h,08ah,086h,0dfh,090h,099h,09ah,091h	; 19ce
	defb 09bh,096h,09bh,09eh,0d3h,0dfh,09ah,092h,096h,08bh,09ah,0dfh,08ch,08ah,0dfh,099h	; 19de
	defb 09eh,092h,090h,08ch,090h,0dfh,09ch,097h,096h,08dh,08dh,096h,09bh,090h,0dfh,08ah	; 19ee
	defb 093h,08bh,08dh,09eh,08ch,0e7h,091h,096h,09ch,090h,0d1h,0dfh,0bah,093h,0dfh,08dh	; 19fe
	defb 08ah,096h,09bh,090h,0dfh,09bh,09ah,08ch,08fh,096h,09ah,08dh,08bh,09eh,0dfh,09eh	; 1a0e
	defb 0dfh,08bh,090h,09bh,09eh,0dfh,093h,09eh,0dfh,09ch,09eh,092h,09eh,09bh,09eh,0d1h	; 1a1e
	defb 0dfh,0abh,09ah,0dfh,092h,096h,08dh,09eh,091h,0d3h,0dfh,093h,09eh,0dfh,09dh,09eh	; 1a2e
	defb 09dh,09eh,0dfh,09ch,097h,090h,08dh,08dh,09ah,09eh,0dfh,09eh,091h,08ch,096h,090h	; 1a3e
	defb 08ch,09eh,0dfh,09bh,09ah,0dfh,08ch,08ah,08ch,0dfh,09eh,09dh,096h,09ah,08dh,08bh	; 1a4e
	defb 09eh,08ch,0dfh,099h,09eh,08ah,09ch,09ah,08ch,0d1h,0d1h,0d1h,0dfh,089h,08ah,09ah	; 1a5e
	defb 093h,09eh,091h,0dfh,097h,09eh,09ch,096h,09eh,0dfh,08bh,0e8h,0d1h,0d1h,0d1h,0dfh	; 1a6e
	defb 09ah,08ch,0dfh,09ah,093h,0dfh,099h,096h,091h,0d1h,0f5h	; 1a7e
; mensaje 56: ¡Has acertado con el ritual! La feliz anfitriona emprende errático vuelo.
	defb 0eeh,0b7h,09eh,08ch,0dfh,09eh,09ch,09ah,08dh,08bh,09eh,09bh,090h,0dfh,09ch,090h	; 1a89
	defb 091h,0dfh,09ah,093h,0dfh,08dh,096h,08bh,08ah,09eh,093h,0deh,0dfh,0b3h,09eh,0dfh	; 1a99
	defb 099h,09ah,093h,096h,085h,0dfh,09eh,091h,099h,096h,08bh,08dh,096h,090h,091h,09eh	; 1aa9
	defb 0dfh,09ah,092h,08fh,08dh,09ah,091h,09bh,09ah,0dfh,09ah,08dh,08dh,0eah,08bh,096h	; 1ab9
	defb 09ch,090h,0dfh,089h,08ah,09ah,093h,090h,0d1h,0f5h	; 1ac9
; mensaje 57: La anciana dice: "
	defb 0b3h,09eh,0dfh,09eh,091h,09ch,096h,09eh,091h,09eh,0dfh,09bh,096h,09ch,09ah,0c5h	; 1ad3
	defb 0dfh,0ddh,0f5h	; 1ae3
; mensaje 58: Bvebe y shabodea. Tzodavía eztá calientze".
	defb 0bdh,089h,09ah,09dh,09ah,0dfh,086h,0dfh,08ch,097h,09eh,09dh,090h,09bh,09ah,09eh	; 1ae6
	defb 0d1h,0dfh,0abh,085h,090h,09bh,09eh,089h,0e8h,09eh,0dfh,09ah,085h,08bh,0eah,0dfh	; 1af6
	defb 09ch,09eh,093h,096h,09ah,091h,08bh,085h,09ah,0ddh,0d1h,0f5h	; 1b06
; mensaje 59: Terrible hachazo propinado por la estatua de la izquierda.
	defb 0abh,09ah,08dh,08dh,096h,09dh,093h,09ah,0dfh,097h,09eh,09ch,097h,09eh,085h,090h	; 1b12
	defb 0dfh,08fh,08dh,090h,08fh,096h,091h,09eh,09bh,090h,0dfh,08fh,090h,08dh,0dfh,093h	; 1b22
	defb 09eh,0dfh,09ah,08ch,08bh,09eh,08bh,08ah,09eh,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh	; 1b32
	defb 096h,085h,08eh,08ah,096h,09ah,08dh,09bh,09eh,0d1h,0f5h	; 1b42
; mensaje 60: Zsiéndade y dzrelájade edztranjedo, ofrédzeme du cueillo...", con una maliciosa mueca entre sus enormes colmillos.
	defb 0a5h,08ch,096h,0e9h,091h,09bh,09eh,09bh,09ah,0dfh,086h,0dfh,09bh,085h,08dh,09ah	; 1b4d
	defb 093h,0eah,095h,09eh,09bh,09ah,0dfh,09ah,09bh,085h,08bh,08dh,09eh,091h,095h,09ah	; 1b5d
	defb 09bh,090h,0d3h,0dfh,090h,099h,08dh,0e9h,09bh,085h,09ah,092h,09ah,0dfh,09bh,08ah	; 1b6d
	defb 0dfh,09ch,08ah,09ah,096h,093h,093h,090h,0d1h,0d1h,0d1h,0ddh,0d3h,0dfh,09ch,090h	; 1b7d
	defb 091h,0dfh,08ah,091h,09eh,0dfh,092h,09eh,093h,096h,09ch,096h,090h,08ch,09eh,0dfh	; 1b8d
	defb 092h,08ah,09ah,09ch,09eh,0dfh,09ah,091h,08bh,08dh,09ah,0dfh,08ch,08ah,08ch,0dfh	; 1b9d
	defb 09ah,091h,090h,08dh,092h,09ah,08ch,0dfh,09ch,090h,093h,092h,096h,093h,093h,090h	; 1bad
	defb 08ch,0d1h,0f5h	; 1bbd
; mensaje 61: Tzoma, bvebe deszta rica y nudridiva tzangre, luego magzdica gom güidado os gujosos goágulos", y te presenta la fétida mezcla.
	defb 0abh,085h,090h,092h,09eh,0d3h,0dfh,09dh,089h,09ah,09dh,09ah,0dfh,09bh,09ah,08ch	; 1bc0
	defb 085h,08bh,09eh,0dfh,08dh,096h,09ch,09eh,0dfh,086h,0dfh,091h,08ah,09bh,08dh,096h	; 1bd0
	defb 09bh,096h,089h,09eh,0dfh,08bh,085h,09eh,091h,098h,08dh,09ah,0d3h,0dfh,093h,08ah	; 1be0
	defb 09ah,098h,090h,0dfh,092h,09eh,098h,085h,09bh,096h,09ch,09eh,0dfh,098h,090h,092h	; 1bf0
	defb 0dfh,098h,0e1h,096h,09bh,09eh,09bh,090h,0dfh,090h,08ch,0dfh,098h,08ah,095h,090h	; 1c00
	defb 08ch,090h,08ch,0dfh,098h,090h,0eah,098h,08ah,093h,090h,08ch,0ddh,0d3h,0dfh,086h	; 1c10
	defb 0dfh,08bh,09ah,0dfh,08fh,08dh,09ah,08ch,09ah,091h,08bh,09eh,0dfh,093h,09eh,0dfh	; 1c20
	defb 099h,0e9h,08bh,096h,09bh,09eh,0dfh,092h,09ah,085h,09ch,093h,09eh,0d1h,0f5h	; 1c30
; mensaje 62: Hola Jabato".
	defb 0b7h,090h,093h,09eh,0dfh,0b5h,09eh,09dh,09eh,08bh,090h,0ddh,0d1h,0f5h	; 1c3f
; mensaje 63: Recontrarepítelo si te atreves.
	defb 0adh,09ah,09ch,090h,091h,08bh,08dh,09eh,08dh,09ah,08fh,0e8h,08bh,09ah,093h,090h	; 1c4d
	defb 0dfh,08ch,096h,0dfh,08bh,09ah,0dfh,09eh,08bh,08dh,09ah,089h,09ah,08ch,0d1h,0f5h	; 1c5d
; mensaje 64: Dzime zi zabes guién ez el zeñor del dezierto y d'la noshe", y se queda mirando tu yugular mientras mastica un elástico coágulo.
	defb 0bbh,085h,096h,092h,09ah,0dfh,085h,096h,0dfh,085h,09eh,09dh,09ah,08ch,0dfh,098h	; 1c6d
	defb 08ah,096h,0e9h,091h,0dfh,09ah,085h,0dfh,09ah,093h,0dfh,085h,09ah,0e5h,090h,08dh	; 1c7d
	defb 0dfh,09bh,09ah,093h,0dfh,09bh,09ah,085h,096h,09ah,08dh,08bh,090h,0dfh,086h,0dfh	; 1c8d
	defb 09bh,0d8h,093h,09eh,0dfh,091h,090h,08ch,097h,09ah,0ddh,0d3h,0dfh,086h,0dfh,08ch	; 1c9d
	defb 09ah,0dfh,08eh,08ah,09ah,09bh,09eh,0dfh,092h,096h,08dh,09eh,091h,09bh,090h,0dfh	; 1cad
	defb 08bh,08ah,0dfh,086h,08ah,098h,08ah,093h,09eh,08dh,0dfh,092h,096h,09ah,091h,08bh	; 1cbd
	defb 08dh,09eh,08ch,0dfh,092h,09eh,08ch,08bh,096h,09ch,09eh,0dfh,08ah,091h,0dfh,09ah	; 1ccd
	defb 093h,0eah,08ch,08bh,096h,09ch,090h,0dfh,09ch,090h,0eah,098h,08ah,093h,090h,0d1h	; 1cdd
	defb 0f5h	; 1ced
; mensaje 65: /  /  /  /  /  /                   ¡Felicidades! /  /  /         Has completado con éxito la aventura. /  /  / Los programadores, grafistas y
; el resto del equipo de Aventuras AD esperamos que hayas disfrutado con... /  /  /                     EL JABATO /  /  /                
; ¡Hasta la próxima!
	defb 0f2h,0f2h,0f2h,0f2h,0f2h,0f2h,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh	; 1cee
	defb 0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0eeh,0b9h,09ah,093h,096h,09ch,096h,09bh	; 1cfe
	defb 09eh,09bh,09ah,08ch,0deh,0f2h,0f2h,0f2h,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh	; 1d0e
	defb 0b7h,09eh,08ch,0dfh,09ch,090h,092h,08fh,093h,09ah,08bh,09eh,09bh,090h,0dfh,09ch	; 1d1e
	defb 090h,091h,0dfh,0e9h,087h,096h,08bh,090h,0dfh,093h,09eh,0dfh,09eh,089h,09ah,091h	; 1d2e
	defb 08bh,08ah,08dh,09eh,0d1h,0f2h,0f2h,0f2h,0b3h,090h,08ch,0dfh,08fh,08dh,090h,098h	; 1d3e
	defb 08dh,09eh,092h,09eh,09bh,090h,08dh,09ah,08ch,0d3h,0dfh,098h,08dh,09eh,099h,096h	; 1d4e
	defb 08ch,08bh,09eh,08ch,0dfh,086h,0dfh,09ah,093h,0dfh,08dh,09ah,08ch,08bh,090h,0dfh	; 1d5e
	defb 09bh,09ah,093h,0dfh,09ah,08eh,08ah,096h,08fh,090h,0dfh,09bh,09ah,0dfh,0beh,089h	; 1d6e
	defb 09ah,091h,08bh,08ah,08dh,09eh,08ch,0dfh,0beh,0bbh,0dfh,09ah,08ch,08fh,09ah,08dh	; 1d7e
	defb 09eh,092h,090h,08ch,0dfh,08eh,08ah,09ah,0dfh,097h,09eh,086h,09eh,08ch,0dfh,09bh	; 1d8e
	defb 096h,08ch,099h,08dh,08ah,08bh,09eh,09bh,090h,0dfh,09ch,090h,091h,0d1h,0d1h,0d1h	; 1d9e
	defb 0f2h,0f2h,0f2h,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh	; 1dae
	defb 0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0bah,0b3h,0dfh,0b5h,0beh,0bdh,0beh,0abh,0b0h	; 1dbe
	defb 0f2h,0f2h,0f2h,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh	; 1dce
	defb 0dfh,0dfh,0dfh,0eeh,0b7h,09eh,08ch,08bh,09eh,0dfh,093h,09eh,0dfh,08fh,08dh,0e7h	; 1dde
	defb 087h,096h,092h,09eh,0deh,0f5h	; 1dee
; mensaje 66: Anclada cerca está la típica barca fluvial egipcia.
	defb 0dfh,0beh,091h,09ch,093h,09eh,09bh,09eh,0dfh,09ch,09ah,08dh,09ch,09eh,0dfh,09ah	; 1df4
	defb 08ch,08bh,0eah,0dfh,093h,09eh,0dfh,08bh,0e8h,08fh,096h,09ch,09eh,0dfh,09dh,09eh	; 1e04
	defb 08dh,09ch,09eh,0dfh,099h,093h,08ah,089h,096h,09eh,093h,0dfh,09ah,098h,096h,08fh	; 1e14
	defb 09ch,096h,09eh,0d1h,0f5h	; 1e24
; mensaje 67: Curioseando por entre los puestos de venta, ves a tu amigo Fideo. 
	defb 0dfh,0bch,08ah,08dh,096h,090h,08ch,09ah,09eh,091h,09bh,090h,0dfh,08fh,090h,08dh	; 1e29
	defb 0dfh,09ah,091h,08bh,08dh,09ah,0dfh,093h,090h,08ch,0dfh,08fh,08ah,09ah,08ch,08bh	; 1e39
	defb 090h,08ch,0dfh,09bh,09ah,0dfh,089h,09ah,091h,08bh,09eh,0d3h,0dfh,089h,09ah,08ch	; 1e49
	defb 0dfh,09eh,0dfh,08bh,08ah,0dfh,09eh,092h,096h,098h,090h,0dfh,0b9h,096h,09bh,09ah	; 1e59
	defb 090h,0d1h,0dfh,0f5h	; 1e69
; mensaje 68: / El traficante dice: "
	defb 0f2h,0bah,093h,0dfh,08bh,08dh,09eh,099h,096h,09ch,09eh,091h,08bh,09ah,0dfh,09bh	; 1e6d
	defb 096h,09ch,09ah,0c5h,0dfh,0ddh,0f5h	; 1e7d
; mensaje 69: Allí me dirijo, pero yo voy y vengo, y por el camino me entretengo".
	defb 0beh,093h,093h,0e8h,0dfh,092h,09ah,0dfh,09bh,096h,08dh,096h,095h,090h,0d3h,0dfh	; 1e84
	defb 08fh,09ah,08dh,090h,0dfh,086h,090h,0dfh,089h,090h,086h,0dfh,086h,0dfh,089h,09ah	; 1e94
	defb 091h,098h,090h,0d3h,0dfh,086h,0dfh,08fh,090h,08dh,0dfh,09ah,093h,0dfh,09ch,09eh	; 1ea4
	defb 092h,096h,091h,090h,0dfh,092h,09ah,0dfh,09ah,091h,08bh,08dh,09ah,08bh,09ah,091h	; 1eb4
	defb 098h,090h,0ddh,0d1h,0f5h	; 1ec4
; mensaje 70: Forman una variada mezcla, pero al fijarte con más atención, notas que algunos muestran unas extrañas marcas paralelas en el cuello.
	defb 0b9h,090h,08dh,092h,09eh,091h,0dfh,08ah,091h,09eh,0dfh,089h,09eh,08dh,096h,09eh	; 1ec9
	defb 09bh,09eh,0dfh,092h,09ah,085h,09ch,093h,09eh,0d3h,0dfh,08fh,09ah,08dh,090h,0dfh	; 1ed9
	defb 09eh,093h,0dfh,099h,096h,095h,09eh,08dh,08bh,09ah,0dfh,09ch,090h,091h,0dfh,092h	; 1ee9
	defb 0eah,08ch,0dfh,09eh,08bh,09ah,091h,09ch,096h,0e7h,091h,0d3h,0dfh,091h,090h,08bh	; 1ef9
	defb 09eh,08ch,0dfh,08eh,08ah,09ah,0dfh,09eh,093h,098h,08ah,091h,090h,08ch,0dfh,092h	; 1f09
	defb 08ah,09ah,08ch,08bh,08dh,09eh,091h,0dfh,08ah,091h,09eh,08ch,0dfh,09ah,087h,08bh	; 1f19
	defb 08dh,09eh,0e5h,09eh,08ch,0dfh,092h,09eh,08dh,09ch,09eh,08ch,0dfh,08fh,09eh,08dh	; 1f29
	defb 09eh,093h,09ah,093h,09eh,08ch,0dfh,09ah,091h,0dfh,09ah,093h,0dfh,09ch,08ah,09ah	; 1f39
	defb 093h,093h,090h,0d1h,0f5h	; 1f49
; mensaje 71: Fideo está aquí.
	defb 0dfh,0b9h,096h,09bh,09ah,090h,0dfh,09ah,08ch,08bh,0eah,0dfh,09eh,08eh,08ah,0e8h	; 1f4e
	defb 0d1h,0f5h	; 1f5e
; mensaje 72: Por todo Egipto se murmura sobre una bella extranjera que está en poder de los Kepher".
	defb 0afh,090h,08dh,0dfh,08bh,090h,09bh,090h,0dfh,0bah,098h,096h,08fh,08bh,090h,0dfh	; 1f60
	defb 08ch,09ah,0dfh,092h,08ah,08dh,092h,08ah,08dh,09eh,0dfh,08ch,090h,09dh,08dh,09ah	; 1f70
	defb 0dfh,08ah,091h,09eh,0dfh,09dh,09ah,093h,093h,09eh,0dfh,09ah,087h,08bh,08dh,09eh	; 1f80
	defb 091h,095h,09ah,08dh,09eh,0dfh,08eh,08ah,09ah,0dfh,09ah,08ch,08bh,0eah,0dfh,09ah	; 1f90
	defb 091h,0dfh,08fh,090h,09bh,09ah,08dh,0dfh,09bh,09ah,0dfh,093h,090h,08ch,0dfh,0b4h	; 1fa0
	defb 09ah,08fh,097h,09ah,08dh,0ddh,0d1h,0f5h	; 1fb0
; mensaje 73: ¿Hacia dónde vamos, Jabato?"
	defb 0edh,0b7h,09eh,09ch,096h,09eh,0dfh,09bh,0e7h,091h,09bh,09ah,0dfh,089h,09eh,092h	; 1fb8
	defb 090h,08ch,0d3h,0dfh,0b5h,09eh,09dh,09eh,08bh,090h,0c0h,0ddh,0f5h	; 1fc8
; mensaje 74: Es el nombre de la terrible secta del escarabajo. Si pagas bien, venceré mi temor y te acompañaré hasta uno de sus puntos de encuentro, pero
; insisto en que es muy peligroso".
	defb 0bah,08ch,0dfh,09ah,093h,0dfh,091h,090h,092h,09dh,08dh,09ah,0dfh,09bh,09ah,0dfh	; 1fd5
	defb 093h,09eh,0dfh,08bh,09ah,08dh,08dh,096h,09dh,093h,09ah,0dfh,08ch,09ah,09ch,08bh	; 1fe5
	defb 09eh,0dfh,09bh,09ah,093h,0dfh,09ah,08ch,09ch,09eh,08dh,09eh,09dh,09eh,095h,090h	; 1ff5
	defb 0d1h,0dfh,0ach,096h,0dfh,08fh,09eh,098h,09eh,08ch,0dfh,09dh,096h,09ah,091h,0d3h	; 2005
	defb 0dfh,089h,09ah,091h,09ch,09ah,08dh,0e9h,0dfh,092h,096h,0dfh,08bh,09ah,092h,090h	; 2015
	defb 08dh,0dfh,086h,0dfh,08bh,09ah,0dfh,09eh,09ch,090h,092h,08fh,09eh,0e5h,09eh,08dh	; 2025
	defb 0e9h,0dfh,097h,09eh,08ch,08bh,09eh,0dfh,08ah,091h,090h,0dfh,09bh,09ah,0dfh,08ch	; 2035
	defb 08ah,08ch,0dfh,08fh,08ah,091h,08bh,090h,08ch,0dfh,09bh,09ah,0dfh,09ah,091h,09ch	; 2045
	defb 08ah,09ah,091h,08bh,08dh,090h,0d3h,0dfh,08fh,09ah,08dh,090h,0dfh,096h,091h,08ch	; 2055
	defb 096h,08ch,08bh,090h,0dfh,09ah,091h,0dfh,08eh,08ah,09ah,0dfh,09ah,08ch,0dfh,092h	; 2065
	defb 08ah,086h,0dfh,08fh,09ah,093h,096h,098h,08dh,090h,08ch,090h,0ddh,0d1h,0f5h	; 2075
; mensaje 75: Hola, qué tal", con una ambigua sonrisa.
	defb 0b7h,090h,093h,09eh,0d3h,0dfh,08eh,08ah,0e9h,0dfh,08bh,09eh,093h,0ddh,0d3h,0dfh	; 2084
	defb 09ch,090h,091h,0dfh,08ah,091h,09eh,0dfh,09eh,092h,09dh,096h,098h,08ah,09eh,0dfh	; 2094
	defb 08ch,090h,091h,08dh,096h,08ch,09eh,0d1h,0f5h	; 20a4
; mensaje 76: No conozco el camino. 
	defb 0b1h,090h,0dfh,09ch,090h,091h,090h,085h,09ch,090h,0dfh,09ah,093h,0dfh,09ch,09eh	; 20ad
	defb 092h,096h,091h,090h,0d1h,0dfh,0f5h	; 20bd
; mensaje 77: Tras reposar un ratito, continúas la aventura tan despistado como antes.
	defb 0abh,08dh,09eh,08ch,0dfh,08dh,09ah,08fh,090h,08ch,09eh,08dh,0dfh,08ah,091h,0dfh	; 20c4
	defb 08dh,09eh,08bh,096h,08bh,090h,0d3h,0dfh,09ch,090h,091h,08bh,096h,091h,0e6h,09eh	; 20d4
	defb 08ch,0dfh,093h,09eh,0dfh,09eh,089h,09ah,091h,08bh,08ah,08dh,09eh,0dfh,08bh,09eh	; 20e4
	defb 091h,0dfh,09bh,09ah,08ch,08fh,096h,08ch,08bh,09eh,09bh,090h,0dfh,09ch,090h,092h	; 20f4
	defb 090h,0dfh,09eh,091h,08bh,09ah,08ch,0d1h,0f5h	; 2104
; mensaje 78: En uno de los mausoleos encontraréis algo para combatir el poder de los Kepher".
	defb 0bah,091h,0dfh,08ah,091h,090h,0dfh,09bh,09ah,0dfh,093h,090h,08ch,0dfh,092h,09eh	; 210d
	defb 08ah,08ch,090h,093h,09ah,090h,08ch,0dfh,09ah,091h,09ch,090h,091h,08bh,08dh,09eh	; 211d
	defb 08dh,0e9h,096h,08ch,0dfh,09eh,093h,098h,090h,0dfh,08fh,09eh,08dh,09eh,0dfh,09ch	; 212d
	defb 090h,092h,09dh,09eh,08bh,096h,08dh,0dfh,09ah,093h,0dfh,08fh,090h,09bh,09ah,08dh	; 213d
	defb 0dfh,09bh,09ah,0dfh,093h,090h,08ch,0dfh,0b4h,09ah,08fh,097h,09ah,08dh,0ddh,0d1h	; 214d
	defb 0f5h	; 215d
; mensaje 79: ¿Qué andáis buscando, viajeros?"
	defb 0edh,0aeh,08ah,0e9h,0dfh,09eh,091h,09bh,0eah,096h,08ch,0dfh,09dh,08ah,08ch,09ch	; 215e
	defb 09eh,091h,09bh,090h,0d3h,0dfh,089h,096h,09eh,095h,09ah,08dh,090h,08ch,0c0h,0ddh	; 216e
	defb 0f5h	; 217e
; mensaje 80: Cruzáis el umbral. De la penumbra se van destacando poco a poco varias sombrías figuras. Os capturan pese a vuestra resistencia y sois
; cruelmente inmolados para una mayor gloria del dios Kepher.
	defb 0bch,08dh,08ah,085h,0eah,096h,08ch,0dfh,09ah,093h,0dfh,08ah,092h,09dh,08dh,09eh	; 217f
	defb 093h,0d1h,0dfh,0bbh,09ah,0dfh,093h,09eh,0dfh,08fh,09ah,091h,08ah,092h,09dh,08dh	; 218f
	defb 09eh,0dfh,08ch,09ah,0dfh,089h,09eh,091h,0dfh,09bh,09ah,08ch,08bh,09eh,09ch,09eh	; 219f
	defb 091h,09bh,090h,0dfh,08fh,090h,09ch,090h,0dfh,09eh,0dfh,08fh,090h,09ch,090h,0dfh	; 21af
	defb 089h,09eh,08dh,096h,09eh,08ch,0dfh,08ch,090h,092h,09dh,08dh,0e8h,09eh,08ch,0dfh	; 21bf
	defb 099h,096h,098h,08ah,08dh,09eh,08ch,0d1h,0dfh,0b0h,08ch,0dfh,09ch,09eh,08fh,08bh	; 21cf
	defb 08ah,08dh,09eh,091h,0dfh,08fh,09ah,08ch,09ah,0dfh,09eh,0dfh,089h,08ah,09ah,08ch	; 21df
	defb 08bh,08dh,09eh,0dfh,08dh,09ah,08ch,096h,08ch,08bh,09ah,091h,09ch,096h,09eh,0dfh	; 21ef
	defb 086h,0dfh,08ch,090h,096h,08ch,0dfh,09ch,08dh,08ah,09ah,093h,092h,09ah,091h,08bh	; 21ff
	defb 09ah,0dfh,096h,091h,092h,090h,093h,09eh,09bh,090h,08ch,0dfh,08fh,09eh,08dh,09eh	; 220f
	defb 0dfh,08ah,091h,09eh,0dfh,092h,09eh,086h,090h,08dh,0dfh,098h,093h,090h,08dh,096h	; 221f
	defb 09eh,0dfh,09bh,09ah,093h,0dfh,09bh,096h,090h,08ch,0dfh,0b4h,09ah,08fh,097h,09ah	; 222f
	defb 08dh,0d1h,0f5h	; 223f
; mensaje 81: Fueron erigidos para mayor gloria de los faraones Kefrén, Keops y Micerino.
	defb 0b9h,08ah,09ah,08dh,090h,091h,0dfh,09ah,08dh,096h,098h,096h,09bh,090h,08ch,0dfh	; 2242
	defb 08fh,09eh,08dh,09eh,0dfh,092h,09eh,086h,090h,08dh,0dfh,098h,093h,090h,08dh,096h	; 2252
	defb 09eh,0dfh,09bh,09ah,0dfh,093h,090h,08ch,0dfh,099h,09eh,08dh,09eh,090h,091h,09ah	; 2262
	defb 08ch,0dfh,0b4h,09ah,099h,08dh,0e9h,091h,0d3h,0dfh,0b4h,09ah,090h,08fh,08ch,0dfh	; 2272
	defb 086h,0dfh,0b2h,096h,09ch,09ah,08dh,096h,091h,090h,0d1h,0f5h	; 2282
; mensaje 82: Encuentra a la bella Claudia.
	defb 0bah,091h,09ch,08ah,09ah,091h,08bh,08dh,09eh,0dfh,09eh,0dfh,093h,09eh,0dfh,09dh	; 228e
	defb 09ah,093h,093h,09eh,0dfh,0bch,093h,09eh,08ah,09bh,096h,09eh,0d1h,0f5h	; 229e
; mensaje 83: JABATO EN AFRICA
	defb 0b5h,0beh,0bdh,0beh,0abh,0b0h,0dfh,0bah,0b1h,0dfh,0beh,0b9h,0adh,0b6h,0bch,0beh	; 22ac
	defb 0f5h	; 22bc
; mensaje 84: Andrés Samudio
	defb 0beh,091h,09bh,08dh,0e9h,08ch,0dfh,0ach,09eh,092h,08ah,09bh,096h,090h,0f5h	; 22bd
; mensaje 85: Manolo González
	defb 0b2h,09eh,091h,090h,093h,090h,0dfh,0b8h,090h,091h,085h,0eah,093h,09ah,085h,0f5h	; 22cc
; mensaje 86: Juan Antonio Darder
	defb 0b5h,08ah,09eh,091h,0dfh,0beh,091h,08bh,090h,091h,096h,090h,0dfh,0bbh,09eh,08dh	; 22dc
	defb 09bh,09ah,08dh,0f5h	; 22ec
; mensaje 87: Carlos Marqués     
	defb 0bch,09eh,08dh,093h,090h,08ch,0dfh,0b2h,09eh,08dh,08eh,08ah,0e9h,08ch,0dfh,0dfh	; 22f0
	defb 0dfh,0dfh,0dfh,0f5h	; 2300
; mensaje 88: Paco Zarco    
	defb 0afh,09eh,09ch,090h,0dfh,0a5h,09eh,08dh,09ch,090h,0dfh,0dfh,0dfh,0dfh,0f5h	; 2304
; mensaje 89: Dirección:
	defb 0bbh,096h,08dh,09ah,09ch,09ch,096h,0e7h,091h,0c5h,0f5h	; 2313
; mensaje 90: Programación:
	defb 0afh,08dh,090h,098h,08dh,09eh,092h,09eh,09ch,096h,0e7h,091h,0c5h,0f5h	; 231e
; mensaje 91: Gráficos:    
	defb 0b8h,08dh,0eah,099h,096h,09ch,090h,08ch,0c5h,0dfh,0dfh,0dfh,0dfh,0f5h	; 232c
; mensaje 92: PRESENTAN
	defb 0afh,0adh,0bah,0ach,0bah,0b1h,0abh,0beh,0b1h,0f5h	; 233a
; mensaje 93: / Aferrando con su enorme fuerza uno de los bordes de la pesada losa, Taurus consigue levantarla. En el interior hay una momia.
	defb 0f2h,0beh,099h,09ah,08dh,08dh,09eh,091h,09bh,090h,0dfh,09ch,090h,091h,0dfh,08ch	; 2344
	defb 08ah,0dfh,09ah,091h,090h,08dh,092h,09ah,0dfh,099h,08ah,09ah,08dh,085h,09eh,0dfh	; 2354
	defb 08ah,091h,090h,0dfh,09bh,09ah,0dfh,093h,090h,08ch,0dfh,09dh,090h,08dh,09bh,09ah	; 2364
	defb 08ch,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,08fh,09ah,08ch,09eh,09bh,09eh,0dfh,093h	; 2374
	defb 090h,08ch,09eh,0d3h,0dfh,0abh,09eh,08ah,08dh,08ah,08ch,0dfh,09ch,090h,091h,08ch	; 2384
	defb 096h,098h,08ah,09ah,0dfh,093h,09ah,089h,09eh,091h,08bh,09eh,08dh,093h,09eh,0d1h	; 2394
	defb 0dfh,0bah,091h,0dfh,09ah,093h,0dfh,096h,091h,08bh,09ah,08dh,096h,090h,08dh,0dfh	; 23a4
	defb 097h,09eh,086h,0dfh,08ah,091h,09eh,0dfh,092h,090h,092h,096h,09eh,0d1h,0f5h	; 23b4
; mensaje 94: Estás sujetando la pesada momia.
	defb 0bah,08ch,08bh,0eah,08ch,0dfh,08ch,08ah,095h,09ah,08bh,09eh,091h,09bh,090h,0dfh	; 23c3
	defb 093h,09eh,0dfh,08fh,09ah,08ch,09eh,09bh,09eh,0dfh,092h,090h,092h,096h,09eh,0d1h	; 23d3
	defb 0f5h	; 23e3
; mensaje 95: Edez muy lizto, edzfectifamentze dzoy dzió medzmo. 
	defb 0bah,09bh,09ah,085h,0dfh,092h,08ah,086h,0dfh,093h,096h,085h,08bh,090h,0d3h,0dfh	; 23e4
	defb 09ah,09bh,085h,099h,09ah,09ch,08bh,096h,099h,09eh,092h,09ah,091h,08bh,085h,09ah	; 23f4
	defb 0dfh,09bh,085h,090h,086h,0dfh,09bh,085h,096h,0e7h,0dfh,092h,09ah,09bh,085h,092h	; 2404
	defb 090h,0d1h,0dfh,0f5h	; 2414
; mensaje 96: Lo siento, pero no puedo hacerlo".
	defb 0b3h,090h,0dfh,08ch,096h,09ah,091h,08bh,090h,0d3h,0dfh,08fh,09ah,08dh,090h,0dfh	; 2418
	defb 091h,090h,0dfh,08fh,08ah,09ah,09bh,090h,0dfh,097h,09eh,09ch,09ah,08dh,093h,090h	; 2428
	defb 0ddh,0d1h,0f5h	; 2438
; mensaje 97: Toma, _ es para tí".
	defb 0abh,090h,092h,09eh,0d3h,0dfh,0a0h,0dfh,09ah,08ch,0dfh,08fh,09eh,08dh,09eh,0dfh	; 243b
	defb 08bh,0e8h,0ddh,0d1h,0f5h	; 244b
; mensaje 98: Es de un bello tono dorado y tiene el poder de alimentar a las piedras.
	defb 0bah,08ch,0dfh,09bh,09ah,0dfh,08ah,091h,0dfh,09dh,09ah,093h,093h,090h,0dfh,08bh	; 2450
	defb 090h,091h,090h,0dfh,09bh,090h,08dh,09eh,09bh,090h,0dfh,086h,0dfh,08bh,096h,09ah	; 2460
	defb 091h,09ah,0dfh,09ah,093h,0dfh,08fh,090h,09bh,09ah,08dh,0dfh,09bh,09ah,0dfh,09eh	; 2470
	defb 093h,096h,092h,09ah,091h,08bh,09eh,08dh,0dfh,09eh,0dfh,093h,09eh,08ch,0dfh,08fh	; 2480
	defb 096h,09ah,09bh,08dh,09eh,08ch,0d1h,0f5h	; 2490
; mensaje 99: Incapaz de seguir soportando el tremendo peso de la losa, Taurus se ve obligado a soltarla.
	defb 0b6h,091h,09ch,09eh,08fh,09eh,085h,0dfh,09bh,09ah,0dfh,08ch,09ah,098h,08ah,096h	; 2498
	defb 08dh,0dfh,08ch,090h,08fh,090h,08dh,08bh,09eh,091h,09bh,090h,0dfh,09ah,093h,0dfh	; 24a8
	defb 08bh,08dh,09ah,092h,09ah,091h,09bh,090h,0dfh,08fh,09ah,08ch,090h,0dfh,09bh,09ah	; 24b8
	defb 0dfh,093h,09eh,0dfh,093h,090h,08ch,09eh,0d3h,0dfh,0abh,09eh,08ah,08dh,08ah,08ch	; 24c8
	defb 0dfh,08ch,09ah,0dfh,089h,09ah,0dfh,090h,09dh,093h,096h,098h,09eh,09bh,090h,0dfh	; 24d8
	defb 09eh,0dfh,08ch,090h,093h,08bh,09eh,08dh,093h,09eh,0d1h,0f5h	; 24e8
; mensaje 100: ¿Y qué crees que estoy haciendo, pedazo de ciego?"
	defb 0edh,0a6h,0dfh,08eh,08ah,0e9h,0dfh,09ch,08dh,09ah,09ah,08ch,0dfh,08eh,08ah,09ah	; 24f4
	defb 0dfh,09ah,08ch,08bh,090h,086h,0dfh,097h,09eh,09ch,096h,09ah,091h,09bh,090h,0d3h	; 2504
	defb 0dfh,08fh,09ah,09bh,09eh,085h,090h,0dfh,09bh,09ah,0dfh,09ch,096h,09ah,098h,090h	; 2514
	defb 0c0h,0ddh,0f5h	; 2524
; mensaje 101: Dentro encuentras un bello cartouche.
	defb 0bbh,09ah,091h,08bh,08dh,090h,0dfh,09ah,091h,09ch,08ah,09ah,091h,08bh,08dh,09eh	; 2527
	defb 08ch,0dfh,08ah,091h,0dfh,09dh,09ah,093h,093h,090h,0dfh,09ch,09eh,08dh,08bh,090h	; 2537
	defb 08ah,09ch,097h,09ah,0d1h,0f5h	; 2547
; mensaje 102: En el fondo algún ladrón se dejó, tiempo ha, una vieja pala.
	defb 0bah,091h,0dfh,09ah,093h,0dfh,099h,090h,091h,09bh,090h,0dfh,09eh,093h,098h,0e6h	; 254d
	defb 091h,0dfh,093h,09eh,09bh,08dh,0e7h,091h,0dfh,08ch,09ah,0dfh,09bh,09ah,095h,0e7h	; 255d
	defb 0d3h,0dfh,08bh,096h,09ah,092h,08fh,090h,0dfh,097h,09eh,0d3h,0dfh,08ah,091h,09eh	; 256d
	defb 0dfh,089h,096h,09ah,095h,09eh,0dfh,08fh,09eh,093h,09eh,0d1h,0f5h	; 257d
; mensaje 103: (C) 1989 Aventuras A.D.
	defb 0d7h,0bch,0d6h,0dfh,0ceh,0c6h,0c7h,0c6h,0dfh,0beh,089h,09ah,091h,08bh,08ah,08dh	; 258a
	defb 09eh,08ch,0dfh,0beh,0d1h,0bbh,0d1h,0f5h	; 259a
; mensaje 104: Son chats egipcios de oro de ley.
	defb 0ach,090h,091h,0dfh,09ch,097h,09eh,08bh,08ch,0dfh,09ah,098h,096h,08fh,09ch,096h	; 25a2
	defb 090h,08ch,0dfh,09bh,09ah,0dfh,090h,08dh,090h,0dfh,09bh,09ah,0dfh,093h,09ah,086h	; 25b2
	defb 0d1h,0f5h	; 25c2
; mensaje 105: Agitando febrilmente los quitinosos élitros, un bello escarabajo se escabulle del lugar.
	defb 0beh,098h,096h,08bh,09eh,091h,09bh,090h,0dfh,099h,09ah,09dh,08dh,096h,093h,092h	; 25c4
	defb 09ah,091h,08bh,09ah,0dfh,093h,090h,08ch,0dfh,08eh,08ah,096h,08bh,096h,091h,090h	; 25d4
	defb 08ch,090h,08ch,0dfh,0e9h,093h,096h,08bh,08dh,090h,08ch,0d3h,0dfh,08ah,091h,0dfh	; 25e4
	defb 09dh,09ah,093h,093h,090h,0dfh,09ah,08ch,09ch,09eh,08dh,09eh,09dh,09eh,095h,090h	; 25f4
	defb 0dfh,08ch,09ah,0dfh,09ah,08ch,09ch,09eh,09dh,08ah,093h,093h,09ah,0dfh,09bh,09ah	; 2604
	defb 093h,0dfh,093h,08ah,098h,09eh,08dh,0d1h,0f5h	; 2614
; mensaje 106: / Tropiezas, caes, rebotas, te golpeas, gimes y mueres.
	defb 0f2h,0abh,08dh,090h,08fh,096h,09ah,085h,09eh,08ch,0d3h,0dfh,09ch,09eh,09ah,08ch	; 261d
	defb 0d3h,0dfh,08dh,09ah,09dh,090h,08bh,09eh,08ch,0d3h,0dfh,08bh,09ah,0dfh,098h,090h	; 262d
	defb 093h,08fh,09ah,09eh,08ch,0d3h,0dfh,098h,096h,092h,09ah,08ch,0dfh,086h,0dfh,092h	; 263d
	defb 08ah,09ah,08dh,09ah,08ch,0d1h,0f5h	; 264d
; mensaje 107: / Al ver los inútiles esfuerzos, Fideo ríe misteriosamente.
	defb 0f2h,0beh,093h,0dfh,089h,09ah,08dh,0dfh,093h,090h,08ch,0dfh,096h,091h,0e6h,08bh	; 2654
	defb 096h,093h,09ah,08ch,0dfh,09ah,08ch,099h,08ah,09ah,08dh,085h,090h,08ch,0d3h,0dfh	; 2664
	defb 0b9h,096h,09bh,09ah,090h,0dfh,08dh,0e8h,09ah,0dfh,092h,096h,08ch,08bh,09ah,08dh	; 2674
	defb 096h,090h,08ch,09eh,092h,09ah,091h,08bh,09ah,0d1h,0f5h	; 2684
; mensaje 108: Es una petaca muy amplia. 
	defb 0bah,08ch,0dfh,08ah,091h,09eh,0dfh,08fh,09ah,08bh,09eh,09ch,09eh,0dfh,092h,08ah	; 268f
	defb 086h,0dfh,09eh,092h,08fh,093h,096h,09eh,0d1h,0dfh,0f5h	; 269f
; mensaje 109: Examinando _... / 
	defb 0bah,087h,09eh,092h,096h,091h,09eh,091h,09bh,090h,0dfh,0a0h,0d1h,0d1h,0d1h,0f2h	; 26aa
	defb 0f5h	; 26ba
; mensaje 110: Yo quiero 
	defb 0a6h,090h,0dfh,08eh,08ah,096h,09ah,08dh,090h,0dfh,0f5h	; 26bb
; mensaje 111: Dentro de _ tienes 
	defb 0bbh,09ah,091h,08bh,08dh,090h,0dfh,09bh,09ah,0dfh,0a0h,0dfh,08bh,096h,09ah,091h	; 26c6
	defb 09ah,08ch,0dfh,0f5h	; 26d6
; mensaje 112: Es muy arriesgado... no aceptaré menos de 1 deben".
	defb 0bah,08ch,0dfh,092h,08ah,086h,0dfh,09eh,08dh,08dh,096h,09ah,08ch,098h,09eh,09bh	; 26da
	defb 090h,0d1h,0d1h,0d1h,0dfh,091h,090h,0dfh,09eh,09ch,09ah,08fh,08bh,09eh,08dh,0e9h	; 26ea
	defb 0dfh,092h,09ah,091h,090h,08ch,0dfh,09bh,09ah,0dfh,0ceh,0dfh,09bh,09ah,09dh,09ah	; 26fa
	defb 091h,0ddh,0d1h,0f5h	; 270a
; mensaje 113: Muy agradecido", con una servil, pero falsa, venia.
	defb 0b2h,08ah,086h,0dfh,09eh,098h,08dh,09eh,09bh,09ah,09ch,096h,09bh,090h,0ddh,0d3h	; 270e
	defb 0dfh,09ch,090h,091h,0dfh,08ah,091h,09eh,0dfh,08ch,09ah,08dh,089h,096h,093h,0d3h	; 271e
	defb 0dfh,08fh,09ah,08dh,090h,0dfh,099h,09eh,093h,08ch,09eh,0d3h,0dfh,089h,09ah,091h	; 272e
	defb 096h,09eh,0d1h,0f5h	; 273e
; mensaje 114: El traficante os acompaña por un tortuoso camino, hasta llegar a las pirámides...
	defb 0bah,093h,0dfh,08bh,08dh,09eh,099h,096h,09ch,09eh,091h,08bh,09ah,0dfh,090h,08ch	; 2742
	defb 0dfh,09eh,09ch,090h,092h,08fh,09eh,0e5h,09eh,0dfh,08fh,090h,08dh,0dfh,08ah,091h	; 2752
	defb 0dfh,08bh,090h,08dh,08bh,08ah,090h,08ch,090h,0dfh,09ch,09eh,092h,096h,091h,090h	; 2762
	defb 0d3h,0dfh,097h,09eh,08ch,08bh,09eh,0dfh,093h,093h,09ah,098h,09eh,08dh,0dfh,09eh	; 2772
	defb 0dfh,093h,09eh,08ch,0dfh,08fh,096h,08dh,0eah,092h,096h,09bh,09ah,08ch,0d1h,0d1h	; 2782
	defb 0d1h,0f5h	; 2792
; mensaje 115: Dzolo de adzyudaré pod dzsedzsendza y zueve xatzs", salpicándote la cara de sanguinolentas babosidades.
	defb 0bbh,085h,090h,093h,090h,0dfh,09bh,09ah,0dfh,09eh,09bh,085h,086h,08ah,09bh,09eh	; 2794
	defb 08dh,0e9h,0dfh,08fh,090h,09bh,0dfh,09bh,085h,08ch,09ah,09bh,085h,08ch,09ah,091h	; 27a4
	defb 09bh,085h,09eh,0dfh,086h,0dfh,085h,08ah,09ah,089h,09ah,0dfh,087h,09eh,08bh,085h	; 27b4
	defb 08ch,0ddh,0d3h,0dfh,08ch,09eh,093h,08fh,096h,09ch,0eah,091h,09bh,090h,08bh,09ah	; 27c4
	defb 0dfh,093h,09eh,0dfh,09ch,09eh,08dh,09eh,0dfh,09bh,09ah,0dfh,08ch,09eh,091h,098h	; 27d4
	defb 08ah,096h,091h,090h,093h,09ah,091h,08bh,09eh,08ch,0dfh,09dh,09eh,09dh,090h,08ch	; 27e4
	defb 096h,09bh,09eh,09bh,09ah,08ch,0d1h,0f5h	; 27f4
; mensaje 116: Nunca abandzionedzs ladz griadzs de nuedzsta edzrirpe". Tras ésta diáfana baboclave, aprovechas para enjugarte disimuladamente las goteantes
; babas que resbalan por tu rostro.
	defb 0b1h,08ah,091h,09ch,09eh,0dfh,09eh,09dh,09eh,091h,09bh,085h,096h,090h,091h,09ah	; 27fc
	defb 09bh,085h,08ch,0dfh,093h,09eh,09bh,085h,0dfh,098h,08dh,096h,09eh,09bh,085h,08ch	; 280c
	defb 0dfh,09bh,09ah,0dfh,091h,08ah,09ah,09bh,085h,08ch,08bh,09eh,0dfh,09ah,09bh,085h	; 281c
	defb 08dh,096h,08dh,08fh,09ah,0ddh,0d1h,0dfh,0abh,08dh,09eh,08ch,0dfh,0e9h,08ch,08bh	; 282c
	defb 09eh,0dfh,09bh,096h,0eah,099h,09eh,091h,09eh,0dfh,09dh,09eh,09dh,090h,09ch,093h	; 283c
	defb 09eh,089h,09ah,0d3h,0dfh,09eh,08fh,08dh,090h,089h,09ah,09ch,097h,09eh,08ch,0dfh	; 284c
	defb 08fh,09eh,08dh,09eh,0dfh,09ah,091h,095h,08ah,098h,09eh,08dh,08bh,09ah,0dfh,09bh	; 285c
	defb 096h,08ch,096h,092h,08ah,093h,09eh,09bh,09eh,092h,09ah,091h,08bh,09ah,0dfh,093h	; 286c
	defb 09eh,08ch,0dfh,098h,090h,08bh,09ah,09eh,091h,08bh,09ah,08ch,0dfh,09dh,09eh,09dh	; 287c
	defb 09eh,08ch,0dfh,08eh,08ah,09ah,0dfh,08dh,09ah,08ch,09dh,09eh,093h,09eh,091h,0dfh	; 288c
	defb 08fh,090h,08dh,0dfh,08bh,08ah,0dfh,08dh,090h,08ch,08bh,08dh,090h,0d1h,0f5h	; 289c
; mensaje 117: para gastarte.
	defb 0dfh,08fh,09eh,08dh,09eh,0dfh,098h,09eh,08ch,08bh,09eh,08dh,08bh,09ah,0d1h,0f5h	; 28ab
; mensaje 118: "Esto se despendola" grita alarmado Taurus al ver que el monumento empieza a resquebrajarse. "Dejadme solo" exclama intentando contener la
; avalancha. Momentos después sus fuerzas comienzan a flaquear...
	defb 0ddh,0bah,08ch,08bh,090h,0dfh,08ch,09ah,0dfh,09bh,09ah,08ch,08fh,09ah,091h,09bh	; 28bb
	defb 090h,093h,09eh,0ddh,0dfh,098h,08dh,096h,08bh,09eh,0dfh,09eh,093h,09eh,08dh,092h	; 28cb
	defb 09eh,09bh,090h,0dfh,0abh,09eh,08ah,08dh,08ah,08ch,0dfh,09eh,093h,0dfh,089h,09ah	; 28db
	defb 08dh,0dfh,08eh,08ah,09ah,0dfh,09ah,093h,0dfh,092h,090h,091h,08ah,092h,09ah,091h	; 28eb
	defb 08bh,090h,0dfh,09ah,092h,08fh,096h,09ah,085h,09eh,0dfh,09eh,0dfh,08dh,09ah,08ch	; 28fb
	defb 08eh,08ah,09ah,09dh,08dh,09eh,095h,09eh,08dh,08ch,09ah,0d1h,0dfh,0ddh,0bbh,09ah	; 290b
	defb 095h,09eh,09bh,092h,09ah,0dfh,08ch,090h,093h,090h,0ddh,0dfh,09ah,087h,09ch,093h	; 291b
	defb 09eh,092h,09eh,0dfh,096h,091h,08bh,09ah,091h,08bh,09eh,091h,09bh,090h,0dfh,09ch	; 292b
	defb 090h,091h,08bh,09ah,091h,09ah,08dh,0dfh,093h,09eh,0dfh,09eh,089h,09eh,093h,09eh	; 293b
	defb 091h,09ch,097h,09eh,0d1h,0dfh,0b2h,090h,092h,09ah,091h,08bh,090h,08ch,0dfh,09bh	; 294b
	defb 09ah,08ch,08fh,08ah,0e9h,08ch,0dfh,08ch,08ah,08ch,0dfh,099h,08ah,09ah,08dh,085h	; 295b
	defb 09eh,08ch,0dfh,09ch,090h,092h,096h,09ah,091h,085h,09eh,091h,0dfh,09eh,0dfh,099h	; 296b
	defb 093h,09eh,08eh,08ah,09ah,09eh,08dh,0d1h,0d1h,0d1h,0f5h	; 297b
; mensaje 119: No sé de dónde.
	defb 0b1h,090h,0dfh,08ch,0e9h,0dfh,09bh,09ah,0dfh,09bh,0e7h,091h,09bh,09ah,0d1h,0f5h	; 2986
; mensaje 120: Fideo, poseído de quién sabe qué arcano saber, empieza a jugar con la falsa barba. Se oye un chasquido indicador de cierres que se abren...
	defb 0b9h,096h,09bh,09ah,090h,0d3h,0dfh,08fh,090h,08ch,09ah,0e8h,09bh,090h,0dfh,09bh	; 2996
	defb 09ah,0dfh,08eh,08ah,096h,0e9h,091h,0dfh,08ch,09eh,09dh,09ah,0dfh,08eh,08ah,0e9h	; 29a6
	defb 0dfh,09eh,08dh,09ch,09eh,091h,090h,0dfh,08ch,09eh,09dh,09ah,08dh,0d3h,0dfh,09ah	; 29b6
	defb 092h,08fh,096h,09ah,085h,09eh,0dfh,09eh,0dfh,095h,08ah,098h,09eh,08dh,0dfh,09ch	; 29c6
	defb 090h,091h,0dfh,093h,09eh,0dfh,099h,09eh,093h,08ch,09eh,0dfh,09dh,09eh,08dh,09dh	; 29d6
	defb 09eh,0d1h,0dfh,0ach,09ah,0dfh,090h,086h,09ah,0dfh,08ah,091h,0dfh,09ch,097h,09eh	; 29e6
	defb 08ch,08eh,08ah,096h,09bh,090h,0dfh,096h,091h,09bh,096h,09ch,09eh,09bh,090h,08dh	; 29f6
	defb 0dfh,09bh,09ah,0dfh,09ch,096h,09ah,08dh,08dh,09ah,08ch,0dfh,08eh,08ah,09ah,0dfh	; 2a06
	defb 08ch,09ah,0dfh,09eh,09dh,08dh,09ah,091h,0d1h,0d1h,0d1h,0f5h	; 2a16
; mensaje 121: / Profundas grietas avanzan por entre los ya no tan sólidos bloques...
	defb 0f2h,0afh,08dh,090h,099h,08ah,091h,09bh,09eh,08ch,0dfh,098h,08dh,096h,09ah,08bh	; 2a22
	defb 09eh,08ch,0dfh,09eh,089h,09eh,091h,085h,09eh,091h,0dfh,08fh,090h,08dh,0dfh,09ah	; 2a32
	defb 091h,08bh,08dh,09ah,0dfh,093h,090h,08ch,0dfh,086h,09eh,0dfh,091h,090h,0dfh,08bh	; 2a42
	defb 09eh,091h,0dfh,08ch,0e7h,093h,096h,09bh,090h,08ch,0dfh,09dh,093h,090h,08eh,08ah	; 2a52
	defb 09ah,08ch,0d1h,0d1h,0d1h,0f5h	; 2a62
; mensaje 122: Taurus abandona su pose de forzudo y sale corriendo. Toneladas de roca os sepultan. Haréis companía eternamente al faraón Keops en esta
; también vuestra tumba.
	defb 0abh,09eh,08ah,08dh,08ah,08ch,0dfh,09eh,09dh,09eh,091h,09bh,090h,091h,09eh,0dfh	; 2a68
	defb 08ch,08ah,0dfh,08fh,090h,08ch,09ah,0dfh,09bh,09ah,0dfh,099h,090h,08dh,085h,08ah	; 2a78
	defb 09bh,090h,0dfh,086h,0dfh,08ch,09eh,093h,09ah,0dfh,09ch,090h,08dh,08dh,096h,09ah	; 2a88
	defb 091h,09bh,090h,0d1h,0dfh,0abh,090h,091h,09ah,093h,09eh,09bh,09eh,08ch,0dfh,09bh	; 2a98
	defb 09ah,0dfh,08dh,090h,09ch,09eh,0dfh,090h,08ch,0dfh,08ch,09ah,08fh,08ah,093h,08bh	; 2aa8
	defb 09eh,091h,0d1h,0dfh,0b7h,09eh,08dh,0e9h,096h,08ch,0dfh,09ch,090h,092h,08fh,09eh	; 2ab8
	defb 091h,0e8h,09eh,0dfh,09ah,08bh,09ah,08dh,091h,09eh,092h,09ah,091h,08bh,09ah,0dfh	; 2ac8
	defb 09eh,093h,0dfh,099h,09eh,08dh,09eh,0e7h,091h,0dfh,0b4h,09ah,090h,08fh,08ch,0dfh	; 2ad8
	defb 09ah,091h,0dfh,09ah,08ch,08bh,09eh,0dfh,08bh,09eh,092h,09dh,096h,0e9h,091h,0dfh	; 2ae8
	defb 089h,08ah,09ah,08ch,08bh,08dh,09eh,0dfh,08bh,08ah,092h,09dh,09eh,0d1h,0f5h	; 2af8
; mensaje 123: Buscas la entrada, pero el monumento es tan vasto que no la encuentras.
	defb 0bdh,08ah,08ch,09ch,09eh,08ch,0dfh,093h,09eh,0dfh,09ah,091h,08bh,08dh,09eh,09bh	; 2b07
	defb 09eh,0d3h,0dfh,08fh,09ah,08dh,090h,0dfh,09ah,093h,0dfh,092h,090h,091h,08ah,092h	; 2b17
	defb 09ah,091h,08bh,090h,0dfh,09ah,08ch,0dfh,08bh,09eh,091h,0dfh,089h,09eh,08ch,08bh	; 2b27
	defb 090h,0dfh,08eh,08ah,09ah,0dfh,091h,090h,0dfh,093h,09eh,0dfh,09ah,091h,09ch,08ah	; 2b37
	defb 09ah,091h,08bh,08dh,09eh,08ch,0d1h,0f5h	; 2b47
; mensaje 124: Los tuaregs están contentos. Poco a poco se eleva un desafinado canto y algunos inician una espasmódica danza. La verdad es que lo hacen
; fatal.
	defb 0b3h,090h,08ch,0dfh,08bh,08ah,09eh,08dh,09ah,098h,08ch,0dfh,09ah,08ch,08bh,0eah	; 2b4f
	defb 091h,0dfh,09ch,090h,091h,08bh,09ah,091h,08bh,090h,08ch,0d1h,0dfh,0afh,090h,09ch	; 2b5f
	defb 090h,0dfh,09eh,0dfh,08fh,090h,09ch,090h,0dfh,08ch,09ah,0dfh,09ah,093h,09ah,089h	; 2b6f
	defb 09eh,0dfh,08ah,091h,0dfh,09bh,09ah,08ch,09eh,099h,096h,091h,09eh,09bh,090h,0dfh	; 2b7f
	defb 09ch,09eh,091h,08bh,090h,0dfh,086h,0dfh,09eh,093h,098h,08ah,091h,090h,08ch,0dfh	; 2b8f
	defb 096h,091h,096h,09ch,096h,09eh,091h,0dfh,08ah,091h,09eh,0dfh,09ah,08ch,08fh,09eh	; 2b9f
	defb 08ch,092h,0e7h,09bh,096h,09ch,09eh,0dfh,09bh,09eh,091h,085h,09eh,0d1h,0dfh,0b3h	; 2baf
	defb 09eh,0dfh,089h,09ah,08dh,09bh,09eh,09bh,0dfh,09ah,08ch,0dfh,08eh,08ah,09ah,0dfh	; 2bbf
	defb 093h,090h,0dfh,097h,09eh,09ch,09ah,091h,0dfh,099h,09eh,08bh,09eh,093h,0d1h,0f5h	; 2bcf
; mensaje 125: Fideo, emocionado al ver que alguien lo hace peor que él, tañe disarmónicamente su lira. Los tuaregs se alegran muchísimo al escuchar una
; música peor que la suya...
	defb 0b9h,096h,09bh,09ah,090h,0d3h,0dfh,09ah,092h,090h,09ch,096h,090h,091h,09eh,09bh	; 2bdf
	defb 090h,0dfh,09eh,093h,0dfh,089h,09ah,08dh,0dfh,08eh,08ah,09ah,0dfh,09eh,093h,098h	; 2bef
	defb 08ah,096h,09ah,091h,0dfh,093h,090h,0dfh,097h,09eh,09ch,09ah,0dfh,08fh,09ah,090h	; 2bff
	defb 08dh,0dfh,08eh,08ah,09ah,0dfh,0e9h,093h,0d3h,0dfh,08bh,09eh,0e5h,09ah,0dfh,09bh	; 2c0f
	defb 096h,08ch,09eh,08dh,092h,0e7h,091h,096h,09ch,09eh,092h,09ah,091h,08bh,09ah,0dfh	; 2c1f
	defb 08ch,08ah,0dfh,093h,096h,08dh,09eh,0d1h,0dfh,0b3h,090h,08ch,0dfh,08bh,08ah,09eh	; 2c2f
	defb 08dh,09ah,098h,08ch,0dfh,08ch,09ah,0dfh,09eh,093h,09ah,098h,08dh,09eh,091h,0dfh	; 2c3f
	defb 092h,08ah,09ch,097h,0e8h,08ch,096h,092h,090h,0dfh,09eh,093h,0dfh,09ah,08ch,09ch	; 2c4f
	defb 08ah,09ch,097h,09eh,08dh,0dfh,08ah,091h,09eh,0dfh,092h,0e6h,08ch,096h,09ch,09eh	; 2c5f
	defb 0dfh,08fh,09ah,090h,08dh,0dfh,08eh,08ah,09ah,0dfh,093h,09eh,0dfh,08ch,08ah,086h	; 2c6f
	defb 09eh,0d1h,0d1h,0d1h,0f5h	; 2c7f
; mensaje 126: chats, y tú no tienes ni uno".
	defb 0dfh,09ch,097h,09eh,08bh,08ch,0d3h,0dfh,086h,0dfh,08bh,0e6h,0dfh,091h,090h,0dfh	; 2c84
	defb 08bh,096h,09ah,091h,09ah,08ch,0dfh,091h,096h,0dfh,08ah,091h,090h,0ddh,0d1h,0f5h	; 2c94
; mensaje 127: Empiezas a sentir los efectos de la pérdida de líquido vital, los párpados te pesan... suavemente los entornas... estás cansado y tienes
; ganas de dormir... dormir... dormir
	defb 0bah,092h,08fh,096h,09ah,085h,09eh,08ch,0dfh,09eh,0dfh,08ch,09ah,091h,08bh,096h	; 2ca4
	defb 08dh,0dfh,093h,090h,08ch,0dfh,09ah,099h,09ah,09ch,08bh,090h,08ch,0dfh,09bh,09ah	; 2cb4
	defb 0dfh,093h,09eh,0dfh,08fh,0e9h,08dh,09bh,096h,09bh,09eh,0dfh,09bh,09ah,0dfh,093h	; 2cc4
	defb 0e8h,08eh,08ah,096h,09bh,090h,0dfh,089h,096h,08bh,09eh,093h,0d3h,0dfh,093h,090h	; 2cd4
	defb 08ch,0dfh,08fh,0eah,08dh,08fh,09eh,09bh,090h,08ch,0dfh,08bh,09ah,0dfh,08fh,09ah	; 2ce4
	defb 08ch,09eh,091h,0d1h,0d1h,0d1h,0dfh,08ch,08ah,09eh,089h,09ah,092h,09ah,091h,08bh	; 2cf4
	defb 09ah,0dfh,093h,090h,08ch,0dfh,09ah,091h,08bh,090h,08dh,091h,09eh,08ch,0d1h,0d1h	; 2d04
	defb 0d1h,0dfh,09ah,08ch,08bh,0eah,08ch,0dfh,09ch,09eh,091h,08ch,09eh,09bh,090h,0dfh	; 2d14
	defb 086h,0dfh,08bh,096h,09ah,091h,09ah,08ch,0dfh,098h,09eh,091h,09eh,08ch,0dfh,09bh	; 2d24
	defb 09ah,0dfh,09bh,090h,08dh,092h,096h,08dh,0d1h,0d1h,0d1h,0dfh,09bh,090h,08dh,092h	; 2d34
	defb 096h,08dh,0d1h,0d1h,0d1h,0dfh,09bh,090h,08dh,092h,096h,08dh,0f5h	; 2d44
; mensaje 128: seguir a un buitre trae mala suerte
	defb 08ch,09ah,098h,08ah,096h,08dh,0dfh,09eh,0dfh,08ah,091h,0dfh,09dh,08ah,096h,08bh	; 2d51
	defb 08dh,09ah,0dfh,08bh,08dh,09eh,09ah,0dfh,092h,09eh,093h,09eh,0dfh,08ch,08ah,09ah	; 2d61
	defb 08dh,08bh,09ah,0f5h	; 2d71
; mensaje 129: la cola de un escorpión indica la ruta
	defb 093h,09eh,0dfh,09ch,090h,093h,09eh,0dfh,09bh,09ah,0dfh,08ah,091h,0dfh,09ah,08ch	; 2d75
	defb 09ch,090h,08dh,08fh,096h,0e7h,091h,0dfh,096h,091h,09bh,096h,09ch,09eh,0dfh,093h	; 2d85
	defb 09eh,0dfh,08dh,08ah,08bh,09eh,0f5h	; 2d95
; mensaje 130: los pajarillos son muy buenos navegantes
	defb 093h,090h,08ch,0dfh,08fh,09eh,095h,09eh,08dh,096h,093h,093h,090h,08ch,0dfh,08ch	; 2d9c
	defb 090h,091h,0dfh,092h,08ah,086h,0dfh,09dh,08ah,09ah,091h,090h,08ch,0dfh,091h,09eh	; 2dac
	defb 089h,09ah,098h,09eh,091h,08bh,09ah,08ch,0f5h	; 2dbc
; mensaje 131: atraviesa el desierto y no pierdas la compañía
	defb 09eh,08bh,08dh,09eh,089h,096h,09ah,08ch,09eh,0dfh,09ah,093h,0dfh,09bh,09ah,08ch	; 2dc5
	defb 096h,09ah,08dh,08bh,090h,0dfh,086h,0dfh,091h,090h,0dfh,08fh,096h,09ah,08dh,09bh	; 2dd5
	defb 09eh,08ch,0dfh,093h,09eh,0dfh,09ch,090h,092h,08fh,09eh,0e5h,0e8h,09eh,0f5h	; 2de5
; mensaje 132: Entre nieblas, ves a tu amada Claudia retorcerse bajo los palpos de un alucinante ser que devora su juventud
	defb 0bah,091h,08bh,08dh,09ah,0dfh,091h,096h,09ah,09dh,093h,09eh,08ch,0d3h,0dfh,089h	; 2df4
	defb 09ah,08ch,0dfh,09eh,0dfh,08bh,08ah,0dfh,09eh,092h,09eh,09bh,09eh,0dfh,0bch,093h	; 2e04
	defb 09eh,08ah,09bh,096h,09eh,0dfh,08dh,09ah,08bh,090h,08dh,09ch,09ah,08dh,08ch,09ah	; 2e14
	defb 0dfh,09dh,09eh,095h,090h,0dfh,093h,090h,08ch,0dfh,08fh,09eh,093h,08fh,090h,08ch	; 2e24
	defb 0dfh,09bh,09ah,0dfh,08ah,091h,0dfh,09eh,093h,08ah,09ch,096h,091h,09eh,091h,08bh	; 2e34
	defb 09ah,0dfh,08ch,09ah,08dh,0dfh,08eh,08ah,09ah,0dfh,09bh,09ah,089h,090h,08dh,09eh	; 2e44
	defb 0dfh,08ch,08ah,0dfh,095h,08ah,089h,09ah,091h,08bh,08ah,09bh,0f5h	; 2e54
; mensaje 133: ... 
	defb 0d1h,0d1h,0d1h,0dfh,0f5h	; 2e61
; mensaje 134: La terrible escena ha terminado. Estás temblando y cubierto por un sudor pegajoso y frío. Pero recuerdas vagamente que Claudia, tu amada,
; está sufriendo en algún lugar del Valle de los Reyes.
	defb 0b3h,09eh,0dfh,08bh,09ah,08dh,08dh,096h,09dh,093h,09ah,0dfh,09ah,08ch,09ch,09ah	; 2e66
	defb 091h,09eh,0dfh,097h,09eh,0dfh,08bh,09ah,08dh,092h,096h,091h,09eh,09bh,090h,0d1h	; 2e76
	defb 0dfh,0bah,08ch,08bh,0eah,08ch,0dfh,08bh,09ah,092h,09dh,093h,09eh,091h,09bh,090h	; 2e86
	defb 0dfh,086h,0dfh,09ch,08ah,09dh,096h,09ah,08dh,08bh,090h,0dfh,08fh,090h,08dh,0dfh	; 2e96
	defb 08ah,091h,0dfh,08ch,08ah,09bh,090h,08dh,0dfh,08fh,09ah,098h,09eh,095h,090h,08ch	; 2ea6
	defb 090h,0dfh,086h,0dfh,099h,08dh,0e8h,090h,0d1h,0dfh,0afh,09ah,08dh,090h,0dfh,08dh	; 2eb6
	defb 09ah,09ch,08ah,09ah,08dh,09bh,09eh,08ch,0dfh,089h,09eh,098h,09eh,092h,09ah,091h	; 2ec6
	defb 08bh,09ah,0dfh,08eh,08ah,09ah,0dfh,0bch,093h,09eh,08ah,09bh,096h,09eh,0d3h,0dfh	; 2ed6
	defb 08bh,08ah,0dfh,09eh,092h,09eh,09bh,09eh,0d3h,0dfh,09ah,08ch,08bh,0eah,0dfh,08ch	; 2ee6
	defb 08ah,099h,08dh,096h,09ah,091h,09bh,090h,0dfh,09ah,091h,0dfh,09eh,093h,098h,0e6h	; 2ef6
	defb 091h,0dfh,093h,08ah,098h,09eh,08dh,0dfh,09bh,09ah,093h,0dfh,0a9h,09eh,093h,093h	; 2f06
	defb 09ah,0dfh,09bh,09ah,0dfh,093h,090h,08ch,0dfh,0adh,09ah,086h,09ah,08ch,0d1h,0f5h	; 2f16
; mensaje 135: El forzudo barquero te dice: "
	defb 0bah,093h,0dfh,099h,090h,08dh,085h,08ah,09bh,090h,0dfh,09dh,09eh,08dh,08eh,08ah	; 2f26
	defb 09ah,08dh,090h,0dfh,08bh,09ah,0dfh,09bh,096h,09ch,09ah,0c5h,0dfh,0ddh,0f5h	; 2f36
; mensaje 136: Navegar cuesta 16 chats, amigo".
	defb 0b1h,09eh,089h,09ah,098h,09eh,08dh,0dfh,09ch,08ah,09ah,08ch,08bh,09eh,0dfh,0ceh	; 2f45
	defb 0c9h,0dfh,09ch,097h,09eh,08bh,08ch,0d3h,0dfh,09eh,092h,096h,098h,090h,0ddh,0d1h	; 2f55
	defb 0f5h	; 2f65
; mensaje 137: La barca surca el Nilo...
	defb 0b3h,09eh,0dfh,09dh,09eh,08dh,09ch,09eh,0dfh,08ch,08ah,08dh,09ch,09eh,0dfh,09ah	; 2f66
	defb 093h,0dfh,0b1h,096h,093h,090h,0d1h,0d1h,0d1h,0f5h	; 2f76
; mensaje 138: Aquel que cartouchée hatshepsudamente entrará en el templo de la Reina".
	defb 0beh,08eh,08ah,09ah,093h,0dfh,08eh,08ah,09ah,0dfh,09ch,09eh,08dh,08bh,090h,08ah	; 2f80
	defb 09ch,097h,0e9h,09ah,0dfh,097h,09eh,08bh,08ch,097h,09ah,08fh,08ch,08ah,09bh,09eh	; 2f90
	defb 092h,09ah,091h,08bh,09ah,0dfh,09ah,091h,08bh,08dh,09eh,08dh,0eah,0dfh,09ah,091h	; 2fa0
	defb 0dfh,09ah,093h,0dfh,08bh,09ah,092h,08fh,093h,090h,0dfh,09bh,09ah,0dfh,093h,09eh	; 2fb0
	defb 0dfh,0adh,09ah,096h,091h,09eh,0ddh,0d1h,0f5h	; 2fc0
; mensaje 139: Al intentar entrar en la tumba de Tut, el desgarbado Fideo se da un fuerte coscorrón.
	defb 0beh,093h,0dfh,096h,091h,08bh,09ah,091h,08bh,09eh,08dh,0dfh,09ah,091h,08bh,08dh	; 2fc9
	defb 09eh,08dh,0dfh,09ah,091h,0dfh,093h,09eh,0dfh,08bh,08ah,092h,09dh,09eh,0dfh,09bh	; 2fd9
	defb 09ah,0dfh,0abh,08ah,08bh,0d3h,0dfh,09ah,093h,0dfh,09bh,09ah,08ch,098h,09eh,08dh	; 2fe9
	defb 09dh,09eh,09bh,090h,0dfh,0b9h,096h,09bh,09ah,090h,0dfh,08ch,09ah,0dfh,09bh,09eh	; 2ff9
	defb 0dfh,08ah,091h,0dfh,099h,08ah,09ah,08dh,08bh,09ah,0dfh,09ch,090h,08ch,09ch,090h	; 3009
	defb 08dh,08dh,0e7h,091h,0d1h,0f5h	; 3019
; mensaje 140: Cavas en la ardiente arena al pie de la Esfinge y encuentras _.
	defb 0bch,09eh,089h,09eh,08ch,0dfh,09ah,091h,0dfh,093h,09eh,0dfh,09eh,08dh,09bh,096h	; 301f
	defb 09ah,091h,08bh,09ah,0dfh,09eh,08dh,09ah,091h,09eh,0dfh,09eh,093h,0dfh,08fh,096h	; 302f
	defb 09ah,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,0bah,08ch,099h,096h,091h,098h,09ah,0dfh	; 303f
	defb 086h,0dfh,09ah,091h,09ch,08ah,09ah,091h,08bh,08dh,09eh,08ch,0dfh,0a0h,0d1h,0f5h	; 304f
; mensaje 141: ¿Pero qué passa tio? ¿A qué viene ésta súbita inspección?"
	defb 0edh,0afh,09ah,08dh,090h,0dfh,08eh,08ah,0e9h,0dfh,08fh,09eh,08ch,08ch,09eh,0dfh	; 305f
	defb 08bh,096h,090h,0c0h,0dfh,0edh,0beh,0dfh,08eh,08ah,0e9h,0dfh,089h,096h,09ah,091h	; 306f
	defb 09ah,0dfh,0e9h,08ch,08bh,09eh,0dfh,08ch,0e6h,09dh,096h,08bh,09eh,0dfh,096h,091h	; 307f
	defb 08ch,08fh,09ah,09ch,09ch,096h,0e7h,091h,0c0h,0ddh,0f5h	; 308f
; mensaje 142: La ardiente arena lastima dolorosamente tus curtidas manos. Insistes tozudamente, pero a muy poca profundidad ves que es inútil continuar...
	defb 0b3h,09eh,0dfh,09eh,08dh,09bh,096h,09ah,091h,08bh,09ah,0dfh,09eh,08dh,09ah,091h	; 309a
	defb 09eh,0dfh,093h,09eh,08ch,08bh,096h,092h,09eh,0dfh,09bh,090h,093h,090h,08dh,090h	; 30aa
	defb 08ch,09eh,092h,09ah,091h,08bh,09ah,0dfh,08bh,08ah,08ch,0dfh,09ch,08ah,08dh,08bh	; 30ba
	defb 096h,09bh,09eh,08ch,0dfh,092h,09eh,091h,090h,08ch,0d1h,0dfh,0b6h,091h,08ch,096h	; 30ca
	defb 08ch,08bh,09ah,08ch,0dfh,08bh,090h,085h,08ah,09bh,09eh,092h,09ah,091h,08bh,09ah	; 30da
	defb 0d3h,0dfh,08fh,09ah,08dh,090h,0dfh,09eh,0dfh,092h,08ah,086h,0dfh,08fh,090h,09ch	; 30ea
	defb 09eh,0dfh,08fh,08dh,090h,099h,08ah,091h,09bh,096h,09bh,09eh,09bh,0dfh,089h,09ah	; 30fa
	defb 08ch,0dfh,08eh,08ah,09ah,0dfh,09ah,08ch,0dfh,096h,091h,0e6h,08bh,096h,093h,0dfh	; 310a
	defb 09ch,090h,091h,08bh,096h,091h,08ah,09eh,08dh,0d1h,0d1h,0d1h,0f5h	; 311a
; mensaje 143: Haces miles de agujeritos más, dejas el desierto como un queso de Gruyere, y tus manos como dos sarmientos, encuentras todo tipo de
; porquerías, pero nada que te sea útil.
	defb 0b7h,09eh,09ch,09ah,08ch,0dfh,092h,096h,093h,09ah,08ch,0dfh,09bh,09ah,0dfh,09eh	; 3127
	defb 098h,08ah,095h,09ah,08dh,096h,08bh,090h,08ch,0dfh,092h,0eah,08ch,0d3h,0dfh,09bh	; 3137
	defb 09ah,095h,09eh,08ch,0dfh,09ah,093h,0dfh,09bh,09ah,08ch,096h,09ah,08dh,08bh,090h	; 3147
	defb 0dfh,09ch,090h,092h,090h,0dfh,08ah,091h,0dfh,08eh,08ah,09ah,08ch,090h,0dfh,09bh	; 3157
	defb 09ah,0dfh,0b8h,08dh,08ah,086h,09ah,08dh,09ah,0d3h,0dfh,086h,0dfh,08bh,08ah,08ch	; 3167
	defb 0dfh,092h,09eh,091h,090h,08ch,0dfh,09ch,090h,092h,090h,0dfh,09bh,090h,08ch,0dfh	; 3177
	defb 08ch,09eh,08dh,092h,096h,09ah,091h,08bh,090h,08ch,0d3h,0dfh,09ah,091h,09ch,08ah	; 3187
	defb 09ah,091h,08bh,08dh,09eh,08ch,0dfh,08bh,090h,09bh,090h,0dfh,08bh,096h,08fh,090h	; 3197
	defb 0dfh,09bh,09ah,0dfh,08fh,090h,08dh,08eh,08ah,09ah,08dh,0e8h,09eh,08ch,0d3h,0dfh	; 31a7
	defb 08fh,09ah,08dh,090h,0dfh,091h,09eh,09bh,09eh,0dfh,08eh,08ah,09ah,0dfh,08bh,09ah	; 31b7
	defb 0dfh,08ch,09ah,09eh,0dfh,0e6h,08bh,096h,093h,0d1h,0f5h	; 31c7
; mensaje 144: ¡Jabato, socorro, desde niño le temo a la oscuridad!"
	defb 0eeh,0b5h,09eh,09dh,09eh,08bh,090h,0d3h,0dfh,08ch,090h,09ch,090h,08dh,08dh,090h	; 31d2
	defb 0d3h,0dfh,09bh,09ah,08ch,09bh,09ah,0dfh,091h,096h,0e5h,090h,0dfh,093h,09ah,0dfh	; 31e2
	defb 08bh,09ah,092h,090h,0dfh,09eh,0dfh,093h,09eh,0dfh,090h,08ch,09ch,08ah,08dh,096h	; 31f2
	defb 09bh,09eh,09bh,0deh,0ddh,0f5h	; 3202
; mensaje 145: Calla cobardica, compórtate que me tienes hasta los coquitos".
	defb 0bch,09eh,093h,093h,09eh,0dfh,09ch,090h,09dh,09eh,08dh,09bh,096h,09ch,09eh,0d3h	; 3208
	defb 0dfh,09ch,090h,092h,08fh,0e7h,08dh,08bh,09eh,08bh,09ah,0dfh,08eh,08ah,09ah,0dfh	; 3218
	defb 092h,09ah,0dfh,08bh,096h,09ah,091h,09ah,08ch,0dfh,097h,09eh,08ch,08bh,09eh,0dfh	; 3228
	defb 093h,090h,08ch,0dfh,09ch,090h,08eh,08ah,096h,08bh,090h,08ch,0ddh,0d1h,0f5h	; 3238
; mensaje 146: No hay ninguna salida
	defb 0b1h,090h,0dfh,097h,09eh,086h,0dfh,091h,096h,091h,098h,08ah,091h,09eh,0dfh,08ch	; 3247
	defb 09eh,093h,096h,09bh,09eh,0f5h	; 3257
; mensaje 147: Norte
	defb 0b1h,090h,08dh,08bh,09ah,0f5h	; 325d
; mensaje 148: Sur
	defb 0ach,08ah,08dh,0f5h	; 3263
; mensaje 149: Este
	defb 0bah,08ch,08bh,09ah,0f5h	; 3267
; mensaje 150: Oeste
	defb 0b0h,09ah,08ch,08bh,09ah,0f5h	; 326c
; mensaje 151: Subir
	defb 0ach,08ah,09dh,096h,08dh,0f5h	; 3272
; mensaje 152: Bajar
	defb 0bdh,09eh,095h,09eh,08dh,0f5h	; 3278
; mensaje 153: Entrar
	defb 0bah,091h,08bh,08dh,09eh,08dh,0f5h	; 327e
; mensaje 154: Salir
	defb 0ach,09eh,093h,096h,08dh,0f5h	; 3285
; mensaje 155: La cría ataca con sus garras la cabeza de Kepher, distrayendo su atención...
	defb 0b3h,09eh,0dfh,09ch,08dh,0e8h,09eh,0dfh,09eh,08bh,09eh,09ch,09eh,0dfh,09ch,090h	; 328b
	defb 091h,0dfh,08ch,08ah,08ch,0dfh,098h,09eh,08dh,08dh,09eh,08ch,0dfh,093h,09eh,0dfh	; 329b
	defb 09ch,09eh,09dh,09ah,085h,09eh,0dfh,09bh,09ah,0dfh,0b4h,09ah,08fh,097h,09ah,08dh	; 32ab
	defb 0d3h,0dfh,09bh,096h,08ch,08bh,08dh,09eh,086h,09ah,091h,09bh,090h,0dfh,08ch,08ah	; 32bb
	defb 0dfh,09eh,08bh,09ah,091h,09ch,096h,0e7h,091h,0d1h,0d1h,0d1h,0f5h	; 32cb
; mensaje 156: Kepher enlaza a Taurus entre sus garras, y pese a la sobrehumana resistencia de tu amigo, aprieta hasta hacerlo reventar ante tus ojos...
	defb 0b4h,09ah,08fh,097h,09ah,08dh,0dfh,09ah,091h,093h,09eh,085h,09eh,0dfh,09eh,0dfh	; 32d8
	defb 0abh,09eh,08ah,08dh,08ah,08ch,0dfh,09ah,091h,08bh,08dh,09ah,0dfh,08ch,08ah,08ch	; 32e8
	defb 0dfh,098h,09eh,08dh,08dh,09eh,08ch,0d3h,0dfh,086h,0dfh,08fh,09ah,08ch,09ah,0dfh	; 32f8
	defb 09eh,0dfh,093h,09eh,0dfh,08ch,090h,09dh,08dh,09ah,097h,08ah,092h,09eh,091h,09eh	; 3308
	defb 0dfh,08dh,09ah,08ch,096h,08ch,08bh,09ah,091h,09ch,096h,09eh,0dfh,09bh,09ah,0dfh	; 3318
	defb 08bh,08ah,0dfh,09eh,092h,096h,098h,090h,0d3h,0dfh,09eh,08fh,08dh,096h,09ah,08bh	; 3328
	defb 09eh,0dfh,097h,09eh,08ch,08bh,09eh,0dfh,097h,09eh,09ch,09ah,08dh,093h,090h,0dfh	; 3338
	defb 08dh,09ah,089h,09ah,091h,08bh,09eh,08dh,0dfh,09eh,091h,08bh,09ah,0dfh,08bh,08ah	; 3348
	defb 08ch,0dfh,090h,095h,090h,08ch,0d1h,0d1h,0d1h,0f5h	; 3358
; mensaje 157: Taurus rompe las cadenas de Claudia y esta se aparta del monstruo. ¡Nada se interpone entre Kepher y tu!
	defb 0abh,09eh,08ah,08dh,08ah,08ch,0dfh,08dh,090h,092h,08fh,09ah,0dfh,093h,09eh,08ch	; 3362
	defb 0dfh,09ch,09eh,09bh,09ah,091h,09eh,08ch,0dfh,09bh,09ah,0dfh,0bch,093h,09eh,08ah	; 3372
	defb 09bh,096h,09eh,0dfh,086h,0dfh,09ah,08ch,08bh,09eh,0dfh,08ch,09ah,0dfh,09eh,08fh	; 3382
	defb 09eh,08dh,08bh,09eh,0dfh,09bh,09ah,093h,0dfh,092h,090h,091h,08ch,08bh,08dh,08ah	; 3392
	defb 090h,0d1h,0dfh,0eeh,0b1h,09eh,09bh,09eh,0dfh,08ch,09ah,0dfh,096h,091h,08bh,09ah	; 33a2
	defb 08dh,08fh,090h,091h,09ah,0dfh,09ah,091h,08bh,08dh,09ah,0dfh,0b4h,09ah,08fh,097h	; 33b2
	defb 09ah,08dh,0dfh,086h,0dfh,08bh,08ah,0deh,0f5h	; 33c2
; mensaje 158: Por fin has logrado rescatar a la bella Claudia. Los angustiosos dias y las mil penalidades han valido la pena solo por sentirla vibrar de
; felicidad entre tus brazos. /  / Endus Totallis.
	defb 0afh,090h,08dh,0dfh,099h,096h,091h,0dfh,097h,09eh,08ch,0dfh,093h,090h,098h,08dh	; 33cb
	defb 09eh,09bh,090h,0dfh,08dh,09ah,08ch,09ch,09eh,08bh,09eh,08dh,0dfh,09eh,0dfh,093h	; 33db
	defb 09eh,0dfh,09dh,09ah,093h,093h,09eh,0dfh,0bch,093h,09eh,08ah,09bh,096h,09eh,0d1h	; 33eb
	defb 0dfh,0b3h,090h,08ch,0dfh,09eh,091h,098h,08ah,08ch,08bh,096h,090h,08ch,090h,08ch	; 33fb
	defb 0dfh,09bh,096h,09eh,08ch,0dfh,086h,0dfh,093h,09eh,08ch,0dfh,092h,096h,093h,0dfh	; 340b
	defb 08fh,09ah,091h,09eh,093h,096h,09bh,09eh,09bh,09ah,08ch,0dfh,097h,09eh,091h,0dfh	; 341b
	defb 089h,09eh,093h,096h,09bh,090h,0dfh,093h,09eh,0dfh,08fh,09ah,091h,09eh,0dfh,08ch	; 342b
	defb 090h,093h,090h,0dfh,08fh,090h,08dh,0dfh,08ch,09ah,091h,08bh,096h,08dh,093h,09eh	; 343b
	defb 0dfh,089h,096h,09dh,08dh,09eh,08dh,0dfh,09bh,09ah,0dfh,099h,09ah,093h,096h,09ch	; 344b
	defb 096h,09bh,09eh,09bh,0dfh,09ah,091h,08bh,08dh,09ah,0dfh,08bh,08ah,08ch,0dfh,09dh	; 345b
	defb 08dh,09eh,085h,090h,08ch,0d1h,0f2h,0f2h,0bah,091h,09bh,08ah,08ch,0dfh,0abh,090h	; 346b
	defb 08bh,09eh,093h,093h,096h,08ch,0d1h,0f5h	; 347b
; mensaje 159: Las salidas posibles son 
	defb 0b3h,09eh,08ch,0dfh,08ch,09eh,093h,096h,09bh,09eh,08ch,0dfh,08fh,090h,08ch,096h	; 3483
	defb 09dh,093h,09ah,08ch,0dfh,08ch,090h,091h,0dfh,0f5h	; 3493
; mensaje 160: .
	defb 0d1h,0f5h	; 349d
; mensaje 161: , 
	defb 0d3h,0dfh,0f5h	; 349f
; mensaje 162: y 
	defb 0dfh,086h,0dfh,0f5h	; 34a2
; mensaje 163: La única salida es 
	defb 0b3h,09eh,0dfh,0e6h,091h,096h,09ch,09eh,0dfh,08ch,09eh,093h,096h,09bh,09eh,0dfh	; 34a6
	defb 09ah,08ch,0dfh,0f5h	; 34b6
; mensaje 164: La verdad es que no sé qué decir".
	defb 0b3h,09eh,0dfh,089h,09ah,08dh,09bh,09eh,09bh,0dfh,09ah,08ch,0dfh,08eh,08ah,09ah	; 34ba
	defb 0dfh,091h,090h,0dfh,08ch,0e9h,0dfh,08eh,08ah,0e9h,0dfh,09bh,09ah,09ch,096h,08dh	; 34ca
	defb 0ddh,0d1h,0f5h	; 34da
; mensaje 165: Allende los Atlas hay un oscuro lugar plagado de sangrientas alimañas. Si las sabes entender lograrás algo muy útil".
	defb 0beh,093h,093h,09ah,091h,09bh,09ah,0dfh,093h,090h,08ch,0dfh,0beh,08bh,093h,09eh	; 34dd
	defb 08ch,0dfh,097h,09eh,086h,0dfh,08ah,091h,0dfh,090h,08ch,09ch,08ah,08dh,090h,0dfh	; 34ed
	defb 093h,08ah,098h,09eh,08dh,0dfh,08fh,093h,09eh,098h,09eh,09bh,090h,0dfh,09bh,09ah	; 34fd
	defb 0dfh,08ch,09eh,091h,098h,08dh,096h,09ah,091h,08bh,09eh,08ch,0dfh,09eh,093h,096h	; 350d
	defb 092h,09eh,0e5h,09eh,08ch,0d1h,0dfh,0ach,096h,0dfh,093h,09eh,08ch,0dfh,08ch,09eh	; 351d
	defb 09dh,09ah,08ch,0dfh,09ah,091h,08bh,09ah,091h,09bh,09ah,08dh,0dfh,093h,090h,098h	; 352d
	defb 08dh,09eh,08dh,0eah,08ch,0dfh,09eh,093h,098h,090h,0dfh,092h,08ah,086h,0dfh,0e6h	; 353d
	defb 08bh,096h,093h,0ddh,0d1h,0f5h	; 354d
; mensaje 166: Aquí están tus dos amigos.
	defb 0dfh,0beh,08eh,08ah,0e8h,0dfh,09ah,08ch,08bh,0eah,091h,0dfh,08bh,08ah,08ch,0dfh	; 3553
	defb 09bh,090h,08ch,0dfh,09eh,092h,096h,098h,090h,08ch,0d1h,0f5h	; 3563
; mensaje 167: Aquí está Taurus. 
	defb 0dfh,0beh,08eh,08ah,0e8h,0dfh,09ah,08ch,08bh,0eah,0dfh,0abh,09eh,08ah,08dh,08ah	; 356f
	defb 08ch,0d1h,0dfh,0f5h	; 357f
; mensaje 168: ¡Has quemado la útil petaca, inútil!
	defb 0eeh,0b7h,09eh,08ch,0dfh,08eh,08ah,09ah,092h,09eh,09bh,090h,0dfh,093h,09eh,0dfh	; 3583
	defb 0e6h,08bh,096h,093h,0dfh,08fh,09ah,08bh,09eh,09ch,09eh,0d3h,0dfh,096h,091h,0e6h	; 3593
	defb 08bh,096h,093h,0deh,0f5h	; 35a3
; mensaje 169: Son violáceas mordeduras.
	defb 0ach,090h,091h,0dfh,089h,096h,090h,093h,0eah,09ch,09ah,09eh,08ch,0dfh,092h,090h	; 35a8
	defb 08dh,09bh,09ah,09bh,08ah,08dh,09eh,08ch,0d1h,0f5h	; 35b8
; mensaje 170: Es un líquido petrificador.
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,093h,0e8h,08eh,08ah,096h,09bh,090h,0dfh,08fh,09ah	; 35c2
	defb 08bh,08dh,096h,099h,096h,09ch,09eh,09bh,090h,08dh,0d1h,0f5h	; 35d2
; mensaje 171: Recordar lo soñado facilitará el viaje por la ardiente arena".
	defb 0adh,09ah,09ch,090h,08dh,09bh,09eh,08dh,0dfh,093h,090h,0dfh,08ch,090h,0e5h,09eh	; 35de
	defb 09bh,090h,0dfh,099h,09eh,09ch,096h,093h,096h,08bh,09eh,08dh,0eah,0dfh,09ah,093h	; 35ee
	defb 0dfh,089h,096h,09eh,095h,09ah,0dfh,08fh,090h,08dh,0dfh,093h,09eh,0dfh,09eh,08dh	; 35fe
	defb 09bh,096h,09ah,091h,08bh,09ah,0dfh,09eh,08dh,09ah,091h,09eh,0ddh,0d1h,0f5h	; 360e
; mensaje 172: La momia cae de nuevo al interior de la tumba.
	defb 0b3h,09eh,0dfh,092h,090h,092h,096h,09eh,0dfh,09ch,09eh,09ah,0dfh,09bh,09ah,0dfh	; 361d
	defb 091h,08ah,09ah,089h,090h,0dfh,09eh,093h,0dfh,096h,091h,08bh,09ah,08dh,096h,090h	; 362d
	defb 08dh,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,08bh,08ah,092h,09dh,09eh,0d1h,0f5h	; 363d
; mensaje 173: El terrible Kepher Redivivo te agarra sin esfuerzo entre sus vermiformes pinzopalpogarfios y te succiona el cerebelo con inusitada fruición.
	defb 0bah,093h,0dfh,08bh,09ah,08dh,08dh,096h,09dh,093h,09ah,0dfh,0b4h,09ah,08fh,097h	; 364c
	defb 09ah,08dh,0dfh,0adh,09ah,09bh,096h,089h,096h,089h,090h,0dfh,08bh,09ah,0dfh,09eh	; 365c
	defb 098h,09eh,08dh,08dh,09eh,0dfh,08ch,096h,091h,0dfh,09ah,08ch,099h,08ah,09ah,08dh	; 366c
	defb 085h,090h,0dfh,09ah,091h,08bh,08dh,09ah,0dfh,08ch,08ah,08ch,0dfh,089h,09ah,08dh	; 367c
	defb 092h,096h,099h,090h,08dh,092h,09ah,08ch,0dfh,08fh,096h,091h,085h,090h,08fh,09eh	; 368c
	defb 093h,08fh,090h,098h,09eh,08dh,099h,096h,090h,08ch,0dfh,086h,0dfh,08bh,09ah,0dfh	; 369c
	defb 08ch,08ah,09ch,09ch,096h,090h,091h,09eh,0dfh,09ah,093h,0dfh,09ch,09ah,08dh,09ah	; 36ac
	defb 09dh,09ah,093h,090h,0dfh,09ch,090h,091h,0dfh,096h,091h,08ah,08ch,096h,08bh,09eh	; 36bc
	defb 09bh,09eh,0dfh,099h,08dh,08ah,096h,09ch,096h,0e7h,091h,0d1h,0f5h	; 36cc
; mensaje 174: No, gracias".
	defb 0b1h,090h,0d3h,0dfh,098h,08dh,09eh,09ch,096h,09eh,08ch,0ddh,0d1h,0f5h	; 36d9
; mensaje 175: El tuareg te dice: "
	defb 0bah,093h,0dfh,08bh,08ah,09eh,08dh,09ah,098h,0dfh,08bh,09ah,0dfh,09bh,096h,09ch	; 36e7
	defb 09ah,0c5h,0dfh,0ddh,0f5h	; 36f7
; mensaje 176: Si quieres tener una esperanza de triunfo has de buscar en la Gran Tumba y cavar junto a la Mujer-León".
	defb 0ach,096h,0dfh,08eh,08ah,096h,09ah,08dh,09ah,08ch,0dfh,08bh,09ah,091h,09ah,08dh	; 36fc
	defb 0dfh,08ah,091h,09eh,0dfh,09ah,08ch,08fh,09ah,08dh,09eh,091h,085h,09eh,0dfh,09bh	; 370c
	defb 09ah,0dfh,08bh,08dh,096h,08ah,091h,099h,090h,0dfh,097h,09eh,08ch,0dfh,09bh,09ah	; 371c
	defb 0dfh,09dh,08ah,08ch,09ch,09eh,08dh,0dfh,09ah,091h,0dfh,093h,09eh,0dfh,0b8h,08dh	; 372c
	defb 09eh,091h,0dfh,0abh,08ah,092h,09dh,09eh,0dfh,086h,0dfh,09ch,09eh,089h,09eh,08dh	; 373c
	defb 0dfh,095h,08ah,091h,08bh,090h,0dfh,09eh,0dfh,093h,09eh,0dfh,0b2h,08ah,095h,09ah	; 374c
	defb 08dh,0d2h,0b3h,09ah,0e7h,091h,0ddh,0d1h,0f5h	; 375c
; mensaje 177: El escarabajo chirria y queda envuelto en denso humo verde. Al despejarse, puedes ver un precioso escarabajo... petrificado.
	defb 0bah,093h,0dfh,09ah,08ch,09ch,09eh,08dh,09eh,09dh,09eh,095h,090h,0dfh,09ch,097h	; 3765
	defb 096h,08dh,08dh,096h,09eh,0dfh,086h,0dfh,08eh,08ah,09ah,09bh,09eh,0dfh,09ah,091h	; 3775
	defb 089h,08ah,09ah,093h,08bh,090h,0dfh,09ah,091h,0dfh,09bh,09ah,091h,08ch,090h,0dfh	; 3785
	defb 097h,08ah,092h,090h,0dfh,089h,09ah,08dh,09bh,09ah,0d1h,0dfh,0beh,093h,0dfh,09bh	; 3795
	defb 09ah,08ch,08fh,09ah,095h,09eh,08dh,08ch,09ah,0d3h,0dfh,08fh,08ah,09ah,09bh,09ah	; 37a5
	defb 08ch,0dfh,089h,09ah,08dh,0dfh,08ah,091h,0dfh,08fh,08dh,09ah,09ch,096h,090h,08ch	; 37b5
	defb 090h,0dfh,09ah,08ch,09ch,09eh,08dh,09eh,09dh,09eh,095h,090h,0d1h,0d1h,0d1h,0dfh	; 37c5
	defb 08fh,09ah,08bh,08dh,096h,099h,096h,09ch,09eh,09bh,090h,0d1h,0f5h	; 37d5
; mensaje 178: Contemplas horrorizado a tu amada Claudia encadenada y a punto de ser aniquilada por las potentes mandíbulas del dios de la secta: Kepher
; Redivivo. /  / Entre los pinzopalpogarfios de la criatura, Claudia se retuerce frenéticamente de asco y miedo mientras de su garganta sale un
; potente: "¡Yiepayajuuuuuuu, quitadme al bichoooo!"
	defb 0bch,090h,091h,08bh,09ah,092h,08fh,093h,09eh,08ch,0dfh,097h,090h,08dh,08dh,090h	; 37e2
	defb 08dh,096h,085h,09eh,09bh,090h,0dfh,09eh,0dfh,08bh,08ah,0dfh,09eh,092h,09eh,09bh	; 37f2
	defb 09eh,0dfh,0bch,093h,09eh,08ah,09bh,096h,09eh,0dfh,09ah,091h,09ch,09eh,09bh,09ah	; 3802
	defb 091h,09eh,09bh,09eh,0dfh,086h,0dfh,09eh,0dfh,08fh,08ah,091h,08bh,090h,0dfh,09bh	; 3812
	defb 09ah,0dfh,08ch,09ah,08dh,0dfh,09eh,091h,096h,08eh,08ah,096h,093h,09eh,09bh,09eh	; 3822
	defb 0dfh,08fh,090h,08dh,0dfh,093h,09eh,08ch,0dfh,08fh,090h,08bh,09ah,091h,08bh,09ah	; 3832
	defb 08ch,0dfh,092h,09eh,091h,09bh,0e8h,09dh,08ah,093h,09eh,08ch,0dfh,09bh,09ah,093h	; 3842
	defb 0dfh,09bh,096h,090h,08ch,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,08ch,09ah,09ch,08bh	; 3852
	defb 09eh,0c5h,0dfh,0b4h,09ah,08fh,097h,09ah,08dh,0dfh,0adh,09ah,09bh,096h,089h,096h	; 3862
	defb 089h,090h,0d1h,0f2h,0f2h,0bah,091h,08bh,08dh,09ah,0dfh,093h,090h,08ch,0dfh,08fh	; 3872
	defb 096h,091h,085h,090h,08fh,09eh,093h,08fh,090h,098h,09eh,08dh,099h,096h,090h,08ch	; 3882
	defb 0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,09ch,08dh,096h,09eh,08bh,08ah,08dh,09eh,0d3h	; 3892
	defb 0dfh,0bch,093h,09eh,08ah,09bh,096h,09eh,0dfh,08ch,09ah,0dfh,08dh,09ah,08bh,08ah	; 38a2
	defb 09ah,08dh,09ch,09ah,0dfh,099h,08dh,09ah,091h,0e9h,08bh,096h,09ch,09eh,092h,09ah	; 38b2
	defb 091h,08bh,09ah,0dfh,09bh,09ah,0dfh,09eh,08ch,09ch,090h,0dfh,086h,0dfh,092h,096h	; 38c2
	defb 09ah,09bh,090h,0dfh,092h,096h,09ah,091h,08bh,08dh,09eh,08ch,0dfh,09bh,09ah,0dfh	; 38d2
	defb 08ch,08ah,0dfh,098h,09eh,08dh,098h,09eh,091h,08bh,09eh,0dfh,08ch,09eh,093h,09ah	; 38e2
	defb 0dfh,08ah,091h,0dfh,08fh,090h,08bh,09ah,091h,08bh,09ah,0c5h,0dfh,0ddh,0eeh,0a6h	; 38f2
	defb 096h,09ah,08fh,09eh,086h,09eh,095h,08ah,08ah,08ah,08ah,08ah,08ah,08ah,0d3h,0dfh	; 3902
	defb 08eh,08ah,096h,08bh,09eh,09bh,092h,09ah,0dfh,09eh,093h,0dfh,09dh,096h,09ch,097h	; 3912
	defb 090h,090h,090h,090h,0deh,0ddh,0f5h	; 3922
; mensaje 179: Está muy lejos.
	defb 0bah,08ch,08bh,0eah,0dfh,092h,08ah,086h,0dfh,093h,09ah,095h,090h,08ch,0d1h,0f5h	; 3929
; mensaje 180: Al perder el precioso líquido, la botella, hace siglos agrietada, se reduce a polvo.
	defb 0beh,093h,0dfh,08fh,09ah,08dh,09bh,09ah,08dh,0dfh,09ah,093h,0dfh,08fh,08dh,09ah	; 3939
	defb 09ch,096h,090h,08ch,090h,0dfh,093h,0e8h,08eh,08ah,096h,09bh,090h,0d3h,0dfh,093h	; 3949
	defb 09eh,0dfh,09dh,090h,08bh,09ah,093h,093h,09eh,0d3h,0dfh,097h,09eh,09ch,09ah,0dfh	; 3959
	defb 08ch,096h,098h,093h,090h,08ch,0dfh,09eh,098h,08dh,096h,09ah,08bh,09eh,09bh,09eh	; 3969
	defb 0d3h,0dfh,08ch,09ah,0dfh,08dh,09ah,09bh,08ah,09ch,09ah,0dfh,09eh,0dfh,08fh,090h	; 3979
	defb 093h,089h,090h,0d1h,0f5h	; 3989
; mensaje 181: ¡Hace un calor verdaderamente africano!"
	defb 0eeh,0b7h,09eh,09ch,09ah,0dfh,08ah,091h,0dfh,09ch,09eh,093h,090h,08dh,0dfh,089h	; 398e
	defb 09ah,08dh,09bh,09eh,09bh,09ah,08dh,09eh,092h,09ah,091h,08bh,09ah,0dfh,09eh,099h	; 399e
	defb 08dh,096h,09ch,09eh,091h,090h,0deh,0ddh,0f5h	; 39ae
; mensaje 182: No se qué es lo que dices".
	defb 0b1h,090h,0dfh,08ch,09ah,0dfh,08eh,08ah,0e9h,0dfh,09ah,08ch,0dfh,093h,090h,0dfh	; 39b7
	defb 08eh,08ah,09ah,0dfh,09bh,096h,09ch,09ah,08ch,0ddh,0d1h,0f5h	; 39c7
; mensaje 183: La verdad es que no te entiendo".
	defb 0b3h,09eh,0dfh,089h,09ah,08dh,09bh,09eh,09bh,0dfh,09ah,08ch,0dfh,08eh,08ah,09ah	; 39d3
	defb 0dfh,091h,090h,0dfh,08bh,09ah,0dfh,09ah,091h,08bh,096h,09ah,091h,09bh,090h,0ddh	; 39e3
	defb 0d1h,0f5h	; 39f3
; mensaje 184: Lo intentas, pero a pesar de tu gran fuerza, no es suficiente.
	defb 0b3h,090h,0dfh,096h,091h,08bh,09ah,091h,08bh,09eh,08ch,0d3h,0dfh,08fh,09ah,08dh	; 39f5
	defb 090h,0dfh,09eh,0dfh,08fh,09ah,08ch,09eh,08dh,0dfh,09bh,09ah,0dfh,08bh,08ah,0dfh	; 3a05
	defb 098h,08dh,09eh,091h,0dfh,099h,08ah,09ah,08dh,085h,09eh,0d3h,0dfh,091h,090h,0dfh	; 3a15
	defb 09ah,08ch,0dfh,08ch,08ah,099h,096h,09ch,096h,09ah,091h,08bh,09ah,0d1h,0f5h	; 3a25
; mensaje 185: Obligado por tu suicida actitud y grosero comportamiento, Taurus te sacude un enorme mamporro. Tu cuello cede y tu vida con él.
	defb 0b0h,09dh,093h,096h,098h,09eh,09bh,090h,0dfh,08fh,090h,08dh,0dfh,08bh,08ah,0dfh	; 3a34
	defb 08ch,08ah,096h,09ch,096h,09bh,09eh,0dfh,09eh,09ch,08bh,096h,08bh,08ah,09bh,0dfh	; 3a44
	defb 086h,0dfh,098h,08dh,090h,08ch,09ah,08dh,090h,0dfh,09ch,090h,092h,08fh,090h,08dh	; 3a54
	defb 08bh,09eh,092h,096h,09ah,091h,08bh,090h,0d3h,0dfh,0abh,09eh,08ah,08dh,08ah,08ch	; 3a64
	defb 0dfh,08bh,09ah,0dfh,08ch,09eh,09ch,08ah,09bh,09ah,0dfh,08ah,091h,0dfh,09ah,091h	; 3a74
	defb 090h,08dh,092h,09ah,0dfh,092h,09eh,092h,08fh,090h,08dh,08dh,090h,0d1h,0dfh,0abh	; 3a84
	defb 08ah,0dfh,09ch,08ah,09ah,093h,093h,090h,0dfh,09ch,09ah,09bh,09ah,0dfh,086h,0dfh	; 3a94
	defb 08bh,08ah,0dfh,089h,096h,09bh,09eh,0dfh,09ch,090h,091h,0dfh,0e9h,093h,0d1h,0f5h	; 3aa4
; mensaje 186: Cobarde e irracionalmente atacas al débil Fideo. El pobre bardo griego es presa fácil para tí y en unos segundos lo asesinas.
	defb 0bch,090h,09dh,09eh,08dh,09bh,09ah,0dfh,09ah,0dfh,096h,08dh,08dh,09eh,09ch,096h	; 3ab4
	defb 090h,091h,09eh,093h,092h,09ah,091h,08bh,09ah,0dfh,09eh,08bh,09eh,09ch,09eh,08ch	; 3ac4
	defb 0dfh,09eh,093h,0dfh,09bh,0e9h,09dh,096h,093h,0dfh,0b9h,096h,09bh,09ah,090h,0d1h	; 3ad4
	defb 0dfh,0bah,093h,0dfh,08fh,090h,09dh,08dh,09ah,0dfh,09dh,09eh,08dh,09bh,090h,0dfh	; 3ae4
	defb 098h,08dh,096h,09ah,098h,090h,0dfh,09ah,08ch,0dfh,08fh,08dh,09ah,08ch,09eh,0dfh	; 3af4
	defb 099h,0eah,09ch,096h,093h,0dfh,08fh,09eh,08dh,09eh,0dfh,08bh,0e8h,0dfh,086h,0dfh	; 3b04
	defb 09ah,091h,0dfh,08ah,091h,090h,08ch,0dfh,08ch,09ah,098h,08ah,091h,09bh,090h,08ch	; 3b14
	defb 0dfh,093h,090h,0dfh,09eh,08ch,09ah,08ch,096h,091h,09eh,08ch,0d1h,0f5h	; 3b24
; mensaje 187: Te metes en las frescas aguas del Nilo y chapoteas alegremente, te distraes y no notas a varios cocodrilos que sigilosamente se acercan. Les
; sirves de banquete íbero.
	defb 0abh,09ah,0dfh,092h,09ah,08bh,09ah,08ch,0dfh,09ah,091h,0dfh,093h,09eh,08ch,0dfh	; 3b32
	defb 099h,08dh,09ah,08ch,09ch,09eh,08ch,0dfh,09eh,098h,08ah,09eh,08ch,0dfh,09bh,09ah	; 3b42
	defb 093h,0dfh,0b1h,096h,093h,090h,0dfh,086h,0dfh,09ch,097h,09eh,08fh,090h,08bh,09ah	; 3b52
	defb 09eh,08ch,0dfh,09eh,093h,09ah,098h,08dh,09ah,092h,09ah,091h,08bh,09ah,0d3h,0dfh	; 3b62
	defb 08bh,09ah,0dfh,09bh,096h,08ch,08bh,08dh,09eh,09ah,08ch,0dfh,086h,0dfh,091h,090h	; 3b72
	defb 0dfh,091h,090h,08bh,09eh,08ch,0dfh,09eh,0dfh,089h,09eh,08dh,096h,090h,08ch,0dfh	; 3b82
	defb 09ch,090h,09ch,090h,09bh,08dh,096h,093h,090h,08ch,0dfh,08eh,08ah,09ah,0dfh,08ch	; 3b92
	defb 096h,098h,096h,093h,090h,08ch,09eh,092h,09ah,091h,08bh,09ah,0dfh,08ch,09ah,0dfh	; 3ba2
	defb 09eh,09ch,09ah,08dh,09ch,09eh,091h,0d1h,0dfh,0b3h,09ah,08ch,0dfh,08ch,096h,08dh	; 3bb2
	defb 089h,09ah,08ch,0dfh,09bh,09ah,0dfh,09dh,09eh,091h,08eh,08ah,09ah,08bh,09ah,0dfh	; 3bc2
	defb 0e8h,09dh,09ah,08dh,090h,0d1h,0f5h	; 3bd2
; mensaje 188: ¡Qué buena idea!", se mete en el agua y los cocodrilos se hacen una Fideuá con él.
	defb 0eeh,0aeh,08ah,0e9h,0dfh,09dh,08ah,09ah,091h,09eh,0dfh,096h,09bh,09ah,09eh,0deh	; 3bd9
	defb 0ddh,0d3h,0dfh,08ch,09ah,0dfh,092h,09ah,08bh,09ah,0dfh,09ah,091h,0dfh,09ah,093h	; 3be9
	defb 0dfh,09eh,098h,08ah,09eh,0dfh,086h,0dfh,093h,090h,08ch,0dfh,09ch,090h,09ch,090h	; 3bf9
	defb 09bh,08dh,096h,093h,090h,08ch,0dfh,08ch,09ah,0dfh,097h,09eh,09ch,09ah,091h,0dfh	; 3c09
	defb 08ah,091h,09eh,0dfh,0b9h,096h,09bh,09ah,08ah,0eah,0dfh,09ch,090h,091h,0dfh,0e9h	; 3c19
	defb 093h,0d1h,0f5h	; 3c29
; mensaje 189: Mejor dejemos eso para otro dia, ¿Vale?"
	defb 0b2h,09ah,095h,090h,08dh,0dfh,09bh,09ah,095h,09ah,092h,090h,08ch,0dfh,09ah,08ch	; 3c2c
	defb 090h,0dfh,08fh,09eh,08dh,09eh,0dfh,090h,08bh,08dh,090h,0dfh,09bh,096h,09eh,0d3h	; 3c3c
	defb 0dfh,0edh,0a9h,09eh,093h,09ah,0c0h,0ddh,0f5h	; 3c4c
; mensaje 190: Están astutamente ocultos, lo que hace del baño faena de alto riesgo.
	defb 0bah,08ch,08bh,0eah,091h,0dfh,09eh,08ch,08bh,08ah,08bh,09eh,092h,09ah,091h,08bh	; 3c55
	defb 09ah,0dfh,090h,09ch,08ah,093h,08bh,090h,08ch,0d3h,0dfh,093h,090h,0dfh,08eh,08ah	; 3c65
	defb 09ah,0dfh,097h,09eh,09ch,09ah,0dfh,09bh,09ah,093h,0dfh,09dh,09eh,0e5h,090h,0dfh	; 3c75
	defb 099h,09eh,09ah,091h,09eh,0dfh,09bh,09ah,0dfh,09eh,093h,08bh,090h,0dfh,08dh,096h	; 3c85
	defb 09ah,08ch,098h,090h,0d1h,0f5h	; 3c95
; mensaje 191: Contento por la pésima actuación, el tuareg te ofrece una botella de agua petrificadora.
	defb 0bch,090h,091h,08bh,09ah,091h,08bh,090h,0dfh,08fh,090h,08dh,0dfh,093h,09eh,0dfh	; 3c9b
	defb 08fh,0e9h,08ch,096h,092h,09eh,0dfh,09eh,09ch,08bh,08ah,09eh,09ch,096h,0e7h,091h	; 3cab
	defb 0d3h,0dfh,09ah,093h,0dfh,08bh,08ah,09eh,08dh,09ah,098h,0dfh,08bh,09ah,0dfh,090h	; 3cbb
	defb 099h,08dh,09ah,09ch,09ah,0dfh,08ah,091h,09eh,0dfh,09dh,090h,08bh,09ah,093h,093h	; 3ccb
	defb 09eh,0dfh,09bh,09ah,0dfh,09eh,098h,08ah,09eh,0dfh,08fh,09ah,08bh,08dh,096h,099h	; 3cdb
	defb 096h,09ch,09eh,09bh,090h,08dh,09eh,0d1h,0f5h	; 3ceb
; mensaje 192: No es momento de golpes ahora, guárdalos para el final.
	defb 0b1h,090h,0dfh,09ah,08ch,0dfh,092h,090h,092h,09ah,091h,08bh,090h,0dfh,09bh,09ah	; 3cf4
	defb 0dfh,098h,090h,093h,08fh,09ah,08ch,0dfh,09eh,097h,090h,08dh,09eh,0d3h,0dfh,098h	; 3d04
	defb 08ah,0eah,08dh,09bh,09eh,093h,090h,08ch,0dfh,08fh,09eh,08dh,09eh,0dfh,09ah,093h	; 3d14
	defb 0dfh,099h,096h,091h,09eh,093h,0d1h,0f5h	; 3d24
; mensaje 193: Fideo se lo pasa en grande cantando y tañendo su lira.
	defb 0b9h,096h,09bh,09ah,090h,0dfh,08ch,09ah,0dfh,093h,090h,0dfh,08fh,09eh,08ch,09eh	; 3d2c
	defb 0dfh,09ah,091h,0dfh,098h,08dh,09eh,091h,09bh,09ah,0dfh,09ch,09eh,091h,08bh,09eh	; 3d3c
	defb 091h,09bh,090h,0dfh,086h,0dfh,08bh,09eh,0e5h,09ah,091h,09bh,090h,0dfh,08ch,08ah	; 3d4c
	defb 0dfh,093h,096h,08dh,09eh,0d1h,0f5h	; 3d5c
; mensaje 194: La aferra firmemente e impide que se la quites.
	defb 0b3h,09eh,0dfh,09eh,099h,09ah,08dh,08dh,09eh,0dfh,099h,096h,08dh,092h,09ah,092h	; 3d63
	defb 09ah,091h,08bh,09ah,0dfh,09ah,0dfh,096h,092h,08fh,096h,09bh,09ah,0dfh,08eh,08ah	; 3d73
	defb 09ah,0dfh,08ch,09ah,0dfh,093h,09eh,0dfh,08eh,08ah,096h,08bh,09ah,08ch,0d1h,0f5h	; 3d83
; mensaje 195: Los Kepher son famosos por su afición a devorar incautos aventureros, y vos no sois el primero en pasar por aquí".
	defb 0b3h,090h,08ch,0dfh,0b4h,09ah,08fh,097h,09ah,08dh,0dfh,08ch,090h,091h,0dfh,099h	; 3d93
	defb 09eh,092h,090h,08ch,090h,08ch,0dfh,08fh,090h,08dh,0dfh,08ch,08ah,0dfh,09eh,099h	; 3da3
	defb 096h,09ch,096h,0e7h,091h,0dfh,09eh,0dfh,09bh,09ah,089h,090h,08dh,09eh,08dh,0dfh	; 3db3
	defb 096h,091h,09ch,09eh,08ah,08bh,090h,08ch,0dfh,09eh,089h,09ah,091h,08bh,08ah,08dh	; 3dc3
	defb 09ah,08dh,090h,08ch,0d3h,0dfh,086h,0dfh,089h,090h,08ch,0dfh,091h,090h,0dfh,08ch	; 3dd3
	defb 090h,096h,08ch,0dfh,09ah,093h,0dfh,08fh,08dh,096h,092h,09ah,08dh,090h,0dfh,09ah	; 3de3
	defb 091h,0dfh,08fh,09eh,08ch,09eh,08dh,0dfh,08fh,090h,08dh,0dfh,09eh,08eh,08ah,0e8h	; 3df3
	defb 0ddh,0d1h,0f5h	; 3e03
; mensaje 196: Al beber el mágico líquido te entra un tremendo patatús. Presa de horribles espasmos, dejas caer la botella, que se pulveriza en el suelo.
	defb 0beh,093h,0dfh,09dh,09ah,09dh,09ah,08dh,0dfh,09ah,093h,0dfh,092h,0eah,098h,096h	; 3e06
	defb 09ch,090h,0dfh,093h,0e8h,08eh,08ah,096h,09bh,090h,0dfh,08bh,09ah,0dfh,09ah,091h	; 3e16
	defb 08bh,08dh,09eh,0dfh,08ah,091h,0dfh,08bh,08dh,09ah,092h,09ah,091h,09bh,090h,0dfh	; 3e26
	defb 08fh,09eh,08bh,09eh,08bh,0e6h,08ch,0d1h,0dfh,0afh,08dh,09ah,08ch,09eh,0dfh,09bh	; 3e36
	defb 09ah,0dfh,097h,090h,08dh,08dh,096h,09dh,093h,09ah,08ch,0dfh,09ah,08ch,08fh,09eh	; 3e46
	defb 08ch,092h,090h,08ch,0d3h,0dfh,09bh,09ah,095h,09eh,08ch,0dfh,09ch,09eh,09ah,08dh	; 3e56
	defb 0dfh,093h,09eh,0dfh,09dh,090h,08bh,09ah,093h,093h,09eh,0d3h,0dfh,08eh,08ah,09ah	; 3e66
	defb 0dfh,08ch,09ah,0dfh,08fh,08ah,093h,089h,09ah,08dh,096h,085h,09eh,0dfh,09ah,091h	; 3e76
	defb 0dfh,09ah,093h,0dfh,08ch,08ah,09ah,093h,090h,0d1h,0f5h	; 3e86
; mensaje 197: Aauugh, me aburro" y tañe la lira. 
	defb 0beh,09eh,08ah,08ah,098h,097h,0d3h,0dfh,092h,09ah,0dfh,09eh,09dh,08ah,08dh,08dh	; 3e91
	defb 090h,0ddh,0dfh,086h,0dfh,08bh,09eh,0e5h,09ah,0dfh,093h,09eh,0dfh,093h,096h,08dh	; 3ea1
	defb 09eh,0d1h,0dfh,0f5h	; 3eb1
; mensaje 198: Es la típica embarcación del Nilo.
	defb 0bah,08ch,0dfh,093h,09eh,0dfh,08bh,0e8h,08fh,096h,09ch,09eh,0dfh,09ah,092h,09dh	; 3eb5
	defb 09eh,08dh,09ch,09eh,09ch,096h,0e7h,091h,0dfh,09bh,09ah,093h,0dfh,0b1h,096h,093h	; 3ec5
	defb 090h,0d1h,0f5h	; 3ed5
; mensaje 199: Emites un potentísimo "Yieeeeeeep" y continúas la aventura algo más ronco.
	defb 0bah,092h,096h,08bh,09ah,08ch,0dfh,08ah,091h,0dfh,08fh,090h,08bh,09ah,091h,08bh	; 3ed8
	defb 0e8h,08ch,096h,092h,090h,0dfh,0ddh,0a6h,096h,09ah,09ah,09ah,09ah,09ah,09ah,09ah	; 3ee8
	defb 08fh,0ddh,0dfh,086h,0dfh,09ch,090h,091h,08bh,096h,091h,0e6h,09eh,08ch,0dfh,093h	; 3ef8
	defb 09eh,0dfh,09eh,089h,09ah,091h,08bh,08ah,08dh,09eh,0dfh,09eh,093h,098h,090h,0dfh	; 3f08
	defb 092h,0eah,08ch,0dfh,08dh,090h,091h,09ch,090h,0d1h,0f5h	; 3f18
; mensaje 200: No te puedes mover, estás totalmente paralizado.
	defb 0b1h,090h,0dfh,08bh,09ah,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,092h,090h,089h	; 3f23
	defb 09ah,08dh,0d3h,0dfh,09ah,08ch,08bh,0eah,08ch,0dfh,08bh,090h,08bh,09eh,093h,092h	; 3f33
	defb 09ah,091h,08bh,09ah,0dfh,08fh,09eh,08dh,09eh,093h,096h,085h,09eh,09bh,090h,0d1h	; 3f43
	defb 0f5h	; 3f53
; mensaje 201: Hábilmente te percatas de su gran antiguedad, así como de su buen estado.
	defb 0b7h,0eah,09dh,096h,093h,092h,09ah,091h,08bh,09ah,0dfh,08bh,09ah,0dfh,08fh,09ah	; 3f54
	defb 08dh,09ch,09eh,08bh,09eh,08ch,0dfh,09bh,09ah,0dfh,08ch,08ah,0dfh,098h,08dh,09eh	; 3f64
	defb 091h,0dfh,09eh,091h,08bh,096h,098h,08ah,09ah,09bh,09eh,09bh,0d3h,0dfh,09eh,08ch	; 3f74
	defb 0e8h,0dfh,09ch,090h,092h,090h,0dfh,09bh,09ah,0dfh,08ch,08ah,0dfh,09dh,08ah,09ah	; 3f84
	defb 091h,0dfh,09ah,08ch,08bh,09eh,09bh,090h,0d1h,0f5h	; 3f94
; mensaje 202: Me da miedo el fuego, Jabato, desde pequeñín".
	defb 0b2h,09ah,0dfh,09bh,09eh,0dfh,092h,096h,09ah,09bh,090h,0dfh,09ah,093h,0dfh,099h	; 3f9e
	defb 08ah,09ah,098h,090h,0d3h,0dfh,0b5h,09eh,09dh,09eh,08bh,090h,0d3h,0dfh,09bh,09ah	; 3fae
	defb 08ch,09bh,09ah,0dfh,08fh,09ah,08eh,08ah,09ah,0e5h,0e8h,091h,0ddh,0d1h,0f5h	; 3fbe
; mensaje 203: ¡Pero... si ya estás aquí!
	defb 0eeh,0afh,09ah,08dh,090h,0d1h,0d1h,0d1h,0dfh,08ch,096h,0dfh,086h,09eh,0dfh,09ah	; 3fcd
	defb 08ch,08bh,0eah,08ch,0dfh,09eh,08eh,08ah,0e8h,0deh,0f5h	; 3fdd
; mensaje 204: Gracias por _, Jabato".
	defb 0b8h,08dh,09eh,09ch,096h,09eh,08ch,0dfh,08fh,090h,08dh,0dfh,0a0h,0d3h,0dfh,0b5h	; 3fe8
	defb 09eh,09dh,09eh,08bh,090h,0ddh,0d1h,0f5h	; 3ff8
; mensaje 205: Fideo tiene 
	defb 0b9h,096h,09bh,09ah,090h,0dfh,08bh,096h,09ah,091h,09ah,0dfh,0f5h	; 4000
; mensaje 206: Fideo se agacha y coge _ con mucho asco.
	defb 0b9h,096h,09bh,09ah,090h,0dfh,08ch,09ah,0dfh,09eh,098h,09eh,09ch,097h,09eh,0dfh	; 400d
	defb 086h,0dfh,09ch,090h,098h,09ah,0dfh,0a0h,0dfh,09ch,090h,091h,0dfh,092h,08ah,09ch	; 401d
	defb 097h,090h,0dfh,09eh,08ch,09ch,090h,0d1h,0f5h	; 402d
; mensaje 207: Es un imponente catafalco de duro granito.
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,096h,092h,08fh,090h,091h,09ah,091h,08bh,09ah,0dfh	; 4036
	defb 09ch,09eh,08bh,09eh,099h,09eh,093h,09ch,090h,0dfh,09bh,09ah,0dfh,09bh,08ah,08dh	; 4046
	defb 090h,0dfh,098h,08dh,09eh,091h,096h,08bh,090h,0d1h,0f5h	; 4056
; mensaje 208: 
	defb 0dfh,0f5h	; 4061
; mensaje 209: No hay nada dentro de la petaca.
	defb 0b1h,090h,0dfh,097h,09eh,086h,0dfh,091h,09eh,09bh,09eh,0dfh,09bh,09ah,091h,08bh	; 4063
	defb 08dh,090h,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,08fh,09ah,08bh,09eh,09ch,09eh,0d1h	; 4073
	defb 0f5h	; 4083
; mensaje 210: Es un pequeño ser muy blando y blancuzco. Su roja boquita se abre en un horrendo reflejo de succión, mientras sus puntiagudas orejitas vibran
; alocadamente.
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,08fh,09ah,08eh,08ah,09ah,0e5h,090h,0dfh,08ch,09ah	; 4084
	defb 08dh,0dfh,092h,08ah,086h,0dfh,09dh,093h,09eh,091h,09bh,090h,0dfh,086h,0dfh,09dh	; 4094
	defb 093h,09eh,091h,09ch,08ah,085h,09ch,090h,0d1h,0dfh,0ach,08ah,0dfh,08dh,090h,095h	; 40a4
	defb 09eh,0dfh,09dh,090h,08eh,08ah,096h,08bh,09eh,0dfh,08ch,09ah,0dfh,09eh,09dh,08dh	; 40b4
	defb 09ah,0dfh,09ah,091h,0dfh,08ah,091h,0dfh,097h,090h,08dh,08dh,09ah,091h,09bh,090h	; 40c4
	defb 0dfh,08dh,09ah,099h,093h,09ah,095h,090h,0dfh,09bh,09ah,0dfh,08ch,08ah,09ch,09ch	; 40d4
	defb 096h,0e7h,091h,0d3h,0dfh,092h,096h,09ah,091h,08bh,08dh,09eh,08ch,0dfh,08ch,08ah	; 40e4
	defb 08ch,0dfh,08fh,08ah,091h,08bh,096h,09eh,098h,08ah,09bh,09eh,08ch,0dfh,090h,08dh	; 40f4
	defb 09ah,095h,096h,08bh,09eh,08ch,0dfh,089h,096h,09dh,08dh,09eh,091h,0dfh,09eh,093h	; 4104
	defb 090h,09ch,09eh,09bh,09eh,092h,09ah,091h,08bh,09ah,0d1h,0f5h	; 4114
; mensaje 211: Es un brillante insecto petrificado.
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,09dh,08dh,096h,093h,093h,09eh,091h,08bh,09ah,0dfh	; 4120
	defb 096h,091h,08ch,09ah,09ch,08bh,090h,0dfh,08fh,09ah,08bh,08dh,096h,099h,096h,09ch	; 4130
	defb 09eh,09bh,090h,0d1h,0f5h	; 4140
; mensaje 212: Es el amuleto de la vida. Los tuareg lo llaman Petractor Protector.
	defb 0bah,08ch,0dfh,09ah,093h,0dfh,09eh,092h,08ah,093h,09ah,08bh,090h,0dfh,09bh,09ah	; 4145
	defb 0dfh,093h,09eh,0dfh,089h,096h,09bh,09eh,0d1h,0dfh,0b3h,090h,08ch,0dfh,08bh,08ah	; 4155
	defb 09eh,08dh,09ah,098h,0dfh,093h,090h,0dfh,093h,093h,09eh,092h,09eh,091h,0dfh,0afh	; 4165
	defb 09ah,08bh,08dh,09eh,09ch,08bh,090h,08dh,0dfh,0afh,08dh,090h,08bh,09ah,09ch,08bh	; 4175
	defb 090h,08dh,0d1h,0f5h	; 4185
; mensaje 213: Es el típico paria del desierto que trata de ganarse un bocado.
	defb 0bah,08ch,0dfh,09ah,093h,0dfh,08bh,0e8h,08fh,096h,09ch,090h,0dfh,08fh,09eh,08dh	; 4189
	defb 096h,09eh,0dfh,09bh,09ah,093h,0dfh,09bh,09ah,08ch,096h,09ah,08dh,08bh,090h,0dfh	; 4199
	defb 08eh,08ah,09ah,0dfh,08bh,08dh,09eh,08bh,09eh,0dfh,09bh,09ah,0dfh,098h,09eh,091h	; 41a9
	defb 09eh,08dh,08ch,09ah,0dfh,08ah,091h,0dfh,09dh,090h,09ch,09eh,09bh,090h,0d1h,0f5h	; 41b9
; mensaje 214: Frenético al verse descubierto, el insecto se escabulle hábilmente y no logras atraparlo.
	defb 0b9h,08dh,09ah,091h,0e9h,08bh,096h,09ch,090h,0dfh,09eh,093h,0dfh,089h,09ah,08dh	; 41c9
	defb 08ch,09ah,0dfh,09bh,09ah,08ch,09ch,08ah,09dh,096h,09ah,08dh,08bh,090h,0d3h,0dfh	; 41d9
	defb 09ah,093h,0dfh,096h,091h,08ch,09ah,09ch,08bh,090h,0dfh,08ch,09ah,0dfh,09ah,08ch	; 41e9
	defb 09ch,09eh,09dh,08ah,093h,093h,09ah,0dfh,097h,0eah,09dh,096h,093h,092h,09ah,091h	; 41f9
	defb 08bh,09ah,0dfh,086h,0dfh,091h,090h,0dfh,093h,090h,098h,08dh,09eh,08ch,0dfh,09eh	; 4209
	defb 08bh,08dh,09eh,08fh,09eh,08dh,093h,090h,0d1h,0f5h	; 4219
; mensaje 215: Parece muy voraz.
	defb 0afh,09eh,08dh,09ah,09ch,09ah,0dfh,092h,08ah,086h,0dfh,089h,090h,08dh,09eh,085h	; 4223
	defb 0d1h,0f5h	; 4233
; mensaje 216: No hay de qué".
	defb 0b1h,090h,0dfh,097h,09eh,086h,0dfh,09bh,09ah,0dfh,08eh,08ah,0e9h,0ddh,0d1h,0f5h	; 4235
; mensaje 217: Es una decrépita vampira que ya ha perdido hasta las ganas de morder.
	defb 0bah,08ch,0dfh,08ah,091h,09eh,0dfh,09bh,09ah,09ch,08dh,0e9h,08fh,096h,08bh,09eh	; 4245
	defb 0dfh,089h,09eh,092h,08fh,096h,08dh,09eh,0dfh,08eh,08ah,09ah,0dfh,086h,09eh,0dfh	; 4255
	defb 097h,09eh,0dfh,08fh,09ah,08dh,09bh,096h,09bh,090h,0dfh,097h,09eh,08ch,08bh,09eh	; 4265
	defb 0dfh,093h,09eh,08ch,0dfh,098h,09eh,091h,09eh,08ch,0dfh,09bh,09ah,0dfh,092h,090h	; 4275
	defb 08dh,09bh,09ah,08dh,0d1h,0f5h	; 4285
; mensaje 218: Se trata nada menos que del gran Marttus, máximo chupador de éstas zonas.
	defb 0ach,09ah,0dfh,08bh,08dh,09eh,08bh,09eh,0dfh,091h,09eh,09bh,09eh,0dfh,092h,09ah	; 428b
	defb 091h,090h,08ch,0dfh,08eh,08ah,09ah,0dfh,09bh,09ah,093h,0dfh,098h,08dh,09eh,091h	; 429b
	defb 0dfh,0b2h,09eh,08dh,08bh,08bh,08ah,08ch,0d3h,0dfh,092h,0eah,087h,096h,092h,090h	; 42ab
	defb 0dfh,09ch,097h,08ah,08fh,09eh,09bh,090h,08dh,0dfh,09bh,09ah,0dfh,0e9h,08ch,08bh	; 42bb
	defb 09eh,08ch,0dfh,085h,090h,091h,09eh,08ch,0d1h,0f5h	; 42cb
; mensaje 219: Introduce la clave de acceso.
	defb 0b6h,091h,08bh,08dh,090h,09bh,08ah,09ch,09ah,0dfh,093h,09eh,0dfh,09ch,093h,09eh	; 42d5
	defb 089h,09ah,0dfh,09bh,09ah,0dfh,09eh,09ch,09ch,09ah,08ch,090h,0d1h,0f5h	; 42e5
; mensaje 220: Clave incorrecta.
	defb 0bch,093h,09eh,089h,09ah,0dfh,096h,091h,09ch,090h,08dh,08dh,09ah,09ch,08bh,09eh	; 42f3
	defb 0d1h,0f5h	; 4303
; mensaje 221: / El escarabajo gigante Kepher te impide el paso.
	defb 0f2h,0bah,093h,0dfh,09ah,08ch,09ch,09eh,08dh,09eh,09dh,09eh,095h,090h,0dfh,098h	; 4305
	defb 096h,098h,09eh,091h,08bh,09ah,0dfh,0b4h,09ah,08fh,097h,09ah,08dh,0dfh,08bh,09ah	; 4315
	defb 0dfh,096h,092h,08fh,096h,09bh,09ah,0dfh,09ah,093h,0dfh,08fh,09eh,08ch,090h,0d1h	; 4325
	defb 0f5h	; 4335
; mensaje 222: / Al ver al escarabajo petrificado, el gigante huye hacia el interior.
	defb 0f2h,0beh,093h,0dfh,089h,09ah,08dh,0dfh,09eh,093h,0dfh,09ah,08ch,09ch,09eh,08dh	; 4336
	defb 09eh,09dh,09eh,095h,090h,0dfh,08fh,09ah,08bh,08dh,096h,099h,096h,09ch,09eh,09bh	; 4346
	defb 090h,0d3h,0dfh,09ah,093h,0dfh,098h,096h,098h,09eh,091h,08bh,09ah,0dfh,097h,08ah	; 4356
	defb 086h,09ah,0dfh,097h,09eh,09ch,096h,09eh,0dfh,09ah,093h,0dfh,096h,091h,08bh,09ah	; 4366
	defb 08dh,096h,090h,08dh,0d1h,0f5h	; 4376
; mensaje 223: Taurus contempla la violenta escena sin saber qué hacer. Al ver el triste resultado, grita enormemente alterado: "¡¡Nunca debiste hacerlo!!
; ¡¡Seguiré contigo sólo hasta que liberemos a Claudia, porque también es mi amiga!!"
	defb 0abh,09eh,08ah,08dh,08ah,08ch,0dfh,09ch,090h,091h,08bh,09ah,092h,08fh,093h,09eh	; 437c
	defb 0dfh,093h,09eh,0dfh,089h,096h,090h,093h,09ah,091h,08bh,09eh,0dfh,09ah,08ch,09ch	; 438c
	defb 09ah,091h,09eh,0dfh,08ch,096h,091h,0dfh,08ch,09eh,09dh,09ah,08dh,0dfh,08eh,08ah	; 439c
	defb 0e9h,0dfh,097h,09eh,09ch,09ah,08dh,0d1h,0dfh,0beh,093h,0dfh,089h,09ah,08dh,0dfh	; 43ac
	defb 09ah,093h,0dfh,08bh,08dh,096h,08ch,08bh,09ah,0dfh,08dh,09ah,08ch,08ah,093h,08bh	; 43bc
	defb 09eh,09bh,090h,0d3h,0dfh,098h,08dh,096h,08bh,09eh,0dfh,09ah,091h,090h,08dh,092h	; 43cc
	defb 09ah,092h,09ah,091h,08bh,09ah,0dfh,09eh,093h,08bh,09ah,08dh,09eh,09bh,090h,0c5h	; 43dc
	defb 0dfh,0ddh,0eeh,0eeh,0b1h,08ah,091h,09ch,09eh,0dfh,09bh,09ah,09dh,096h,08ch,08bh	; 43ec
	defb 09ah,0dfh,097h,09eh,09ch,09ah,08dh,093h,090h,0deh,0deh,0dfh,0eeh,0eeh,0ach,09ah	; 43fc
	defb 098h,08ah,096h,08dh,0e9h,0dfh,09ch,090h,091h,08bh,096h,098h,090h,0dfh,08ch,0e7h	; 440c
	defb 093h,090h,0dfh,097h,09eh,08ch,08bh,09eh,0dfh,08eh,08ah,09ah,0dfh,093h,096h,09dh	; 441c
	defb 09ah,08dh,09ah,092h,090h,08ch,0dfh,09eh,0dfh,0bch,093h,09eh,08ah,09bh,096h,09eh	; 442c
	defb 0d3h,0dfh,08fh,090h,08dh,08eh,08ah,09ah,0dfh,08bh,09eh,092h,09dh,096h,0e9h,091h	; 443c
	defb 0dfh,09ah,08ch,0dfh,092h,096h,0dfh,09eh,092h,096h,098h,09eh,0deh,0deh,0ddh,0f5h	; 444c
; mensaje 224: Digno dios de su secta, une su repulsivo aspecto a su inteligente pero cruel mirada.
	defb 0bbh,096h,098h,091h,090h,0dfh,09bh,096h,090h,08ch,0dfh,09bh,09ah,0dfh,08ch,08ah	; 445c
	defb 0dfh,08ch,09ah,09ch,08bh,09eh,0d3h,0dfh,08ah,091h,09ah,0dfh,08ch,08ah,0dfh,08dh	; 446c
	defb 09ah,08fh,08ah,093h,08ch,096h,089h,090h,0dfh,09eh,08ch,08fh,09ah,09ch,08bh,090h	; 447c
	defb 0dfh,09eh,0dfh,08ch,08ah,0dfh,096h,091h,08bh,09ah,093h,096h,098h,09ah,091h,08bh	; 448c
	defb 09ah,0dfh,08fh,09ah,08dh,090h,0dfh,09ch,08dh,08ah,09ah,093h,0dfh,092h,096h,08dh	; 449c
	defb 09eh,09bh,09eh,0d1h,0f5h	; 44ac
; mensaje 225: Tras tomar el anillo en tu mano, con un cegador destello se transforma en una preciosa espada plateada, en cuya afilada hoja se refleja tu
; curtido rostro. /  / Fideo, en estado de shock, rasca sin sentido su lira.
	defb 0abh,08dh,09eh,08ch,0dfh,08bh,090h,092h,09eh,08dh,0dfh,09ah,093h,0dfh,09eh,091h	; 44b1
	defb 096h,093h,093h,090h,0dfh,09ah,091h,0dfh,08bh,08ah,0dfh,092h,09eh,091h,090h,0d3h	; 44c1
	defb 0dfh,09ch,090h,091h,0dfh,08ah,091h,0dfh,09ch,09ah,098h,09eh,09bh,090h,08dh,0dfh	; 44d1
	defb 09bh,09ah,08ch,08bh,09ah,093h,093h,090h,0dfh,08ch,09ah,0dfh,08bh,08dh,09eh,091h	; 44e1
	defb 08ch,099h,090h,08dh,092h,09eh,0dfh,09ah,091h,0dfh,08ah,091h,09eh,0dfh,08fh,08dh	; 44f1
	defb 09ah,09ch,096h,090h,08ch,09eh,0dfh,09ah,08ch,08fh,09eh,09bh,09eh,0dfh,08fh,093h	; 4501
	defb 09eh,08bh,09ah,09eh,09bh,09eh,0d3h,0dfh,09ah,091h,0dfh,09ch,08ah,086h,09eh,0dfh	; 4511
	defb 09eh,099h,096h,093h,09eh,09bh,09eh,0dfh,097h,090h,095h,09eh,0dfh,08ch,09ah,0dfh	; 4521
	defb 08dh,09ah,099h,093h,09ah,095h,09eh,0dfh,08bh,08ah,0dfh,09ch,08ah,08dh,08bh,096h	; 4531
	defb 09bh,090h,0dfh,08dh,090h,08ch,08bh,08dh,090h,0d1h,0f2h,0f2h,0b9h,096h,09bh,09ah	; 4541
	defb 090h,0d3h,0dfh,09ah,091h,0dfh,09ah,08ch,08bh,09eh,09bh,090h,0dfh,09bh,09ah,0dfh	; 4551
	defb 08ch,097h,090h,09ch,094h,0d3h,0dfh,08dh,09eh,08ch,09ch,09eh,0dfh,08ch,096h,091h	; 4561
	defb 0dfh,08ch,09ah,091h,08bh,096h,09bh,090h,0dfh,08ch,08ah,0dfh,093h,096h,08dh,09eh	; 4571
	defb 0d1h,0f5h	; 4581
; mensaje 226: El anillo brilla con plateado fulgor.
	defb 0bah,093h,0dfh,09eh,091h,096h,093h,093h,090h,0dfh,09dh,08dh,096h,093h,093h,09eh	; 4583
	defb 0dfh,09ch,090h,091h,0dfh,08fh,093h,09eh,08bh,09ah,09eh,09bh,090h,0dfh,099h,08ah	; 4593
	defb 093h,098h,090h,08dh,0d1h,0f5h	; 45a3
; mensaje 227: Kepher chirria amenazadoramente: "Sssrhik" y hace chasquear sus palpos.
	defb 0b4h,09ah,08fh,097h,09ah,08dh,0dfh,09ch,097h,096h,08dh,08dh,096h,09eh,0dfh,09eh	; 45a9
	defb 092h,09ah,091h,09eh,085h,09eh,09bh,090h,08dh,09eh,092h,09ah,091h,08bh,09ah,0c5h	; 45b9
	defb 0dfh,0ddh,0ach,08ch,08ch,08dh,097h,096h,094h,0ddh,0dfh,086h,0dfh,097h,09eh,09ch	; 45c9
	defb 09ah,0dfh,09ch,097h,09eh,08ch,08eh,08ah,09ah,09eh,08dh,0dfh,08ch,08ah,08ch,0dfh	; 45d9
	defb 08fh,09eh,093h,08fh,090h,08ch,0d1h,0f5h	; 45e9

; ===== LOS MENSAJES: donde esta cada texto =====
DATA_mensajes:
; donde empieza cada uno
	defw 00e38h,00e6ah,00e82h,00ea5h,00eddh,00f00h,00f2dh,00f49h	; 45f1
	defw 00f57h,00feah,0100bh,01032h,01052h,010a2h,010bch,010dch	; 4601
	defw 0111fh,0116ch,0117ah,01182h,0118ah,0119eh,011bdh,0120bh	; 4611
	defw 01270h,01296h,012c4h,012edh,012fbh,0131fh,0135bh,01374h	; 4621
	defw 013aah,01403h,0147dh,014c3h,014d6h,01505h,0153bh,0155eh	; 4631
	defw 01581h,01611h,01681h,016f2h,01783h,01792h,017b0h,01866h	; 4641
	defw 0187bh,01889h,01899h,018ach,018bbh,018d0h,01914h,0198eh	; 4651
	defw 01a89h,01ad3h,01ae6h,01b12h,01b4dh,01bc0h,01c3fh,01c4dh	; 4661
	defw 01c6dh,01ceeh,01df4h,01e29h,01e6dh,01e84h,01ec9h,01f4eh	; 4671
	defw 01f60h,01fb8h,01fd5h,02084h,020adh,020c4h,0210dh,0215eh	; 4681
	defw 0217fh,02242h,0228eh,022ach,022bdh,022cch,022dch,022f0h	; 4691
	defw 02304h,02313h,0231eh,0232ch,0233ah,02344h,023c3h,023e4h	; 46a1
	defw 02418h,0243bh,02450h,02498h,024f4h,02527h,0254dh,0258ah	; 46b1
	defw 025a2h,025c4h,0261dh,02654h,0268fh,026aah,026bbh,026c6h	; 46c1
	defw 026dah,0270eh,02742h,02794h,027fch,028abh,028bbh,02986h	; 46d1
	defw 02996h,02a22h,02a68h,02b07h,02b4fh,02bdfh,02c84h,02ca4h	; 46e1
	defw 02d51h,02d75h,02d9ch,02dc5h,02df4h,02e61h,02e66h,02f26h	; 46f1
	defw 02f45h,02f66h,02f80h,02fc9h,0301fh,0305fh,0309ah,03127h	; 4701
	defw 031d2h,03208h,03247h,0325dh,03263h,03267h,0326ch,03272h	; 4711
	defw 03278h,0327eh,03285h,0328bh,032d8h,03362h,033cbh,03483h	; 4721
	defw 0349dh,0349fh,034a2h,034a6h,034bah,034ddh,03553h,0356fh	; 4731
	defw 03583h,035a8h,035c2h,035deh,0361dh,0364ch,036d9h,036e7h	; 4741
	defw 036fch,03765h,037e2h,03929h,03939h,0398eh,039b7h,039d3h	; 4751
	defw 039f5h,03a34h,03ab4h,03b32h,03bd9h,03c2ch,03c55h,03c9bh	; 4761
	defw 03cf4h,03d2ch,03d63h,03d93h,03e06h,03e91h,03eb5h,03ed8h	; 4771
	defw 03f23h,03f54h,03f9eh,03fcdh,03fe8h,04000h,0400dh,04036h	; 4781
	defw 04061h,04063h,04084h,04120h,04145h,04189h,041c9h,04223h	; 4791
	defw 04235h,04245h,0428bh,042d5h,042f3h,04305h,04336h,0437ch	; 47a1
	defw 0445ch,044b1h,04583h,045a9h	; 47b1

; ===== LOS OBJETOS: los textos, con los bits al reves =====
DATA_nombres_de_objetos_0:
; objeto 0: Una antorcha flameante.
	defb 0aah,091h,09eh,0dfh,09eh,091h,08bh,090h,08dh,09ch,097h,09eh,0dfh,099h,093h,09eh	; 47b9
	defb 092h,09ah,09eh,091h,08bh,09ah,0d1h,0f5h	; 47c9
; objeto 1: Una antorcha apagada.
	defb 0aah,091h,09eh,0dfh,09eh,091h,08bh,090h,08dh,09ch,097h,09eh,0dfh,09eh,08fh,09eh	; 47d1
	defb 098h,09eh,09bh,09eh,0d1h,0f5h	; 47e1
; objeto 2: Una petaca.
	defb 0aah,091h,09eh,0dfh,08fh,09ah,08bh,09eh,09ch,09eh,0d1h,0f5h	; 47e7
; objeto 3: 
	defb 0f5h	; 47f3
; objeto 4: Un talismán.
	defb 0aah,091h,0dfh,08bh,09eh,093h,096h,08ch,092h,0eah,091h,0d1h,0f5h	; 47f4
; objeto 5: Un adoquín.
	defb 0aah,091h,0dfh,09eh,09bh,090h,08eh,08ah,0e8h,091h,0d1h,0f5h	; 4801
; objeto 6: Un ank.
	defb 0aah,091h,0dfh,09eh,091h,094h,0d1h,0f5h	; 480d
; objeto 7: Un montón de dinero.
	defb 0aah,091h,0dfh,092h,090h,091h,08bh,0e7h,091h,0dfh,09bh,09ah,0dfh,09bh,096h,091h	; 4815
	defb 09ah,08dh,090h,0d1h,0f5h	; 4825
; objeto 8: Un cartouche.
	defb 0aah,091h,0dfh,09ch,09eh,08dh,08bh,090h,08ah,09ch,097h,09ah,0d1h,0f5h	; 482a
; objeto 9: Fideo.
	defb 0b9h,096h,09bh,09ah,090h,0d1h,0f5h	; 4838
; objeto 10: Un chisquero.
	defb 0aah,091h,0dfh,09ch,097h,096h,08ch,08eh,08ah,09ah,08dh,090h,0d1h,0f5h	; 483f
; objeto 11: Una pala.
	defb 0aah,091h,09eh,0dfh,08fh,09eh,093h,09eh,0d1h,0f5h	; 484d
; objeto 12: Un escarabajo.
	defb 0aah,091h,0dfh,09ah,08ch,09ch,09eh,08dh,09eh,09dh,09eh,095h,090h,0d1h,0f5h	; 4857
; objeto 13: Una botellita de agua paralizadora.
	defb 0aah,091h,09eh,0dfh,09dh,090h,08bh,09ah,093h,093h,096h,08bh,09eh,0dfh,09bh,09ah	; 4866
	defb 0dfh,09eh,098h,08ah,09eh,0dfh,08fh,09eh,08dh,09eh,093h,096h,085h,09eh,09bh,090h	; 4876
	defb 08dh,09eh,0d1h,0f5h	; 4886
; objeto 14: Una cría de vampiro.
	defb 0aah,091h,09eh,0dfh,09ch,08dh,0e8h,09eh,0dfh,09bh,09ah,0dfh,089h,09eh,092h,08fh	; 488a
	defb 096h,08dh,090h,0d1h,0f5h	; 489a
; objeto 15: Un bonito anillo.
	defb 0aah,091h,0dfh,09dh,090h,091h,096h,08bh,090h,0dfh,09eh,091h,096h,093h,093h,090h	; 489f
	defb 0d1h,0f5h	; 48af
; objeto 16: Una espada plateada.
	defb 0aah,091h,09eh,0dfh,09ah,08ch,08fh,09eh,09bh,09eh,0dfh,08fh,093h,09eh,08bh,09ah	; 48b1
	defb 09eh,09bh,09eh,0d1h,0f5h	; 48c1

; ===== LOS OBJETOS: donde esta cada texto =====
DATA_nombres_de_objetos:
; donde empieza cada uno
	defw 047b9h,047d1h,047e7h,047f3h,047f4h,04801h,0480dh,04815h	; 48c6
	defw 0482ah,04838h,0483fh,0484dh,04857h,04866h,0488ah,0489fh	; 48d6
	defw 048b1h	; 48e6

; ===== LAS LOCALIDADES: los textos, con los bits al reves =====
DATA_localidades_0:
; localidad 0: 
	defb 0f5h	; 48e8
; localidad 1: 
	defb 0f5h	; 48e9
; localidad 2: 
	defb 0f5h	; 48ea
; localidad 3: 
	defb 0f5h	; 48eb
; localidad 4: 
	defb 0f5h	; 48ec
; localidad 5: 
	defb 0f5h	; 48ed
; localidad 6: 
	defb 0f5h	; 48ee
; localidad 7: 
	defb 0f5h	; 48ef
; localidad 8: 
	defb 0f5h	; 48f0
; localidad 9: 
	defb 0f5h	; 48f1
; localidad 10: Cesarea es una activa ciudad del Continente Negro, frontera entre la conocida costa y los recónditos reinos del interior. En ella hay gentes
; de todos los tamaños, colores y razas.
	defb 0bch,06eh,06dh,09ah,072h,076h,04ah,072h,02dh,048h,089h,072h,04fh,08ah,09bh,061h	; 48f2
	defb 07fh,0bch,052h,08bh,05eh,070h,075h,0b1h,040h,025h,068h,099h,08dh,052h,08bh,06fh	; 4902
	defb 072h,079h,09ah,07ch,062h,091h,090h,09ch,059h,072h,062h,043h,072h,066h,093h,074h	; 4912
	defb 04bh,09ch,03eh,05bh,08bh,074h,04bh,05eh,051h,07fh,05eh,08bh,06fh,096h,06ah,03ah	; 4922
	defb 0bah,065h,09ah,05fh,072h,041h,066h,098h,070h,08bh,06eh,07dh,02fh,09bh,074h,093h	; 4932
	defb 074h,08bh,049h,09eh,0e5h,051h,068h,062h,093h,06ah,076h,066h,08dh,001h,064h,0d1h	; 4942
	defb 0f5h	; 4952
; localidad 11: El mercado de Cesarea es un hervidero de negocios, tanto legales como no, aunque estos últimos abundan... Un vendedor te sonríe ampliamente.
	defb 0bah,057h,092h,06fh,09ch,073h,07dh,0bch,06eh,06dh,09ah,072h,076h,08ah,065h,097h	; 4953
	defb 06fh,089h,059h,06fh,090h,07dh,091h,040h,090h,04fh,051h,068h,08bh,06ch,08bh,071h	; 4963
	defb 046h,098h,069h,076h,062h,092h,071h,091h,090h,068h,04ch,091h,058h,09ah,07ah,074h	; 4973
	defb 0e6h,093h,048h,092h,074h,053h,04ah,09bh,06ch,063h,03ah,0aah,065h,089h,070h,09bh	; 4983
	defb 056h,06ah,0dfh,075h,08ch,052h,017h,06bh,049h,08fh,093h,096h,049h,070h,055h,0d1h	; 4993
	defb 0f5h	; 49a3
; localidad 12: Llegas a uno de los arrabales que bordean la salida de Cesarea. El centro de la ciudad está hacia el Norte.
	defb 0b3h,046h,098h,077h,072h,04ah,090h,07dh,093h,074h,06dh,08dh,053h,069h,076h,058h	; 49a4
	defb 06bh,09dh,06ah,09bh,09ah,06ch,07ch,08ch,069h,059h,09eh,07dh,0bch,06eh,06dh,09ah	; 49b4
	defb 067h,0dfh,0bah,057h,09ch,079h,090h,07dh,093h,072h,04fh,08ah,09bh,061h,07ah,03ch	; 49c4
	defb 041h,04fh,09eh,07bh,0b1h,06ah,055h,0d1h,0f5h	; 49d4
; localidad 13: Estás en la salida Sur de Cesarea, desde donde parten todas las rutas. Muy lejos, hacia el Sur, se yerguen los legendarios Montes Atlas.
	defb 0bah,043h,0eah,054h,070h,07ch,08ch,069h,059h,072h,0ach,08ah,08dh,07dh,0bch,06eh	; 49dd
	defb 06dh,09ah,09eh,068h,09bh,06eh,09bh,06bh,09bh,052h,09bh,06bh,08fh,06dh,08bh,070h	; 49ed
	defb 0dfh,02fh,09bh,077h,093h,077h,042h,08bh,064h,03ah,029h,066h,046h,095h,051h,068h	; 49fd
	defb 041h,04fh,09eh,07bh,0ach,08ah,08dh,0d3h,078h,086h,06fh,098h,08ah,070h,024h,074h	; 4a0d
	defb 046h,098h,070h,09bh,06dh,096h,074h,0b2h,052h,08bh,076h,0beh,08bh,093h,064h,0d1h	; 4a1d
	defb 0f5h	; 4a2d
; localidad 14: Estás internándote en el macizo del Atlas. La senda es tortuosa. Avanzas entre imponentes montañas y al lado de terribles precipicios.
	defb 0bah,043h,0eah,054h,05eh,08bh,06fh,091h,0eah,091h,01eh,075h,070h,07bh,092h,09eh	; 4a2e
	defb 04fh,085h,090h,07fh,0beh,08bh,093h,064h,03ah,0b3h,072h,08ch,070h,09bh,072h,076h	; 4a3e
	defb 08bh,06ah,05dh,051h,067h,0dfh,0beh,089h,06ch,085h,077h,079h,06bh,096h,018h,052h	; 4a4e
	defb 070h,08bh,076h,092h,052h,039h,0e5h,077h,066h,069h,024h,073h,07dh,08bh,06fh,044h	; 4a5e
	defb 00dh,076h,08fh,04bh,04fh,031h,04fh,051h,0d1h,0f5h	; 4a6e
; localidad 15: En el corazón del Atlas, cerca de la temible región del Cus.
	defb 00fh,07bh,09ch,06ah,001h,03eh,07fh,0beh,08bh,093h,064h,068h,09ch,06fh,033h,07dh	; 4a78
	defb 093h,072h,055h,092h,096h,00dh,06bh,04bh,01fh,03eh,07fh,0bch,08ah,08ch,0d1h,0f5h	; 4a88
; localidad 16: Estas son las puertas de Morona. Se cuenta que nada se volvió a saber de los pocos que lograron entrar, y que nadie salió jamás por ellas...
; vivo.
	defb 0bah,043h,077h,01ch,065h,093h,077h,03dh,06fh,08bh,064h,07dh,0b2h,06ah,052h,067h	; 4a98
	defb 0dfh,0ach,06bh,047h,070h,08bh,072h,058h,06bh,091h,061h,09eh,078h,089h,035h,089h	; 4aa8
	defb 096h,0e7h,0dfh,072h,08ch,053h,06fh,07dh,093h,074h,08fh,090h,09ch,074h,058h,06bh	; 4ab8
	defb 093h,090h,014h,06dh,090h,065h,079h,06dh,068h,066h,058h,06bh,091h,061h,096h,06bh	; 4ac8
	defb 08ch,069h,096h,0e7h,0dfh,095h,049h,0eah,054h,08fh,06ah,0dfh,09ah,05fh,064h,063h	; 4ad8
	defb 03ah,089h,096h,089h,05ah,0f5h	; 4ae8
; localidad 17: En el interior de la caverna solo hay humedad y frío. Huele a rancio, se oyen débiles gemidos y tu espíritu se estremece atemorizado.
	defb 00fh,07bh,05eh,08bh,06fh,096h,06ah,07dh,093h,072h,033h,089h,06fh,091h,072h,08ch	; 4aee
	defb 035h,071h,041h,066h,097h,08ah,092h,056h,061h,0dfh,066h,099h,017h,05ah,0dfh,0b7h	; 4afe
	defb 08ah,032h,06bh,072h,08dh,06ch,04fh,090h,0d3h,078h,090h,086h,070h,0dfh,09bh,0e9h	; 4b0e
	defb 09dh,028h,076h,098h,09ah,092h,059h,074h,066h,05dh,0dfh,06eh,08fh,0e8h,044h,05dh	; 4b1e
	defb 013h,09ah,07ah,04bh,092h,027h,06bh,09eh,055h,092h,06ah,00eh,073h,0d1h,0f5h	; 4b2e
; localidad 18: Penumbra y repugnancia reinan en ésta cámara. Las paredes destilan mugre. Arracimadas en los fétidos rincones alcanzas a ver algunas criatura
; fofas y blanquecinas, cual fetos de quién sabe qué engendros.
	defb 0afh,070h,08ah,02bh,08dh,072h,066h,04bh,03dh,098h,091h,06ch,04fh,072h,04bh,05eh	; 4b3d
	defb 06ch,0dfh,070h,0dfh,0e9h,043h,072h,09ch,0eah,092h,06dh,067h,0dfh,0b3h,077h,08fh	; 4b4d
	defb 06dh,056h,076h,09bh,06eh,048h,093h,06ch,0dfh,019h,098h,04bh,03ah,0beh,01ah,09eh	; 4b5d
	defb 04fh,092h,061h,077h,070h,024h,074h,099h,0e9h,08bh,059h,074h,08dh,05eh,062h,091h	; 4b6d
	defb 076h,069h,09ch,06ch,085h,077h,072h,089h,06fh,0dfh,069h,098h,04ah,077h,09ch,044h	; 4b7d
	defb 09eh,05dh,08dh,072h,099h,004h,077h,066h,00dh,06ch,058h,027h,05eh,064h,068h,047h	; 4b8d
	defb 069h,0dfh,099h,003h,051h,07dh,058h,096h,0e9h,065h,08ch,053h,06bh,058h,0e9h,0dfh	; 4b9d
	defb 070h,098h,070h,09bh,08dh,051h,0d1h,0f5h	; 4bad
; localidad 19: En una zona aún más oscura donde el hedor es insoportable. Sin duda esto es un comedero, ya que por el suelo hay varios animales degollados
; sobre los cuales yacen grotescos seres vampirescos que sorben ávidamente su sangre.
	defb 0bah,065h,04ah,072h,085h,052h,072h,09eh,0e6h,065h,092h,0eah,054h,051h,047h,08dh	; 4bb5
	defb 072h,09bh,052h,09bh,09ah,07bh,097h,056h,06ah,0dfh,076h,05eh,01ch,08fh,06ah,08bh	; 4bc5
	defb 053h,046h,03ah,0ach,096h,065h,09bh,08ah,09bh,09eh,07ah,071h,076h,08ah,065h,062h	; 4bd5
	defb 092h,056h,06fh,090h,068h,086h,072h,058h,06bh,08fh,06ah,07bh,03fh,032h,071h,041h	; 4be5
	defb 066h,089h,06dh,096h,074h,06ch,096h,092h,069h,076h,09bh,040h,090h,05fh,061h,074h	; 4bf5
	defb 01ch,09dh,08dh,06bh,093h,074h,047h,069h,076h,086h,02dh,070h,0dfh,098h,025h,08bh	; 4c05
	defb 06eh,09ch,074h,08ch,06fh,076h,089h,049h,08fh,04eh,06eh,09ch,074h,058h,06bh,08ch	; 4c15
	defb 06ah,09dh,070h,0dfh,0eah,089h,059h,049h,070h,075h,03fh,013h,06ch,098h,04bh,0d1h	; 4c25
	defb 0f5h	; 4c35
; localidad 20: Estás en la guarida del jefe de ésta sangrienta pocilga. 
	defb 0bah,043h,0eah,054h,070h,07ch,098h,08ah,06dh,059h,09eh,07fh,095h,09ah,099h,09ah	; 4c36
	defb 07dh,0e9h,043h,072h,08ch,06ch,098h,044h,070h,08bh,072h,08fh,090h,04fh,093h,098h	; 4c46
	defb 067h,0dfh,0f5h	; 4c56
; localidad 21: Esta zona parece un poco más limpia. Un cristal central parte en dos la estancia. Tras el, contemplas asombrado al enano Maluva lanzarte un
; hacha que rebota contra el cristal...(¿?)
	defb 0bah,043h,072h,085h,052h,072h,08fh,06dh,027h,06bh,08ah,065h,08fh,090h,09ch,071h	; 4c59
	defb 092h,0eah,054h,093h,096h,092h,031h,067h,0dfh,0aah,065h,09ch,044h,043h,069h,00ah	; 4c69
	defb 079h,069h,0dfh,08fh,06dh,075h,070h,0dfh,09bh,051h,07ch,06eh,08bh,06ch,04fh,067h	; 4c79
	defb 0dfh,0abh,08dh,077h,032h,068h,062h,091h,055h,018h,093h,077h,064h,03bh,09dh,08dh	; 4c89
	defb 073h,0dfh,069h,0dfh,070h,06ch,071h,0b2h,069h,08ah,089h,072h,093h,06ch,085h,06dh	; 4c99
	defb 075h,08ah,065h,041h,04dh,072h,058h,06bh,04bh,09dh,090h,08bh,072h,062h,091h,05ch	; 4ca9
	defb 09eh,07bh,09ch,044h,043h,069h,063h,0d1h,0d7h,0edh,0c0h,0d6h,0f5h	; 4cb9
; localidad 22: Esperando la próxima víctima del desierto, un buitre mira hacia el Sur.
	defb 008h,08fh,06fh,06ch,01eh,07ch,08fh,08dh,0e7h,087h,096h,092h,072h,089h,0e8h,09ch	; 4cc6
	defb 048h,092h,09eh,07fh,09bh,06eh,096h,06fh,02fh,068h,08ah,065h,09dh,08ah,096h,05ch	; 4cd6
	defb 06bh,092h,04eh,072h,041h,04fh,09eh,07bh,0ach,08ah,08dh,0d1h,0f5h	; 4ce6
; localidad 23: Soportando estoicamente la mordedura del Sol, un escorpión se escurre hacia el Este.
	defb 0ach,090h,08fh,06ah,08bh,06ch,01eh,07ah,090h,037h,049h,070h,055h,07ch,092h,06ah	; 4cf3
	defb 09bh,056h,08ah,08dh,09eh,07fh,0ach,035h,068h,08ah,065h,06eh,09ch,06ah,031h,03eh	; 4d03
	defb 078h,06eh,047h,01ah,06bh,041h,04fh,09eh,07bh,008h,055h,0d1h,0f5h	; 4d13
; localidad 24: Un pajarito vuela hacia el Norte huyendo de los ardores desérticos.
	defb 0aah,065h,08fh,045h,06dh,006h,071h,089h,08ah,032h,072h,041h,04fh,09eh,07bh,0b1h	; 4d20
	defb 06ah,075h,097h,08ah,086h,070h,01eh,07dh,093h,074h,06dh,09bh,06ah,076h,09bh,06eh	; 4d30
	defb 0e9h,08dh,048h,062h,08ch,0d1h,0f5h	; 4d40
; localidad 25: Sientes el peso agobiante del terrible Sol africano.
	defb 0ach,096h,070h,08bh,06eh,07bh,08fh,06eh,071h,038h,090h,09dh,096h,06ch,055h,07fh	; 4d47
	defb 08bh,06fh,044h,00dh,06bh,0ach,090h,057h,021h,044h,09ch,06ch,05ah,0f5h	; 4d57
; localidad 26: El calor hace reverberar el horizonte, desdibujando sus límites.
	defb 0bah,057h,09ch,069h,06ah,0dfh,041h,09ch,06bh,04bh,089h,06fh,09dh,06fh,06dh,07bh	; 4d65
	defb 097h,06ah,00eh,052h,055h,068h,09bh,06eh,05bh,09dh,08ah,095h,06ch,09bh,071h,03fh	; 4d75
	defb 054h,093h,0e8h,092h,006h,06eh,0d1h,0f5h	; 4d85
; localidad 27: La ardiente arena hace que tus pasos sean cada vez más lentos.
	defb 0b3h,072h,06dh,05bh,070h,075h,06dh,070h,072h,041h,09ch,06bh,058h,06bh,05dh,054h	; 4d8d
	defb 08fh,064h,074h,08ch,09ah,06ch,00ah,061h,072h,089h,034h,00ch,0eah,054h,093h,070h	; 4d9d
	defb 08bh,051h,0d1h,0f5h	; 4dad
; localidad 28: Continúas vagando por este mar de ondulantes dunas.
	defb 0bch,052h,08bh,05eh,0e6h,077h,089h,038h,06ch,09bh,071h,08fh,06ah,07ah,06bh,092h	; 4db1
	defb 06dh,07dh,052h,09bh,08ah,093h,06ch,08bh,076h,09bh,04ah,064h,0d1h,0f5h	; 4dc1
; localidad 29: El silencio mortal de este desolado panorama es roto únicamente por el sonido de tus cansinos pasos.
	defb 0bah,057h,08ch,028h,070h,04fh,071h,092h,06ah,08bh,069h,07dh,06eh,075h,09bh,06eh	; 4dcf
	defb 035h,073h,0dfh,08fh,06ch,06ah,049h,072h,076h,025h,08bh,071h,0e6h,091h,037h,049h	; 4ddf
	defb 070h,075h,08fh,06ah,07bh,08ch,052h,059h,090h,07dh,05dh,054h,09ch,06ch,08ch,05eh	; 4def
	defb 074h,08fh,064h,051h,0d1h,0f5h	; 4dff
; localidad 30: Te detienes en lo alto de una duna, miras a tu alrededor y te das cuenta, con sorpresa, de que estás algo perdidillo.
	defb 0abh,06bh,09bh,09ah,048h,070h,076h,070h,024h,071h,069h,02fh,07dh,04ah,072h,09bh	; 4e05
	defb 04ah,09eh,068h,092h,04eh,077h,072h,05dh,0dfh,069h,08dh,056h,056h,06ah,0dfh,066h	; 4e15
	defb 075h,09bh,077h,047h,070h,039h,068h,062h,065h,08ch,06ah,08fh,08dh,06eh,09eh,0d3h	; 4e25
	defb 07dh,058h,09ah,07ah,0eah,054h,069h,098h,071h,08fh,06fh,05bh,05bh,05fh,05ah,0f5h	; 4e35
; localidad 31: Desde abajo de la misma duna de marras, oteas a tu alrededor, y observas, ya sin asombro, que estás muy, pero que muy, perdido.
	defb 0bbh,06eh,09bh,06bh,053h,045h,090h,07dh,093h,072h,092h,01bh,092h,072h,09bh,04ah	; 4e45
	defb 09eh,07dh,092h,06dh,08dh,064h,068h,090h,055h,077h,072h,05dh,0dfh,069h,08dh,056h	; 4e55
	defb 056h,06ah,068h,066h,090h,09dh,08ch,06fh,089h,064h,068h,086h,072h,005h,065h,064h	; 4e65
	defb 03bh,09dh,025h,068h,058h,09ah,07ah,0eah,054h,019h,086h,068h,08fh,06fh,071h,058h	; 4e75
	defb 06bh,019h,086h,068h,08fh,06fh,05bh,09bh,05ah,0f5h	; 4e85
; localidad 32: Estás abandonando toda traza de la poca civilización de la zona para internarte en el proceloso Sahara. Hacia el Este, a varias jornadas está
; Egipto.
	defb 0bah,043h,0eah,054h,053h,06ch,09bh,052h,06ch,09bh,071h,02fh,09bh,072h,05ch,001h	; 4e8f
	defb 09eh,07dh,093h,072h,08fh,090h,09ch,072h,04fh,089h,028h,00eh,09eh,04fh,03eh,07dh	; 4e9f
	defb 093h,072h,085h,052h,072h,08fh,06dh,072h,05eh,08bh,06fh,091h,06dh,075h,070h,07bh	; 4eaf
	defb 08fh,025h,09ch,032h,051h,071h,0ach,09eh,097h,06dh,067h,0dfh,0b7h,09eh,04fh,09eh	; 4ebf
	defb 07bh,008h,055h,068h,072h,089h,06dh,096h,077h,095h,06ah,091h,061h,064h,07ah,03ch	; 4ecf
	defb 0bah,01fh,08fh,08bh,05ah,0f5h	; 4edf
; localidad 33: Alejandría, situada en el delta del Padre Nilo, es la puerta de entrada al milenario Egipto.
	defb 0beh,046h,095h,06ch,09bh,017h,09eh,068h,005h,05dh,061h,072h,070h,07bh,09bh,032h	; 4ee5
	defb 039h,07fh,0afh,061h,08dh,06bh,0b1h,028h,090h,068h,06eh,07ch,03dh,06fh,039h,07dh	; 4ef5
	defb 079h,061h,072h,069h,00ch,028h,070h,06dh,096h,071h,0bah,01fh,08fh,08bh,05ah,0f5h	; 4f05
; localidad 34: El mercado de Alejandría ofrece la típica mezcla de traficantes honrados amalgamados con toda clase de buscavidas.
	defb 0bah,057h,092h,06fh,09ch,073h,07dh,0beh,046h,095h,06ch,09bh,017h,072h,004h,04bh	; 4f15
	defb 09ch,09ah,07ch,08bh,0e8h,08fh,037h,072h,092h,034h,09ch,093h,09eh,07dh,05ch,021h	; 4f25
	defb 037h,06ch,08bh,076h,097h,052h,08dh,061h,074h,049h,069h,098h,049h,061h,074h,062h	; 4f35
	defb 065h,02fh,09bh,072h,09ch,093h,064h,09ah,07dh,09dh,08ah,08ch,033h,089h,059h,064h	; 4f45
	defb 0d1h,0f5h	; 4f55
; localidad 35: Jabato, desde éstas piedras veinte siglos de historia te contemplan. Estás ante la maravilla del mundo: Las pirámides.
	defb 0b5h,053h,050h,090h,068h,09bh,06eh,09bh,06bh,0e9h,043h,077h,031h,056h,08dh,077h	; 4f57
	defb 089h,09ah,05eh,075h,005h,098h,093h,051h,07dh,097h,096h,043h,06ah,096h,072h,075h	; 4f67
	defb 062h,091h,055h,018h,093h,06ch,03ah,0bah,043h,0eah,054h,06ch,055h,07ch,092h,06dh	; 4f77
	defb 020h,096h,05fh,09eh,07fh,092h,04ah,01eh,0c5h,0dfh,0b3h,077h,08fh,04eh,0eah,092h	; 4f87
	defb 059h,06eh,0d1h,0f5h	; 4f97
; localidad 36: El interior del gran mausoleo de Keops está lleno de pasajes, corredores y túneles de ventilación.
	defb 0bah,057h,05eh,08bh,06fh,096h,06ah,07fh,014h,06ch,00ch,04ch,01ch,046h,090h,07dh	; 4f9b
	defb 0b4h,09ah,090h,08fh,08ch,07ah,03ch,05fh,070h,090h,07dh,08fh,064h,045h,06eh,068h	; 4fab
	defb 09ch,06ah,08dh,056h,06ah,076h,066h,011h,091h,032h,06eh,07dh,089h,070h,048h,093h	; 4fbb
	defb 09eh,04fh,03eh,0d1h,0f5h	; 4fcb
; localidad 37: El interior del gran mausoleo de Keops está lleno de corredores, pasajes y túneles de ventilación.
	defb 0bah,057h,05eh,08bh,06fh,096h,06ah,07fh,014h,06ch,00ch,04ch,01ch,046h,090h,07dh	; 4fd0
	defb 0b4h,09ah,090h,08fh,08ch,07ah,03ch,05fh,070h,090h,07dh,09ch,06ah,08dh,056h,06ah	; 4fe0
	defb 06eh,068h,08fh,064h,045h,076h,066h,011h,091h,032h,06eh,07dh,089h,070h,048h,093h	; 4ff0
	defb 09eh,04fh,03eh,0d1h,0f5h	; 5000
; localidad 38: El interior del gran mausoleo de Keops está lleno de túneles de ventilación, corredores y pasajes.
	defb 0bah,057h,05eh,08bh,06fh,096h,06ah,07fh,014h,06ch,00ch,04ch,01ch,046h,090h,07dh	; 5005
	defb 0b4h,09ah,090h,08fh,08ch,07ah,03ch,05fh,070h,090h,07dh,011h,091h,032h,06eh,07dh	; 5015
	defb 089h,070h,048h,093h,09eh,04fh,03eh,068h,09ch,06ah,08dh,056h,06ah,076h,066h,08fh	; 5025
	defb 064h,045h,06eh,0d1h,0f5h	; 5035
; localidad 39: Dentro de la tumba del Rey Niño: Tut-ank-ammón y al lado de su inviolado sarcófago.
	defb 0bbh,079h,090h,07dh,093h,072h,05dh,02bh,09eh,07fh,010h,066h,0b1h,096h,0e5h,090h	; 503a
	defb 0c5h,0dfh,002h,08bh,0d2h,06ch,094h,0d2h,049h,092h,0e7h,065h,066h,069h,024h,073h	; 504a
	defb 07dh,03fh,0dfh,05eh,089h,096h,035h,073h,013h,06dh,09ch,0e7h,099h,038h,05ah,0f5h	; 505a
; localidad 40: Los faraones solían hacer contruir tumbas falsas para despistar a los depredadores humanos. Has encontrado una de ellas.
	defb 0b3h,074h,099h,06dh,09eh,052h,076h,08ch,035h,0e8h,06ch,0dfh,041h,09ch,06fh,0dfh	; 506a
	defb 062h,091h,05ch,08ah,04eh,0dfh,05dh,02bh,077h,099h,069h,08ch,077h,08fh,06dh,072h	; 507a
	defb 09bh,06eh,031h,043h,06dh,0dfh,072h,093h,074h,09bh,036h,08dh,056h,073h,08dh,076h	; 508a
	defb 097h,08ah,092h,06ch,051h,03ah,0b7h,077h,070h,062h,091h,05ch,073h,0dfh,04ah,09eh	; 509a
	defb 07dh,09ah,05fh,064h,0d1h,0f5h	; 50aa
; localidad 41: Estás junto a la tumba de un Real Faraón. Solo el catafalco queda de las muchas ofrendas que lo acompañaron en su viaje a la otra vida.
	defb 0bah,043h,0eah,054h,095h,04ah,08bh,071h,09eh,07ch,05dh,02bh,09eh,07dh,08ah,065h	; 50b0
	defb 010h,069h,0dfh,0b9h,06dh,09eh,03eh,03ah,0ach,035h,090h,07bh,09ch,050h,021h,069h	; 50c0
	defb 09ch,071h,058h,056h,09eh,07dh,093h,077h,019h,04dh,077h,004h,08dh,070h,09bh,077h	; 50d0
	defb 058h,06bh,093h,071h,09eh,062h,018h,09eh,0e5h,06dh,090h,065h,070h,0dfh,03fh,0dfh	; 50e0
	defb 089h,096h,045h,06bh,09eh,07ch,090h,05ch,072h,089h,059h,067h,0f5h	; 50f0
; localidad 42: Junto a la gigantesca Esfinge, símbolo de todo lo extraño e inescrutable del eterno Egipto.
	defb 0b5h,04ah,08bh,071h,09eh,07ch,01fh,098h,06ch,08bh,06eh,09ch,072h,008h,099h,05eh	; 50fd
	defb 098h,09ah,068h,08ch,0e8h,02bh,035h,090h,07dh,02fh,09bh,071h,093h,071h,09ah,087h	; 510d
	defb 05ch,09eh,0e5h,071h,06bh,05eh,06eh,09ch,042h,08bh,053h,046h,07fh,003h,06fh,091h	; 511d
	defb 071h,0bah,01fh,08fh,08bh,05ah,0f5h	; 512d
; localidad 43: En una tienda Tuareg, los feroces pobladores del desierto. Hoy los desertícolas tienen ganas de bailar y entonan muy desafinadas
; cancioncillas.
	defb 0bah,065h,04ah,072h,048h,070h,09bh,072h,002h,06dh,040h,068h,093h,074h,099h,06fh	; 5134
	defb 090h,09ch,076h,08fh,090h,00dh,073h,08dh,06eh,07fh,09bh,06eh,096h,06fh,08bh,05ah	; 5144
	defb 0dfh,0b7h,090h,066h,093h,074h,09bh,06eh,06fh,08bh,0e8h,062h,093h,077h,048h,070h	; 5154
	defb 070h,0dfh,098h,06ch,064h,07dh,09dh,09eh,028h,06dh,0dfh,066h,070h,08bh,052h,06ch	; 5164
	defb 0dfh,019h,066h,09bh,06eh,021h,05eh,061h,077h,09ch,06ch,04fh,052h,04fh,05fh,064h	; 5174
	defb 0d1h,0f5h	; 5184
; localidad 44: Otra vez el inmisericorde desierto. Pero ésta vez la pobre vegetación es un pelín mas verde y fresca, como si el agua estuviese cerca.
	defb 0b0h,05ch,072h,089h,034h,07bh,05eh,092h,01bh,06fh,037h,06ah,09bh,06bh,09bh,06eh	; 5186
	defb 096h,06fh,08bh,05ah,0dfh,0afh,06fh,071h,0e9h,043h,072h,089h,034h,07ch,08fh,090h	; 5196
	defb 09dh,08dh,06bh,089h,040h,09ah,039h,04fh,0e7h,065h,076h,08ah,065h,08fh,032h,0e8h	; 51a6
	defb 065h,092h,077h,089h,06fh,09bh,06bh,066h,099h,08dh,06eh,033h,068h,062h,092h,071h	; 51b6
	defb 005h,07bh,038h,08ah,09eh,07ah,08ah,089h,096h,06eh,06bh,09ch,06fh,09ch,067h,0f5h	; 51c6
; localidad 45: Frente al rio Padre Nilo, lozano caudal vital para Egipto y fuente de su economía y comunicaciones.
	defb 0b9h,08dh,070h,075h,069h,0dfh,044h,071h,0afh,061h,08dh,06bh,0b1h,028h,090h,068h	; 51d6
	defb 093h,090h,085h,06ch,071h,09ch,04ch,09bh,069h,0dfh,089h,006h,069h,0dfh,08fh,06dh	; 51e6
	defb 072h,0bah,01fh,08fh,08bh,071h,066h,099h,08ah,070h,055h,07dh,03fh,0dfh,09ah,062h	; 51f6
	defb 091h,03bh,0e8h,072h,066h,062h,092h,04ah,037h,09eh,04fh,052h,06eh,0d1h,0f5h	; 5206
; localidad 46: El Valle de los Reyes, ya en el Alto Egipto y cerca de Tebas. Lugar de entierro de los faraones durante medio milenio.
	defb 0bah,057h,0a9h,069h,046h,07dh,093h,074h,010h,086h,06eh,068h,086h,072h,070h,07bh	; 5215
	defb 0beh,093h,08bh,071h,0bah,01fh,08fh,08bh,071h,066h,09ch,06fh,033h,07dh,0abh,02ah	; 5225
	defb 064h,03ah,0b3h,00bh,06dh,07dh,070h,048h,06fh,025h,07dh,093h,074h,099h,06dh,09eh	; 5235
	defb 052h,076h,09bh,08ah,08dh,06ch,075h,092h,09ah,05bh,071h,092h,028h,070h,096h,05ah	; 5245
	defb 0f5h	; 5255
; localidad 47: Em otro de los agrestes parajes del Valle de los Reyes, que puede tenga mucho de reyes, pero poco de valle. Es un horrendo peladero rocoso.
	defb 0bah,092h,0dfh,090h,05ch,090h,07dh,093h,074h,038h,08dh,06eh,08bh,076h,08fh,06dh	; 5256
	defb 045h,06eh,07fh,0a9h,069h,046h,07dh,093h,074h,010h,086h,06eh,068h,058h,06bh,03dh	; 5266
	defb 056h,06bh,08bh,070h,098h,072h,019h,04dh,090h,07dh,04bh,086h,06eh,068h,08fh,06fh	; 5276
	defb 071h,08fh,090h,062h,07dh,089h,069h,046h,03ah,0bah,054h,08ah,065h,097h,06ah,08dh	; 5286
	defb 070h,09bh,071h,08fh,032h,061h,06fh,071h,025h,062h,08ch,05ah,0f5h	; 5296
; localidad 48: Has encontrado la entrada a la tumba de Tut-ank-ammón, faraoncito de la XVIII dinastía.
	defb 0b7h,077h,070h,062h,091h,05ch,073h,07ch,079h,061h,072h,09eh,07ch,05dh,02bh,09eh	; 52a3
	defb 07dh,002h,08bh,0d2h,06ch,094h,0d2h,049h,092h,03eh,068h,099h,06dh,09eh,052h,04fh	; 52b3
	defb 02fh,07dh,093h,072h,0a7h,0a9h,0b6h,0b6h,0b6h,0dfh,09bh,05eh,064h,08bh,0e8h,067h	; 52c3
	defb 0f5h	; 52d3
; localidad 49: El interior del gran mausoleo de Keops está lleno de túneles de ventilación, pasajes y corredores.
	defb 0bah,057h,05eh,08bh,06fh,096h,06ah,07fh,014h,06ch,00ch,04ch,01ch,046h,090h,07dh	; 52d4
	defb 0b4h,09ah,090h,08fh,08ch,07ah,03ch,05fh,070h,090h,07dh,011h,091h,032h,06eh,07dh	; 52e4
	defb 089h,070h,048h,093h,09eh,04fh,03eh,068h,08fh,064h,045h,076h,066h,09ch,06ah,08dh	; 52f4
	defb 056h,06ah,06eh,0d1h,0f5h	; 5304
; localidad 50: Estás en Deir-el-Bahori, frente a la entrada al grandioso templo de la Reina Hatshepsut. Por fín descubres el Nido Madre de la vil secta
; Kepher.
	defb 0bah,043h,0eah,054h,070h,0dfh,0bbh,09ah,04eh,0d2h,032h,0d2h,0bdh,09eh,097h,06ah	; 5309
	defb 096h,068h,099h,08dh,070h,075h,09eh,07ch,079h,061h,072h,069h,0dfh,014h,06ch,05bh	; 5319
	defb 051h,071h,055h,018h,093h,090h,07dh,093h,072h,010h,05eh,072h,0b7h,050h,08ch,097h	; 5329
	defb 036h,03fh,08bh,03ah,0afh,06ah,0dfh,099h,0e8h,065h,09bh,06eh,047h,09dh,08dh,06eh	; 5339
	defb 07bh,0b1h,059h,071h,0b2h,061h,04bh,07dh,093h,072h,089h,096h,057h,08ch,027h,08bh	; 5349
	defb 072h,0b4h,036h,097h,06fh,0d1h,0f5h	; 5359
; localidad 51: En un largo y tenebroso pasillo apretado entre dos salas hipóstilas.
	defb 0bah,065h,08ah,065h,093h,06dh,098h,071h,066h,08bh,070h,02ah,08dh,051h,071h,08fh	; 5360
	defb 064h,096h,05fh,071h,09eh,08fh,04bh,08bh,073h,0dfh,079h,06bh,09bh,074h,08ch,069h	; 5370
	defb 077h,097h,096h,08fh,0e7h,08ch,048h,093h,064h,0d1h,0f5h	; 5380
; localidad 52: 
	defb 0f5h	; 538b
; localidad 53: 
	defb 0f5h	; 538c
; localidad 54: 
	defb 0f5h	; 538d
; localidad 55: 
	defb 0f5h	; 538e

; ===== LAS LOCALIDADES: donde esta cada texto =====
DATA_localidades:
; donde empieza cada uno
	defw 048e8h,048e9h,048eah,048ebh,048ech,048edh,048eeh,048efh	; 538f
	defw 048f0h,048f1h,048f2h,04953h,049a4h,049ddh,04a2eh,04a78h	; 539f
	defw 04a98h,04aeeh,04b3dh,04bb5h,04c36h,04c59h,04cc6h,04cf3h	; 53af
	defw 04d20h,04d47h,04d65h,04d8dh,04db1h,04dcfh,04e05h,04e45h	; 53bf
	defw 04e8fh,04ee5h,04f15h,04f57h,04f9bh,04fd0h,05005h,0503ah	; 53cf
	defw 0506ah,050b0h,050fdh,05134h,05186h,051d6h,05215h,05256h	; 53df
	defw 052a3h,052d4h,05309h,05360h,0538bh,0538ch,0538dh,0538eh	; 53ef
; desde 0: nada
	defb 0ffh	; 53ff
; desde 1: nada
	defb 0ffh	; 5400
; desde 2: nada
	defb 0ffh	; 5401
; desde 3: nada
	defb 0ffh	; 5402
; desde 4: nada
	defb 0ffh	; 5403
; desde 5: nada
	defb 0ffh	; 5404
; desde 6: nada
	defb 0ffh	; 5405
; desde 7: nada
	defb 0ffh	; 5406
; desde 8: nada
	defb 0ffh	; 5407
; desde 9: nada
	defb 0ffh	; 5408
; desde 10: S a 12, DEREC a 11
	defb 002h,00ch,003h,00bh,0ffh	; 5409
; desde 11: IZQUI a 10
	defb 004h,00ah,0ffh	; 540e
; desde 12: ADELA a 10, S a 13
	defb 001h,00ah,002h,00dh,0ffh	; 5411
; desde 13: ADELA a 12, S a 32
	defb 001h,00ch,002h,020h,0ffh	; 5416
; desde 14: ADELA a 32, DEREC a 15
	defb 001h,020h,003h,00fh,0ffh	; 541b
; desde 15: IZQUI a 14, DEREC a 16
	defb 004h,00eh,003h,010h,0ffh	; 5420
; desde 16: IZQUI a 15, ENTRA a 17
	defb 004h,00fh,007h,011h,0ffh	; 5425
; desde 17: SALGO a 16, DEREC a 21, S a 18
	defb 008h,010h,003h,015h,002h,012h,0ffh	; 542a
; desde 18: ADELA a 17, DEREC a 19
	defb 001h,011h,003h,013h,0ffh	; 5431
; desde 19: ADELA a 21, S a 20, IZQUI a 18
	defb 001h,015h,002h,014h,004h,012h,0ffh	; 5436
; desde 20: ADELA a 19
	defb 001h,013h,0ffh	; 543d
; desde 21: IZQUI a 17, S a 19
	defb 004h,011h,002h,013h,0ffh	; 5440
; desde 22: ADELA a 25, S a 30, DEREC a 30, IZQUI a 32
	defb 001h,019h,002h,01eh,003h,01eh,004h,020h,0ffh	; 5445
; desde 23: ADELA a 23, S a 26, DEREC a 27, IZQUI a 30
	defb 001h,017h,002h,01ah,003h,01bh,004h,01eh,0ffh	; 544e
; desde 24: ADELA a 28, S a 30, DEREC a 30, IZQUI a 27
	defb 001h,01ch,002h,01eh,003h,01eh,004h,01bh,0ffh	; 5457
; desde 25: ADELA a 26, S a 22, DEREC a 30, IZQUI a 30
	defb 001h,01ah,002h,016h,003h,01eh,004h,01eh,0ffh	; 5460
; desde 26: ADELA a 23, S a 25, DEREC a 30, IZQUI a 30
	defb 001h,017h,002h,019h,003h,01eh,004h,01eh,0ffh	; 5469
; desde 27: ADELA a 30, S a 30, DEREC a 24, IZQUI a 23
	defb 001h,01eh,002h,01eh,003h,018h,004h,017h,0ffh	; 5472
; desde 28: ADELA a 29, S a 24, DEREC a 30, IZQUI a 30
	defb 001h,01dh,002h,018h,003h,01eh,004h,01eh,0ffh	; 547b
; desde 29: ADELA a 33, S a 28, DEREC a 33, IZQUI a 30
	defb 001h,021h,002h,01ch,003h,021h,004h,01eh,0ffh	; 5484
; desde 30: ADELA a 31, S a 31, DEREC a 31, IZQUI a 31
	defb 001h,01fh,002h,01fh,003h,01fh,004h,01fh,0ffh	; 548d
; desde 31: ADELA a 30, S a 32, DEREC a 30, IZQUI a 32
	defb 001h,01eh,002h,020h,003h,01eh,004h,020h,0ffh	; 5496
; desde 32: ADELA a 13, S a 14, DEREC a 22
	defb 001h,00dh,002h,00eh,003h,016h,0ffh	; 549f
; desde 33: IZQUI a 29, ADELA a 29, S a 34
	defb 004h,01dh,001h,01dh,002h,022h,0ffh	; 54a6
; desde 34: ADELA a 33
	defb 001h,021h,0ffh	; 54ad
; desde 35: ADELA a 34, ENTRA a 36, DEREC a 42, IZQUI a 44
	defb 001h,022h,007h,024h,003h,02ah,004h,02ch,0ffh	; 54b0
; desde 36: SALGO a 35, DEREC a 37, IZQUI a 37
	defb 008h,023h,003h,025h,004h,025h,0ffh	; 54b9
; desde 37: IZQUI a 36, DEREC a 36, ABAJO a 38
	defb 004h,024h,003h,024h,006h,026h,0ffh	; 54c0
; desde 38: ARRIB a 37, ABAJO a 40, DEREC a 49, IZQUI a 49
	defb 005h,025h,006h,028h,003h,031h,004h,031h,0ffh	; 54c7
; desde 39: SALGO a 48
	defb 008h,030h,0ffh	; 54d0
; desde 40: ARRIB a 38
	defb 005h,026h,0ffh	; 54d3
; desde 41: ARRIB a 49
	defb 005h,031h,0ffh	; 54d6
; desde 42: DEREC a 43, IZQUI a 35
	defb 003h,02bh,004h,023h,0ffh	; 54d9
; desde 43: IZQUI a 42
	defb 004h,02ah,0ffh	; 54de
; desde 44: DEREC a 35, S a 45
	defb 003h,023h,002h,02dh,0ffh	; 54e1
; desde 45: ADELA a 44, ARRIB a 46
	defb 001h,02ch,005h,02eh,0ffh	; 54e6
; desde 46: DEREC a 47, ABAJO a 48, ARRIB a 45
	defb 003h,02fh,006h,030h,005h,02dh,0ffh	; 54eb
; desde 47: IZQUI a 46, DEREC a 50
	defb 004h,02eh,003h,032h,0ffh	; 54f2
; desde 48: ARRIB a 46, ENTRA a 39
	defb 005h,02eh,007h,027h,0ffh	; 54f7
; desde 49: DEREC a 38, IZQUI a 38, ABAJO a 41
	defb 003h,026h,004h,026h,006h,029h,0ffh	; 54fc
; desde 50: ADELA a 47, ENTRA a 51
	defb 001h,02fh,007h,033h,0ffh	; 5503
; desde 51: SALGO a 50, ABAJO a 52
	defb 008h,032h,006h,034h,0ffh	; 5508
; desde 52: ARRIB a 51
	defb 005h,033h,0ffh	; 550d
; desde 53: nada
	defb 0ffh	; 5510
; desde 54: nada
	defb 0ffh	; 5511
; desde 55: nada
	defb 0ffh	; 5512

; ===== LAS CONEXIONES: palabra y localidad =====
DATA_conexiones:
; donde empieza la de cada localidad
	defw 053ffh,05400h,05401h,05402h,05403h,05404h,05405h,05406h	; 5513
	defw 05407h,05408h,05409h,0540eh,05411h,05416h,0541bh,05420h	; 5523
	defw 05425h,0542ah,05431h,05436h,0543dh,05440h,05445h,0544eh	; 5533
	defw 05457h,05460h,05469h,05472h,0547bh,05484h,0548dh,05496h	; 5543
	defw 0549fh,054a6h,054adh,054b0h,054b9h,054c0h,054c7h,054d0h	; 5553
	defw 054d3h,054d6h,054d9h,054deh,054e1h,054e6h,054ebh,054f2h	; 5563
	defw 054f7h,054fch,05503h,05508h,0550dh,05510h,05511h,05512h	; 5573

; ===== EL NOMBRE Y EL ADJETIVO DE CADA OBJETO =====
DATA_palabras_de_objetos:
	defb 032h,0ffh	; 5583
	defb 032h,0ffh	; 5585
	defb 033h,0ffh	; 5587
	defb 0ffh,0ffh	; 5589
	defb 038h,0ffh	; 558b
	defb 065h,0ffh	; 558d
	defb 069h,0ffh	; 558f
	defb 043h,0ffh	; 5591
	defb 078h,0ffh	; 5593
	defb 0ffh,0ffh	; 5595
	defb 048h,0ffh	; 5597
	defb 079h,0ffh	; 5599
	defb 077h,0ffh	; 559b
	defb 07bh,0ffh	; 559d
	defb 06dh,0ffh	; 559f
	defb 04fh,0ffh	; 55a1
	defb 087h,0ffh	; 55a3

; ===== LO QUE PESA: bit 6, guarda cosas; bit 7, se puede poner =====
DATA_pesos:
	defb 009h,009h,045h,004h,086h,014h,005h,005h,014h,045h,003h,014h,005h,003h,007h,082h	; 55a5
	defb 014h	; 55b5

; ===== DONDE EMPIEZA CADA OBJETO: 252 en ninguna parte, 253 puesto, 254 encima =====
DATA_donde_empiezan:
; 0 Una antorcha flameante.: en ninguna parte
; 1 Una antorcha apagada.: encima
; 2 Una petaca.: encima
; 3 : en ninguna parte
; 4 Un talismán.: puesto
; 5 Un adoquín.: en ninguna parte
; 6 Un ank.: en ninguna parte
; 7 Un montón de dinero.: 9
; 8 Un cartouche.: en ninguna parte
; 9 Fideo.: en ninguna parte
; 10 Un chisquero.: en ninguna parte
; 11 Una pala.: en ninguna parte
; 12 Un escarabajo.: en ninguna parte
; 13 Una botellita de agua paralizadora.: en ninguna parte
; 14 Una cría de vampiro.: 18
; 15 Un bonito anillo.: en ninguna parte
; 16 Una espada plateada.: en ninguna parte
	defb 0fch,0feh,0feh,0fch,0fdh,0fch,0fch,009h,0fch,0fch,0fch,0fch,0fch,0fch,012h,0fch	; 55b6
	defb 0fch,0ffh	; 55c6
; 0, _ _: CLS
	defb 01dh,0ffh	; 55c8
; 0, ACABA _: QUIT; TURNS; END
	defb 014h,01bh,015h,0ffh	; 55ca
; 0, ACABA _: DESC
	defb 013h,0ffh	; 55ce
; 0, _ INEXE: ZERO 251; NOUN2 133; PROCESS 20
	defb 00bh,0fbh,045h,085h,04bh,014h,0ffh	; 55d0
; 0, _ INEXE: ZERO 251; NOUN2 137; SET 253; PROCESS 20
	defb 00bh,0fbh,045h,089h,02fh,0fdh,04bh,014h,0ffh	; 55d7
; 0, _ _: ZERO 251; DESC
	defb 00bh,0fbh,013h,0ffh	; 55e0
; 0, _ HABLO: LET 33,29; COPYFF 44,34
	defb 033h,021h,01dh,03bh,02ch,022h,0ffh	; 55e4
; 0, _ MARTT: NOTAT 18; NOTAT 19; NOTAT 20; LET 34,109
	defb 001h,012h,001h,013h,001h,014h,033h,022h,06dh,0ffh	; 55eb
; 0, I _: ZERO 1; NOTWORN 4; NOTWORN 15; SYSMESS 10; DONE
	defb 00bh,001h,007h,004h,007h,00fh,036h,00ah,016h,0ffh	; 55f5
; 0, I _: NOTZERO 0; ABSENT 0; SYSMESS 0; DONE
	defb 00ch,000h,005h,000h,036h,000h,016h,0ffh	; 55ff
; 0, I _: NOTZERO 1; SYSMESS 9; LISTAT 254
	defb 00ch,001h,036h,009h,04ah,0feh,0ffh	; 5607
; 0, I _: NOTWORN 4; NOTWORN 15; DONE
	defb 007h,004h,007h,00fh,016h,0ffh	; 560e
; 0, I _: SYSMESS 11; LISTAT 253; DONE
	defb 036h,00bh,04ah,0fdh,016h,0ffh	; 5614
; 0, GRABA RAM: RAMSAVE; SYSMESS 15; ANYKEY; DESC
	defb 03eh,036h,00fh,018h,013h,0ffh	; 561a
; 0, GRABA _: SAVE; DESC
	defb 019h,013h,0ffh	; 5620
; 0, CARGA _: NOTEQ 34,76; LOAD
	defb 04fh,022h,04ch,01ah,0ffh	; 5623
; 0, CARGA RAM: RAMLOAD 248
	defb 03fh,0f8h,0ffh	; 5628
; 0, CARGA RAM: NOTDONE
	defb 067h,0ffh	; 562b
; 0, CARGA _: DESC
	defb 013h,0ffh	; 562d
; 0, GRABA _: DESC
	defb 013h,0ffh	; 562f
; 0, EX _: NOTZERO 0; ABSENT 0; SYSMESS 0; DONE
	defb 00ch,000h,005h,000h,036h,000h,016h,0ffh	; 5631
; 0, EX _: CLEAR 101
	defb 030h,065h,0ffh	; 5639
; 0, CONTA CHATS: LET 33,20; SET 101
	defb 033h,021h,014h,02fh,065h,0ffh	; 563c
; 0, M _: PREP 253; LET 33,20
	defb 044h,0fdh,033h,021h,014h,0ffh	; 5642
; 0, EX _: CLEAR 79; EQ 34,61; SET 79; SET 77; DOALL 254; ZERO 77; ANYKEY
	defb 030h,04fh,00dh,022h,03dh,02fh,04fh,02fh,04dh,055h,0feh,00bh,04dh,018h,0ffh	; 5648
; 0, EX _: CLS; NOTZERO 79; WHATO; MESSAGE 109
	defb 01dh,00ch,04fh,064h,026h,06dh,0ffh	; 5657
; 0, EX _: CLEAR 77; PROCESS 3
	defb 030h,04dh,04bh,003h,0ffh	; 565e
; 0, EX _: DONE
	defb 016h,0ffh	; 5663
; 0, M _: DESC
	defb 013h,0ffh	; 5665
; 0, DAME _: NOUN2 66; NOTZERO 68; MESSAGE 30; DONE
	defb 045h,042h,00ch,044h,026h,01eh,016h,0ffh	; 5667
; 0, DAME _: NOUN2 66; NOTSAME 38,67; MESSAGE 17; DONE
	defb 045h,042h,050h,026h,043h,026h,011h,016h,0ffh	; 566f
; 0, DAME _: NOUN2 66; MES 48; PROCESS 12; DONE
	defb 045h,042h,04dh,030h,04bh,00ch,016h,0ffh	; 5678
; 0, DAME _: LET 33,29
	defb 033h,021h,01dh,0ffh	; 5680
; 0, _ _: CLEAR 120; EQ 33,255; LET 33,29; SET 120
	defb 030h,078h,00dh,021h,0ffh,033h,021h,01dh,02fh,078h,0ffh	; 5684
; 0, CONTA FIDEO: PROCESS 7; DONE
	defb 04bh,007h,016h,0ffh	; 568f
; 0, CONTA TAURU: PROCESS 6; DONE
	defb 04bh,006h,016h,0ffh	; 5693
; 0, CONTA VENDE: PROCESS 4; DONE
	defb 04bh,004h,016h,0ffh	; 5697
; 0, CONTA ANCIA: NOTAT 19; ZERO 152; PROCESS 13; DONE
	defb 001h,013h,00bh,098h,04bh,00dh,016h,0ffh	; 569b
; 0, CONTA ANCIA: NOTAT 32; PROCESS 30; DONE
	defb 001h,020h,04bh,01eh,016h,0ffh	; 56a3
; 0, CONTA MARTT: PROCESS 32; DONE
	defb 04bh,020h,016h,0ffh	; 56a9
; 0, CONTA TRAFI: PROCESS 33; DONE
	defb 04bh,021h,016h,0ffh	; 56ad
; 0, CONTA TUARE: PROCESS 35; DONE
	defb 04bh,023h,016h,0ffh	; 56b1
; 0, CONTA BARQU: PROCESS 38; DONE
	defb 04bh,026h,016h,0ffh	; 56b5
; 0, CONTA CLAUD: AT 52; MESSAGE 178; DONE
	defb 000h,034h,026h,0b2h,016h,0ffh	; 56b9
; 0, CONTA KEPHE: ATGT 50; MESSAGE 227; DONE
	defb 002h,032h,026h,0e3h,016h,0ffh	; 56bf
; 0, CONTA CADáV: ATGT 38; ATLT 42; MESSAGE 30; DONE
	defb 002h,026h,003h,02ah,026h,01eh,016h,0ffh	; 56c5
; 0, CONTA _: NOTZERO 120; SET 33
	defb 00ch,078h,02fh,021h,0ffh	; 56cd
; 0, CONTA _: NOTEQ 34,255; NOTDONE
	defb 04fh,022h,0ffh,067h,0ffh	; 56d2
; 0, CONTA _: AT 11; PROCESS 4; DONE
	defb 000h,00bh,04bh,004h,016h,0ffh	; 56d7
; 0, CONTA _: AT 19; ZERO 69; PROCESS 30; DONE
	defb 000h,013h,00bh,045h,04bh,01eh,016h,0ffh	; 56dd
; 0, CONTA _: AT 20; PROCESS 32; DONE
	defb 000h,014h,04bh,020h,016h,0ffh	; 56e5
; 0, CONTA _: AT 32; ZERO 152; PROCESS 13; DONE
	defb 000h,020h,00bh,098h,04bh,00dh,016h,0ffh	; 56eb
; 0, CONTA _: AT 34; PROCESS 33; DONE
	defb 000h,022h,04bh,021h,016h,0ffh	; 56f3
; 0, CONTA _: AT 43; PROCESS 35; DONE
	defb 000h,02bh,04bh,023h,016h,0ffh	; 56f9
; 0, CONTA _: ATGT 44; ATLT 47; PROCESS 38; DONE
	defb 002h,02ch,003h,02fh,04bh,026h,016h,0ffh	; 56ff
; 0, CONTA _: AT 52; MESSAGE 178; DONE
	defb 000h,034h,026h,0b2h,016h,0ffh	; 5707
; 0, CONTA _: SAME 38,67; ZERO 64; ZERO 68; PROCESS 7; DONE
	defb 04ch,026h,043h,00bh,040h,00bh,044h,04bh,007h,016h,0ffh	; 570d
; 0, CONTA _: NOTZERO 66; ZERO 64; PROCESS 6; DONE
	defb 00ch,042h,00bh,040h,04bh,006h,016h,0ffh	; 5718
; 0, CONTA _: AT 13; PROCESS 6; DONE
	defb 000h,00dh,04bh,006h,016h,0ffh	; 5720
; 0, CONTA _: MESSAGE 20; DONE
	defb 026h,014h,016h,0ffh	; 5726
; 0, SALID _: PROCESS 23; DONE
	defb 04bh,017h,016h,0ffh	; 572a
; 0, _ _: NOTZERO 7; MESSAGE 200; DONE
	defb 00ch,007h,026h,0c8h,016h,0ffh	; 572e
; 0, ALLí CESAR: ATLT 14; MESSAGE 203; DONE
	defb 003h,00eh,026h,0cbh,016h,0ffh	; 5734
; 0, ALLí CESAR: ATLT 22; GOTO 13; DESC
	defb 003h,016h,025h,00dh,013h,0ffh	; 573a
; 0, ALLí CESAR: MESSAGE 179; DONE
	defb 026h,0b3h,016h,0ffh	; 5740
; 0, ALLí MORON: ATGT 13; ATLT 22; MESSAGE 203; DONE
	defb 002h,00dh,003h,016h,026h,0cbh,016h,0ffh	; 5744
; 0, ALLí MORON: NOTZERO 151; ATLT 35; GOTO 16; DESC
	defb 00ch,097h,003h,023h,025h,010h,013h,0ffh	; 574c
; 0, ALLí MORON: MESSAGE 179; DONE
	defb 026h,0b3h,016h,0ffh	; 5754
; 0, ALLí ALEJA: ATGT 32; ATLT 35; MESSAGE 203; DONE
	defb 002h,020h,003h,023h,026h,0cbh,016h,0ffh	; 5758
; 0, ALLí ALEJA: NOTZERO 152; ATLT 36; GOTO 33; DESC
	defb 00ch,098h,003h,024h,025h,021h,013h,0ffh	; 5760
; 0, ALLí ALEJA: NOTZERO 152; ATGT 41; ATLT 46; GOTO 33; DESC
	defb 00ch,098h,002h,029h,003h,02eh,025h,021h,013h,0ffh	; 5768
; 0, ALLí ALEJA: MESSAGE 179; DONE
	defb 026h,0b3h,016h,0ffh	; 5772
; 0, ALLí VALLE: ATGT 45; ATLT 53; MESSAGE 203; DONE
	defb 002h,02dh,003h,035h,026h,0cbh,016h,0ffh	; 5776
; 0, ALLí VALLE: NOTZERO 153; ATGT 32; ATLT 36; GOTO 47; DESC
	defb 00ch,099h,002h,020h,003h,024h,025h,02fh,013h,0ffh	; 577e
; 0, ALLí VALLE: NOTZERO 153; ATGT 41; ATLT 46; GOTO 47; DESC
	defb 00ch,099h,002h,029h,003h,02eh,025h,02fh,013h,0ffh	; 5788
; 0, ALLí VALLE: MESSAGE 179; DONE
	defb 026h,0b3h,016h,0ffh	; 5792
; 0, ALLí _: GT 33,8; MESSAGE 24; DONE
	defb 00eh,021h,008h,026h,018h,016h,0ffh	; 5796
; 0, ALLí _: COPYFF 34,33
	defb 03bh,022h,021h,0ffh	; 579d
; 0, _ _: LT 33,13; PROCESS 41
	defb 00fh,021h,00dh,04bh,029h,0ffh	; 57a1
; 0, ARRAN _: PROCESS 41
	defb 04bh,029h,0ffh	; 57a7
; 0, DEJA _: PROCESS 41; EQ 34,58; DONE
	defb 04bh,029h,00dh,022h,03ah,016h,0ffh	; 57aa
; 0, INTRO _: PROCESS 41
	defb 04bh,029h,0ffh	; 57b1
; 0, ADELA _: AT 23; SAME 38,67; MESSAGE 53; LET 67,29; PROCESS 29; DONE
	defb 000h,017h,04ch,026h,043h,026h,035h,033h,043h,01dh,04bh,01dh,016h,0ffh	; 57b4
; 0, DEREC _: AT 32; NOTZERO 152; GOTO 33; DESC
	defb 000h,020h,00ch,098h,025h,021h,013h,0ffh	; 57c2
; 0, IZQUI _: AT 33; NOTZERO 152; GOTO 32; DESC
	defb 000h,021h,00ch,098h,025h,020h,013h,0ffh	; 57ca
; 0, ENTRA _: AT 16; ZERO 62; MESSAGE 28; DONE
	defb 000h,010h,00bh,03eh,026h,01ch,016h,0ffh	; 57d2
; 0, ENTRA AD: AT 16; GOTO 17; SET 64; SET 0; DESC
	defb 000h,010h,025h,011h,02fh,040h,02fh,000h,013h,0ffh	; 57da
; 0, ENTRA _: AT 16; NOTZERO 96; GOTO 17; SET 64; SET 0; DESC
	defb 000h,010h,00ch,060h,025h,011h,02fh,040h,02fh,000h,013h,0ffh	; 57e4
; 0, ENTRA _: AT 16; ZERO 66; NOTSAME 38,67; GOTO 17; SET 0; DESC
	defb 000h,010h,00bh,042h,050h,026h,043h,025h,011h,02fh,000h,013h,0ffh	; 57f0
; 0, ENTRA _: AT 16; MESSAGE 34; DONE
	defb 000h,010h,026h,022h,016h,0ffh	; 57fd
; 0, ENTRA PIRáM: AT 35; COPYFF 44,34
	defb 000h,023h,03bh,02ch,022h,0ffh	; 5803
; 0, ENTRA GRAND: AT 35; NOTZERO 114; GOTO 36; SET 0; DESC
	defb 000h,023h,00ch,072h,025h,024h,02fh,000h,013h,0ffh	; 5809
; 0, ENTRA GRAND: AT 35; MESSAGE 123; DONE
	defb 000h,023h,026h,07bh,016h,0ffh	; 5813
; 0, ENTRA KEFRE: AT 35; MESSAGE 80; PROCESS 14
	defb 000h,023h,026h,050h,04bh,00eh,0ffh	; 5819
; 0, ENTRA _: AT 35; MESSAGE 81; DONE
	defb 000h,023h,026h,051h,016h,0ffh	; 5820
; 0, ENTRA _: AT 48; SAME 38,67; ZERO 68; ZERO 117; SET 117; MESSAGE 139; ANYKEY
	defb 000h,030h,04ch,026h,043h,00bh,044h,00bh,075h,02fh,075h,026h,08bh,018h,0ffh	; 5826
; 0, ENTRA _: AT 48; GOTO 39; SET 0; DESC
	defb 000h,030h,025h,027h,02fh,000h,013h,0ffh	; 5835
; 0, ENTRA _: AT 50; ZERO 124; MESSAGE 28; DONE
	defb 000h,032h,00bh,07ch,026h,01ch,016h,0ffh	; 583d
; 0, ABAJO _: AT 51; ZERO 123; MESSAGE 221; DONE
	defb 000h,033h,00bh,07bh,026h,0ddh,016h,0ffh	; 5845
; 0, SALGO _: AT 17; GOTO 16; CLEAR 0; CLEAR 64; DESC
	defb 000h,011h,025h,010h,030h,000h,030h,040h,013h,0ffh	; 584d
; 0, SALGO _: AT 36; GOTO 35; CLEAR 0; DESC
	defb 000h,024h,025h,023h,030h,000h,013h,0ffh	; 5857
; 0, SALGO _: AT 39; GOTO 48; CLEAR 0; DESC
	defb 000h,027h,025h,030h,030h,000h,013h,0ffh	; 585f
; 0, ARRIB _: AT 52; MESSAGE 173; PROCESS 31
	defb 000h,034h,026h,0adh,04bh,01fh,0ffh	; 5867
; 0, ARRIB _: AT 45; NOTZERO 116; MESSAGE 137; ANYKEY; GOTO 46; CLEAR 116; DESC
	defb 000h,02dh,00ch,074h,026h,089h,018h,025h,02eh,030h,074h,013h,0ffh	; 586e
; 0, ARRIB _: AT 46; NOTZERO 116; MESSAGE 137; ANYKEY; GOTO 45; CLEAR 116; DESC
	defb 000h,02eh,00ch,074h,026h,089h,018h,025h,02dh,030h,074h,013h,0ffh	; 587b
; 0, ARRIB _: ATGT 44; ATLT 47; MES 135; MESSAGE 136; DONE
	defb 002h,02ch,003h,02fh,04dh,087h,026h,088h,016h,0ffh	; 5888
; 0, QUITA TODO: DOALL 253
	defb 055h,0fdh,0ffh	; 5892
; 0, QUITA _: AUTOR; DONE
	defb 022h,016h,0ffh	; 5895
; 0, MOSTR CARTO: AT 50; CARRIED 8; MESSAGE 32; SET 124; DONE
	defb 000h,032h,008h,008h,026h,020h,02fh,07ch,016h,0ffh	; 5898
; 0, VACIA AGUA: LET 33,21
	defb 033h,021h,015h,0ffh	; 58a2
; 0, ARROJ AGUA: LET 33,21
	defb 033h,021h,015h,0ffh	; 58a6
; 0, PONER AGUA: NOUN2 119; LET 33,21
	defb 045h,077h,033h,021h,015h,0ffh	; 58aa
; 0, PONER TALIS: AT 16; LET 33,23
	defb 000h,010h,033h,021h,017h,0ffh	; 58b0
; 0, ECHAR AGUA: PROCESS 41; PROCESS 39; DONE
	defb 04bh,029h,04bh,027h,016h,0ffh	; 58b6
; 0, PONER TODO: DOALL 254
	defb 055h,0feh,0ffh	; 58bc
; 0, PONER _: AUTOW; DONE
	defb 021h,016h,0ffh	; 58bf
; 0, INTRO _: SAME 34,44; NOTDONE
	defb 04ch,022h,02ch,067h,0ffh	; 58c2
; 0, INTRO ANTOR: NOUN2 51; CARRIED 2; CARRIED 0; MESSAGE 168; PLACE 0,2; DOALL 2; PUTO 255; DESTROY 2; DONE
	defb 045h,033h,008h,002h,008h,000h,026h,0a8h,02eh,000h,002h,055h,002h,066h,0ffh,02bh	; 58c7
	defb 002h,016h,0ffh	; 58d7
; 0, INTRO TODO: CARRIED 2; DOALL 254
	defb 008h,002h,055h,0feh,0ffh	; 58da
; 0, INTRO ANTOR: NOUN2 51; CARRIED 0; NOTDONE
	defb 045h,033h,008h,000h,067h,0ffh	; 58df
; 0, INTRO _: NOUN2 51; CARRIED 2; AUTOP 2; DONE
	defb 045h,033h,008h,002h,068h,002h,016h,0ffh	; 58e5
; 0, INTRO TALIS: AT 16; CARRIED 4; DESTROY 4; SET 61; MESSAGE 36; DONE
	defb 000h,010h,008h,004h,02bh,004h,02fh,03dh,026h,024h,016h,0ffh	; 58ed
; 0, INTRO _: AT 16; WHATO; LT 51,255; ISAT @51,254; MES 36; PAUSE 100; MESSAGE 37; CREATE @51; DONE
	defb 000h,010h,064h,00fh,033h,0ffh,0b7h,033h,0feh,04dh,024h,023h,064h,026h,025h,0ach	; 58f9
	defb 033h,016h,0ffh	; 5909
; 0, INTRO _: AT 16; AUTOD; DONE
	defb 000h,010h,020h,016h,0ffh	; 590c
; 0, SACA TODO: NOUN2 51; CARRIED 2; DOALL 2
	defb 045h,033h,008h,002h,055h,002h,0ffh	; 5911
; 0, SACA _: NOUN2 51; CARRIED 2; AUTOT 2; DONE
	defb 045h,033h,008h,002h,069h,002h,016h,0ffh	; 5918
; 0, SACA _: MESSAGE 119; DONE
	defb 026h,077h,016h,0ffh	; 5920
; 0, DEJA TODO: DOALL 254
	defb 055h,0feh,0ffh	; 5924
; 0, DEJA _: AUTOD; DONE
	defb 020h,016h,0ffh	; 5927
; 0, ARRAN FIDEO: SAME 38,67; LET 51,9; SYSMESS 43; DONE
	defb 04ch,026h,043h,033h,033h,009h,036h,02bh,016h,0ffh	; 592a
; 0, ARRAN LIRA: SAME 38,67; ZERO 64; ZERO 68; MES 48; MESSAGE 6; MESSAGE 194; DONE
	defb 04ch,026h,043h,00bh,040h,00bh,044h,04dh,030h,026h,006h,026h,0c2h,016h,0ffh	; 5934
; 0, ARRAN ALDAB: AT 16; LET 33,57
	defb 000h,010h,033h,021h,039h,0ffh	; 5943
; 0, ARRAN ESCAR: ISAT 12,255; ZERO 107; MESSAGE 214; DONE
	defb 037h,00ch,0ffh,00bh,06bh,026h,0d6h,016h,0ffh	; 5949
; 0, ARRAN CHISQ: AT 11; ISAT 10,252; MESSAGE 12; DONE
	defb 000h,00bh,037h,00ah,0fch,026h,00ch,016h,0ffh	; 5952
; 0, ARRAN CADáV: LET 33,54
	defb 033h,021h,036h,0ffh	; 595b
; 0, ARRAN TODO: DOALL 255
	defb 055h,0ffh,0ffh	; 595f
; 0, ARRAN _: AUTOG; DONE
	defb 01fh,016h,0ffh	; 5962
; 0, ABRE _: AT 16; ZERO 61; LET 33,57
	defb 000h,010h,00bh,03dh,033h,021h,039h,0ffh	; 5965
; 0, MENEA _: AT 16; NOTZERO 61; MESSAGE 32; PROCESS 28; SET 62; DONE
	defb 000h,010h,00ch,03dh,026h,020h,04bh,01ch,02fh,03eh,016h,0ffh	; 596d
; 0, MENEA _: AT 16; MESSAGE 59; PROCESS 31
	defb 000h,010h,026h,03bh,04bh,01fh,0ffh	; 5979
; 0, DAR _: NOUN2 65; MES 44; MESSAGE 174; DONE
	defb 045h,041h,04dh,02ch,026h,0aeh,016h,0ffh	; 5980
; 0, DAR _: NOUN2 106; AT 32; ZERO 152; MES 14; MESSAGE 174; DONE
	defb 045h,06ah,000h,020h,00bh,098h,04dh,00eh,026h,0aeh,016h,0ffh	; 5988
; 0, DAR _: NOUN2 66; NOTZERO 68; MESSAGE 30; DONE
	defb 045h,042h,00ch,044h,026h,01eh,016h,0ffh	; 5994
; 0, DAR _: NOUN2 66; NOTSAME 38,67; MESSAGE 17; DONE
	defb 045h,042h,050h,026h,043h,026h,011h,016h,0ffh	; 599c
; 0, DAR _: NOUN2 66; WHATO; LT 51,255; GT 51,1; CARRIED @51; PLACE @51,9; MES 48; MESSAGE 204; DONE
	defb 045h,042h,064h,00fh,033h,0ffh,00eh,033h,001h,088h,033h,0aeh,033h,009h,04dh,030h	; 59a5
	defb 026h,0cch,016h,0ffh	; 59b5
; 0, DAR _: NOUN2 66; LT 51,2; MES 48; MESSAGE 202; DONE
	defb 045h,042h,00fh,033h,002h,04dh,030h,026h,0cah,016h,0ffh	; 59b9
; 0, DAR CABRó: MESSAGE 63; DONE
	defb 026h,03fh,016h,0ffh	; 59c4
; 0, DAR CHATS: LET 33,34
	defb 033h,021h,022h,0ffh	; 59c8
; 0, DAR _: NOTDONE
	defb 067h,0ffh	; 59cc
; 0, ENCEN ANTOR: PRESENT 0; MESSAGE 1; DONE
	defb 004h,000h,026h,001h,016h,0ffh	; 59ce
; 0, ENCEN ANTOR: PRESENT 1; CARRIED 10; SWAP 0,1; NOTZERO 0; DESC
	defb 004h,001h,008h,00ah,02dh,000h,001h,00ch,000h,013h,0ffh	; 59d4
; 0, ENCEN ANTOR: PRESENT 0; MESSAGE 2; DONE
	defb 004h,000h,026h,002h,016h,0ffh	; 59df
; 0, APAGA ANTOR: PRESENT 1; MESSAGE 1; DONE
	defb 004h,001h,026h,001h,016h,0ffh	; 59e5
; 0, APAGA ANTOR: PRESENT 0; SWAP 1,0; NOTZERO 0; DESC
	defb 004h,000h,02dh,001h,000h,00ch,000h,013h,0ffh	; 59eb
; 0, APAGA ANTOR: PRESENT 1; OK
	defb 004h,001h,017h,0ffh	; 59f4
; 0, BEBER _: AT 19; ZERO 69; SET 69; MESSAGE 56; DONE
	defb 000h,013h,00bh,045h,02fh,045h,026h,038h,016h,0ffh	; 59f8
; 0, BEBER _: AT 20; NOTZERO 73; ZERO 76; SET 76; NEWLINE; MES 35; MESSAGE 60; DONE
	defb 000h,014h,00ch,049h,00bh,04ch,02fh,04ch,034h,04dh,023h,026h,03ch,016h,0ffh	; 5a02
; 0, BEBER AGUA: PRESENT 13; DESTROY 13; MESSAGE 196; LET 7,10; DONE
	defb 004h,00dh,02bh,00dh,026h,0c4h,033h,007h,00ah,016h,0ffh	; 5a11
; 0, INCLI _: AT 20; NOTZERO 76; ZERO 60; PROCESS 37; DONE
	defb 000h,014h,00ch,04ch,00bh,03ch,04bh,025h,016h,0ffh	; 5a1c
; 0, INCLI _: MESSAGE 77; PROCESS 41; DONE
	defb 026h,04dh,04bh,029h,016h,0ffh	; 5a26
; 0, ARROJ _: WHATO; EQ 54,254; PUTO 255; PROCESS 41; MESSAGE 27; DONE
	defb 064h,00dh,036h,0feh,066h,0ffh,04bh,029h,026h,01bh,016h,0ffh	; 5a2c
; 0, ARROJ _: NOTDONE
	defb 067h,0ffh	; 5a38
; 0, INSUL _: SAME 38,67; ZERO 68; ZERO 64; MES 48; MESSAGE 21; DONE
	defb 04ch,026h,043h,00bh,044h,00bh,040h,04dh,030h,026h,015h,016h,0ffh	; 5a3a
; 0, INSUL _: NOTZERO 66; ZERO 64; MES 44; MESSAGE 21; DONE
	defb 00ch,042h,00bh,040h,04dh,02ch,026h,015h,016h,0ffh	; 5a47
; 0, INSUL _: MESSAGE 20; DONE
	defb 026h,014h,016h,0ffh	; 5a51
; 0, GRITA _: MESSAGE 199; DONE
	defb 026h,0c7h,016h,0ffh	; 5a55
; 0, COMPR CHISQ: AT 11; ISAT 10,252; LET 103,24; MES 4; PROCESS 9; DONE
	defb 000h,00bh,037h,00ah,0fch,033h,067h,018h,04dh,004h,04bh,009h,016h,0ffh	; 5a59
; 0, COMPR _: AT 11; ISAT 10,252; MESSAGE 12; DONE
	defb 000h,00bh,037h,00ah,0fch,026h,00ch,016h,0ffh	; 5a67
; 0, COMPR _: AT 11; MESSAGE 3; DONE
	defb 000h,00bh,026h,003h,016h,0ffh	; 5a70
; 0, COMPR _: AT 34; MES 68; ZERO 91; LET 103,12; CLEAR 34; PROCESS 9; COPYFF 103,91; DONE
	defb 000h,022h,04dh,044h,00bh,05bh,033h,067h,00ch,030h,022h,04bh,009h,03bh,067h,05bh	; 5a76
	defb 016h,0ffh	; 5a86
; 0, COMPR _: AT 34; MESSAGE 174; DONE
	defb 000h,022h,026h,0aeh,016h,0ffh	; 5a88
; 0, COMPR _: AT 20; MES 35; ZERO 108; LET 103,69; CLEAR 34; PROCESS 9; COPYFF 103,108; DONE
	defb 000h,014h,04dh,023h,00bh,06ch,033h,067h,045h,030h,022h,04bh,009h,03bh,067h,06ch	; 5a8e
	defb 016h,0ffh	; 5a9e
; 0, COMPR _: AT 20; MESSAGE 174; DONE
	defb 000h,014h,026h,0aeh,016h,0ffh	; 5aa0
; 0, COMPR _: ATGT 44; ATLT 47; MES 135; ZERO 116; LET 103,16; CLEAR 34; PROCESS 9; COPYFF 103,116; DONE
	defb 002h,02ch,003h,02fh,04dh,087h,00bh,074h,033h,067h,010h,030h,022h,04bh,009h,03bh	; 5aa6
	defb 067h,074h,016h,0ffh	; 5ab6
; 0, COMPR _: ATGT 44; ATLT 47; MESSAGE 174; DONE
	defb 002h,02ch,003h,02fh,026h,0aeh,016h,0ffh	; 5aba
; 0, DORMI _: MESSAGE 77; DONE
	defb 026h,04dh,016h,0ffh	; 5ac2
; 0, AYUDA _: PROCESS 10; DONE
	defb 04bh,00ah,016h,0ffh	; 5ac6
; 0, ATACA TAURU: PROCESS 41; MESSAGE 185; PROCESS 31
	defb 04bh,029h,026h,0b9h,04bh,01fh,0ffh	; 5aca
; 0, ATACA FIDEO: SAME 38,67; ZERO 68; PROCESS 41; MESSAGE 186; NOTZERO 66; MESSAGE 223
	defb 04ch,026h,043h,00bh,044h,04bh,029h,026h,0bah,00ch,042h,026h,0dfh,0ffh	; 5ad1
; 0, ATACA FIDEO: SAME 38,67; ZERO 68; PROCESS 29; DONE
	defb 04ch,026h,043h,00bh,044h,04bh,01dh,016h,0ffh	; 5adf
; 0, ATACA _: AT 52; CARRIED 16; NOTZERO 132; NOTZERO 133; SAME 38,67; GOTO 53; DESC
	defb 000h,034h,008h,010h,00ch,084h,00ch,085h,04ch,026h,043h,025h,035h,013h,0ffh	; 5ae8
; 0, ATACA _: ATGT 50; MESSAGE 173; PROCESS 31
	defb 002h,032h,026h,0adh,04bh,01fh,0ffh	; 5af7
; 0, ATACA _: AT 16; LET 33,57
	defb 000h,010h,033h,021h,039h,0ffh	; 5afe
; 0, ATACA _: MESSAGE 192; DONE
	defb 026h,0c0h,016h,0ffh	; 5b04
; 0, ATACA CADEN: AT 52; MESSAGE 173; PROCESS 31
	defb 000h,034h,026h,0adh,04bh,01fh,0ffh	; 5b08
; 0, DEJA CLAUD: AT 52; MESSAGE 173; PROCESS 31
	defb 000h,034h,026h,0adh,04bh,01fh,0ffh	; 5b0f
; 0, ABRE CATAF: LET 33,54
	defb 033h,021h,036h,0ffh	; 5b16
; 0, LEVAN _: AT 39; ZERO 98; SAME 38,67; ZERO 68; MESSAGE 107
	defb 000h,027h,00bh,062h,04ch,026h,043h,00bh,044h,026h,06bh,0ffh	; 5b1a
; 0, LEVAN CATAF: ATGT 38; ATLT 42; MESSAGE 184; DONE
	defb 002h,026h,003h,02ah,026h,0b8h,016h,0ffh	; 5b26
; 0, LEVAN CADáV: ATGT 38; ATLT 42; ZERO 97; NOTZERO 5; SET 97; MESSAGE 94; PROCESS 34; DONE
	defb 002h,026h,003h,02ah,00bh,061h,00ch,005h,02fh,061h,026h,05eh,04bh,022h,016h,0ffh	; 5b2e
; 0, LEVAN CADáV: NOTZERO 97; MESSAGE 94; PROCESS 34; DONE
	defb 00ch,061h,026h,05eh,04bh,022h,016h,0ffh	; 5b3e
; 0, LEVAN FIDEO: SAME 38,67; LET 51,9; SYSMESS 43; DONE
	defb 04ch,026h,043h,033h,033h,009h,036h,02bh,016h,0ffh	; 5b46
; 0, CAVAR _: AT 42; CARRIED 11; ISAT 6,252; LET 51,6; MESSAGE 140; PLACE 6,42; DONE
	defb 000h,02ah,008h,00bh,037h,006h,0fch,033h,033h,006h,026h,08ch,02eh,006h,02ah,016h	; 5b50
	defb 0ffh	; 5b60
; 0, CAVAR _: NOTCARR 11; MESSAGE 142; DONE
	defb 009h,00bh,026h,08eh,016h,0ffh	; 5b61
; 0, CAVAR _: AT 42; ZERO 134; SET 134; MESSAGE 143; DONE
	defb 000h,02ah,00bh,086h,02fh,086h,026h,08fh,016h,0ffh	; 5b67
; 0, CAVAR _: AT 42; ISAT 15,252; CREATE 15; LET 51,15; MESSAGE 140; DONE
	defb 000h,02ah,037h,00fh,0fch,02ch,00fh,033h,033h,00fh,026h,08ch,016h,0ffh	; 5b71
; 0, NADA _: ATGT 44; ATLT 47; MESSAGE 187; PROCESS 31
	defb 002h,02ch,003h,02fh,026h,0bbh,04bh,01fh,0ffh	; 5b7f
; 0, BAILA _: OK
	defb 017h,0ffh	; 5b88
; 0, _ CABRó: MESSAGE 63; DONE
	defb 026h,03fh,016h,0ffh	; 5b8a
; 0, _ AD: EQ 33,255; MESSAGE 103; DONE
	defb 00dh,021h,0ffh,026h,067h,016h,0ffh	; 5b8e
; 0, _ _: GT 33,12; NOTDONE
	defb 00eh,021h,00ch,067h,0ffh	; 5b95
; 0, _ _: MOVE 38; DESC
	defb 06ah,026h,013h,0ffh	; 5b9a
; 0, _ _: SYSMESS 7; LT 33,5; SYSMESS 3
	defb 036h,007h,00fh,021h,005h,036h,003h,0ffh	; 5b9e
; 0, _ _: GT 33,8; SYSMESS 3
	defb 00eh,021h,008h,036h,003h,0ffh	; 5ba6
; 0, _ _: COPYFF 33,200; PLUS 200,146; MES @200; SYSMESS 4; NEWTEXT; PROCESS 23
	defb 03bh,021h,0c8h,031h,0c8h,092h,0cdh,0c8h,036h,004h,05ch,04bh,017h,0ffh	; 5bac

; ----- proceso 0: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_0:
; _ _
	defb 0ffh,0ffh,0c8h,055h	; 5bba
; ACABA _
	defb 013h,0ffh,0cah,055h	; 5bbe
; ACABA _
	defb 013h,0ffh,0ceh,055h	; 5bc2
; _ INEXE
	defb 0ffh,084h,0d0h,055h	; 5bc6
; _ INEXE
	defb 0ffh,084h,0d7h,055h	; 5bca
; _ _
	defb 0ffh,0ffh,0e0h,055h	; 5bce
; _ HABLO
	defb 0ffh,034h,0e4h,055h	; 5bd2
; _ MARTT
	defb 0ffh,06eh,0ebh,055h	; 5bd6
; I _
	defb 011h,0ffh,0f5h,055h	; 5bda
; I _
	defb 011h,0ffh,0ffh,055h	; 5bde
; I _
	defb 011h,0ffh,007h,056h	; 5be2
; I _
	defb 011h,0ffh,00eh,056h	; 5be6
; I _
	defb 011h,0ffh,014h,056h	; 5bea
; GRABA RAM
	defb 019h,04ch,01ah,056h	; 5bee
; GRABA _
	defb 019h,0ffh,020h,056h	; 5bf2
; CARGA _
	defb 01ah,0ffh,023h,056h	; 5bf6
; CARGA RAM
	defb 01ah,04ch,028h,056h	; 5bfa
; CARGA RAM
	defb 01ah,04ch,02bh,056h	; 5bfe
; CARGA _
	defb 01ah,0ffh,02dh,056h	; 5c02
; GRABA _
	defb 019h,0ffh,02fh,056h	; 5c06
; EX _
	defb 014h,0ffh,031h,056h	; 5c0a
; EX _
	defb 014h,0ffh,039h,056h	; 5c0e
; CONTA CHATS
	defb 01dh,043h,03ch,056h	; 5c12
; M _
	defb 012h,0ffh,042h,056h	; 5c16
; EX _
	defb 014h,0ffh,048h,056h	; 5c1a
; EX _
	defb 014h,0ffh,057h,056h	; 5c1e
; EX _
	defb 014h,0ffh,05eh,056h	; 5c22
; EX _
	defb 014h,0ffh,063h,056h	; 5c26
; M _
	defb 012h,0ffh,065h,056h	; 5c2a
; DAME _
	defb 02bh,0ffh,067h,056h	; 5c2e
; DAME _
	defb 02bh,0ffh,06fh,056h	; 5c32
; DAME _
	defb 02bh,0ffh,078h,056h	; 5c36
; DAME _
	defb 02bh,0ffh,080h,056h	; 5c3a
; _ _
	defb 0ffh,0ffh,084h,056h	; 5c3e
; CONTA FIDEO
	defb 01dh,042h,08fh,056h	; 5c42
; CONTA TAURU
	defb 01dh,041h,093h,056h	; 5c46
; CONTA VENDE
	defb 01dh,061h,097h,056h	; 5c4a
; CONTA ANCIA
	defb 01dh,06ah,09bh,056h	; 5c4e
; CONTA ANCIA
	defb 01dh,06ah,0a3h,056h	; 5c52
; CONTA MARTT
	defb 01dh,06eh,0a9h,056h	; 5c56
; CONTA TRAFI
	defb 01dh,071h,0adh,056h	; 5c5a
; CONTA TUARE
	defb 01dh,07ah,0b1h,056h	; 5c5e
; CONTA BARQU
	defb 01dh,07dh,0b5h,056h	; 5c62
; CONTA CLAUD
	defb 01dh,072h,0b9h,056h	; 5c66
; CONTA KEPHE
	defb 01dh,073h,0bfh,056h	; 5c6a
; CONTA CADáV
	defb 01dh,03ah,0c5h,056h	; 5c6e
; CONTA _
	defb 01dh,0ffh,0cdh,056h	; 5c72
; CONTA _
	defb 01dh,0ffh,0d2h,056h	; 5c76
; CONTA _
	defb 01dh,0ffh,0d7h,056h	; 5c7a
; CONTA _
	defb 01dh,0ffh,0ddh,056h	; 5c7e
; CONTA _
	defb 01dh,0ffh,0e5h,056h	; 5c82
; CONTA _
	defb 01dh,0ffh,0ebh,056h	; 5c86
; CONTA _
	defb 01dh,0ffh,0f3h,056h	; 5c8a
; CONTA _
	defb 01dh,0ffh,0f9h,056h	; 5c8e
; CONTA _
	defb 01dh,0ffh,0ffh,056h	; 5c92
; CONTA _
	defb 01dh,0ffh,007h,057h	; 5c96
; CONTA _
	defb 01dh,0ffh,00dh,057h	; 5c9a
; CONTA _
	defb 01dh,0ffh,018h,057h	; 5c9e
; CONTA _
	defb 01dh,0ffh,020h,057h	; 5ca2
; CONTA _
	defb 01dh,0ffh,026h,057h	; 5ca6
; SALID _
	defb 032h,0ffh,02ah,057h	; 5caa
; _ _
	defb 0ffh,0ffh,02eh,057h	; 5cae
; ALLí CESAR
	defb 034h,066h,034h,057h	; 5cb2
; ALLí CESAR
	defb 034h,066h,03ah,057h	; 5cb6
; ALLí CESAR
	defb 034h,066h,040h,057h	; 5cba
; ALLí MORON
	defb 034h,067h,044h,057h	; 5cbe
; ALLí MORON
	defb 034h,067h,04ch,057h	; 5cc2
; ALLí MORON
	defb 034h,067h,054h,057h	; 5cc6
; ALLí ALEJA
	defb 034h,068h,058h,057h	; 5cca
; ALLí ALEJA
	defb 034h,068h,060h,057h	; 5cce
; ALLí ALEJA
	defb 034h,068h,068h,057h	; 5cd2
; ALLí ALEJA
	defb 034h,068h,072h,057h	; 5cd6
; ALLí VALLE
	defb 034h,07ch,076h,057h	; 5cda
; ALLí VALLE
	defb 034h,07ch,07eh,057h	; 5cde
; ALLí VALLE
	defb 034h,07ch,088h,057h	; 5ce2
; ALLí VALLE
	defb 034h,07ch,092h,057h	; 5ce6
; ALLí _
	defb 034h,0ffh,096h,057h	; 5cea
; ALLí _
	defb 034h,0ffh,09dh,057h	; 5cee
; _ _
	defb 0ffh,0ffh,0a1h,057h	; 5cf2
; ARRAN _
	defb 00fh,0ffh,0a7h,057h	; 5cf6
; DEJA _
	defb 010h,0ffh,0aah,057h	; 5cfa
; INTRO _
	defb 017h,0ffh,0b1h,057h	; 5cfe
; ADELA _
	defb 001h,0ffh,0b4h,057h	; 5d02
; DEREC _
	defb 003h,0ffh,0c2h,057h	; 5d06
; IZQUI _
	defb 004h,0ffh,0cah,057h	; 5d0a
; ENTRA _
	defb 007h,0ffh,0d2h,057h	; 5d0e
; ENTRA AD
	defb 007h,06ch,0dah,057h	; 5d12
; ENTRA _
	defb 007h,0ffh,0e4h,057h	; 5d16
; ENTRA _
	defb 007h,0ffh,0f0h,057h	; 5d1a
; ENTRA _
	defb 007h,0ffh,0fdh,057h	; 5d1e
; ENTRA PIRáM
	defb 007h,076h,003h,058h	; 5d22
; ENTRA GRAND
	defb 007h,074h,009h,058h	; 5d26
; ENTRA GRAND
	defb 007h,074h,013h,058h	; 5d2a
; ENTRA KEFRE
	defb 007h,075h,019h,058h	; 5d2e
; ENTRA _
	defb 007h,0ffh,020h,058h	; 5d32
; ENTRA _
	defb 007h,0ffh,026h,058h	; 5d36
; ENTRA _
	defb 007h,0ffh,035h,058h	; 5d3a
; ENTRA _
	defb 007h,0ffh,03dh,058h	; 5d3e
; ABAJO _
	defb 006h,0ffh,045h,058h	; 5d42
; SALGO _
	defb 008h,0ffh,04dh,058h	; 5d46
; SALGO _
	defb 008h,0ffh,057h,058h	; 5d4a
; SALGO _
	defb 008h,0ffh,05fh,058h	; 5d4e
; ARRIB _
	defb 005h,0ffh,067h,058h	; 5d52
; ARRIB _
	defb 005h,0ffh,06eh,058h	; 5d56
; ARRIB _
	defb 005h,0ffh,07bh,058h	; 5d5a
; ARRIB _
	defb 005h,0ffh,088h,058h	; 5d5e
; QUITA TODO
	defb 016h,03dh,092h,058h	; 5d62
; QUITA _
	defb 016h,0ffh,095h,058h	; 5d66
; MOSTR CARTO
	defb 043h,078h,098h,058h	; 5d6a
; VACIA AGUA
	defb 03eh,07bh,0a2h,058h	; 5d6e
; ARROJ AGUA
	defb 021h,07bh,0a6h,058h	; 5d72
; PONER AGUA
	defb 03fh,07bh,0aah,058h	; 5d76
; PONER TALIS
	defb 03fh,038h,0b0h,058h	; 5d7a
; ECHAR AGUA
	defb 015h,07bh,0b6h,058h	; 5d7e
; PONER TODO
	defb 03fh,03dh,0bch,058h	; 5d82
; PONER _
	defb 03fh,0ffh,0bfh,058h	; 5d86
; INTRO _
	defb 017h,0ffh,0c2h,058h	; 5d8a
; INTRO ANTOR
	defb 017h,032h,0c7h,058h	; 5d8e
; INTRO TODO
	defb 017h,03dh,0dah,058h	; 5d92
; INTRO ANTOR
	defb 017h,032h,0dfh,058h	; 5d96
; INTRO _
	defb 017h,0ffh,0e5h,058h	; 5d9a
; INTRO TALIS
	defb 017h,038h,0edh,058h	; 5d9e
; INTRO _
	defb 017h,0ffh,0f9h,058h	; 5da2
; INTRO _
	defb 017h,0ffh,00ch,059h	; 5da6
; SACA TODO
	defb 018h,03dh,011h,059h	; 5daa
; SACA _
	defb 018h,0ffh,018h,059h	; 5dae
; SACA _
	defb 018h,0ffh,020h,059h	; 5db2
; DEJA TODO
	defb 010h,03dh,024h,059h	; 5db6
; DEJA _
	defb 010h,0ffh,027h,059h	; 5dba
; ARRAN FIDEO
	defb 00fh,042h,02ah,059h	; 5dbe
; ARRAN LIRA
	defb 00fh,07eh,034h,059h	; 5dc2
; ARRAN ALDAB
	defb 00fh,06bh,043h,059h	; 5dc6
; ARRAN ESCAR
	defb 00fh,077h,049h,059h	; 5dca
; ARRAN CHISQ
	defb 00fh,048h,052h,059h	; 5dce
; ARRAN CADáV
	defb 00fh,03ah,05bh,059h	; 5dd2
; ARRAN TODO
	defb 00fh,03dh,05fh,059h	; 5dd6
; ARRAN _
	defb 00fh,0ffh,062h,059h	; 5dda
; ABRE _
	defb 01eh,0ffh,065h,059h	; 5dde
; MENEA _
	defb 039h,0ffh,06dh,059h	; 5de2
; MENEA _
	defb 039h,0ffh,079h,059h	; 5de6
; DAR _
	defb 030h,0ffh,080h,059h	; 5dea
; DAR _
	defb 030h,0ffh,088h,059h	; 5dee
; DAR _
	defb 030h,0ffh,094h,059h	; 5df2
; DAR _
	defb 030h,0ffh,09ch,059h	; 5df6
; DAR _
	defb 030h,0ffh,0a5h,059h	; 5dfa
; DAR _
	defb 030h,0ffh,0b9h,059h	; 5dfe
; DAR CABRó
	defb 030h,03fh,0c4h,059h	; 5e02
; DAR CHATS
	defb 030h,043h,0c8h,059h	; 5e06
; DAR _
	defb 030h,0ffh,0cch,059h	; 5e0a
; ENCEN ANTOR
	defb 026h,032h,0ceh,059h	; 5e0e
; ENCEN ANTOR
	defb 026h,032h,0d4h,059h	; 5e12
; ENCEN ANTOR
	defb 026h,032h,0dfh,059h	; 5e16
; APAGA ANTOR
	defb 027h,032h,0e5h,059h	; 5e1a
; APAGA ANTOR
	defb 027h,032h,0ebh,059h	; 5e1e
; APAGA ANTOR
	defb 027h,032h,0f4h,059h	; 5e22
; BEBER _
	defb 03ah,0ffh,0f8h,059h	; 5e26
; BEBER _
	defb 03ah,0ffh,002h,05ah	; 5e2a
; BEBER AGUA
	defb 03ah,07bh,011h,05ah	; 5e2e
; INCLI _
	defb 038h,0ffh,01ch,05ah	; 5e32
; INCLI _
	defb 038h,0ffh,026h,05ah	; 5e36
; ARROJ _
	defb 021h,0ffh,02ch,05ah	; 5e3a
; ARROJ _
	defb 021h,0ffh,038h,05ah	; 5e3e
; INSUL _
	defb 02dh,0ffh,03ah,05ah	; 5e42
; INSUL _
	defb 02dh,0ffh,047h,05ah	; 5e46
; INSUL _
	defb 02dh,0ffh,051h,05ah	; 5e4a
; GRITA _
	defb 020h,0ffh,055h,05ah	; 5e4e
; COMPR CHISQ
	defb 022h,048h,059h,05ah	; 5e52
; COMPR _
	defb 022h,0ffh,067h,05ah	; 5e56
; COMPR _
	defb 022h,0ffh,070h,05ah	; 5e5a
; COMPR _
	defb 022h,0ffh,076h,05ah	; 5e5e
; COMPR _
	defb 022h,0ffh,088h,05ah	; 5e62
; COMPR _
	defb 022h,0ffh,08eh,05ah	; 5e66
; COMPR _
	defb 022h,0ffh,0a0h,05ah	; 5e6a
; COMPR _
	defb 022h,0ffh,0a6h,05ah	; 5e6e
; COMPR _
	defb 022h,0ffh,0bah,05ah	; 5e72
; DORMI _
	defb 028h,0ffh,0c2h,05ah	; 5e76
; AYUDA _
	defb 029h,0ffh,0c6h,05ah	; 5e7a
; ATACA TAURU
	defb 025h,041h,0cah,05ah	; 5e7e
; ATACA FIDEO
	defb 025h,042h,0d1h,05ah	; 5e82
; ATACA FIDEO
	defb 025h,042h,0dfh,05ah	; 5e86
; ATACA _
	defb 025h,0ffh,0e8h,05ah	; 5e8a
; ATACA _
	defb 025h,0ffh,0f7h,05ah	; 5e8e
; ATACA _
	defb 025h,0ffh,0feh,05ah	; 5e92
; ATACA _
	defb 025h,0ffh,004h,05bh	; 5e96
; ATACA CADEN
	defb 025h,088h,008h,05bh	; 5e9a
; DEJA CLAUD
	defb 010h,072h,00fh,05bh	; 5e9e
; ABRE CATAF
	defb 01eh,080h,016h,05bh	; 5ea2
; LEVAN _
	defb 036h,0ffh,01ah,05bh	; 5ea6
; LEVAN CATAF
	defb 036h,080h,026h,05bh	; 5eaa
; LEVAN CADáV
	defb 036h,03ah,02eh,05bh	; 5eae
; LEVAN CADáV
	defb 036h,03ah,03eh,05bh	; 5eb2
; LEVAN FIDEO
	defb 036h,042h,046h,05bh	; 5eb6
; CAVAR _
	defb 040h,0ffh,050h,05bh	; 5eba
; CAVAR _
	defb 040h,0ffh,061h,05bh	; 5ebe
; CAVAR _
	defb 040h,0ffh,067h,05bh	; 5ec2
; CAVAR _
	defb 040h,0ffh,071h,05bh	; 5ec6
; NADA _
	defb 041h,0ffh,07fh,05bh	; 5eca
; BAILA _
	defb 042h,0ffh,088h,05bh	; 5ece
; _ CABRó
	defb 0ffh,03fh,08ah,05bh	; 5ed2
; _ AD
	defb 0ffh,06ch,08eh,05bh	; 5ed6
; _ _
	defb 0ffh,0ffh,095h,05bh	; 5eda
; _ _
	defb 0ffh,0ffh,09ah,05bh	; 5ede
; _ _
	defb 0ffh,0ffh,09eh,05bh	; 5ee2
; _ _
	defb 0ffh,0ffh,0a6h,05bh	; 5ee6
; _ _
	defb 0ffh,0ffh,0ach,05bh	; 5eea
; fin del proceso 0
	defb 000h,000h	; 5eee
; 1, _ _: AT 0; PROCESS 22; PROMPT 5; GOTO 1; DESC
	defb 000h,000h,04bh,016h,056h,005h,025h,001h,013h,0ffh	; 5ef0
; 1, _ _: AT 1; DONE
	defb 000h,001h,016h,0ffh	; 5efa
; 1, _ _: SET 250; CLEAR 92; ZERO 40; SET 92
	defb 02fh,0fah,030h,05ch,00bh,028h,02fh,05ch,0ffh	; 5efe
; 1, _ _: AT 16; ZERO 61; MES 208; MES 25
	defb 000h,010h,00bh,03dh,04dh,0d0h,04dh,019h,0ffh	; 5f07
; 1, _ _: AT 19; ZERO 69; NOTEQ 78,1; MES 54; ZERO 78; LET 78,5
	defb 000h,013h,00bh,045h,04fh,04eh,001h,04dh,036h,00bh,04eh,033h,04eh,005h,0ffh	; 5f10
; 1, _ _: AT 20; ZERO 73; NEWLINE; MES 35; MES 64
	defb 000h,014h,00bh,049h,034h,04dh,023h,04dh,040h,0ffh	; 5f1f
; 1, _ _: AT 20; NOTZERO 73; ZERO 76; MES 35; MESSAGE 61
	defb 000h,014h,00ch,049h,00bh,04ch,04dh,023h,026h,03dh,0ffh	; 5f29
; 1, _ _: AT 20; NOTZERO 73; NOTZERO 76; ZERO 60; NEWLINE; MES 35; MESSAGE 60
	defb 000h,014h,00ch,049h,00ch,04ch,00bh,03ch,034h,04dh,023h,026h,03ch,0ffh	; 5f34
; 1, _ _: AT 32; ZERO 152; ZERO 60; MES 15
	defb 000h,020h,00bh,098h,00bh,03ch,04dh,00fh,0ffh	; 5f42
; 1, _ _: AT 32; ZERO 152; NOTZERO 60; MES 22
	defb 000h,020h,00bh,098h,00ch,03ch,04dh,016h,0ffh	; 5f4b
; 1, _ _: AT 33; SET 152
	defb 000h,021h,02fh,098h,0ffh	; 5f54
; 1, _ _: AT 34; CLEAR 89; MES 68; MES 79
	defb 000h,022h,030h,059h,04dh,044h,04dh,04fh,0ffh	; 5f59
; 1, _ _: ATGT 38; ATLT 42; GT 5,1; MES 93; NOTZERO 97; NEWLINE; MES 94; PROCESS 34
	defb 002h,026h,003h,02ah,00eh,005h,001h,04dh,05dh,00ch,061h,034h,04dh,05eh,04bh,022h	; 5f62
	defb 0ffh	; 5f72
; 1, _ _: AT 43; LT 113,4; NEWLINE; MES 124
	defb 000h,02bh,00fh,071h,004h,034h,04dh,07ch,0ffh	; 5f73
; 1, _ _: ATGT 44; ATLT 47; MES 66
	defb 002h,02ch,003h,02fh,04dh,042h,0ffh	; 5f7c
; 1, _ _: ATGT 45; ATLT 48; SET 153
	defb 002h,02dh,003h,030h,02fh,099h,0ffh	; 5f83
; 1, _ _: AT 51; ZERO 123; MES 221
	defb 000h,033h,00bh,07bh,04dh,0ddh,0ffh	; 5f8a
; 1, _ _: AT 52; MES 178
	defb 000h,034h,04dh,0b2h,0ffh	; 5f91
; 1, _ _: PROCESS 11; NOTZERO 0; ABSENT 0; CLEAR 92; WINDOW 0; CLS; WINDOW 1; AT 20; MESSAGE 106; PROCESS 31
	defb 04bh,00bh,00ch,000h,005h,000h,030h,05ch,04eh,000h,01dh,04eh,001h,000h,014h,026h	; 5f96
	defb 06ah,04bh,01fh,0ffh	; 5fa6
; 1, _ _: ATGT 10; ZERO 0; ABSENT 0; LISTOBJ
	defb 002h,00ah,00bh,000h,005h,000h,03ch,0ffh	; 5faa
; 1, _ _: ATGT 10; PRESENT 0; LISTOBJ
	defb 002h,00ah,004h,000h,03ch,0ffh	; 5fb2
; 1, _ _: PROCESS 21
	defb 04bh,015h,0ffh	; 5fb8

; ----- proceso 1: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_1:
; _ _
	defb 0ffh,0ffh,0f0h,05eh	; 5fbb
; _ _
	defb 0ffh,0ffh,0fah,05eh	; 5fbf
; _ _
	defb 0ffh,0ffh,0feh,05eh	; 5fc3
; _ _
	defb 0ffh,0ffh,007h,05fh	; 5fc7
; _ _
	defb 0ffh,0ffh,010h,05fh	; 5fcb
; _ _
	defb 0ffh,0ffh,01fh,05fh	; 5fcf
; _ _
	defb 0ffh,0ffh,029h,05fh	; 5fd3
; _ _
	defb 0ffh,0ffh,034h,05fh	; 5fd7
; _ _
	defb 0ffh,0ffh,042h,05fh	; 5fdb
; _ _
	defb 0ffh,0ffh,04bh,05fh	; 5fdf
; _ _
	defb 0ffh,0ffh,054h,05fh	; 5fe3
; _ _
	defb 0ffh,0ffh,059h,05fh	; 5fe7
; _ _
	defb 0ffh,0ffh,062h,05fh	; 5feb
; _ _
	defb 0ffh,0ffh,073h,05fh	; 5fef
; _ _
	defb 0ffh,0ffh,07ch,05fh	; 5ff3
; _ _
	defb 0ffh,0ffh,083h,05fh	; 5ff7
; _ _
	defb 0ffh,0ffh,08ah,05fh	; 5ffb
; _ _
	defb 0ffh,0ffh,091h,05fh	; 5fff
; _ _
	defb 0ffh,0ffh,096h,05fh	; 6003
; _ _
	defb 0ffh,0ffh,0aah,05fh	; 6007
; _ _
	defb 0ffh,0ffh,0b2h,05fh	; 600b
; _ _
	defb 0ffh,0ffh,0b8h,05fh	; 600f
; fin del proceso 1
	defb 000h,000h	; 6013
; 2, _ _: AT 1; CLS; NOTZERO 251; PROCESS 20
	defb 000h,001h,01dh,00ch,0fbh,04bh,014h,0ffh	; 6015
; 2, _ _: AT 1; NOTZERO 252; MESSAGE 220
	defb 000h,001h,00ch,0fch,026h,0dch,0ffh	; 601d
; 2, _ _: AT 1; MESSAGE 219; SET 252; DONE
	defb 000h,001h,026h,0dbh,02fh,0fch,016h,0ffh	; 6024
; 2, _ _: PROCESS 5; CLEAR 100; PROCESS 8; NOTZERO 0; ABSENT 0; CHANCE 15; MESSAGE 106; PROCESS 31
	defb 04bh,005h,030h,064h,04bh,008h,00ch,000h,005h,000h,00ah,00fh,026h,06ah,04bh,01fh	; 602c
	defb 0ffh	; 603c
; 2, _ _: AT 19; ZERO 69; MINUS 78,1; EQ 78,1; CLS; MESSAGE 55; PROCESS 31
	defb 000h,013h,00bh,045h,032h,04eh,001h,00dh,04eh,001h,01dh,026h,037h,04bh,01fh,0ffh	; 603d
; 2, _ _: AT 35; ZERO 89; MES 68; MESSAGE 5; CLEAR 91; SET 89
	defb 000h,023h,00bh,059h,04dh,044h,026h,005h,030h,05bh,02fh,059h,0ffh	; 604d
; 2, _ _: ATGT 38; ATLT 42; EQ 5,1; MESSAGE 99; CLEAR 5; NOTZERO 97; MESSAGE 172; CLEAR 97
	defb 002h,026h,003h,02ah,00dh,005h,001h,026h,063h,030h,005h,00ch,061h,026h,0ach,030h	; 605a
	defb 061h,0ffh	; 606a
; 2, _ _: ATLT 36; PLUS 6,1
	defb 003h,024h,031h,006h,001h,0ffh	; 606c
; 2, _ _: ATGT 41; NOTAT 49; PLUS 6,1
	defb 002h,029h,001h,031h,031h,006h,001h,0ffh	; 6072
; 2, _ _: ATGT 35; ATLT 42; NOTAT 39; NOTZERO 6; MESSAGE 121; EQ 6,1; MESSAGE 122; PROCESS 14
	defb 002h,023h,003h,02ah,001h,027h,00ch,006h,026h,079h,00dh,006h,001h,026h,07ah,04bh	; 607a
	defb 00eh,0ffh	; 608a
; 2, _ _: AT 49; NOTZERO 6; MESSAGE 121; EQ 6,1; MESSAGE 122; PROCESS 14
	defb 000h,031h,00ch,006h,026h,079h,00dh,006h,001h,026h,07ah,04bh,00eh,0ffh	; 608c
; 2, _ _: AT 43; SAME 38,67; ZERO 68; PLUS 113,1; EQ 113,4; MESSAGE 125; SET 113
	defb 000h,02bh,04ch,026h,043h,00bh,044h,031h,071h,001h,00dh,071h,004h,026h,07dh,02fh	; 609a
	defb 071h,0ffh	; 60aa
; 2, _ _: AT 51; NOTSAME 38,67; MESSAGE 173; PROCESS 31
	defb 000h,033h,050h,026h,043h,026h,0adh,04bh,01fh,0ffh	; 60ac
; 2, _ _: AT 51; NOTZERO 68; MESSAGE 173; PROCESS 31
	defb 000h,033h,00ch,044h,026h,0adh,04bh,01fh,0ffh	; 60b6
; 2, _ _: AT 51; SAME 38,67; ZERO 68; SET 74
	defb 000h,033h,04ch,026h,043h,00bh,044h,02fh,04ah,0ffh	; 60bf
; 2, _ _: AT 51; ZERO 123; ISAT 12,51; MESSAGE 222; SET 123
	defb 000h,033h,00bh,07bh,037h,00ch,033h,026h,0deh,02fh,07bh,0ffh	; 60c9
; 2, _ _: AT 52; CARRIED 15; SWAP 15,16; MESSAGE 225
	defb 000h,034h,008h,00fh,02dh,00fh,010h,026h,0e1h,0ffh	; 60d5
; 2, _ _: AT 52; WORN 15; MESSAGE 226
	defb 000h,034h,006h,00fh,026h,0e2h,0ffh	; 60df
; 2, _ _: AT 52; PRESENT 14; DESTROY 14; SET 132
	defb 000h,034h,004h,00eh,02bh,00eh,02fh,084h,0ffh	; 60e6
; 2, _ _: AT 52; NOTZERO 132; MESSAGE 155
	defb 000h,034h,00ch,084h,026h,09bh,0ffh	; 60ef
; 2, _ _: AT 52; ZERO 8; MESSAGE 173; PROCESS 31
	defb 000h,034h,00bh,008h,026h,0adh,04bh,01fh,0ffh	; 60f6
; 2, _ _: NOTAT 52; LET 8,8
	defb 001h,034h,033h,008h,008h,0ffh	; 60ff

; ----- proceso 2: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_2:
; _ _
	defb 0ffh,0ffh,015h,060h	; 6105
; _ _
	defb 0ffh,0ffh,01dh,060h	; 6109
; _ _
	defb 0ffh,0ffh,024h,060h	; 610d
; _ _
	defb 0ffh,0ffh,02ch,060h	; 6111
; _ _
	defb 0ffh,0ffh,03dh,060h	; 6115
; _ _
	defb 0ffh,0ffh,04dh,060h	; 6119
; _ _
	defb 0ffh,0ffh,05ah,060h	; 611d
; _ _
	defb 0ffh,0ffh,06ch,060h	; 6121
; _ _
	defb 0ffh,0ffh,072h,060h	; 6125
; _ _
	defb 0ffh,0ffh,07ah,060h	; 6129
; _ _
	defb 0ffh,0ffh,08ch,060h	; 612d
; _ _
	defb 0ffh,0ffh,09ah,060h	; 6131
; _ _
	defb 0ffh,0ffh,0ach,060h	; 6135
; _ _
	defb 0ffh,0ffh,0b6h,060h	; 6139
; _ _
	defb 0ffh,0ffh,0bfh,060h	; 613d
; _ _
	defb 0ffh,0ffh,0c9h,060h	; 6141
; _ _
	defb 0ffh,0ffh,0d5h,060h	; 6145
; _ _
	defb 0ffh,0ffh,0dfh,060h	; 6149
; _ _
	defb 0ffh,0ffh,0e6h,060h	; 614d
; _ _
	defb 0ffh,0ffh,0efh,060h	; 6151
; _ _
	defb 0ffh,0ffh,0f6h,060h	; 6155
; _ _
	defb 0ffh,0ffh,0ffh,060h	; 6159
; fin del proceso 2
	defb 000h,000h	; 615d
; 3, _ _: WHATO
	defb 064h,0ffh	; 615f
; 3, _ _: NOTZERO 0; ABSENT 0; SYSMESS 0; DONE
	defb 00ch,000h,005h,000h,036h,000h,016h,0ffh	; 6161
; 3, _ CHATS: PRESENT 7; NOTZERO 101; MES 18; PRINT 102; MESSAGE 19; DONE
	defb 004h,007h,00ch,065h,04dh,012h,035h,066h,026h,013h,016h,0ffh	; 6169
; 3, _ CHATS: PRESENT 7; MESSAGE 104; DONE
	defb 004h,007h,026h,068h,016h,0ffh	; 6175
; 3, _ PETAC: PRESENT 2; MES 108
	defb 004h,002h,04dh,06ch,0ffh	; 617b
; 3, _ PETAC: PREP 253; PRESENT 2; WEIGH 2,120; GT 120,5; MES 111; LISTAT 2; DONE
	defb 044h,0fdh,004h,002h,059h,002h,078h,00eh,078h,005h,04dh,06fh,04ah,002h,016h,0ffh	; 6180
; 3, _ PETAC: PREP 253; PRESENT 2; MESSAGE 209; DONE
	defb 044h,0fdh,004h,002h,026h,0d1h,016h,0ffh	; 6190
; 3, _ TALIS: PRESENT 4; MESSAGE 98; DONE
	defb 004h,004h,026h,062h,016h,0ffh	; 6198
; 3, _ CHISQ: AT 11; ISAT 10,252; CLEAR 34
	defb 000h,00bh,037h,00ah,0fch,030h,022h,0ffh	; 619e
; 3, _ GéNER: AT 11; ISAT 10,252; MESSAGE 12; DONE
	defb 000h,00bh,037h,00ah,0fch,026h,00ch,016h,0ffh	; 61a6
; 3, _ GéNER: AT 11; MESSAGE 3; DONE
	defb 000h,00bh,026h,003h,016h,0ffh	; 61af
; 3, _ ANTOR: PRESENT 0; MESSAGE 2; DONE
	defb 004h,000h,026h,002h,016h,0ffh	; 61b5
; 3, _ AGUA: PRESENT 13; MESSAGE 170; DONE
	defb 004h,00dh,026h,0aah,016h,0ffh	; 61bb
; 3, _ CRIA: PRESENT 14; MESSAGE 210; DONE
	defb 004h,00eh,026h,0d2h,016h,0ffh	; 61c1
; 3, _ ESCAR: PRESENT 12; ZERO 107; MESSAGE 105; DONE
	defb 004h,00ch,00bh,06bh,026h,069h,016h,0ffh	; 61c7
; 3, _ ESCAR: PRESENT 12; MESSAGE 211; DONE
	defb 004h,00ch,026h,0d3h,016h,0ffh	; 61cf
; 3, _ KEPHE: AT 52; MESSAGE 224; DONE
	defb 000h,034h,026h,0e0h,016h,0ffh	; 61d5
; 3, _ KEPHE: AT 51; ZERO 123; MESSAGE 224; DONE
	defb 000h,033h,00bh,07bh,026h,0e0h,016h,0ffh	; 61db
; 3, _ ANK: PRESENT 6; MESSAGE 212; DONE
	defb 004h,006h,026h,0d4h,016h,0ffh	; 61e3
; 3, _ CARTO: PRESENT 8
	defb 004h,008h,0ffh	; 61e9
; 3, _ ANILL: PRESENT 15
	defb 004h,00fh,0ffh	; 61ec
; 3, _ VENDE: AT 11; MESSAGE 213; DONE
	defb 000h,00bh,026h,0d5h,016h,0ffh	; 61ef
; 3, _ GENTE: AT 10; MESSAGE 70; DONE
	defb 000h,00ah,026h,046h,016h,0ffh	; 61f5
; 3, _ MARCA: AT 10; MESSAGE 169; DONE
	defb 000h,00ah,026h,0a9h,016h,0ffh	; 61fb
; 3, _ TUARE: AT 43; MESSAGE 124; DONE
	defb 000h,02bh,026h,07ch,016h,0ffh	; 6201
; 3, _ TAURU: NOTAT 13; ZERO 66; MESSAGE 17; DONE
	defb 001h,00dh,00bh,042h,026h,011h,016h,0ffh	; 6207
; 3, _ TAURU: MES 44; MESSAGE 141; DONE
	defb 04dh,02ch,026h,08dh,016h,0ffh	; 620f
; 3, _ CADáV: NOTZERO 68; SAME 38,67; MESSAGE 47; DONE
	defb 00ch,044h,04ch,026h,043h,026h,02fh,016h,0ffh	; 6215
; 3, _ FIDEO: NOTZERO 68; SAME 38,67; MESSAGE 47; DONE
	defb 00ch,044h,04ch,026h,043h,026h,02fh,016h,0ffh	; 621e
; 3, _ FIDEO: SAME 38,67; MES 48; MESSAGE 141; WEIGH 9,120; GT 120,5; MES 205; LISTAT 9
	defb 04ch,026h,043h,04dh,030h,026h,08dh,059h,009h,078h,00eh,078h,005h,04dh,0cdh,04ah	; 6227
	defb 009h,0ffh	; 6237
; 3, _ FIDEO: SAME 38,67; DONE
	defb 04ch,026h,043h,016h,0ffh	; 6239
; 3, _ FIDEO: MESSAGE 17; DONE
	defb 026h,011h,016h,0ffh	; 623e
; 3, _ ANCIA: AT 32; ZERO 152; MES 14; MESSAGE 141; DONE
	defb 000h,020h,00bh,098h,04dh,00eh,026h,08dh,016h,0ffh	; 6242
; 3, _ ANCIA: AT 19; ZERO 69; MESSAGE 217; DONE
	defb 000h,013h,00bh,045h,026h,0d9h,016h,0ffh	; 624c
; 3, _ ANCIA: MESSAGE 17; DONE
	defb 026h,011h,016h,0ffh	; 6254
; 3, _ MARTT: AT 20; MESSAGE 218; DONE
	defb 000h,014h,026h,0dah,016h,0ffh	; 6258
; 3, _ AD: MESSAGE 51; DONE
	defb 026h,033h,016h,0ffh	; 625e
; 3, _ ESTAT: AT 16; ZERO 61; MESSAGE 25; DONE
	defb 000h,010h,00bh,03dh,026h,019h,016h,0ffh	; 6262
; 3, _ ESTAT: AT 16; MESSAGE 34; DONE
	defb 000h,010h,026h,022h,016h,0ffh	; 626a
; 3, _ BOCA: AT 16; MESSAGE 215; DONE
	defb 000h,010h,026h,0d7h,016h,0ffh	; 6270
; 3, _ BARCA: ATGT 44; ATLT 47; MESSAGE 198; DONE
	defb 002h,02ch,003h,02fh,026h,0c6h,016h,0ffh	; 6276
; 3, _ PUERT: AT 16; MESSAGE 29; DONE
	defb 000h,010h,026h,01dh,016h,0ffh	; 627e
; 3, _ ALDAB: AT 16; MESSAGE 31; DONE
	defb 000h,010h,026h,01fh,016h,0ffh	; 6284
; 3, _ COCOD: ATGT 44; ATLT 47; MESSAGE 190; DONE
	defb 002h,02ch,003h,02fh,026h,0beh,016h,0ffh	; 628a
; 3, _ CADáV: NOTZERO 97; MESSAGE 94
	defb 00ch,061h,026h,05eh,0ffh	; 6292
; 3, _ CADáV: ATGT 38; ATLT 42; NOTZERO 5; MESSAGE 201; DONE
	defb 002h,026h,003h,02ah,00ch,005h,026h,0c9h,016h,0ffh	; 6297
; 3, _ CATAF: ATGT 38; ATLT 42; NOTZERO 5; MESSAGE 207; PROCESS 34; DONE
	defb 002h,026h,003h,02ah,00ch,005h,026h,0cfh,04bh,022h,016h,0ffh	; 62a1
; 3, _ CATAF: ATGT 38; ATLT 42; MESSAGE 207; DONE
	defb 002h,026h,003h,02ah,026h,0cfh,016h,0ffh	; 62ad
; 3, _ PIRáM: AT 35; MESSAGE 81; DONE
	defb 000h,023h,026h,051h,016h,0ffh	; 62b5
; 3, _ _: EQ 51,255; MESSAGE 26; DONE
	defb 00dh,033h,0ffh,026h,01ah,016h,0ffh	; 62bb
; 3, _ _: ABSENT @51; AUTOG; DONE
	defb 085h,033h,01fh,016h,0ffh	; 62c2
; 3, _ _: NOTZERO 56; MESSAGE 11; DONE
	defb 00ch,038h,026h,00bh,016h,0ffh	; 62c7
; 3, _ _: NOTZERO 57; GT 54,253; MESSAGE 9; DONE
	defb 00ch,039h,00eh,036h,0fdh,026h,009h,016h,0ffh	; 62cd
; 3, _ _: MESSAGE 10
	defb 026h,00ah,0ffh	; 62d6

; ----- proceso 3: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_3:
; _ _
	defb 0ffh,0ffh,05fh,061h	; 62d9
; _ _
	defb 0ffh,0ffh,061h,061h	; 62dd
; _ CHATS
	defb 0ffh,043h,069h,061h	; 62e1
; _ CHATS
	defb 0ffh,043h,075h,061h	; 62e5
; _ PETAC
	defb 0ffh,033h,07bh,061h	; 62e9
; _ PETAC
	defb 0ffh,033h,080h,061h	; 62ed
; _ PETAC
	defb 0ffh,033h,090h,061h	; 62f1
; _ TALIS
	defb 0ffh,038h,098h,061h	; 62f5
; _ CHISQ
	defb 0ffh,048h,09eh,061h	; 62f9
; _ GéNER
	defb 0ffh,08ah,0a6h,061h	; 62fd
; _ GéNER
	defb 0ffh,08ah,0afh,061h	; 6301
; _ ANTOR
	defb 0ffh,032h,0b5h,061h	; 6305
; _ AGUA
	defb 0ffh,07bh,0bbh,061h	; 6309
; _ CRIA
	defb 0ffh,06dh,0c1h,061h	; 630d
; _ ESCAR
	defb 0ffh,077h,0c7h,061h	; 6311
; _ ESCAR
	defb 0ffh,077h,0cfh,061h	; 6315
; _ KEPHE
	defb 0ffh,073h,0d5h,061h	; 6319
; _ KEPHE
	defb 0ffh,073h,0dbh,061h	; 631d
; _ ANK
	defb 0ffh,069h,0e3h,061h	; 6321
; _ CARTO
	defb 0ffh,078h,0e9h,061h	; 6325
; _ ANILL
	defb 0ffh,04fh,0ech,061h	; 6329
; _ VENDE
	defb 0ffh,061h,0efh,061h	; 632d
; _ GENTE
	defb 0ffh,070h,0f5h,061h	; 6331
; _ MARCA
	defb 0ffh,086h,0fbh,061h	; 6335
; _ TUARE
	defb 0ffh,07ah,001h,062h	; 6339
; _ TAURU
	defb 0ffh,041h,007h,062h	; 633d
; _ TAURU
	defb 0ffh,041h,00fh,062h	; 6341
; _ CADáV
	defb 0ffh,03ah,015h,062h	; 6345
; _ FIDEO
	defb 0ffh,042h,01eh,062h	; 6349
; _ FIDEO
	defb 0ffh,042h,027h,062h	; 634d
; _ FIDEO
	defb 0ffh,042h,039h,062h	; 6351
; _ FIDEO
	defb 0ffh,042h,03eh,062h	; 6355
; _ ANCIA
	defb 0ffh,06ah,042h,062h	; 6359
; _ ANCIA
	defb 0ffh,06ah,04ch,062h	; 635d
; _ ANCIA
	defb 0ffh,06ah,054h,062h	; 6361
; _ MARTT
	defb 0ffh,06eh,058h,062h	; 6365
; _ AD
	defb 0ffh,06ch,05eh,062h	; 6369
; _ ESTAT
	defb 0ffh,081h,062h,062h	; 636d
; _ ESTAT
	defb 0ffh,081h,06ah,062h	; 6371
; _ BOCA
	defb 0ffh,082h,070h,062h	; 6375
; _ BARCA
	defb 0ffh,064h,076h,062h	; 6379
; _ PUERT
	defb 0ffh,036h,07eh,062h	; 637d
; _ ALDAB
	defb 0ffh,06bh,084h,062h	; 6381
; _ COCOD
	defb 0ffh,07fh,08ah,062h	; 6385
; _ CADáV
	defb 0ffh,03ah,092h,062h	; 6389
; _ CADáV
	defb 0ffh,03ah,097h,062h	; 638d
; _ CATAF
	defb 0ffh,080h,0a1h,062h	; 6391
; _ CATAF
	defb 0ffh,080h,0adh,062h	; 6395
; _ PIRáM
	defb 0ffh,076h,0b5h,062h	; 6399
; _ _
	defb 0ffh,0ffh,0bbh,062h	; 639d
; _ _
	defb 0ffh,0ffh,0c2h,062h	; 63a1
; _ _
	defb 0ffh,0ffh,0c7h,062h	; 63a5
; _ _
	defb 0ffh,0ffh,0cdh,062h	; 63a9
; _ _
	defb 0ffh,0ffh,0d6h,062h	; 63ad
; fin del proceso 3
	defb 000h,000h	; 63b1
; 4, _ _: NOTAT 11; MESSAGE 17; DONE
	defb 001h,00bh,026h,011h,016h,0ffh	; 63b3
; 4, _ _: PARSE
	defb 049h,0ffh	; 63b9
; 4, _ VENDE: LET 33,34
	defb 033h,021h,022h,0ffh	; 63bb
; 4, DAR CHATS: LET 33,34; LET 34,72
	defb 033h,021h,022h,033h,022h,048h,0ffh	; 63bf
; 4, COMPR CHISQ: ISAT 10,252; LET 33,43
	defb 037h,00ah,0fch,033h,021h,02bh,0ffh	; 63c6
; 4, COMPR _: ISAT 10,252; MESSAGE 12; DONE
	defb 037h,00ah,0fch,026h,00ch,016h,0ffh	; 63cd
; 4, COMPR _: MESSAGE 3; DONE
	defb 026h,003h,016h,0ffh	; 63d4
; 4, _ _: MES 4
	defb 04dh,004h,0ffh	; 63d8
; 4, _ BUENA: MESSAGE 75; DONE
	defb 026h,04bh,016h,0ffh	; 63db
; 4, DAME _: ISAT 10,252; LET 34,72; LET 103,24; PROCESS 9; DONE
	defb 037h,00ah,0fch,033h,022h,048h,033h,067h,018h,04bh,009h,016h,0ffh	; 63df
; 4, AYUDA _: MESSAGE 8; DONE
	defb 026h,008h,016h,0ffh	; 63ec
; 4, _ _: PROCESS 40
	defb 04bh,028h,0ffh	; 63f0

; ----- proceso 4: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_4:
; _ _
	defb 0ffh,0ffh,0b3h,063h	; 63f3
; _ _
	defb 0ffh,0ffh,0b9h,063h	; 63f7
; _ VENDE
	defb 0ffh,061h,0bbh,063h	; 63fb
; DAR CHATS
	defb 030h,043h,0bfh,063h	; 63ff
; COMPR CHISQ
	defb 022h,048h,0c6h,063h	; 6403
; COMPR _
	defb 022h,0ffh,0cdh,063h	; 6407
; COMPR _
	defb 022h,0ffh,0d4h,063h	; 640b
; _ _
	defb 0ffh,0ffh,0d8h,063h	; 640f
; _ BUENA
	defb 0ffh,049h,0dbh,063h	; 6413
; DAME _
	defb 02bh,0ffh,0dfh,063h	; 6417
; AYUDA _
	defb 029h,0ffh,0ech,063h	; 641b
; _ _
	defb 0ffh,0ffh,0f0h,063h	; 641f
; fin del proceso 4
	defb 000h,000h	; 6423
; 5, _ _: ZERO 66; DONE
	defb 00bh,042h,016h,0ffh	; 6425
; 5, _ _: NOTZERO 64; DONE
	defb 00ch,040h,016h,0ffh	; 6429
; 5, _ _: ZERO 135; CHANCE 1; SET 135; MES 44; MESSAGE 45
	defb 00bh,087h,00ah,001h,02fh,087h,04dh,02ch,026h,02dh,0ffh	; 642d

; ----- proceso 5: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_5:
; _ _
	defb 0ffh,0ffh,025h,064h	; 6438
; _ _
	defb 0ffh,0ffh,029h,064h	; 643c
; _ _
	defb 0ffh,0ffh,02dh,064h	; 6440
; fin del proceso 5
	defb 000h,000h	; 6444
; 6, _ _: ZERO 66; NOTAT 13; MESSAGE 17; DONE
	defb 00bh,042h,001h,00dh,026h,011h,016h,0ffh	; 6446
; 6, _ _: NOTZERO 64; MESSAGE 17; DONE
	defb 00ch,040h,026h,011h,016h,0ffh	; 644e
; 6, _ _: MES 44; PARSE
	defb 04dh,02ch,049h,0ffh	; 6454
; 6, ABRE CATAF: LET 33,54
	defb 033h,021h,036h,0ffh	; 6458
; 6, LEVAN _: AT 39; ZERO 98; MESSAGE 96; SAME 38,67; ZERO 68; MESSAGE 107
	defb 000h,027h,00bh,062h,026h,060h,04ch,026h,043h,00bh,044h,026h,06bh,0ffh	; 645c
; 6, LEVAN _: AT 39; ZERO 98; DONE
	defb 000h,027h,00bh,062h,016h,0ffh	; 646a
; 6, LEVAN CATAF: ATGT 38; ATLT 42; ZERO 5; MESSAGE 49; MESSAGE 93; LET 5,6; DONE
	defb 002h,026h,003h,02ah,00bh,005h,026h,031h,026h,05dh,033h,005h,006h,016h,0ffh	; 6470
; 6, LEVAN CATAF: ATGT 38; ATLT 42; MESSAGE 100; DONE
	defb 002h,026h,003h,02ah,026h,064h,016h,0ffh	; 647f
; 6, LEVAN FIDEO: SAME 38,67; MESSAGE 6; DONE
	defb 04ch,026h,043h,026h,006h,016h,0ffh	; 6487
; 6, ARRAN FIDEO: SAME 38,67; MESSAGE 6; DONE
	defb 04ch,026h,043h,026h,006h,016h,0ffh	; 648e
; 6, ARRAN _: MESSAGE 174; DONE
	defb 026h,0aeh,016h,0ffh	; 6495
; 6, DAR _: MESSAGE 174; DONE
	defb 026h,0aeh,016h,0ffh	; 6499
; 6, CERRA CATAF: LET 33,59
	defb 033h,021h,03bh,0ffh	; 649d
; 6, DEJA CATAF: LET 33,59
	defb 033h,021h,03bh,0ffh	; 64a1
; 6, DEJA CATAF: ATGT 38; ATLT 42; NOTZERO 5; MESSAGE 49; MESSAGE 99; NOTZERO 97; CLEAR 5; MESSAGE 172; CLEAR 97; DONE
	defb 002h,026h,003h,02ah,00ch,005h,026h,031h,026h,063h,00ch,061h,030h,005h,026h,0ach	; 64a5
	defb 030h,061h,016h,0ffh	; 64b5
; 6, DEJA CATAF: ATGT 38; ATLT 42; NOTZERO 5; CLEAR 5; DONE
	defb 002h,026h,003h,02ah,00ch,005h,030h,005h,016h,0ffh	; 64b9
; 6, ATACA CADEN: AT 52; LET 33,16; LET 34,114
	defb 000h,034h,033h,021h,010h,033h,022h,072h,0ffh	; 64c3
; 6, DEJA CLAUD: AT 52; MESSAGE 49; ZERO 133; NOTZERO 132; SET 133; MESSAGE 157; DONE
	defb 000h,034h,026h,031h,00bh,085h,00ch,084h,02fh,085h,026h,09dh,016h,0ffh	; 64cc
; 6, DEJA CLAUD: AT 52; MESSAGE 156; MESSAGE 173; PROCESS 14
	defb 000h,034h,026h,09ch,026h,0adh,04bh,00eh,0ffh	; 64da
; 6, ABRE _: AT 16; MESSAGE 189; DONE
	defb 000h,010h,026h,0bdh,016h,0ffh	; 64e3
; 6, ATACA _: AT 16; MESSAGE 189; DONE
	defb 000h,010h,026h,0bdh,016h,0ffh	; 64e9
; 6, ATACA _: MESSAGE 96; DONE
	defb 026h,060h,016h,0ffh	; 64ef
; 6, NADA _: ATGT 44; ATLT 47; MESSAGE 189; DONE
	defb 002h,02ch,003h,02fh,026h,0bdh,016h,0ffh	; 64f3
; 6, VAMON _: MESSAGE 49; SET 66; DONE
	defb 026h,031h,02fh,042h,016h,0ffh	; 64fb
; 6, SíGUE _: MESSAGE 49; SET 66; DONE
	defb 026h,031h,02fh,042h,016h,0ffh	; 6501
; 6, DORMI _: AT 16; SET 96
	defb 000h,010h,02fh,060h,0ffh	; 6507
; 6, DORMI _: MESSAGE 49; DONE
	defb 026h,031h,016h,0ffh	; 650c
; 6, ENTRA _: AT 16; NOTZERO 62; MESSAGE 49; MESSAGE 39; PAUSE 100; MES 40; MESSAGE 42; PROCESS 14
	defb 000h,010h,00ch,03eh,026h,031h,026h,027h,023h,064h,04dh,028h,026h,02ah,04bh,00eh	; 6510
	defb 0ffh	; 6520
; 6, ENTRA _: MESSAGE 96; DONE
	defb 026h,060h,016h,0ffh	; 6521
; 6, _ _: NOUN2 63; MESSAGE 21; DONE
	defb 045h,03fh,026h,015h,016h,0ffh	; 6525
; 6, _ CABRó: MESSAGE 21; DONE
	defb 026h,015h,016h,0ffh	; 652b
; 6, DAME _: MESSAGE 96; DONE
	defb 026h,060h,016h,0ffh	; 652f
; 6, _ BUENA: MESSAGE 62; DONE
	defb 026h,03eh,016h,0ffh	; 6533
; 6, AYUDA _: MESSAGE 164; DONE
	defb 026h,0a4h,016h,0ffh	; 6537
; 6, _ _: SAME 38,67; NOTZERO 68; MESSAGE 52; DONE
	defb 04ch,026h,043h,00ch,044h,026h,034h,016h,0ffh	; 653b
; 6, _ _: PROCESS 40
	defb 04bh,028h,0ffh	; 6544

; ----- proceso 6: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_6:
; _ _
	defb 0ffh,0ffh,046h,064h	; 6547
; _ _
	defb 0ffh,0ffh,04eh,064h	; 654b
; _ _
	defb 0ffh,0ffh,054h,064h	; 654f
; ABRE CATAF
	defb 01eh,080h,058h,064h	; 6553
; LEVAN _
	defb 036h,0ffh,05ch,064h	; 6557
; LEVAN _
	defb 036h,0ffh,06ah,064h	; 655b
; LEVAN CATAF
	defb 036h,080h,070h,064h	; 655f
; LEVAN CATAF
	defb 036h,080h,07fh,064h	; 6563
; LEVAN FIDEO
	defb 036h,042h,087h,064h	; 6567
; ARRAN FIDEO
	defb 00fh,042h,08eh,064h	; 656b
; ARRAN _
	defb 00fh,0ffh,095h,064h	; 656f
; DAR _
	defb 030h,0ffh,099h,064h	; 6573
; CERRA CATAF
	defb 01fh,080h,09dh,064h	; 6577
; DEJA CATAF
	defb 010h,080h,0a1h,064h	; 657b
; DEJA CATAF
	defb 010h,080h,0a5h,064h	; 657f
; DEJA CATAF
	defb 010h,080h,0b9h,064h	; 6583
; ATACA CADEN
	defb 025h,088h,0c3h,064h	; 6587
; DEJA CLAUD
	defb 010h,072h,0cch,064h	; 658b
; DEJA CLAUD
	defb 010h,072h,0dah,064h	; 658f
; ABRE _
	defb 01eh,0ffh,0e3h,064h	; 6593
; ATACA _
	defb 025h,0ffh,0e9h,064h	; 6597
; ATACA _
	defb 025h,0ffh,0efh,064h	; 659b
; NADA _
	defb 041h,0ffh,0f3h,064h	; 659f
; VAMON _
	defb 023h,0ffh,0fbh,064h	; 65a3
; SíGUE _
	defb 02ah,0ffh,001h,065h	; 65a7
; DORMI _
	defb 028h,0ffh,007h,065h	; 65ab
; DORMI _
	defb 028h,0ffh,00ch,065h	; 65af
; ENTRA _
	defb 007h,0ffh,010h,065h	; 65b3
; ENTRA _
	defb 007h,0ffh,021h,065h	; 65b7
; _ _
	defb 0ffh,0ffh,025h,065h	; 65bb
; _ CABRó
	defb 0ffh,03fh,02bh,065h	; 65bf
; DAME _
	defb 02bh,0ffh,02fh,065h	; 65c3
; _ BUENA
	defb 0ffh,049h,033h,065h	; 65c7
; AYUDA _
	defb 029h,0ffh,037h,065h	; 65cb
; _ _
	defb 0ffh,0ffh,03bh,065h	; 65cf
; _ _
	defb 0ffh,0ffh,044h,065h	; 65d3
; fin del proceso 6
	defb 000h,000h	; 65d7
; 7, _ _: NOTZERO 68; MESSAGE 30; DONE
	defb 00ch,044h,026h,01eh,016h,0ffh	; 65d9
; 7, _ _: NOTSAME 38,67; MESSAGE 17; DONE
	defb 050h,026h,043h,026h,011h,016h,0ffh	; 65df
; 7, _ _: MES 48; PARSE
	defb 04dh,030h,049h,0ffh	; 65e6
; 7, _ _: NOUN2 63; MESSAGE 21; DONE
	defb 045h,03fh,026h,015h,016h,0ffh	; 65ea
; 7, _ CABRó: CHANCE 50; MESSAGE 6; DONE
	defb 00ah,032h,026h,006h,016h,0ffh	; 65f0
; 7, _ CABRó: MESSAGE 21; DONE
	defb 026h,015h,016h,0ffh	; 65f6
; 7, DEJA _: PROCESS 12; DONE
	defb 04bh,00ch,016h,0ffh	; 65fa
; 7, DAME _: PROCESS 12; DONE
	defb 04bh,00ch,016h,0ffh	; 65fe
; 7, DAR _: WHATO; LT 51,255; GT 51,1; CARRIED @51; PLACE @51,9; MESSAGE 204; DONE
	defb 064h,00fh,033h,0ffh,00eh,033h,001h,088h,033h,0aeh,033h,009h,026h,0cch,016h,0ffh	; 6602
; 7, DAR _: LT 51,2; MESSAGE 202; DONE
	defb 00fh,033h,002h,026h,0cah,016h,0ffh	; 6612
; 7, ENTRA _: AT 16; NOTZERO 62; MESSAGE 49; MESSAGE 39; PAUSE 100; MES 41; MESSAGE 42; PROCESS 14
	defb 000h,010h,00ch,03eh,026h,031h,026h,027h,023h,064h,04dh,029h,026h,02ah,04bh,00eh	; 6619
	defb 0ffh	; 6629
; 7, AYUDA _: AT 39; ZERO 98; LET 33,57
	defb 000h,027h,00bh,062h,033h,021h,039h,0ffh	; 662a
; 7, MENEA _: AT 39; ZERO 98; MESSAGE 49; MESSAGE 120; SET 98; DONE
	defb 000h,027h,00bh,062h,026h,031h,026h,078h,02fh,062h,016h,0ffh	; 6632
; 7, ENTRA _: MESSAGE 96; DONE
	defb 026h,060h,016h,0ffh	; 663e
; 7, ATACA _: MESSAGE 96; DONE
	defb 026h,060h,016h,0ffh	; 6642
; 7, ABRE _: MESSAGE 96; DONE
	defb 026h,060h,016h,0ffh	; 6646
; 7, CERRA _: MESSAGE 96; DONE
	defb 026h,060h,016h,0ffh	; 664a
; 7, LEVAN _: MESSAGE 96; DONE
	defb 026h,060h,016h,0ffh	; 664e
; 7, BAILA _: MESSAGE 49; AT 43; LT 113,255; MESSAGE 125; SET 113; DONE
	defb 026h,031h,000h,02bh,00fh,071h,0ffh,026h,07dh,02fh,071h,016h,0ffh	; 6652
; 7, BAILA _: MESSAGE 193; NOTZERO 66; MES 44; MESSAGE 145
	defb 026h,0c1h,00ch,042h,04dh,02ch,026h,091h,0ffh	; 665f
; 7, BAILA _: DONE
	defb 016h,0ffh	; 6668
; 7, DORMI _: MESSAGE 49; AT 16; ZERO 96; SET 96; DONE
	defb 026h,031h,000h,010h,00bh,060h,02fh,060h,016h,0ffh	; 666a
; 7, DORMI _: CLEAR 74; CLEAR 71; DONE
	defb 030h,04ah,030h,047h,016h,0ffh	; 6674
; 7, SACA PALA: AT 40; LET 33,15
	defb 000h,028h,033h,021h,00fh,0ffh	; 667a
; 7, ARRAN PALA: AT 40; ISAT 11,252; MESSAGE 49; PLACE 11,9; WHATO; MESSAGE 206; DONE
	defb 000h,028h,037h,00bh,0fch,026h,031h,02eh,00bh,009h,064h,026h,0ceh,016h,0ffh	; 6680
; 7, SACA CARTO: AT 39; LET 33,15
	defb 000h,027h,033h,021h,00fh,0ffh	; 668f
; 7, ARRAN CARTO: AT 39; ISAT 8,252; MESSAGE 49; PLACE 8,9; WHATO; MESSAGE 206; DONE
	defb 000h,027h,037h,008h,0fch,026h,031h,02eh,008h,009h,064h,026h,0ceh,016h,0ffh	; 6695
; 7, NADA _: ATGT 44; ATLT 47; MESSAGE 188; PROCESS 29; DONE
	defb 002h,02ch,003h,02fh,026h,0bch,04bh,01dh,016h,0ffh	; 66a4
; 7, VAMON CONMI: LET 33,42
	defb 033h,021h,02ah,0ffh	; 66ae
; 7, VAMON _: GT 34,4; LET 33,42
	defb 00eh,022h,004h,033h,021h,02ah,0ffh	; 66b2
; 7, SíGUE _: SET 74; MESSAGE 49; DONE
	defb 02fh,04ah,026h,031h,016h,0ffh	; 66b9
; 7, _ _: LT 34,5; CLEAR 74; COPYFF 34,70; SET 71; MESSAGE 69; DONE
	defb 00fh,022h,005h,030h,04ah,03bh,022h,046h,02fh,047h,026h,045h,016h,0ffh	; 66bf
; 7, _ _: LT 33,5; CLEAR 74; COPYFF 33,70; SET 71; MESSAGE 69; DONE
	defb 00fh,021h,005h,030h,04ah,03bh,021h,046h,02fh,047h,026h,045h,016h,0ffh	; 66cd
; 7, _ BUENA: MESSAGE 62; DONE
	defb 026h,03eh,016h,0ffh	; 66db
; 7, AYUDA _: MESSAGE 164; DONE
	defb 026h,0a4h,016h,0ffh	; 66df
; 7, _ _: ZERO 71; ZERO 74; MESSAGE 73; DONE
	defb 00bh,047h,00bh,04ah,026h,049h,016h,0ffh	; 66e3
; 7, _ _: NOTZERO 0; ABSENT 0; MESSAGE 144; DONE
	defb 00ch,000h,005h,000h,026h,090h,016h,0ffh	; 66eb
; 7, _ _: PROCESS 40
	defb 04bh,028h,0ffh	; 66f3

; ----- proceso 7: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_7:
; _ _
	defb 0ffh,0ffh,0d9h,065h	; 66f6
; _ _
	defb 0ffh,0ffh,0dfh,065h	; 66fa
; _ _
	defb 0ffh,0ffh,0e6h,065h	; 66fe
; _ _
	defb 0ffh,0ffh,0eah,065h	; 6702
; _ CABRó
	defb 0ffh,03fh,0f0h,065h	; 6706
; _ CABRó
	defb 0ffh,03fh,0f6h,065h	; 670a
; DEJA _
	defb 010h,0ffh,0fah,065h	; 670e
; DAME _
	defb 02bh,0ffh,0feh,065h	; 6712
; DAR _
	defb 030h,0ffh,002h,066h	; 6716
; DAR _
	defb 030h,0ffh,012h,066h	; 671a
; ENTRA _
	defb 007h,0ffh,019h,066h	; 671e
; AYUDA _
	defb 029h,0ffh,02ah,066h	; 6722
; MENEA _
	defb 039h,0ffh,032h,066h	; 6726
; ENTRA _
	defb 007h,0ffh,03eh,066h	; 672a
; ATACA _
	defb 025h,0ffh,042h,066h	; 672e
; ABRE _
	defb 01eh,0ffh,046h,066h	; 6732
; CERRA _
	defb 01fh,0ffh,04ah,066h	; 6736
; LEVAN _
	defb 036h,0ffh,04eh,066h	; 673a
; BAILA _
	defb 042h,0ffh,052h,066h	; 673e
; BAILA _
	defb 042h,0ffh,05fh,066h	; 6742
; BAILA _
	defb 042h,0ffh,068h,066h	; 6746
; DORMI _
	defb 028h,0ffh,06ah,066h	; 674a
; DORMI _
	defb 028h,0ffh,074h,066h	; 674e
; SACA PALA
	defb 018h,079h,07ah,066h	; 6752
; ARRAN PALA
	defb 00fh,079h,080h,066h	; 6756
; SACA CARTO
	defb 018h,078h,08fh,066h	; 675a
; ARRAN CARTO
	defb 00fh,078h,095h,066h	; 675e
; NADA _
	defb 041h,0ffh,0a4h,066h	; 6762
; VAMON CONMI
	defb 023h,04bh,0aeh,066h	; 6766
; VAMON _
	defb 023h,0ffh,0b2h,066h	; 676a
; SíGUE _
	defb 02ah,0ffh,0b9h,066h	; 676e
; _ _
	defb 0ffh,0ffh,0bfh,066h	; 6772
; _ _
	defb 0ffh,0ffh,0cdh,066h	; 6776
; _ BUENA
	defb 0ffh,049h,0dbh,066h	; 677a
; AYUDA _
	defb 029h,0ffh,0dfh,066h	; 677e
; _ _
	defb 0ffh,0ffh,0e3h,066h	; 6782
; _ _
	defb 0ffh,0ffh,0ebh,066h	; 6786
; _ _
	defb 0ffh,0ffh,0f3h,066h	; 678a
; fin del proceso 7
	defb 000h,000h	; 678e
; 8, _ _: NOTZERO 68; DONE
	defb 00ch,044h,016h,0ffh	; 6790
; 8, _ _: ZERO 67; DONE
	defb 00bh,043h,016h,0ffh	; 6794
; 8, _ _: NOTZERO 64; DONE
	defb 00ch,040h,016h,0ffh	; 6798
; 8, _ _: NOTZERO 74; COPYFF 38,67; CHANCE 1; NEWLINE; MES 48; MES 197; CLEAR 74
	defb 00ch,04ah,03bh,026h,043h,00ah,001h,034h,04dh,030h,04dh,0c5h,030h,04ah,0ffh	; 679c
; 8, _ _: SAME 38,67; DONE
	defb 04ch,026h,043h,016h,0ffh	; 67ab
; 8, _ _: RANDOM 72; LET 33,4; GT 72,24; LET 33,1
	defb 05fh,048h,033h,021h,004h,00eh,048h,018h,033h,021h,001h,0ffh	; 67b0
; 8, _ _: GT 72,49; LET 33,2
	defb 00eh,048h,031h,033h,021h,002h,0ffh	; 67bc
; 8, _ _: GT 72,74; LET 33,3
	defb 00eh,048h,04ah,033h,021h,003h,0ffh	; 67c3
; 8, _ _: NOTZERO 71; COPYFF 70,33
	defb 00ch,047h,03bh,046h,021h,0ffh	; 67ca
; 8, _ _: CLEAR 71; MOVE 67; SET 71; ZERO 100; SAME 38,67; MESSAGE 50
	defb 030h,047h,06ah,043h,02fh,047h,00bh,064h,04ch,026h,043h,026h,032h,0ffh	; 67d0

; ----- proceso 8: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_8:
; _ _
	defb 0ffh,0ffh,090h,067h	; 67de
; _ _
	defb 0ffh,0ffh,094h,067h	; 67e2
; _ _
	defb 0ffh,0ffh,098h,067h	; 67e6
; _ _
	defb 0ffh,0ffh,09ch,067h	; 67ea
; _ _
	defb 0ffh,0ffh,0abh,067h	; 67ee
; _ _
	defb 0ffh,0ffh,0b0h,067h	; 67f2
; _ _
	defb 0ffh,0ffh,0bch,067h	; 67f6
; _ _
	defb 0ffh,0ffh,0c3h,067h	; 67fa
; _ _
	defb 0ffh,0ffh,0cah,067h	; 67fe
; _ _
	defb 0ffh,0ffh,0d0h,067h	; 6802
; fin del proceso 8
	defb 000h,000h	; 6806
; 9, _ _: NOTCARR 7; MES 110; PRINT 103; MESSAGE 126; CLEAR 103; DONE
	defb 009h,007h,04dh,06eh,035h,067h,026h,07eh,030h,067h,016h,0ffh	; 6808
; 9, _ _: WHATO; COPYFF 102,104; PLUS 104,1; SUB 103,104; ZERO 104; MES 110; PRINT 103; MES 13; PRINT 102; MESSAGE 117; CLEAR 103; DONE
	defb 064h,03bh,066h,068h,031h,068h,001h,048h,067h,068h,00bh,068h,04dh,06eh,035h,067h	; 6814
	defb 04dh,00dh,035h,066h,026h,075h,030h,067h,016h,0ffh	; 6824
; 9, _ _: SUB 103,102; LT 51,255; PLACE @51,254; MESSAGE 97; DONE
	defb 048h,067h,066h,00fh,033h,0ffh,0aeh,033h,0feh,026h,061h,016h,0ffh	; 682e
; 9, _ _: MESSAGE 113
	defb 026h,071h,0ffh	; 683b

; ----- proceso 9: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_9:
; _ _
	defb 0ffh,0ffh,008h,068h	; 683e
; _ _
	defb 0ffh,0ffh,014h,068h	; 6842
; _ _
	defb 0ffh,0ffh,02eh,068h	; 6846
; _ _
	defb 0ffh,0ffh,03bh,068h	; 684a
; fin del proceso 9
	defb 000h,000h	; 684e
; 10, _ _: MESSAGE 82
	defb 026h,052h,0ffh	; 6850

; ----- proceso 10: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_10:
; _ _
	defb 0ffh,0ffh,050h,068h	; 6853
; fin del proceso 10
	defb 000h,000h	; 6857
; 11, _ _: PLUS 65,1; GT 65,50; PRESENT 14; MESSAGE 43; PROCESS 31
	defb 031h,041h,001h,00eh,041h,032h,004h,00eh,026h,02bh,04bh,01fh,0ffh	; 6859
; 11, _ _: NOTZERO 68; SAME 38,67; MES 47
	defb 00ch,044h,04ch,026h,043h,04dh,02fh,0ffh	; 6866
; 11, _ _: AT 11; ZERO 67; MES 67; MES 48; MESSAGE 62; LET 67,11; DONE
	defb 000h,00bh,00bh,043h,04dh,043h,04dh,030h,026h,03eh,033h,043h,00bh,016h,0ffh	; 686e
; 11, _ _: SET 100; PROCESS 8; AT 13; ZERO 66; NOTSAME 38,67; MES 167; MES 44; MESSAGE 62
	defb 02fh,064h,04bh,008h,000h,00dh,00bh,042h,050h,026h,043h,04dh,0a7h,04dh,02ch,026h	; 687d
	defb 03eh,0ffh	; 688d
; 11, _ _: NOTSAME 38,67; ZERO 66; DONE
	defb 050h,026h,043h,00bh,042h,016h,0ffh	; 688f
; 11, _ _: NOTZERO 64; DONE
	defb 00ch,040h,016h,0ffh	; 6896
; 11, _ _: NOTSAME 38,67; MESSAGE 167; DONE
	defb 050h,026h,043h,026h,0a7h,016h,0ffh	; 689a
; 11, _ _: NOTZERO 68; NOTZERO 66; MES 44; MESSAGE 52; DONE
	defb 00ch,044h,00ch,042h,04dh,02ch,026h,034h,016h,0ffh	; 68a1
; 11, _ _: GT 65,50; ISAT 14,9; DESTROY 14; MES 48; MES 46; MES 47; COPYFF 38,67; PROCESS 29
	defb 00eh,041h,032h,037h,00eh,009h,02bh,00eh,04dh,030h,04dh,02eh,04dh,02fh,03bh,026h	; 68ab
	defb 043h,04bh,01dh,0ffh	; 68bb
; 11, _ _: NOTZERO 0; ABSENT 0; NEWLINE; ZERO 68; MES 48; MESSAGE 144; NOTZERO 66; CHANCE 80; MES 44; MESSAGE 145
	defb 00ch,000h,005h,000h,034h,00bh,044h,04dh,030h,026h,090h,00ch,042h,00ah,050h,04dh	; 68bf
	defb 02ch,026h,091h,0ffh	; 68cf
; 11, _ _: NOTZERO 0; ABSENT 0; DONE
	defb 00ch,000h,005h,000h,016h,0ffh	; 68d3
; 11, _ _: ZERO 66; NOTAT 13; ZERO 68; MESSAGE 71
	defb 00bh,042h,001h,00dh,00bh,044h,026h,047h,0ffh	; 68d9
; 11, _ _: ZERO 66; AT 13; MESSAGE 166; MES 44; MESSAGE 62
	defb 00bh,042h,000h,00dh,026h,0a6h,04dh,02ch,026h,03eh,0ffh	; 68e2
; 11, _ _: NOTZERO 66; NOTAT 53; MESSAGE 166
	defb 00ch,042h,001h,035h,026h,0a6h,0ffh	; 68ed
; 11, _ _: ZERO 71; ZERO 74; ZERO 68; MES 48; MESSAGE 73
	defb 00bh,047h,00bh,04ah,00bh,044h,04dh,030h,026h,049h,0ffh	; 68f4

; ----- proceso 11: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_11:
; _ _
	defb 0ffh,0ffh,059h,068h	; 68ff
; _ _
	defb 0ffh,0ffh,066h,068h	; 6903
; _ _
	defb 0ffh,0ffh,06eh,068h	; 6907
; _ _
	defb 0ffh,0ffh,07dh,068h	; 690b
; _ _
	defb 0ffh,0ffh,08fh,068h	; 690f
; _ _
	defb 0ffh,0ffh,096h,068h	; 6913
; _ _
	defb 0ffh,0ffh,09ah,068h	; 6917
; _ _
	defb 0ffh,0ffh,0a1h,068h	; 691b
; _ _
	defb 0ffh,0ffh,0abh,068h	; 691f
; _ _
	defb 0ffh,0ffh,0bfh,068h	; 6923
; _ _
	defb 0ffh,0ffh,0d3h,068h	; 6927
; _ _
	defb 0ffh,0ffh,0d9h,068h	; 692b
; _ _
	defb 0ffh,0ffh,0e2h,068h	; 692f
; _ _
	defb 0ffh,0ffh,0edh,068h	; 6933
; _ _
	defb 0ffh,0ffh,0f4h,068h	; 6937
; fin del proceso 11
	defb 000h,000h	; 693b
; 12, _ _: WHATO; LT 51,255; EQ 54,9; CREATE @51; MESSAGE 97; AUTOG; DONE
	defb 064h,00fh,033h,0ffh,00dh,036h,009h,0ach,033h,026h,061h,01fh,016h,0ffh	; 693d
; 12, _ _: MESSAGE 96
	defb 026h,060h,0ffh	; 694b

; ----- proceso 12: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_12:
; _ _
	defb 0ffh,0ffh,03dh,069h	; 694e
; _ _
	defb 0ffh,0ffh,04bh,069h	; 6952
; fin del proceso 12
	defb 000h,000h	; 6956
; 13, _ _: NOTAT 32; MESSAGE 17; DONE
	defb 001h,020h,026h,011h,016h,0ffh	; 6958
; 13, _ _: NOTZERO 152; MESSAGE 17; DONE
	defb 00ch,098h,026h,011h,016h,0ffh	; 695e
; 13, _ _: MES 14; PARSE
	defb 04dh,00eh,049h,0ffh	; 6964
; 13, _ BUENA: MESSAGE 75; DONE
	defb 026h,04bh,016h,0ffh	; 6968
; 13, DAR _: MESSAGE 174; DONE
	defb 026h,0aeh,016h,0ffh	; 696c
; 13, ALLí _: LET 33,41
	defb 033h,021h,029h,0ffh	; 6970
; 13, AYUDA _: ZERO 60; MESSAGE 165; DONE
	defb 00bh,03ch,026h,0a5h,016h,0ffh	; 6974
; 13, AYUDA _: MESSAGE 171; DONE
	defb 026h,0abh,016h,0ffh	; 697a
; 13, _ GRACI: MESSAGE 216; DONE
	defb 026h,0d8h,016h,0ffh	; 697e
; 13, _ _: ZERO 60; MESSAGE 16; DONE
	defb 00bh,03ch,026h,010h,016h,0ffh	; 6982
; 13, _ _: MESSAGE 23; DONE
	defb 026h,017h,016h,0ffh	; 6988

; ----- proceso 13: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_13:
; _ _
	defb 0ffh,0ffh,058h,069h	; 698c
; _ _
	defb 0ffh,0ffh,05eh,069h	; 6990
; _ _
	defb 0ffh,0ffh,064h,069h	; 6994
; _ BUENA
	defb 0ffh,049h,068h,069h	; 6998
; DAR _
	defb 030h,0ffh,06ch,069h	; 699c
; ALLí _
	defb 034h,0ffh,070h,069h	; 69a0
; AYUDA _
	defb 029h,0ffh,074h,069h	; 69a4
; AYUDA _
	defb 029h,0ffh,07ah,069h	; 69a8
; _ GRACI
	defb 0ffh,083h,07eh,069h	; 69ac
; _ _
	defb 0ffh,0ffh,082h,069h	; 69b0
; _ _
	defb 0ffh,0ffh,088h,069h	; 69b4
; fin del proceso 13
	defb 000h,000h	; 69b8
; 14, _ _: WINDOW 1; ANYKEY; CLS; MESSAGE 38; TURNS; END
	defb 04eh,001h,018h,01dh,026h,026h,01bh,015h,0ffh	; 69ba

; ----- proceso 14: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_14:
; _ _
	defb 0ffh,0ffh,0bah,069h	; 69c3
; fin del proceso 14
	defb 000h,000h	; 69c7
; 15, _ _: WINDOW 7; CLS
	defb 04eh,007h,01dh,0ffh	; 69c9

; ----- proceso 15: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_15:
; _ _
	defb 0ffh,0ffh,0c9h,069h	; 69cd
; fin del proceso 15
	defb 000h,000h	; 69d1
DATA_proceso_16:
; fin del proceso 16
	defb 000h,000h	; 69d3
DATA_proceso_17:
; fin del proceso 17
	defb 000h,000h	; 69d5
DATA_proceso_18:
; fin del proceso 18
	defb 000h,000h	; 69d7
; 19, _ _: WINDOW 1
	defb 04eh,001h,0ffh	; 69d9

; ----- proceso 19: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_19:
; _ _
	defb 0ffh,0ffh,0d9h,069h	; 69dc
; fin del proceso 19
	defb 000h,000h	; 69e0
; 20, _ _: NOTZERO 253; PLACE 15,253
	defb 00ch,0fdh,02eh,00fh,0fdh,0ffh	; 69e2
; 20, _ _: LET 53,64; ABILITY 9,50; LET 93,43; TIME 10,1; WINDOW 2; MODE 2; WINAT 22,0; WINSIZE 40,80; CLS; WINDOW 1; WINAT 15,0; WINSIZE 8,80; CLS;
; CLEAR 83; CLEAR 84; PROCESS 19; INPUT 2,5
	defb 033h,035h,040h,05dh,009h,032h,033h,05dh,02bh,053h,00ah,001h,04eh,002h,051h,002h	; 69e8
	defb 052h,016h,000h,06bh,028h,050h,01dh,04eh,001h,052h,00fh,000h,06bh,008h,050h,01dh	; 69f8
	defb 030h,053h,030h,054h,04bh,013h,060h,002h,005h,0ffh	; 6a08
; 20, _ _: SET 251; LET 102,97; GOTO 10; DESC
	defb 02fh,0fbh,033h,066h,061h,025h,00ah,013h,0ffh	; 6a12

; ----- proceso 20: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_20:
; _ _
	defb 0ffh,0ffh,0e2h,069h	; 6a1b
; _ _
	defb 0ffh,0ffh,0e8h,069h	; 6a1f
; _ _
	defb 0ffh,0ffh,012h,06ah	; 6a23
; fin del proceso 20
	defb 000h,000h	; 6a27
; 21, _ _: AT 53; WINDOW 1; MESSAGE 158; END
	defb 000h,035h,04eh,001h,026h,09eh,015h,0ffh	; 6a29
; 21, _ _: NOTZERO 92; WINDOW 0; CLS; PICTURE 6; WINDOW 1
	defb 00ch,05ch,04eh,000h,01dh,054h,006h,04eh,001h,0ffh	; 6a31

; ----- proceso 21: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_21:
; _ _
	defb 0ffh,0ffh,029h,06ah	; 6a3b
; _ _
	defb 0ffh,0ffh,031h,06ah	; 6a3f
; fin del proceso 21
	defb 000h,000h	; 6a43
; 22, _ _: WINDOW 6; PICTURE 56; WINDOW 5; PRINTAT 8,12; MESSAGE 83; PRINTAT 12,15; MESSAGE 89; PRINTAT 13,13; MESSAGE 84; PRINTAT 14,14; MESSAGE 90;
; PRINTAT 15,13; MESSAGE 85; PRINTAT 16,16; MESSAGE 91; PRINTAT 17,13; MESSAGE 87; PRINTAT 18,11; MESSAGE 86; PRINTAT 19,15; MESSAGE 88;
; PRINTAT 21,9; MESSAGE 103; ANYKEY
	defb 04eh,006h,054h,038h,04eh,005h,063h,008h,00ch,026h,053h,063h,00ch,00fh,026h,059h	; 6a45
	defb 063h,00dh,00dh,026h,054h,063h,00eh,00eh,026h,05ah,063h,00fh,00dh,026h,055h,063h	; 6a55
	defb 010h,010h,026h,05bh,063h,011h,00dh,026h,057h,063h,012h,00bh,026h,056h,063h,013h	; 6a65
	defb 00fh,026h,058h,063h,015h,009h,026h,067h,018h,0ffh	; 6a75
; 22, _ _: WINDOW 6; CLS
	defb 04eh,006h,01dh,0ffh	; 6a7f

; ----- proceso 22: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_22:
; _ _
	defb 0ffh,0ffh,045h,06ah	; 6a83
; _ _
	defb 0ffh,0ffh,07fh,06ah	; 6a87
; fin del proceso 22
	defb 000h,000h	; 6a8b
; 23, _ _: CLEAR 201; LET 200,146; LET 33,1; PROCESS 24; GT 201,1; MES 162
	defb 030h,0c9h,033h,0c8h,092h,033h,021h,001h,04bh,018h,00eh,0c9h,001h,04dh,0a2h,0ffh	; 6a8d
; 23, _ _: EQ 201,1; MES 163
	defb 00dh,0c9h,001h,04dh,0a3h,0ffh	; 6a9d
; 23, _ _: MES @200; MESSAGE 160
	defb 0cdh,0c8h,026h,0a0h,0ffh	; 6aa3

; ----- proceso 23: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_23:
; _ _
	defb 0ffh,0ffh,08dh,06ah	; 6aa8
; _ _
	defb 0ffh,0ffh,09dh,06ah	; 6aac
; _ _
	defb 0ffh,0ffh,0a3h,06ah	; 6ab0
; fin del proceso 23
	defb 000h,000h	; 6ab4
; 24, _ _: COPYFF 38,202; MOVE 202; PROCESS 25
	defb 03bh,026h,0cah,06ah,0cah,04bh,019h,0ffh	; 6ab6
; 24, _ _: PLUS 33,1; LT 33,9; REDO
	defb 031h,021h,001h,00fh,021h,009h,06ch,0ffh	; 6abe

; ----- proceso 24: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_24:
; _ _
	defb 0ffh,0ffh,0b6h,06ah	; 6ac6
; _ _
	defb 0ffh,0ffh,0beh,06ah	; 6aca
; fin del proceso 24
	defb 000h,000h	; 6ace
; 25, _ _: EQ 201,1; MES 159
	defb 00dh,0c9h,001h,04dh,09fh,0ffh	; 6ad0
; 25, _ _: GT 201,1; MES 161
	defb 00eh,0c9h,001h,04dh,0a1h,0ffh	; 6ad6
; 25, _ _: NOTZERO 201; MES @200
	defb 00ch,0c9h,0cdh,0c8h,0ffh	; 6adc
; 25, _ _: COPYFF 33,200; PLUS 200,146; PLUS 201,1
	defb 03bh,021h,0c8h,031h,0c8h,092h,031h,0c9h,001h,0ffh	; 6ae1

; ----- proceso 25: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_25:
; _ _
	defb 0ffh,0ffh,0d0h,06ah	; 6aeb
; _ _
	defb 0ffh,0ffh,0d6h,06ah	; 6aef
; _ _
	defb 0ffh,0ffh,0dch,06ah	; 6af3
; _ _
	defb 0ffh,0ffh,0e1h,06ah	; 6af7
; fin del proceso 25
	defb 000h,000h	; 6afb
DATA_proceso_26:
; fin del proceso 26
	defb 000h,000h	; 6afd
DATA_proceso_27:
; fin del proceso 27
	defb 000h,000h	; 6aff
DATA_proceso_28:
; fin del proceso 28
	defb 000h,000h	; 6b01
; 29, _ _: SET 68; DOALL 9; WHATO; LT 51,255; COPYFF 38,90; CREATE @51; COPYFF 90,38
	defb 02fh,044h,055h,009h,064h,00fh,033h,0ffh,03bh,026h,05ah,0ach,033h,03bh,05ah,026h	; 6b03
	defb 0ffh	; 6b13

; ----- proceso 29: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_29:
; _ _
	defb 0ffh,0ffh,003h,06bh	; 6b14
; fin del proceso 29
	defb 000h,000h	; 6b18
; 30, _ _: NOTAT 19; MESSAGE 17; DONE
	defb 001h,013h,026h,011h,016h,0ffh	; 6b1a
; 30, _ _: NOTZERO 69; MESSAGE 17; DONE
	defb 00ch,045h,026h,011h,016h,0ffh	; 6b20
; 30, _ _: MES 57; PARSE
	defb 04dh,039h,049h,0ffh	; 6b26
; 30, _ CABRó: MESSAGE 21; DONE
	defb 026h,015h,016h,0ffh	; 6b2a
; 30, _ BUENA: MESSAGE 75; DONE
	defb 026h,04bh,016h,0ffh	; 6b2e
; 30, DAR _: MESSAGE 174; DONE
	defb 026h,0aeh,016h,0ffh	; 6b32
; 30, _ _: MESSAGE 58; DONE
	defb 026h,03ah,016h,0ffh	; 6b36

; ----- proceso 30: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_30:
; _ _
	defb 0ffh,0ffh,01ah,06bh	; 6b3a
; _ _
	defb 0ffh,0ffh,020h,06bh	; 6b3e
; _ _
	defb 0ffh,0ffh,026h,06bh	; 6b42
; _ CABRó
	defb 0ffh,03fh,02ah,06bh	; 6b46
; _ BUENA
	defb 0ffh,049h,02eh,06bh	; 6b4a
; DAR _
	defb 030h,0ffh,032h,06bh	; 6b4e
; _ _
	defb 0ffh,0ffh,036h,06bh	; 6b52
; fin del proceso 30
	defb 000h,000h	; 6b56
; 31, _ _: SET 75; PROCESS 14
	defb 02fh,04bh,04bh,00eh,0ffh	; 6b58

; ----- proceso 31: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_31:
; _ _
	defb 0ffh,0ffh,058h,06bh	; 6b5d
; fin del proceso 31
	defb 000h,000h	; 6b61
; 32, _ _: NOTAT 20; MESSAGE 17; DONE
	defb 001h,014h,026h,011h,016h,0ffh	; 6b63
; 32, _ _: MES 35
	defb 04dh,023h,0ffh	; 6b69
; 32, _ _: PARSE; MESSAGE 6; DONE
	defb 049h,026h,006h,016h,0ffh	; 6b6c
; 32, _ CABRó: MESSAGE 21; DONE
	defb 026h,015h,016h,0ffh	; 6b71
; 32, DAME _: NOTZERO 73; ZERO 76; SET 76; MESSAGE 60; DONE
	defb 00ch,049h,00bh,04ch,02fh,04ch,026h,03ch,016h,0ffh	; 6b75
; 32, _ MARTT: ZERO 73; SET 73; MES 95; MESSAGE 61; DONE
	defb 00bh,049h,02fh,049h,04dh,05fh,026h,03dh,016h,0ffh	; 6b7f
; 32, AYUDA _: ZERO 108; MESSAGE 115; DONE
	defb 00bh,06ch,026h,073h,016h,0ffh	; 6b89
; 32, AYUDA _: MESSAGE 116; DONE
	defb 026h,074h,016h,0ffh	; 6b8f
; 32, DAR CHATS: LET 33,34
	defb 033h,021h,022h,0ffh	; 6b93
; 32, COMPR _: LET 103,69; CLEAR 34; PROCESS 9; COPYFF 103,108; DONE
	defb 033h,067h,045h,030h,022h,04bh,009h,03bh,067h,06ch,016h,0ffh	; 6b97
; 32, _ _: MESSAGE 6
	defb 026h,006h,0ffh	; 6ba3

; ----- proceso 32: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_32:
; _ _
	defb 0ffh,0ffh,063h,06bh	; 6ba6
; _ _
	defb 0ffh,0ffh,069h,06bh	; 6baa
; _ _
	defb 0ffh,0ffh,06ch,06bh	; 6bae
; _ CABRó
	defb 0ffh,03fh,071h,06bh	; 6bb2
; DAME _
	defb 02bh,0ffh,075h,06bh	; 6bb6
; _ MARTT
	defb 0ffh,06eh,07fh,06bh	; 6bba
; AYUDA _
	defb 029h,0ffh,089h,06bh	; 6bbe
; AYUDA _
	defb 029h,0ffh,08fh,06bh	; 6bc2
; DAR CHATS
	defb 030h,043h,093h,06bh	; 6bc6
; COMPR _
	defb 022h,0ffh,097h,06bh	; 6bca
; _ _
	defb 0ffh,0ffh,0a3h,06bh	; 6bce
; fin del proceso 32
	defb 000h,000h	; 6bd2
; 33, _ _: NOTAT 34; MESSAGE 17; DONE
	defb 001h,022h,026h,011h,016h,0ffh	; 6bd4
; 33, _ _: PARSE
	defb 049h,0ffh	; 6bda
; 33, ALLí _: LET 33,60
	defb 033h,021h,03ch,0ffh	; 6bdc
; 33, ACOMP _: NOTZERO 91; MESSAGE 114; ANYKEY; GOTO 35; DESC
	defb 00ch,05bh,026h,072h,018h,025h,023h,013h,0ffh	; 6be0
; 33, _ _: MES 68
	defb 04dh,044h,0ffh	; 6be9
; 33, ACOMP _: MESSAGE 112; DONE
	defb 026h,070h,016h,0ffh	; 6bec
; 33, DAR CHATS: LET 33,34
	defb 033h,021h,022h,0ffh	; 6bf0
; 33, COMPR _: LET 103,12; CLEAR 34; PROCESS 9; COPYFF 103,91; DONE
	defb 033h,067h,00ch,030h,022h,04bh,009h,03bh,067h,05bh,016h,0ffh	; 6bf4
; 33, _ CLAUD: MESSAGE 72; DONE
	defb 026h,048h,016h,0ffh	; 6c00
; 33, _ KEPHE: MESSAGE 74; SET 121; DONE
	defb 026h,04ah,02fh,079h,016h,0ffh	; 6c04
; 33, _ _: PREP 230; MESSAGE 195; DONE
	defb 044h,0e6h,026h,0c3h,016h,0ffh	; 6c0a
; 33, _ BUENA: MESSAGE 75; DONE
	defb 026h,04bh,016h,0ffh	; 6c10
; 33, AYUDA _: MESSAGE 78; DONE
	defb 026h,04eh,016h,0ffh	; 6c14
; 33, _ _: PROCESS 40
	defb 04bh,028h,0ffh	; 6c18

; ----- proceso 33: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_33:
; _ _
	defb 0ffh,0ffh,0d4h,06bh	; 6c1b
; _ _
	defb 0ffh,0ffh,0dah,06bh	; 6c1f
; ALLí _
	defb 034h,0ffh,0dch,06bh	; 6c23
; ACOMP _
	defb 03ch,0ffh,0e0h,06bh	; 6c27
; _ _
	defb 0ffh,0ffh,0e9h,06bh	; 6c2b
; ACOMP _
	defb 03ch,0ffh,0ech,06bh	; 6c2f
; DAR CHATS
	defb 030h,043h,0f0h,06bh	; 6c33
; COMPR _
	defb 022h,0ffh,0f4h,06bh	; 6c37
; _ CLAUD
	defb 0ffh,072h,000h,06ch	; 6c3b
; _ KEPHE
	defb 0ffh,073h,004h,06ch	; 6c3f
; _ _
	defb 0ffh,0ffh,00ah,06ch	; 6c43
; _ BUENA
	defb 0ffh,049h,010h,06ch	; 6c47
; AYUDA _
	defb 029h,0ffh,014h,06ch	; 6c4b
; _ _
	defb 0ffh,0ffh,018h,06ch	; 6c4f
; fin del proceso 33
	defb 000h,000h	; 6c53
; 34, _ _: ZERO 97; MES 0; DONE
	defb 00bh,061h,04dh,000h,016h,0ffh	; 6c55
; 34, _ _: AT 39; ISAT 8,252; MES 101; DONE
	defb 000h,027h,037h,008h,0fch,04dh,065h,016h,0ffh	; 6c5b
; 34, _ _: AT 40; ISAT 11,252; MES 102; DONE
	defb 000h,028h,037h,00bh,0fch,04dh,066h,016h,0ffh	; 6c64
; 34, _ _: AT 41; ISAT 12,252; MES 105; CREATE 12; DONE
	defb 000h,029h,037h,00ch,0fch,04dh,069h,02ch,00ch,016h,0ffh	; 6c6d
; 34, _ _: MES 0
	defb 04dh,000h,0ffh	; 6c78

; ----- proceso 34: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_34:
; _ _
	defb 0ffh,0ffh,055h,06ch	; 6c7b
; _ _
	defb 0ffh,0ffh,05bh,06ch	; 6c7f
; _ _
	defb 0ffh,0ffh,064h,06ch	; 6c83
; _ _
	defb 0ffh,0ffh,06dh,06ch	; 6c87
; _ _
	defb 0ffh,0ffh,078h,06ch	; 6c8b
; fin del proceso 34
	defb 000h,000h	; 6c8f
; 35, _ _: NOTAT 43; MESSAGE 17; DONE
	defb 001h,02bh,026h,011h,016h,0ffh	; 6c91
; 35, _ _: PARSE
	defb 049h,0ffh	; 6c97
; 35, DAME _: EQ 113,255; ISAT 13,252; MESSAGE 191; CREATE 13; DONE
	defb 00dh,071h,0ffh,037h,00dh,0fch,026h,0bfh,02ch,00dh,016h,0ffh	; 6c99
; 35, DAME _: ISAT 13,255; MESSAGE 191; DONE
	defb 037h,00dh,0ffh,026h,0bfh,016h,0ffh	; 6ca5
; 35, _ _: MES 175
	defb 04dh,0afh,0ffh	; 6cac
; 35, _ CABRó: MESSAGE 21; DONE
	defb 026h,015h,016h,0ffh	; 6caf
; 35, DAME _: MESSAGE 96; DONE
	defb 026h,060h,016h,0ffh	; 6cb3
; 35, DAR _: MESSAGE 174; DONE
	defb 026h,0aeh,016h,0ffh	; 6cb7
; 35, _ BUENA: MESSAGE 75; DONE
	defb 026h,04bh,016h,0ffh	; 6cbb
; 35, AYUDA _: EQ 113,255; ISAT 13,252; MESSAGE 176; SET 114; MESSAGE 191; CREATE 13; DONE
	defb 00dh,071h,0ffh,037h,00dh,0fch,026h,0b0h,02fh,072h,026h,0bfh,02ch,00dh,016h,0ffh	; 6cbf
; 35, AYUDA _: CARRIED 8; MESSAGE 138; DONE
	defb 008h,008h,026h,08ah,016h,0ffh	; 6ccf
; 35, AYUDA _: MESSAGE 176; SET 114; DONE
	defb 026h,0b0h,02fh,072h,016h,0ffh	; 6cd5
; 35, _ GRAND: MESSAGE 176; SET 114; DONE
	defb 026h,0b0h,02fh,072h,016h,0ffh	; 6cdb
; 35, _ PIRáM: MESSAGE 176; SET 114; DONE
	defb 026h,0b0h,02fh,072h,016h,0ffh	; 6ce1
; 35, _ _: PROCESS 40
	defb 04bh,028h,0ffh	; 6ce7

; ----- proceso 35: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_35:
; _ _
	defb 0ffh,0ffh,091h,06ch	; 6cea
; _ _
	defb 0ffh,0ffh,097h,06ch	; 6cee
; DAME _
	defb 02bh,0ffh,099h,06ch	; 6cf2
; DAME _
	defb 02bh,0ffh,0a5h,06ch	; 6cf6
; _ _
	defb 0ffh,0ffh,0ach,06ch	; 6cfa
; _ CABRó
	defb 0ffh,03fh,0afh,06ch	; 6cfe
; DAME _
	defb 02bh,0ffh,0b3h,06ch	; 6d02
; DAR _
	defb 030h,0ffh,0b7h,06ch	; 6d06
; _ BUENA
	defb 0ffh,049h,0bbh,06ch	; 6d0a
; AYUDA _
	defb 029h,0ffh,0bfh,06ch	; 6d0e
; AYUDA _
	defb 029h,0ffh,0cfh,06ch	; 6d12
; AYUDA _
	defb 029h,0ffh,0d5h,06ch	; 6d16
; _ GRAND
	defb 0ffh,074h,0dbh,06ch	; 6d1a
; _ PIRáM
	defb 0ffh,076h,0e1h,06ch	; 6d1e
; _ _
	defb 0ffh,0ffh,0e7h,06ch	; 6d22
; fin del proceso 35
	defb 000h,000h	; 6d26
DATA_proceso_36:
; fin del proceso 36
	defb 000h,000h	; 6d28
; 37, _ _: ZERO 115; SET 60; WINDOW 1; MESSAGE 33; LET 115,20; ANYKEY; CLS
	defb 00bh,073h,02fh,03ch,04eh,001h,026h,021h,033h,073h,014h,018h,01dh,0ffh	; 6d2a
; 37, _ _: PLUS 115,1; GT 115,21; WINDOW 0; LT 115,23; CLS; PICTURE @115
	defb 031h,073h,001h,00eh,073h,015h,04eh,000h,00fh,073h,017h,01dh,0d4h,073h,0ffh	; 6d38
; 37, _ _: EQ 115,26; CLS; PICTURE 52
	defb 00dh,073h,01ah,01dh,054h,034h,0ffh	; 6d47
; 37, _ _: WINDOW 1; COPYFF 115,118; PLUS 118,106; MES @118; MES 133; PAUSE 200; LT 115,26; REDO
	defb 04eh,001h,03bh,073h,076h,031h,076h,06ah,0cdh,076h,04dh,085h,023h,0c8h,00fh,073h	; 6d4e
	defb 01ah,06ch,0ffh	; 6d5e
; 37, _ _: ANYKEY; CLS; MESSAGE 134; WINDOW 0; CLS; PICTURE 20; WINDOW 1
	defb 018h,01dh,026h,086h,04eh,000h,01dh,054h,014h,04eh,001h,0ffh	; 6d61

; ----- proceso 37: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_37:
; _ _
	defb 0ffh,0ffh,02ah,06dh	; 6d6d
; _ _
	defb 0ffh,0ffh,038h,06dh	; 6d71
; _ _
	defb 0ffh,0ffh,047h,06dh	; 6d75
; _ _
	defb 0ffh,0ffh,04eh,06dh	; 6d79
; _ _
	defb 0ffh,0ffh,061h,06dh	; 6d7d
; fin del proceso 37
	defb 000h,000h	; 6d81
; 38, _ _: NOTAT 45; NOTAT 46; MESSAGE 17; DONE
	defb 001h,02dh,001h,02eh,026h,011h,016h,0ffh	; 6d83
; 38, _ _: PARSE
	defb 049h,0ffh	; 6d8b
; 38, ARRIB _: LET 33,7
	defb 033h,021h,007h,0ffh	; 6d8d
; 38, ENTRA _: AT 45; NOTZERO 116; MESSAGE 137; GOTO 46; CLEAR 116; DESC
	defb 000h,02dh,00ch,074h,026h,089h,025h,02eh,030h,074h,013h,0ffh	; 6d91
; 38, ENTRA _: AT 46; NOTZERO 116; MESSAGE 137; GOTO 45; CLEAR 116; DESC
	defb 000h,02eh,00ch,074h,026h,089h,025h,02dh,030h,074h,013h,0ffh	; 6d9d
; 38, _ _: MES 135
	defb 04dh,087h,0ffh	; 6da9
; 38, ENTRA _: MESSAGE 136; DONE
	defb 026h,088h,016h,0ffh	; 6dac
; 38, _ CABRó: MESSAGE 21; DONE
	defb 026h,015h,016h,0ffh	; 6db0
; 38, _ BUENA: MESSAGE 75; DONE
	defb 026h,04bh,016h,0ffh	; 6db4
; 38, DAR _: LET 33,34
	defb 033h,021h,022h,0ffh	; 6db8
; 38, COMPR _: ZERO 116; LET 103,16; CLEAR 34; PROCESS 9; COPYFF 103,116; DONE
	defb 00bh,074h,033h,067h,010h,030h,022h,04bh,009h,03bh,067h,074h,016h,0ffh	; 6dbc
; 38, COMPR _: MESSAGE 174; DONE
	defb 026h,0aeh,016h,0ffh	; 6dca
; 38, AYUDA _: CARRIED 8; MESSAGE 138; DONE
	defb 008h,008h,026h,08ah,016h,0ffh	; 6dce
; 38, AYUDA _: MESSAGE 164; DONE
	defb 026h,0a4h,016h,0ffh	; 6dd4
; 38, _ _: PROCESS 40
	defb 04bh,028h,0ffh	; 6dd8

; ----- proceso 38: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_38:
; _ _
	defb 0ffh,0ffh,083h,06dh	; 6ddb
; _ _
	defb 0ffh,0ffh,08bh,06dh	; 6ddf
; ARRIB _
	defb 005h,0ffh,08dh,06dh	; 6de3
; ENTRA _
	defb 007h,0ffh,091h,06dh	; 6de7
; ENTRA _
	defb 007h,0ffh,09dh,06dh	; 6deb
; _ _
	defb 0ffh,0ffh,0a9h,06dh	; 6def
; ENTRA _
	defb 007h,0ffh,0ach,06dh	; 6df3
; _ CABRó
	defb 0ffh,03fh,0b0h,06dh	; 6df7
; _ BUENA
	defb 0ffh,049h,0b4h,06dh	; 6dfb
; DAR _
	defb 030h,0ffh,0b8h,06dh	; 6dff
; COMPR _
	defb 022h,0ffh,0bch,06dh	; 6e03
; COMPR _
	defb 022h,0ffh,0cah,06dh	; 6e07
; AYUDA _
	defb 029h,0ffh,0ceh,06dh	; 6e0b
; AYUDA _
	defb 029h,0ffh,0d4h,06dh	; 6e0f
; _ _
	defb 0ffh,0ffh,0d8h,06dh	; 6e13
; fin del proceso 38
	defb 000h,000h	; 6e17
; 39, _ _: AT 41; ABSENT 6; PRESENT 12; CARRIED 13; DESTROY 13; SET 107; MESSAGE 180; MESSAGE 177; MESSAGE 118; LET 6,5; PLACE 5,35; DONE
	defb 000h,029h,005h,006h,004h,00ch,008h,00dh,02bh,00dh,02fh,06bh,026h,0b4h,026h,0b1h	; 6e19
	defb 026h,076h,033h,006h,005h,02eh,005h,023h,016h,0ffh	; 6e29
; 39, _ _: AT 41; PRESENT 12; CARRIED 13; DESTROY 13; SET 107; MESSAGE 180; MESSAGE 177; PLACE 5,36; DONE
	defb 000h,029h,004h,00ch,008h,00dh,02bh,00dh,02fh,06bh,026h,0b4h,026h,0b1h,02eh,005h	; 6e33
	defb 024h,016h,0ffh	; 6e43
; 39, _ _: CARRIED 13; DESTROY 13; MESSAGE 180; DONE
	defb 008h,00dh,02bh,00dh,026h,0b4h,016h,0ffh	; 6e46
; 39, _ _: AUTOD
	defb 020h,0ffh	; 6e4e

; ----- proceso 39: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_39:
; _ _
	defb 0ffh,0ffh,019h,06eh	; 6e50
; _ _
	defb 0ffh,0ffh,033h,06eh	; 6e54
; _ _
	defb 0ffh,0ffh,046h,06eh	; 6e58
; _ _
	defb 0ffh,0ffh,04eh,06eh	; 6e5c
; fin del proceso 39
	defb 000h,000h	; 6e60
; 40, _ GRACI: MESSAGE 216; DONE
	defb 026h,0d8h,016h,0ffh	; 6e62
; 40, _ _: CHANCE 50; MESSAGE 7; DONE
	defb 00ah,032h,026h,007h,016h,0ffh	; 6e66
; 40, _ _: CHANCE 33; MESSAGE 181; DONE
	defb 00ah,021h,026h,0b5h,016h,0ffh	; 6e6c
; 40, _ _: CHANCE 50; MESSAGE 182; DONE
	defb 00ah,032h,026h,0b6h,016h,0ffh	; 6e72
; 40, _ _: MESSAGE 183
	defb 026h,0b7h,0ffh	; 6e78

; ----- proceso 40: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_40:
; _ GRACI
	defb 0ffh,083h,062h,06eh	; 6e7b
; _ _
	defb 0ffh,0ffh,066h,06eh	; 6e7f
; _ _
	defb 0ffh,0ffh,06ch,06eh	; 6e83
; _ _
	defb 0ffh,0ffh,072h,06eh	; 6e87
; _ _
	defb 0ffh,0ffh,078h,06eh	; 6e8b
; fin del proceso 40
	defb 000h,000h	; 6e8f
; 41, _ _: NOTAT 39; NOTAT 40; NOTAT 41; DONE
	defb 001h,027h,001h,028h,001h,029h,016h,0ffh	; 6e91
; 41, _ _: NOTZERO 97; MESSAGE 172; CLEAR 97
	defb 00ch,061h,026h,0ach,030h,061h,0ffh	; 6e99
; 41, _ _: NOTZERO 5; MESSAGE 99; CLEAR 5; LT 33,13; COPYFF 38,119; MOVE 119; ANYKEY
	defb 00ch,005h,026h,063h,030h,005h,00fh,021h,00dh,03bh,026h,077h,06ah,077h,018h,0ffh	; 6ea0

; ----- proceso 41: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_41:
; _ _
	defb 0ffh,0ffh,091h,06eh	; 6eb0
; _ _
	defb 0ffh,0ffh,099h,06eh	; 6eb4
; _ _
	defb 0ffh,0ffh,0a0h,06eh	; 6eb8
; fin del proceso 41
	defb 000h,000h	; 6ebc

; ===== LOS PROCESOS =====
DATA_procesos:
; donde empieza cada uno
	defw 05bbah,05fbbh,06105h,062d9h,063f3h,06438h,06547h,066f6h	; 6ebe
	defw 067deh,0683eh,06853h,068ffh,0694eh,0698ch,069c3h,069cdh	; 6ece
	defw 069d3h,069d5h,069d7h,069dch,06a1bh,06a3bh,06a83h,06aa8h	; 6ede
	defw 06ac6h,06aebh,06afdh,06affh,06b01h,06b14h,06b3ah,06b5dh	; 6eee
	defw 06ba6h,06c1bh,06c7bh,06ceah,06d28h,06d6dh,06ddbh,06e50h	; 6efe
	defw 06e7bh,06eb0h	; 6f0e
