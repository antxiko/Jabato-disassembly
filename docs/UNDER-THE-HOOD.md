# Under the hood

## Rebuilding the tapes

The tapes are not distributed. With yours in the root as `jabato_a.tsx` (56,625 bytes, sha1 `275be701c4f21d3e27d63a50ba140114c7f1c88e`) and `jabato_b.tsx` (57,686 bytes, sha1 `acf7d26ec436f567c21d07ca9034b77a521dd20a`):

    make              # trace, listings, the tapes rebuilt byte for byte and checks
    make test         # the listing's tests
    make test_juego   # the game's tests, with both solutions (they need gcc and an MSX BIOS)
    make imagenes     # the screens (needs PIL)
    make gif          # the scenes
    make web          # the pages, with Jekyll

`make verify` reassembles the thirteen listings, rebuilds both sides from them and compares them whole with the originals.

To play by typing orders on the command line: `python tools/partida.py a "COGER CINTURON" "INVENTARIO"`.

## The numbers

| | |
|---|---|
| bytes in the thirteen listings | 96,649 |
| of them, code | 8,126 |
| and data, named | 88,523 |
| unidentified bytes | 0 |
| instructions | 4,075 |
| commented instructions | 1,622 (39.8%) |
| routines and labels | 630 |

It has not been tried on a real MSX.

## The listings

| | What it is |
|---|---|
| `interprete.asm` | the program: the DAAD interpreter, the same on both sides |
| `aventura_a.asm`, `aventura_b.asm` | each part: vocabulary, texts, connections, objects and orders, **with everything written out beside it** |
| `dibujos_a.asm`, `dibujos_b.asm` | the pictures, step by step |
| `portada.asm` | the loading screen |
| `ranuras.asm` | finds where the RAM is |
| `sube_datos_0.asm`, `sube_datos_1a.asm`, `sube_datos_1b.asm`, `sube_dibujos_a.asm`, `sube_dibujos_b.asm`, `sube_interprete.asm` | take each file to its place |

| In `interprete.asm` | |
|---|---|
| `describe` (0xB132) | describing a place |
| `turno` (0xB19C) | one turn |
| `ejecuta_proceso` (0xB22F) | running a process |
| `orden_siguiente` (0xB27D) | running an order |
| `pesa_con_lo_de_dentro` (0xBAE8) | what an object weighs, with its contents |
| `lista_objetos` (0xBC11) | listing objects |
| `lee_orden` (0xBCC5) | understanding what the player types |
| `busca_palabra` (0xBE75) | looking up a word |
| `al_azar` (0xBF6A) | chance |
| `escribe_texto` (0xBFDE) | writing a text |
| `edita_linea` (0xC03D) | asking for a line |
| `pon_ventana` (0xC300) | changing window |
| `dibuja_letra` (0xC5E5) | drawing a letter |
| `graba` (0xC81A) | saving the game |
| `carga` (0xC87C) | loading it |
| `pinta_dibujo` (0xC975) | painting a picture |
| `rellena` (0xCCF4) | filling |
| `recta` (0xCE87) | a straight line |

## How it is made

- **The program knows nothing about Jabato.** It is DAAD, the system Aventuras AD used to make its games for several computers. It reads a database and obeys it. The mark `DAADV1.0` is in the name it saves games under, next to the initials TJG, presumably Tim Gilbert's (our guess: the credits list him as Timoteo Juan Gilberts).
- **The logic is tables**: 544 rows in the first part and 540 in the second. Each row says which verb and noun it is for, and what to do. There are 109 possible orders.

| An example, from `aventura_a.asm` | |
|---|---|
| `DAR ROSA: AT 10; ZERO 73; CARRIED 9; PLACE 9,0; MESSAGE 118; SET 73; DONE` | "give rose": at place 10, if the Vestal is still there and you have the rose, she keeps it, message 118 comes out and it is noted down |

- **The texts are compressed**: 128 groups of letters that come up often take a single byte each. And with the bits reversed, so nothing can be read on the tape.
- **The pictures are instructions**, not images: dot, line, fill, text, colour. That is how 59 fit in the first part and 62 in the second, in 12 KB each.

![a screen being drawn](imagenes/se_dibuja.gif)

- **Letters six dots wide**, so that 42 fit on a line. Each one straddles two blocks, and there are four little pieces of code for the four cases (0xC699).
- **The line you type is stored on top of the start-up code**, which is no longer needed (0xCF31).
- **Chance.** Fideo and the jailer roll a die from 1 to 100 on every turn.
- **There is no sound.** The order to beep exists, and on this computer it does nothing (0xB628).
