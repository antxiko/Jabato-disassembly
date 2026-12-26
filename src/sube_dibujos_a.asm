; ==========================================================================
; JABATO - MSX (Dinamic) - lleva los dibujos a su sitio y sigue (primera parte)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0b956


; ----------------------------------------------------------------------
; DATOS sobra_antes: Un byte que no se copia
;   0xb956..0xb957  (1 bytes)
DATA_sobra_antes:
	defb 006h	; b956

; ======================================================================
; CODIGO 0xb957..0xb977  (32 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El final del fichero: BLOAD lo arranca, y lleva a su sitio lo que se acaba de cargar.
; ----------------------------------------------------------------------
sube_dibujos_a:		; Los dibujos, hasta 0xAFFF, y a por el interprete
	di			;b957
	ld a,(0f978h)		;b958   ; las subranuras con toda la RAM (0xF978)
	ld (0ffffh),a		;b95b
	ld a,(0f977h)		;b95e   ; y las ranuras (0xF977)
	out (0a8h),a		;b961
	ld hl,08800h		;b963   ; donde ha cargado
	ld de,07eaah		;b966   ; donde va
	ld bc,03156h		;b969   ; cuanto
	ldir		;b96c   ; copia 12630 bytes
	ld a,(0f975h)		;b96e   ; las ranuras del BASIC
	out (0a8h),a		;b971
	ei			;b973
	jp 0dac6h		;b974   ; a sube_interprete

; ----------------------------------------------------------------------
; DATOS sobran: Dos bytes de mas
;   0xb977..0xb979  (2 bytes)
DATA_sobran:
	defb 0b9h,0ddh	; b977
