; ==========================================================================
; JABATO - MSX (Dinamic) - el interprete DAAD, igual en las dos partes
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0b000


; ----------------------------------------------------------------------
; Etiquetas que no caen en ninguna posicion emitida del listado
; (destinos fuera del binario o dentro de una instruccion).
; ----------------------------------------------------------------------
mueve_objeto:	equ 0x0b5dc

; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
lb98fh:	equ 0x0b98f

; ======================================================================
; CODIGO 0xb000..0xb003  (3 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL INTERPRETE DAAD =====
; No sabe nada de Jabato: es el mismo, byte a byte, en las dos partes. Lee la base de datos que hay en 0x0100 (src/aventura_a.asm y aventura_b.asm) y
; los dibujos, cuya cabecera esta en 0xAFEF. IX apunta siempre a las marcas (0xD0C5): (ix+n) es la marca n, y por debajo de cero van sus variables.
; ----------------------------------------------------------------------
empieza:
	jp arranca		;b000

; ----------------------------------------------------------------------
; DATOS cuanto_ocupa: Lo que mide el interprete: 0x20C5
;   0xb003..0xb005  (2 bytes)
DATA_cuanto_ocupa:
	defw 020c5h	; b003

; ======================================================================
; CODIGO 0xb005..0xb006  (1 bytes)
; ======================================================================


rutina_externa:		; La orden EXTERN llama aqui; en este juego es un ret
	ret			;b005

; ----------------------------------------------------------------------
; DATOS sin_uso: Dos ceros
;   0xb006..0xb008  (2 bytes)
DATA_sin_uso:
	defb 000h,000h	; b006

; ----------------------------------------------------------------------
; DATOS ranuras_guardadas: Las ranuras con la BIOS y con toda la RAM. Las pone
;   sube_interprete
;   0xb008..0xb00a  (2 bytes)
DATA_ranuras_guardadas:
	defb 0f0h,0ffh	; b008

; ----------------------------------------------------------------------
; DATOS colores_basic: El borde y la tinta con que se deja el BASIC
;   0xb00a..0xb00c  (2 bytes)
DATA_colores_basic:
	defb 001h,00fh	; b00a

; ======================================================================
; CODIGO 0xb00c..0xb092  (134 bytes)
; ======================================================================


error_5:		; Los errores del juego: salen como "Game Error" y un numero
	ld d,005h		;b00c
error_seguido:
	jr error_d		;b00e   ; quita lo que haya en la pila y se vuelve con el error D
error_3:
	ld d,003h		;b010
error_d:		; Quita lo que haya en la pila y se vuelve con el error D
	set 0,(ix-001h)		;b012   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	pop hl			;b016
	dec hl			;b017
	dec hl			;b018
	dec hl			;b019
	dec hl			;b01a
	ld (0d004h),hl		;b01b   ; guarda donde estaba el error
	ld a,d			;b01e
sale_con_error:
	ld (0cfcah),a		;b01f   ; con que error
	ld ix,0d0c5h		;b022   ; donde empiezan los datos de la partida
	res 6,(ix-001h)		;b026   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	ld a,(0cfceh)		;b02a   ; las letras pendientes
	or a			;b02d
	jr nz,sale_con_error_1		;b02e
	ld a,008h		;b030   ; a la ventana 8
	call pon_ventana		;b032   ; la ventana A
	call borra_la_ventana		;b035   ; borra la ventana entera
sale_con_error_1:
	call di_el_error		;b038   ; escribe "BREAK", "I/O Error" o "Game Error"
	call suelta_la_palabra		;b03b   ; suelta lo que quede por escribir
	call lee_tecla		;b03e   ; espera una tecla
otra_partida:		; Vuelve al principio
	res 2,(ix-001h)		;b041   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	call olvida_la_palabra		;b045   ; vacia la palabra pendiente
	ld hl,0cf31h		;b048   ; la linea que escribe el jugador
	ld (hl),00dh		;b04b   ; la linea, vacia
	ld (0cfaah),hl		;b04d   ; guarda donde esta el cursor en la linea
	ld (ix-007h),078h		;b050   ; 120 letras por linea
	ld hl,(0cfcdh)		;b054   ; a donde volver si hay un error; 0, al principio
	ld a,h			;b057
	or a			;b058   ; 0: no hay a donde volver, a empezar
	jp z,al_principio		;b059
	jp (hl)			;b05c
di_el_error:		; Escribe "BREAK", "I/O Error" o "Game Error"
	call salto_de_linea		;b05d   ; escribe un salto de linea
	ld a,(0cfcah)		;b060   ; el error
	ld hl,0b0a3h		;b063
	bit 0,(ix-001h)		;b066   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	jr nz,di_el_error_1		;b06a
	ld hl,0b092h		;b06c
	cp 065h		;b06f   ; 101: se corto la cinta
	jr z,di_el_error_2		;b071
	ld hl,0b098h		;b073
	cp 066h		;b076   ; 102: la cinta va mal
	jr z,di_el_error_2		;b078
	ld hl,0b09ch		;b07a
di_el_error_1:
	ld e,a			;b07d
	push de			;b07e
	call escribe_texto		;b07f   ; el texto de HL
	pop de			;b082
	call escribe_byte		;b083   ; el numero E
	bit 0,(ix-001h)		;b086   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	res 0,(ix-001h)		;b08a   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	ret			;b08e
di_el_error_2:
	jp escribe_texto		;b08f   ; el texto de HL

; ----------------------------------------------------------------------
; DATOS textos_de_error: "BREAK", "I/O Error " y "Game Error ", con los bits
;   al reves
;   0xb092..0xb0af  (29 bytes)
DATA_textos_de_error:
	defb 0bdh,0adh,0bah,0beh,0b4h,0f5h	; b092
	defb 0b6h,0d0h,0b0h,0dfh,0bah	; b098
	defb 08dh,08dh,090h,08dh,0dfh,0f5h,0b8h	; b09d
	defb 09eh,092h,09ah,0dfh,0bah,08dh,08dh,090h,08dh,0dfh,0f5h	; b0a4  ...........

; ======================================================================
; CODIGO 0xb0af..0xb9cd  (2334 bytes)
; ======================================================================


al_principio:		; Pantalla, ventanas y marcas, como al arrancar
	ld sp,(0cfcbh)		;b0af   ; la pila al arrancar
	call con_la_bios		;b0b3   ; la pila del principio
	ld a,002h		;b0b6   ; SCREEN 2
	call 0005fh		;b0b8   ; BIOS CHGMOD - Switches to given screen mode
	ld a,(0b00ah)		;b0bb   ; el fondo y la tinta
	ld (0f3ebh),a		;b0be   ; los tres colores: borde, fondo y tinta
	ld (0f3eah),a		;b0c1
	ld a,(0b00bh)		;b0c4   ; la tinta
	ld (0f3e9h),a		;b0c7
	call 00062h		;b0ca   ; BIOS CHGCLR - Changes the screen colors | CHGCLR
	xor a			;b0cd
	call 000c3h		;b0ce   ; BIOS CLS - Clears the screen | CLS
	call con_toda_la_ram		;b0d1   ; pone toda la RAM
	ld de,0d019h		;b0d4
	ld a,008h		;b0d7
al_principio_1:
	ld hl,0d009h		;b0d9   ; las fichas de las ventanas
	ld bc,00010h		;b0dc   ; las nueve primeras ventanas, como la novena
	ldir		;b0df   ; copia 16 bytes
	dec a			;b0e1
	jr nz,al_principio_1		;b0e2
	ld (0d0abh),a		;b0e4   ; guarda la ventana puesta
	ld de,0d0ach		;b0e7   ; la ficha de la ventana puesta
	ld hl,0d009h		;b0ea   ; las fichas de las ventanas
	ld bc,00010h		;b0ed
	ldir		;b0f0   ; copia 16 bytes
	ld a,(0d0b0h)		;b0f2   ; los colores de la ventana
	ld e,a			;b0f5
	ld d,000h		;b0f6
	ld (0cfb2h),de		;b0f8   ; guarda el color y su mascara
marcas_a_cero:
	call limpia_ventana		;b0fc   ; borra la ventana y lleva el cursor arriba
	ld hl,0d0c5h		;b0ff   ; las marcas
	push hl			;b102
	pop ix		;b103
	xor a			;b105
	ld b,0f8h		;b106   ; 248 marcas a cero
marcas_a_cero_1:
	ld (hl),a			;b108
	inc hl			;b109
	djnz marcas_a_cero_1		;b10a
	ld hl,0ffffh		;b10c   ; el pronombre, sin nombre
	ld (0d0f3h),hl		;b10f   ; y su adjetivo
	ld (ix+025h),004h		;b112   ; cuatro objetos como mucho
	ld (ix+034h),00ah		;b116   ; diez de fuerza
	set 7,(ix+01dh)		;b11a   ; los dibujos, puestos
	ld hl,(00118h)		;b11e   ; donde empieza cada objeto
coloca_objetos:		; Cada objeto, donde dice la base de datos
	ld de,0d1c5h		;b121   ; donde esta cada objeto
coloca_objetos_1:
	ld a,(hl)			;b124
	ldi		;b125
	cp 0feh		;b127   ; 254: encima
	jr c,coloca_objetos_1		;b129   ; 255: se acabo la lista
	jr nz,describe		;b12b   ; la orden DESC
	inc (ix+001h)		;b12d   ; uno mas
	jr coloca_objetos_1		;b130
describe:		; La orden DESC: la localidad donde se esta, y despues el proceso 1
	xor a			;b132
	call pon_ventana		;b133   ; la ventana 0
	cp (ix+002h)		;b136   ; una cuenta atras
	jr z,describe_1		;b139
	dec (ix+002h)		;b13b   ; la marca 2, cuenta atras
describe_1:
	cp (ix+000h)		;b13e   ; hay luz?
	jr z,con_luz		;b141   ; el dibujo y la descripcion
	cp (ix+003h)		;b143   ; la marca 3, cuenta atras a oscuras
	jr z,describe_2		;b146
	dec (ix+003h)		;b148   ; la marca 3, cuenta atras a oscuras
describe_2:
	ld a,(0d1c5h)		;b14b   ; el objeto 0 es la luz: aqui, encima o puesto
	cp (ix+026h)		;b14e   ; la 38: la localidad
	jr z,con_luz		;b151   ; el dibujo y la descripcion
	cp 0fdh		;b153
	jr nc,con_luz		;b155   ; el dibujo y la descripcion
	ld e,(ix+026h)		;b157   ; la 38: la localidad
	call ventana_del_dibujo		;b15a   ; prepara la ventana del dibujo E
	ld a,001h		;b15d
	call pon_ventana		;b15f   ; la ventana A
	call limpia_si_toca		;b162   ; borra la ventana, si la marca 29 lo pide
a_oscuras:		; Dice el mensaje del sistema 0
	ld l,000h		;b165
	call mensaje_del_sistema		;b167   ; el mensaje del sistema L
	xor a			;b16a
	cp (ix+004h)		;b16b   ; solo si no hay luz
	jr z,procesos_1_y_2		;b16e
	dec (ix+004h)		;b170   ; la marca 4, cuenta atras a oscuras sin luz
	jr procesos_1_y_2		;b173
con_luz:		; El dibujo y la descripcion
	ld e,(ix+026h)		;b175   ; la 38: la localidad
	call dibujo_de_localidad		;b178   ; el dibujo de la localidad E, si lo tiene
	ld hl,(0010eh)		;b17b   ; las localidades
	ld bc,(0d0ebh)		;b17e   ; la localidad
	ld b,000h		;b182   ; la localidad, por dos
	add hl,bc			;b184
	add hl,bc			;b185
	ld e,(hl)			;b186
	inc hl			;b187
	ld d,(hl)			;b188
	ex de,hl			;b189
	push hl			;b18a
	ld a,001h		;b18b   ; la ventana 1
	call pon_ventana		;b18d   ; la ventana A
	call limpia_si_toca		;b190   ; borra la ventana, si la marca 29 lo pide
	pop hl			;b193
	call escribe_texto		;b194   ; el texto de HL
procesos_1_y_2:
	ld a,001h		;b197
	call ejecuta_proceso		;b199   ; ejecuta el proceso A desde el principio
turno:		; El proceso 2, las cuentas atras y a pedir una orden
	ld a,002h		;b19c
	call ejecuta_proceso		;b19e   ; ejecuta el proceso A desde el principio
	xor a			;b1a1   ; las cuentas atras: marcas 5 a 10
	cp (ix+005h)		;b1a2   ; la marca 5, cuenta atras
	jr z,turno_1		;b1a5
	dec (ix+005h)		;b1a7   ; la marca 5, cuenta atras
turno_1:
	cp (ix+006h)		;b1aa   ; la marca 6, cuenta atras
	jr z,turno_2		;b1ad
	dec (ix+006h)		;b1af   ; la marca 6, cuenta atras
turno_2:
	cp (ix+007h)		;b1b2   ; la marca 7, cuenta atras
	jr z,turno_3		;b1b5
	dec (ix+007h)		;b1b7   ; la marca 7, cuenta atras
turno_3:
	cp (ix+008h)		;b1ba   ; la marca 8, cuenta atras
	jr z,turno_4		;b1bd
	dec (ix+008h)		;b1bf   ; la marca 8, cuenta atras
turno_4:
	cp (ix+000h)		;b1c2   ; la marca 0: a oscuras
	jr z,pide_orden		;b1c5   ; pide la orden al jugador, o sigue con la que quedaba
	cp (ix+009h)		;b1c7   ; a oscuras
	jr z,turno_5		;b1ca
	dec (ix+009h)		;b1cc   ; la marca 9, cuenta atras a oscuras
turno_5:
	cp (ix+00ah)		;b1cf   ; y sin luz
	jr z,pide_orden		;b1d2   ; pide la orden al jugador, o sigue con la que quedaba
	ld a,(0d1c5h)		;b1d4   ; donde esta cada objeto
	cp (ix+026h)		;b1d7   ; la 38: la localidad
	jr z,pide_orden		;b1da   ; pide la orden al jugador, o sigue con la que quedaba
	cp 0fdh		;b1dc
	jr nc,pide_orden		;b1de   ; pide la orden al jugador, o sigue con la que quedaba
	dec (ix+00ah)		;b1e0   ; la marca 10, cuenta atras a oscuras sin luz
pide_orden:		; Pide la orden al jugador, o sigue con la que quedaba
	call lee_orden		;b1e3   ; saca de la frase el verbo, los nombres, los adjetivos y lo demas
	jr nc,pide_orden_2		;b1e6
	ld l,023h		;b1e8
	bit 7,(ix+031h)		;b1ea   ; se acabo el tiempo?
	jr nz,pide_orden_1		;b1ee   ; "el tiempo pasa..."
	ld l,006h		;b1f0   ; no se ha entendido
pide_orden_1:
	call mensaje_del_sistema		;b1f2   ; el mensaje del sistema L
	jr turno		;b1f5
pide_orden_2:
	ld hl,(0d0e4h)		;b1f7   ; un turno mas
	inc hl			;b1fa
	ld (0d0e4h),hl		;b1fb   ; guarda los turnos
	xor a			;b1fe
	res 4,(ix-001h)		;b1ff   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	call ejecuta_proceso		;b203   ; ejecuta el proceso A desde el principio
	bit 4,(ix-001h)		;b206   ; alguien ha hecho caso?
	jp nz,turno		;b20a
mira_conexiones:		; Si nadie ha hecho caso a la orden, prueba con las conexiones de la localidad
	ld a,(0d0ebh)		;b20d   ; la localidad
	call busca_conexion		;b210   ; C, la hay
	jr nc,no_puedes		;b213   ; "No puedes ir" o "No puedes hacer eso", mensajes 7 y 8
	ld (0d0ebh),a		;b215   ; guarda la localidad
	jp describe		;b218   ; la orden DESC
no_puedes:		; "No puedes ir" o "No puedes hacer eso", mensajes 7 y 8
	ld l,007h		;b21b
	ld a,(0d0e6h)		;b21d   ; de la 14 en adelante no son direcciones
	cp 00eh		;b220
	jr c,no_puedes_1		;b222
	inc l			;b224
no_puedes_1:
	call mensaje_del_sistema		;b225   ; el mensaje del sistema L
	res 2,(ix-001h)		;b228   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	jp turno		;b22c   ; el proceso 2, las cuentas atras y a pedir una orden
ejecuta_proceso:		; Ejecuta el proceso A desde el principio
	ld (0d000h),sp		;b22f   ; guarda la pila: DESC la recupera de golpe
	ld (0d003h),a		;b233   ; cual
	call sitio_del_proceso		;b236   ; donde empieza
	xor a			;b239
	push af			;b23a   ; un cero en la pila: aqui se acaba
	ld (0d006h),a		;b23b   ; sin DOALL
	ld (0d002h),a		;b23e   ; el primero
fila_siguiente:		; La fila siguiente del proceso: verbo, nombre y donde estan sus ordenes
	xor a			;b241
	cp (hl)			;b242   ; un cero: se acabo el proceso
	jr nz,mira_verbo		;b243
se_acaba_el_proceso:		; Vuelve al que lo llamo, o a DOALL
	pop de			;b245   ; el proceso que llamo
	ld a,d			;b246
	or a			;b247
	jr z,fin_de_procesos		;b248   ; cero: no lo llamo nadie
	pop hl			;b24a   ; la fila y la orden donde estaba
	pop bc			;b24b
	jp doall_siguiente		;b24c   ; el objeto siguiente de los que hay en ese sitio
fin_de_procesos:
	ld hl,0d002h		;b24f   ; cuantos procesos hay abiertos
	cp (hl)			;b252
	ret z			;b253
	ld a,e			;b254
	ld (0d003h),a		;b255   ; guarda el proceso de ahora
	dec (hl)			;b258   ; uno menos abierto
	pop bc			;b259
	pop hl			;b25a   ; y a la fila siguiente
	jr orden_siguiente		;b25b   ; ejecuta la orden de
mira_verbo:
	ld a,(hl)			;b25d   ; el verbo de la fila
	inc hl			;b25e
	cp 0ffh		;b25f   ; 255: vale cualquiera
	jr z,mira_verbo_1		;b261   ; cualquiera
	cp (ix+021h)		;b263   ; la marca 33: el verbo
	jr nz,mira_nombre_1		;b266   ; es el que se ha escrito?
mira_verbo_1:
	ld a,(hl)			;b268   ; el nombre
	cp 0ffh		;b269   ; cualquiera
	jr z,fila_que_si		;b26b
mira_nombre:
	cp (ix+022h)		;b26d   ; es el que se ha escrito?
	jr z,fila_que_si		;b270
mira_nombre_1:
	inc hl			;b272   ; los tres bytes que quedan
fila_que_no_es:
	inc hl			;b273
	inc hl			;b274
	jp fila_siguiente		;b275   ; la fila siguiente del proceso
fila_que_si:
	inc hl			;b278
	ld c,(hl)			;b279   ; donde estan sus ordenes
	inc hl			;b27a
	ld b,(hl)			;b27b   ; BC, sus ordenes
	inc hl			;b27c
orden_siguiente:		; Ejecuta la orden de (BC): busca su rutina en la tabla 0xB9DC
	ld a,(bc)			;b27d
	cp 0ffh		;b27e   ; 255: se acabaron las ordenes
	jr z,fila_siguiente		;b280
	ld (0d0c0h),a		;b282   ; la apunta
	push hl			;b285   ; donde va la fila
	and 07fh		;b286
	cp 06dh		;b288   ; no hay mas de 109
	jp nc,error_5		;b28a
	ld d,000h		;b28d
	ld e,a			;b28f
	inc bc			;b290
	ld a,(bc)			;b291   ; el parametro
	ld hl,0b9dch		;b292
	add hl,de			;b295   ; dos bytes por orden
	add hl,de			;b296
	ld e,(hl)			;b297
	inc hl			;b298   ; la rutina
	ld d,(hl)			;b299
	push de			;b29a   ; y se mete en la pila para saltar con el ret
	ld d,000h		;b29b
	ld e,a			;b29d
	bit 7,(ix-005h)		;b29e   ; lleva el bit 7? el parametro es una marca
	jr z,orden_siguiente_1		;b2a2
	ld hl,0d0c5h		;b2a4   ; la marca que dice el parametro
	add hl,de			;b2a7
	ld a,(hl)			;b2a8
	ld e,a			;b2a9
orden_siguiente_1:
	ld hl,0d1c5h		;b2aa   ; donde esta el objeto A
	add hl,de			;b2ad
	push hl			;b2ae
	ld hl,0d0c5h		;b2af   ; y la marca A
	add hl,de			;b2b2
	pop de			;b2b3
	ret			;b2b4   ; salta a la rutina

; ----------------------------------------------------------------------
; ===== LAS ORDENES =====
; A, el primer parametro (ya leido de la marca si la orden lleva el bit 7); HL, la marca A; DE, donde esta el objeto A. Las que preguntan siguen
; en 0xB31C si es que si y en 0xB2C8 si es que no; las que hacen algo acaban en 0xB558, o en 0xB559 si no llevan parametro.
; ----------------------------------------------------------------------
o_at:		; Cierta si se esta en la localidad A
	cp (ix+026h)		;b2b5   ; la 38: la localidad
	jr z,cierta_salta_uno		;b2b8
	jr condicion_falsa		;b2ba   ; no se cumple
o_notat:		; Cierta si no
	cp (ix+026h)		;b2bc   ; la 38: la localidad
	jr nz,cierta_salta_uno		;b2bf
	jr condicion_falsa		;b2c1   ; no se cumple
o_atgt:		; Cierta si la localidad es mayor
	cp (ix+026h)		;b2c3   ; la 38: la localidad
	jr c,cierta_salta_uno		;b2c6
condicion_falsa:		; No se cumple: a la fila siguiente
	pop hl			;b2c8
	jp fila_siguiente		;b2c9   ; la fila siguiente del proceso
o_atlt:		; Cierta si es menor
	cp (ix+026h)		;b2cc   ; la 38: la localidad
	jr c,condicion_falsa		;b2cf
	jr z,condicion_falsa		;b2d1
	jr cierta_salta_uno		;b2d3
o_present:		; Cierta si el objeto esta aqui o encima
	ld a,(de)			;b2d5   ; donde esta
	cp (ix+026h)		;b2d6   ; la 38: la localidad
	jr z,cierta_salta_uno		;b2d9
	cp 0fdh		;b2db   ; encima o puesto
	jr nc,cierta_salta_uno		;b2dd
	jr condicion_falsa		;b2df
o_absent:		; Cierta si no
	ld a,(de)			;b2e1   ; donde esta
	cp (ix+026h)		;b2e2   ; la 38: la localidad
	jr z,condicion_falsa		;b2e5
	cp 0fdh		;b2e7   ; encima o puesto
	jr nc,condicion_falsa		;b2e9
	jr cierta_salta_uno		;b2eb
o_worn:		; Cierta si va puesto
	ld a,(de)			;b2ed
	cp 0fdh		;b2ee
	jr z,cierta_salta_uno		;b2f0
	jr condicion_falsa		;b2f2
o_notworn:		; Cierta si no
	ld a,(de)			;b2f4
	cp 0fdh		;b2f5
	jr nz,cierta_salta_uno		;b2f7
	jr condicion_falsa		;b2f9
o_carried:		; Cierta si se lleva encima
	ld a,(de)			;b2fb
	cp 0feh		;b2fc   ; 254: encima
	jr nz,condicion_falsa		;b2fe
	jr cierta_salta_uno		;b300
o_notcarr:		; Cierta si no
	ld a,(de)			;b302
	cp 0feh		;b303   ; 254: encima
	jr z,condicion_falsa		;b305
	jr cierta_salta_uno		;b307
o_chance:		; Cierta A veces de cada cien
	call al_azar		;b309   ; menor que el numero al azar?
	cp h			;b30c
	jr nc,cierta_salta_uno		;b30d   ; no ha tocado
	jr condicion_falsa		;b30f
o_zero:		; Cierta si la marca vale 0
	ld a,(hl)			;b311
	or a			;b312
	jr nz,condicion_falsa		;b313
	jr cierta_salta_uno		;b315
o_notzero:		; Cierta si no
	ld a,(hl)			;b317
	or a			;b318
	jr z,condicion_falsa		;b319
cierta_salta_uno:
	inc bc			;b31b
condicion_cierta:		; Se cumple: la orden siguiente
	pop hl			;b31c
	jp orden_siguiente		;b31d   ; ejecuta la orden de
o_eq:		; Cierta si la marca vale eso
	inc bc			;b320
	ld a,(bc)			;b321
o_eq_1:
	cp (hl)			;b322
	jr nz,condicion_falsa		;b323
	jr cierta_salta_uno		;b325
o_same:		; Cierta si las dos marcas son iguales
	call segunda_marca		;b327   ; la marca del segundo parametro
	jr o_eq_1		;b32a
o_noteq:		; Cierta si no lo vale
	inc bc			;b32c
	ld a,(bc)			;b32d
o_noteq_1:
	cp (hl)			;b32e
	jr z,condicion_falsa		;b32f   ; no se cumple
	jr cierta_salta_uno		;b331
o_notsame:		; Cierta si son distintas
	call segunda_marca		;b333   ; la marca del segundo parametro
	jr o_noteq_1		;b336
o_gt:		; Cierta si vale mas
	inc bc			;b338
	ld a,(bc)			;b339
	cp (hl)			;b33a
	jr c,cierta_salta_uno		;b33b
	jr condicion_falsa		;b33d   ; no se cumple
o_lt:		; Cierta si vale menos
	inc bc			;b33f
	ld a,(bc)			;b340
	cp (hl)			;b341
	jr c,condicion_falsa		;b342   ; no se cumple
	jr z,condicion_falsa		;b344   ; no se cumple
	jr cierta_salta_uno		;b346
o_adject1:
	cp (ix+023h)		;b348   ; la 35: su adjetivo
o_adject1_1:
	jr z,cierta_salta_uno		;b34b
	jp condicion_falsa		;b34d   ; no se cumple
o_adverb:
	cp (ix+024h)		;b350   ; la 36: el adverbio
	jr o_adject1_1		;b353
o_prep:
	cp (ix+02bh)		;b355   ; la 43: la preposicion
	jr o_adject1_1		;b358
o_noun2:
	cp (ix+02ch)		;b35a   ; la 44: el segundo nombre
	jr o_adject1_1		;b35d
o_adject2:
	cp (ix+02dh)		;b35f   ; la 45: su adjetivo
	jr o_adject1_1		;b362
o_nada:		; La 18 no hace nada
	jp orden_hecha_0		;b364   ; sin el
o_desc:		; Vuelve a describir la localidad
	ld sp,(0d000h)		;b367   ; la pila del proceso
	pop hl			;b36b
	jp describe		;b36c   ; la orden DESC
o_quit:		; Pregunta si se quiere dejar
	ld l,00ch		;b36f   ; la pregunta
	push bc			;b371
	call edita_linea		;b372   ; lo escrito
	pop bc			;b375
	ld a,(hl)			;b376   ; la primera letra
	ld l,01eh		;b377   ; la "S" de si
	call sitio_del_sistema		;b379   ; el mensaje del sistema L
	cpl			;b37c
	cp (hl)			;b37d
	jp nz,condicion_falsa		;b37e   ; no es la "S"
	jp orden_hecha_0		;b381   ; sin el
dice_y_acaba:		; El mensaje del sistema L, y se acaba
	res 2,(ix-001h)		;b384   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
dice_y_acaba_1:
	call mensaje_del_sistema		;b388   ; el mensaje del sistema L
o_done:		; Acaba el proceso
	pop hl			;b38b
	set 4,(ix-001h)		;b38c   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	jp se_acaba_el_proceso		;b390   ; vuelve al que lo llamo, o a DOALL
o_ok:		; "Vale", y acaba
	ld l,00fh		;b393
	jr dice_y_acaba_1		;b395
o_anykey:		; Espera una tecla
	push bc			;b397
	call pulsa_una_tecla		;b398
	pop bc			;b39b
	jp orden_hecha_0		;b39c   ; sin el
o_turns:		; Dice los turnos que van
	ld l,011h		;b39f
	call mensaje_del_sistema		;b3a1   ; el mensaje del sistema L
	ld de,(0d0e4h)		;b3a4   ; los turnos
	call escribe_numero		;b3a8   ; el numero DE
	ld l,012h		;b3ab   ; "jugadas"
	call mensaje_del_sistema		;b3ad   ; el mensaje del sistema L
	ld a,d			;b3b0
	or a			;b3b1
	jr nz,o_turns_1		;b3b2
	ld a,e			;b3b4   ; "jugada", y una "s" si son mas
	dec a			;b3b5
	jr z,o_turns_2		;b3b6
o_turns_1:
	ld l,013h		;b3b8   ; en plural
	call mensaje_del_sistema		;b3ba   ; el mensaje del sistema L
o_turns_2:
	ld l,014h		;b3bd
o_turns_3:
	call mensaje_del_sistema		;b3bf   ; el mensaje del sistema L
	jp orden_hecha_0		;b3c2   ; sin el
o_score:		; Dice la puntuacion
	ld l,015h		;b3c5
	call mensaje_del_sistema		;b3c7   ; el mensaje del sistema L
	ld de,(0d0e3h)		;b3ca   ; la puntuacion
	call escribe_byte		;b3ce   ; el numero E
	ld l,016h		;b3d1
	jr o_turns_3		;b3d3
o_cls:		; Borra la ventana
	call limpia_ventana		;b3d5   ; borra la ventana y lleva el cursor arriba
	jp orden_hecha_0		;b3d8   ; sin el
o_dropall:		; Deja todo
	ld (ix+001h),000h		;b3db   ; cuantos objetos se llevan
	ld hl,0d1c5h		;b3df   ; donde esta cada objeto
o_dropall_1:
	ld a,(hl)			;b3e2
	cp 0ffh		;b3e3   ; 255: no hay mas objetos
	jp z,orden_hecha_0		;b3e5
	cp 0fdh		;b3e8   ; puesto o encima
	jr c,o_dropall_2		;b3ea
	ld a,(0d0ebh)		;b3ec   ; aqui
	ld (hl),a			;b3ef
o_dropall_2:
	inc hl			;b3f0   ; el siguiente
	jr o_dropall_1		;b3f1
o_autog:		; Coge lo que nombra la orden
	push bc			;b3f3
	ld a,(0d0ebh)		;b3f4   ; la localidad
	ld bc,0fefdh		;b3f7   ; primero aqui, luego encima y luego puesto
	call busca_en_dos_sitios_2		;b3fa
	pop bc			;b3fd
	ld l,01ah		;b3fe   ; "no hay de eso"
	jp z,no_lo_tienes		;b400
	dec bc			;b403
o_get:		; Coge el objeto A
	call este_es_el_objeto		;b404   ; apunta en las marcas 51 a 57 el objeto y lo que se sabe de el
	ld a,(de)			;b407
	ld l,019h		;b408
	cp 0fdh		;b40a   ; ya lo tienes
	jr nc,no_lo_tienes_2		;b40c
	inc l			;b40e
	cp (ix+026h)		;b40f   ; ya no esta aqui
	jr nz,no_lo_tienes_2		;b412
mira_lo_que_pesa:		; Mira si se puede con el
	ld a,(0d0f8h)		;b414   ; lo que pesa
	call peso_de_objeto_1		;b417   ; con lo que lleve dentro
	call peso_que_llevas		;b41a   ; y lo que ya se lleva
	ld l,02bh		;b41d
	add a,h			;b41f   ; no puedes con tanto peso
	jr c,no_lo_tienes_2		;b420   ; mas de 255
	ld hl,0d0f9h		;b422   ; la fuerza
	cp (hl)			;b425
	jr z,coge_si_cabe		;b426   ; mira si cabe
	ld l,02bh		;b428
	jr nc,no_lo_tienes_2		;b42a   ; pasa de lo que se aguanta
coge_si_cabe:		; Mira si cabe
	ld l,024h		;b42c
	ld h,01bh		;b42e
coge_si_cabe_1:
	push hl			;b430
	ld a,(0d0c6h)		;b431   ; cuantos llevas
	ld hl,0d0eah		;b434   ; cuantos objetos caben
	cp (hl)			;b437   ; ya no te caben mas
	jr nc,dice_y_sigue_1		;b438
	ex de,hl			;b43a
	ld (hl),0feh		;b43b   ; encima
	inc (ix+001h)		;b43d   ; uno mas
	pop hl			;b440
dice_y_sigue:		; Dice el mensaje L y sigue
	call mensaje_del_sistema		;b441   ; "has cogido"
	jp orden_hecha		;b444   ; con un parametro
dice_y_sigue_1:
	pop hl			;b447
	ld l,h			;b448
	ld a,(00103h)		;b449   ; hace que el DOALL acabe
	ld (0d006h),a		;b44c   ; el tope, y no hay mas
dice_y_sigue_2:
	jp dice_y_acaba		;b44f   ; el mensaje del sistema L, y se acaba
o_autod:		; Deja lo que nombra la orden
	call busca_lo_que_llevas		;b452   ; busca el objeto entre lo que llevas
	jr z,no_lo_tienes		;b455
	dec bc			;b457
o_drop:		; Deja el objeto A
	call este_es_el_objeto		;b458   ; apunta en las marcas 51 a 57 el objeto y lo que se sabe de el
	ld a,(de)			;b45b
	cp 0fdh		;b45c   ; puesto?
	ld l,018h		;b45e
	jr z,dice_y_sigue_2		;b460
	ld l,031h		;b462
	cp (ix+026h)		;b464   ; esta en el suelo?
	jr z,dice_y_sigue_2		;b467
	ld l,01ch		;b469
	cp 0feh		;b46b
	jr nz,dice_y_sigue_2		;b46d   ; no lo tienes
	ld a,(0d0ebh)		;b46f   ; aqui se queda
	ld (de),a			;b472
	dec (ix+001h)		;b473   ; uno menos
	ld l,027h		;b476   ; "has dejado"
	jr dice_y_sigue		;b478
o_autor:		; Se quita lo que nombra la orden
	push bc			;b47a
	ld a,0fdh		;b47b   ; primero puesto, y si no (0xFE), encima
	ld b,0feh		;b47d
	call busca_en_dos_sitios_1		;b47f
	pop bc			;b482
	dec bc			;b483
	jr nz,o_remove_1		;b484
	ld l,017h		;b486   ; "no lo llevas puesto"
no_lo_tienes:
	jr c,no_lo_tienes_2		;b488
no_lo_tienes_1:
	ld l,008h		;b48a
no_lo_tienes_2:
	jp dice_y_acaba		;b48c   ; el mensaje del sistema L, y se acaba
o_remove:		; Se quita el objeto A
	call este_es_el_objeto		;b48f   ; apunta en las marcas 51 a 57 el objeto y lo que se sabe de el
o_remove_1:
	ld a,(de)			;b492
	ld l,032h		;b493   ; lo llevas, pero no puesto
	cp 0feh		;b495
	jr z,no_lo_tienes_2		;b497
	cp (ix+026h)		;b499   ; la 38: la localidad
	jr z,no_lo_tienes_2		;b49c
	ld l,017h		;b49e
	cp 0fdh		;b4a0
	jr nz,no_lo_tienes_2		;b4a2
	call se_puede_poner		;b4a4   ; el objeto se puede quitar?
	inc l			;b4a7
	jr nc,no_lo_tienes_2		;b4a8   ; no
	ld l,026h		;b4aa   ; "te has quitado"
	ld h,02ah		;b4ac
	jr coge_si_cabe_1		;b4ae
o_autow:		; Se pone lo que nombra la orden
	push bc			;b4b0
	ld b,0fdh		;b4b1   ; primero encima, y si no, puesto
	call busca_en_dos_sitios		;b4b3   ; busca el objeto que nombra la orden, por orden de sitios
	pop bc			;b4b6
	ld l,01ch		;b4b7
	jr z,no_lo_tienes		;b4b9   ; no lo tienes
	dec bc			;b4bb
o_wear:		; Se pone el objeto A
	call este_es_el_objeto		;b4bc   ; apunta en las marcas 51 a 57 el objeto y lo que se sabe de el
	ld a,(de)			;b4bf
	ld l,031h		;b4c0
	cp (ix+026h)		;b4c2   ; la 38: la localidad
	jr z,no_lo_tienes_2		;b4c5
	ld l,01dh		;b4c7
	cp 0fdh		;b4c9   ; ya esta puesto
	jr z,no_lo_tienes_2		;b4cb
	dec l			;b4cd
	jr c,no_lo_tienes_2		;b4ce
	call se_puede_poner		;b4d0   ; se puede poner?
	jr nc,no_lo_tienes_2		;b4d3
	ex de,hl			;b4d5
	ld (hl),0fdh		;b4d6   ; queda puesto
	dec (ix+001h)		;b4d8   ; cuantos objetos se llevan
	ld l,025h		;b4db   ; "te has puesto"
	jp dice_y_sigue		;b4dd   ; dice el mensaje L y sigue
o_pause:		; Espera A interrupciones, o una tecla
	ld e,a			;b4e0
	ld d,000h		;b4e1
	call espera_DE		;b4e3   ; DE interrupciones, o una tecla
	jr orden_hecha		;b4e6   ; con un parametro
o_timeout:
	bit 7,(ix+031h)		;b4e8   ; la 49: como se cuenta
	jp nz,condicion_cierta		;b4ec
	jp condicion_falsa		;b4ef   ; no se cumple
o_goto:		; Va a la localidad A
	ld (0d0ebh),a		;b4f2   ; guarda la localidad
	jr orden_hecha		;b4f5   ; con un parametro
o_message:		; El mensaje A, con un salto detras
	set 6,(ix-001h)		;b4f7   ; con un salto detras
o_mes:		; El mensaje A
	ld hl,00105h		;b4fb   ; cuantos mensajes hay
	cp (hl)			;b4fe
	jr nc,escribe_el_texto_n_1		;b4ff   ; no hay tantos
	ld hl,(00110h)		;b501   ; los mensajes
	jr escribe_el_texto_n		;b504   ; escribe el texto A de la tabla HL
o_sysmess:		; El mensaje del sistema A
	ld hl,00106h		;b506   ; cuantos mensajes del sistema hay
	cp (hl)			;b509
	jr nc,escribe_el_texto_n_1		;b50a
	ld hl,(00112h)		;b50c   ; los mensajes del sistema
escribe_el_texto_n:		; Escribe el texto A de la tabla HL
	ld d,000h		;b50f
	ld e,a			;b511   ; dos bytes por texto
	add hl,de			;b512
	add hl,de			;b513
	ld e,(hl)			;b514
	inc hl			;b515
	ld d,(hl)			;b516
	ex de,hl			;b517
	call escribe_texto		;b518   ; escribe
	jr orden_hecha		;b51b   ; con un parametro
escribe_el_texto_n_1:
	ld d,007h		;b51d
	jp error_d		;b51f   ; quita lo que haya en la pila y se vuelve con el error D
o_destroy:		; El objeto, a ninguna parte
	call este_es_el_objeto		;b522   ; apunta en las marcas 51 a 57 el objeto y lo que se sabe de el
	ex de,hl			;b525
	ld a,(hl)			;b526
	cp 0feh		;b527
	ld (hl),0fch		;b529   ; 252: en ninguna parte
o_destroy_1:
	jr nz,orden_hecha		;b52b   ; con un parametro
	dec (ix+001h)		;b52d   ; cuantos objetos se llevan
	jr orden_hecha		;b530   ; con un parametro
o_create:		; El objeto, aqui
	call este_es_el_objeto		;b532   ; apunta en las marcas 51 a 57 el objeto y lo que se sabe de el
	ld a,(de)			;b535
	cp 0feh		;b536
	ld a,(0d0ebh)		;b538   ; aqui
	ld (de),a			;b53b
	jr o_destroy_1		;b53c
o_swap:		; Cambia de sitio dos objetos
	inc bc			;b53e   ; el segundo
	ld a,(bc)			;b53f
	call este_es_el_objeto		;b540   ; apunta en las marcas 51 a 57 el objeto y lo que se sabe de el
	ld l,a			;b543
	ld h,000h		;b544
	ld a,(de)			;b546   ; su sitio
	push de			;b547
	ld de,0d1c5h		;b548   ; donde esta cada objeto
	add hl,de			;b54b
	ld d,(hl)			;b54c
	ld (hl),a			;b54d   ; el del primero
	pop hl			;b54e
	ld (hl),d			;b54f
	jr orden_hecha		;b550   ; cambia uno por otro
o_set:		; La marca, a 255
	ld (hl),0ffh		;b552
	jr orden_hecha		;b554   ; con un parametro
o_clear:		; La marca, a 0
	ld (hl),000h		;b556
orden_hecha:		; Con un parametro: lo salta
	inc bc			;b558
orden_hecha_0:		; Sin el
	pop hl			;b559
	set 4,(ix-001h)		;b55a   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	jp orden_siguiente		;b55e   ; ejecuta la orden de
o_plus:		; Suma a la marca
	inc bc			;b561
	ld d,a			;b562
	ld a,(bc)			;b563
o_plus_1:
	add a,(hl)			;b564
	jr nc,marca_nueva		;b565   ; pone E en la marca A
	ld a,0ffh		;b567   ; el tope es 255
	jr marca_nueva		;b569   ; pone E en la marca A
o_minus:		; Resta de la marca
	inc bc			;b56b
	ld a,(bc)			;b56c
o_minus_1:
	ld d,a			;b56d
	ld a,(hl)			;b56e
	sub d			;b56f
	jr nc,o_minus_2		;b570   ; y el suelo, cero
	xor a			;b572
o_minus_2:
	ld (hl),a			;b573
	jr orden_hecha		;b574
o_let:		; Pone la marca
	inc bc			;b576
	ld d,a			;b577
	ld a,(bc)			;b578
marca_nueva:		; Pone E en la marca A; si es la 38, mira que la localidad exista
	ld e,a			;b579
	ld a,d			;b57a
	cp 026h		;b57b   ; la marca 38 es la localidad
	jr nz,marca_nueva_1		;b57d
	ld a,(00104h)		;b57f   ; cuantas localidades hay
	cp e			;b582
	ld d,001h		;b583
	jp c,error_d		;b585   ; no existe
	jp z,error_d		;b588
marca_nueva_1:
	ld (hl),e			;b58b
	jr orden_hecha		;b58c
o_newline:
	call salto_de_linea		;b58e   ; escribe un salto de linea
	jr orden_hecha_0		;b591
o_print:		; El numero de la marca A
	ld e,(hl)			;b593
	call escribe_byte		;b594   ; el numero E
	jr orden_hecha		;b597
o_isat:		; Cierta si el objeto esta en ese sitio
	inc bc			;b599
	ex de,hl			;b59a
	ld a,(bc)			;b59b
	call o_255_es_aqui		;b59c   ; un 255 quiere decir la localidad donde se esta
	cp (hl)			;b59f
	jp nz,condicion_falsa		;b5a0
	jp cierta_salta_uno		;b5a3
o_isnotat:		; Cierta si no
	inc bc			;b5a6
	ex de,hl			;b5a7
	ld a,(bc)			;b5a8
	call o_255_es_aqui		;b5a9   ; un 255 quiere decir la localidad donde se esta
	cp (hl)			;b5ac
	jp nz,cierta_salta_uno		;b5ad
	jp condicion_falsa		;b5b0   ; no se cumple
o_place:		; Lleva el objeto A al sitio del segundo parametro
	call este_es_el_objeto		;b5b3   ; el objeto
	inc bc			;b5b6
	ex de,hl			;b5b7
	ld a,(bc)			;b5b8
	call o_255_es_aqui		;b5b9   ; un 255 quiere decir la localidad donde se esta
	push af			;b5bc
	ld a,(hl)			;b5bd
	jr o_copyoo_3		;b5be
o_puto:
	call o_255_es_aqui		;b5c0   ; un 255 quiere decir la localidad donde se esta
	push af			;b5c3
	ld a,(0d0f8h)		;b5c4   ; el ultimo nombrado
	jr o_copyoo_2		;b5c7
o_copyfo:		; Un objeto, a donde diga una marca
	ld a,(hl)			;b5c9
	cp 0ffh		;b5ca
	jr nz,o_copyoo_1		;b5cc
	ld d,002h		;b5ce
	jp error_d		;b5d0   ; quita lo que haya en la pila y se vuelve con el error D
o_copyoo:		; Un objeto, a donde este otro
	ld a,(de)			;b5d3   ; el sitio del primero
o_copyoo_1:
	push af			;b5d4
	inc bc			;b5d5   ; el segundo
	ld a,(bc)			;b5d6
	call este_es_el_objeto		;b5d7   ; apunta en las marcas 51 a 57 el objeto y lo que se sabe de el
o_copyoo_2:
	call donde_esta		;b5da   ; donde esta el objeto A
o_copyoo_3:
	cp 0feh		;b5dd   ; se llevaba?
	jr nz,o_copyoo_4		;b5df
	dec (ix+001h)		;b5e1   ; uno menos
o_copyoo_4:
	pop af			;b5e4
	cp 0feh		;b5e5   ; 252 a 255: los que se llevan encima
	jr nz,o_copyoo_5		;b5e7
	inc (ix+001h)		;b5e9   ; uno mas
o_copyoo_5:
	ld (hl),a			;b5ec
	jp orden_hecha		;b5ed   ; con un parametro
o_copyff:		; Una marca, en otra
	ex de,hl			;b5f0
o_copyof:		; Donde esta el objeto, a una marca
	call segunda_marca_1		;b5f1
	jp marca_nueva		;b5f4   ; pone E en la marca A
segunda_marca:		; La marca del segundo parametro
	ex de,hl			;b5f7
segunda_marca_1:
	inc bc			;b5f8
	ld a,(bc)			;b5f9   ; el segundo parametro
	push bc			;b5fa
	ld c,a			;b5fb
	ld b,000h		;b5fc
	ld hl,0d0c5h		;b5fe   ; las marcas
	add hl,bc			;b601
	ld a,(de)			;b602   ; donde esta el primero
	ld e,a			;b603
	ld d,c			;b604
	pop bc			;b605
	ret			;b606
o_add:		; Suma una marca a otra
	call segunda_marca		;b607   ; la marca del segundo parametro
	jp o_plus_1		;b60a
o_sub:		; Resta una marca de otra
	call segunda_marca		;b60d   ; la marca del segundo parametro
	jp o_minus_1		;b610
o_listobj:		; Lista lo que hay aqui
	ld d,(ix+026h)		;b613   ; la 38: la localidad
	set 1,(ix-001h)		;b616   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	call lista_objetos		;b61a   ; "Aqui hay
	jp orden_hecha_0		;b61d   ; sin el
o_extern:
	push bc			;b620
	call rutina_externa		;b621   ; la orden EXTERN llama aqui
	pop bc			;b624
	jp orden_hecha		;b625   ; con un parametro
o_beep:		; Aqui no suena
	jp orden_hecha		;b628   ; con un parametro
o_paper:
	call color_de_la_tabla		;b62b   ; el color A de la tabla de los dibujos
	rlca			;b62e
	rlca			;b62f
	rlca			;b630
	rlca			;b631
	and 0f0h		;b632
	ld e,00fh		;b634
	jr o_ink_1		;b636
o_ink:
	call color_de_la_tabla		;b638   ; el color A de la tabla de los dibujos
	ld e,0f0h		;b63b
o_ink_1:
	ld d,a			;b63d
	ld a,(0d0b0h)		;b63e   ; los colores de la ventana
	and e			;b641
	or d			;b642
	ld (0d0b0h),a		;b643   ; guarda los colores de la ventana
	ld (0cfb2h),a		;b646   ; guarda el color y su mascara
	jp orden_hecha		;b649   ; con un parametro
o_border:
	and 00fh		;b64c
	call pon_borde		;b64e   ; el borde, de color A
	jp orden_hecha		;b651   ; con un parametro
color_de_la_tabla:		; El color A de la tabla de los dibujos
	and 00fh		;b654
	ld e,a			;b656
	ld d,000h		;b657
	ld hl,(0aff9h)		;b659   ; los colores
	inc hl			;b65c
	add hl,de			;b65d   ; detras del cero
	ld a,(hl)			;b65e
	ret			;b65f
o_parse:		; Lee lo que se le ha dicho a otro personaje
	push bc			;b660
	call lee_entre_comillas		;b661   ; PARSE
	pop bc			;b664
	jp c,condicion_cierta		;b665
	set 4,(ix-001h)		;b668   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	jp condicion_falsa		;b66c   ; no se cumple
o_listat:		; Lista lo que hay en el sitio A
	call o_255_es_aqui		;b66f   ; un 255 quiere decir la localidad donde se esta
	ld d,a			;b672
	res 1,(ix-001h)		;b673   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	call lista_objetos		;b677   ; "Aqui hay
	jp orden_hecha		;b67a   ; con un parametro
o_process:		; Ejecuta el proceso A y vuelve
	inc bc			;b67d
	ld hl,00107h		;b67e   ; cuantos procesos hay
	cp (hl)			;b681
	jr nc,error_6		;b682   ; no hay tantos
	cp 003h		;b684
	jr c,error_6		;b686
	call sitio_del_proceso		;b688   ; donde empieza
	ex af,af'			;b68b
	ld a,(0d002h)		;b68c   ; cuantos procesos hay abiertos
	inc a			;b68f   ; uno mas abierto
	ld (0d002h),a		;b690   ; guarda cuantos procesos hay abiertos
	cp 00ah		;b693
	jp z,error_3		;b695
	push bc			;b698
	ld de,(0d003h)		;b699   ; el proceso de ahora
	ld d,000h		;b69d
	push de			;b69f
	ex af,af'			;b6a0
	ld (0d003h),a		;b6a1   ; guarda el proceso de ahora
	jp fila_siguiente		;b6a4   ; la fila siguiente del proceso
error_6:
	ld d,006h		;b6a7
	jp error_d		;b6a9   ; quita lo que haya en la pila y se vuelve con el error D
o_redo:		; El mismo proceso, desde el principio
	pop hl			;b6ac
	ld a,(0d003h)		;b6ad   ; el proceso de ahora
	call sitio_del_proceso		;b6b0   ; donde empieza el proceso A
	jp fila_siguiente		;b6b3   ; la fila siguiente del proceso
o_mode:
	and 007h		;b6b6
	ld e,a			;b6b8
	ld a,(0d0bbh)		;b6b9   ; como escribe la ventana
	and 0f8h		;b6bc   ; los tres bits de abajo, el juego de letras
	or e			;b6be
	ld (0d0bbh),a		;b6bf   ; guarda como escribe la ventana
	jp orden_hecha		;b6c2   ; con un parametro
o_time:
	ld (0d0f5h),a		;b6c5   ; guarda el tiempo para escribir
	inc bc			;b6c8
	ld a,(bc)			;b6c9
	ld e,a			;b6ca
	ld d,0f8h		;b6cb
	jr junta_bits		;b6cd
o_prompt:
	ld (0d0efh),a		;b6cf   ; guarda que mensaje pide la orden
	jp orden_hecha		;b6d2   ; con un parametro
o_graphic:
	rlca			;b6d5
	rlca			;b6d6
	ld e,a			;b6d7
	inc bc			;b6d8
	ld a,(bc)			;b6d9
	or e			;b6da
	rlca			;b6db
	rlca			;b6dc
	rlca			;b6dd
	and 078h		;b6de
	ld e,a			;b6e0
	ld a,(0d0e2h)		;b6e1   ; bits 3 a 6 de la marca 29
	and 087h		;b6e4
	or e			;b6e6
	ld (0d0e2h),a		;b6e7   ; guarda la marca 29, los dibujos
	jp orden_hecha		;b6ea   ; con un parametro
o_ability:
	ld (0d0eah),a		;b6ed   ; guarda cuantos objetos caben
	inc bc			;b6f0
	ld a,(bc)			;b6f1
	ld (0d0f9h),a		;b6f2   ; guarda la fuerza
	jp orden_hecha		;b6f5   ; con un parametro
o_input:
	ld (0d0eeh),a		;b6f8   ; guarda la ventana donde se escribe
	inc bc			;b6fb
	ld a,(bc)			;b6fc
	rlca			;b6fd
	rlca			;b6fe
	rlca			;b6ff
	ld e,a			;b700
	ld d,0c7h		;b701
junta_bits:
	ld a,(0d0f6h)		;b703   ; como se cuenta el tiempo
	xor e			;b706
	and d			;b707
	xor e			;b708
	ld (0d0f6h),a		;b709   ; guarda como se cuenta el tiempo
	jp orden_hecha		;b70c   ; con un parametro
o_picture:		; Pinta el dibujo A en su ventana
	ld e,a			;b70f
	ld a,(0affdh)		;b710   ; cuantos dibujos hay
	cp e			;b713   ; no hay tantos dibujos
	ld d,008h		;b714
	jp c,error_d		;b716
	jp z,error_d		;b719
	push bc			;b71c
	call suelta_la_palabra		;b71d   ; escribe la palabra que estaba esperando
	ld a,(0d0bbh)		;b720   ; los apunta
	push af			;b723
	res 6,(ix-00ah)		;b724   ; sin partir palabras
	set 7,(ix-004h)		;b728   ; de fuera de las localidades
	call pinta_dibujo		;b72c   ; el dibujo E
	pop af			;b72f
	ld (0d0bbh),a		;b730   ; guarda como escribe la ventana
	pop bc			;b733
	jp orden_hecha		;b734   ; con un parametro
o_saveat:
	push bc			;b737
	call suelta_la_palabra		;b738   ; escribe la palabra que estaba esperando
	res 5,(ix-00ah)		;b73b   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	res 7,(ix-00ah)		;b73f   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	ld hl,(0d0b9h)		;b743   ; donde esta el cursor
	ld (0d0aeh),hl		;b746   ; guarda el cursor guardado
	jr pon_el_cursor_1		;b749
o_backat:
	push bc			;b74b
	call suelta_la_palabra		;b74c   ; escribe la palabra que estaba esperando
	res 5,(ix-00ah)		;b74f   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	res 7,(ix-00ah)		;b753   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	ld de,(0d0aeh)		;b757   ; el cursor guardado
pon_el_cursor:
	call mueve_el_cursor		;b75b   ; lleva el cursor a la fila D y la columna E, si caen dentro
pon_el_cursor_1:
	pop bc			;b75e
	jp orden_hecha_0		;b75f   ; sin el
o_printat:		; Lleva el cursor a esa fila y esa columna
	push bc			;b762
	call suelta_la_palabra		;b763   ; escribe la palabra que estaba esperando
	res 5,(ix-00ah)		;b766   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	res 7,(ix-00ah)		;b76a   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	pop hl			;b76e
	ld a,(0d0b7h)		;b76f   ; la primera fila
	add a,(hl)			;b772   ; la fila
	ld d,a			;b773
	inc hl			;b774
	ld a,(0d0b8h)		;b775   ; la primera columna
	add a,(hl)			;b778   ; la columna
	ld e,a			;b779
	push hl			;b77a
	call mueve_el_cursor		;b77b   ; lleva el cursor a la fila D y la columna E, si caen dentro
	pop bc			;b77e
	jp orden_hecha		;b77f   ; con un parametro
o_window:		; Escribe en la ventana A
	push bc			;b782
	call pon_ventana		;b783   ; la ventana A
	pop bc			;b786
	jp orden_hecha		;b787   ; con un parametro
o_winat:		; Donde empieza la ventana
	cp 018h		;b78a   ; 24 filas
	jr c,o_winat_1		;b78c
	xor a			;b78e
o_winat_1:
	ld (0d0b7h),a		;b78f   ; guarda la primera fila
	inc bc			;b792
	push bc			;b793
	ld a,(bc)			;b794
	cp 02ah		;b795   ; 42 columnas
	jr c,o_winat_2		;b797
	xor a			;b799
o_winat_2:
	ld (0d0b8h),a		;b79a   ; guarda la primera columna
	jr o_winsize_1		;b79d
o_winsize:		; Lo que mide
	dec a			;b79f
	ld (0d0b6h),a		;b7a0   ; guarda las filas de la ventana
	inc bc			;b7a3
	push bc			;b7a4
	ld a,(bc)			;b7a5
	ld (0d0b5h),a		;b7a6   ; guarda las columnas de la ventana
o_winsize_1:
	call recorta_la_ventana		;b7a9   ; que la ventana no se salga de la pantalla
	call cursor_al_principio		;b7ac   ; lleva el cursor a la esquina de la ventana
	pop bc			;b7af
	jp orden_hecha		;b7b0   ; con un parametro
o_notdone:
	res 2,(ix-001h)		;b7b3   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	jp orden_hecha_0		;b7b7   ; sin el
o_doall:		; Repite la orden con cada objeto de un sitio
	call o_255_es_aqui		;b7ba   ; un 255 quiere decir la localidad donde se esta
	ld (0d0f7h),a		;b7bd   ; guarda el sitio del DOALL
	ld a,(0d006h)		;b7c0   ; el objeto de DOALL; 0, no hay
	or a			;b7c3   ; un DOALL dentro de otro: error
	ld d,004h		;b7c4
	jp nz,error_d		;b7c6
	pop hl			;b7c9
	res 4,(ix-001h)		;b7ca   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
doall_siguiente:		; El objeto siguiente de los que hay en ese sitio
	push bc			;b7ce
	push hl			;b7cf
	ld de,0ff00h		;b7d0   ; 255 y 0: la senial de DOALL
	push de			;b7d3
	push hl			;b7d4
	push bc			;b7d5
	ld a,(0d006h)		;b7d6   ; el objeto de DOALL; 0, no hay
	ld e,a			;b7d9   ; el objeto
doall_siguiente_1:
	ld a,(0d0f7h)		;b7da   ; el sitio
	call busca_nombre		;b7dd   ; el objeto siguiente que se llame asi
	jr nc,doall_siguiente_4		;b7e0   ; no quedan mas
	ld (0d0e7h),a		;b7e2   ; guarda el primer nombre
	cp (ix+02ch)		;b7e5   ; menos el que se haya exceptuado
	inc hl			;b7e8
	ld a,(hl)			;b7e9   ; su adjetivo
	ld (0d0e8h),a		;b7ea   ; para el que venga despues
	jr nz,doall_siguiente_3		;b7ed
	ld a,(0d0f2h)		;b7ef   ; su adjetivo
	cp 0ffh		;b7f2
	jr z,doall_siguiente_2		;b7f4
	cp (hl)			;b7f6
	jr nz,doall_siguiente_3		;b7f7
doall_siguiente_2:
	pop hl			;b7f9
	jr doall_siguiente_1		;b7fa
doall_siguiente_3:
	ld a,e			;b7fc
	ld (0d006h),a		;b7fd   ; guarda el objeto de DOALL; 0, no hay
	dec a			;b800
	call este_es_el_objeto		;b801   ; el objeto, como si se hubiera nombrado
	pop de			;b804
	pop bc			;b805
	jp orden_hecha		;b806   ; con un parametro
doall_siguiente_4:
	xor a			;b809
	ld (0d006h),a		;b80a   ; ya no hay DOALL
	pop bc			;b80d
	pop hl			;b80e
	pop hl			;b80f
	pop hl			;b810
	pop hl			;b811
	jp se_acaba_el_proceso		;b812   ; vuelve al que lo llamo, o a DOALL
o_weigh:		; El peso del objeto A, en otra marca
	ex af,af'			;b815
	call segunda_marca_1		;b816
	push hl			;b819
	call peso_de_objeto		;b81a   ; lo que pesa el objeto L, con lo que lleve dentro
	ld a,h			;b81d
	pop hl			;b81e
	jp marca_nueva		;b81f   ; pone E en la marca A
o_weight:
	ld d,a			;b822
	call peso_que_llevas		;b823   ; en H, lo que pesan los objetos que llevas y los puestos
	jp marca_nueva		;b826   ; pone E en la marca A
o_random:		; Un numero al azar en la marca A
	push hl			;b829
	call al_azar		;b82a   ; un numero de 1 a 100 en H
	ld d,a			;b82d
	ld a,h			;b82e
	pop hl			;b82f
	jp marca_nueva		;b830   ; pone E en la marca A
o_autop:		; Mete en A lo que nombra la orden
	call busca_lo_que_llevas		;b833   ; busca el objeto entre lo que llevas
	jp z,no_lo_tienes		;b836
	dec bc			;b839
o_putin:		; Mete el objeto A en otro
	call este_es_el_objeto		;b83a   ; apunta en las marcas 51 a 57 el objeto y lo que se sabe de el
	ld a,(de)			;b83d
	cp 0fdh		;b83e   ; puesto?
	ld l,018h		;b840
	jp z,dice_y_acaba		;b842
	ld l,031h		;b845
	cp (ix+026h)		;b847   ; esta aqui?
	jp z,dice_y_acaba		;b84a
	cp 0feh		;b84d   ; se lleva encima?
	ld l,01ch		;b84f
	jp nz,dice_y_acaba		;b851
	inc bc			;b854   ; el otro objeto
	ld a,(bc)			;b855
	ld (de),a			;b856
	dec (ix+001h)		;b857   ; uno menos
	ld l,02ch		;b85a   ; "en"
	call dice_el_sitio		;b85c   ; escribe el mensaje L y el nombre del objeto A
	jp dice_y_sigue		;b85f   ; dice el mensaje L y sigue
o_autot:		; Saca de A lo que nombra la orden
	push bc			;b862
	ld bc,0fefdh		;b863
	call busca_en_dos_sitios_2		;b866
	jr nz,o_autot_1		;b869
	ld a,(0d0ebh)		;b86b   ; aqui
	ld b,a			;b86e
	call busca_en_dos_sitios_1		;b86f
o_autot_1:
	pop bc			;b872
	jr nz,o_autot_2		;b873
	ld a,(bc)			;b875
	jr c,o_takeout_2		;b876
	jp no_lo_tienes_1		;b878
o_autot_2:
	dec bc			;b87b
o_takeout:		; Saca el objeto A de otro
	call este_es_el_objeto		;b87c   ; apunta en las marcas 51 a 57 el objeto y lo que se sabe de el
	inc bc			;b87f
	ld a,(bc)			;b880
	ld h,a			;b881
	ld a,(de)			;b882
	ld l,019h		;b883
	cp 0fdh		;b885
	jp nc,dice_y_acaba		;b887
	cp h			;b88a   ; esta dentro?
	jr nz,o_takeout_1		;b88b
	ld a,h			;b88d
	push de			;b88e
	call donde_esta		;b88f   ; donde esta ese
	pop de			;b892
	cp 0fdh		;b893
	jp nc,coge_si_cabe		;b895
	jp mira_lo_que_pesa		;b898   ; mira si se puede con el
o_takeout_1:
	ld l,02dh		;b89b
	cp (ix+026h)		;b89d   ; la 38: la localidad
	ld a,h			;b8a0
	jr z,o_takeout_3		;b8a1   ; "en" o "de"
o_takeout_2:
	ld l,034h		;b8a3
o_takeout_3:
	call dice_el_sitio		;b8a5   ; escribe el mensaje L y el nombre del objeto A
	jp dice_y_acaba		;b8a8   ; el mensaje del sistema L, y se acaba
dice_el_sitio:		; Escribe el mensaje L y el nombre del objeto A
	push af			;b8ab
	call mensaje_del_sistema		;b8ac   ; el mensaje del sistema L
	pop af			;b8af
	set 4,(ix-003h)		;b8b0   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, con articulo; 5, en minusculas
	set 5,(ix-003h)		;b8b4   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, con articulo; 5, en minusculas
	call nombre_del_objeto		;b8b8   ; escribe el nombre del objeto A cambiando "un" por "el"
	ld l,033h		;b8bb
	ret			;b8bd
o_whato:		; Busca el objeto que nombra la orden
	push bc			;b8be
	ld b,0fdh		;b8bf
	call busca_en_dos_sitios		;b8c1   ; busca el objeto que nombra la orden, por orden de sitios
	pop bc			;b8c4
	jp orden_hecha_0		;b8c5   ; sin el
o_reset:		; Los objetos, a su sitio
	ld hl,0d1c5h		;b8c8   ; donde esta cada objeto
	ld de,(00118h)		;b8cb   ; donde empieza cada objeto
	ld c,(ix+026h)		;b8cf   ; la 38: la localidad
	ld (0d0ebh),a		;b8d2   ; guarda la localidad
	ld b,a			;b8d5
o_reset_1:
	ld a,(hl)			;b8d6
	cp 0fdh		;b8d7
	jr nc,o_reset_3		;b8d9   ; encima o puesto se quedan
	push hl			;b8db
	ld hl,00103h		;b8dc   ; cuantos objetos hay
	cp (hl)			;b8df
	call c,peso_de_objeto_1		;b8e0
	pop hl			;b8e3
	jr c,o_reset_3		;b8e4
	cp c			;b8e6   ; estaba aqui? se lleva alla
	ld a,b			;b8e7
	jr z,o_reset_2		;b8e8
	ld a,(de)			;b8ea
o_reset_2:
	ld (hl),a			;b8eb
o_reset_3:
	inc hl			;b8ec
	inc de			;b8ed
	ld a,(de)			;b8ee
	inc a			;b8ef
	jp z,o_desc		;b8f0
	jr o_reset_1		;b8f3
o_notdone_2:
	res 4,(ix-001h)		;b8f5   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	pop hl			;b8f9
	jp se_acaba_el_proceso		;b8fa   ; vuelve al que lo llamo, o a DOALL
o_move:		; Lleva la marca A por la conexion del verbo
	push bc			;b8fd
	ld a,(hl)			;b8fe
	push hl			;b8ff
	ld hl,00104h		;b900   ; cuantas localidades hay
	cp (hl)			;b903
	call c,busca_conexion		;b904   ; C, la hay
	pop hl			;b907
	pop bc			;b908
	jp nc,condicion_falsa		;b909
	ld (hl),a			;b90c
	jp orden_hecha		;b90d   ; con un parametro
o_end:		; Se acaba: otra partida, o al BASIC
	ld l,00dh		;b910   ; "vas a jugar otra vez?"
	call edita_linea		;b912   ; pide una linea al jugador, con el mensaje L
	ld a,(hl)			;b915
	ld l,01fh		;b916   ; la "N"
	call sitio_del_sistema		;b918   ; el mensaje del sistema L
	cpl			;b91b
	cp (hl)			;b91c
	jp nz,otra_partida		;b91d   ; si: otra partida
	ld l,00eh		;b920   ; "adios"
	call mensaje_del_sistema		;b922   ; el mensaje del sistema L
	call suelta_la_palabra		;b925   ; escribe la palabra que estaba esperando
	call con_la_bios		;b928   ; pone la BIOS
	ld a,032h		;b92b   ; un segundo
o_end_1:
	call un_halt		;b92d   ; espera una interrupcion
	dec a			;b930
	jr nz,o_end_1		;b931
	rst 0			;b933   ; y al BASIC
o_ramsave:		; Guarda la partida en la memoria
	ld de,0d2c5h		;b934   ; la partida guardada en la memoria
	set 0,(ix-003h)		;b937   ; ya hay algo guardado
	push bc			;b93b
	ld hl,0d0c5h		;b93c   ; las marcas
	ld bc,00200h		;b93f   ; las 256 marcas y los objetos
	jr copia_objetos_1		;b942
o_ramload:		; Vuelve a la guardada, hasta la marca A
	bit 0,(ix-003h)		;b944   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, con articulo; 5, en minusculas
	jr nz,o_ramload_1		;b948
	res 2,(ix-001h)		;b94a   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	jp condicion_falsa		;b94e   ; no se cumple
o_ramload_1:
	inc bc			;b951
	push bc			;b952
	ld hl,0d2c5h		;b953   ; la partida guardada en la memoria
	ld de,0d0c5h		;b956   ; las marcas
	ld c,a			;b959   ; hasta la marca que diga
	ld b,000h		;b95a
	inc bc			;b95c
	ldir		;b95d
copia_objetos:		; Copia los 256 sitios de los objetos
	ld hl,0d3c5h		;b95f   ; los objetos de esa partida
	ld de,0d1c5h		;b962   ; donde esta cada objeto
	ld bc,00100h		;b965
copia_objetos_1:
	ldir		;b968   ; copia 256 bytes
	pop bc			;b96a
	jp orden_hecha_0		;b96b   ; sin el
o_save:		; Graba la partida
	push bc			;b96e
	ld hl,(0cfcdh)		;b96f   ; a donde volver si hay un error; 0, al principio
	push hl			;b972
	ld hl,lb98fh		;b973   ; si falla, aqui se sigue
	ld (0cfcdh),hl		;b976   ; guarda a donde volver si hay un error; 0, al principio
	call pide_el_nombre		;b979   ; pide el nombre del fichero y lo apunta en su ficha
	res 6,(ix-004h)		;b97c   ; bit 6, sin (mas...); 7, dibujo pedido
	ld l,03dh		;b980   ; "prepara la cinta"
	call mensaje_del_sistema		;b982   ; el mensaje del sistema L
	call lee_tecla		;b985   ; espera una tecla
	set 6,(ix-004h)		;b988   ; bit 6, sin (mas...); 7, dibujo pedido
	call graba		;b98c   ; graba la partida en la cinta
L_B98F:
	pop hl			;b98f
	ld (0cfcdh),hl		;b990   ; guarda a donde volver si hay un error; 0, al principio
	pop bc			;b993
	jp orden_hecha_0		;b994   ; sin el
o_load:		; Carga una partida
	push bc			;b997
	call pide_el_nombre		;b998   ; pide el nombre del fichero y lo apunta en su ficha
	call carga		;b99b   ; carga la partida de la cinta
	res 2,(ix-001h)		;b99e   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	pop bc			;b9a2
	jp orden_hecha_0		;b9a3   ; sin el
pide_el_nombre:		; Pide el nombre del fichero y lo apunta en su ficha
	ld l,03ch		;b9a6
	call edita_linea		;b9a8   ; pide una linea al jugador, con el mensaje L
	ld de,0b9d4h		;b9ab
	ld bc,00008h		;b9ae
pide_el_nombre_1:
	ld a,(hl)			;b9b1
	cp 00dh		;b9b2   ; RETURN
	jr z,pide_el_nombre_2		;b9b4
	cp 020h		;b9b6
	jr z,pide_el_nombre_2		;b9b8
	ldi		;b9ba
	jp pe,pide_el_nombre_1		;b9bc
	jr pide_el_nombre_4		;b9bf
pide_el_nombre_2:
	ex de,hl			;b9c1
pide_el_nombre_3:
	ld (hl),020h		;b9c2   ; con espacios
	inc hl			;b9c4
	dec c			;b9c5
	jr nz,pide_el_nombre_3		;b9c6
pide_el_nombre_4:
	ld iy,0b9cdh		;b9c8
	ret			;b9cc

; ----------------------------------------------------------------------
; DATOS ficha_de_cinta: "TJG" (Tim Gilberts, el autor), 0x200 bytes desde
;   0xD0C5
;   0xb9cd..0xb9d4  (7 bytes)
DATA_ficha_de_cinta:
	defb 054h,04ah,047h,000h,002h,0c5h,0d0h	; b9cd

; ----------------------------------------------------------------------
; DATOS nombre_de_fichero: "DAADV1.0", hasta que se pide otro
;   0xb9d4..0xb9dc  (8 bytes)
DATA_nombre_de_fichero:
	defb 044h,041h,041h,044h,056h,031h,02eh,030h	; b9d4  DAADV1.0

; ----------------------------------------------------------------------
; DATOS tabla_de_ordenes: Las 109 rutinas, por su numero
;   0xb9dc..0xbab6  (218 bytes)
DATA_tabla_de_ordenes:
	defw 0b2b5h,0b2bch,0b2c3h,0b2cch,0b2d5h,0b2e1h,0b2edh,0b2f4h	; b9dc
	defw 0b2fbh,0b302h,0b309h,0b311h,0b317h,0b320h,0b338h,0b33fh	; b9ec
	defw 0b348h,0b350h,0b364h,0b367h,0b36fh,0b910h,0b38bh,0b393h	; b9fc
	defw 0b397h,0b96eh,0b997h,0b39fh,0b3c5h,0b3d5h,0b3dbh,0b3f3h	; ba0c
	defw 0b452h,0b4b0h,0b47ah,0b4e0h,0b4e8h,0b4f2h,0b4f7h,0b48fh	; ba1c
	defw 0b404h,0b458h,0b4bch,0b522h,0b532h,0b53eh,0b5b3h,0b552h	; ba2c
	defw 0b556h,0b561h,0b56bh,0b576h,0b58eh,0b593h,0b506h,0b599h	; ba3c
	defw 0b5f1h,0b5d3h,0b5c9h,0b5f0h,0b613h,0b620h,0b934h,0b944h	; ba4c
	defw 0b628h,0b62bh,0b638h,0b64ch,0b355h,0b35ah,0b35fh,0b607h	; ba5c
	defw 0b60dh,0b660h,0b66fh,0b67dh,0b327h,0b4fbh,0b782h,0b32ch	; ba6c
	defw 0b333h,0b6b6h,0b78ah,0b6c5h,0b70fh,0b7bah,0b6cfh,0b6d5h	; ba7c
	defw 0b5a6h,0b815h,0b83ah,0b87ch,0b7b3h,0b6edh,0b822h,0b829h	; ba8c
	defw 0b6f8h,0b737h,0b74bh,0b762h,0b8beh,0b8c8h,0b5c0h,0b8f5h	; ba9c
	defw 0b833h,0b862h,0b8fdh,0b79fh,0b6ach	; baac

; ======================================================================
; CODIGO 0xbab6..0xbfd0  (1306 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== OBJETOS =====
; ----------------------------------------------------------------------
peso_que_llevas:		; En H, lo que pesan los objetos que llevas y los puestos
	xor a			;bab6
	push hl			;bab7
	push de			;bab8
	push bc			;bab9
	ld bc,(00102h)		;baba   ; la palabra vacia
	ld c,a			;babe
	ld de,0d1c5h		;babf   ; donde esta cada objeto
peso_que_llevas_1:
	push af			;bac2
	ld a,(de)			;bac3
	cp 0fdh		;bac4   ; encima o puesto
	ld l,c			;bac6
	ld h,000h		;bac7
	call nc,peso_de_objeto_2		;bac9   ; con lo que tenga dentro
	pop af			;bacc
	add a,h			;bacd
	jr nc,peso_que_llevas_2		;bace
	ld a,0ffh		;bad0
	jr peso_que_llevas_3		;bad2
peso_que_llevas_2:
	inc c			;bad4
	inc de			;bad5   ; el siguiente
	djnz peso_que_llevas_1		;bad6
peso_que_llevas_3:
	pop bc			;bad8
	pop de			;bad9
	pop hl			;bada
	ret			;badb
peso_de_objeto:		; Lo que pesa el objeto L, con lo que lleve dentro
	ex af,af'			;badc   ; en A', cuantos van uno dentro de otro
peso_de_objeto_1:
	ld l,a			;badd
peso_de_objeto_2:
	ex de,hl			;bade
	xor a			;badf
	ld d,a			;bae0
	ex af,af'			;bae1
	call pesa_con_lo_de_dentro		;bae2
	ex de,hl			;bae5
	ld a,l			;bae6
	ret			;bae7
pesa_con_lo_de_dentro:
	push hl			;bae8
	push de			;bae9
	push bc			;baea
	call ficha_del_peso		;baeb   ; el peso y las clases del objeto E
	and 07fh		;baee   ; seis bits
	add a,0c0h		;baf0
	res 6,a		;baf2
	res 7,a		;baf4
	jr nc,pesa_con_lo_de_dentro_4		;baf6
	and 03fh		;baf8
	jr z,pesa_con_lo_de_dentro_3		;bafa   ; pesa cero, y no cuenta lo de dentro
	ex af,af'			;bafc
	inc a			;bafd
	cp 00ah		;bafe   ; diez como mucho
	jr z,pesa_con_lo_de_dentro_2		;bb00
	ex af,af'			;bb02
	ld bc,(00102h)		;bb03   ; la palabra vacia
	ld c,e			;bb07
	ld e,000h		;bb08
	ld d,a			;bb0a
	ld hl,0d1c5h		;bb0b   ; donde esta cada objeto
pesa_con_lo_de_dentro_1:
	ld a,(hl)			;bb0e   ; donde esta cada uno
	cp c			;bb0f   ; lo que hay dentro
	call z,pesa_con_lo_de_dentro		;bb10
	inc hl			;bb13
	inc e			;bb14
	djnz pesa_con_lo_de_dentro_1		;bb15
	ex af,af'			;bb17
pesa_con_lo_de_dentro_2:
	dec a			;bb18
	ex af,af'			;bb19
	ld a,d			;bb1a
pesa_con_lo_de_dentro_3:
	scf			;bb1b
pesa_con_lo_de_dentro_4:
	pop bc			;bb1c
	pop de			;bb1d
	pop hl			;bb1e
	push af			;bb1f
	add a,d			;bb20   ; con el tope en 255
	ld d,a			;bb21
	jr nc,pesa_con_lo_de_dentro_5		;bb22
	ld d,0ffh		;bb24
pesa_con_lo_de_dentro_5:
	pop af			;bb26
	ret			;bb27
o_255_es_aqui:		; Un 255 quiere decir la localidad donde se esta
	cp 0ffh		;bb28
	ret nz			;bb2a
	ld a,(0d0ebh)		;bb2b   ; la localidad
	ret			;bb2e
se_puede_poner:		; C, el objeto se puede poner
	push de			;bb2f
	ld e,(ix+033h)		;bb30   ; la 51: el ultimo objeto
	call ficha_del_peso		;bb33   ; el peso y las clases del objeto E
	pop de			;bb36
	ld l,028h		;bb37
	rlca			;bb39
	ret			;bb3a
ficha_del_peso:		; El peso y las clases del objeto E
	ld d,000h		;bb3b
	ld hl,(0011ch)		;bb3d   ; el peso de cada objeto
	add hl,de			;bb40
	ld a,(hl)			;bb41
	ret			;bb42
donde_esta:		; Donde esta el objeto A
	ld e,a			;bb43
	ld d,000h		;bb44
donde_esta_1:
	ld hl,0d1c5h		;bb46   ; donde esta cada objeto
	add hl,de			;bb49
	ld a,(hl)			;bb4a
	ret			;bb4b
busca_lo_que_llevas:		; Busca el objeto entre lo que llevas; Z, no
	push bc			;bb4c
	ld b,0fdh		;bb4d
	call busca_en_dos_sitios		;bb4f   ; busca el objeto que nombra la orden, por orden de sitios
	pop bc			;bb52
	ld l,01ch		;bb53
	ret			;bb55
busca_en_dos_sitios:		; Busca el objeto que nombra la orden, por orden de sitios
	ld a,0feh		;bb56
busca_en_dos_sitios_1:
	ld c,(ix+026h)		;bb58   ; la 38: la localidad
busca_en_dos_sitios_2:
	ld (0d0f8h),a		;bb5b   ; guarda el ultimo objeto
	ld a,(0d0e7h)		;bb5e   ; el primer nombre
	inc a			;bb61
	scf			;bb62
	jr z,busca_en_dos_sitios_3		;bb63   ; 255: no se ha nombrado ninguno
	push bc			;bb65
	ld b,(ix+033h)		;bb66   ; la 51: el ultimo objeto
	call busca_en_un_sitio		;bb69   ; busca el objeto en el sitio B
	jr c,busca_en_dos_sitios_4		;bb6c
	pop bc			;bb6e
	call busca_en_un_sitio		;bb6f   ; busca el objeto en el sitio B
	jr c,busca_en_dos_sitios_5		;bb72
	ld b,c			;bb74
	call busca_en_un_sitio		;bb75   ; busca el objeto en el sitio B
	jr c,busca_en_dos_sitios_5		;bb78
	ld b,0ffh		;bb7a
	call busca_en_un_sitio		;bb7c   ; busca el objeto en el sitio B
	jr c,busca_en_dos_sitios_6		;bb7f
busca_en_dos_sitios_3:
	ld a,0ffh		;bb81   ; en ningun sitio
	jr este_es_el_objeto		;bb83   ; apunta en las marcas 51 a 57 el objeto y lo que se sabe de el
busca_en_dos_sitios_4:
	pop bc			;bb85   ; esta
busca_en_dos_sitios_5:
	or a			;bb86
busca_en_dos_sitios_6:
	dec hl			;bb87
	ex de,hl			;bb88
	dec hl			;bb89
	ld a,l			;bb8a
	jr este_es_el_objeto		;bb8b   ; apunta en las marcas 51 a 57 el objeto y lo que se sabe de el
busca_en_un_sitio:		; Busca el objeto en el sitio B; C, esta
	ld e,000h		;bb8d
busca_en_un_sitio_1:
	call busca_nombre_1		;bb8f
	ret nc			;bb92
	call mismo_adjetivo		;bb93   ; mira que el adjetivo coincida
	pop hl			;bb96
	jr nz,busca_en_un_sitio_1		;bb97
	scf			;bb99
	ret			;bb9a
mismo_adjetivo:		; Mira que el adjetivo coincida; Z, si
	cp (ix+022h)		;bb9b   ; la 34: el primer nombre
	ret nz			;bb9e
	ld a,(0d0e8h)		;bb9f   ; su adjetivo
	cp 0ffh		;bba2
	ret z			;bba4
	inc hl			;bba5
	cp (hl)			;bba6
	ret			;bba7
este_es_el_objeto:		; Apunta en las marcas 51 a 57 el objeto y lo que se sabe de el
	push af			;bba8
	push hl			;bba9
	push de			;bbaa
	ld hl,00000h		;bbab
	ld (0d0fbh),hl		;bbae   ; guarda donde esta el objeto
	ld (0d0fdh),hl		;bbb1   ; guarda si guarda cosas y si se puede poner
	ld e,a			;bbb4
	ld (0d0f8h),a		;bbb5   ; guarda el ultimo objeto
	cp 0ffh		;bbb8
	jr z,este_es_el_objeto_1		;bbba
	ld hl,00103h		;bbbc   ; cuantos objetos hay
	cp (hl)			;bbbf   ; no hay tantos: error
	jr nc,este_es_el_objeto_2		;bbc0
	call ficha_del_peso		;bbc2   ; el peso y las clases del objeto E
	rla			;bbc5   ; el bit 7: se puede poner
	rr (ix+039h)		;bbc6   ; la 57: 128, se puede poner
	rla			;bbca   ; el 6: guarda cosas
	rr (ix+038h)		;bbcb   ; la 56: 128, guarda cosas
	call donde_esta_1		;bbcf
	ld (0d0fbh),a		;bbd2   ; guarda donde esta el objeto
	ex de,hl			;bbd5
	call peso_de_objeto_2		;bbd6
	ld (ix+037h),h		;bbd9   ; la 55: lo que pesa
este_es_el_objeto_1:
	pop de			;bbdc
	pop hl			;bbdd
	pop af			;bbde
	ret			;bbdf
este_es_el_objeto_2:
	pop de			;bbe0
	pop hl			;bbe1
	pop af			;bbe2
	pop af			;bbe3
	ld d,000h		;bbe4
	jp error_d		;bbe6   ; quita lo que haya en la pila y se vuelve con el error D
busca_nombre:		; El objeto siguiente que se llame asi; C, lo hay
	ld b,a			;bbe9
busca_nombre_1:
	ld hl,0d1c5h		;bbea   ; donde esta cada objeto
	ld d,000h		;bbed
	add hl,de			;bbef
busca_nombre_2:
	ld a,(00103h)		;bbf0   ; cuantos objetos hay
	cp e			;bbf3
	ret z			;bbf4
	ld a,b			;bbf5
	inc de			;bbf6
	cp 0ffh		;bbf7
	jr z,busca_nombre_3		;bbf9
	cp (hl)			;bbfb
busca_nombre_3:
	inc hl			;bbfc
	jr nz,busca_nombre_2		;bbfd
	ex (sp),hl			;bbff
	push hl			;bc00
	push de			;bc01
	dec e			;bc02
	ld hl,(0011ah)		;bc03   ; el nombre de cada objeto
	add hl,de			;bc06
	add hl,de			;bc07
	ld a,(hl)			;bc08
	cp 0ffh		;bc09
	pop de			;bc0b
	ret c			;bc0c   ; sin adjetivo, vale
	pop hl			;bc0d
	ex (sp),hl			;bc0e
	jr busca_nombre_2		;bc0f
lista_objetos:		; "Aqui hay...", con comas y una "y" al final
	push bc			;bc11
	ld bc,00000h		;bc12
	push bc			;bc15
	res 7,(ix+035h)		;bc16   ; la 53: como se listan los objetos
	res 4,(ix-003h)		;bc1a   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, con articulo; 5, en minusculas
	set 5,(ix-003h)		;bc1e   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, con articulo; 5, en minusculas
lista_objetos_1:
	ld hl,0d1c5h		;bc22   ; donde esta cada objeto
	add hl,bc			;bc25   ; donde esta el objeto C
	ld a,(hl)			;bc26
	cp 0ffh		;bc27   ; se acabaron
	jr z,uno_de_la_lista_3		;bc29
	cp d			;bc2b   ; es del sitio que se lista?
	jr nz,lista_objetos_4		;bc2c
	ld h,c			;bc2e
	ld l,000h		;bc2f
	ex (sp),hl			;bc31
	push hl			;bc32
	pop af			;bc33
	bit 7,(ix+035h)		;bc34   ; el primero?
	jr nz,lista_objetos_3		;bc38
	set 7,(ix+035h)		;bc3a   ; la 53: como se listan los objetos
	bit 1,(ix-001h)		;bc3e   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	jr z,lista_objetos_2		;bc42   ; "aqui hay", si toca
	ld l,001h		;bc44
	call mensaje_del_sistema		;bc46   ; el mensaje del sistema L
	bit 6,(ix+035h)		;bc49   ; la 53: como se listan los objetos
	call z,salto_de_linea		;bc4d   ; en columna o seguidos
lista_objetos_2:
	ex (sp),hl			;bc50
	ld l,001h		;bc51
	ex (sp),hl			;bc53
	jr lista_objetos_4		;bc54
lista_objetos_3:
	call uno_de_la_lista		;bc56   ; un objeto de la lista, con su coma si toca
lista_objetos_4:
	inc bc			;bc59
	jr lista_objetos_1		;bc5a
uno_de_la_lista:		; Un objeto de la lista, con su coma si toca
	bit 6,(ix+035h)		;bc5c   ; la 53: como se listan los objetos
	jr nz,uno_de_la_lista_1		;bc60
	ld l,a			;bc62
	call sitio_del_objeto_1		;bc63
	jp con_salto_detras		;bc66
uno_de_la_lista_1:
	jr c,uno_de_la_lista_2		;bc69
	push af			;bc6b
	ld l,02eh		;bc6c   ; la coma
	call mensaje_del_sistema		;bc6e   ; el mensaje del sistema L
	pop af			;bc71
uno_de_la_lista_2:
	jp nombre_del_objeto		;bc72   ; escribe el nombre del objeto A cambiando "un" por "el"
uno_de_la_lista_3:
	pop af			;bc75
	pop bc			;bc76
	bit 7,(ix+035h)		;bc77   ; la 53: como se listan los objetos
	jr z,fin_de_la_lista_1		;bc7b
	bit 6,(ix+035h)		;bc7d   ; la 53: como se listan los objetos
	jr z,uno_de_la_lista		;bc81
	jr c,uno_de_la_lista_4		;bc83
	push af			;bc85
	ld l,02fh		;bc86   ; la "y"
	call mensaje_del_sistema		;bc88   ; el mensaje del sistema L
	pop af			;bc8b
	scf			;bc8c
uno_de_la_lista_4:
	call uno_de_la_lista		;bc8d   ; un objeto de la lista, con su coma si toca
fin_de_la_lista:		; El punto final
	ld l,030h		;bc90   ; y el punto
	jp mensaje_del_sistema		;bc92   ; "nada"
fin_de_la_lista_1:
	bit 1,(ix-001h)		;bc95   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	ret nz			;bc99
	ld l,035h		;bc9a
	jp mensaje_del_sistema		;bc9c   ; el mensaje del sistema L
busca_conexion:		; C, la hay: en A, a donde lleva
	ld hl,(00114h)		;bc9f   ; las conexiones
	ld c,a			;bca2
	ld b,000h		;bca3
	add hl,bc			;bca5   ; dos bytes por localidad
	add hl,bc			;bca6
	ld e,(hl)			;bca7
	inc hl			;bca8
	ld d,(hl)			;bca9
	ex de,hl			;bcaa
busca_conexion_1:
	ld a,(hl)			;bcab
	cp 0ffh		;bcac   ; 255: no hay mas
	ret z			;bcae
	cp (ix+021h)		;bcaf   ; es la palabra?
	inc hl			;bcb2   ; la palabra siguiente
	ld a,(hl)			;bcb3
	scf			;bcb4
	ret z			;bcb5
	inc hl			;bcb6
	jr busca_conexion_1		;bcb7

; ----------------------------------------------------------------------
; ===== LEER LO QUE ESCRIBE EL JUGADOR =====
; ----------------------------------------------------------------------
lee_entre_comillas:		; PARSE: lo que se le dice a alguien
	ld hl,(0cffeh)		;bcb9   ; donde empieza lo que va entre comillas
	ld a,l			;bcbc
	or h			;bcbd
	jr z,palabra_a_palabra_2		;bcbe   ; no hay comillas
	ld d,001h		;bcc0
	xor a			;bcc2
	jr marcas_de_la_frase		;bcc3   ; pone a 255 las marcas de la frase
lee_orden:		; Saca de la frase el verbo, los nombres, los adjetivos y lo demas
	bit 2,(ix-001h)		;bcc5   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	jr z,lee_orden_1		;bcc9
	ld hl,(0cffch)		;bccb   ; por donde va la frase
	ld a,(hl)			;bcce
	cp 00dh		;bccf
lee_orden_1:
	push af			;bcd1
	scf			;bcd2
	call z,pide_linea		;bcd3   ; y pide otra linea
	jr nc,marcas_de_la_frase_2		;bcd6
	ld (0cffch),hl		;bcd8   ; guarda por donde va la frase
	pop af			;bcdb
	ld de,00000h		;bcdc
	ld (0cffeh),de		;bcdf   ; guarda donde empieza lo que va entre comillas
marcas_de_la_frase:		; Pone a 255 las marcas de la frase
	ld (ix-002h),d		;bce3   ; la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio
	ld de,0ffffh		;bce6
	ld a,e			;bce9
	jr nz,marcas_de_la_frase_1		;bcea
	ld (0d0e6h),a		;bcec   ; guarda el verbo
	ld (0d0e9h),a		;bcef   ; guarda el adverbio
marcas_de_la_frase_1:
	ld (0d0e7h),de		;bcf2   ; el nombre y su adjetivo
	ld (0d0f0h),de		;bcf6   ; el segundo y el suyo
	ld (0d0f2h),a		;bcfa   ; guarda su adjetivo
	jr palabra_a_palabra_1		;bcfd
marcas_de_la_frase_2:
	pop af			;bcff
	jr palabra_a_palabra_2		;bd00
palabra_a_palabra:
	inc hl			;bd02
palabra_a_palabra_1:
	call salta_espacios		;bd03   ; salta los espacios
	cp 022h		;bd06   ; una comilla: lo que sigue es para otro
	jr z,palabra_a_palabra_2		;bd08
	call es_letra_1		;bd0a
	jr c,palabra_a_palabra_4		;bd0d
	cp 00dh		;bd0f   ; el final de la linea
	jr nz,palabra_a_palabra		;bd11
	bit 2,(ix-001h)		;bd13   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	jr z,palabra_a_palabra_2		;bd17
	res 2,(ix-001h)		;bd19   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	jr lee_orden		;bd1d
palabra_a_palabra_2:
	res 2,(ix-001h)		;bd1f   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	scf			;bd23
	ret			;bd24
palabra_a_palabra_3:
	pop hl			;bd25
palabra_a_palabra_4:
	call busca_palabra		;bd26   ; las cinco primeras letras, en el vocabulario
	or a			;bd29
	jp nz,clase_de_palabra		;bd2a
palabra_a_palabra_5:
	call es_letra		;bd2d   ; C, es una letra
	jr c,palabra_a_palabra_4		;bd30
	cp 022h		;bd32
	jr nz,fin_de_frase		;bd34
	bit 0,(ix-002h)		;bd36   ; la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio
	jr nz,fin_de_frase		;bd3a
	ld de,(0cffeh)		;bd3c   ; lo que va entre comillas
	ld a,d			;bd40
	or e			;bd41
	jr nz,palabra_a_palabra_2		;bd42
	inc hl			;bd44
	ld (0cffeh),hl		;bd45   ; guarda donde empieza lo que va entre comillas
palabra_a_palabra_6:
	ld a,(hl)			;bd48
	cp 00dh		;bd49
	jr z,palabra_a_palabra_2		;bd4b
	inc hl			;bd4d
	cp 022h		;bd4e   ; la segunda comilla
	jr nz,palabra_a_palabra_6		;bd50
	call salta_espacios		;bd52   ; salta los espacios
	jr palabra_a_palabra_5		;bd55
fin_de_frase:
	set 2,(ix-001h)		;bd57   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	bit 0,(ix-002h)		;bd5b   ; la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio
	jr nz,fin_de_frase_1		;bd5f
	ld (0cffch),hl		;bd61   ; guarda por donde va la frase
	jr fin_de_frase_2		;bd64
fin_de_frase_1:
	ld (0cffeh),hl		;bd66   ; guarda donde empieza lo que va entre comillas
fin_de_frase_2:
	ld a,(hl)			;bd69
	cp 00dh		;bd6a
	jr nz,fin_de_frase_3		;bd6c   ; no hay mas ordenes
	res 2,(ix-001h)		;bd6e   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
fin_de_frase_3:
	bit 1,(ix-002h)		;bd72   ; la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio
	jr nz,guarda_el_pronombre		;bd76
	ld a,(0d0e7h)		;bd78   ; el primer nombre
	cp 0ffh		;bd7b
	jr z,palabra_a_palabra_2		;bd7d
	cp 014h		;bd7f   ; de la 20 en adelante no valen como verbo
	ret nc			;bd81
	ld (0d0e6h),a		;bd82   ; guarda el verbo
	or a			;bd85
	ret			;bd86
guarda_el_pronombre:
	bit 5,(ix-002h)		;bd87   ; la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio
	jr nz,guarda_el_pronombre_1		;bd8b
	ld a,0ffh		;bd8d
	ld (0d0e9h),a		;bd8f   ; guarda el adverbio
guarda_el_pronombre_1:
	ld de,(0d0f1h)		;bd92   ; el segundo nombre
	call guarda_el_pronombre_2		;bd96
	ld de,(0d0e7h)		;bd99   ; el del segundo nombre
guarda_el_pronombre_2:
	ld a,e			;bd9d
	cp 0ffh		;bd9e
	jr z,guarda_el_pronombre_3		;bda0
	cp 032h		;bda2   ; los nombres de menos de 50 no cuentan para el pronombre
	jr c,guarda_el_pronombre_3		;bda4
	ld (0d0f3h),de		;bda6   ; el pronombre sera este
guarda_el_pronombre_3:
	xor a			;bdaa
	ret			;bdab
clase_de_palabra:		; Que hacer segun sea verbo, adverbio, nombre...
	ld e,a			;bdac
	ld a,(bc)			;bdad
	cp 005h		;bdae   ; 5: conjuncion, se acaba la frase
	jr z,fin_de_frase		;bdb0
	or a			;bdb2
	jr nz,es_adverbio		;bdb3
	bit 1,(ix-002h)		;bdb5   ; la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio
	jp nz,palabra_a_palabra_4		;bdb9
	ld (ix+021h),e		;bdbc   ; la marca 33: el verbo
	set 1,(ix-002h)		;bdbf   ; la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio
acaba_en_lo:		; Los verbos que acaban en LO, LA, LOS o LAS llevan dentro el nombre de antes
	push hl			;bdc3
	ld hl,(0d007h)		;bdc4   ; donde acaba la palabra
	dec hl			;bdc7
	ld a,(hl)			;bdc8
	cp 053h		;bdc9   ; la "s" del plural
	jr nz,acaba_en_lo_1		;bdcb
	dec hl			;bdcd
	ld a,(hl)			;bdce
acaba_en_lo_1:
	cp 041h		;bdcf   ; "a" u "o"
	jr z,acaba_en_lo_2		;bdd1
	cp 04fh		;bdd3
	jr nz,acaba_en_lo_3		;bdd5
acaba_en_lo_2:
	dec hl			;bdd7
	ld a,(hl)			;bdd8
	cp 04ch		;bdd9   ; y una "l" delante
	ld a,006h		;bddb   ; y se lee otra vez, como nombre
acaba_en_lo_3:
	pop hl			;bddd
	jr z,es_nombre		;bdde
	jp palabra_a_palabra_4		;bde0
es_adverbio:
	cp 001h		;bde3
	jr nz,es_preposicion		;bde5
	bit 5,(ix-002h)		;bde7   ; la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio
	jp nz,palabra_a_palabra_4		;bdeb
	ld (ix+024h),e		;bdee   ; la 36: el adverbio
	set 5,(ix-002h)		;bdf1   ; la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio
	jp palabra_a_palabra_4		;bdf5
es_preposicion:
	cp 004h		;bdf8
	jr nz,es_nombre		;bdfa
	ld a,(0d0f0h)		;bdfc   ; solo cuenta la primera
	cp 0ffh		;bdff
	jp nz,palabra_a_palabra_4		;be01
	ld (ix+02bh),e		;be04   ; la 43: la preposicion
	jp palabra_a_palabra_4		;be07
es_nombre:
	push hl			;be0a
	ld hl,0d0c3h		;be0b   ; el estado de la frase
	bit 2,(hl)		;be0e
	jr nz,es_nombre_3		;be10
	cp 003h		;be12   ; adjetivo
	jr z,es_nombre_2		;be14
	cp 002h		;be16   ; nombre
	jr z,es_nombre_1		;be18
	ld a,(0d0f3h)		;be1a   ; pronombre
	cp 0ffh		;be1d
	jr z,es_nombre_2		;be1f
	ld e,a			;be21
	ld a,(0d0f4h)		;be22   ; su adjetivo
	ld (0d0e8h),a		;be25   ; guarda su adjetivo
	set 6,(hl)		;be28
es_nombre_1:
	ld a,e			;be2a
	ld (0d0e7h),a		;be2b   ; el nombre
	set 2,(hl)		;be2e
es_nombre_2:
	jp palabra_a_palabra_3		;be30
es_nombre_3:
	bit 6,(hl)		;be33
	jr nz,segundo_nombre		;be35
	set 6,(hl)		;be37
	cp 003h		;be39
	jr nz,segundo_nombre		;be3b
	ld (ix+023h),e		;be3d   ; la 35: su adjetivo
	jr es_nombre_2		;be40
segundo_nombre:
	bit 3,(hl)		;be42
	jr nz,segundo_nombre_2		;be44
	cp 003h		;be46
	jr z,es_nombre_2		;be48
	cp 002h		;be4a
	jr z,segundo_nombre_1		;be4c
	ld a,(0d0f3h)		;be4e   ; el pronombre
	cp 0ffh		;be51
	jr z,es_nombre_2		;be53
	ld e,a			;be55
	ld a,(0d0f4h)		;be56   ; su adjetivo
	ld (0d0f2h),a		;be59   ; guarda su adjetivo
	set 7,(hl)		;be5c
segundo_nombre_1:
	ld a,e			;be5e
	ld (0d0f1h),a		;be5f   ; y el segundo
	set 3,(hl)		;be62
	jr es_nombre_2		;be64
segundo_nombre_2:
	bit 7,(hl)		;be66
	jr nz,es_nombre_2		;be68
	set 7,(hl)		;be6a
	cp 003h		;be6c
	jr nz,es_nombre_2		;be6e
	ld (ix+02dh),e		;be70   ; la 45: su adjetivo
	jr es_nombre_2		;be73
busca_palabra:		; Las cinco primeras letras, en el vocabulario
	ld a,0dfh		;be75
	ld de,0cfcah		;be77   ; donde se junta
	ld b,005h		;be7a   ; cinco letras
busca_palabra_1:
	dec de			;be7c
	ld (de),a			;be7d
	djnz busca_palabra_1		;be7e
	ld b,005h		;be80
busca_palabra_2:
	call es_letra		;be82   ; de cinco en cinco
	jr nc,busca_palabra_4		;be85
	cpl			;be87   ; con los bits al reves, como el vocabulario
	ld (de),a			;be88
	inc de			;be89
	inc hl			;be8a
	djnz busca_palabra_2		;be8b
busca_palabra_3:
	call es_letra		;be8d   ; C, es una letra
	inc hl			;be90   ; las demas letras se saltan
	jr c,busca_palabra_3		;be91
	dec hl			;be93
busca_palabra_4:
	ld (0d007h),hl		;be94   ; guarda donde acaba la palabra
	call salta_espacios		;be97   ; salta los espacios
	ld bc,(00116h)		;be9a   ; el vocabulario
	push hl			;be9e
busca_palabra_5:
	ld hl,0cfc5h		;be9f   ; las cinco letras de la palabra
	res 5,(ix-001h)		;bea2   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
compara_palabra:
	ld d,005h		;bea6
compara_palabra_1:
	ld a,(bc)			;bea8
	or a			;bea9
	jr nz,compara_palabra_2		;beaa   ; un cero: no esta
	pop hl			;beac
	ret			;bead
compara_palabra_2:
	cp (hl)			;beae
	jr z,compara_palabra_3		;beaf
	set 5,(ix-001h)		;beb1   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
compara_palabra_3:
	inc bc			;beb5
	inc hl			;beb6
	dec d			;beb7
	jr nz,compara_palabra_1		;beb8
	bit 5,(ix-001h)		;beba   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	jr nz,compara_palabra_4		;bebe   ; no es esta: a la siguiente
	ld a,(bc)			;bec0
	inc bc			;bec1
	pop hl			;bec2
	ret			;bec3
compara_palabra_4:
	inc bc			;bec4
	inc bc			;bec5
	jr busca_palabra_5		;bec6
salta_espacios:		; Salta los espacios
	ld a,(hl)			;bec8
	cp 020h		;bec9
	ret nz			;becb
	inc hl			;becc
	jr salta_espacios		;becd
es_letra:		; C, es una letra
	ld a,(hl)			;becf   ; letras, cifras y las del espaniol
es_letra_1:
	call es_cifra		;bed0   ; NC, es una cifra
	ccf			;bed3
	ret c			;bed4
	cp 015h		;bed5   ; las letras con acento, de la 16 a la 31
	ccf			;bed7
	ret nc			;bed8
	cp 020h		;bed9
	ret c			;bedb
	cp 041h		;bedc   ; de la A
	ccf			;bede
	ret nc			;bedf
	cp 05bh		;bee0   ; a la Z
	ret			;bee2
es_cifra:		; NC, es una cifra
	cp 030h		;bee3   ; del 0
	ret c			;bee5
	cp 03ah		;bee6   ; al 9
	ccf			;bee8
	ret			;bee9

; ----------------------------------------------------------------------
; ===== ESCRIBIR =====
; ----------------------------------------------------------------------
nombre_del_objeto:		; Escribe el nombre del objeto A cambiando "un" por "el"
	push hl			;beea
	ld hl,00103h		;beeb   ; hay tantos?
	cp (hl)			;beee
	jr nc,letra_del_nombre_2		;beef
	call sitio_del_objeto		;bef1   ; el nombre del objeto L
nombre_del_objeto_1:
	call letra_del_nombre		;bef4   ; las dos primeras letras se saltan
	jr z,nombre_del_objeto_1		;bef7
	bit 4,(ix-003h)		;bef9   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, con articulo; 5, en minusculas
	jr nz,nombre_del_objeto_2		;befd
	and 0dfh		;beff
	jr un_por_el_2		;bf01
nombre_del_objeto_2:
	cp 0aah		;bf03   ; "U"
	jr z,nombre_del_objeto_3		;bf05
	cp 08ah		;bf07   ; "u"
	jr nz,un_por_el_2		;bf09
nombre_del_objeto_3:
	call letra_del_nombre		;bf0b   ; y la "n"
	call letra_del_nombre		;bf0e   ; la letra siguiente del nombre
	jr nz,un_por_el		;bf11
	push af			;bf13
	ld a,065h		;bf14   ; "el"
	call letra_quiza_mayuscula		;bf16   ; escribe la letra, en mayuscula si toca
	ld a,06ch		;bf19
	call escribe_letra		;bf1b   ; la letra A
	jr un_por_el_1		;bf1e
letra_quiza_mayuscula:		; Escribe la letra, en mayuscula si toca
	bit 5,(ix-003h)		;bf20   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, con articulo; 5, en minusculas
	jr nz,letra_quiza_mayuscula_1		;bf24
	and 0dfh		;bf26
letra_quiza_mayuscula_1:
	jp escribe_letra		;bf28   ; la letra A
un_por_el:
	push af			;bf2b
	ld a,06ch		;bf2c   ; "la"
	call letra_quiza_mayuscula		;bf2e   ; escribe la letra, en mayuscula si toca
un_por_el_1:
	pop af			;bf31   ; la letra de antes
un_por_el_2:
	cpl			;bf32
	call escribe_letra		;bf33   ; la letra A
	call letra_del_nombre		;bf36   ; la letra siguiente del nombre
	jr un_por_el_2		;bf39
letra_del_nombre:		; La letra siguiente del nombre; Z, un espacio
	ld a,(hl)			;bf3b
	cp 0f5h		;bf3c   ; el final
	jr z,letra_del_nombre_1		;bf3e
	cp 0d1h		;bf40   ; o un punto
	jr z,letra_del_nombre_1		;bf42
	inc hl			;bf44
	cp 0dfh		;bf45
	ret			;bf47
letra_del_nombre_1:
	pop hl			;bf48
letra_del_nombre_2:
	pop hl			;bf49
	ret			;bf4a
sitio_del_proceso:		; Donde empieza el proceso A
	ld l,a			;bf4b
	push de			;bf4c
	ld de,(0010ah)		;bf4d   ; los procesos
	jr lee_de_la_tabla		;bf51   ; la direccion L de la tabla DE
sitio_del_objeto:		; El nombre del objeto L
	ld l,a			;bf53
sitio_del_objeto_1:
	push de			;bf54
	ld de,(0010ch)		;bf55   ; los nombres de los objetos
	jr lee_de_la_tabla		;bf59   ; la direccion L de la tabla DE
sitio_del_sistema:		; El mensaje del sistema L
	push de			;bf5b
	ld de,(00112h)		;bf5c   ; los mensajes del sistema
lee_de_la_tabla:		; La direccion L de la tabla DE
	ld h,000h		;bf60
	add hl,hl			;bf62
	add hl,de			;bf63
	ld e,(hl)			;bf64
	inc hl			;bf65
	ld d,(hl)			;bf66
	ex de,hl			;bf67
	pop de			;bf68
	ret			;bf69
al_azar:		; Un numero de 1 a 100 en H
	push af			;bf6a
	push bc			;bf6b
al_azar_1:
	ld bc,00865h		;bf6c   ; por 101
	ld hl,00000h		;bf6f
	ld de,(0d0a9h)		;bf72   ; la semilla
	inc e			;bf76
	ld d,h			;bf77
al_azar_2:
	srl c		;bf78
	jr nc,al_azar_3		;bf7a
	add hl,de			;bf7c
al_azar_3:
	sla e		;bf7d
	rl d		;bf7f
	djnz al_azar_2		;bf81
	ld (0d0a9h),hl		;bf83   ; guarda la semilla del azar
	ld a,h			;bf86
	or a			;bf87   ; hasta que no sea cero
	jr z,al_azar_1		;bf88
	pop bc			;bf8a
	pop af			;bf8b
	ret			;bf8c
escribe_byte:		; El numero E
	ld d,000h		;bf8d
escribe_numero:		; El numero DE
	push hl			;bf8f
	push de			;bf90
	res 1,(ix-003h)		;bf91   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, con articulo; 5, en minusculas
	ex de,hl			;bf95
	ld de,02710h		;bf96   ; de diez mil en diez mil
	call una_cifra		;bf99   ; una cifra
	ld de,003e8h		;bf9c
	call una_cifra		;bf9f   ; una cifra
	ld de,00064h		;bfa2
	call una_cifra		;bfa5   ; una cifra
	ld de,0000ah		;bfa8
	call una_cifra		;bfab   ; una cifra
	ld a,l			;bfae   ; la ultima, siempre
	add a,030h		;bfaf
	call escribe_letra		;bfb1   ; la letra A
	pop de			;bfb4
	pop hl			;bfb5
	ret			;bfb6
una_cifra:		; Una cifra: las veces que cabe DE
	xor a			;bfb7
una_cifra_1:
	inc a			;bfb8
	or a			;bfb9
	sbc hl,de		;bfba
	jr nc,una_cifra_1		;bfbc
	add hl,de			;bfbe   ; lo que sobra
	dec a			;bfbf   ; uno de mas
	jr nz,una_cifra_2		;bfc0
	bit 1,(ix-003h)		;bfc2   ; los ceros de delante no se escriben
	ret z			;bfc6
una_cifra_2:
	set 1,(ix-003h)		;bfc7   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, con articulo; 5, en minusculas
	add a,030h		;bfcb
	jp escribe_letra		;bfcd   ; la letra A

; ----------------------------------------------------------------------
; DATOS sin_uso_2: Un trozo de codigo al que nadie salta
;   0xbfd0..0xbfd5  (5 bytes)
DATA_sin_uso_2:
	defb 0cdh,05bh,0bfh,018h,005h	; bfd0

; ======================================================================
; CODIGO 0xbfd5..0xc100  (299 bytes)
; ======================================================================


mensaje_del_sistema:		; El mensaje del sistema L
	call sitio_del_sistema		;bfd5   ; el mensaje del sistema L
	jr escribe_texto		;bfd8   ; el texto de HL
con_salto_detras:
	set 6,(ix-001h)		;bfda   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
escribe_texto:		; El texto de HL: al reves de bits; el "_" y la "@" se cambian por el objeto
	ld a,(hl)			;bfde
	cpl			;bfdf
	cp 00ah		;bfe0   ; el final
	jr z,fin_del_texto		;bfe2
	set 5,(ix-003h)		;bfe4   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, con articulo; 5, en minusculas
	cp (ix-006h)		;bfe8   ; el "_": el objeto, en minusculas
	jr z,escribe_texto_1		;bfeb
	cp 040h		;bfed   ; la "@": en mayusculas
	jr nz,escribe_texto_2		;bfef
	res 5,(ix-003h)		;bff1   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, con articulo; 5, en minusculas
escribe_texto_1:
	set 4,(ix-003h)		;bff5   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, con articulo; 5, en minusculas
	ld a,(0d0f8h)		;bff9   ; el ultimo objeto
	call nombre_del_objeto		;bffc   ; escribe el nombre del objeto A cambiando "un" por "el"
	jr letra_siguiente		;bfff
escribe_texto_2:
	call escribe_letra		;c001   ; la letra A
letra_siguiente:
	inc hl			;c004
	jr escribe_texto		;c005
fin_del_texto:
	bit 6,(ix-001h)		;c007   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	ret z			;c00b
	res 6,(ix-001h)		;c00c   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	jp salto_de_linea		;c010   ; escribe un salto de linea

; ----------------------------------------------------------------------
; ===== PEDIR UNA LINEA =====
; ----------------------------------------------------------------------
pide_linea:		; Con uno de los cuatro mensajes de peticion, al azar
	res 4,(ix-002h)		;c013   ; la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio
	ld a,(0d0efh)		;c017   ; que mensaje pide la orden
	or a			;c01a
	jr z,pide_linea_1		;c01b
	ld l,a			;c01d
	ld a,(00106h)		;c01e   ; cuantos mensajes del sistema hay
	cp l			;c021
	jr z,pide_linea_1		;c022
	jr nc,edita_linea_1		;c024
pide_linea_1:
	call al_azar		;c026   ; un numero de 1 a 100 en H
	ld a,h			;c029
	ld l,002h		;c02a
	cp 01eh		;c02c   ; tres de cada diez, el primero
	jr c,edita_linea_1		;c02e
	inc l			;c030
	cp 03ch		;c031   ; tres de cada diez, el segundo
	jr c,edita_linea_1		;c033
	inc l			;c035
	cp 05ah		;c036   ; tres de cada diez, el tercero
	jr c,edita_linea_1		;c038
	inc l			;c03a   ; y uno de cada diez, el cuarto
	jr edita_linea_1		;c03b
edita_linea:		; Pide una linea al jugador, con el mensaje L
	res 2,(ix-001h)		;c03d   ; el estado: bit 0, numero de error; 1, listar un sitio; 2, sigue la misma linea; 4, se ha hecho algo; 5, palabra distinta; 6, salto detras
	set 4,(ix-002h)		;c041   ; la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio
	ld (ix-007h),00ch		;c045   ; las letras que caben en la linea
edita_linea_1:
	push hl			;c049
	ld a,(0d0abh)		;c04a   ; la ventana puesta
	ld (0cffbh),a		;c04d   ; la ventana de antes
	ld a,(0d0eeh)		;c050   ; la ventana donde se escribe
	and 007h		;c053
	call nz,pon_ventana		;c055   ; la ventana donde se escribe
	pop hl			;c058
	call mensaje_del_sistema		;c059   ; el mensaje del sistema L
	call suelta_la_palabra		;c05c   ; escribe la palabra que estaba esperando
	res 6,(ix-00ah)		;c05f   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	res 3,(ix-003h)		;c063   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, con articulo; 5, en minusculas
	ld a,080h		;c067
	ld (0d0b3h),a		;c069   ; guarda las lineas que quedan para el (mas...)
	ld l,021h		;c06c
	call mensaje_del_sistema		;c06e   ; el mensaje del sistema L
	call cuanto_cabe		;c071   ; las letras que caben en lo que queda de ventana
	call cursor_visible		;c074   ; enseniar el cursor
	ld a,(0d0b9h)		;c077   ; la columna del cursor
	ld (0cffah),a		;c07a   ; guarda la columna donde empieza la linea
	bit 4,(ix-002h)		;c07d   ; la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio
	jr nz,edita_linea_2		;c081
	ld a,(0d0f6h)		;c083   ; como se cuenta el tiempo
	rlca			;c086
	jr nc,edita_linea_2		;c087
	rlca			;c089
	jr nc,edita_linea_2		;c08a   ; sigue la linea que quedo a medias?
	rlca			;c08c
	jr nc,edita_linea_2		;c08d
	ld hl,0cf31h		;c08f   ; la linea que escribe el jugador
	call escribe_el_resto		;c092   ; escribe lo que queda de linea desde HL
	call vuelve_atras		;c095   ; lleva el cursor a su sitio
	jr espera_tecla_1		;c098
edita_linea_2:
	xor a			;c09a
	ld (0cfach),a		;c09b   ; ninguna letra
	ld hl,0cf31h		;c09e   ; la linea que escribe el jugador
	ld a,00dh		;c0a1
	ld (hl),a			;c0a3
	ld (0cfaah),hl		;c0a4   ; guarda donde esta el cursor en la linea
	jr espera_tecla_1		;c0a7
espera_tecla:
	bit 0,(ix+031h)		;c0a9   ; la 49: como se cuenta
	jr nz,mira_tecla		;c0ad
espera_tecla_1:
	bit 4,(ix-002h)		;c0af   ; la frase: bit 0, a otro personaje; 1, hay verbo; 2 y 3, los dos nombres; 4, solo una linea; 5, adverbio
	jr nz,mira_tecla		;c0b3
	ld a,(0d0f5h)		;c0b5   ; el tiempo para escribir
	or a			;c0b8
	jr z,mira_tecla		;c0b9   ; sin tiempo
	call lee_tecla_o_tiempo		;c0bb
	jr c,mira_tecla_1		;c0be
	ld hl,(0cfaah)		;c0c0   ; donde esta el cursor en la linea
	call escribe_el_resto		;c0c3   ; escribe lo que queda de linea desde HL
	call cuantas_lineas		;c0c6   ; las lineas que ocupa lo escrito
	ld a,(0d0f6h)		;c0c9   ; como se cuenta el tiempo
	or 0c0h		;c0cc
	jp linea_acabada_1		;c0ce   ; se acabo el tiempo
mira_tecla:
	call lee_tecla		;c0d1   ; espera una tecla
mira_tecla_1:
	cp 008h		;c0d4   ; borrar
	jp z,borra_letra		;c0d6
	cp 01dh		;c0d9   ; cursor a la izquierda
	jp z,cursor_izquierda		;c0db
	cp 01ch		;c0de   ; y a la derecha
	jp z,cursor_derecha		;c0e0
	cp 00dh		;c0e3   ; RETURN
	jr nz,mira_tecla_2		;c0e5
	ld a,(0cfach)		;c0e7   ; cuantas letras lleva
	or a			;c0ea
	jp nz,linea_acabada		;c0eb
	jp espera_tecla		;c0ee
mira_tecla_2:
	ld e,a			;c0f1
	ld hl,0c100h		;c0f2
mira_tecla_3:
	ld a,(hl)			;c0f5   ; busca la tecla en la tabla
	inc hl			;c0f6
	or a			;c0f7
	jr z,$+29		;c0f8
	cp e			;c0fa   ; es esa?
	jr z,$+25		;c0fb   ; mete la letra E donde esta el cursor
	inc hl			;c0fd
	jr mira_tecla_3		;c0fe

; ----------------------------------------------------------------------
; DATOS letras_espaniolas: Las letras con acento: la del MSX y la del juego
;   0xc100..0xc114  (20 bytes)
DATA_letras_espaniolas:
	defb 0a4h,01ah	; c100
	defb 0a5h,01bh	; c102
	defb 0a0h,015h	; c104
	defb 082h,016h	; c106
	defb 0a1h,017h	; c108
	defb 0a2h,018h	; c10a
	defb 0a3h,019h	; c10c
	defb 0b7h,01eh	; c10e
	defb 0b6h,01fh	; c110
	defb 000h,000h	; c112

; ======================================================================
; CODIGO 0xc114..0xc699  (1413 bytes)
; ======================================================================


mete_letra:		; Mete la letra E donde esta el cursor
	ld e,(hl)			;c114   ; la del juego
mete_letra_1:
	ld a,(0cfach)		;c115   ; cuantas letras lleva
	cp (ix-007h)		;c118   ; ya no caben mas
	jp z,espera_tecla		;c11b
	ld a,e			;c11e
	cp 011h		;c11f   ; de la 17
	jp c,espera_tecla		;c121
	cp 05bh		;c124   ; a la Z
	jr c,mete_letra_2		;c126
	cp 061h		;c128   ; de la a
	jp c,espera_tecla		;c12a
	cp 07bh		;c12d   ; a la z
	jp nc,espera_tecla		;c12f
mete_letra_2:
	ld hl,(0cfaah)		;c132   ; donde esta el cursor en la linea
	push hl			;c135
	ld a,00dh		;c136
	ld b,0ffh		;c138
	cpir		;c13a
	pop bc			;c13c
	ld a,e			;c13d
	push hl			;c13e
	pop de			;c13f
	or a			;c140
	sbc hl,bc		;c141
	push hl			;c143
	pop bc			;c144
	push de			;c145
	pop hl			;c146
	dec hl			;c147
	lddr		;c148   ; hace sitio
	ld hl,0cfach		;c14a   ; una letra mas
	inc (hl)			;c14d
	ld hl,(0cfaah)		;c14e   ; donde esta el cursor en la linea
	ld (hl),a			;c151
	inc hl			;c152
	ld (0cfaah),hl		;c153   ; guarda donde esta el cursor en la linea
	dec hl			;c156
	call escribe_el_resto		;c157   ; escribe lo que queda de linea desde HL
	call vuelve_atras		;c15a   ; lleva el cursor a su sitio
	jp espera_tecla		;c15d
linea_acabada:
	ld hl,(0cfaah)		;c160   ; donde esta el cursor en la linea
	call escribe_el_resto		;c163   ; escribe lo que queda de linea desde HL
	call cuantas_lineas		;c166   ; las lineas que ocupa lo escrito
	call salto_de_linea		;c169   ; escribe un salto de linea
	ld a,(0d0f6h)		;c16c   ; como se cuenta el tiempo
	and 03fh		;c16f
	scf			;c171
linea_acabada_1:
	ld (0d0f6h),a		;c172   ; guarda como se cuenta el tiempo
	push af			;c175
	call cursor_oculto		;c176   ; esconder el cursor
	bit 3,(ix+031h)		;c179   ; la 49: como se cuenta
	call nz,limpia_ventana		;c17d   ; borra la ventana y lleva el cursor arriba
	set 6,(ix-00ah)		;c180   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	ld a,(0cffbh)		;c184   ; la ventana de antes
	call pon_ventana		;c187   ; la ventana A
	pop af			;c18a
	push af			;c18b
	jr nc,linea_acabada_7		;c18c
	bit 4,(ix+031h)		;c18e   ; la 49: como se cuenta
	ld l,021h		;c192
	call nz,mensaje_del_sistema		;c194   ; el mensaje del sistema L
	ld hl,0cf31h		;c197   ; la linea que escribe el jugador
linea_acabada_2:
	ld a,(hl)			;c19a
	cp 00dh		;c19b
	jr z,linea_acabada_6		;c19d
	push af			;c19f
	bit 4,(ix+031h)		;c1a0   ; la 49: como se cuenta
	call nz,escribe_letra		;c1a4   ; la letra A
	pop af			;c1a7
	cp 01ah		;c1a8   ; las cinco vocales con acento
	jr c,linea_acabada_3		;c1aa
	cp 020h		;c1ac   ; las letras con acento, en mayuscula
	jr nc,linea_acabada_3		;c1ae
	or 001h		;c1b0
	jr linea_acabada_4		;c1b2
linea_acabada_3:
	cp 061h		;c1b4
	jr c,linea_acabada_5		;c1b6
	cp 07bh		;c1b8
	jr nc,linea_acabada_5		;c1ba
	and 0dfh		;c1bc   ; a mayusculas
linea_acabada_4:
	ld (hl),a			;c1be
linea_acabada_5:
	inc hl			;c1bf
	jr linea_acabada_2		;c1c0
linea_acabada_6:
	bit 4,(ix+031h)		;c1c2   ; la 49: como se cuenta
	call nz,salto_de_linea		;c1c6   ; escribe un salto de linea
linea_acabada_7:
	pop af			;c1c9
	ld (ix-007h),078h		;c1ca   ; las letras que caben en la linea
	ld hl,0cf31h		;c1ce   ; la linea que escribe el jugador
	ret			;c1d1
cursor_izquierda:
	ld de,(0cfaah)		;c1d2   ; donde esta el cursor en la linea
	ld hl,0cf31h		;c1d6   ; la linea que escribe el jugador
	or a			;c1d9
	sbc hl,de		;c1da
	jr z,cursor_izquierda_1		;c1dc
	dec de			;c1de
	ld (0cfaah),de		;c1df   ; el cursor, una menos
	ld a,008h		;c1e3
	call pinta_letra		;c1e5   ; pinta la letra A, o hace el salto o el borrado
cursor_izquierda_1:
	jp espera_tecla		;c1e8
cursor_derecha:
	ld hl,(0cfaah)		;c1eb   ; donde esta el cursor en la linea
	ld a,(hl)			;c1ee
	cp 00dh		;c1ef
	jr z,cursor_izquierda_1		;c1f1
	inc hl			;c1f3
	ld (0cfaah),hl		;c1f4   ; una mas
	call pinta_letra		;c1f7   ; pinta la letra A, o hace el salto o el borrado
	jr cursor_izquierda_1		;c1fa
borra_letra:
	ld de,(0cfaah)		;c1fc   ; donde esta el cursor en la linea
	ld hl,0cf31h		;c200   ; la linea que escribe el jugador
	or a			;c203
	sbc hl,de		;c204
	jr z,cursor_izquierda_1		;c206
	push de			;c208
	pop hl			;c209
	ld a,00dh		;c20a   ; hasta el final de la linea
	ld b,0ffh		;c20c
	cpir		;c20e
	or a			;c210
	sbc hl,de		;c211
	push hl			;c213
	pop bc			;c214
	push de			;c215
	pop hl			;c216
	dec de			;c217
	ldir		;c218   ; junta lo de detras
	ld a,008h		;c21a
	call pinta_letra		;c21c   ; pinta la letra A, o hace el salto o el borrado
	ld hl,0cfach		;c21f   ; cuantas letras lleva
	dec (hl)			;c222
	ld hl,(0cfaah)		;c223   ; donde esta el cursor en la linea
	dec hl			;c226
	ld (0cfaah),hl		;c227   ; guarda donde esta el cursor en la linea
	call escribe_el_resto		;c22a   ; escribe lo que queda de linea desde HL
	push hl			;c22d
	ld a,020h		;c22e   ; un espacio donde estaba la ultima
	call pinta_letra		;c230   ; pinta la letra A, o hace el salto o el borrado
	pop hl			;c233
	inc hl			;c234
	call vuelve_atras		;c235   ; lleva el cursor a su sitio
	jp espera_tecla		;c238
escribe_el_resto:		; Escribe lo que queda de linea desde HL
	call cursor_oculto		;c23b   ; esconder el cursor
escribe_el_resto_1:
	ld a,(hl)			;c23e
	cp 00dh		;c23f
	jp z,cursor_visible		;c241
	call pinta_letra		;c244   ; pinta la letra A, o hace el salto o el borrado
	inc hl			;c247
	jr escribe_el_resto_1		;c248
vuelve_atras:		; Lleva el cursor a su sitio
	ld de,(0cfaah)		;c24a   ; donde esta el cursor en la linea
	xor a			;c24e
	sbc hl,de		;c24f
	ret z			;c251
	call cursor_oculto		;c252   ; esconder el cursor
	ld b,l			;c255
vuelve_atras_1:
	ld a,008h		;c256
	call pinta_letra		;c258   ; pinta la letra A, o hace el salto o el borrado
	djnz vuelve_atras_1		;c25b
	jp cursor_visible		;c25d   ; enseniar el cursor
cuantas_lineas:		; Las lineas que ocupa lo escrito
	ld de,0cf31h		;c260   ; la linea que escribe el jugador
	or a			;c263
	sbc hl,de		;c264
	ld a,(0cffah)		;c266   ; la columna donde empieza la linea
	add a,l			;c269
	sub (ix-00dh)		;c26a   ; la primera columna
	ld l,(ix-00fh)		;c26d   ; las filas
cuantas_lineas_1:
	sub (ix-010h)		;c270   ; las columnas
	jr c,cuantas_lineas_2		;c273
	dec l			;c275
	jr nz,cuantas_lineas_1		;c276
	ld l,(ix-00fh)		;c278   ; las filas
cuantas_lineas_2:
	ld a,l			;c27b
	ld (0d0b3h),a		;c27c   ; guarda las lineas que quedan para el (mas...)
	ret			;c27f
cuanto_cabe:		; Las letras que caben en lo que queda de ventana
	ld de,(0d0b5h)		;c280   ; las columnas de la ventana
	ld d,000h		;c284
	ld h,d			;c286
	ld l,d			;c287
	ld bc,(0d0b5h)		;c288   ; las columnas de la ventana
	inc b			;c28c
cuanto_cabe_1:
	add hl,de			;c28d   ; columnas por filas
	djnz cuanto_cabe_1		;c28e
	ld a,(0d0b8h)		;c290   ; la primera columna
	inc a			;c293
	sub (ix-00dh)		;c294   ; la primera columna
	ld e,a			;c297
	or a			;c298
	sbc hl,de		;c299
	ld e,(ix-007h)		;c29b   ; las letras que caben en la linea
	push hl			;c29e
	or a			;c29f
	sbc hl,de		;c2a0
	pop hl			;c2a2
	ret nc			;c2a3
	ld (ix-007h),l		;c2a4   ; las letras que caben en la linea
	ret			;c2a7
pulsa_una_tecla:
	call suelta_la_palabra		;c2a8   ; escribe la palabra que estaba esperando
	ld l,010h		;c2ab
	call mensaje_del_sistema		;c2ad   ; el mensaje del sistema L
	call suelta_la_palabra		;c2b0   ; escribe la palabra que estaba esperando
	ld a,(0d0b6h)		;c2b3   ; las filas de la ventana
	inc a			;c2b6
pulsa_una_tecla_1:
	ld (0d0b3h),a		;c2b7   ; guarda las lineas que quedan para el (mas...)
	bit 2,(ix+031h)		;c2ba   ; la 49: como se cuenta
	jr z,lee_tecla		;c2be   ; espera una tecla
	ld a,(0d0f5h)		;c2c0   ; el tiempo para escribir
	or a			;c2c3
	jr nz,lee_tecla_o_tiempo		;c2c4
lee_tecla:		; Espera una tecla
	push de			;c2c6
	call con_la_bios		;c2c7   ; pone la BIOS
lee_tecla_1:
	call 0009ch		;c2ca   ; BIOS CHSNS - Tests the status of the keyboard buffer | CHGET
	jr z,lee_tecla_1		;c2cd
	jr espera_DE_3		;c2cf
lee_tecla_o_tiempo:
	push de			;c2d1
	ld d,(ix+030h)		;c2d2   ; la 48: el tiempo para escribir
	ld e,000h		;c2d5
	srl d		;c2d7   ; por 64
	rr e		;c2d9
	srl d		;c2db
	rr e		;c2dd
	jr espera_DE_1		;c2df
espera_DE:		; DE interrupciones, o una tecla
	push de			;c2e1
espera_DE_1:
	call con_la_bios		;c2e2   ; pone la BIOS
	halt			;c2e5   ; una interrupcion
espera_DE_2:
	call 0009ch		;c2e6   ; BIOS CHSNS - Tests the status of the keyboard buffer | CHSNS
	jr nz,espera_DE_3		;c2e9   ; hay una tecla
	call un_halt		;c2eb   ; espera una interrupcion
	dec de			;c2ee
	ld a,d			;c2ef
	or e			;c2f0   ; se acabo el tiempo
	jr nz,espera_DE_2		;c2f1
	jr espera_DE_4		;c2f3
espera_DE_3:
	call 0009fh		;c2f5   ; BIOS CHGET - One character input (waiting)
	scf			;c2f8
espera_DE_4:
	push af			;c2f9
	call con_toda_la_ram		;c2fa   ; pone toda la RAM
	pop af			;c2fd
	pop de			;c2fe
	ret			;c2ff

; ----------------------------------------------------------------------
; ===== LAS VENTANAS =====
; ----------------------------------------------------------------------
pon_ventana:		; La ventana A: guarda los 16 bytes de la de ahora y trae los suyos
	cp (ix-01ah)		;c300   ; la ventana que esta puesta
	ret z			;c303
	push af			;c304
	call suelta_la_palabra		;c305   ; escribe la palabra que estaba esperando
	ld a,(0d0abh)		;c308   ; la guarda
	call ficha_de_ventana		;c30b   ; donde se guarda la ventana A
	ex de,hl			;c30e   ; se guarda la de ahora
	ld hl,0d0ach		;c30f   ; la ficha de la ventana puesta
	ld bc,00010h		;c312   ; 16 bytes
	ldir		;c315   ; copia 16 bytes
	pop af			;c317
	push af			;c318
	ld (0d0abh),a		;c319   ; guarda la ventana puesta
	call ficha_de_ventana		;c31c   ; donde se guarda la ventana A
	ld de,0d0ach		;c31f   ; la ficha de la ventana puesta
	ld bc,00010h		;c322   ; y trae la otra
	ldir		;c325   ; copia 16 bytes
	ld a,(0d0b0h)		;c327   ; los colores de la ventana
	ld (0cfb2h),a		;c32a   ; los colores de la nueva
	pop af			;c32d
	ret			;c32e
ficha_de_ventana:		; Donde se guarda la ventana A
	ld hl,0d019h		;c32f
	rlca			;c332
	rlca			;c333
	rlca			;c334
	rlca			;c335
	ld e,a			;c336
	ld d,000h		;c337
	add hl,de			;c339
	ret			;c33a
limpia_si_toca:		; Borra la ventana, si la marca 29 lo pide
	bit 6,(ix+01dh)		;c33b   ; la marca 29: que se hace con los dibujos
	ret nz			;c33f
limpia_ventana:		; Borra la ventana y lleva el cursor arriba
	push bc			;c340
	push hl			;c341
	push de			;c342
	call olvida_la_palabra		;c343   ; vacia la palabra pendiente
	call cursor_al_principio		;c346   ; lleva el cursor a la esquina de la ventana
	call borra_la_ventana		;c349   ; borra la ventana entera
	pop de			;c34c
	pop hl			;c34d
	pop bc			;c34e
	ret			;c34f
cursor_al_principio:		; Lleva el cursor a la esquina de la ventana
	ld a,(0d0b7h)		;c350   ; la primera fila
	ld (0d0bah),a		;c353   ; guarda la fila del cursor
	call fila_a_direccion		;c356   ; la fila A, como direccion de la VRAM
	ld (0d0b1h),hl		;c359   ; guarda la fila de la VRAM
	ld a,(0d0b8h)		;c35c   ; la primera columna
	ld (0d0b9h),a		;c35f   ; guarda la columna del cursor
	ld a,(0d0b6h)		;c362   ; las filas de la ventana
	ld (0d0b3h),a		;c365   ; guarda las lineas que quedan para el (mas...)
	ret			;c368
mueve_el_cursor:		; Lleva el cursor a la fila D y la columna E, si caen dentro
	ld a,d			;c369
	cp (ix-00eh)		;c36a   ; mas arriba que la ventana?
	jr c,mueve_el_cursor_1		;c36d
	ld a,(0d0b7h)		;c36f   ; la primera fila
	add a,(ix-00fh)		;c372   ; las filas
	cp d			;c375   ; mas abajo?
	jr c,mueve_el_cursor_1		;c376
	ld a,e			;c378
	cp (ix-00dh)		;c379   ; a la izquierda?
	jr c,mueve_el_cursor_1		;c37c
	ld a,(0d0b8h)		;c37e   ; la primera columna
	add a,(ix-010h)		;c381   ; las columnas
	dec a			;c384
	cp e			;c385   ; a la derecha?
	jr nc,mueve_el_cursor_2		;c386
mueve_el_cursor_1:
	ld e,(ix-00dh)		;c388   ; fuera: en la esquina
	ld d,(ix-00eh)		;c38b   ; la primera fila
mueve_el_cursor_2:
	ld (ix-00ch),e		;c38e   ; la columna
	ld a,d			;c391
	ld (0d0bah),a		;c392   ; guarda la fila del cursor
	call fila_a_direccion		;c395   ; la fila A, como direccion de la VRAM
	ld (0d0b1h),hl		;c398   ; guarda la fila de la VRAM
	ret			;c39b
recorta_la_ventana:		; Que la ventana no se salga de la pantalla
	ld a,(0d0b7h)		;c39c   ; la primera fila
	add a,(ix-00fh)		;c39f   ; las filas
	cp 018h		;c3a2   ; 24 filas
	jr c,recorta_la_ventana_1		;c3a4
	ld a,017h		;c3a6
	sub (ix-00eh)		;c3a8   ; la primera fila
	ld (0d0b6h),a		;c3ab   ; guarda las filas de la ventana
recorta_la_ventana_1:
	ld a,(0d0b8h)		;c3ae   ; la primera columna
	add a,(ix-010h)		;c3b1   ; las columnas
	cp 02bh		;c3b4   ; 42 columnas
	ret c			;c3b6
	ld a,02ah		;c3b7
	sub (ix-00dh)		;c3b9   ; la primera columna
	ld (0d0b5h),a		;c3bc   ; guarda las columnas de la ventana
	ret			;c3bf
salto_de_linea:		; Escribe un salto de linea
	ld a,00dh		;c3c0
escribe_letra:		; La letra A; de la 128 en adelante, un trozo de los que se repiten
	push ix		;c3c2
	ld ix,0d0c5h		;c3c4   ; las marcas
	cp 080h		;c3c8   ; de la 128 en adelante, un trozo
	jr c,letra_suelta_1		;c3ca
	bit 2,(ix-003h)		;c3cc   ; bit 0, hay RAMSAVE; 1, ya hay cifras; 2, texto comprimido; 4, con articulo; 5, en minusculas
	jr z,letra_suelta_1		;c3d0
	push hl			;c3d2
	ld hl,(00108h)		;c3d3   ; los trozos de texto repetidos
	sub 07fh		;c3d6
escribe_letra_1:
	bit 7,(hl)		;c3d8   ; busca su principio
	inc hl			;c3da
	jr z,escribe_letra_1		;c3db
	dec a			;c3dd
	jr nz,escribe_letra_1		;c3de
escribe_letra_2:
	ld a,(hl)			;c3e0
	add a,080h		;c3e1   ; la ultima letra lleva el bit 7
	jr c,letra_suelta_2		;c3e3
	add a,080h		;c3e5
	call letra_suelta		;c3e7   ; junta las letras hasta tener la palabra, para no partirla
	inc hl			;c3ea
	jr escribe_letra_2		;c3eb
letra_suelta:		; Junta las letras hasta tener la palabra, para no partirla
	push ix		;c3ed
letra_suelta_1:
	push hl			;c3ef
letra_suelta_2:
	push de			;c3f0
	push bc			;c3f1
	cp 00dh		;c3f2   ; un salto
	jr z,es_un_salto		;c3f4
	cp 010h		;c3f6   ; un mando
	jr c,es_un_mando		;c3f8
	bit 0,(ix-00ah)		;c3fa   ; las letras de arriba
	jr z,letra_suelta_3		;c3fe
	or 080h		;c400
letra_suelta_3:
	bit 6,(ix-00ah)		;c402   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	jr z,letra_suelta_5		;c406
	cp 020h		;c408   ; un espacio: la palabra esta entera
	jr z,letra_suelta_4		;c40a
	cp 0a0h		;c40c
	jr z,letra_suelta_4		;c40e
	push af			;c410
	ld a,(0cfcfh)		;c411   ; cuantas letras hay pendientes
	cp 028h		;c414   ; cuarenta letras, sin espacios
	call z,suelta_la_palabra		;c416   ; escribe la palabra que estaba esperando
	pop af			;c419
	res 5,(ix-00ah)		;c41a   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	ld hl,(0cff8h)		;c41e   ; donde va la letra siguiente
	ld (hl),a			;c421   ; la aniade
	inc hl			;c422
	ld (0cff8h),hl		;c423   ; guarda donde va la letra siguiente
	ld hl,0cfcfh		;c426   ; cuantas letras hay pendientes
	inc (hl)			;c429
	jr es_un_salto_1		;c42a
letra_suelta_4:
	bit 5,(ix-00ah)		;c42c   ; recien saltada, los espacios no cuentan
	jr nz,es_un_salto_1		;c430
	push af			;c432
	call suelta_la_palabra		;c433   ; escribe la palabra que estaba esperando
	pop af			;c436
	bit 5,(ix-00ah)		;c437   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
letra_suelta_5:
	call z,letra_a_la_ventana		;c43b   ; escribe la letra y mira si se ha llenado la linea
	jr es_un_salto_1		;c43e
es_un_salto:
	call suelta_la_palabra		;c440   ; escribe la palabra que estaba esperando
	bit 7,(ix-00ah)		;c443   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	res 7,(ix-00ah)		;c447   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	call z,linea_nueva		;c44b   ; baja de linea y cuenta las que van
es_un_salto_1:
	pop bc			;c44e
	pop de			;c44f
	pop hl			;c450
	pop ix		;c451
	ret			;c453
es_un_mando:
	cp 00fh		;c454   ; 0x0F: la letra de siempre
	jr nz,es_un_mando_1		;c456
	res 0,(ix-00ah)		;c458   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	jr es_un_salto_1		;c45c
es_un_mando_1:
	cp 00eh		;c45e   ; 0x0E: la otra
	jr nz,es_un_mando_2		;c460
	set 0,(ix-00ah)		;c462   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	jr es_un_salto_1		;c466
es_un_mando_2:
	push af			;c468
	call suelta_la_palabra		;c469   ; escribe la palabra que estaba esperando
	pop af			;c46c
	cp 00bh		;c46d   ; 0x0B: limpia la ventana
	jr nz,es_un_mando_3		;c46f
	call limpia_ventana		;c471   ; borra la ventana y lleva el cursor arriba
	jr es_un_salto_1		;c474
es_un_mando_3:
	cp 00ch		;c476   ; 0x0C: espera una tecla
	jr nz,es_un_salto_1		;c478
	ld a,(0d0b6h)		;c47a   ; las filas de la ventana
	call pulsa_una_tecla_1		;c47d
	jr es_un_salto_1		;c480
linea_nueva:		; Baja de linea y cuenta las que van
	ld a,00dh		;c482
	call pinta_letra		;c484   ; pinta la letra A, o hace el salto o el borrado
cuenta_lineas:		; "(mas...)" al llenarse la ventana
	ld hl,0d0b3h		;c487   ; las lineas que quedan para el (mas...)
	dec (hl)			;c48a
	ret nz			;c48b
	ld a,(0d0b6h)		;c48c   ; otra pantalla de lineas
	ld (hl),a			;c48f
	bit 6,(ix-004h)		;c490   ; bit 6, sin (mas...); 7, dibujo pedido
	ret nz			;c494
	bit 1,(ix-00ah)		;c495   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	ret nz			;c499
	ld l,020h		;c49a
	call sitio_del_sistema		;c49c   ; el mensaje del sistema L
	ld a,(0d0bbh)		;c49f   ; como escribe la ventana
	push af			;c4a2
	ld a,002h		;c4a3   ; con la letra normal
	ld (0d0bbh),a		;c4a5   ; guarda como escribe la ventana
cuenta_lineas_1:
	ld a,(hl)			;c4a8
	cpl			;c4a9
	cp 00ah		;c4aa
	jr z,cuenta_lineas_2		;c4ac
	inc hl			;c4ae
	call escribe_letra		;c4af   ; la letra A
	jr cuenta_lineas_1		;c4b2
cuenta_lineas_2:
	pop af			;c4b4
	ld (0d0bbh),a		;c4b5   ; guarda como escribe la ventana
	bit 1,(ix+031h)		;c4b8   ; la 49: como se cuenta
	jr z,cuenta_lineas_3		;c4bc
	ld a,(0d0f5h)		;c4be   ; el tiempo para escribir
	or a			;c4c1
	jr z,cuenta_lineas_3		;c4c2
	call lee_tecla_o_tiempo		;c4c4   ; con tiempo
	jr cuenta_lineas_4		;c4c7
cuenta_lineas_3:
	call lee_tecla		;c4c9   ; sin el
cuenta_lineas_4:
	ld a,(0d0b9h)		;c4cc   ; la columna del cursor
	cp (ix-00dh)		;c4cf   ; la primera columna
	ret z			;c4d2
	ld a,008h		;c4d3
	call pinta_letra		;c4d5   ; pinta la letra A, o hace el salto o el borrado
	ld a,020h		;c4d8
	call pinta_letra		;c4da   ; pinta la letra A, o hace el salto o el borrado
	ld a,008h		;c4dd
	call pinta_letra		;c4df   ; pinta la letra A, o hace el salto o el borrado
	jr cuenta_lineas_4		;c4e2
letra_a_la_ventana:		; Escribe la letra y mira si se ha llenado la linea
	ld e,a			;c4e4
	push de			;c4e5
	call pinta_letra		;c4e6   ; pinta la letra A, o hace el salto o el borrado
	pop de			;c4e9
	res 7,(ix-00ah)		;c4ea   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	ld a,(0d0b9h)		;c4ee   ; la columna del cursor
	cp (ix-00dh)		;c4f1   ; la primera columna
	ret nz			;c4f4
	ld a,e			;c4f5
	cp 020h		;c4f6   ; un espacio al final no pasa a la otra linea
	jr nz,letra_a_la_ventana_1		;c4f8
	bit 6,(ix-00ah)		;c4fa   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	jr z,letra_a_la_ventana_1		;c4fe
	set 5,(ix-00ah)		;c500   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
letra_a_la_ventana_1:
	call cuenta_lineas		;c504   ; "
	set 7,(ix-00ah)		;c507   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	ret			;c50b
suelta_la_palabra:		; Escribe la palabra que estaba esperando; si no cabe, en la linea siguiente
	bit 6,(ix-00ah)		;c50c   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	ret z			;c510
	ld a,(0cfcfh)		;c511   ; cuantas letras hay pendientes
	or a			;c514
	ret z			;c515
	ld a,(0d0b8h)		;c516   ; la primera columna
	add a,(ix-010h)		;c519   ; las columnas
	ld hl,0d0b9h		;c51c   ; la columna del cursor
	sub (hl)			;c51f   ; lo que queda de linea
	ld hl,0cfcfh		;c520   ; cuantas letras hay pendientes
	cp (hl)			;c523
	jr z,suelta_la_palabra_1		;c524   ; cabe justo?
	jr nc,suelta_la_palabra_2		;c526
	ld a,(0d0b9h)		;c528   ; no cabe: a la linea siguiente
	cp (ix-00dh)		;c52b   ; la primera columna
	call nz,linea_nueva		;c52e   ; baja de linea y cuenta las que van
	jr suelta_la_palabra_2		;c531
suelta_la_palabra_1:
	set 5,(ix-00ah)		;c533   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
suelta_la_palabra_2:
	ld bc,(0cfceh)		;c537   ; las letras pendientes
	ld hl,0cfd0h		;c53b   ; la palabra pendiente
suelta_la_palabra_3:
	ld a,(hl)			;c53e   ; letra a letra
	push hl			;c53f
	push bc			;c540
	call letra_a_la_ventana		;c541   ; escribe la letra y mira si se ha llenado la linea
	pop bc			;c544
	pop hl			;c545
	inc hl			;c546
	djnz suelta_la_palabra_3		;c547
	jr olvida_la_palabra_1		;c549
olvida_la_palabra:		; Vacia la palabra pendiente
	res 5,(ix-00ah)		;c54b   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
olvida_la_palabra_1:
	ld hl,0cfd0h		;c54f   ; la palabra pendiente
	ld (0cff8h),hl		;c552   ; guarda donde va la letra siguiente
	xor a			;c555
	ld (0cfcfh),a		;c556   ; guarda cuantas letras hay pendientes
	ret			;c559
pinta_letra:		; Pinta la letra A, o hace el salto o el borrado
	push hl			;c55a
	push de			;c55b
	push bc			;c55c
	push af			;c55d
	call quita_el_cursor		;c55e   ; quita el cursor, si estaba
	pop af			;c561
	cp 008h		;c562
	call z,atras		;c564   ; una letra hacia atras
	cp 00dh		;c567
	call z,baja_de_linea		;c569   ; al principio de la linea siguiente
	or a			;c56c
	call nz,dibuja_letra		;c56d   ; letras de seis puntos
	call quita_el_cursor		;c570   ; quita el cursor, si estaba
	pop bc			;c573
	pop de			;c574
	pop hl			;c575
	ret			;c576
quita_el_cursor:		; Quita el cursor, si estaba
	bit 3,(ix-00ah)		;c577   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	ret z			;c57b
pon_cursor:		; Pinta un "_" en el sitio de la letra
	set 4,(ix-00ah)		;c57c   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	ld a,05fh		;c580
	call dibuja_letra		;c582   ; letras de seis puntos
	res 4,(ix-00ah)		;c585   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
atras:		; Una letra hacia atras
	ld hl,0d0b9h		;c589   ; la columna del cursor
	ld a,(0d0b8h)		;c58c   ; la primera columna
	cp (hl)			;c58f
	jr z,atras_1		;c590
	dec (hl)			;c592
	jr atras_2		;c593
atras_1:
	ld hl,0d0b7h		;c595   ; la primera fila
	ld a,(0d0bah)		;c598   ; la fila del cursor
	cp (hl)			;c59b
	jr z,atras_2		;c59c
	dec a			;c59e
	ld (0d0bah),a		;c59f   ; a la linea de arriba
	call fila_a_direccion		;c5a2   ; la fila A, como direccion de la VRAM
	ld (0d0b1h),hl		;c5a5   ; guarda la fila de la VRAM
	ld a,(0d0b8h)		;c5a8   ; la primera columna
	add a,(ix-010h)		;c5ab   ; las columnas
	dec a			;c5ae
	ld (0d0b9h),a		;c5af   ; guarda la columna del cursor
atras_2:
	xor a			;c5b2
	ret			;c5b3
baja_de_linea:		; Al principio de la linea siguiente
	ld a,(0d0b8h)		;c5b4   ; la primera columna
	add a,(ix-010h)		;c5b7   ; las columnas
	cp (ix-00ch)		;c5ba   ; la columna
	jr z,baja_de_linea_1		;c5bd
	ld a,020h		;c5bf
	call dibuja_letra		;c5c1   ; letras de seis puntos
	jr baja_de_linea		;c5c4
baja_de_linea_1:
	ld hl,0d0bah		;c5c6   ; la fila del cursor
	ld a,(0d0b7h)		;c5c9   ; la primera fila
	add a,(ix-00fh)		;c5cc   ; las filas
	cp (hl)			;c5cf
	jr z,baja_de_linea_2		;c5d0
	inc (hl)			;c5d2   ; una linea mas
	ld a,(hl)			;c5d3
	call fila_a_direccion		;c5d4   ; la fila A, como direccion de la VRAM
	ld (0d0b1h),hl		;c5d7   ; guarda la fila de la VRAM
baja_de_linea_2:
	call z,sube_la_ventana		;c5da   ; la ultima: sube todo
	ld a,(0d0b8h)		;c5dd   ; la primera columna
	ld (0d0b9h),a		;c5e0   ; guarda la columna del cursor
	xor a			;c5e3
	ret			;c5e4
dibuja_letra:		; Letras de seis puntos: caben 42 por linea, a caballo entre dos bytes
	push af			;c5e5
	ld a,(0d0b8h)		;c5e6   ; la primera columna
	add a,(ix-010h)		;c5e9   ; las columnas
	cp (ix-00ch)		;c5ec   ; se ha acabado la linea?
	jp nz,dibuja_letra_1		;c5ef
	call baja_de_linea		;c5f2   ; al principio de la linea siguiente
dibuja_letra_1:
	ld a,(0d0b9h)		;c5f5   ; la columna del cursor
	call letra_a_punto		;c5f8   ; la columna A, en casillas
	and 003h		;c5fb
	bit 1,a		;c5fd   ; seis puntos por letra: cuatro letras, tres casillas
	jr z,dibuja_letra_2		;c5ff
	inc hl			;c601
dibuja_letra_2:
	sla l		;c602
	rl h		;c604
	sla l		;c606
	rl h		;c608
	sla l		;c60a
	rl h		;c60c   ; por ocho
	ld de,(0d0b1h)		;c60e   ; la fila de la VRAM
	add hl,de			;c612
	push af			;c613
	call para_leer		;c614   ; lee de la VRAM las dos casillas
	ld b,010h		;c617   ; dos casillas, dieciseis lineas
	ld de,0cfb5h		;c619   ; las dos casillas de la letra
dibuja_letra_3:
	in a,(098h)		;c61c   ; las lee
	ld (de),a			;c61e
	inc de			;c61f
	djnz dibuja_letra_3		;c620
	pop af			;c622
	ex (sp),hl			;c623
	push hl			;c624
	rlca			;c625
	ld d,000h		;c626
	ld e,a			;c628
	ld bc,0ffffh		;c629
	bit 4,(ix-00ah)		;c62c   ; el cursor no borra
	jr nz,dibuja_letra_4		;c630
	ld hl,0c6b9h		;c632
	add hl,de			;c635
	ld c,(hl)			;c636
	inc hl			;c637
	ld b,(hl)			;c638
dibuja_letra_4:
	rlc e		;c639
	rlc e		;c63b
	ld hl,0c699h		;c63d
	add hl,de			;c640
	ld (0c658h),hl		;c641   ; cambia el "call" de 0xC657
	ld de,(0aff7h)		;c644   ; la letra
	pop af			;c648   ; la letra, por ocho
	ld l,a			;c649
	ld h,000h		;c64a
	add hl,hl			;c64c
	add hl,hl			;c64d
	add hl,hl			;c64e
	add hl,de			;c64f
	ld de,0cfb5h		;c650   ; las dos casillas de la letra
	ld a,008h		;c653   ; ocho lineas
dibuja_letra_5:
	ex af,af'			;c655
una_linea_de_letra:
	push hl			;c656
	call 0c699h		;c657
	ld a,(de)			;c65a   ; el hueco de la letra
	and b			;c65b
	xor h			;c65c   ; y la letra
	ld (de),a			;c65d
	inc de			;c65e
	inc de			;c65f   ; la casilla de al lado
	inc de			;c660
	inc de			;c661
	inc de			;c662
	inc de			;c663
	inc de			;c664
	inc de			;c665
	ld a,(de)			;c666
	and c			;c667
	xor l			;c668
	ld (de),a			;c669
	dec de			;c66a
	dec de			;c66b
	dec de			;c66c
	dec de			;c66d
	dec de			;c66e
	dec de			;c66f
	dec de			;c670
	pop hl			;c671
	inc hl			;c672
	ex af,af'			;c673
	dec a			;c674
	jr nz,dibuja_letra_5		;c675
	pop hl			;c677
	call para_escribir		;c678   ; y las escribe
	ld de,0cfb5h		;c67b   ; las dos casillas de la letra
	ld b,010h		;c67e
una_linea_de_letra_1:
	ld a,(de)			;c680
	out (098h),a		;c681   ; las escribe
	inc de			;c683
	djnz una_linea_de_letra_1		;c684
	set 5,h		;c686   ; los colores
	call para_escribir		;c688   ; prepara la VRAM para escribir en HL
	ld a,(0cfb2h)		;c68b   ; el color y su mascara
	ld b,010h		;c68e
una_linea_de_letra_2:
	out (098h),a		;c690   ; a la VRAM
	djnz una_linea_de_letra_2		;c692
	ld hl,0d0b9h		;c694   ; la columna del cursor
	inc (hl)			;c697
	ret			;c698

; ----------------------------------------------------------------------
; DATOS corre_letra: Cuatro trozos de codigo, uno por cada manera de caer la
;   letra
;   0xc699..0xc6b9  (32 bytes)
DATA_corre_letra:
	defb 066h,02eh,000h,0c9h,000h,000h,000h,000h	; c699  f.......
	defb 06eh,026h,000h,029h,029h,0c9h,000h,000h	; c6a1  n&.))...
	defb 06eh,026h,000h,029h,029h,029h,029h,0c9h	; c6a9  n&.)))).
	defb 06eh,026h,000h,0cbh,03dh,0cbh,03dh,0c9h	; c6b1  n&..=.=.

