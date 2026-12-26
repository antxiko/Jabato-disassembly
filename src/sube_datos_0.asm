; ==========================================================================
; JABATO - MSX (Dinamic) - lleva a la pagina 0 el primer trozo de la base de datos
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0c700


; ----------------------------------------------------------------------
; DATOS sobra_antes: Un byte que no se copia
;   0xc700..0xc701  (1 bytes)
DATA_sobra_antes:
	defb 0d4h	; c700

; ======================================================================
; CODIGO 0xc701..0xc71f  (30 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El final del fichero: BLOAD lo arranca, y lleva a su sitio lo que se acaba de cargar.
; ----------------------------------------------------------------------
sube_datos_0:		; El primer trozo de la base de datos, a 0x0100
	di			;c701
	ld a,(0f978h)		;c702   ; las subranuras con toda la RAM (0xF978)
	ld (0ffffh),a		;c705
	ld a,(0f977h)		;c708   ; y las ranuras (0xF977)
	out (0a8h),a		;c70b
	ld hl,08800h		;c70d   ; donde ha cargado
	ld de,00100h		;c710   ; donde va
	ld bc,03f00h		;c713   ; cuanto
	ldir		;c716   ; copia 16128 bytes
	ld a,(0f975h)		;c718   ; las ranuras del BASIC
	out (0a8h),a		;c71b
	ei			;c71d
	ret			;c71e

; ----------------------------------------------------------------------
; DATOS sobran: Dos bytes de mas
;   0xc71f..0xc721  (2 bytes)
DATA_sobran:
	defb 011h,0ceh	; c71f
