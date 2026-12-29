# Por dentro

## Las cifras

| | |
|---|---|
| Volcado | sha1 `145fcb5aa4ae58146de687fb44aa6a1c3a2f3564` |
| Bytes en los listados | 45.825 |
| Código | 10.933 bytes |
| Datos, todos con nombre | 34.892 bytes |
| Instrucciones | 5.472, comentadas 4.874: el 89,1 % |

Reensamblados, los dos listados dan **la cinta entera, byte a byte**.

A mano van los nombres de las rutinas, de las variables y de los datos, y algunos comentarios. El resto lo escribe un programa nuestro a partir de esos nombres.

## Los dos listados

- `cargador.asm`: lo que se carga con `BLOAD"CAS:",R`.
- `juego.asm`: el juego, de 0x0100 a 0xB000. Solo una cuarta parte es programa; lo demás son dibujos y textos.

## Cómo piensan los rivales

Cada rival es una rutina que **hace de teclado**: en vez de leer teclas, devuelve las que él pulsaría. Por eso rival y jugador se mueven con las mismas reglas. En dos jugadores, se cambia esa rutina por la que lee las teclas de verdad.

Todos hacen lo mismo: se acercan en línea, pegan un golpe al azar en cuanto llegan, y se apartan unas imágenes.

## Un golpe

Cada boxeador es una ficha de 16 bytes: dónde está, qué hace, dónde pega, la energía, la postura. El golpe espera **diez imágenes menos la rapidez** del boxeador. Después dura tres, y al acabar se mira si alcanza.

El cuerpo tiene **ocho sitios**: cinco en la cara y tres en el tronco. Cada uno es un bit. Si la guardia del otro tiene todos los bits del golpe, no pasa nada.

## Cómo se pinta

La escena se monta en la memoria, en una ventana de 256 por 136 puntos, y después se copia a la pantalla. No hay ni un sprite. De cada figura se guarda antes **lo que había debajo**, para devolverlo en la imagen siguiente.

Cada boxeador son tres o cuatro piezas: cabeza, brazos, piernas y, en algunos, el pantalón. Los de espaldas son otros dibujos.

| En `juego.asm` | |
|---|---|
| `golpe` (0x7976) | el disparo: golpe o guardia |
| `cuenta_en_marcha` (0x7A70) | la cuenta, y si se levanta |
| `a_que_distancia` (0x7BA9) | a qué distancia está el otro |
| `dania_al_otro` (0x7C12) | el daño de un golpe |
| `cerebro_sparring` (0x7E20) | cómo pelea el sparring |
| `cerebro_cassi` (0x7F84) | cómo pelea Cassi, que mira tus teclas |
| `pinta_el_combate` (0x862E) | pintar a los tres, de atrás adelante |
| `truco_yhl` (0x9006) | el atajo de Y, H y L |
| `truco_dagon` (0x9021) | el truco de D, A, G, O y N |
| `puntua_el_asalto` (0x9088) | los puntos de un asalto |
| `despues_del_combate` (0x90ED) | la trampa de la clave |
| `pregunta_de_la_clave` (0xA110) | inventarse la clave |


## Comprobado

- Las **234 claves**, contra las que calcula el juego: 0 distintas.
- **46 posturas** de Poli, contra las que pinta el juego: 0 puntos distintos.
- El alcance, la guardia, el golpe en el mismo sitio y los 7 de más de Whitaker.
- Quién se levanta y quién no, con y sin el truco, y el atajo del menú.
- La trampa de la clave: sin la marca, el juego se queda parado.
- Cómo se reparten los puntos de un asalto.

**Sin comprobar:** no hemos jugado la carrera entera, del sparring a Whitaker. Los combates contra los demás se han montado escribiendo en la memoria qué rival toca. Tampoco hemos probado el joystick ni a dos jugadores. Y la tarjeta de papel no la hemos visto.

## Rehacerlo

Pon tu cinta en la raíz como `polidiaz.tsx` y ejecuta `make`. Con la BIOS de un MSX1 en la variable `MSX_BIOS`, `make imagenes`, `make gif`, `make sonidos` y `make test_juego` rehacen lo demás.