; ----------------------------------------------------------------------
; DATOS mascaras_de_letra: Lo que se borra en cada caso
;   0xc6b9..0xc6c1  (8 bytes)
DATA_mascaras_de_letra:
	defb 0ffh,003h	; c6b9
	defb 00fh,0fch	; c6bb
	defb 03fh,0f0h	; c6bd
	defb 0c0h,0ffh	; c6bf

; ======================================================================
; CODIGO 0xc6c1..0xc7a3  (226 bytes)
; ======================================================================


cursor_visible:		; Enseniar el cursor
	push hl			;c6c1
	bit 3,(ix-00ah)		;c6c2   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	jr nz,cursor_oculto_1		;c6c6
	set 3,(ix-00ah)		;c6c8   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
	call pon_cursor		;c6cc   ; pinta un "_" en el sitio de la letra
	jr cursor_oculto_1		;c6cf
cursor_oculto:		; Esconder el cursor
	push hl			;c6d1
	call quita_el_cursor		;c6d2   ; quita el cursor, si estaba
	res 3,(ix-00ah)		;c6d5   ; la ventana: bit 0, letra alta; 1, sin (mas...); 3, cursor; 4, encima; 5, recien saltada; 6, palabras enteras; 7, linea llena
cursor_oculto_1:
	pop hl			;c6d9
	ret			;c6da
