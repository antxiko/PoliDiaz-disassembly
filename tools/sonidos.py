#!/usr/bin/env python3
"""La musica y los efectos: se ejecuta el motor de sonido del juego (0x8314), se apunta lo que escribe en el PSG y se sintetiza a su ritmo,
que no va con la interrupcion: en el menu, unos 48,7 pasos por segundo; en el combate, uno por imagen, 8,1. La campana se graba tal cual suena.

Uso: sonidos.py carpeta
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import partida as P  # noqa: E402
from maquina import HZ  # noqa: E402

MENU, COMBATE = 48.72, 8.14
SONIDOS = {"golpe": 0x8216, "al_aire": 0x822C}
INI, FIN, TOCA, PON, CALLA, MUSICA = 0xA43D, 0xA49A, 0x8314, 0x8298, 0x8307, 0x8252


def graba(nombre, tope=50 * 600):
    """([escrituras de cada paso], por cual vuelve a empezar o None)"""
    g = P.en_el_menu()
    g.hasta_pc(TOCA)
    g.z.iff = 0
    g.llama(CALLA)
    for _ in range(3):
        g.llama(TOCA)
    if nombre == "musica":
        g.llama(MUSICA)
    else:
        g.llama(PON, a=0, hl=SONIDOS[nombre])
    g.al_psg()
    out, vistos = [], {}
    for k in range(tope):
        e = bytes(g.mem[INI:FIN])
        if e in vistos:
            n, a = k - vistos[e], vistos[e]
            while a and out[a - 1] == out[a - 1 + n]:
                a -= 1
            return out[:a + n], a
        vistos[e] = k
        g.llama(TOCA)
        out.append([(r, v) for _t, r, v in g.al_psg() if r < 14])
        if not any(g.mem[INI + 24 * c] & 0x80 for c in range(3)):
            return out + [[]] * 2, None
    raise RuntimeError("no acaba: " + nombre)


def campana():
    """Los quince golpes con el tiempo que tarda el Z80: [escrituras de cada centesima]"""
    g = P.combate()
    g.z.iff = 0
    g.al_psg()
    t0 = g.ciclos
    g.llama(0x88A2)
    n = int((g.ciclos - t0) * 100 / HZ) + 1
    out = [[] for _ in range(n)]
    esc = g.al_psg()
    a = esc[0][0]
    for t, r, v in esc:
        if r < 14:
            out[min(n - 1, int((t - a) * 100 / HZ))].append((r, v))
    return out


def main(d):
    import numpy as np
    from psg_sintesis import MUESTREO, a_mp3, desarrolla, sintetiza
    os.makedirs(d, exist_ok=True)
    for n in ["musica", *SONIDOS, "campana"]:
        hz = {"musica": MENU, "campana": 100}.get(n, COMBATE)
        cu, v = (campana(), None) if n == "campana" else graba(n)
        todo, fundido = desarrolla(cu, v, hz=hz, fundido=4.0)
        w = sintetiza(todo, hz=hz, psg0={7: 0xB8})
        if len(w) < MUESTREO:
            w = np.concatenate([w, np.zeros(MUESTREO - len(w), np.int16)])
        a_mp3(w, os.path.join(d, n + ".mp3"), fundido, hz=hz)
        print("%-10s %6.2f s, vuelve a %s, %d bytes, maximo %d" % (n, len(cu) / hz, v, os.path.getsize(os.path.join(d, n + ".mp3")), abs(w).max()))


if __name__ == "__main__":
    main(sys.argv[1])
