#!/usr/bin/env python3
"""Las imagenes de la web, dibujadas desde los datos de la cinta (tools/formatos.py): los boxeadores, las caras, los letreros y la tarjeta de la clave.

Uso: imagenes.py carpeta
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
from vdp import PALETA  # noqa: E402
from PIL import Image  # noqa: E402

P = [tuple(c) for c in PALETA]
FONDO, CIAN = (70, 95, 75), P[7]
CARAS = {"poli": 0x0B76, "sparring": 0x0BDB, "hernando": 0x0CA5, "de_lorenzi": 0x0D0A, "jacobsen": 0x0C40, "cassi": 0x0D6F, "whitaker": 0x0DD4}


def tira(gs, s=3):
    c = [(min(x for _y, x in g), min(y for y, _x in g), max(x for _y, x in g) + 1, max(y for y, _x in g) + 1) for g in gs]
    al = max(k[3] - k[1] for k in c) + 6
    im = Image.new("RGB", (sum(k[2] - k[0] + 6 for k in c) * s, al * s), FONDO)
    x = 0
    for g, k in zip(gs, c):
        for (j, i), v in g.items():
            a, b = (x + 3 - k[0] + i) * s, (al - 3 - k[3] + j) * s
            im.paste(P[15] if v else P[1], (a, b, a + s, b + s))
        x += k[2] - k[0] + 6
    return im


def imagen(d, s=1):
    pt, co = F.imagen(d)
    im = Image.new("RGB", (len(pt[0]), len(pt)))
    for y, f in enumerate(pt):
        for x, v in enumerate(f):
            im.putpixel((x, y), P[co[y // 8][x // 8][0 if v else 1] or 1])
    return im.resize((im.width * s, im.height * s), 0)


def junta(ims, hueco=12, fondo=P[1]):
    im = Image.new("RGB", (sum(i.width + hueco for i in ims) - hueco, max(i.height for i in ims)), fondo)
    x = 0
    for i in ims:
        im.paste(i, (x, im.height - i.height))
        x += i.width + hueco
    return im


def ventana(s=2):
    """El cuadrilatero vacio, como viene en la cinta: 32 por 17 caracteres"""
    im = Image.new("RGB", (256, 136))
    for y in range(136):
        for x in range(256):
            t, q = F.color(F.M[0x5019 + y // 8 * 32 + x // 8])
            im.putpixel((x, y), P[(t if F.M[0x3F19 + 32 * y + x // 8] >> 7 - x % 8 & 1 else q) or 1])
    return im.resize((256 * s, 136 * s), 0)


def pon_puntos(im, m, x, y, tinta, s=1):
    for j, f in enumerate(m):
        for i, v in enumerate(f):
            if v:
                im.paste(tinta, (x + i * s, y + j * s, x + i * s + s, y + j * s + s))


def pon_simbolo(im, n, x, y, tinta, s=1):
    pon_puntos(im, F.simbolo(n), x, y, tinta, s)


def pon_letra(im, c, x, y, tinta, s=1):
    pon_puntos(im, F.letra(ord(c)), x, y, tinta, s)


def simbolos(s=3):
    im = Image.new("RGB", (5 * 20 * s, 2 * 20 * s), P[1])
    for n in range(10):
        pon_simbolo(im, n, (n % 5 * 20 + 2) * s, (n // 5 * 20 + 2) * s, CIAN, s)
    return im


def tarjeta():
    """Las 234 claves: las filas de la A a la Z y las columnas de la 1 a la 9"""
    an, al, m = 78, 20, 24
    im = Image.new("RGB", (m + 9 * an, m + 26 * al), P[1])
    for c in range(9):
        im.paste((24, 24, 40) if c & 1 else (8, 8, 16), (m + c * an, m, m + c * an + an, im.height))
        pon_letra(im, str(c + 1), m + c * an + 32, 6, P[15], 1)
    for f in range(26):
        im.paste((60, 60, 90), (0, m + f * al, im.width, m + f * al + 1))
        pon_letra(im, chr(65 + f), 6, m + f * al + 6, P[15])
        for c in range(9):
            for k, n in enumerate(F.clave(f, c)):
                pon_simbolo(im, n, m + c * an + 5 + 17 * k, m + f * al + 3, CIAN)
    return im


def carga():
    with open(os.path.join(F.RAIZ, "work", "pantalla.raw"), "rb") as f:
        m = f.read()
    im = Image.new("RGB", (256, 192))
    px = im.load()
    for a in range(6144):
        for i in range(8):
            px[(a >> 3 & 31) * 8 + i, (a >> 8) * 8 + (a & 7)] = P[(m[6144 + a] >> 4 if m[a] & 0x80 >> i else m[6144 + a] & 15) or 1]
    return im.resize((512, 384), 0)


def letras(s=2):
    im = Image.new("RGB", (30 * 10 * s, 2 * 12 * s), P[1])
    for k in range(59):
        pon_puntos(im, F.letra(32 + k), (k % 30 * 10 + 1) * s, (k // 30 * 12 + 2) * s, CIAN, s)
    return im


def main(c):
    os.makedirs(c, exist_ok=True)

    def g(n, im):
        im.quantize(64, dither=Image.Dither.NONE).save(os.path.join(c, n + ".png"), optimize=True)
    for n in ("poli", "poli_entrena", "sparring", "hernando", "de_lorenzi", "jacobsen"):
        d, e = F.posturas(F.BOXEADORES[n], 3), F.posturas(F.BOXEADORES[n], 2)
        g("fig_" + n, tira([F.figura(z) for z in (d[0], d[6], d[14], d[16], d[21], e[0], e[12], d[19], d[20][0])]))
    p = F.posturas(F.BOXEADORES["poli"], 3)
    g("fig_golpes", tira([F.figura(p[k]) for k in range(10, 18)]))
    g("fig_guardias", tira([F.figura(p[k]) for k in (0, 4, 5, 6, 7, 8, 9)]))
    g("fig_arbitro", tira([F.figura(z) for z in F.posturas(0x76F9, 3, 6)]))
    g("fig_cartel", tira([F.figura(z) for z in F.posturas(0x7719, 2, 5)]))
    g("fig_publico", tira([F.figura(z) for z in (0x7161, 0x716C, 0x7177, 0x717E, 0x7185, 0x718C, 0x7197, 0x71A2, 0x71A9, 0x71B0)]))
    for n, d in CARAS.items():
        a, b = imagen(d, 3), imagen(0x0AA9, 3)                # la cara, encima del pecho
        im = Image.new("RGB", (b.width, b.height + 48), P[1])
        im.paste(b, (0, 48))
        im.paste(a, (0, 0))
        g("cara_" + n, im)
    g("letreros", junta([imagen(d, 2) for d in (0x0457, 0x0474, 0x0481, 0x048E, 0x07DF, 0x07FC, 0x0819, 0x0E39, 0x0E46, 0x0E60, 0x0E88)]))
    g("esquina", imagen(0x04C3, 2))
    g("sin_usar", imagen(0x0EB0, 2))
    g("grada", junta([imagen(d, 2) for d in (0x083E, 0x093E, 0x09E4, 0x0A54)]))
    g("cuadrilatero", ventana())
    g("letras", letras())
    g("simbolos", simbolos())
    g("tarjeta", tarjeta())
    carga().save(os.path.join(c, "pantalla_carga.png"), optimize=True)


if __name__ == "__main__":
    main(sys.argv[1])