sube_la_ventana:		; Corre el texto una linea hacia arriba, leyendo y escribiendo en la VRAM
	call ancho_en_bytes		;c6db   ; cuantas casillas ocupa la ventana a lo ancho
	ld a,(0d0b6h)		;c6de   ; las filas de la ventana
	ld c,(ix-00eh)		;c6e1   ; la primera fila
	or a			;c6e4
	jr z,sube_la_ventana_6		;c6e5
	ld b,a			;c6e7   ; fila a fila
	ld a,(0d0b4h)		;c6e8   ; las casillas de ancho
	sla a		;c6eb   ; por ocho
	sla a		;c6ed
	sla a		;c6ef
sube_la_ventana_1:
	push bc			;c6f1
	push af			;c6f2
	ld a,c			;c6f3
	inc a			;c6f4   ; la de abajo
	call sitio_de_la_fila		;c6f5   ; la direccion donde empieza la fila en la ventana
	call para_leer		;c6f8   ; prepara la VRAM para leer de HL
	pop af			;c6fb
	push af			;c6fc
	ld b,a			;c6fd
	ld de,0d4ceh		;c6fe   ; sitio de paso
sube_la_ventana_2:
	in a,(098h)		;c701   ; los puntos de la fila de abajo
	ld (de),a			;c703
	inc de			;c704
	djnz sube_la_ventana_2		;c705
	set 5,h		;c707
	call para_leer		;c709   ; prepara la VRAM para leer de HL
	pop af			;c70c
	push af			;c70d
	ld b,a			;c70e
