; ==========================================================================
; JABATO - MSX (Dinamic) - la pantalla de carga y el programa que la ensena
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x09e98


; ======================================================================
; CODIGO 0x9e98..0x9ec9  (49 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LA PANTALLA DE CARGA =====
; Viene como en el Spectrum, 6144 bytes de puntos y 768 de colores, y se pasa al MSX casilla a casilla, un tercio cada vez.
; ----------------------------------------------------------------------
ensena_portada:
	call 00072h		;9e98   ; BIOS INIGRP - Switches to SCREEN 2 (high resolution screen with 256*192 pixels) | SCREEN 2
	ld hl,0a000h		;9e9b   ; el primer tercio
	ld (09ec9h),hl		;9e9e
	ld hl,0b800h		;9ea1   ; los colores
	ld (09ecbh),hl		;9ea4
	call un_tercio		;9ea7
	ld hl,0a800h		;9eaa   ; el segundo
	ld (09ec9h),hl		;9ead
	ld hl,0b900h		;9eb0
	ld (09ecbh),hl		;9eb3
	call un_tercio		;9eb6
	ld hl,0b000h		;9eb9   ; y el tercero
	ld (09ec9h),hl		;9ebc
	ld hl,0ba00h		;9ebf
	ld (09ecbh),hl		;9ec2
	call un_tercio		;9ec5
	ret			;9ec8

; ----------------------------------------------------------------------
; DATOS por_donde: Por donde van los puntos y los colores
;   0x9ec9..0x9ecd  (4 bytes)
DATA_por_donde:
	defw 0a100h	; 9ec9
	defw 0b900h	; 9ecb

; ======================================================================
; CODIGO 0x9ecd..0x9f44  (119 bytes)
; ======================================================================


un_tercio:
	ld hl,(09ec9h)		;9ecd
	or a			;9ed0
	ld bc,0a000h		;9ed1   ; de la memoria a la VRAM
	sbc hl,bc		;9ed4
	ld de,00020h		;9ed6   ; 32 casillas por fila
	ld a,008h		;9ed9   ; ocho filas
una_fila:
	push af			;9edb
	push hl			;9edc
	ld a,l			;9edd
	di			;9ede
	out (099h),a		;9edf   ; la direccion de la VRAM
	ld a,h			;9ee1   ; la mitad baja de la direccion
	or 040h		;9ee2   ; para escribir
	out (099h),a		;9ee4   ; la direccion de la VRAM
	or 020h		;9ee6   ; los colores estan 0x2000 mas arriba
	ld h,a			;9ee8
	ld (colores_de_la_fila+1),hl		;9ee9   ; a la instruccion de 0x9F1A
	ld hl,(09ec9h)		;9eec
	ld b,020h		;9eef   ; 32 casillas
	call puntos_de_la_fila		;9ef1   ; ocho lineas por casilla
	jr sigue_la_fila		;9ef4
puntos_de_la_fila:		; Ocho lineas por casilla: en el Spectrum estan a 256 bytes una de otra
	push hl			;9ef6
	push bc			;9ef7
	ld b,008h		;9ef8   ; ocho lineas
ocho_lineas:
	ld a,(hl)			;9efa
	inc h			;9efb   ; la linea de abajo
	out (098h),a		;9efc   ; a la VRAM
	djnz ocho_lineas		;9efe
	pop bc			;9f00
	pop hl			;9f01
	inc hl			;9f02
	djnz puntos_de_la_fila		;9f03
	ret			;9f05
sigue_la_fila:
	call colores_de_la_fila		;9f06   ; cada color del Spectrum, por la tabla 0x9F80
	ld hl,(09ec9h)		;9f09
	ld bc,00020h		;9f0c   ; la fila siguiente
	add hl,bc			;9f0f
	ld (09ec9h),hl		;9f10   ; 32 mas alla
	pop hl			;9f13
	inc h			;9f14   ; la fila de abajo, en la VRAM
	pop af			;9f15
	dec a			;9f16
	jr nz,una_fila		;9f17
	ret			;9f19
colores_de_la_fila:		; Cada color del Spectrum, por la tabla 0x9F80
	ld hl,06700h		;9f1a   ; la direccion la pone 0x9EE9
	ld a,l			;9f1d
	di			;9f1e
	out (099h),a		;9f1f   ; la direccion de la VRAM
	ld a,h			;9f21
	out (099h),a		;9f22   ; la direccion de la VRAM
	ld hl,(09ecbh)		;9f24   ; los colores del Spectrum
	ld b,020h		;9f27
	ld ix,09f80h		;9f29   ; la tabla
un_color:
	ld a,(hl)			;9f2d
	ld (09f33h),a		;9f2e   ; el color, dentro de la instruccion siguiente
	ld a,(ix+005h)		;9f31   ; el numero lo pone 0x9F2E
	push bc			;9f34
	ld b,008h		;9f35   ; ocho lineas del mismo color
ocho_veces:
	out (098h),a		;9f37   ; a la VRAM
	nop			;9f39   ; una espera para el VDP
	djnz ocho_veces		;9f3a
	pop bc			;9f3c
	inc hl			;9f3d
	djnz un_color		;9f3e
	ld (09ecbh),hl		;9f40   ; por donde va
	ret			;9f43

; ----------------------------------------------------------------------
; DATOS resto: No se ha visto que lo use nadie: trozos de codigo como el de
;   arriba
;   0x9f44..0x9f80  (60 bytes)
DATA_resto:
	defb 000h,0d3h,098h,000h,0d3h,098h,000h,0d3h,098h,023h,0d3h,098h,000h,0d3h,098h,000h	; 9f44  .........#......
	defb 0d3h,098h,000h,0d3h,098h,010h,0e0h,022h,061h,09fh,0c9h,00ch,009h,058h,04fh,000h	; 9f54  ......."a....XO.
	defb 000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h	; 9f64  ................
	defb 000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,011h	; 9f74  ............

; ----------------------------------------------------------------------
; DATOS colores_msx: El color del MSX para cada uno de los 128 colores del
;   Spectrum
;   0x9f80..0xa000  (128 bytes)
DATA_colores_msx:
	defb 011h,041h,081h,0d1h,021h,071h,0a1h,0f1h,014h,044h,084h,0d4h,024h,074h,0b4h,0f4h	; 9f80  .A..!q...D..$t..
	defb 018h,048h,088h,0d8h,028h,078h,0b8h,0f8h,01dh,04dh,08dh,0ddh,02dh,07dh,0bdh,0fdh	; 9f90  .H..(x...M..-}..
	defb 012h,042h,082h,0d2h,022h,072h,0b2h,0f2h,017h,047h,087h,0d7h,027h,077h,0b7h,0f7h	; 9fa0  .B.."r...G..'w..
	defb 01bh,04bh,08bh,0dbh,02bh,07bh,0bbh,0fbh,01fh,04fh,08fh,0dfh,02fh,07fh,0bfh,0ffh	; 9fb0  .K..+{...O../...
	defb 011h,041h,081h,0d1h,021h,071h,0b1h,0f1h,014h,044h,084h,0d4h,024h,074h,0b4h,0f4h	; 9fc0  .A..!q...D..$t..
	defb 018h,048h,088h,0d8h,028h,078h,0b8h,0f8h,01dh,04dh,08dh,0ddh,02dh,07dh,0bdh,0fdh	; 9fd0  .H..(x...M..-}..
	defb 012h,042h,082h,0d2h,022h,072h,0b2h,0f2h,017h,047h,087h,0d7h,027h,077h,0b7h,0f7h	; 9fe0  .B.."r...G..'w..
	defb 01bh,04bh,08bh,0dbh,02bh,07bh,0bbh,0fbh,01fh,04fh,08fh,0dfh,02fh,07fh,0bfh,0ffh	; 9ff0  .K..+{...O../...

; ----------------------------------------------------------------------
; DATOS puntos: Los puntos, en el orden del Spectrum
;   0xa000..0xb800  (6144 bytes)
DATA_puntos:
	defb 0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a000  ................................
	defb 0f0h,01bh,0f8h,080h,000h,000h,000h,001h,0c2h,0fah,0f8h,000h,007h,0ffh,0f7h,0c7h,09fh,0ffh,0ffh,0ffh,0ffh,042h,014h,028h,000h,000h,000h,001h,008h,0d6h,0ebh,0dfh	; a020  .....................B.(........
	defb 0fdh,0fch,00eh,030h,017h,0ffh,0e4h,0feh,03fh,0ffh,01fh,03fh,0e8h,0bfh,0ebh,0ffh,0bfh,0ffh,0ffh,0ffh,088h,000h,005h,040h,000h,000h,000h,000h,001h,024h,05dh,0f7h	; a040  ...0....?..?...........@.....$].
	defb 039h,0f9h,0feh,001h,0feh,00fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f9h,0dch,0ffh,0ffh,0ffh,0ffh,0ffh,0fbh,000h,000h,000h,000h,000h,054h,000h,000h,000h,021h,0ffh,0ffh	; a060  9........................T...!..
	defb 0ffh,0e0h,0f7h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,007h,0ffh,0ffh,0ffh,0feh,00fh,0e3h,0ffh,0c5h,000h,017h,0ffh,0ffh,0ffh,0fch,000h,000h,000h,07fh,0ffh,001h	; a080  ...?............................
	defb 07fh,0ffh,0cfh,0bfh,0ffh,0ffh,0ffh,0ffh,0cfh,0ebh,0ffh,0ffh,0cfh,07eh,07fh,0e0h,0ffh,0f0h,07fh,0a2h,006h,002h,07fh,0ffh,0ffh,0fch,02eh,0a5h,0e6h,07bh,023h,0ffh	; a0a0  .............~...............{#.
	defb 0d7h,0c0h,037h,0ffh,0ffh,0ffh,0ffh,0feh,07dh,00fh,0f8h,000h,00dh,0fch,01fh,0f0h,07fh,080h,01fh,07eh,08eh,095h,060h,000h,000h,014h,0b2h,01fh,03dh,0ebh,025h,0e7h	; a0c0  ..7.....}..........~..`.....=.%.
	defb 0f5h,0e0h,002h,0ffh,0ffh,0ffh,0ffh,0dch,085h,0ffh,000h,077h,0d7h,0ffh,0f7h,0beh,000h,000h,00fh,072h,0aeh,0d2h,008h,042h,001h,002h,015h,04fh,09fh,0ffh,0ffh,0d7h	; a0e0  ...........w.......r...B...O....
	defb 0cah,06ah,0ffh,0ffh,0f0h,000h,000h,000h,000h,001h,0f8h,005h,01ch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fbh,077h,07fh,0adh,05bh,05bh,02ah,0ffh,0efh,0bfh,0ffh	; a100  .j....................w..[[*....
	defb 0efh,0efh,0ffh,000h,000h,000h,000h,007h,029h,0f7h,0c0h,007h,07fh,0ffh,0feh,02ah,07fh,0ffh,0ffh,0ffh,0feh,088h,041h,001h,0a0h,000h,000h,004h,045h,02bh,0dbh,0b7h	; a120  ........)......*......A.....E+..
	defb 0f9h,0ffh,083h,0c0h,00bh,0ffh,0dbh,0f1h,0ffh,0ffh,07eh,07fh,0c3h,0ffh,09fh,0ffh,0ffh,0ffh,0ffh,0fch,040h,000h,02dh,0abh,000h,000h,000h,000h,000h,085h,0f7h,07dh	; a140  ..........~.........@.-........}
	defb 079h,0fch,07fh,003h,0f0h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fbh,0fdh,0ffh,0dfh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,00ah,000h,000h,000h,097h,0ffh,0efh	; a160  y...............................
	defb 0ffh,0f3h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,0efh,039h,0ffh,0ffh,0ffh,0fch,01fh,0e1h,0ffh,0c8h,000h,03fh,0ffh,0ffh,0e3h,0fdh,000h,000h,008h,0ffh,0ffh,081h	; a180  ...........9.........?..........
	defb 07fh,0dfh,0cfh,0bfh,0ffh,0ffh,0ffh,0ffh,0a6h,00fh,0f8h,07fh,0efh,0d8h,0d7h,0e0h,0ffh,0f0h,07fh,0f4h,081h,071h,03fh,0ffh,0ffh,0c0h,015h,056h,0e6h,0ffh,063h,0efh	; a1a0  .....................q?....V..c.
	defb 0cbh,0e0h,017h,0ffh,0ffh,0ffh,0ffh,0feh,0b6h,03fh,0f8h,000h,005h,0fch,0ffh,0d0h,07fh,080h,01fh,0b5h,068h,06bh,010h,000h,000h,001h,044h,02ah,033h,0beh,0dfh,0e7h	; a1c0  .........?..........hk....D*3...
	defb 0f2h,0f0h,002h,0ffh,0ffh,0ffh,0ffh,0d2h,0bfh,07fh,000h,060h,017h,0ffh,0dbh,0feh,000h,000h,00fh,08dh,029h,065h,064h,000h,092h,051h,088h,09ah,06fh,0ffh,0ffh,0abh	; a1e0  ...........`........)ed..Q..o...
	defb 0adh,097h,0ffh,0feh,030h,000h,000h,000h,000h,003h,085h,000h,020h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f5h,05bh,0abh,0fah,0a4h,0b5h,05fh,06bh,07dh,0fdh,0ffh	; a200  ....0....... .........[...._k}..
	defb 0dfh,0f6h,0e4h,000h,000h,008h,000h,03ch,097h,0ffh,038h,007h,0ffh,0ffh,0fbh,0fbh,0ffh,0ffh,0ffh,0ffh,0fch,001h,000h,010h,000h,000h,000h,000h,002h,0bbh,07fh,067h	; a220  .......<..8....................g
	defb 0e7h,0ffh,07eh,000h,00fh,0ffh,0ffh,0cfh,0ffh,0ffh,0ffh,0ffh,00fh,0fdh,0ffh,0fbh,0efh,0ffh,0ffh,0ffh,000h,000h,010h,036h,0e0h,000h,000h,000h,000h,01bh,0dah,02bh	; a240  ..~....................6.......+
	defb 03dh,0f8h,03fh,003h,091h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f3h,0fbh,0ffh,0ffh,0ffh,0ffh,0f4h,000h,000h,000h,000h,000h,000h,040h,000h,000h,01fh,0b4h,00bh	; a260  =.?.......................@.....
	defb 0ffh,0dbh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0e2h,0ffh,09dh,0ffh,0d7h,0ffh,0fch,03fh,0f1h,0ffh,090h,081h,07fh,0ffh,0ffh,0f0h,07ch,000h,000h,039h,0ffh,0ffh,0c1h	; a280  ................?........|..9...
	defb 0bfh,087h,0dfh,07fh,0ffh,0ffh,0ffh,0ffh,05fh,025h,0f0h,000h,077h,0f3h,023h,0e0h,0ffh,0e0h,07fh,04ah,048h,084h,097h,0ffh,0fch,000h,02eh,006h,0e7h,0feh,0c7h,087h	; a2a0  ........_%..w.#....JH...........
	defb 0d5h,0e0h,017h,0ffh,0ffh,0ffh,0ffh,0fch,0c8h,07fh,0ffh,000h,005h,0ffh,0ffh,0f0h,07fh,080h,01fh,0cah,096h,094h,0d1h,000h,000h,094h,0b6h,057h,0ffh,0edh,0bfh,0d7h	; a2c0  ...........................W....
	defb 0f5h,070h,003h,07fh,0ffh,0ffh,0ffh,0eah,0f6h,0ffh,000h,064h,02fh,0ffh,0f3h,0eeh,000h,000h,01fh,0fah,00ah,08ah,082h,0b8h,004h,00ah,051h,037h,09fh,0ffh,0ffh,0e7h	; a2e0  .p.........d/.............Q7....
	defb 05fh,0ffh,0ffh,0ffh,0e0h,000h,004h,028h,000h,00eh,0aah,041h,061h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0eah,0ach,0d6h,05dh,02ah,04ah,0d7h,0b7h,0dbh,0edh,03fh	; a300  _......(...Aa...........]*J....?
	defb 0efh,0f3h,078h,000h,000h,0e0h,001h,0e0h,05fh,0f8h,0c8h,003h,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f4h,082h,040h,000h,000h,000h,000h,000h,000h,046h,0abh,0bfh	; a320  ..x....._.............@......F..
	defb 085h,0ffh,07ch,000h,01fh,0ffh,0feh,03fh,0ffh,0ffh,0ffh,0feh,019h,0dfh,0ffh,0c7h,0ffh,0ffh,0ffh,0fch,030h,000h,000h,001h,058h,000h,000h,000h,000h,045h,0bdh,0efh	; a340  ..|....?............0...X....E..
	defb 03fh,0f8h,07fh,096h,00fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,08fh,0dfh,0ffh,0ffh,0ffh,0ffh,0e8h,080h,000h,000h,005h,07fh,0f0h,000h,000h,000h,02ch,000h,001h	; a360  ?............................,..
	defb 0ffh,0efh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0d7h,0eeh,084h,0ffh,0beh,0ffh,0f8h,07fh,0f0h,0ffh,084h,001h,0ffh,0cfh,0cfh,0f0h,01ch,004h,000h,033h,0ffh,0ffh,0fbh	; a380  ............................3...
	defb 0bfh,0d8h,0dch,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,04dh,0f0h,000h,037h,0fch,04fh,0e0h,0ffh,0c0h,07fh,0f4h,0a9h,069h,008h,0e5h,0a0h,000h,0b5h,054h,0e0h,0bfh,0ffh,067h	; a3a0  .........M..7.O......i.....T...g
	defb 0cah,0e0h,01bh,0ffh,0ffh,0ffh,0ffh,0fbh,09bh,0ffh,0ffh,080h,005h,0ffh,0ffh,0f0h,03fh,080h,01fh,0b7h,065h,069h,024h,000h,004h,001h,049h,01fh,0bfh,0ffh,0ffh,0cbh	; a3c0  ................?...ei$...I.....
	defb 0f2h,0f0h,001h,07fh,0ffh,0ffh,0ffh,0fdh,0f0h,0ffh,080h,064h,02fh,0ffh,087h,0ffh,000h,000h,01fh,0c4h,057h,069h,061h,000h,042h,0a4h,0a0h,00dh,01fh,0ffh,0ffh,0d7h	; a3e0  ...........d/.......Wia.B.......
	defb 07bh,03fh,0ffh,0feh,000h,000h,000h,002h,000h,035h,055h,04bh,0c1h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e9h,053h,05dh,0a8h,0a4h,095h,026h,06bh,06fh,07fh,0ffh	; a400  {?.......5UK..........S]...&ko..
	defb 0f7h,0f9h,0f0h,000h,007h,0d4h,01fh,005h,0afh,0c2h,080h,00fh,057h,0fah,03fh,0eeh,0ffh,0ffh,0ffh,0ffh,0f8h,010h,000h,000h,000h,000h,000h,000h,005h,033h,0ffh,0fbh	; a420  ............W.?..............3..
	defb 02bh,0ffh,0feh,008h,0feh,0ffh,0f1h,0ffh,0ffh,0ffh,0ffh,0fch,00fh,0bdh,0fch,00fh,0bfh,0ffh,0ffh,0fah,008h,000h,000h,000h,0f0h,000h,000h,000h,000h,02ah,0dch,0fdh	; a440  +............................*..
	defb 0ffh,0f0h,03fh,0feh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,039h,03dh,0ffh,0f8h,00fh,0ffh,0d0h,000h,000h,000h,0ffh,0ffh,0f8h,000h,000h,000h,07bh,000h,001h	; a460  ..?..........9=..............{..
	defb 0ffh,0ffh,01fh,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,03eh,0b5h,003h,07fh,0ffh,0f7h,0f8h,07fh,0f0h,0ffh,088h,042h,0ffh,0cfh,08fh,070h,00ch,002h,000h,0b3h,0ffh,0ffh,0ffh	; a480  .........>..........B...p.......
	defb 0bfh,0c0h,051h,0ffh,0ffh,0ffh,0ffh,0ffh,07eh,019h,0e0h,000h,017h,0efh,087h,0e0h,0ffh,0c0h,07fh,0aah,048h,04ah,000h,000h,000h,000h,030h,015h,0f2h,0dfh,0feh,087h	; a4a0  ..Q.....~...........HJ....0.....
	defb 0c5h,0f0h,01bh,0ffh,0ffh,0ffh,0ffh,0f7h,03fh,09fh,0ffh,0c0h,03dh,0fch,0beh,0f8h,00fh,080h,01fh,059h,051h,014h,090h,030h,080h,06ah,02ch,0eeh,0ffh,0dbh,07fh,0b7h	; a4c0  ........?...=......YQ..0.j,.....
	defb 0f5h,070h,001h,07fh,0ffh,0ffh,0ffh,0fdh,0f9h,07fh,0c1h,0e4h,02fh,0ffh,0f1h,0ffh,000h,000h,03fh,0fdh,01ah,092h,090h,040h,089h,011h,009h,05fh,04fh,0ffh,0ffh,0d7h	; a4e0  .p........../.....?....@..._O...
	defb 08fh,0dfh,0ffh,0feh,000h,000h,000h,090h,001h,0eah,0dah,099h,003h,076h,003h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,074h,0a9h,053h,0d5h,011h,00ah,091h,015h,0b7h,0d6h,0bfh	; a500  .............v.......t.S........
	defb 0fbh,080h,078h,000h,01fh,0fah,0fah,013h,07eh,015h,043h,03dh,03fh,081h,0ffh,0c3h,0bfh,0ffh,0ffh,0ffh,0f6h,000h,000h,000h,000h,000h,000h,000h,000h,04ah,0bdh,0adh	; a520  ..x.....~.C=?................J..
	defb 047h,0a7h,0bah,000h,07fh,0ffh,0cfh,0ffh,0ffh,0ffh,0ffh,0ffh,07eh,0d7h,0e0h,0f2h,07fh,0ffh,0ffh,0fch,080h,000h,000h,000h,00dh,000h,000h,000h,000h,014h,0c0h,0bfh	; a540  G...........~...................
	defb 0ffh,0e2h,07fh,0f1h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0c4h,073h,0ffh,0e0h,007h,0ffh,0dah,000h,000h,017h,0ffh,0ffh,0f0h,000h,000h,000h,02ch,000h,001h	; a560  ..............s..............,..
	defb 0ffh,0ffh,01fh,0bfh,0ffh,0ffh,0ffh,0ffh,0feh,07dh,0ebh,080h,0bfh,03fh,0ffh,0f0h,0ffh,0c0h,07fh,012h,005h,07fh,0c7h,0deh,010h,01ch,004h,000h,063h,0ffh,0ffh,0ffh	; a580  .........}...?..............c...
	defb 0cfh,080h,04fh,0ffh,0ffh,0ffh,0ffh,0ffh,07ch,0b2h,0f0h,000h,00bh,0f6h,00fh,060h,0ffh,0e0h,07fh,0b2h,0b1h,0a4h,090h,000h,000h,008h,04ch,0a5h,074h,06bh,0f9h,067h	; a5a0  ..O.....|......`..........L.tk.g
	defb 0eah,0f0h,01bh,0ffh,0ffh,0ffh,0ffh,0eah,0cah,03fh,0ffh,0f9h,0fbh,0ffh,0f8h,0fch,007h,0e0h,01fh,0b5h,01dh,02ah,005h,00eh,012h,08bh,088h,01bh,03fh,0ffh,0ffh,097h	; a5c0  .........?...........*......?...
	defb 0f2h,0f0h,001h,0bfh,0ffh,0ffh,0ffh,0f3h,0c2h,07fh,0c3h,0e0h,02fh,0ffh,0c4h,07fh,080h,000h,03fh,0eah,0c5h,06ch,048h,010h,020h,044h,084h,0a7h,097h,0ffh,0ffh,0abh	; a5e0  ............/.....?..lH. D......
	defb 0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,007h,095h,06dh,040h,003h,0fdh,0ffh,05fh,0e0h,07fh,0ffh,0ffh,0ffh,0c2h,00ah,0aah,028h,042h,001h,020h,0abh,05dh,0ffh,0ffh	; a600  ..........m@..._........(B. .]..
	defb 0fbh,0e4h,03ch,001h,0efh,0ffh,0f0h,00ah,0f9h,07bh,081h,070h,0dah,02fh,0ffh,01fh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,0a5h,05fh,0ffh	; a620  ..<......{.p./................_.
	defb 067h,087h,097h,000h,0f7h,0feh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,039h,0bfh,09fh,0ceh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,01eh,0e0h,000h,000h,000h,026h,080h,0ffh	; a640  g.....?.....9................&..
	defb 0ffh,0c4h,07fh,08fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,023h,02fh,0ffh,080h,007h,0ffh,0a0h,000h,000h,0bfh,0ffh,0ffh,0f8h,000h,000h,000h,040h,000h,001h	; a660  .............#/..............@..
	defb 0ffh,0ffh,08fh,0bfh,0ffh,0ffh,0ffh,0ffh,0f9h,09fh,0ffh,0c3h,0dfh,0ffh,0f9h,0f0h,0ffh,0e0h,07fh,064h,002h,09fh,0e7h,0ffh,030h,01eh,009h,002h,0c7h,0feh,06fh,0ffh	; a680  ...................d....0.....o.
	defb 0d7h,082h,06fh,0ffh,0ffh,0ffh,0ffh,0ffh,051h,0b1h,0f8h,000h,01dh,0fdh,09ch,060h,0ffh,0e0h,07fh,07dh,04ah,052h,040h,000h,000h,008h,0a5h,014h,0ffh,0b5h,024h,0c7h	; a6a0  ..o.....Q......`...}JR@.......$.
	defb 0e5h,0f0h,00dh,0ffh,0ffh,0ffh,0ffh,0dfh,073h,07fh,0ffh,0efh,0fbh,0feh,0a3h,07eh,003h,080h,00fh,06ah,0e6h,044h,0aah,010h,030h,022h,026h,0afh,0bfh,0ffh,0ffh,0efh	; a6c0  ........s......~...j.D..0"&.....
	defb 0f5h,078h,003h,0dfh,0ffh,0ffh,0ffh,0ffh,04ch,0ffh,0e1h,0deh,02fh,0ffh,0f9h,0ffh,0c0h,000h,077h,0e0h,080h,0a4h,010h,080h,080h,020h,0a1h,00fh,087h,0ffh,0ffh,0d7h	; a6e0  .x......L.../.....w...... ......
	defb 0ffh,0ffh,0fch,000h,000h,000h,000h,000h,03dh,02bh,0ffh,000h,007h,0efh,0fah,041h,011h,0ffh,0ffh,0ffh,0ffh,041h,065h,054h,082h,000h,020h,00ah,015h,0b6h,0bah,0cfh	; a700  ........=+.....A.....AeT.. .....
	defb 0fdh,0feh,01eh,00eh,01fh,0ffh,0e9h,057h,0c6h,0ffh,0cfh,0cfh,03eh,01fh,0fch,0ffh,0ffh,0ffh,0ffh,0ffh,0e3h,000h,000h,000h,000h,000h,000h,000h,002h,00bh,0f7h,03dh	; a720  .......W....>..................=
	defb 0f3h,0c3h,0ddh,001h,0ffh,0a1h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0a6h,03eh,07fh,0fbh,0ffh,0ffh,0ffh,0f0h,020h,000h,000h,000h,003h,070h,000h,000h,000h,040h,023h,0ddh	; a740  .............>...... ....p...@#.
	defb 0ffh,0e0h,0ffh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,06ah,0bfh,0ffh,007h,083h,0ffh,0c8h,080h,002h,0ffh,0ffh,0ffh,0feh,000h,000h,000h,00fh,0feh,001h	; a760  ...?.........j..................
	defb 0ffh,0ffh,08fh,0bfh,0ffh,0ffh,0ffh,0ffh,0f7h,0fbh,07fh,0ffh,07fh,0ffh,07fh,0f0h,0ffh,0f0h,07fh,0d9h,051h,06dh,0ffh,0ffh,060h,0fch,014h,009h,0c7h,0ffh,027h,0ffh	; a780  ....................Qm..`.....'.
	defb 0cbh,0c0h,02fh,0ffh,0ffh,0ffh,0ffh,0ffh,037h,0e7h,0f0h,000h,00dh,0fdh,021h,0e0h,0ffh,0c0h,03fh,090h,091h,06ch,080h,000h,000h,000h,048h,069h,076h,0deh,0cah,0e7h	; a7a0  ../.....7.....!...?..l....Hiv...
	defb 0f2h,0f0h,005h,0ffh,0ffh,0ffh,0ffh,0d4h,0e7h,0ffh,0dbh,0e7h,0f7h,0ffh,0cfh,0feh,000h,000h,00fh,095h,059h,029h,061h,041h,084h,091h,040h,036h,0dfh,0ffh,0ffh,0c7h	; a7c0  ....................Y)aA..@6....
	defb 0f2h,0fch,007h,0dfh,0ffh,0ffh,0ffh,0ebh,0b8h,0bfh,0e0h,0f0h,0cfh,0ffh,0ffh,0ffh,0e0h,0e0h,0e3h,0ebh,020h,012h,082h,000h,020h,081h,00eh,0b3h,087h,0ffh,0ffh,0afh	; a7e0  .................... ... .......
	defb 0f5h,0ffh,0ffh,0afh,0ffh,0ffh,0ffh,0ffh,0a1h,0ffh,0e0h,070h,05fh,0ffh,0ffh,0ffh,0f0h,073h,0f3h,0f1h,084h,009h,020h,040h,002h,004h,03eh,017h,0cbh,0ffh,0ffh,017h	; a800  ...........p_....s.... @..>.....
	defb 0ffh,0b8h,002h,0aah,0beh,007h,0ffh,0ffh,0dfh,0ffh,0fch,003h,0bfh,0ffh,0ffh,0ffh,0dfh,0ffh,0ddh,059h,0f8h,0a9h,040h,000h,000h,006h,00fh,002h,003h,0f6h,0fdh,03fh	; a820  ...................Y..@........?
	defb 0ffh,0eah,0e0h,003h,0ffh,0fch,00ch,003h,0ffh,007h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0dbh,0feh,0dfh,0a0h,088h,008h,000h,000h,000h,021h,0a8h,011h,0ffh,056h,0a4h,0ffh	; a840  .........................!...V..
	defb 0ffh,0ffh,0dfh,0ffh,082h,030h,01fh,0ffh,0ffh,0ffh,0f0h,00fh,0a7h,0e0h,0efh,03fh,0ffh,0ffh,0ffh,088h,000h,000h,000h,000h,000h,000h,011h,0e1h,0a8h,080h,001h,0ffh	; a860  .....0.........?................
	defb 0ffh,0ffh,0ffh,0f1h,07dh,0ffh,012h,0ffh,0fch,001h,0f9h,004h,000h,0bfh,060h,07dh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,010h,000h,000h,000h,001h,0a0h,007h,0ffh	; a880  ....}.........`}................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0feh,000h,03fh,0feh,000h,002h,0b7h,0feh,003h,03eh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,03ah,000h,000h,006h,020h,01fh,0ffh	; a8a0  ........?......>.........:... ..
	defb 0ffh,0ffh,0ffh,0ffh,0feh,0feh,001h,0ffh,08fh,007h,0ffh,0feh,005h,0ffh,0ebh,059h,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,000h,00ah,0f7h,080h,0ffh,0ffh	; a8c0  ...............Y................
	defb 0ffh,0ffh,0ffh,0ffh,0fch,001h,0ffh,0feh,007h,000h,007h,081h,083h,06bh,0f8h,01dh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,022h,0d0h,020h,00bh,0ffh,0ffh	; a8e0  .............k............". ...
	defb 0f2h,0ffh,0f1h,057h,0ffh,0ffh,0ffh,0ffh,0f1h,0bfh,0e0h,000h,05fh,0ffh,0ffh,0ffh,0f1h,077h,0f8h,0f8h,000h,01ah,041h,000h,000h,010h,0ffh,04ah,0a3h,0ffh,0ffh,0e7h	; a900  ...W........_....w....A....J....
	defb 0feh,05ch,003h,055h,05eh,00fh,0ffh,0ffh,0ffh,07fh,0ffh,083h,07fh,0ffh,0ffh,0ffh,0bfh,007h,0efh,0a2h,016h,094h,020h,000h,000h,006h,01fh,080h,00fh,0ffh,056h,05fh	; a920  .\.U^................. .......V_
	defb 0ffh,0f5h,070h,030h,07fh,0f0h,02ah,007h,0ffh,087h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0dbh,0feh,0deh,0a1h,014h,000h,080h,000h,000h,005h,040h,081h,06bh,06ah,090h,0ffh	; a940  ..p0..*...................@.kj..
	defb 0ffh,0ffh,0efh,0ffh,011h,030h,01bh,0bfh,0ffh,0ffh,0c0h,03fh,07fh,0c0h,0c7h,09fh,0ffh,0ffh,0ffh,002h,000h,000h,000h,000h,000h,004h,000h,0deh,000h,000h,003h,0ffh	; a960  .....0.....?....................
	defb 0ffh,0ffh,0ffh,0feh,03eh,0ffh,0d1h,0ffh,0f0h,007h,0d2h,000h,000h,01fh,0a0h,03dh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,02fh,0ffh,0f6h,000h,001h,060h,00fh,0ffh	; a980  ....>..........=......../....`..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,055h,0fch,000h,0ffh,07eh,080h,002h,01fh,0ffh,003h,0ceh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,000h,016h,000h,000h,005h,0c0h,03fh,0ffh	; a9a0  .....U...~....................?.
	defb 0ffh,0ffh,0ffh,0ffh,0feh,0fch,003h,0feh,00ah,001h,0f9h,0ffh,002h,0bfh,02bh,059h,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h,000h,002h,0dfh,0aah,001h,0ffh,0ffh	; a9c0  ..............+Y................
	defb 0ffh,0ffh,0ffh,0ffh,0fch,003h,0f9h,0ffh,003h,000h,006h,005h,041h,0ebh,0e0h,005h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,004h,02bh,050h,01fh,0ffh,0ffh	; a9e0  ............A..............+P...
	defb 0f5h,0ffh,081h,0a0h,07fh,0ffh,0ffh,0ffh,03bh,0bfh,0e0h,0feh,05fh,0ffh,0ffh,0ffh,0ffh,077h,0f2h,07dh,00ch,024h,090h,002h,000h,003h,0f9h,057h,0d3h,0ffh,0fdh,0cfh	; aa00  ........;..._....w.}.$.....W....
	defb 0ffh,0aeh,002h,0aah,0afh,0f3h,0edh,0ffh,0feh,07fh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0beh,0fbh,0efh,045h,06ah,052h,080h,000h,000h,00fh,05fh,080h,0bfh,0fdh,0b8h,03fh	; aa20  ...................EjR...._....?
	defb 0ffh,0fah,0b8h,078h,03fh,0e0h,000h,03fh,0ffh,0c3h,000h,0feh,038h,001h,0ffh,0ffh,0ebh,0feh,0bfh,054h,080h,040h,000h,000h,000h,00ah,029h,051h,0b6h,0b5h,028h,0ffh	; aa40  ...x?..?....8......T.@....)Q..(.
	defb 0ffh,0ffh,0f3h,0ffh,029h,090h,00eh,01fh,0ffh,0ffh,000h,07fh,07eh,0c0h,0afh,0dfh,0ffh,0ffh,0ffh,048h,000h,000h,000h,000h,000h,000h,04fh,075h,0d0h,000h,007h,0ffh	; aa60  ....).......~......H......Ou....
	defb 0ffh,0ffh,0ffh,0ffh,09ch,00ah,0e0h,0ffh,0c0h,00fh,086h,000h,000h,01fh,070h,03eh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,053h,0ffh,0ffh,0fbh,0feh,0b0h,00fh,0ffh	; aa80  ..............p>........S.......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,07dh,0f8h,001h,0ffh,07fh,080h,00ch,01fh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,007h,0d8h,000h,01bh,080h,05fh,0ffh	; aaa0  .....}........................_.
	defb 0ffh,0ffh,0ffh,0ffh,0fdh,0f8h,007h,0ffh,00eh,003h,0feh,07dh,083h,07eh,0dbh,0a9h,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,025h,03fh,0f4h,002h,0ffh,0ffh	; aac0  ...........}.~............%?....
	defb 0ffh,0ffh,0ffh,0ffh,0fch,007h,0feh,07dh,083h,002h,084h,000h,007h,06bh,0a0h,002h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,012h,014h,080h,04fh,0ffh,0ffh	; aae0  .......}.....k...............O..
	defb 0fah,0ffh,080h,045h,01fh,0ffh,0ffh,0ffh,09bh,0ffh,0f1h,001h,05fh,0ffh,0ffh,0ffh,0feh,003h,0f8h,03eh,00eh,008h,000h,000h,000h,003h,0a8h,0a9h,0a1h,0ffh,0ffh,05fh	; ab00  ...E........_......>..........._
	defb 0ffh,057h,003h,055h,0d7h,0e0h,002h,01fh,0feh,03fh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,0bdh,0fdh,0efh,0b2h,065h,020h,000h,000h,000h,007h,0efh,000h,0ffh,0efh,0d5h,07fh	; ab20  .W.U.....?..........e ..........
	defb 0ffh,0fdh,05ch,0fch,03fh,0e0h,000h,07fh,0ffh,0e0h,0e0h,0f8h,000h,000h,03fh,0ffh,0f5h,0fdh,07fh,0a9h,001h,000h,000h,000h,000h,000h,086h,000h,02dh,06ah,040h,0ffh	; ab40  ..\.?.........?.............-j@.
	defb 0ffh,0ffh,0fdh,0ffh,021h,080h,007h,03eh,0ffh,0feh,001h,0ffh,0e8h,0e0h,05fh,0efh,0ffh,0ffh,0feh,020h,000h,000h,000h,000h,000h,000h,0bch,02bh,070h,000h,007h,0ffh	; ab60  ....!..>......_.... .......+p...
	defb 0ffh,0ffh,0ffh,0ffh,0e7h,09fh,0e0h,0ffh,000h,03fh,000h,005h,0e0h,016h,0a0h,03eh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,038h,0aah,057h,0ddh,0ffh,0c8h,02fh,0ffh	; ab80  .........?.....>........8.W.../.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,05dh,0f0h,007h,0ffh,03fh,040h,010h,01fh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,001h,0fch,000h,070h,010h,0bfh,0ffh	; aba0  .....]...?@.................p...
	defb 0ffh,0ffh,0ffh,0ffh,0fdh,0f0h,00fh,0ffh,01dh,001h,0fch,000h,043h,0bdh,02dh,0a1h,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,012h,0efh,050h,001h,0ffh,0ffh	; abc0  ............C.-.............P...
	defb 0ffh,0ffh,0ffh,0ffh,0fch,00fh,0fch,000h,043h,080h,04ch,000h,00eh,0ebh,080h,002h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,001h,04ah,020h,09fh,0ffh,0ffh	; abe0  ........C.L................J ...
	defb 0f9h,0ffh,000h,0eah,0a7h,0ffh,0ffh,0ffh,01fh,0ffh,0f0h,0feh,05fh,0ffh,0ffh,0ffh,0f9h,0fch,0fdh,0ffh,00eh,015h,020h,000h,000h,006h,0d2h,017h,0d1h,0ffh,0ffh,02fh	; ac00  ............_......... ......../
	defb 0ffh,0abh,001h,0abh,0ebh,0c0h,000h,007h,0feh,03fh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0bbh,0fch,0efh,0c8h,088h,04ah,000h,000h,000h,00bh,0ech,001h,0ffh,0f5h,06ah,0bfh	; ac20  .........?...........J........j.
	defb 0ffh,0feh,0afh,0feh,07fh,0ech,000h,0fbh,0efh,0f8h,0fch,0e0h,01fh,0ffh,0cfh,0ffh,0f8h,0f8h,0ffh,040h,040h,010h,000h,000h,000h,000h,049h,0c6h,0afh,094h,000h,0ffh	; ac40  ...................@@.....I.....
	defb 0ffh,0ffh,0fdh,0ffh,061h,010h,008h,000h,0ffh,0f8h,003h,0ffh,0c0h,0fdh,007h,0e7h,0ffh,0ffh,0ffh,040h,000h,000h,000h,000h,000h,007h,0e0h,07eh,01ch,000h,00bh,0ffh	; ac60  ....a..............@.......~....
	defb 0ffh,0ffh,0ffh,0ffh,0f9h,0bch,070h,0feh,000h,0ffh,080h,003h,080h,038h,040h,03eh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,02eh,02dh,0a8h,020h,09eh,0d0h,01fh,0ffh	; ac80  ......p......8@>.........-. ....
	defb 0ffh,0ffh,0ffh,0ffh,0feh,0ebh,0e0h,01fh,0ffh,03fh,080h,000h,03fh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,000h,015h,0ffh,085h,040h,05fh,0ffh	; aca0  .........?..?................@_.
	defb 0ffh,0ffh,0ffh,0ffh,0fdh,0e0h,01fh,0ffh,0ffh,010h,038h,000h,001h,0fah,0d5h,0d9h,0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,008h,0d6h,0f4h,002h,0ffh,0ffh	; acc0  ..........8.....................
	defb 0ffh,0ffh,0ffh,0ffh,0fch,01fh,0f8h,000h,002h,0c0h,098h,000h,01fh,06bh,080h,002h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,008h,025h,010h,05fh,0ffh,0ffh	; ace0  .............k.............%._..
	defb 0fdh,0fch,000h,055h,053h,0ffh,080h,000h,07fh,03fh,0f0h,000h,05fh,0ffh,0ffh,0ffh,0f7h,0ffh,07eh,09fh,08eh,028h,082h,000h,000h,007h,000h,02bh,061h,0ffh,0feh,0afh	; ad00  ...US....?.._.....~..(.....+a...
	defb 0ffh,095h,080h,0f7h,0f3h,0c0h,000h,007h,0feh,03fh,0ffh,0feh,07fh,0ffh,0ffh,0ffh,0bbh,0feh,0eeh,045h,016h,020h,080h,000h,000h,023h,076h,083h,0ffh,0bbh,054h,07fh	; ad20  .........?.........E. ...#v...T.
	defb 0ffh,0ffh,057h,0ffh,0ffh,0ech,050h,0f1h,0c1h,0fch,0feh,080h,07fh,07fh,0f3h,0ffh,0feh,003h,0ffh,08ah,088h,004h,000h,000h,000h,000h,025h,030h,059h,068h,041h,0ffh	; ad40  ..W...P...................%0YhA.
	defb 0ffh,0ffh,0feh,0ffh,081h,038h,018h,000h,0ffh,0e0h,00fh,0ffh,0c1h,0ffh,007h,0f7h,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,000h,00fh,041h,090h,046h,000h,007h,0ffh	; ad60  .....8....................A.F...
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0b7h,078h,0f8h,001h,0ffh,080h,019h,0c0h,039h,080h,0beh,0ffh,0ffh,0ffh,0f4h,000h,000h,000h,000h,017h,012h,000h,000h,05dh,0a0h,02fh,0ffh	; ad80  ......x......9..............]./.
	defb 0ffh,0ffh,0ffh,0ffh,0feh,0efh,0c0h,03fh,0ffh,07fh,0c0h,030h,0ffh,0ffh,0fch,07eh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,000h,002h,02ah,093h,080h,0bfh,0ffh	; ada0  .......?...0...~...........*....
	defb 0ffh,0ffh,0ffh,0ffh,0fdh,0c0h,03fh,0ffh,0ffh,0e0h,068h,000h,002h,0fah,0d2h,0e5h,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,004h,048h,0dbh,050h,015h,0ffh,0ffh	; adc0  ......?...h...............H.P...
	defb 0ffh,0ffh,0ffh,0ffh,0fch,03fh,078h,000h,000h,020h,078h,00ah,01fh,0ebh,0c0h,002h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h,04ah,041h,07fh,0ffh,0ffh	; ade0  .....?x.. x................JA...
	defb 0feh,0e0h,000h,0aah,0a9h,0feh,07fh,0ffh,0ffh,07fh,0fch,000h,0bfh,0ffh,0ffh,0ffh,0efh,0ffh,0bfh,04fh,0feh,094h,050h,000h,000h,006h,000h,005h,0a1h,0ffh,0fdh,05fh	; ae00  ...................O..P........_
	defb 0ffh,0eah,0c0h,07bh,0ffh,0a0h,004h,003h,0feh,00fh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0bbh,0feh,0efh,092h,060h,04ah,000h,000h,000h,016h,0edh,017h,0ffh,0d6h,0a8h,0ffh	; ae20  ...{................`J..........
	defb 0ffh,0ffh,0abh,0ffh,0ffh,0f4h,009h,0e1h,0c4h,0ffh,0f8h,001h,0ffh,05fh,0fch,0ffh,0ffh,0ffh,0ffh,050h,002h,000h,000h,000h,000h,000h,092h,0e9h,016h,090h,000h,0ffh	; ae40  ............._.....P............
	defb 0ffh,0ffh,0ffh,07fh,0c7h,030h,0f8h,002h,0ffh,080h,03fh,0ffh,003h,0feh,001h,0fbh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,000h,07ch,088h,012h,08eh,040h,007h,0ffh	; ae60  .....0....?..............|...@..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,07dh,07fh,0e0h,007h,0ffh,0c0h,002h,040h,03eh,003h,03eh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,021h,080h,000h,000h,029h,0c0h,01fh,0ffh	; ae80  .....}......@>.>........!...)...
	defb 0ffh,0ffh,0ffh,0ffh,0feh,0afh,080h,07fh,0ffh,07fh,0e0h,03fh,0ffh,0ffh,0fbh,0bbh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h,000h,000h,001h,02ch,000h,07fh,0ffh	; aea0  ...........?................,...
	defb 0ffh,0ffh,0ffh,0ffh,0fdh,080h,07fh,0fbh,0ffh,081h,054h,000h,083h,0f5h,0eeh,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,012h,0d4h,0a0h,00bh,0ffh,0ffh	; aec0  ..........T.....................
	defb 0ffh,0ffh,0ffh,0ffh,0fch,03fh,07ch,000h,080h,000h,05ch,001h,03eh,0ebh,0c0h,002h,0ffh,0e1h,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,0cah,000h,0ffh,0ffh,0ffh	; aee0  .....?|...\.>...................
	defb 0feh,0f0h,001h,055h,05dh,0e1h,0ffh,0ffh,0dfh,0ffh,0fch,000h,0bfh,0ffh,0ffh,0ffh,0dfh,0ffh,0ddh,053h,0fch,0e9h,000h,000h,000h,006h,000h,011h,041h,0ffh,0bfh,01fh	; af00  ...U]..............S........A...
	defb 0ffh,0f5h,040h,01fh,0ffh,0e2h,004h,001h,0ffh,00fh,0ffh,0fdh,0ffh,0ffh,0ffh,0ffh,0bbh,0feh,0eeh,049h,015h,001h,000h,000h,000h,00ah,012h,00bh,0ffh,0e9h,01ah,0ffh	; af20  ..@................I............
	defb 0ffh,0ffh,0ddh,0ffh,0ffh,0f8h,07bh,0e1h,083h,0ffh,000h,003h,0ffh,0bfh,0feh,07fh,0ffh,0ffh,0ffh,021h,010h,000h,000h,000h,000h,001h,049h,0eah,043h,040h,003h,0ffh	; af40  ......{............!......I.C@..
	defb 0ffh,0ffh,0ffh,08eh,0fdh,0f1h,0f8h,07fh,0feh,000h,07fh,0ffh,003h,07fh,080h,0fbh,0ffh,0ffh,0ffh,0d0h,000h,000h,000h,000h,007h,0e8h,020h,080h,003h,080h,007h,0ffh	; af60  .......................... .....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,077h,0ffh,080h,00fh,0ffh,0c0h,00dh,0c0h,0feh,001h,0ceh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,0f0h,000h,000h,013h,0a0h,02fh,0ffh	; af80  .....w......................../.
	defb 0ffh,0ffh,0ffh,0ffh,0feh,0ffh,000h,0ffh,0ffh,09fh,0e0h,07fh,0fbh,03fh,0f4h,0b8h,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,000h,024h,0aah,001h,07fh,0ffh	; afa0  .............?.............$....
	defb 0ffh,0ffh,0ffh,0ffh,0fdh,000h,0ffh,0f7h,0fbh,000h,004h,040h,083h,0f5h,0f1h,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,001h,005h,02dh,0c8h,017h,0ffh,0ffh	; afc0  ...........@...............-....
	defb 0ffh,0ffh,0ffh,0ffh,0fch,07fh,0fch,040h,080h,000h,030h,0ffh,0dfh,0d7h,0f0h,002h,0ffh,0deh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,010h,010h,080h,0ffh,0ffh,0ffh	; afe0  .......@..0.....................
	defb 0ffh,0ffh,0ffh,0ffh,0fch,0fah,07fh,081h,080h,040h,039h,0ffh,0f5h,0afh,0f0h,002h,0feh,023h,07fh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,001h,025h,001h,0ffh,0ffh,0ffh	; b000  .........@9......#.........%....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0a7h,04ch,03ah,000h,09eh,01eh,07eh,03fh,0cbh,0fch,00fh,01ch,0c0h,01bh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; b020  ......L:...~?...................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0beh,0abh,004h,001h,0c7h,034h,09fh,0ffh,0fah,0feh,0bbh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b040  ..........4.....................
	defb 0ffh,0ffh,0ffh,0ffh,0feh,0fbh,057h,0d3h,05ah,0ebh,05ah,0efh,0ffh,0feh,0bfh,0ffh,04fh,0ffh,0cfh,03fh,0fch,0f3h,0ffh,0ffh,09eh,07fh,0f9h,03fh,0ffh,09fh,0ffh,0f2h	; b060  ......W.Z.Z.....O..?.......?....
	defb 0ffh,0ffh,0ffh,0ffh,0f3h,095h,096h,0bah,047h,0ffh,0ffh,09fh,0dfh,0ffh,0ffh,0ffh,07fh,0cfh,0ceh,07ch,03eh,073h,0f3h,09fh,09ch,0f8h,07ch,0e7h,0f3h,09fh,039h,0f2h	; b080  ........G..........|>s....|...9.
	defb 0ffh,0ffh,0ffh,0ffh,05fh,0f0h,07fh,0dfh,0ech,0ffh,087h,0efh,0c2h,0ffh,0ffh,0ffh,000h,04fh,0c9h,0f9h,09fh,093h,0ffh,0feh,033h,0f3h,03fh,027h,0f3h,09fh,039h,0f2h	; b0a0  ...._............O......3.?'..9.
	defb 0ffh,0ffh,0ffh,0f4h,0ffh,07bh,079h,07eh,09fh,0cfh,0ffh,0ffh,0ffh,0f7h,0ffh,0ffh,03eh,04fh,0c3h,0ffh,0ffh,0c3h,0f3h,09fh,087h,0ffh,0ffh,087h,0f3h,09fh,039h,0f2h	; b0c0  .....{y~........>O............9.
	defb 0ffh,0ffh,0ffh,0a7h,0cbh,0b7h,08fh,0f8h,0ffh,0feh,0d5h,0b7h,0c0h,0ffh,0ffh,0ffh,03fh,0ffh,0cfh,0f3h,0e7h,0f3h,0ffh,0ffh,01fh,0e7h,0cfh,0e7h,0f3h,09fh,0ffh,0f2h	; b0e0  ................?...............
	defb 0ffh,0ffh,0ffh,0ffh,0feh,0ceh,0feh,005h,040h,040h,01bh,0ffh,05bh,05fh,0f0h,002h,0fdh,0f1h,0bfh,0ffh,0ffh,0ffh,0ffh,0f2h,080h,000h,004h,08ah,007h,0ffh,0ffh,0ffh	; b100  ........@@..[_..................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0beh,050h,01ch,0c1h,03fh,03fh,0e8h,0ffh,0d3h,0f8h,000h,0eeh,060h,00dh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; b120  ......P..??......`..............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0b5h,057h,08ch,003h,0f0h,074h,05fh,0ffh,0f9h,0ffh,0feh,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h	; b140  ......W...t_....................
	defb 0ffh,0ffh,0ffh,0ffh,0feh,07eh,08bh,0abh,04ah,0ebh,05bh,077h,0ffh,0ffh,05fh,0ffh,04fh,0ffh,0cfh,03fh,0fch,0f3h,0ffh,0ffh,09eh,07fh,0f9h,03fh,0ffh,09fh,0ffh,0f2h	; b160  .....~..J.[w.._.O..?.......?....
	defb 0ffh,0ffh,0ffh,0ffh,0f7h,069h,0aeh,0bbh,09fh,0ffh,001h,0c7h,0efh,0ffh,0ffh,0ffh,07fh,0cfh,0cch,0fch,03fh,033h,0f3h,09fh,099h,0f8h,07eh,067h,0f3h,09fh,039h,0f2h	; b180  .....i..............?3....~g..9.
	defb 0ffh,0ffh,0ffh,0feh,05fh,0b0h,07fh,08fh,0d1h,0ffh,03fh,0e3h,06eh,0ffh,0ffh,0ffh,03eh,04fh,0c9h,0f3h,0cfh,093h,0ffh,0ffh,033h,0e7h,09fh,027h,0f3h,09fh,039h,0f2h	; b1a0  ...._.....?.n...>O......3..'..9.
	defb 0ffh,0ffh,0ffh,0e4h,0ffh,076h,0f0h,07fh,01fh,08ch,0ffh,080h,03fh,0f7h,0ffh,0ffh,03eh,04fh,0c3h,0ffh,0ffh,0c3h,0f3h,09fh,087h,0ffh,0ffh,087h,0f3h,09fh,039h,0f2h	; b1c0  .....v......?...>O............9.
	defb 0ffh,0ffh,0ffh,01fh,09fh,0bfh,01ch,0f1h,0fdh,0feh,0abh,073h,0e0h,07fh,0ffh,0ffh,01fh,0ffh,0cfh,0e7h,0f3h,0f3h,0ffh,0feh,01fh,0cfh,0e7h,0e7h,0f3h,0cfh,0ffh,0e6h	; b1e0  ...........s....................
	defb 0ffh,0ffh,0ffh,0ffh,0feh,0f9h,07ch,000h,004h,0c0h,03fh,0fdh,097h,0bfh,0f0h,006h,0fbh,030h,0dfh,0ffh,0ffh,0ffh,0ffh,0fch,000h,001h,011h,050h,01fh,0ffh,0ffh,0ffh	; b200  ......|...?......0.........P....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0aeh,0a0h,01eh,0e0h,0ffh,0feh,093h,0ffh,0ebh,0f0h,000h,07eh,042h,01dh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,005h,01ch,071h,0c4h,04eh,01ch	; b220  ................~B..........q.N.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0b6h,02fh,0eah,007h,0efh,0b4h,05fh,0ffh,0fah,0ffh,0ffh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch	; b240  ....../...._....?...............
	defb 0ffh,0ffh,0ffh,0ffh,0feh,0ceh,0abh,04ah,0aah,0e9h,024h,077h,0ffh,0ffh,02bh,0ffh,04fh,0ffh,0cfh,03eh,07ch,0f3h,0ffh,0ffh,09eh,07ch,0f9h,03fh,0ffh,09fh,0c7h,0f2h	; b260  .......J..$w..+.O..>|....|.?....
	defb 0ffh,0ffh,0ffh,0ffh,0e7h,01bh,0b1h,0bah,03fh,0f0h,06fh,0e7h,0efh,0ffh,0ffh,0ffh,07fh,0cfh,0cch,0fch,03fh,033h,0f3h,03fh,099h,0f8h,07eh,067h,0f3h,09fh,039h,0f2h	; b280  ........?.o.........?3.?..~g..9.
	defb 0ffh,0ffh,0ffh,0feh,0bfh,0fch,03fh,08fh,0a1h,0fch,07fh,0f9h,0f5h,07fh,0ffh,0ffh,03eh,04fh,0c9h,0f3h,0cfh,093h,0ffh,0ffh,013h,0e7h,09fh,027h,0f3h,09fh,039h,0f2h	; b2a0  ......?.........>O.........'..9.
	defb 0ffh,0ffh,0ffh,0edh,0feh,0eeh,0e2h,07ah,03fh,0ddh,0fch,02fh,0dfh,0fbh,0ffh,0ffh,03eh,04fh,0c7h,0ffh,0ffh,0e3h,0f3h,03fh,08fh,0ffh,0ffh,0c7h,0f3h,09fh,039h,0f2h	; b2c0  .......z?../....>O.....?......9.
	defb 0ffh,0ffh,0ffh,00dh,03eh,07eh,01fh,0f3h,0fdh,0fdh,0feh,0e3h,0f0h,07fh,07fh,0ffh,000h,000h,000h,007h,0f0h,000h,000h,000h,000h,00fh,0e0h,000h,003h,0c0h,000h,006h	; b2e0  ....>~..........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,066h,07ch,000h,00eh,0a0h,03fh,0f2h,0ceh,04fh,0f8h,006h,0e7h,098h,06fh,0ffh,0ffh,0ffh,0ffh,0ffh,001h,020h,048h,0c8h,01fh,0ffh,0ffh,0ffh	; b300  .....f|...?..O....o...... H.....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0abh,0a8h,01fh,0e0h,0bfh,0fdh,067h,0ffh,0e7h,0f4h,000h,03eh,0a2h,07bh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,01fh,004h,096h,028h,0beh,060h	; b320  ...........g....>.{..........(.`
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0b7h,05fh,0c0h,03fh,0d0h,0b5h,01fh,0ffh,0f9h,0ffh,0ffh,040h,000h,00fh,0c0h,003h,0fch,000h,007h,0ffh,080h,007h,000h,000h,070h,000h,01eh	; b340  ......_.?.......@............p..
	defb 0ffh,0ffh,0ffh,0ffh,0feh,0ddh,02bh,05ah,0aah,0f5h,099h,0f3h,0ffh,0ffh,0c5h,055h,040h,00fh,0cfh,03eh,07ch,0f3h,0f0h,07fh,09eh,07ch,0f9h,007h,0f0h,01fh,083h,0f2h	; b360  ......+Z.......U@..>|....|......
	defb 0ffh,0ffh,0ffh,0ffh,0efh,0c7h,0cfh,0b8h,0ffh,0b0h,0ffh,0f1h,0f7h,0ffh,0ffh,0ffh,07fh,0cfh,0cch,0fch,03fh,033h,0f0h,07fh,099h,0f8h,07eh,067h,0f3h,09fh,039h,0f2h	; b380  ....................?3....~g..9.
	defb 0ffh,0ffh,0ffh,0fch,03bh,0dfh,0f7h,01fh,040h,07ch,0ffh,0fch,0ffh,0bfh,0ffh,0ffh,03eh,04fh,0c9h,0f3h,0cfh,093h,0f0h,07fh,093h,0e7h,09fh,027h,0f3h,09fh,039h,0f2h	; b3a0  ....;...@|......>O.........'..9.
	defb 0ffh,0ffh,0ffh,0ebh,0fch,0fdh,0f0h,07eh,07fh,05fh,0f0h,0ffh,0e7h,0fbh,0ffh,0ffh,03fh,01fh,0c7h,0ffh,0ffh,0e3h,0f0h,07fh,08fh,0ffh,0ffh,0c7h,0f3h,09fh,083h,0f2h	; b3c0  .......~._......?...............
	defb 0ffh,0ffh,0ffh,016h,07ch,0feh,07dh,0c3h,0fdh,0fdh,0dfh,0d7h,07eh,07fh,07fh,0ffh,040h,000h,000h,007h,0f0h,000h,000h,000h,040h,00fh,0e0h,000h,003h,0f0h,000h,01eh	; b3e0  ....|.}.....~...@.......@.......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,01fh,078h,000h,01ch,003h,05fh,0ebh,0bch,0afh,0ffh,08eh,0dbh,090h,06fh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,00ah,091h,010h,07fh,0ffh,0ffh,0ffh	; b400  ......x..._.......o.............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0beh,050h,002h,01fh,0ffh,0ffh,06fh,0ffh,0e9h,0feh,000h,03fh,054h,0f7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,02ah,0f9h,008h,051h,040h,030h	; b420  ......P....o....?T........*..Q@0
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,06eh,0ffh,0c0h,063h,0d6h,0b5h,0dfh,0ffh,0fch,0ffh,0ffh,040h,000h,00fh,080h,001h,0f8h,000h,001h,0ffh,000h,003h,000h,000h,040h,000h,006h	; b440  .....n..c.......@............@..
	defb 0ffh,0ffh,0ffh,0ffh,0feh,0bdh,06bh,05ah,0a9h,00ch,0c7h,0f9h,0ffh,0ffh,0f2h,0a8h,000h,00fh,0ceh,07eh,07eh,073h,0f3h,03fh,09ch,0fch,0fch,007h,0f0h,01fh,039h,0f2h	; b460  ......kZ...........~~s.?......9.
	defb 0ffh,0ffh,0ffh,0ffh,0cfh,0ffh,0e1h,0bfh,0ffh,071h,0fah,0fch,0f7h,0ffh,0ffh,0ffh,07fh,0cfh,0cch,0fch,03fh,033h,0ffh,0ffh,039h,0f8h,07eh,067h,0f3h,09fh,039h,0f2h	; b480  .........q..........?3..9.~g..9.
	defb 0ffh,0ffh,0ffh,0fdh,07fh,0efh,07eh,01ch,083h,0f1h,0f9h,0feh,07eh,03fh,0ffh,0ffh,03eh,04fh,0c9h,0f3h,0cfh,093h,0f3h,03fh,093h,0e7h,09fh,027h,0f3h,09fh,039h,0f2h	; b4a0  ......~.....~?..>O.....?...'..9.
	defb 0ffh,0ffh,0ffh,0cbh,0f9h,0fbh,000h,0fah,07fh,01fh,0e5h,07dh,0b3h,0fdh,0ffh,0ffh,03fh,0ffh,0c7h,0ffh,0ffh,0e3h,0ffh,0ffh,08fh,0ffh,0ffh,0c7h,0f3h,09fh,0c7h,0f2h	; b4c0  ...........}....?...............
	defb 0ffh,0ffh,0feh,0fch,0f9h,0fch,0fdh,0dfh,0e7h,0fbh,0fdh,0ffh,0ffh,07fh,07fh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch	; b4e0  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0bbh,098h,00ah,01ch,006h,0bfh,0feh,071h,09fh,0ffh,0d6h,0dbh,088h,0b7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,079h,0ffh,0ffh,0ffh,0ffh	; b500  ............q..............y....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0b4h,0d4h,000h,007h,0e3h,09fh,0cfh,0ffh,0f5h,0feh,000h,0ffh,0d3h,0f7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,044h,0f2h,00fh,09eh,071h,0c0h	; b520  ..........................D...q.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,07dh,0ffh,0ffh,0ddh,0d2h,0b5h,0efh,0ffh,0fdh,07fh,0ffh,04fh,0ffh,0cfh,09fh,0f9h,0f3h,0ffh,0f8h,07eh,03fh,0f3h,03fh,0fch,0cfh,0ffh,0e6h	; b540  .....}..........O.......~?.?....
	defb 0ffh,0ffh,0ffh,0ffh,0fdh,0bah,06bh,05ah,0adh,0feh,0ffh,0feh,0ffh,0ffh,0f8h,003h,07fh,0cfh,0ceh,07eh,07eh,073h,0f3h,09fh,09ch,0fch,0fch,0e7h,0f3h,09fh,039h,0f2h	; b560  ......kZ...........~~s........9.
	defb 0ffh,0ffh,0ffh,0ffh,0dfh,0ffh,0f8h,03fh,0ffh,083h,0e1h,0feh,07bh,0ffh,0ffh,0ffh,07fh,0cfh,0cch,0fch,03fh,033h,0ffh,0ffh,039h,0f8h,07eh,067h,0f3h,09fh,039h,0f2h	; b580  .......?....{.......?3..9.~g..9.
	defb 0ffh,0ffh,0ffh,0f8h,07fh,0beh,0fch,0beh,04fh,0e3h,0f3h,0ffh,01fh,0dfh,0ffh,0ffh,03eh,04fh,0c3h,0f3h,0cfh,0c3h,0f3h,09fh,087h,0e7h,09fh,087h,0f3h,09fh,039h,0f2h	; b5a0  ........O.......>O............9.
	defb 0ffh,0ffh,0ffh,0d3h,0f1h,0b6h,0e1h,0feh,0feh,01fh,0cah,0bfh,091h,0fdh,0ffh,0ffh,03fh,0ffh,0c7h,0fch,01fh,0e3h,0ffh,0ffh,08fh,0f8h,03fh,0c7h,0f3h,09fh,0ffh,0f2h	; b5c0  ................?.........?.....
	defb 0ffh,0ffh,0feh,0f9h,0f7h,0f9h,0fdh,09fh,0dfh,0fbh,0d7h,0ffh,0ffh,0bfh,0bfh,0ffh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h	; b5e0  ................?...............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0b7h,06ch,001h,03ch,00eh,01fh,0dbh,0e7h,0afh,0ffh,0efh,05dh,0cch,037h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,003h,0ffh,0ffh,0ffh,0ffh	; b600  ......l.<.......].7.............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0abh,05fh,000h,007h,082h,094h,0dfh,0ffh,0f3h,0fch,041h,0fdh,01fh,0efh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,002h,000h,000h,000h	; b620  ......_........A................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,074h,0dfh,0f3h,0a5h,0eah,054h,0efh,0ffh,0fch,0ffh,0ffh,04fh,0ffh,0cfh,03fh,0fch,0f3h,0ffh,0feh,03eh,07fh,0f9h,03fh,0fch,01fh,0ffh,0f2h	; b640  .....t....T.....O..?....>..?....
	defb 0ffh,0ffh,0ffh,0ffh,0f9h,07ah,0eah,09ah,0a4h,000h,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,07fh,0cfh,0ceh,07ch,03eh,073h,0f3h,09fh,09ch,0f8h,07ch,0e7h,0f3h,09fh,039h,0f2h	; b660  .....z.............|>s....|...9.
	defb 0ffh,0ffh,0ffh,0ffh,09fh,0ffh,0ffh,0ffh,0ffh,08fh,0c7h,0ffh,02bh,0ffh,0ffh,0ffh,07fh,0cfh,0cch,0f9h,09fh,033h,0ffh,0feh,079h,0f3h,03eh,067h,0f3h,09fh,039h,0f2h	; b680  ............+........3..y.>g..9.
	defb 0ffh,0ffh,0ffh,0f8h,07fh,0beh,03eh,03eh,08fh,0e7h,0e7h,0ffh,0c7h,01fh,0ffh,0ffh,03eh,04fh,0c3h,0f0h,00fh,0c3h,0f3h,09fh,087h,0e0h,01fh,087h,0f3h,09fh,039h,0f2h	; b6a0  ......>>........>O............9.
	defb 0ffh,0ffh,0ffh,097h,0c3h,065h,0c3h,0fch,0feh,09fh,095h,07bh,08eh,0fdh,0ffh,0ffh,03fh,0ffh,0c7h,0f8h,00fh,0e3h,0ffh,0ffh,08fh,0f0h,01fh,0c7h,0f3h,09fh,0ffh,0f2h	; b6c0  .....e.....{....?...............
	defb 0ffh,0ffh,0feh,0ffh,0e7h,0f3h,0ffh,03fh,0dfh,0f7h,0ffh,0bfh,0ffh,0bfh,0ffh,0ffh,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h	; b6e0  .......?........................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0aah,0b7h,0e4h,005h,00fh,01fh,0b7h,08fh,097h,0ffh,08fh,05dh,0c4h,01bh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b700  ................]...............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0aah,0a7h,004h,003h,0c3h,09bh,05fh,0ffh,0f5h,0fch,01fh,0eah,05fh,0dfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,004h,000h,000h,000h	; b720  ..........._....._..............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,051h,0afh,0efh,042h,0ebh,05ah,0efh,0ffh,0feh,07fh,0ffh,04fh,0ffh,0cfh,03fh,0fch,0f3h,0ffh,0ffh,01eh,07fh,0f9h,03fh,0ffh,09fh,0ffh,0f2h	; b740  .....Q..B.Z.....O..?.......?....
	defb 0ffh,0ffh,0ffh,0ffh,0fbh,074h,0cah,0bah,0b6h,00fh,0ffh,0bfh,0bfh,0ffh,0ffh,0ffh,07fh,0cfh,0ceh,07ch,03eh,073h,0f3h,09fh,09ch,0f8h,07ch,0e7h,0f3h,09fh,039h,0f2h	; b760  .....t.............|>s....|...9.
	defb 0ffh,0ffh,0ffh,0ffh,03fh,0ffh,0ffh,0ffh,0ffh,01fh,0cfh,0ffh,09dh,0ffh,0ffh,0ffh,000h,04fh,0c9h,0f9h,09fh,093h,0ffh,0f8h,073h,0f3h,03fh,027h,0f3h,09fh,039h,0f2h	; b780  ....?............O......s.?'..9.
	defb 0ffh,0ffh,0ffh,0f2h,0ffh,0bfh,0fch,03dh,01fh,0cfh,0ffh,0ffh,0e7h,0cfh,0ffh,0ffh,03eh,04fh,0c3h,0ffh,0ffh,0c3h,0f3h,09fh,087h,0ffh,0ffh,087h,0f3h,09fh,039h,0f2h	; b7a0  .......=........>O............9.
	defb 0ffh,0ffh,0ffh,0bfh,0e6h,0cbh,0cfh,0bch,0ffh,0bfh,02ah,0bah,081h,0feh,0ffh,0ffh,03fh,0ffh,0c7h,0f3h,0e7h,0e3h,0ffh,0ffh,08fh,0e7h,0cfh,0c7h,0f3h,09fh,0ffh,0f2h	; b7c0  ..........*.....?...............
	defb 0ffh,0ffh,0fdh,0ffh,0cfh,0e3h,0fch,07fh,03fh,0f7h,0ffh,0ffh,0ffh,0dfh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7e0  ........?.......................

