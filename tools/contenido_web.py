#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Jabato'
EDITOR = 'Dinamic'
ANIO = 1989
REPOSITORIO = 'https://github.com/antxiko/Jabato-disassembly'
SHA1 = '275be701c4f21d3e27d63a50ba140114c7f1c88e'
TAM = 96649
CODIGO = 8126
DATOS = 88523
RUTINAS = 630
INSTRUCCIONES = 4075
COMENTARIOS = 1622


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Jabato</em> es un juego de Aventuras AD y Dinamic de 1989 para MSX. Todos los derechos sobre el juego siguen siendo '
       'de sus titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se '
       'distribuye.',
 'en': '<em>Jabato</em> is a 1989 Aventuras AD / Dinamic game for the MSX. All rights in the game remain with their holders. '
       'This is preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Jabato - desensamblado comentado',
        'claim': 'De una c&aacute;rcel romana a la tumba de Tutankam&oacute;n, escribiendo. Aqu&iacute; est&aacute; <b>el mapa '
                 'de las dos partes para moverse por &eacute;l</b>, con sus 76 pantallas y sus textos, <b>la soluci&oacute;n '
                 'entera</b>, y las dos claves, que no dan lo mismo. Y lo que sale al escribir <b>AD</b>: los cr&eacute;ditos, '
                 'las pullas y los ingredientes de una paella.',
        'ficha': ['Aventuras AD / Dinamic - <b>1989</b>',
                  'programa de <b>Manolo Gonz&aacute;lez</b>',
                  'direcci&oacute;n de <b>Andr&eacute;s Samudio</b>',
                  'cinta de <b>dos caras</b>',
                  '<b>MSX</b>, 64 KB',
                  '<b>2 partes</b>, con clave',
                  'Volcado <b>275be701...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada pantalla la dibuja <b>el propio juego</b>, ejecutado '
                 'en un emulador nuestro, llev&aacute;ndolo a cada localidad.'},
 'en': {'titulo': 'Jabato - commented disassembly',
        'claim': 'From a Roman prison to the tomb of Tutankhamun, by typing. Here is <b>a map of both parts to move around</b>, '
                 'with its 76 screens and their texts translated, <b>the whole solution</b>, and the two passwords, which are '
                 'not worth the same. Plus what comes out when you type <b>AD</b>: the credits, the digs and the ingredients of '
                 'a paella.',
        'ficha': ['Aventuras AD / Dinamic - <b>1989</b>',
                  'program by <b>Manolo Gonz&aacute;lez</b>',
                  'directed by <b>Andr&eacute;s Samudio</b>',
                  '<b>two-sided</b> tape',
                  '<b>MSX</b>, 64 KB',
                  '<b>2 parts</b>, with a password',
                  'Dump <b>275be701...</b>'],
        'aviso': '<b>There are no screenshots from another emulator here.</b> Every screen is drawn by <b>the game itself</b>, '
                 'run on an emulator of ours and taken to each place.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'how to talk to it, the friends and what you can carry',
   'c&oacute;mo se le habla, los amigos y lo que se puede llevar'),
  ('PART-ONE.html',
   'PRIMERA-PARTE.html',
   'Part one',
   'Primera parte',
   'the map to move around, with all its screens',
   'el mapa para moverse, con todas sus pantallas'),
  ('PART-TWO.html',
   'SEGUNDA-PARTE.html',
   'Part two',
   'Segunda parte',
   'the map to move around, with all its screens',
   'el mapa para moverse, con todas sus pantallas'),
  ('THE-SOLUTION.html',
   'LA-SOLUCION.html',
   'The solution',
   'La soluci&oacute;n',
   'both parts, step by step, and the two passwords',
   'las dos partes, paso a paso, y las dos claves')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'what AD says, the paving stone and the cub that counts screens',
   'lo que dice AD, el adoqu&iacute;n y la cr&iacute;a que cuenta pantallas')],
 [('UNDER-THE-HOOD.html',
   'POR-DENTRO.html',
   'Under the hood',
   'Por dentro',
   'DAAD, a program that knows nothing about Jabato',
   'DAAD, un programa que no sabe nada de Jabato')]]

VIEJAS = {}

LOGOTIPO = 'carga.png'