sube_la_ventana_3:
	in a,(098h)		;c70f   ; y sus colores
	ld (de),a			;c711
	inc de			;c712
	djnz sube_la_ventana_3		;c713
	ld a,c			;c715
	call sitio_de_la_fila		;c716   ; la direccion donde empieza la fila en la ventana
	call para_escribir		;c719   ; prepara la VRAM para escribir en HL
	pop af			;c71c
	push af			;c71d
	ld b,a			;c71e
	ld de,0d4ceh		;c71f   ; sitio de paso
sube_la_ventana_4:
	ld a,(de)			;c722   ; y las escribe en la de arriba
	out (098h),a		;c723   ; a la VRAM
	inc de			;c725
	djnz sube_la_ventana_4		;c726
	set 5,h		;c728
	call para_escribir		;c72a   ; prepara la VRAM para escribir en HL
	pop af			;c72d
	push af			;c72e
	ld b,a			;c72f
sube_la_ventana_5:
	ld a,(de)			;c730
	out (098h),a		;c731   ; a la VRAM
	inc de			;c733
	djnz sube_la_ventana_5		;c734
	pop af			;c736
	pop bc			;c737
	inc c			;c738
	djnz sube_la_ventana_1		;c739
sube_la_ventana_6:
	ld b,001h		;c73b
	jr borra_la_ventana_1		;c73d
