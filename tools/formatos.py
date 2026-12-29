"""Los dibujos, los textos y las tablas de la cinta, leidos como los lee el juego."""
import os

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
with open(os.path.join(RAIZ, "work", "juego.raw"), "rb") as _f:
    M = bytes(0x100) + _f.read()
RIVALES = ("Sparring", "José A. Hernando", "Luca De Lorenzi", "Bo Jacobsen", "Stefano Cassi", "Whitaker")
BOXEADORES = {"poli": 0x5B13, "sparring": 0x5B1B, "hernando": 0x5B23, "de_lorenzi": 0x5B2B, "jacobsen": 0x5B33, "cassi": 0x5B3B, "whitaker": 0x5B43, "poli_entrena": 0x5B4B}
DIRECCIONES = ("", "arriba", "arriba y derecha", "arriba e izquierda", "abajo", "abajo y derecha", "abajo e izquierda", "derecha", "izquierda")
GOLPES, GUARDIAS = 0x705D, 0x70C9


def w(a):
    return M[a] | M[a + 1] << 8


def color(at):
    """(tinta, papel) del MSX para un color del Spectrum, como 0x9286"""
    b = at >> 3 & 8
    return M[0x5DDB + (at & 7 | b)], M[0x5DDB + (at >> 3 & 7 | b)]


def pieza(d):
    """[[1 tinta, 0 papel, -1 se ve lo de detras]...]"""
    alto, an, p = M[d], M[d + 1], d + 2
    out = []
    for _ in range(alto):
        fila = []
        for _ in range(an):
            deja, tinta = M[p], M[p + 1]
            p += 2
            fila += [1 if tinta >> k & 1 else -1 if deja >> k & 1 else 0 for k in range(7, -1, -1)]
        out.append(fila)
    return out


def figura(z):
    """{(y, x): 1 tinta o 0 papel}; el bit 15 le da la vuelta"""
    d, g = z & 0x7FFF, {}
    for i in range(M[d + 2]):
        q = d + 3 + 4 * i
        for y, f in enumerate(pieza(w(q + 2))):
            for x, v in enumerate(f):
                if v >= 0:
                    g[M[q] + y, M[q + 1] + x] = v
    if z >> 15:
        g = {(y, 8 * M[d + 1] - 1 - x): v for (y, x), v in g.items()}
    return g


def posturas(tabla, mira=2, n=24):
    """Las figuras de una de las cuatro listas"""
    z = w(tabla + 2 * mira)
    d = z & 0x7FFF
    return [w(d + 2 * k) | z & 0x8000 if not (n == 24 and k == 20) else [w(w(d + 40) + 2 * j) for j in range(4)] for k in range(n)]


def imagen(d):
    """(puntos, colores): lineas de 0 y 1, y (tinta, papel) por caracter"""
    an, al, c = (M[d] & 0x3F) // 2, M[d + 1] & 0x7F, w(d + 2)
    pt = [[M[d + 4 + an * y + x // 8] >> 7 - x % 8 & 1 for x in range(8 * an)] for y in range(al)]
    if c >> 15:
        co = [[color(M[c & 0x7FFF])] * an for _ in range((al + 7) // 8)]
    else:
        co = [[color(M[c + an * y + x]) for x in range(an)] for y in range((al + 7) // 8)]
    return pt, co


def letra(c):
    return [[M[0x5E34 + 8 * c + y] >> 7 - x & 1 for x in range(8)] for y in range(8)]


def simbolo(k, base=0xA2F5):
    d = w(base + 2 * k)
    return [[M[d + 2 * y + x // 8] >> 7 - x % 8 & 1 for x in range(16)] for y in range(16)]


def clave(fila, col, tarjeta=2):
    """Los cuatro simbolos, como en 0xA110. fila y col, desde 0"""
    f, c, t = fila, col, tarjeta
    b = (32 * f + 32 * c + 64 * (t + 1)) % 10
    return (16 * f + 32 * c + 8 * t) % 10, (16 * (f + 1) + c + 8 + t) % 10, b, (f + 2 * c + 3 + b) % 10


def golpe(tabla, direccion, distancia):
    """(postura, danio, donde)"""
    a = tabla + 12 * direccion + 3 * distancia
    return M[a], M[a + 1], M[a + 2]
