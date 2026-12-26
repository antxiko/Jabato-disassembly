; ==========================================================================
; JABATO - MSX (Dinamic) - lleva a la pagina 1 el segundo trozo (primera parte)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0b309


; ----------------------------------------------------------------------
; DATOS sobra_antes: Un byte que no se copia
;   0xb309..0xb30a  (1 bytes)
DATA_sobra_antes:
	defb 0cdh	; b309

; ======================================================================
; CODIGO 0xb30a..0xb328  (30 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El final del fichero: BLOAD lo arranca, y lleva a su sitio lo que se acaba de cargar.
; ----------------------------------------------------------------------
sube_datos_1a:		; El segundo trozo, a 0x4000
	di			;b30a
	ld a,(0f978h)		;b30b   ; las subranuras con toda la RAM (0xF978)
	ld (0ffffh),a		;b30e
	ld a,(0f977h)		;b311   ; y las ranuras (0xF977)
	out (0a8h),a		;b314
	ld hl,08800h		;b316   ; donde ha cargado
	ld de,04000h		;b319   ; donde va
	ld bc,02b09h		;b31c   ; cuanto
	ldir		;b31f   ; copia 11017 bytes
	ld a,(0f975h)		;b321   ; las ranuras del BASIC
	out (0a8h),a		;b324
	ei			;b326
	ret			;b327

; ----------------------------------------------------------------------
; DATOS sobran: Dos bytes de mas
;   0xb328..0xb32a  (2 bytes)
DATA_sobran:
	defb 0f7h,0b5h	; b328