borra_la_ventana:		; Borra la ventana entera
	ld b,(ix-00fh)		;c73f   ; las filas
	inc b			;c742
	ld c,(ix-00eh)		;c743   ; la primera fila
borra_la_ventana_1:
	call ancho_en_bytes		;c746   ; cuantas casillas ocupa la ventana a lo ancho
borra_filas:		; Borra B filas desde la C
	ld (0d0b4h),a		;c749   ; guarda las casillas de ancho
	sla a		;c74c
	sla a		;c74e
	sla a		;c750
borra_filas_1:
	push bc			;c752
	push af			;c753
	ld a,c			;c754
	call sitio_de_la_fila		;c755   ; la direccion donde empieza la fila en la ventana
	call para_escribir		;c758   ; prepara la VRAM para escribir en HL
	pop af			;c75b
	push af			;c75c
	ld b,a			;c75d
	xor a			;c75e   ; a cero
borra_filas_2:
	out (098h),a		;c75f   ; a cero
	djnz borra_filas_2		;c761
	set 5,h		;c763   ; los colores
	call para_escribir		;c765   ; prepara la VRAM para escribir en HL
	pop af			;c768
	push af			;c769
	ld b,a			;c76a
	ld a,(0cfb2h)		;c76b   ; el color y su mascara
