; ==========================================================================
; JABATO - MSX (Dinamic) - lleva a la pagina 1 el segundo trozo (segunda parte)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0b712


; ----------------------------------------------------------------------
; DATOS sobra_antes: Un byte que no se copia
;   0xb712..0xb713  (1 bytes)
DATA_sobra_antes:
	defb 09ah	; b712

; ======================================================================
; CODIGO 0xb713..0xb731  (30 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El final del fichero: BLOAD lo arranca, y lleva a su sitio lo que se acaba de cargar.
; ----------------------------------------------------------------------
sube_datos_1b:		; El segundo trozo, a 0x4000
	di			;b713
	ld a,(0f978h)		;b714   ; las subranuras con toda la RAM (0xF978)
	ld (0ffffh),a		;b717
	ld a,(0f977h)		;b71a   ; y las ranuras (0xF977)
	out (0a8h),a		;b71d
	ld hl,08800h		;b71f   ; donde ha cargado
	ld de,04000h		;b722   ; donde va
	ld bc,02f12h		;b725   ; cuanto
	ldir		;b728   ; copia 12050 bytes
	ld a,(0f975h)		;b72a   ; las ranuras del BASIC
	out (0a8h),a		;b72d
	ei			;b72f
	ret			;b730

; ----------------------------------------------------------------------
; DATOS sobran: Dos bytes de mas
;   0xb731..0xb733  (2 bytes)
DATA_sobran:
	defb 08bh,09ah	; b731
