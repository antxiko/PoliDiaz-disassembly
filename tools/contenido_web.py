#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Poli Díaz'
EDITOR = 'Opera Soft'
ANIO = 1990
REPOSITORIO = 'https://github.com/antxiko/PoliDiaz-disassembly'
SHA1 = '145fcb5aa4ae58146de687fb44aa6a1c3a2f3564'
TAM = 45825
CODIGO = 10933
DATOS = 34892
RUTINAS = 591
INSTRUCCIONES = 5472
COMENTARIOS = 4874


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Poli D&iacute;az</em> es un juego de Opera Soft de 1990 para MSX. Todos los derechos sobre el juego siguen siendo de '
       'sus titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se '
       'distribuye.',
 'en': '<em>Poli D&iacute;az</em> is a 1990 Opera Soft game for the MSX. All rights in the game remain with their holders. This '
       'is preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Poli D&iacute;az - desensamblado comentado',
        'claim': 'Boxeo con el Potro de Vallecas, del sparring al <b>t&iacute;tulo mundial</b>. Aqu&iacute; est&aacute; <b>la '
                 'tarjeta de claves entera</b>, dos <b>trucos de teclas escondidos</b> y un rival que hace trampa: <b>mira lo '
                 'que pulsas</b>.',
        'ficha': ['Opera Soft - <b>1990</b>',
                  '<b>uno o dos</b> jugadores',
                  '<b>cinta</b>',
                  '<b>MSX</b>, 64 KB',
                  'Volcado <b>145fcb5a...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>los datos de la cinta</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro.'},
 'en': {'titulo': 'Poli D&iacute;az - commented disassembly',
        'claim': 'Boxing with the Colt of Vallecas, from the sparring partner to the <b>world title</b>. Here are <b>the whole '
                 'code card</b>, two <b>hidden key cheats</b> and a rival who does not play fair: <b>he watches what you '
                 'press</b>.',
        'ficha': ['Opera Soft - <b>1990</b>',
                  '<b>one or two</b> players',
                  '<b>tape</b>',
                  '<b>MSX</b>, 64 KB',
                  'Dump <b>145fcb5a...</b>'],
        'aviso': "<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>the tape's own "
                 'data</b> or from <b>running it</b> on an emulator of ours.'}}

PAGINAS = [[('THE-GAME.html', 'EL-JUEGO.html', 'The game', 'El juego', 'keys, menus and rules', 'teclas, men&uacute;s y reglas'),
  ('THE-CODE.html', 'LA-CLAVE.html', 'The code', 'La clave', 'the whole card, rebuilt', 'la tarjeta entera, rehecha'),
  ('HOW-TO-WIN.html',
   'COMO-SE-GANA.html',
   'How to win',
   'C&oacute;mo se gana',
   'every punch, every guard, every rival',
   'cada golpe, cada guardia, cada rival'),
  ('THE-DRAWINGS.html',
   'LOS-DIBUJOS.html',
   'The drawings',
   'Los dibujos',
   'the boxers, the ring and the crowd',
   'los boxeadores, el cuadril&aacute;tero y el p&uacute;blico'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'one tune and three effects',
   'una m&uacute;sica y tres efectos'),
  ('THE-TEXTS.html',
   'LOS-TEXTOS.html',
   'The texts',
   'Los textos',
   'everything it says, translated',
   'todo lo que dice, traducido')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'two cheats and a trap',
   'dos trucos y una trampa')],
 [('UNDER-THE-HOOD.html', 'POR-DENTRO.html', 'Under the hood', 'Por dentro', 'how it is made', 'c&oacute;mo est&aacute; hecho')]]

VIEJAS = {}

LOGOTIPO = 'pantalla_carga.png'