borra_filas_3:
	out (098h),a		;c76e   ; y su color
	djnz borra_filas_3		;c770
	pop af			;c772
	pop bc			;c773
	inc c			;c774
	djnz borra_filas_1		;c775
	ret			;c777
ancho_en_bytes:		; Cuantas casillas ocupa la ventana a lo ancho
	push bc			;c778
	push hl			;c779
	ld a,(0d0b5h)		;c77a   ; las columnas de la ventana
	ld b,a			;c77d
	srl a		;c77e
	srl a		;c780
	ld c,a			;c782
	add a,a			;c783
	add a,c			;c784
	ld c,a			;c785   ; por tres
	ld a,(0d0b8h)		;c786   ; la primera columna
	and 003h		;c789
	sla a		;c78b
	sla a		;c78d
	ld e,a			;c78f
	ld a,b			;c790
	and 003h		;c791
	add a,e			;c793
	ld e,a			;c794
	ld d,000h		;c795
	ld hl,0c7a3h		;c797
	add hl,de			;c79a
	ld a,(hl)			;c79b   ; las que tocan por los lados
	add a,c			;c79c
	ld (0d0b4h),a		;c79d   ; guarda las casillas de ancho
	pop hl			;c7a0
	pop bc			;c7a1
	ret			;c7a2

; ----------------------------------------------------------------------
; DATOS casillas: Las casillas de mas segun donde empiece y acabe la ventana
;   0xc7a3..0xc7b3  (16 bytes)
DATA_casillas:
	defb 000h,001h,002h,003h	; c7a3
	defb 001h,002h,003h,003h	; c7a7
	defb 001h,002h,002h,003h	; c7ab
	defb 001h,001h,002h,003h	; c7af

; ======================================================================
; CODIGO 0xc7b3..0xc7e1  (46 bytes)
; ======================================================================


