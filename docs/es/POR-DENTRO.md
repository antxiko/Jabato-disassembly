# Por dentro

## Rehacer las cintas

Las cintas no se distribuyen. Con las tuyas en la raíz como `jabato_a.tsx` (56.625 bytes, sha1 `275be701c4f21d3e27d63a50ba140114c7f1c88e`) y `jabato_b.tsx` (57.686 bytes, sha1 `acf7d26ec436f567c21d07ca9034b77a521dd20a`):

    make              # trazado, listados, las cintas montadas byte a byte y comprobaciones
    make test         # las pruebas del listado
    make test_juego   # las pruebas del juego, con las dos soluciones (necesitan gcc y una BIOS de MSX)
    make imagenes     # las pantallas (necesita PIL)
    make gif          # las escenas
    make web          # las páginas, con Jekyll

`make verify` reensambla los trece listados, monta con ellos las dos caras y las compara enteras con las originales.

Para jugar escribiendo órdenes desde la línea de comandos: `python tools/partida.py a "COGER CINTURON" "INVENTARIO"`.

## Las cifras

| | |
|---|---|
| bytes en los trece listados | 96.649 |
| de ellos, código | 8.126 |
| y datos, con nombre | 88.523 |
| bytes sin identificar | 0 |
| instrucciones | 4.075 |
| instrucciones comentadas | 1.620 (39,8 %) |
| rutinas y etiquetas | 630 |

No se ha probado en un MSX de verdad.

## Los listados

| | Qué es |
|---|---|
| `interprete.asm` | el programa: el intérprete DAAD, igual en las dos caras |
| `aventura_a.asm`, `aventura_b.asm` | cada parte: vocabulario, textos, conexiones, objetos y órdenes, **con todo escrito al lado** |
| `dibujos_a.asm`, `dibujos_b.asm` | los dibujos, orden a orden |
| `portada.asm` | la pantalla de carga |
| `ranuras.asm` | busca dónde está la RAM |
| `sube_datos_0.asm`, `sube_datos_1a.asm`, `sube_datos_1b.asm`, `sube_dibujos_a.asm`, `sube_dibujos_b.asm`, `sube_interprete.asm` | llevan cada fichero a su sitio |

| En `interprete.asm` | |
|---|---|
| `describe` (0xB132) | describir una localidad |
| `turno` (0xB19C) | un turno |
| `ejecuta_proceso` (0xB22F) | ejecutar un proceso |
| `orden_siguiente` (0xB27D) | ejecutar una orden |
| `pesa_con_lo_de_dentro` (0xBAE8) | lo que pesa un objeto, con lo de dentro |
| `lista_objetos` (0xBC11) | listar objetos |
| `lee_orden` (0xBCC5) | entender lo que escribe el jugador |
| `busca_palabra` (0xBE75) | buscar una palabra |
| `al_azar` (0xBF6A) | el azar |
| `escribe_texto` (0xBFDE) | escribir un texto |
| `edita_linea` (0xC03D) | pedir una línea |
| `pon_ventana` (0xC300) | cambiar de ventana |
| `dibuja_letra` (0xC5E5) | dibujar una letra |
| `graba` (0xC81A) | grabar la partida |
| `carga` (0xC87C) | cargarla |
| `pinta_dibujo` (0xC975) | pintar un dibujo |
| `rellena` (0xCCF4) | rellenar |
| `recta` (0xCE87) | una recta |

## Cómo está hecho

- **El programa no sabe nada de Jabato.** Es DAAD, el sistema con que Aventuras AD hacía sus juegos para varios ordenadores. Lee una base de datos y la obedece. La marca `DAADV1.0` está en el nombre con que graba las partidas, junto a las siglas TJG, que serán de Tim Gilbert (suposición: sale en los créditos como Timoteo Juan Gilberts).
- **La lógica son tablas**: 544 filas en la primera parte y 540 en la segunda. Cada fila dice para qué verbo y qué nombre vale, y qué hacer. Hay 109 órdenes posibles.

| Un ejemplo, de `aventura_a.asm` | |
|---|---|
| `DAR ROSA: AT 10; ZERO 73; CARRIED 9; PLACE 9,0; MESSAGE 118; SET 73; DONE` | en la localidad 10, si la vestal sigue ahí y llevas la rosa: se la queda, sale el mensaje 118 y queda apuntado |

- **Los textos van comprimidos**: 128 trozos de letras que se repiten mucho ocupan un solo byte cada uno. Y con los bits al revés, así que en la cinta no se lee nada.
- **Los dibujos son instrucciones**, no imágenes: punto, línea, rellenar, texto, color. Por eso caben 59 en la primera parte y 62 en la segunda, en 12 KB cada una.

![una pantalla dibujándose](../imagenes/se_dibuja.gif)

- **Letras de seis puntos de ancho**, para que quepan 42 por línea. Cada una cae a caballo entre dos casillas, y hay cuatro trocitos de código para los cuatro casos (0xC699).
- **La línea que escribes se guarda encima del arranque**: ese código ya no hace falta (0xCF31).
- **Los elegidos por el azar.** Fideo y el carcelero echan un dado del 1 al 100 en cada turno.
- **No hay sonido.** La orden de pitar existe, y en este ordenador no hace nada (0xB628).
