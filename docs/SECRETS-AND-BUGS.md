# Secrets and bugs

## Y, H and L: straight to the world title

![the shortcut](imagenes/atajo.gif)

In the menu:

1. Press **1** to set DOS JUGADORES (two players).
2. Hold down **Y, H and L** and press **1** again, to go back to UN JUGADOR (one player).
3. The scoreboard says **WHITA**. Press 0 and fight Whitaker.

## D, A, G, O and N: back on your feet

![the cheat](imagenes/dagon.gif)

When a boxer is on the canvas, hold down **D, A, G, O and N** together. He gets up at once, **with full energy**, even if it was a certain KO.

It lifts **either of the two**. If it is the other man who is down, better touch nothing.

We do not know why those letters. Together they spell DAGON.

*With five keys down at once, some MSX keyboards get confused. We tried it on our emulator, not on a real machine.*

## The trap for pirates

When you get the code right, the game leaves a mark in memory (0x7E, at 0x0316). It does not look at it again until **the first fight is over**. If it is not there, it stops **dead, for good**.

So, to anyone who simply took the question out, the game looked fixed... until the fight ended.

There is a copy going round that skips it properly: it changes **two bytes** (0xA0B0) to jump exactly to the spot where the mark is set.

## Cassi watches what you press

The fifth rival **reads player 1's keys**. Press the button and he covers up at that very moment. No other rival does.

## Whitaker hits harder than it says

The game adds **7 damage** to every punch Whitaker lands. He is the only one with an edge.

## Two boxers used twice

Cassi is De Lorenzi, and Whitaker is Jacobsen: in the drawings, only the face at the bottom changes. See [The drawings](THE-DRAWINGS.html).

## Nobody agrees on the names

| On the title board | On his card |
|---|---|
| **LUCAS** DE LORENZI | **LUCCAS** DE LORENZI |
| BO **JACOBSEN** | BO **JACONSEN** |
| **ESTEFANO** CASSI | **STEPHANO** CASSI |

## The seconds are short

The clock takes off a second every **seven pictures**, and the game draws about eight a second. A three-minute round is over in less than three minutes.

## Traces of the Spectrum

The colours are stored **as on a Spectrum**, and the game turns them into the MSX's one by one as it draws. There are even two routines left that work at 0x5800, where the Spectrum keeps its own. Nothing uses them.

## Leftovers from a computer

At the end of the tape there are almost 2,700 bytes that do not belong to the game: pieces of other programs and file names such as `EMULA.BIN`. They slipped in from the computer it was made on.

## The editions

The original tape, the Jewel one, the FERPECT one and the one in the *Opera Super Sports* compilation are **the same, byte for byte**.
