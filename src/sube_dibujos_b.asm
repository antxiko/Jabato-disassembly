; ==========================================================================
; JABATO - MSX (Dinamic) - lleva los dibujos a su sitio y sigue (segunda parte)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0b982


; ----------------------------------------------------------------------
; DATOS sobra_antes: Un byte que no se copia
;   0xb982..0xb983  (1 bytes)
DATA_sobra_antes:
	defb 09eh	; b982

; ======================================================================
; CODIGO 0xb983..0xb9a3  (32 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El final del fichero: BLOAD lo arranca, y lleva a su sitio lo que se acaba de cargar.
; ----------------------------------------------------------------------
sube_dibujos_b:		; Los dibujos, hasta 0xAFFF, y a por el interprete
	di			;b983
	ld a,(0f978h)		;b984   ; las subranuras con toda la RAM (0xF978)
	ld (0ffffh),a		;b987
	ld a,(0f977h)		;b98a   ; y las ranuras (0xF977)
	out (0a8h),a		;b98d
	ld hl,08800h		;b98f   ; donde ha cargado
	ld de,07e7eh		;b992   ; donde va
	ld bc,03182h		;b995   ; cuanto
	ldir		;b998   ; copia 12674 bytes
	ld a,(0f975h)		;b99a   ; las ranuras del BASIC
	out (0a8h),a		;b99d
	ei			;b99f
	jp 0dac6h		;b9a0   ; a sube_interprete

; ----------------------------------------------------------------------
; DATOS sobran: Dos bytes de mas
;   0xb9a3..0xb9a5  (2 bytes)
DATA_sobran:
	defb 08dh,08dh	; b9a3
