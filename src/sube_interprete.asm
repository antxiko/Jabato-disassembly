; ==========================================================================
; JABATO - MSX (Dinamic) - lleva el interprete a su sitio y lo arranca
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0dac5


; ----------------------------------------------------------------------
; DATOS sobra_antes: Un byte que no se copia
;   0xdac5..0xdac6  (1 bytes)
DATA_sobra_antes:
	defb 0d3h	; dac5

; ======================================================================
; CODIGO 0xdac6..0xdae2  (28 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Lo ultimo que se ejecuta de la cinta. El interprete se carga en 0xBA00 y se usa en 0xB000, justo detras de los dibujos.
; ----------------------------------------------------------------------
sube_interprete:		; Lleva el interprete a su sitio y lo arranca
	di			;dac6
	ld hl,0ba00h		;dac7   ; donde ha cargado
	ld de,0b000h		;daca   ; donde va
	ld bc,020c5h		;dacd   ; 0x20C5 bytes
	ldir		;dad0   ; copia 8389 bytes
	ld a,(0f975h)		;dad2   ; las ranuras del BASIC
	ld (0b008h),a		;dad5
	ld a,(0f977h)		;dad8   ; y las de toda la RAM
	ld (0b009h),a		;dadb
	ei			;dade
	jp 0b000h		;dadf   ; al interprete

; ----------------------------------------------------------------------
; DATOS sobran: Dos bytes de mas
;   0xdae2..0xdae4  (2 bytes)
DATA_sobran:
	defb 031h,00eh	; dae2
