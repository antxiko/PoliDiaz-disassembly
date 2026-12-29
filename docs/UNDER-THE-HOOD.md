# Under the hood

## The figures

| | |
|---|---|
| Dump | sha1 `145fcb5aa4ae58146de687fb44aa6a1c3a2f3564` |
| Bytes in the listings | 45,825 |
| Code | 10,933 bytes |
| Data, all of it named | 34,892 bytes |
| Instructions | 5,472, 4,874 of them commented: 89.1% |

Reassembled, the two listings give **the whole tape, byte for byte**.

The names of the routines, variables and data were written by hand, and so were some comments. The rest is written by a program of ours from those names.

## The two listings

- `cargador.asm`: what `BLOAD"CAS:",R` loads.
- `juego.asm`: the game, from 0x0100 to 0xB000. Only a quarter of it is program; the rest is drawings and texts.

## How the rivals think

Each rival is a routine that **pretends to be a keyboard**: instead of reading keys, it returns the ones he would press. So rival and player move by the same rules. With two players, that routine is swapped for the one that reads real keys.

They all do the same: come up in line, throw a random punch as soon as they can reach, and back off for a few pictures.

## A punch

Each boxer is a 16-byte record: where he is, what he is doing, where he hits, his energy, his pose. The punch waits **ten pictures minus the boxer's speed**. Then it lasts three, and at the end the game checks whether it reaches.

The body has **eight spots**: five on the face and three on the trunk. Each is one bit. If the other man's guard has all the bits of the punch, nothing happens.

## How it is drawn

The scene is put together in memory, in a window of 256 by 136 dots, and then copied to the screen. There is not one sprite. Before drawing each figure the game keeps **what was underneath**, to put it back in the next picture.

Each boxer is three or four pieces: head, arms, legs and, for some, the trunks. The ones seen from behind are separate drawings.

| In `juego.asm` | |
|---|---|
| `golpe` (0x7976) | the fire button: punch or guard |
| `cuenta_en_marcha` (0x7A70) | the count, and whether he gets up |
| `a_que_distancia` (0x7BA9) | how far away the other man is |
| `dania_al_otro` (0x7C12) | the damage of a punch |
| `cerebro_sparring` (0x7E20) | how the sparring partner fights |
| `cerebro_cassi` (0x7F84) | how Cassi fights, watching your keys |
| `pinta_el_combate` (0x862E) | drawing the three of them, back to front |
| `truco_yhl` (0x9006) | the Y, H and L shortcut |
| `truco_dagon` (0x9021) | the D, A, G, O and N cheat |
| `puntua_el_asalto` (0x9088) | the points for a round |
| `despues_del_combate` (0x90ED) | the trap behind the code |
| `pregunta_de_la_clave` (0xA110) | making up the code |


## Checked

- All **234 codes**, against the ones the game works out: 0 differences.
- **46 poses** of Poli's, against the ones the game paints: 0 dots different.
- Reach, guard, punching the same spot, and Whitaker's extra 7.
- Who gets up and who does not, with and without the cheat, and the menu shortcut.
- The trap behind the code: without the mark, the game stops dead.
- How the points of a round are shared out.

**Not checked:** we have not played the whole career, from the sparring partner to Whitaker. The fights against the others were set up by writing to memory whose turn it was. We have not tried the joystick or two players either. And we have never seen the paper card.

## Rebuilding it

Put your tape in the root as `polidiaz.tsx` and run `make`. With an MSX1 BIOS in the `MSX_BIOS` variable, `make imagenes`, `make gif`, `make sonidos` and `make test_juego` rebuild the rest.
