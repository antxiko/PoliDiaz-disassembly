# La clave

![la clave](../imagenes/clave.gif)

*Aquí pide la fila C, columna 3.*

Al empezar salen una **fila** y una **columna** al azar, y hay que marcar cuatro símbolos. Se elige con los **cursores** y se marca con **RETURN**. Puedes fallar las veces que quieras: vuelve a pedir la misma.

## La tarjeta

[![la tarjeta](../imagenes/tarjeta.png)](../imagenes/tarjeta.png)

*Las 234 casillas. Pulsa para verla a tamaño real.*

Esta tarjeta **no está copiada de ninguna**: la hemos dibujado con la fórmula que lleva el juego, y las 234 coinciden con las que él calcula.

![los diez símbolos](../imagenes/simbolos.png)

## Cómo se calcula

Numera los símbolos del 0 al 9, primero la fila de arriba. La fila es *F* (la A es 0) y la columna, *C* (la 1 es 0). De cada cuenta, solo vale **la última cifra**:

| Símbolo | |
|---|---|
| 1.º | 16 × F + 32 × C + 16 |
| 2.º | 16 × F + C + 26 |
| 3.º | 32 × F + 32 × C + 192 |
| 4.º | F + 2 × C + 3 + el tercero |

Es **la misma fórmula que la de [Golden Basket](https://antxiko.github.io/GoldenBasket-disassembly/es/LA-CLAVE.html)**, de la misma casa y el mismo año. Cada juego lleva un número de tarjeta: Golden Basket, el 3, y Poli Díaz, el **2**. Por eso las claves de uno no valen en el otro.

Si alguien se salta la clave, el juego se la guarda: está en [Secretos y fallos](SECRETOS-Y-FALLOS.html).
