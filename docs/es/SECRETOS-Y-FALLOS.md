# Secretos y fallos

## Y, H y L: directo al título mundial

![el atajo](../imagenes/atajo.gif)

En el menú:

1. Pulsa **1** para poner DOS JUGADORES.
2. Mantén pulsadas **Y, H y L** y pulsa **1** otra vez, para volver a UN JUGADOR.
3. En el marcador pone **WHITA**. Pulsa 0 y a pelear con Whitaker.

## D, A, G, O y N: arriba otra vez

![el truco](../imagenes/dagon.gif)

Cuando un boxeador está en la lona, mantén pulsadas a la vez **D, A, G, O y N**. Se levanta enseguida y **con toda la energía**, aunque fuera un KO seguro.

Levanta **a cualquiera de los dos**. Si el que ha caído es el otro, mejor no toques nada.

No sabemos por qué esas letras. Juntas forman DAGON.

*Con cinco teclas a la vez, algunos teclados de MSX se confunden. Lo hemos probado en nuestro emulador, no en uno de verdad.*

## La trampa contra copiones

Al acertar la clave, el juego apunta en la memoria una marca (0x7E, en 0x0316). No la vuelve a mirar hasta que **termina el primer combate**. Si no está, se queda **parado para siempre**.

Así, a quien quitara la pregunta sin más, el juego le parecía arreglado... hasta acabar de pelear.

Circula una copia que se la salta bien: cambia **dos bytes** (0xA0B0) para saltar justo al sitio donde se pone la marca.

## Cassi mira lo que pulsas

El quinto rival **lee las teclas del jugador 1**. Si pulsas el botón, se pone en guardia en ese mismo momento. Ningún otro lo hace.

## Whitaker pega más de lo que dice

A cada golpe de Whitaker que llega, el juego le suma **7 de daño**. Es el único con ventaja.

## Dos boxeadores repetidos

Cassi es De Lorenzi, y Whitaker es Jacobsen: en los dibujos solo cambia la cara de abajo. Están en [Los dibujos](LOS-DIBUJOS.html).

## Nadie se pone de acuerdo con los nombres

| En el cartel del título | En su ficha |
|---|---|
| **LUCAS** DE LORENZI | **LUCCAS** DE LORENZI |
| BO **JACOBSEN** | BO **JACONSEN** |
| **ESTEFANO** CASSI | **STEPHANO** CASSI |

## Los segundos son cortos

El reloj resta un segundo cada **siete imágenes**, y el juego pinta unas ocho por segundo. Un asalto de tres minutos se acaba antes de tres minutos.

## Huellas del Spectrum

Los colores están guardados **como en un Spectrum**, y el juego los traduce a los del MSX uno a uno al pintar. Quedan hasta dos rutinas que trabajan en 0x5800, donde el Spectrum tiene los suyos. No las usa nadie.

## Restos de un ordenador

Al final de la cinta hay casi 2.700 bytes que no son del juego: trozos de otros programas y nombres de fichero como `EMULA.BIN`. Se colaron del ordenador donde se hizo.

## Las ediciones

La cinta original, la de Jewel, la de FERPECT y la del recopilatorio *Opera Super Sports* son **iguales byte a byte**.
