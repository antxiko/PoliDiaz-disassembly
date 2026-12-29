# The code

![the code](imagenes/clave.gif)

*Here it asks for row C, column 3.*

At the start a random **row** (FILA) and **column** (COLUMNA) come up, and you have to mark four symbols. Choose with the **cursor keys** and mark with **RETURN**. You can get it wrong as often as you like: it asks for the same one again.

## The card

[![the card](imagenes/tarjeta.png)](imagenes/tarjeta.png)

*All 234 squares. Click to see it full size.*

This card **is not copied from any other**: we drew it with the formula inside the game, and all 234 match the ones it works out.

![the ten symbols](imagenes/simbolos.png)

## How it is worked out

Number the symbols from 0 to 9, top row first. The row is *R* (A is 0) and the column is *C* (1 is 0). From each sum, only **the last digit** counts:

| Symbol | |
|---|---|
| 1st | 16 × R + 32 × C + 16 |
| 2nd | 16 × R + C + 26 |
| 3rd | 32 × R + 32 × C + 192 |
| 4th | R + 2 × C + 3 + the third |

It is **the same formula as in [Golden Basket](https://antxiko.github.io/GoldenBasket-disassembly/THE-CODE.html)**, from the same company and the same year. Each game carries a card number: Golden Basket has 3, and Poli Díaz has **2**. That is why the codes for one do not work in the other.

If somebody skips the code, the game bears a grudge: see [Secrets and bugs](SECRETS-AND-BUGS.html).