sitio_de_la_fila:		; La direccion donde empieza la fila en la ventana
	call fila_a_direccion		;c7b3   ; la fila A, como direccion de la VRAM
	push hl			;c7b6
	ld a,(0d0b8h)		;c7b7   ; la primera columna
	call letra_a_punto		;c7ba   ; la columna A, en casillas
	and 003h		;c7bd
	jr z,sitio_de_la_fila_1		;c7bf
	dec a			;c7c1
	ld e,a			;c7c2
	add hl,de			;c7c3
sitio_de_la_fila_1:
	sla l		;c7c4   ; por ocho
	rl h		;c7c6
	sla l		;c7c8
	rl h		;c7ca
	sla l		;c7cc
	rl h		;c7ce
	pop de			;c7d0
	add hl,de			;c7d1
	ret			;c7d2
letra_a_punto:		; La columna A, en casillas: tres por cada cuatro letras
	ld e,a			;c7d3
	srl e		;c7d4
	srl e		;c7d6
	ld d,000h		;c7d8
	ld hl,00000h		;c7da
	add hl,de			;c7dd
	add hl,de			;c7de
	add hl,de			;c7df
	ret			;c7e0

; ----------------------------------------------------------------------
; DATOS un_ret: Un ret suelto, al que nadie salta
;   0xc7e1..0xc7e2  (1 bytes)
DATA_un_ret:
	defb 0c9h	; c7e1

; ======================================================================
; CODIGO 0xc7e2..0xc95d  (379 bytes)
; ======================================================================


fila_a_direccion:		; La fila A, como direccion de la VRAM
	ld h,a			;c7e2
	ld l,000h		;c7e3
	ret			;c7e5
para_escribir:		; Prepara la VRAM para escribir en HL
	ld a,l			;c7e6
	out (099h),a		;c7e7   ; el puerto de mandos
	ld a,h			;c7e9
	and 03fh		;c7ea
	or 040h		;c7ec
	out (099h),a		;c7ee   ; la direccion de la VRAM
	ex (sp),hl			;c7f0   ; una espera para el VDP
	ex (sp),hl			;c7f1
	ret			;c7f2
para_leer:		; Prepara la VRAM para leer de HL
	ld a,l			;c7f3
	out (099h),a		;c7f4   ; la direccion de la VRAM
	ld a,h			;c7f6
	and 03fh		;c7f7
	out (099h),a		;c7f9   ; la direccion de la VRAM
	ex (sp),hl			;c7fb
	ex (sp),hl			;c7fc
	ret			;c7fd
pon_borde:		; El borde, de color A
	ld (0f3ebh),a		;c7fe
	call con_la_bios		;c801   ; pone la BIOS
	call 00062h		;c804   ; BIOS CHGCLR - Changes the screen colors | CHGCLR
	jp con_toda_la_ram		;c807   ; pone toda la RAM
con_la_bios:		; Pone la BIOS
	ld a,(0b008h)		;c80a   ; las ranuras con la BIOS
	out (0a8h),a		;c80d
	ei			;c80f   ; con interrupciones
	ret			;c810
con_toda_la_ram:		; Pone toda la RAM
	di			;c811   ; sin interrupciones
	ld a,(0b009h)		;c812   ; las ranuras con toda la RAM
	out (0a8h),a		;c815
	ret			;c817
un_halt:		; Espera una interrupcion
	halt			;c818
	ret			;c819

; ----------------------------------------------------------------------
; ===== LA CINTA =====
; ----------------------------------------------------------------------
graba:		; Graba la partida en la cinta
	push iy		;c81a
	call con_la_bios		;c81c   ; pone la BIOS
	di			;c81f
	pop de			;c820
	ld bc,0000fh		;c821   ; quince bytes
	xor a			;c824   ; la cabecera, quince bytes
	call graba_bloque		;c825   ; graba un bloque de BC bytes desde DE
	ld c,(iy+003h)		;c828   ; lo que ocupa
	ld b,(iy+004h)		;c82b   ; y byte alto
	ld e,(iy+005h)		;c82e   ; donde va
	ld d,(iy+006h)		;c831   ; y byte alto
	ld a,0ffh		;c834   ; los datos
	call graba_bloque		;c836   ; graba un bloque de BC bytes desde DE
	jp con_toda_la_ram		;c839   ; pone toda la RAM
graba_bloque:		; Graba un bloque de BC bytes desde DE
	push bc			;c83c
	push de			;c83d
	push af			;c83e
	call 000eah		;c83f   ; BIOS TAPOON - Turns on the cassette motor and writes the header | TAPOON
	pop af			;c842
	call 000edh		;c843   ; BIOS TAPOUT - Writes data on the tape | TAPOUT
	ld hl,00000h		;c846
	pop de			;c849
	pop bc			;c84a
graba_bloque_1:
	push bc			;c84b
	push de			;c84c
	ld a,(de)			;c84d   ; un byte
	ld e,a			;c84e
	ld d,000h		;c84f
	add hl,de			;c851   ; suma lo grabado
	push hl			;c852   ; a la cinta
	call 000edh		;c853   ; BIOS TAPOUT - Writes data on the tape
	call 000b7h		;c856   ; BIOS BREAKX - Tests status of CTRL-STOP | BREAKX
	jr c,cinta_cortada_1		;c859   ; CTRL+STOP
	pop hl			;c85b
	pop de			;c85c
	pop bc			;c85d
	inc de			;c85e
	dec bc			;c85f
	ld a,b			;c860
	or c			;c861
	jr nz,graba_bloque_1		;c862   ; quedan?
	ld a,l			;c864
	call 000edh		;c865   ; BIOS TAPOUT - Writes data on the tape | y la suma
	call 000f0h		;c868   ; BIOS TAPOOF - Stops writing on the tape | TAPOOF
	ret			;c86b
cinta_cortada:		; Se ha pulsado CTRL+STOP
	call 000e7h		;c86c   ; BIOS TAPIOF - Stops reading from the tape
	jr cinta_cortada_2		;c86f
cinta_cortada_1:
	call 000f0h		;c871   ; BIOS TAPOOF - Stops writing on the tape
cinta_cortada_2:
	call con_toda_la_ram		;c874   ; pone toda la RAM
	ld a,065h		;c877
	jp sale_con_error		;c879
carga:		; Carga la partida de la cinta
	call con_la_bios		;c87c   ; pone la BIOS
	di			;c87f
carga_1:
	ld de,0d6ceh		;c880   ; la cabecera que se lee de la cinta
	ld bc,0000fh		;c883
	xor a			;c886
	call lee_bloque		;c887   ; busca una cabecera
	jr nz,carga_1		;c88a
	set 6,(ix-004h)		;c88c   ; bit 6, sin (mas...); 7, dibujo pedido
	ld hl,0c95dh		;c890
	ld b,008h		;c893
	call escribe_b_letras		;c895   ; escribe B letras desde HL
	ld hl,0d6d5h		;c898   ; su nombre
	ld b,008h		;c89b
	call escribe_b_letras		;c89d   ; escribe B letras desde HL
	call salto_de_linea		;c8a0   ; escribe un salto de linea
	res 6,(ix-004h)		;c8a3   ; bit 6, sin (mas...); 7, dibujo pedido
	push iy		;c8a7
	pop hl			;c8a9
	ld de,00007h		;c8aa
	add hl,de			;c8ad   ; detras de la ficha, el nombre
	ld de,0d6d5h		;c8ae   ; su nombre
	ld b,008h		;c8b1
carga_2:
	ld a,(de)			;c8b3
	cp (hl)			;c8b4   ; es la que se pide?
	inc hl			;c8b5
	inc de			;c8b6
	jr nz,carga_1		;c8b7   ; es otro
	djnz carga_2		;c8b9
	set 6,(ix-004h)		;c8bb   ; bit 6, sin (mas...); 7, dibujo pedido
	ld hl,0c965h		;c8bf
	ld b,00ch		;c8c2
	call escribe_b_letras		;c8c4   ; escribe B letras desde HL
	res 6,(ix-004h)		;c8c7   ; bit 6, sin (mas...); 7, dibujo pedido
	ld a,(iy+003h)		;c8cb   ; lo que pide la ficha, o lo que diga la cinta
	ld b,(iy+004h)		;c8ce   ; y byte alto
	ld c,a			;c8d1
	or b			;c8d2
	jr nz,carga_3		;c8d3
	ld bc,(0d6d1h)		;c8d5   ; lo que ocupa el fichero
	jr carga_4		;c8d9
carga_3:
	ld hl,(0d6d1h)		;c8db   ; lo que ocupa el fichero
	or a			;c8de
	sbc hl,bc		;c8df
	jr nc,carga_4		;c8e1
	ld c,l			;c8e3
	ld b,h			;c8e4
carga_4:
	ld a,(iy+005h)		;c8e5   ; donde va
	ld d,(iy+006h)		;c8e8   ; y byte alto
	ld e,a			;c8eb
	or d			;c8ec
	jr nz,carga_5		;c8ed
	ld de,(0d6d3h)		;c8ef   ; donde va
carga_5:
	ld a,0ffh		;c8f3
	call lee_bloque		;c8f5   ; los datos
	jp nz,cinta_mal_1		;c8f8
	jp con_toda_la_ram		;c8fb   ; pone toda la RAM
lee_bloque:		; Lee un bloque de BC bytes en DE; NZ, no era ese
	push de			;c8fe
	push bc			;c8ff
	push af			;c900
	call 000e1h		;c901   ; BIOS TAPION - Reads the header block after turning the cassette motor on | TAPION
	jp c,cinta_cortada		;c904
	call 000e4h		;c907   ; BIOS TAPIN - Reads data from the tape | TAPIN
	jp c,cinta_mal		;c90a
	ld l,a			;c90d
	pop af			;c90e
	cp l			;c90f   ; la clase de bloque: cabecera o datos
	ld hl,00000h		;c910
	pop bc			;c913
	pop de			;c914
	jr z,lee_bloque_1		;c915
	call 000e7h		;c917   ; BIOS TAPIOF - Stops reading from the tape
	ld a,0ffh		;c91a
	or a			;c91c
	ret			;c91d
lee_bloque_1:
	push bc			;c91e
	push de			;c91f
	push hl			;c920
	call 000e4h		;c921   ; BIOS TAPIN - Reads data from the tape
	jp c,cinta_mal		;c924
	pop hl			;c927
	pop de			;c928   ; a su sitio
	ld (de),a			;c929
	ld c,a			;c92a
	ld b,000h		;c92b
	add hl,bc			;c92d
	call 000b7h		;c92e   ; BIOS BREAKX - Tests status of CTRL-STOP
	jp c,cinta_cortada		;c931
	pop bc			;c934
	inc de			;c935
	dec bc			;c936
	ld a,b			;c937
	or c			;c938
	jr nz,lee_bloque_1		;c939
	push hl			;c93b
	call 000e4h		;c93c   ; BIOS TAPIN - Reads data from the tape | la suma
	jp c,cinta_mal		;c93f
	call 000e7h		;c942   ; BIOS TAPIOF - Stops reading from the tape
	pop hl			;c945
	cp l			;c946   ; no cuadra
	jr nz,cinta_mal_1		;c947
	ret			;c949
cinta_mal:		; Error de cinta
	call 000e7h		;c94a   ; BIOS TAPIOF - Stops reading from the tape
cinta_mal_1:
	call con_toda_la_ram		;c94d   ; pone toda la RAM
	ld a,066h		;c950
	jp sale_con_error		;c952
escribe_b_letras:		; Escribe B letras desde HL
	ld a,(hl)			;c955
	call escribe_letra		;c956   ; la letra A
	inc hl			;c959
	djnz escribe_b_letras		;c95a
	ret			;c95c

; ----------------------------------------------------------------------
; DATOS texto_de_carga: "Nombre: Cargando..."
;   0xc95d..0xc971  (20 bytes)
DATA_texto_de_carga:
	defb 04eh,06fh,06dh,062h,072h,065h,03ah,020h	; c95d  Nombre: 
	defb 043h,061h,072h,067h,061h,06eh,064h,06fh,02eh,02eh,02eh,00dh	; c965  Cargando....