; ----------------------------------------------------------------------
; DATOS colores: Los colores del Spectrum, 32 por fila
;   0xb800..0xbb00  (768 bytes)
DATA_colores:
	defb 028h,028h,078h,078h,078h,078h,078h,078h,078h,078h,068h,068h,068h,068h,068h,068h,068h,028h,028h,028h,028h,068h,068h,068h,068h,068h,068h,068h,068h,068h,028h,028h	; b800  ((xxxxxxxxhhhhhhh((((hhhhhhhhh((
	defb 028h,078h,078h,078h,078h,078h,078h,078h,068h,068h,068h,068h,028h,068h,068h,028h,068h,028h,028h,028h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,028h	; b820  (xxxxxxxhhhh(hh(h(((hhhhhhhhhhh(
	defb 030h,030h,078h,068h,068h,068h,068h,068h,068h,038h,028h,068h,068h,068h,068h,068h,068h,068h,028h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,028h	; b840  00xhhhhhh8(hhhhhhh(hhhhhhhhhhhh(
	defb 030h,030h,030h,068h,068h,028h,028h,028h,028h,028h,028h,028h,028h,068h,068h,028h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h	; b860  000hh((((((((hh(hhhhhhhhhhhhhhhh
	defb 030h,030h,030h,028h,028h,028h,028h,028h,038h,038h,038h,038h,038h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h	; b880  000(((((88888hhhhhhhhhhhhhhhhhhh
	defb 078h,078h,078h,028h,028h,028h,028h,028h,038h,038h,030h,030h,030h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h	; b8a0  xxx(((((88000hhhhhhhhhhhhhhhhhhh
	defb 078h,078h,078h,028h,028h,028h,028h,038h,038h,038h,030h,030h,030h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h	; b8c0  xxx((((888000hhhhhhhhhhhhhhhhhhh
	defb 078h,078h,078h,038h,028h,028h,028h,038h,038h,038h,030h,030h,030h,068h,068h,028h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h	; b8e0  xxx8(((888000hh(hhhhhhhhhhhhhhhh
	defb 078h,030h,030h,030h,030h,008h,008h,008h,038h,038h,030h,030h,030h,028h,028h,028h,030h,030h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h	; b900  x0000...88000(((00hhhhhhhhhhhhhh
	defb 030h,030h,030h,030h,030h,008h,008h,008h,030h,030h,030h,030h,030h,028h,028h,028h,030h,030h,030h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h	; b920  00000...00000(((000hhhhhhhhhhhhh
	defb 028h,030h,030h,030h,030h,008h,008h,008h,008h,030h,006h,058h,058h,008h,008h,008h,030h,030h,030h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h	; b940  (0000....0.XX...000hhhhhhhhhhhhh
	defb 028h,028h,008h,008h,008h,008h,008h,008h,018h,058h,058h,058h,048h,008h,048h,008h,028h,028h,028h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h	; b960  ((.......XXXH.H.(((hhhhhhhhhhhhh
	defb 028h,028h,028h,008h,008h,008h,008h,058h,058h,058h,048h,048h,048h,008h,048h,008h,028h,028h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h	; b980  (((....XXXHHH.H.((hhhhhhhhhhhhhh
	defb 028h,028h,028h,028h,008h,008h,018h,058h,018h,008h,048h,048h,048h,008h,008h,008h,028h,028h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h	; b9a0  ((((...X..HHH...((hhhhhhhhhhhhhh
	defb 028h,028h,028h,028h,008h,018h,018h,048h,048h,048h,008h,048h,048h,008h,008h,008h,028h,028h,028h,028h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h	; b9c0  ((((...HHH.HH...((((hhhhhhhhhhhh
	defb 028h,028h,028h,028h,018h,018h,008h,048h,048h,048h,008h,008h,008h,008h,030h,030h,028h,028h,028h,028h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h,068h	; b9e0  ((((...HHH....00((((hhhhhhhhhhhh
	defb 028h,028h,028h,028h,018h,008h,008h,008h,008h,048h,008h,008h,048h,008h,030h,030h,030h,030h,030h,028h,028h,028h,028h,068h,068h,068h,068h,068h,068h,068h,068h,068h	; ba00  ((((.....H..H.00000((((hhhhhhhhh
	defb 028h,028h,028h,028h,028h,008h,008h,008h,008h,048h,048h,048h,008h,030h,030h,030h,030h,030h,030h,028h,028h,028h,028h,028h,038h,038h,043h,043h,043h,043h,043h,043h	; ba20  (((((....HHH.000000(((((88CCCCCC
	defb 028h,028h,028h,028h,028h,008h,048h,048h,048h,048h,048h,048h,028h,030h,030h,028h,069h,069h,069h,069h,069h,069h,069h,069h,069h,069h,069h,069h,069h,069h,069h,069h	; ba40  (((((.HHHHHH(00(iiiiiiiiiiiiiiii
	defb 028h,028h,028h,028h,008h,048h,048h,048h,048h,008h,048h,008h,028h,030h,030h,030h,039h,039h,039h,039h,039h,039h,039h,039h,039h,039h,039h,039h,039h,039h,039h,039h	; ba60  ((((.HHHH.H.(0009999999999999999
	defb 028h,028h,028h,010h,010h,048h,048h,048h,048h,010h,010h,010h,010h,010h,010h,028h,069h,069h,069h,069h,069h,069h,069h,069h,069h,069h,069h,069h,069h,069h,069h,069h	; ba80  (((..HHHH......(iiiiiiiiiiiiiiii
	defb 028h,028h,028h,010h,010h,010h,010h,050h,050h,010h,010h,010h,010h,010h,010h,028h,039h,039h,039h,039h,039h,039h,039h,039h,039h,039h,039h,039h,039h,039h,039h,039h	; baa0  (((....PP......(9999999999999999
	defb 028h,028h,028h,010h,010h,050h,050h,050h,050h,050h,030h,070h,030h,050h,010h,028h,069h,069h,039h,069h,069h,039h,069h,069h,069h,069h,039h,069h,069h,069h,069h,069h	; bac0  (((..PPPPP0p0P.(ii9ii9iiii9iiiii
	defb 028h,028h,050h,050h,050h,050h,050h,050h,050h,070h,070h,070h,030h,070h,050h,028h,039h,039h,039h,039h,039h,039h,039h,039h,039h,039h,039h,039h,039h,039h,039h,039h	; bae0  ((PPPPPPPppp0pP(9999999999999999