; ======================================================================
; CODIGO 0xc971..0xca4d  (220 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LOS DIBUJOS =====
; Son listas de ordenes, las mismas que usaba el Spectrum: PLOT, LINE, FILL, GOSUB, TEXT, PAPER, INK y el final. src/dibujos_a.asm las lleva escritas.
; ----------------------------------------------------------------------
dibujo_de_localidad:		; El dibujo de la localidad E, si lo tiene
	res 7,(ix-004h)		;c971   ; bit 6, sin (mas...); 7, dibujo pedido
pinta_dibujo:		; El dibujo E
	xor a			;c975
	ld (0d0edh),a		;c976   ; guarda 128: la localidad tiene dibujo
	bit 5,(ix+01dh)		;c979   ; la marca 29: que se hace con los dibujos
	ret nz			;c97d
	call ficha_del_dibujo		;c97e   ; los seis bytes de ventana del dibujo E
	bit 7,(hl)		;c981   ; tiene dibujo?
	jp z,dibujo_sin_ventana		;c983
	dec a			;c986
	ld (0d0edh),a		;c987   ; guarda 128: la localidad tiene dibujo
	call prepara_dibujo		;c98a   ; la trama, el borde y la ventana del dibujo
	bit 3,(ix+01dh)		;c98d   ; la marca 29: que se hace con los dibujos
	call nz,pon_borde		;c991   ; borde nuevo?
	call limpia_ventana		;c994   ; borra la ventana y lleva el cursor arriba
	call recorre_dibujo		;c997   ; va orden a orden por el dibujo E
	bit 4,(ix+01dh)		;c99a   ; la marca 29: que se hace con los dibujos
	call nz,lee_tecla		;c99e   ; espera una tecla
	ld a,(0cfb4h)		;c9a1   ; el borde de antes
	call pon_borde		;c9a4   ; el borde, de color A
	ret			;c9a7
ventana_del_dibujo:		; Prepara la ventana del dibujo E
	bit 5,(ix+01dh)		;c9a8   ; la marca 29: que se hace con los dibujos
	ret nz			;c9ac
	call ficha_del_dibujo		;c9ad   ; los seis bytes de ventana del dibujo E
	bit 7,(hl)		;c9b0
	ret z			;c9b2
	call pon_ventana_del_dibujo		;c9b3   ; los colores y la ventana que pide el dibujo
	call limpia_ventana		;c9b6   ; borra la ventana y lleva el cursor arriba
	ret			;c9b9
prepara_dibujo:		; La trama, el borde y la ventana del dibujo
	ld a,(0cfafh)		;c9ba   ; como se pinta
	and 00fh		;c9bd
	ld (0cfafh),a		;c9bf   ; guarda como se pinta
	ld a,(0f3ebh)		;c9c2
	ld (0cfb4h),a		;c9c5   ; guarda el borde de antes
pon_ventana_del_dibujo:		; Los colores y la ventana que pide el dibujo
	inc hl			;c9c8
	ld a,(hl)			;c9c9
	push af			;c9ca
	inc hl			;c9cb
	ld a,(hl)			;c9cc
	ld (0d0b7h),a		;c9cd   ; la fila
	inc hl			;c9d0
	ld a,(hl)			;c9d1
	ld (0d0b8h),a		;c9d2   ; la columna
	inc hl			;c9d5
	ld a,(hl)			;c9d6
	dec a			;c9d7
	ld (0d0b6h),a		;c9d8   ; las filas
	inc hl			;c9db
	ld a,(hl)			;c9dc
	ld (0d0b5h),a		;c9dd   ; las columnas
	push de			;c9e0
	call recorta_la_ventana		;c9e1   ; que la ventana no se salga de la pantalla
	pop de			;c9e4
	pop af			;c9e5
	ld l,a			;c9e6
	ld h,000h		;c9e7
	ld (0cfb2h),hl		;c9e9   ; guarda el color y su mascara
	ld l,h			;c9ec
	ld (0cfb0h),hl		;c9ed   ; guarda el punto donde esta el lapiz
	ret			;c9f0
dibujo_sin_ventana:
	bit 7,(ix-004h)		;c9f1   ; bit 6, sin (mas...); 7, dibujo pedido
	ret z			;c9f5
recorre_dibujo:		; Va orden a orden por el dibujo E
	push ix		;c9f6
	push iy		;c9f8
	ld d,000h		;c9fa
	ld hl,(0aff1h)		;c9fc   ; la tabla de los dibujos
	ex de,hl			;c9ff
	add hl,hl			;ca00
	add hl,de			;ca01   ; dos bytes por dibujo
	ld e,(hl)			;ca02
	inc hl			;ca03
	ld d,(hl)			;ca04
	push de			;ca05
	pop ix		;ca06
	ld iy,0cfadh		;ca08   ; los signos
	ld a,000h		;ca0c
	ld (0cf2bh),a		;ca0e   ; guarda la escala del trozo
	ld (0cf2ch),a		;ca11   ; sin signos cambiados
	ld (0cfaeh),a		;ca14   ; guarda cuantos dibujos hay abiertos
	call orden_de_dibujo		;ca17   ; ejecuta la orden de dibujo de IX
	pop iy		;ca1a
	pop ix		;ca1c
	ret			;ca1e
ficha_del_dibujo:		; Los seis bytes de ventana del dibujo E
	ld hl,(0aff3h)		;ca1f   ; las ventanas de los dibujos
	ld d,000h		;ca22
	add hl,de			;ca24
	add hl,de			;ca25
	add hl,de			;ca26
	add hl,de			;ca27
	add hl,de			;ca28
	add hl,de			;ca29
	ret			;ca2a
avanza_3:		; Salta tres bytes de dibujo
	ld e,003h		;ca2b
	jp avanza_E		;ca2d   ; salta E bytes de dibujo
avanza_1:		; Salta uno. Nadie la llama
	ld e,001h		;ca30
avanza_E:		; Salta E bytes de dibujo
	ld d,000h		;ca32
	add ix,de		;ca34
orden_de_dibujo:		; Ejecuta la orden de dibujo de IX
	ld a,(ix+000h)		;ca36   ; la orden
	and 007h		;ca39   ; los tres bits de abajo
	sla a		;ca3b   ; por dos
	ld hl,0ca4dh		;ca3d
	ld e,a			;ca40
	ld d,000h		;ca41
	add hl,de			;ca43
	ld (0cf29h),ix		;ca44   ; por donde va
	ld a,(hl)			;ca48
	inc hl			;ca49
	ld h,(hl)			;ca4a
	ld l,a			;ca4b   ; y salta
	jp (hl)			;ca4c

; ----------------------------------------------------------------------
; DATOS tabla_de_dibujo: Las ocho ordenes: PLOT, LINE, FILL, GOSUB, TEXT,
;   PAPER, INK y el final
;   0xca4d..0xca5d  (16 bytes)
DATA_tabla_de_dibujo:
	defw 0ca5dh,0ca6eh,0cabch,0cb56h,0cbaah,0cc30h,0cc44h,0cc6bh	; ca4d

; ======================================================================
; CODIGO 0xca5d..0xcadb  (126 bytes)
; ======================================================================


d_plot:
	ld a,(ix+000h)		;ca5d   ; la orden
	call modo_de_trazo		;ca60   ; como se pinta
	ld b,(ix+002h)		;ca63   ; el segundo
	ld c,(ix+001h)		;ca66   ; el primer numero
	call pinta_punto		;ca69   ; pinta el punto
	jr traza_la_linea_3		;ca6c
d_line:
	ld a,(ix+000h)		;ca6e   ; la orden
	and 018h		;ca71   ; sin moverse?
	cp 018h		;ca73
	jr nz,traza_la_linea		;ca75
	call punto_nuevo		;ca77   ; el punto a donde lleva el desplazamiento
	ld (0cfb0h),bc		;ca7a   ; guarda el punto donde esta el lapiz
	jp avanza_3		;ca7e   ; salta tres bytes de dibujo
traza_la_linea:
	call modo_de_trazo		;ca81   ; como se pinta
	call lee_desplazamiento		;ca84   ; lo que se mueve, con su escala y sus signos
	ld b,d			;ca87
	ld c,e			;ca88
	ld e,001h		;ca89   ; hacia la derecha
	bit 6,(iy+000h)		;ca8b   ; los signos
	jr z,traza_la_linea_1		;ca8f
	ld e,0ffh		;ca91   ; hacia la izquierda
traza_la_linea_1:
	ld d,001h		;ca93
	bit 7,(iy+000h)		;ca95   ; los signos
	jr z,traza_la_linea_2		;ca99
	ld d,0ffh		;ca9b
traza_la_linea_2:
	call recta		;ca9d   ; de un punto a otro
traza_la_linea_3:
	xor a			;caa0
	call modo_de_trazo_1		;caa1
	jp avanza_3		;caa4   ; salta tres bytes de dibujo
modo_de_trazo:		; Como se pinta: poner, quitar o cambiar
	rrca			;caa7
	rrca			;caa8
	rrca			;caa9
	and 003h		;caaa
	or a			;caac
	add a,002h		;caad
	and 005h		;caaf
modo_de_trazo_1:
	ld e,a			;cab1
	ld a,(0cfafh)		;cab2   ; como se pinta
	and 0fah		;cab5   ; los bits 0 y 2
	or e			;cab7
	ld (0cfafh),a		;cab8   ; guarda como se pinta
	ret			;cabb
d_fill:
	ld a,(ix+000h)		;cabc   ; la orden
	cp 012h		;cabf   ; 0x12: un bloque de color
	jp z,pinta_un_bloque		;cac1
	call punto_nuevo		;cac4   ; el punto a donde lleva el desplazamiento
	bit 5,(ix+000h)		;cac7   ; con trama?
	jr nz,$+24		;cacb
	xor a			;cacd
	ld hl,0cadbh		;cace
	ld e,l			;cad1
	ld d,h			;cad2
	call rellena		;cad3   ; rellena desde un punto, linea a linea, con la trama
	ld e,003h		;cad6
	jp avanza_E		;cad8   ; salta E bytes de dibujo

; ----------------------------------------------------------------------
; DATOS trama_llena: Ocho bytes 0xFF: relleno liso
;   0xcadb..0xcae3  (8 bytes)
DATA_trama_llena:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cadb  ........

; ======================================================================
; CODIGO 0xcae3..0xce7f  (924 bytes)
; ======================================================================


fill_con_trama:
	ld a,(ix+003h)		;cae3   ; la trama, o la columna
	ld l,a			;cae6
	ld h,000h		;cae7
	add hl,hl			;cae9   ; por ocho
	add hl,hl			;caea
	add hl,hl			;caeb
	ld de,(0aff7h)		;caec   ; la letra
	add hl,de			;caf0
	ld e,l			;caf1
	ld d,h			;caf2
	xor a			;caf3
	bit 4,(ix+000h)		;caf4   ; la orden
	jr z,fill_con_trama_1		;caf8
	dec a			;cafa   ; la segunda, o nada
fill_con_trama_1:
	call rellena		;cafb   ; rellena desde un punto, linea a linea, con la trama
	ld e,004h		;cafe
	jp avanza_E		;cb00   ; salta E bytes de dibujo
pinta_un_bloque:		; Cambia el color de un rectangulo de casillas
	ld de,(0cfb2h)		;cb03   ; el color y su mascara
	ld a,(ix+002h)		;cb07   ; el segundo
	inc a			;cb0a
	sla a		;cb0b   ; por ocho
	sla a		;cb0d
	sla a		;cb0f
	ld b,a			;cb11
	ld c,000h		;cb12
pinta_un_bloque_1:
	ld a,c			;cb14
	add a,(ix+004h)		;cb15   ; la segunda trama, o el color
	or 020h		;cb18
	ld h,a			;cb1a
	ld a,(ix+003h)		;cb1b   ; la trama, o la columna
	sla a		;cb1e
	sla a		;cb20
	sla a		;cb22
	ld l,a			;cb24
	call para_leer		;cb25   ; prepara la VRAM para leer de HL
	push bc			;cb28
	push hl			;cb29
	ld hl,0d4ceh		;cb2a   ; sitio de paso
pinta_un_bloque_2:
	in a,(098h)		;cb2d   ; lee el color
	xor e			;cb2f
	and d			;cb30
	xor e			;cb31
	ld (hl),a			;cb32
	inc hl			;cb33
	djnz pinta_un_bloque_2		;cb34
	pop hl			;cb36
	pop bc			;cb37
	push bc			;cb38
	call para_escribir		;cb39   ; prepara la VRAM para escribir en HL
	ld hl,0d4ceh		;cb3c   ; sitio de paso
pinta_un_bloque_3:
	ld a,(hl)			;cb3f
	out (098h),a		;cb40   ; y lo escribe
	inc hl			;cb42
	djnz pinta_un_bloque_3		;cb43
	pop bc			;cb45
	ld a,c			;cb46
	cp (ix+001h)		;cb47   ; el primer numero
	jr z,pinta_un_bloque_4		;cb4a
	inc c			;cb4c
	jp pinta_un_bloque_1		;cb4d
pinta_un_bloque_4:
	ld de,00005h		;cb50
	jp avanza_E		;cb53   ; salta E bytes de dibujo
d_gosub:
	ld a,(0cfaeh)		;cb56   ; cuantos dibujos hay abiertos
	cp 00ah		;cb59   ; mas de diez, uno dentro de otro: error
	jr nz,d_gosub_1		;cb5b
	ld a,000h		;cb5d
	ld (0cfaeh),a		;cb5f   ; guarda cuantos dibujos hay abiertos
	ld (0cf2bh),a		;cb62   ; guarda la escala del trozo
	ld (0cf2ch),a		;cb65   ; guarda los signos del trozo
	ld a,068h		;cb68
	jp sale_con_error		;cb6a
d_gosub_1:
	or a			;cb6d
	jr nz,d_gosub_2		;cb6e
	ld (0cf27h),ix		;cb70   ; guarda el dibujo que ha llamado al primero
d_gosub_2:
	inc (iy+001h)		;cb74   ; uno mas abierto
	push ix		;cb77
	ld bc,(0cf2bh)		;cb79   ; la escala del trozo
	ld a,c			;cb7d
	or b			;cb7e
	push af			;cb7f
	ld a,(ix+000h)		;cb80   ; la orden
	rrca			;cb83
	rrca			;cb84
	rrca			;cb85
	and 007h		;cb86   ; la escala
	ld (0cf2bh),a		;cb88   ; guarda la escala del trozo
	ld a,(0cf2ch)		;cb8b   ; los signos del trozo
	xor (ix+000h)		;cb8e   ; los signos se combinan
	and 0c0h		;cb91
	ld (0cf2ch),a		;cb93   ; los signos
	ld h,000h		;cb96
	ld l,(ix+001h)		;cb98   ; el primer numero
	add hl,hl			;cb9b
	ld de,(0aff1h)		;cb9c   ; la tabla de los dibujos
	add hl,de			;cba0
	ld e,(hl)			;cba1
	inc hl			;cba2
	ld d,(hl)			;cba3
	push de			;cba4
	pop ix		;cba5
	jp orden_de_dibujo		;cba7   ; y sigue por el
d_text:
	ld a,(ix+000h)		;cbaa   ; la orden
	call modo_de_trazo		;cbad   ; como se pinta
	ld a,(ix+001h)		;cbb0   ; el primer numero
	ld l,a			;cbb3
	ld h,000h		;cbb4
	add hl,hl			;cbb6
	add hl,hl			;cbb7
	add hl,hl			;cbb8
	ld de,(0aff7h)		;cbb9   ; la letra
	add hl,de			;cbbd
	ex de,hl			;cbbe
	ld a,(ix+003h)		;cbbf   ; la trama, o la columna
	ld h,a			;cbc2
	ld a,(ix+002h)		;cbc3   ; el segundo
	sla a		;cbc6   ; la columna, por ocho
	sla a		;cbc8
	sla a		;cbca   ; por ocho
	ld l,a			;cbcc
	ld a,(0cfafh)		;cbcd   ; como se pinta
	ld b,0ffh		;cbd0
	rra			;cbd2
	jr c,d_text_1		;cbd3
	inc b			;cbd5
d_text_1:
	rra			;cbd6
	rra			;cbd7
	sbc a,a			;cbd8
	ld c,a			;cbd9
	call para_leer		;cbda   ; prepara la VRAM para leer de HL
	push hl			;cbdd
	ld a,008h		;cbde
	ld hl,0d4ceh		;cbe0   ; sitio de paso
	ex de,hl			;cbe3
d_text_2:
	ex af,af'			;cbe4
	in a,(098h)		;cbe5   ; los puntos que hay
	and b			;cbe7
	xor (hl)			;cbe8
	xor c			;cbe9
	ld (de),a			;cbea
	inc hl			;cbeb
	inc de			;cbec
	ex af,af'			;cbed
	dec a			;cbee
	jr nz,d_text_2		;cbef
	pop hl			;cbf1
	push hl			;cbf2
	call para_escribir		;cbf3   ; prepara la VRAM para escribir en HL
	ld hl,0d4ceh		;cbf6   ; sitio de paso
	ld b,008h		;cbf9
d_text_3:
	ld a,(hl)			;cbfb
	out (098h),a		;cbfc   ; y los de la letra
	inc hl			;cbfe
	djnz d_text_3		;cbff
	pop hl			;cc01
	set 5,h		;cc02
	push hl			;cc04
	ld de,(0cfb2h)		;cc05   ; el color y su mascara
	call para_leer		;cc09   ; prepara la VRAM para leer de HL
	ld hl,0d4ceh		;cc0c   ; sitio de paso
	ld b,008h		;cc0f
d_text_4:
	in a,(098h)		;cc11   ; lee de la VRAM
	xor e			;cc13
	and d			;cc14
	xor e			;cc15
	ld (hl),a			;cc16
	inc hl			;cc17
	djnz d_text_4		;cc18
	pop hl			;cc1a
	pop bc			;cc1b
	push bc			;cc1c
	call para_escribir		;cc1d   ; prepara la VRAM para escribir en HL
	ld hl,0d4ceh		;cc20   ; sitio de paso
	ld b,008h		;cc23
d_text_5:
	ld a,(hl)			;cc25
	out (098h),a		;cc26   ; el color de las ocho lineas
	inc hl			;cc28
	djnz d_text_5		;cc29
	ld e,004h		;cc2b
	jp avanza_E		;cc2d   ; salta E bytes de dibujo
d_paper:
	ld hl,0cfb2h		;cc30   ; el color y su mascara
	ld a,(ix+000h)		;cc33   ; la orden
	srl a		;cc36
	srl a		;cc38
	srl a		;cc3a
	ld b,00fh		;cc3c
	bit 4,a		;cc3e
	jr z,d_ink_1		;cc40   ; el bit 4: brillante o no
	jr d_ink_2		;cc42
d_ink:
	ld hl,0cfb2h		;cc44   ; el color y su mascara
	ld a,(ix+000h)		;cc47   ; la orden
	rlca			;cc4a
	ld b,0f0h		;cc4b
	jr c,d_ink_2		;cc4d
d_ink_1:
	call cambia_el_color		;cc4f   ; cambia medio byte de color y apunta su mascara
	xor a			;cc52
	jr d_ink_3		;cc53
d_ink_2:
	ld a,(hl)			;cc55
	call cambia_el_color		;cc56   ; cambia medio byte de color y apunta su mascara
	ld a,0ffh		;cc59
d_ink_3:
	call cambia_el_color		;cc5b   ; cambia medio byte de color y apunta su mascara
	ld de,00001h		;cc5e
	jp avanza_E		;cc61   ; salta E bytes de dibujo
cambia_el_color:		; Cambia medio byte de color y apunta su mascara
	xor (hl)			;cc64   ; solo los bits de B
	and b			;cc65
	xor (hl)			;cc66
	ld (hl),a			;cc67
	inc hl			;cc68
	ld a,b			;cc69
	ret			;cc6a
d_fin:
	ld a,(0cfaeh)		;cc6b   ; cuantos dibujos hay abiertos
	or a			;cc6e   ; es el ultimo?
	ret z			;cc6f
	pop bc			;cc70   ; vuelve al que lo llamo
	ld a,b			;cc71
	and 007h		;cc72
	ld (0cf2bh),a		;cc74   ; guarda la escala del trozo
	ld a,b			;cc77
	and 0c0h		;cc78
	ld (0cf2ch),a		;cc7a   ; guarda los signos del trozo
	pop ix		;cc7d
	dec (iy+001h)		;cc7f   ; uno menos
	ld e,002h		;cc82
	jp avanza_E		;cc84   ; salta E bytes de dibujo
punto_nuevo:		; El punto a donde lleva el desplazamiento
	call lee_desplazamiento		;cc87   ; lo que se mueve, con su escala y sus signos
	ld bc,(0cfb0h)		;cc8a   ; el punto donde esta el lapiz
	ld a,c			;cc8e
	bit 6,(iy+000h)		;cc8f   ; los signos
	jr z,punto_nuevo_1		;cc93
	sub e			;cc95   ; hacia la izquierda
	jp punto_nuevo_2		;cc96
punto_nuevo_1:
	add a,e			;cc99   ; o hacia la derecha
punto_nuevo_2:
	ld c,a			;cc9a
	ld a,b			;cc9b
	bit 7,(iy+000h)		;cc9c   ; los signos
	jr z,punto_nuevo_3		;cca0
	sub d			;cca2
	jr nc,punto_nuevo_5		;cca3
	sub 050h		;cca5   ; 176 lineas: da la vuelta
	jp punto_nuevo_5		;cca7
punto_nuevo_3:
	add a,d			;ccaa
	jr c,punto_nuevo_4		;ccab
	cp 0b0h		;ccad
	jr c,punto_nuevo_5		;ccaf
punto_nuevo_4:
	sub 0b0h		;ccb1
punto_nuevo_5:
	ld b,a			;ccb3
	ret			;ccb4
lee_desplazamiento:		; Lo que se mueve, con su escala y sus signos
	ld a,(0cf2bh)		;ccb5   ; la escala del trozo
	and a			;ccb8
	jp nz,lee_desplazamiento_1		;ccb9
	ld e,(ix+001h)		;ccbc   ; de tamanio natural
	ld d,(ix+002h)		;ccbf   ; el segundo
	jp lee_desplazamiento_2		;ccc2
lee_desplazamiento_1:
	ld d,000h		;ccc5
	ld e,(ix+002h)		;ccc7   ; el segundo
	call a_escala		;ccca   ; multiplica por B y divide entre ocho
	ld c,l			;cccd
	ld e,(ix+001h)		;ccce   ; el primer numero
	call a_escala		;ccd1   ; multiplica por B y divide entre ocho
	ld d,c			;ccd4
	ld e,l			;ccd5
lee_desplazamiento_2:
	ld a,(0cf2ch)		;ccd6   ; los signos del trozo
	xor (ix+000h)		;ccd9   ; la orden
	ld (0cfadh),a		;ccdc   ; guarda los signos
	ret			;ccdf
a_escala:		; Multiplica por B y divide entre ocho: los trozos se pueden pintar mas pequenios
	ld hl,00000h		;cce0
	ld b,a			;cce3
a_escala_1:
	add hl,de			;cce4
	djnz a_escala_1		;cce5
	srl h		;cce7
	rr l		;cce9
	srl h		;cceb
	rr l		;cced
	srl h		;ccef
	rr l		;ccf1
	ret			;ccf3
rellena:		; Rellena desde un punto, linea a linea, con la trama
	push iy		;ccf4
	push ix		;ccf6
	ld (0cf2fh),sp		;ccf8   ; guarda la pila: la usa para apuntar los puntos que faltan
	ld ix,0d4c6h		;ccfc   ; la trama
	push ix		;cd00
	ld (0cf2dh),bc		;cd02   ; guarda el punto donde se empieza a rellenar
	ld c,a			;cd06
	ld b,008h		;cd07
rellena_1:
	ld a,(de)			;cd09   ; el dibujo de la trama
	or (hl)			;cd0a   ; junta trama y puntos
	xor c			;cd0b
	inc hl			;cd0c
	inc de			;cd0d
	ld (ix+000h),a		;cd0e
	inc ix		;cd11
	djnz rellena_1		;cd13
	pop ix		;cd15
	ld hl,0d4ceh		;cd17   ; sitio de paso
	ld (hl),0ffh		;cd1a
	inc hl			;cd1c
	ld b,0b0h		;cd1d   ; 176 lineas
rellena_2:
	ld (hl),000h		;cd1f   ; una marca por linea: 0, vacia
	inc hl			;cd21
	djnz rellena_2		;cd22
	ld (hl),0ffh		;cd24
	ld bc,(0cf2dh)		;cd26   ; el punto donde se empieza a rellenar
	ld d,000h		;cd2a
rellena_3:
	call mascara_del_punto		;cd2c   ; el bit del punto, y su direccion
	call para_leer		;cd2f   ; prepara la VRAM para leer de HL
	in a,(098h)		;cd32   ; esta ya pintado?
	and e			;cd34
	jp nz,rellena_23		;cd35
	ld a,01eh		;cd38
	ex af,af'			;cd3a
	ld hl,0ffffh		;cd3b
	push hl			;cd3e
rellena_4:
	ld a,d			;cd3f
	and 0fch		;cd40
	ld d,a			;cd42
	call mascara_del_punto		;cd43   ; el bit del punto, y su direccion
	ld a,b			;cd46
	bit 7,d		;cd47
	jr z,rellena_5		;cd49
	inc b			;cd4b
	jp rellena_6		;cd4c
rellena_5:
	dec b			;cd4f
rellena_6:
	push bc			;cd50
	exx			;cd51
	ld l,a			;cd52
	ld h,000h		;cd53
	ld de,0d4cfh		;cd55
	add hl,de			;cd58
	push hl			;cd59
	pop iy		;cd5a
	and 007h		;cd5c
	ld (0cd63h),a		;cd5e
	ld d,(ix+000h)		;cd61
	pop bc			;cd64
	ld a,b			;cd65
	cp 0b0h		;cd66   ; fuera por abajo
	call c,mascara_del_punto		;cd68   ; el bit del punto, y su direccion
	exx			;cd6b
	bit 7,d		;cd6c
	exx			;cd6e
	jr z,rellena_7		;cd6f
	ld c,(iy+001h)		;cd71   ; cuantos dibujos, uno dentro de otro
	jp rellena_8		;cd74
rellena_7:
	ld c,(iy-001h)		;cd77
rellena_8:
	exx			;cd7a
rellena_9:
	srl e		;cd7b
	jr nc,rellena_10		;cd7d
	ld e,080h		;cd7f
	inc hl			;cd81
	inc hl			;cd82
	inc hl			;cd83
	inc hl			;cd84
	inc hl			;cd85
	inc hl			;cd86
	inc hl			;cd87
	inc hl			;cd88
	exx			;cd89
	inc hl			;cd8a
	inc hl			;cd8b
	inc hl			;cd8c
	inc hl			;cd8d
	inc hl			;cd8e
	inc hl			;cd8f
	inc hl			;cd90
	inc hl			;cd91
	exx			;cd92
rellena_10:
	inc c			;cd93
	jr z,rellena_11		;cd94
	call para_leer		;cd96   ; prepara la VRAM para leer de HL
	in a,(098h)		;cd99   ; un byte vacio entero?
	and e			;cd9b
	jr z,rellena_9		;cd9c
rellena_11:
	dec c			;cd9e
	ld (iy+000h),c		;cd9f   ; los signos
	jp rellena_17		;cda2
rellena_12:
	call para_leer		;cda5   ; prepara la VRAM para leer de HL
	in a,(098h)		;cda8   ; un punto
	ld (0d4c5h),a		;cdaa   ; guarda el byte de la pantalla
	and e			;cdad
	jp nz,rellena_21		;cdae
	call para_escribir		;cdb1   ; prepara la VRAM para escribir en HL
	exx			;cdb4
	ld a,d			;cdb5
	exx			;cdb6
	and e			;cdb7
	or (ix-001h)		;cdb8
	out (098h),a		;cdbb   ; lo pinta
	push de			;cdbd
	call pinta_color		;cdbe   ; pone el color en el byte de ese punto
	pop de			;cdc1
	ld a,c			;cdc2
	or a			;cdc3
	jp z,rellena_21		;cdc4
	bit 1,d		;cdc7
	jr nz,rellena_16		;cdc9
	exx			;cdcb
	ld e,a			;cdcc
	ld a,c			;cdcd
	or a			;cdce
	jp z,rellena_13		;cdcf
	cp e			;cdd2
	jp c,rellena_13		;cdd3
	exx			;cdd6
	ld a,d			;cdd7
	or 003h		;cdd8
	ld d,a			;cdda
	jp rellena_16		;cddb
rellena_13:
	call para_leer		;cdde   ; prepara la VRAM para leer de HL
	in a,(098h)		;cde1   ; lee de la VRAM
	exx			;cde3
	and e			;cde4
	jr nz,rellena_14		;cde5
	scf			;cde7
rellena_14:
	bit 0,d		;cde8
	jp nz,rellena_15		;cdea
	jr nc,rellena_16		;cded
	ex af,af'			;cdef
	dec a			;cdf0
	jr z,rellena_22		;cdf1
	ex af,af'			;cdf3
	push bc			;cdf4   ; un hueco nuevo: lo apunta en la pila
	set 0,d		;cdf5
	jp rellena_16		;cdf7
rellena_15:
	jp c,rellena_16		;cdfa
	res 0,d		;cdfd
rellena_16:
	dec c			;cdff
rellena_17:
	sla e		;ce00
	jp nc,rellena_12		;ce02
	ld e,001h		;ce05
rellena_18:
	dec hl			;ce07
	dec hl			;ce08
	dec hl			;ce09
	dec hl			;ce0a
	dec hl			;ce0b
	dec hl			;ce0c
	dec hl			;ce0d
	dec hl			;ce0e
	call para_leer		;ce0f   ; prepara la VRAM para leer de HL
	in a,(098h)		;ce12   ; lee de la VRAM
	exx			;ce14
	dec hl			;ce15
	dec hl			;ce16
	dec hl			;ce17
	dec hl			;ce18
	dec hl			;ce19
	dec hl			;ce1a
	dec hl			;ce1b
	dec hl			;ce1c
	or a			;ce1d
	jr nz,rellena_20		;ce1e
	exx			;ce20
	bit 1,d		;ce21
	exx			;ce23
	jr nz,rellena_19		;ce24
	call para_leer		;ce26   ; prepara la VRAM para leer de HL
	in a,(098h)		;ce29   ; lee de la VRAM
	or a			;ce2b
	jr nz,rellena_20		;ce2c
	exx			;ce2e
	bit 0,d		;ce2f
	exx			;ce31
	jr z,rellena_20		;ce32
rellena_19:
	exx			;ce34
	call para_escribir		;ce35   ; el byte entero
	exx			;ce38
	ld a,d			;ce39
	exx			;ce3a
	out (098h),a		;ce3b   ; a la VRAM
	push de			;ce3d
	call pinta_color		;ce3e   ; pone el color en el byte de ese punto
	pop de			;ce41
	ld a,c			;ce42
	sub 008h		;ce43
	ld c,a			;ce45
	jr c,rellena_21		;ce46
	jp rellena_18		;ce48
rellena_20:
	exx			;ce4b
	jp rellena_12		;ce4c
rellena_21:
	ex af,af'			;ce4f
	inc a			;ce50
	ex af,af'			;ce51
	pop bc			;ce52
	ld a,b			;ce53
	inc a			;ce54
	jp nz,rellena_4		;ce55
rellena_22:
	ld bc,(0cf2dh)		;ce58   ; el punto donde se empieza a rellenar
	bit 7,d		;ce5c
	jr nz,rellena_23		;ce5e
	set 7,d		;ce60
	inc b			;ce62
	ld a,b			;ce63   ; fuera?
	cp 0b0h		;ce64
	jp c,rellena_3		;ce66
rellena_23:
	ld sp,(0cf2fh)		;ce69   ; la pila guardada
	pop ix		;ce6d   ; repone los registros
	pop iy		;ce6f
	ret			;ce71
mascara_del_punto:		; El bit del punto, y su direccion
	push bc			;ce72
	call punto_a_direccion		;ce73   ; la direccion del punto
	ld bc,0ce7fh		;ce76
	add a,c			;ce79
	ld c,a			;ce7a
	ld a,(bc)			;ce7b
	ld e,a			;ce7c
	pop bc			;ce7d
	ret			;ce7e

; ----------------------------------------------------------------------
; DATOS puntos: Un bit por columna
;   0xce7f..0xce87  (8 bytes)
DATA_puntos:
	defb 080h,040h,020h,010h,008h,004h,002h,001h	; ce7f  .@ .....

; ======================================================================
; CODIGO 0xce87..0xcf27  (160 bytes)
; ======================================================================


recta:		; De un punto a otro
	ld a,c			;ce87
	cp b			;ce88
	jr nc,recta_1		;ce89   ; que lado es mas largo?
	ld l,c			;ce8b
	push de			;ce8c
	xor a			;ce8d
	ld e,a			;ce8e
	jr recta_2		;ce8f
recta_1:
	or c			;ce91
	ret z			;ce92
	ld l,b			;ce93
	ld b,c			;ce94
	push de			;ce95
	ld d,000h		;ce96
recta_2:
	ld h,b			;ce98
	ld a,b			;ce99
	rra			;ce9a
recta_3:
	add a,l			;ce9b
	jr c,recta_4		;ce9c
	cp h			;ce9e
	jr c,recta_5		;ce9f
recta_4:
	sub h			;cea1
	ld c,a			;cea2
	exx			;cea3
	pop bc			;cea4   ; un paso en los dos sentidos
	push bc			;cea5
	jr recta_6		;cea6
recta_5:
	ld c,a			;cea8
	push de			;cea9
	exx			;ceaa
	pop bc			;ceab
recta_6:
	ld hl,(0cfb0h)		;ceac   ; el punto donde esta el lapiz
	ld a,b			;ceaf
	add a,h			;ceb0
	ld b,a			;ceb1
	ld a,c			;ceb2
	inc a			;ceb3
	add a,l			;ceb4
	jr c,recta_8		;ceb5
	jr z,recta_9		;ceb7
recta_7:
	dec a			;ceb9
	ld c,a			;ceba
	call pinta_punto		;cebb   ; el punto
	exx			;cebe
	ld a,c			;cebf
	djnz recta_3		;cec0
	pop de			;cec2
	ret			;cec3
recta_8:
	jr z,recta_7		;cec4
recta_9:
	ld a,067h		;cec6   ; error 103: se sale
	jp sale_con_error		;cec8
pinta_punto:		; Pinta el punto (C, B)
	ld (0cfb0h),bc		;cecb   ; guarda el punto donde esta el lapiz
	call punto_a_direccion		;cecf   ; la direccion del punto
	ld b,a			;ced2
	inc b			;ced3
	ld a,0feh		;ced4
pinta_punto_1:
	rrca			;ced6
	djnz pinta_punto_1		;ced7
	ld b,a			;ced9   ; un cero en el bit del punto
	call para_leer		;ceda   ; prepara la VRAM para leer de HL
	in a,(098h)		;cedd   ; lee de la VRAM
	ld c,(iy+002h)		;cedf   ; como se pinta
	bit 0,c		;cee2
	jr nz,pinta_punto_2		;cee4
	and b			;cee6   ; quitar, poner o cambiar
pinta_punto_2:
	bit 2,c		;cee7
	jr nz,pinta_punto_3		;cee9
	xor b			;ceeb
	cpl			;ceec
pinta_punto_3:
	ld b,a			;ceed
	call para_escribir		;ceee   ; prepara la VRAM para escribir en HL
	ld a,b			;cef1
	out (098h),a		;cef2   ; el punto
pinta_color:		; Pone el color en el byte de ese punto
	set 5,h		;cef4   ; los colores, 0x2000 mas alla
	ld de,(0cfb2h)		;cef6   ; el color y su mascara
	call para_leer		;cefa   ; prepara la VRAM para leer de HL
	in a,(098h)		;cefd   ; lee de la VRAM
	xor e			;ceff
	and d			;cf00
	xor e			;cf01
	push af			;cf02
	call para_escribir		;cf03   ; prepara la VRAM para escribir en HL
	pop af			;cf06
	out (098h),a		;cf07   ; y su color
	res 5,h		;cf09
	ret			;cf0b
punto_a_direccion:		; La direccion del punto (C, B)
	ld a,0afh		;cf0c   ; 175 menos la altura: el cero, abajo
	sub b			;cf0e
	jp c,recta_9		;cf0f   ; fuera de la pantalla
	ld b,a			;cf12
	and 007h		;cf13   ; la linea de la casilla
	ld l,a			;cf15
	ld a,c			;cf16
	and 0f8h		;cf17
	or l			;cf19
	ld l,a			;cf1a
	ld a,b			;cf1b
	srl a		;cf1c
	srl a		;cf1e
	srl a		;cf20
	ld h,a			;cf22
	ld a,c			;cf23
	and 007h		;cf24
	ret			;cf26

; ----------------------------------------------------------------------
; DATOS var_dibujo: Por donde va el dibujo, su escala, sus signos y la pila
;   guardada
;   0xcf27..0xcf31  (10 bytes)
DATA_var_dibujo:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cf27  ..........

; ======================================================================
; CODIGO 0xcf31..0xcf5f  (46 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El arranque. Se ejecuta una vez: despues, en este sitio se guarda la linea que escribe el jugador.
; ----------------------------------------------------------------------
arranca:
	call con_toda_la_ram		;cf31   ; las ranuras, con toda la RAM
	ld a,(00102h)		;cf34   ; la palabra vacia
	ld (0d0bfh),a		;cf37   ; guarda la palabra vacia
	ld (0cfcbh),sp		;cf3a   ; guarda la pila al arrancar
	ld ix,0d0c5h		;cf3e   ; las marcas
	ld hl,0d1bdh		;cf42
	ld b,008h		;cf45
	xor a			;cf47
arranca_1:
	ld (hl),a			;cf48
	inc hl			;cf49
	djnz arranca_1		;cf4a
	res 2,(ix-003h)		;cf4c
	ld hl,(00108h)		;cf50   ; trae trozos repetidos?
	ld a,l			;cf53
	or h			;cf54
	jp z,otra_partida		;cf55
	set 2,(ix-003h)		;cf58
	jp otra_partida		;cf5c   ; vuelve al principio

; ----------------------------------------------------------------------
; DATOS resto_de_linea: El sitio de la linea
;   0xcf5f..0xcfaa  (75 bytes)
DATA_resto_de_linea:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cf5f  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cf6f  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cf7f  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cf8f  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cf9f  ...........

; ----------------------------------------------------------------------
; DATOS var_linea: La linea y los dibujos: donde esta el cursor, cuantas
;   letras, colores, y 16 bytes para pintar letras
;   0xcfaa..0xcfd0  (38 bytes)
DATA_var_linea:
	defb 031h,0cfh,000h,000h,000h,000h,000h,000h,0f1h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh	; cfaa  1...............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cfba  ................
	defb 000h,000h,000h,000h,000h,000h	; cfca

; ----------------------------------------------------------------------
; DATOS palabra_pendiente: La palabra que se esta juntando, hasta 40 letras
;   0xcfd0..0xcff8  (40 bytes)
DATA_palabra_pendiente:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cfd0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cfe0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cff0  ........

; ----------------------------------------------------------------------
; DATOS var_frase: Por donde va la frase, los procesos abiertos y el DOALL
;   0xcff8..0xd009  (17 bytes)
DATA_var_frase:
	defb 0d0h,0cfh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cff8  ................
	defb 000h	; d008

; ----------------------------------------------------------------------
; DATOS ventanas_guardadas: Diez fichas de 16 bytes, una por ventana
;   0xd009..0xd0a9  (160 bytes)
DATA_ventanas_guardadas:
	defb 000h,000h,000h,000h,0f1h,000h,000h,017h,020h,02ah,017h,000h,000h,000h,000h,040h	; d009  ........ *.....@
	defb 000h,000h,000h,000h,0f1h,000h,000h,017h,020h,02ah,017h,000h,000h,000h,000h,040h	; d019  ........ *.....@
	defb 000h,000h,000h,000h,0f1h,000h,000h,017h,020h,02ah,017h,000h,000h,000h,000h,040h	; d029  ........ *.....@
	defb 000h,000h,000h,000h,0f1h,000h,000h,017h,020h,02ah,017h,000h,000h,000h,000h,040h	; d039  ........ *.....@
	defb 000h,000h,000h,000h,0f1h,000h,000h,017h,020h,02ah,017h,000h,000h,000h,000h,040h	; d049  ........ *.....@
	defb 000h,000h,000h,000h,0f1h,000h,000h,017h,020h,02ah,017h,000h,000h,000h,000h,040h	; d059  ........ *.....@
	defb 000h,000h,000h,000h,0f1h,000h,000h,017h,020h,02ah,017h,000h,000h,000h,000h,040h	; d069  ........ *.....@
	defb 000h,000h,000h,000h,0f1h,000h,000h,017h,020h,02ah,017h,000h,000h,000h,000h,040h	; d079  ........ *.....@
	defb 000h,000h,000h,000h,0f1h,000h,000h,017h,020h,02ah,017h,000h,000h,000h,000h,040h	; d089  ........ *.....@
	defb 000h,000h,000h,000h,0f9h,000h,000h,003h,00dh,010h,003h,000h,000h,000h,000h,040h	; d099  ...............@

; ----------------------------------------------------------------------
; DATOS var_azar: El numero al azar y la ventana de ahora
;   0xd0a9..0xd0ac  (3 bytes)
DATA_var_azar:
	defb 000h,000h,000h	; d0a9

; ----------------------------------------------------------------------
; DATOS var_ventana: La ventana de ahora, y por debajo de las marcas, el
;   estado del interprete
;   0xd0ac..0xd0c5  (25 bytes)
DATA_var_ventana:
	defb 0ffh,0ffh,000h,000h,0f1h,000h,000h,017h,020h,02ah,017h,000h,000h,000h,000h,040h	; d0ac  ........ *.....@
	defb 000h,000h,078h,000h,000h,000h,000h,000h,000h	; d0bc  ..x......
