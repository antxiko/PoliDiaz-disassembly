; ==========================================================================
; POLI DIAZ - MSX (Opera Soft) - el juego
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x00100


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
l96a8h:	equ 0x096a8

; ----------------------------------------------------------------------
; DATOS jp_viejo: Un salto a 0xC000 que no se usa: el juego entra en 0x0103
;   0x0100..0x0103  (3 bytes)
DATA_jp_viejo:
	defb 0c3h,000h,0c0h	; 0100

; ======================================================================
; CODIGO 0x0103..0x0109  (6 bytes)
; ======================================================================


entrada:		; La entrada del juego: primero, la clave
	jp pide_la_clave		;0103   ; hasta que se acierta
a_jugar:		; Con la clave acertada
	jp empieza		;0106   ; las variables a cero, la musica y la primera pantalla

; ----------------------------------------------------------------------
; DATOS suelto_restos: Restos de otra cosa: no lo mira nadie
;   0x0109..0x0300  (503 bytes)
DATA_suelto_restos:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0109  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0119  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0129  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0139  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0149  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0159  ................
	defb 000h,000h,000h,000h,000h,000h,000h,00ah,000h,00ah,000h,0aah,020h,01ch,0ffh,03fh	; 0169  ............ ..?
	defb 000h,015h,000h,014h,000h,0a8h,022h,065h,06dh,075h,06ch,061h,02eh,062h,069h,06eh	; 0179  ......"emula.bin
	defb 022h,02ch,01ch,000h,040h,000h,00ah,000h,01eh,000h,083h,020h,01ch,000h,040h,000h	; 0189  ",..@...... ..@.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0199  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 01a9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 01b9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 01c9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 01d9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 01e9  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,080h,040h,0c0h,020h,0a0h,060h,0e0h,010h	; 01f9  .........@. .`..
	defb 090h,050h,0d0h,030h,0b0h,070h,0f0h,008h,088h,048h,0c8h,028h,0a8h,068h,0e8h,018h	; 0209  .P.0.p...H.(.h..
	defb 098h,058h,0d8h,038h,0b8h,078h,0f8h,004h,084h,044h,0c4h,024h,0a4h,064h,0e4h,014h	; 0219  .X.8.x...D.$.d..
	defb 094h,054h,0d4h,034h,0b4h,074h,0f4h,00ch,08ch,04ch,0cch,02ch,0ach,06ch,0ech,01ch	; 0229  .T.4.t...L.,.l..
	defb 09ch,05ch,0dch,03ch,0bch,07ch,0fch,002h,082h,042h,0c2h,022h,0a2h,062h,0e2h,012h	; 0239  .\.<.|...B.".b..
	defb 092h,052h,0d2h,032h,0b2h,072h,0f2h,00ah,08ah,04ah,0cah,02ah,0aah,06ah,0eah,01ah	; 0249  .R.2.r...J.*.j..
	defb 09ah,05ah,0dah,03ah,0bah,07ah,0fah,006h,086h,046h,0c6h,026h,0a6h,066h,0e6h,016h	; 0259  .Z.:.z...F.&.f..
	defb 096h,056h,0d6h,036h,0b6h,076h,0f6h,00eh,08eh,04eh,0ceh,02eh,0aeh,06eh,0eeh,01eh	; 0269  .V.6.v...N...n..
	defb 09eh,05eh,0deh,03eh,0beh,07eh,0feh,001h,081h,041h,0c1h,021h,0a1h,061h,0e1h,011h	; 0279  .^.>.~...A.!.a..
	defb 091h,051h,0d1h,031h,0b1h,071h,0f1h,009h,089h,049h,0c9h,029h,0a9h,069h,0e9h,019h	; 0289  .Q.1.q...I.).i..
	defb 099h,059h,0d9h,039h,0b9h,079h,0f9h,005h,085h,045h,0c5h,025h,0a5h,065h,0e5h,015h	; 0299  .Y.9.y...E.%.e..
	defb 095h,055h,0d5h,035h,0b5h,075h,0f5h,00dh,08dh,04dh,0cdh,02dh,0adh,06dh,0edh,01dh	; 02a9  .U.5.u...M.-.m..
	defb 09dh,05dh,0ddh,03dh,0bdh,07dh,0fdh,003h,083h,043h,0c3h,023h,0a3h,063h,0e3h,013h	; 02b9  .].=.}...C.#.c..
	defb 093h,053h,0d3h,033h,0b3h,073h,0f3h,00bh,08bh,04bh,0cbh,02bh,0abh,06bh,0ebh,01bh	; 02c9  .S.3.s...K.+.k..
	defb 09bh,05bh,0dbh,03bh,0bbh,07bh,0fbh,007h,087h,047h,0c7h,027h,0a7h,067h,0e7h,017h	; 02d9  .[.;.{...G.'.g..
	defb 097h,057h,0d7h,037h,0b7h,077h,0f7h,00fh,08fh,04fh,0cfh,02fh,0afh,06fh,0efh,01fh	; 02e9  .W.7.w...O./.o..
	defb 09fh,05fh,0dfh,03fh,0bfh,07fh,0ffh	; 02f9

; ----------------------------------------------------------------------
; DATOS variables_bajas: La pila, el cursor, el tiempo
;   0x0300..0x0316  (22 bytes)
DATA_variables_bajas:
	defb 000h,000h,000h,000h,000h,000h,068h,034h,05eh,092h,061h,0fah,000h,030h,030h,0a4h	; 0300  ......h4^.a..00.
	defb 03fh,0a0h,000h,000h,060h,000h	; 0310

; ----------------------------------------------------------------------
; DATOS clave_acertada: 0x7E si se ha pasado la clave; sin eso, el combate no
;   acaba
;   0x0316..0x0317  (1 bytes)
DATA_clave_acertada:
	defb 000h	; 0316

; ----------------------------------------------------------------------
; DATOS cifras_grandes: Del 0 al 9: 16 por 16 puntos
;   0x0317..0x0457  (320 bytes)
DATA_cifras_grandes:
	defb 03fh,0fch,05fh,0fah,06fh,0f6h,070h,00eh,070h,00eh,070h,00eh,060h,006h,040h,002h	; 0317  ?._.o.p.p.p.`.@.
	defb 060h,006h,070h,00eh,070h,00eh,070h,00eh,06fh,0f6h,05fh,0fah,03fh,0fch,000h,000h	; 0327  `.p.p.p.o._.?...
	defb 000h,000h,000h,002h,000h,006h,000h,00eh,000h,00eh,000h,00eh,000h,006h,000h,002h	; 0337  ................
	defb 000h,006h,000h,00eh,000h,00eh,000h,00eh,000h,006h,000h,002h,000h,000h,000h,000h	; 0347  ................
	defb 03fh,0fch,01fh,0fah,00fh,0f6h,000h,00eh,000h,00eh,000h,00eh,00fh,0f4h,01fh,0f8h	; 0357  ?...............
	defb 02fh,0f0h,070h,000h,070h,000h,070h,000h,06fh,0f0h,05fh,0f8h,03fh,0fch,000h,000h	; 0367  /.p.p.p.o._.?...
	defb 03fh,0fch,01fh,0fah,00fh,0f6h,000h,00eh,000h,00eh,000h,00eh,00fh,0f6h,01fh,0fah	; 0377  ?...............
	defb 00fh,0f6h,000h,00eh,000h,00eh,000h,00eh,00fh,0f6h,01fh,0fah,03fh,0fch,000h,000h	; 0387  ............?...
	defb 000h,000h,040h,002h,060h,006h,070h,00eh,070h,00eh,070h,00eh,02fh,0f6h,01fh,0fah	; 0397  ..@.`.p.p.p./...
	defb 00fh,0f6h,000h,00eh,000h,00eh,000h,00eh,000h,006h,000h,002h,000h,000h,000h,000h	; 03a7  ................
	defb 03fh,0fch,05fh,0f8h,06fh,0f0h,070h,000h,070h,000h,070h,000h,02fh,0f0h,01fh,0f8h	; 03b7  ?._.o.p.p.p./...
	defb 00fh,0f4h,000h,00eh,000h,00eh,000h,00eh,00fh,0f6h,01fh,0fah,03fh,0fch,000h,000h	; 03c7  ............?...
	defb 03fh,0fch,05fh,0f8h,06fh,0f0h,070h,000h,070h,000h,070h,000h,06fh,0f0h,05fh,0f8h	; 03d7  ?._.o.p.p.p.o._.
	defb 06fh,0f4h,070h,00eh,070h,00eh,070h,00eh,06fh,0f6h,05fh,0fah,03fh,0fch,000h,000h	; 03e7  o.p.p.p.o._.?...
	defb 03fh,0fch,01fh,0fah,00fh,0f6h,000h,00eh,000h,00eh,000h,00eh,000h,006h,000h,002h	; 03f7  ?...............
	defb 000h,006h,000h,00eh,000h,00eh,000h,00eh,000h,006h,000h,002h,000h,000h,000h,000h	; 0407  ................
	defb 03fh,0fch,05fh,0fah,06fh,0f6h,070h,00eh,070h,00eh,070h,00eh,06fh,0f6h,05fh,0fah	; 0417  ?._.o.p.p.p.o._.
	defb 06fh,0f6h,070h,00eh,070h,00eh,070h,00eh,06fh,0f6h,05fh,0fah,03fh,0fch,000h,000h	; 0427  o.p.p.p.o._.?...
	defb 03fh,0fch,05fh,0fah,06fh,0f6h,070h,00eh,070h,00eh,070h,00eh,02fh,0f6h,01fh,0fah	; 0437  ?._.o.p.p.p./...
	defb 00fh,0f6h,000h,00eh,000h,00eh,000h,00eh,00fh,0f6h,01fh,0fah,03fh,0fch,000h,000h	; 0447  ............?...

; ----------------------------------------------------------------------
; DATOS letrero_player: PLAYER: 24 por 8 puntos, de un solo color
;   0x0457..0x0474  (29 bytes)
DATA_letrero_player:
	defb 046h,088h,073h,084h,064h,025h,076h,054h,055h,045h,054h,055h,045h,064h,075h,066h	; 0457  F.s.d%vTUETUEduf
	defb 044h,052h,045h,044h,052h,045h,047h,052h,075h,000h,000h,000h,043h	; 0467  DREDREGRu...C

; ----------------------------------------------------------------------
; DATOS cifra_1: El 1 de PLAYER: 8 por 8 puntos, de un solo color
;   0x0474..0x0481  (13 bytes)
DATA_cifra_1:
	defb 042h,088h,080h,084h,018h,038h,018h,018h,018h,018h,018h,000h,045h	; 0474  B....8......E

; ----------------------------------------------------------------------
; DATOS cifra_2: El 2: 8 por 8 puntos, de un solo color
;   0x0481..0x048e  (13 bytes)
DATA_cifra_2:
	defb 042h,088h,08dh,084h,038h,03ch,00ch,018h,030h,03ch,03ch,000h,045h	; 0481  B...8<..0<<.E

; ----------------------------------------------------------------------
; DATOS letrero_power: POWER: 48 por 8 puntos, de un solo color
;   0x048e..0x04c3  (53 bytes)
DATA_letrero_power:
	defb 04ch,088h,0c2h,084h,00fh,0e7h,0eeh,07fh,0ffh,0e0h,008h,03ch,03ah,058h,018h,030h	; 048e  L..........<:X.0
	defb 00bh,0dbh,0dah,05bh,0fbh,0d0h,00bh,0dah,05ah,058h,02bh,0d0h,008h,03ah,05bh,0dbh	; 049e  ...[....ZX+..:[.
	defb 0e8h,030h,00bh,0ebh,0dah,05bh,0fbh,0b0h,00ah,00ch,03dh,0b8h,01ah,0d0h,00eh,007h	; 04ae  .0...[....=.....
	defb 0e7h,0efh,0feh,070h,057h	; 04be

; ----------------------------------------------------------------------
; DATOS esquina: La esquina del cuadrilatero, debajo de la ventana: 176 por 32
;   puntos, y sus colores, uno por caracter
;   0x04c3..0x07df  (796 bytes)
DATA_esquina:
	defb 06ch,0a0h,087h,007h,0c0h,0c8h,002h,0bah,0b4h,0dah,039h,0adh,014h,0ffh,0c8h,093h	; 04c3  l.........9.....
	defb 0ffh,028h,0eeh,0eeh,0aah,02ah,048h,0e1h,07ch,006h,0c0h,0d0h,000h,08fh,0a9h,036h	; 04d3  .(...*H.|......6
	defb 083h,019h,045h,03fh,0e5h,027h,0fch,0a2h,0eeh,0eeh,0aah,0a4h,0a3h,03dh,073h,000h	; 04e3  ..E?.'.......=s.
	defb 0c0h,0c0h,000h,083h,0b4h,00dh,0a6h,0b1h,071h,04fh,0eeh,077h,0f2h,08eh,0eeh,0eeh	; 04f3  ........qO.w....
	defb 0aah,0aah,04bh,00dh,043h,000h,0c0h,000h,000h,098h,0abh,0c3h,06ch,065h,074h,053h	; 0503  ..K.C.......letS
	defb 0f5h,06fh,0cah,02eh,0eeh,0eeh,0aah,0a4h,0a3h,013h,003h,000h,0c0h,000h,000h,09eh	; 0513  .o..............
	defb 0a7h,0e0h,0dah,0c5h,077h,014h,0efh,037h,028h,0eeh,0eeh,0eeh,0aah,0aah,04bh,0a8h	; 0523  ....w..7(.....K.
	defb 003h,000h,0c0h,000h,000h,08ah,09fh,0b5h,031h,095h,077h,045h,02fh,074h,0a2h,0eeh	; 0533  ........1.wE/t..
	defb 0eeh,0eeh,0aah,0a4h,003h,053h,003h,000h,0c0h,000h,000h,0b2h,0beh,032h,00bh,015h	; 0543  .....S.......2..
	defb 077h,071h,04eh,052h,08eh,0eeh,0eeh,0eeh,0aah,0a8h,013h,02bh,003h,000h,000h,000h	; 0553  wqNR.......+....
	defb 000h,0fch,0b9h,0d5h,026h,055h,077h,074h,049h,06ah,02eh,0eeh,0eeh,0eeh,0aah,0a0h	; 0563  ....&UwtIj......
	defb 02bh,003h,003h,000h,000h,000h,000h,03eh,087h,012h,054h,055h,077h,077h,016h,090h	; 0573  +......>..TUww..
	defb 0eeh,0eeh,0eeh,0eeh,0aah,0a0h,013h,003h,003h,000h,000h,000h,000h,0ceh,0bch,0c5h	; 0583  ................
	defb 025h,055h,077h,077h,04dh,072h,0eeh,0eeh,0eeh,0eeh,0aah,0a0h,00bh,003h,003h,000h	; 0593  %UwwMr..........
	defb 000h,000h,000h,0c2h,0b0h,0d2h,055h,055h,077h,077h,06eh,066h,0eeh,0eeh,0eeh,0eeh	; 05a3  ......UUwwnf....
	defb 0aah,0a0h,003h,003h,003h,000h,000h,000h,000h,0c0h,0c8h,0c5h,025h,055h,077h,077h	; 05b3  ............%Uww
	defb 06fh,036h,0eeh,0eeh,0eeh,0eeh,0aah,0a0h,000h,003h,000h,000h,000h,000h,000h,0c0h	; 05c3  o6..............
	defb 015h,0d2h,055h,055h,077h,077h,06eh,066h,0eeh,0eeh,0eeh,0eeh,08ah,0a0h,000h,003h	; 05d3  ..UUwwnf........
	defb 000h,000h,000h,000h,000h,0c0h,0cah,0c0h,025h,055h,077h,077h,06fh,076h,0eeh,0eeh	; 05e3  ........%Uwwov..
	defb 0eeh,0ech,062h,0a0h,000h,003h,000h,000h,000h,000h,000h,0c0h,0d4h,0c8h,015h,055h	; 05f3  ..b............U
	defb 077h,077h,06dh,056h,0eeh,0eeh,0eeh,0e0h,018h,0a0h,000h,003h,000h,000h,000h,000h	; 0603  wwmV............
	defb 000h,0c0h,0c0h,0d4h,005h,055h,077h,077h,06eh,0eeh,0eeh,0eeh,0eeh,0c0h,006h,020h	; 0613  .....Uwwn...... 
	defb 000h,000h,000h,000h,000h,000h,000h,0c0h,0c0h,0c8h,005h,055h,077h,077h,076h,0aeh	; 0623  ...........Uwwv.
	defb 0eeh,0eeh,0eeh,000h,001h,0a0h,000h,000h,000h,000h,000h,000h,000h,0c0h,0c0h,0d0h	; 0633  ................
	defb 005h,055h,077h,077h,06bh,056h,0eeh,0eeh,0ech,000h,000h,060h,000h,000h,000h,000h	; 0643  .UwwkV.....`....
	defb 000h,000h,000h,0c0h,0c0h,0c0h,005h,055h,077h,077h,06eh,0b6h,0eeh,0eeh,0e0h,000h	; 0653  .......Uwwn.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c0h,000h,005h,055h,077h,077h	; 0663  .............Uww
	defb 06fh,076h,0eeh,0eeh,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0673  ov..............
	defb 0c0h,000h,005h,051h,077h,077h,067h,036h,0eeh,0eeh,000h,000h,000h,000h,000h,000h	; 0683  ...Qwwg6........
	defb 000h,000h,000h,000h,000h,000h,0c0h,000h,005h,046h,037h,077h,06dh,076h,0eeh,0ech	; 0693  .........F7wmv..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c0h,000h,005h,018h	; 06a3  ................
	defb 007h,077h,06fh,056h,0eeh,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 06b3  .woV............
	defb 000h,000h,000h,000h,004h,060h,003h,077h,069h,06eh,0eeh,0c0h,000h,000h,000h,000h	; 06c3  .....`.win......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,005h,080h,000h,077h,076h,096h	; 06d3  .............wv.
	defb 0eeh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 06e3  ................
	defb 006h,000h,000h,037h,06dh,076h,0ech,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 06f3  ...7mv..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,06eh,066h,0e0h,000h,000h,000h	; 0703  ..........nf....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h	; 0713  ................
	defb 06fh,036h,0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0723  o6..............
	defb 000h,000h,000h,000h,000h,000h,06eh,066h,000h,000h,000h,000h,000h,000h,000h,000h	; 0733  ......nf........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,02fh,074h,000h,000h	; 0743  ............/t..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0753  ................
	defb 000h,000h,00dh,050h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0763  ...P............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0773  ................
	defb 000h,000h,000h,000h,007h,006h,006h,047h,007h,006h,046h,046h,046h,046h,046h,046h	; 0783  .......G..FFFFFF
	defb 046h,046h,046h,046h,046h,006h,006h,007h,047h,006h,040h,040h,040h,047h,007h,006h	; 0793  FFFFF...G.@@@G..
	defb 006h,046h,046h,046h,046h,046h,046h,046h,046h,046h,046h,006h,006h,007h,047h,040h	; 07a3  .FFFFFFFFFF...G@
	defb 040h,040h,040h,047h,007h,006h,046h,046h,046h,046h,046h,046h,046h,046h,046h,040h	; 07b3  @@@G..FFFFFFFFF@
	defb 046h,046h,040h,040h,040h,040h,040h,040h,040h,040h,040h,040h,046h,046h,040h,046h	; 07c3  FF@@@@@@@@@@FF@F
	defb 046h,046h,046h,040h,040h,040h,040h,040h,040h,040h,040h,040h	; 07d3  FFF@@@@@@@@@

; ----------------------------------------------------------------------
; DATOS letrero_time: TIME: 24 por 8 puntos, de un solo color
;   0x07df..0x07fc  (29 bytes)
DATA_letrero_time:
	defb 046h,088h,0fbh,087h,000h,000h,000h,0fdh,0b1h,0beh,030h,03bh,0b0h,031h,0b5h,0bch	; 07df  F.........0;.1..
	defb 031h,0b1h,0b0h,031h,0b1h,0b0h,031h,0b1h,0beh,000h,000h,000h,042h	; 07ef  1..1..1.....B

; ----------------------------------------------------------------------
; DATOS letrero_ko: KO: 24 por 8 puntos, de un solo color
;   0x07fc..0x0819  (29 bytes)
DATA_letrero_ko:
	defb 046h,088h,018h,088h,000h,000h,000h,003h,033h,0c0h,003h,066h,060h,003h,0c6h,060h	; 07fc  F.......3..f`..`
	defb 003h,0c6h,060h,003h,066h,060h,003h,033h,0c0h,000h,000h,000h,042h	; 080c  ..`.f`.3....B

; ----------------------------------------------------------------------
; DATOS letrero_round: ROUND: 32 por 8 puntos, de un solo color
;   0x0819..0x083e  (37 bytes)
DATA_letrero_round:
	defb 048h,088h,03dh,088h,000h,000h,000h,000h,07ch,073h,06ch,0deh,066h,0dbh,06eh,0dbh	; 0819  H.=.....|sl.f.n.
	defb 066h,0dbh,06eh,0dbh,07ch,0dbh,06dh,0dbh,066h,0dbh,06dh,0dbh,062h,071h,0cch,0deh	; 0829  f.n.|.m.f.m.bq..
	defb 000h,000h,000h,000h,042h	; 0839

; ----------------------------------------------------------------------
; DATOS grada_1: La parte mas alta del fondo: 32 por 56 puntos, y sus colores,
;   uno por caracter
;   0x083e..0x093e  (256 bytes)
DATA_grada_1:
	defb 048h,0b8h,022h,009h,022h,023h,0ffh,03bh,088h,08fh,0fch,0bbh,022h,03fh,0f3h,0bbh	; 083e  H."."#.;...."?..
	defb 088h,0ffh,0cbh,0bbh,023h,0ffh,03bh,0bbh,08fh,0fch,0bbh,0b8h,03fh,0f3h,0bbh,0b3h	; 084e  ....#.;.....?...
	defb 0ffh,0cbh,0bbh,08ch,0ffh,03bh,0bbh,03fh,0fch,0bbh,0b8h,0cfh,0f3h,0bbh,0b3h,0f3h	; 085e  .....;.?........
	defb 0cbh,0bbh,08ch,0fch,03bh,0bbh,03fh,03fh,0bbh,0b8h,0cfh,0cch,0bbh,0b3h,0f3h,0f2h	; 086e  ....;.??........
	defb 0bbh,08ch,0fch,0c8h,0bbh,03fh,03fh,022h,0b8h,0cfh,0cch,088h,0b3h,0f3h,0f2h,022h	; 087e  .....??"......."
	defb 08ch,0fch,0c8h,088h,03fh,03fh,022h,023h,0cfh,0cch,088h,08fh,0f3h,0f2h,022h,03fh	; 088e  ....??"#......"?
	defb 0fch,0c8h,088h,0ffh,03fh,022h,023h,0ffh,0cch,088h,08fh,0ffh,0f2h,022h,03fh,0fch	; 089e  ....?"#......"?.
	defb 0c8h,088h,0ffh,0f3h,022h,023h,0ffh,0cbh,088h,08fh,0ffh,03bh,022h,03fh,0fch,0bbh	; 08ae  ...."#.....;"?..
	defb 088h,0ffh,0f3h,0bbh,023h,0ffh,0cbh,0bbh,08fh,0ffh,03bh,0bbh,03fh,0fch,0bbh,0bbh	; 08be  ....#.....;.?...
	defb 0ffh,0f3h,0bbh,0b8h,0ffh,0cbh,0bbh,0b3h,0ffh,03bh,0bbh,08fh,0fch,0bbh,0bbh,033h	; 08ce  .........;.....3
	defb 0f3h,0bbh,0b8h,0fch,0cbh,0bbh,0b3h,03fh,03bh,0bbh,08fh,0cfh,0bbh,0bbh,033h,0f3h	; 08de  .......?;.....3.
	defb 0bbh,0b8h,0fch,0fch,0bbh,0b3h,03fh,03fh,0bbh,08fh,0cfh,0cch,0bbh,033h,0f3h,0f1h	; 08ee  ......??.....3..
	defb 0b8h,0fch,0fch,0c4h,0b3h,03fh,03fh,013h,08fh,0cfh,0cch,04ch,033h,0f3h,0f1h,031h	; 08fe  .....??....L3..1
	defb 0fch,0fch,0c4h,0c8h,03fh,03fh,013h,001h,049h,004h,000h,01eh,0b6h,0dbh,06dh,0afh	; 090e  ....??..I.....m.
	defb 06dh,0b6h,0dbh,05ch,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h	; 091e  m..\GGGGGGGGGGGG
	defb 047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,046h	; 092e  GGGGGGGGGGGGGGGF

; ----------------------------------------------------------------------
; DATOS grada_2: La siguiente: 24 por 48 puntos, y sus colores, uno por
;   caracter
;   0x093e..0x09e4  (166 bytes)
DATA_grada_2:
	defb 046h,0b0h,0d2h,009h,0bbh,03fh,03fh,0b8h,0cfh,0cch,0b3h,0f3h,0f2h,08ch,0fch,0c8h	; 093e  F....??.........
	defb 03fh,03fh,022h,0cfh,0cch,088h,0f3h,0f2h,022h,0fch,0c8h,088h,03fh,022h,023h,0cch	; 094e  ??"....."...?"#.
	defb 088h,08fh,0f2h,022h,03fh,0c8h,088h,0ffh,022h,023h,0ffh,088h,08fh,0ffh,022h,03fh	; 095e  ..."?..."#...."?
	defb 0fch,088h,0ffh,0f3h,023h,0ffh,0cbh,08fh,0ffh,03bh,03fh,0fch,0bbh,0ffh,0f3h,0bbh	; 096e  ....#....;?.....
	defb 0ffh,0cbh,0bbh,0ffh,03bh,0bbh,0fch,0bbh,0bbh,0f3h,0bbh,0b8h,0cbh,0bbh,0b3h,03bh	; 097e  ....;..........;
	defb 0bbh,08fh,0bbh,0bbh,033h,0bbh,0b8h,0fch,0bbh,0b3h,03fh,0bbh,08fh,0cfh,0bbh,033h	; 098e  ....3.....?....3
	defb 0f3h,0b8h,0fch,0fch,0b3h,03fh,03fh,08fh,0cfh,0cch,033h,0f3h,0f1h,0fch,0fch,0c4h	; 099e  .....??...3.....
	defb 03fh,03fh,013h,0cfh,0cch,04ch,0f3h,0f2h,031h,0fch,0c8h,0c8h,03fh,033h,014h,0cch	; 09ae  ??...L..1...?3..
	defb 04ch,089h,0f1h,031h,047h,0c4h,0c8h,09ch,013h,014h,071h,04ch,089h,0cch,031h,047h	; 09be  L..1G.....qL..1G
	defb 01dh,0c8h,09ch,0cdh,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h	; 09ce  ....GGGGGGGGGGGG
	defb 047h,047h,047h,047h,046h,046h	; 09de

; ----------------------------------------------------------------------
; DATOS grada_3: La siguiente: 24 por 32 puntos, y sus colores, uno por
;   caracter
;   0x09e4..0x0a54  (112 bytes)
DATA_grada_3:
	defb 046h,0a0h,048h,00ah,022h,023h,0ffh,088h,08fh,0ffh,022h,03fh,0fch,088h,0ffh,0f3h	; 09e4  F.H."#...."?....
	defb 023h,0ffh,0cbh,08fh,0ffh,03bh,03fh,0fch,0bbh,0ffh,0f3h,0bbh,0ffh,0cbh,0bbh,0ffh	; 09f4  #....;?.........
	defb 03bh,0bbh,0fch,0bbh,0bbh,0f3h,0bbh,0b8h,0cbh,0bbh,0b3h,03bh,0bbh,08fh,0bbh,0bbh	; 0a04  ;..........;....
	defb 033h,0bbh,0b8h,0fch,0bbh,0b3h,03fh,0bbh,08fh,0cfh,0bbh,033h,0f3h,0b8h,0fch,0fch	; 0a14  3.....?....3....
	defb 0b3h,03fh,03fh,08fh,0cfh,0cch,033h,0f3h,0f1h,0fch,0fch,0c4h,03fh,03fh,013h,0cfh	; 0a24  .??...3.....??..
	defb 0cch,04ch,0f3h,0f1h,031h,0fch,0c4h,0c8h,03fh,013h,014h,0cch,04ch,089h,0f1h,031h	; 0a34  .L..1...?...L..1
	defb 047h,0c4h,0c8h,09ch,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,046h	; 0a44  G...GGGGGGGGGGGF

; ----------------------------------------------------------------------
; DATOS grada_4: La mas baja: 24 por 24 puntos, y sus colores, uno por
;   caracter
;   0x0a54..0x0aa9  (85 bytes)
DATA_grada_4:
	defb 046h,098h,0a0h,00ah,0dbh,0b8h,04ch,03bh,0b8h,093h,0bbh,0b9h,044h,0bbh,0b8h,0a9h	; 0a54  F.....L;....D...
	defb 0bbh,0b3h,014h,0bbh,08fh,0cah,0bbh,033h,0f1h,0b8h,0fch,0fch,0b3h,03fh,03fh,08fh	; 0a64  .......3.....??.
	defb 0cfh,0cch,033h,0f3h,0f1h,0fch,0fch,0c4h,03fh,03fh,013h,0cfh,0cch,04ch,0f3h,0f1h	; 0a74  ..3.....??...L..
	defb 031h,0fch,0c4h,0c8h,03fh,013h,014h,0cch,04ch,089h,0f1h,031h,047h,0c4h,0c8h,09ch	; 0a84  1...?...L..1G...
	defb 013h,014h,071h,04ch,089h,0cch,031h,047h,01dh,0c8h,09ch,0cdh,047h,047h,047h,047h	; 0a94  ..qL..1G....GGGG
	defb 047h,047h,047h,046h,046h	; 0aa4

; ----------------------------------------------------------------------
; DATOS pecho: El pecho, debajo de cada cara: 40 por 40 puntos, de un solo
;   color
;   0x0aa9..0x0b76  (205 bytes)
DATA_pecho:
	defb 04ah,0a8h,075h,08bh,000h,007h,07fh,060h,000h,000h,007h,03fh,060h,000h,000h,007h	; 0aa9  J.u....`...?`...
	defb 09eh,0e0h,000h,000h,007h,0ddh,0e0h,000h,000h,01fh,0ffh,0f8h,000h,00fh,0ffh,0ffh	; 0ab9  ................
	defb 0ffh,0f0h,07fh,0ffh,0ddh,0ffh,0feh,0feh,0bfh,0e3h,0ffh,0afh,0ffh,0e7h,0ffh,0fch	; 0ac9  ................
	defb 0ffh,0dfh,0fch,0ffh,0e7h,0ffh,0ffh,0ffh,0bfh,0bfh,0fbh,0ffh,0ffh,0fdh,0ffh,0ffh	; 0ad9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f7h,0ffh,0ffh,0ffh,0ffh,0f7h,0ffh,0feh,0ffh	; 0ae9  ................
	defb 0ffh,0f7h,0ffh,0ffh,0ffh,0ffh,0f7h,0ffh,0ffh,07fh,0ffh,0f7h,0ffh,0ffh,0ffh,0ffh	; 0af9  ................
	defb 0f7h,0ffh,0feh,07fh,0ffh,0f7h,0ffh,0feh,03fh,0ffh,0f7h,0ffh,0fch,039h,0ffh,0f7h	; 0b09  ........?....9..
	defb 0ffh,09ch,092h,0ffh,0e3h,0ffh,049h,0c9h,0ffh,0c9h,0ffh,092h,063h,0ffh,01ch,07fh	; 0b19  ......I.....c...
	defb 0c6h,078h,000h,07fh,000h,00eh,06fh,0ffh,0ffh,0ffh,0fch,027h,0feh,07eh,07fh,0e8h	; 0b29  .x....o....'.~..
	defb 031h,0fbh,0ffh,0ffh,0c8h,03fh,0ffh,0f7h,0efh,018h,019h,0dfh,0f7h,0e7h,0f0h,00ch	; 0b39  1....?..........
	defb 0e7h,0f7h,0e7h,020h,00fh,0e7h,0f7h,0ech,060h,007h,0f3h,0dbh,0dfh,0c0h,007h,0feh	; 0b49  ... ....`.......
	defb 07eh,07fh,0c0h,007h,0f3h,0ebh,0dfh,0c0h,003h,0f3h,0f7h,0ffh,080h,003h,0f7h,0f7h	; 0b59  ~...............
	defb 0e7h,080h,003h,0ffh,0f7h,0e7h,080h,001h,0f3h,0ffh,0cfh,000h,047h	; 0b69  ............G

; ----------------------------------------------------------------------
; DATOS cara_de_poli: La cara de Poli Diaz: 32 por 24 puntos, de un solo color
;   0x0b76..0x0bdb  (101 bytes)
DATA_cara_de_poli:
	defb 048h,098h,0dah,08bh,000h,001h,000h,080h,000h,004h,000h,020h,000h,000h,000h,000h	; 0b76  H.......... ....
	defb 000h,010h,000h,008h,000h,000h,07fh,000h,000h,020h,0ffh,080h,000h,003h,0ffh,0c4h	; 0b86  ......... ......
	defb 000h,027h,0ffh,0e0h,000h,024h,038h,024h,000h,000h,056h,000h,000h,02dh,0ffh,0b4h	; 0b96  .'...$8$..V..-..
	defb 000h,02fh,0ffh,0f4h,000h,037h,0ffh,0ech,000h,017h,0bdh,0e8h,000h,003h,0c3h,0c0h	; 0ba6  ./...7..........
	defb 000h,007h,0e7h,0e0h,000h,007h,0ffh,0e0h,000h,003h,081h,0c0h,000h,005h,0ffh,0a0h	; 0bb6  ................
	defb 000h,004h,0e7h,020h,000h,01eh,07eh,078h,00fh,0ffh,000h,0ffh,07fh,0ffh,0ddh,0ffh	; 0bc6  ... ..~x........
	defb 0feh,0bfh,0e3h,0ffh,047h	; 0bd6

; ----------------------------------------------------------------------
; DATOS cara_sparring: La cara del sparring: 32 por 24 puntos, de un solo
;   color
;   0x0bdb..0x0c40  (101 bytes)
DATA_cara_sparring:
	defb 048h,098h,03fh,08ch,000h,001h,000h,080h,000h,004h,000h,020h,000h,003h,080h,0c0h	; 0bdb  H.?........ ....
	defb 000h,013h,0c1h,0c8h,000h,006h,0ffh,0e0h,000h,027h,0ffh,0e0h,000h,007h,0ffh,0e4h	; 0beb  .........'......
	defb 000h,024h,03ch,020h,000h,001h,018h,080h,000h,014h,05ah,028h,000h,02fh,0ffh,0f4h	; 0bfb  .$< ......Z(./..
	defb 000h,02fh,0ffh,0f4h,000h,037h,0ffh,0ech,000h,017h,099h,0e8h,000h,003h,0ffh,0c0h	; 0c0b  ./...7..........
	defb 000h,007h,0c3h,0e0h,000h,007h,081h,0e0h,000h,003h,03ch,0c0h,000h,001h,0c3h,080h	; 0c1b  ..........<.....
	defb 000h,004h,0ffh,020h,000h,01eh,07eh,078h,00fh,0ffh,000h,0ffh,07fh,0ffh,0ddh,0ffh	; 0c2b  ... ..~x........
	defb 0feh,0bfh,0e3h,0ffh,047h	; 0c3b

; ----------------------------------------------------------------------
; DATOS cara_jacobsen: La cara de Jacobsen: 32 por 24 puntos, de un solo color
;   0x0c40..0x0ca5  (101 bytes)
DATA_cara_jacobsen:
	defb 048h,098h,0a4h,08ch,000h,001h,000h,080h,000h,004h,000h,020h,000h,000h,018h,000h	; 0c40  H.......... ....
	defb 000h,010h,03ch,008h,000h,000h,03eh,000h,000h,020h,07fh,080h,000h,001h,0ffh,0c4h	; 0c50  ..<...>.. ......
	defb 000h,020h,03ch,020h,000h,005h,018h,084h,000h,040h,0dah,020h,000h,007h,0ffh,0f2h	; 0c60  . < .....@. ....
	defb 000h,087h,0efh,0f0h,000h,007h,0dfh,0e0h,000h,087h,09dh,0e0h,000h,083h,0e7h,0c2h	; 0c70  ................
	defb 000h,006h,0ffh,0e4h,000h,027h,0c1h,0e0h,000h,013h,080h,0c8h,000h,001h,0ffh,0a0h	; 0c80  .....'..........
	defb 000h,004h,0e3h,020h,000h,01eh,07eh,078h,00fh,0ffh,000h,0ffh,07fh,0ffh,081h,0ffh	; 0c90  ... ..~x........
	defb 0feh,0bfh,0ffh,0ffh,047h	; 0ca0

; ----------------------------------------------------------------------
; DATOS cara_hernando: La cara de Hernando: 32 por 24 puntos, de un solo color
;   0x0ca5..0x0d0a  (101 bytes)
DATA_cara_hernando:
	defb 048h,098h,009h,08dh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 0ca5  H...............
	defb 000h,001h,0c3h,080h,000h,003h,0efh,0d0h,000h,00bh,0ffh,0e0h,000h,007h,0ffh,0f0h	; 0cb5  ................
	defb 000h,00fh,0ffh,0e0h,000h,007h,09bh,0f0h,000h,034h,03ch,06ch,000h,069h,05dh,016h	; 0cc5  .........4<l.i].
	defb 000h,04eh,09eh,0f2h,000h,055h,09fh,02ah,000h,037h,0bdh,0ech,000h,003h,042h,0e0h	; 0cd5  .N...U.*.7....B.
	defb 000h,001h,0e7h,0c0h,000h,006h,0ffh,0a0h,000h,007h,0ffh,0e0h,000h,003h,081h,0e0h	; 0ce5  ................
	defb 000h,005h,07eh,0d0h,000h,01eh,0e7h,0b8h,00fh,0ffh,07fh,07fh,07fh,0f7h,0b6h,0efh	; 0cf5  ..~.............
	defb 0feh,0bfh,0c1h,0ffh,047h	; 0d05

; ----------------------------------------------------------------------
; DATOS cara_de_lorenzi: La cara de De Lorenzi: 32 por 24 puntos, de un solo
;   color
;   0x0d0a..0x0d6f  (101 bytes)
DATA_cara_de_lorenzi:
	defb 048h,098h,06eh,08dh,000h,005h,000h,080h,000h,010h,000h,020h,000h,000h,000h,000h	; 0d0a  H.n........ ....
	defb 000h,040h,000h,008h,000h,000h,001h,000h,000h,040h,083h,080h,000h,003h,0e7h,0c4h	; 0d1a  .@.......@......
	defb 000h,047h,0ffh,0e0h,000h,043h,0ffh,0c4h,000h,003h,0ffh,0e0h,000h,065h,0ddh,0f4h	; 0d2a  .G...C.......e..
	defb 000h,0b7h,008h,07ah,000h,0aeh,02ah,02ah,000h,0cfh,0ffh,0eah,000h,067h,0bfh,0dch	; 0d3a  ...z..**.....g..
	defb 000h,011h,099h,0e8h,000h,007h,020h,0e0h,000h,003h,07eh,0c0h,000h,005h,041h,0a0h	; 0d4a  ...... ...~...A.
	defb 000h,005h,0beh,0a0h,000h,01eh,0e3h,078h,00fh,0ffh,03eh,0ffh,07fh,0ffh,09dh,0ffh	; 0d5a  .......x..>.....
	defb 0feh,0bfh,0c3h,0ffh,047h	; 0d6a

; ----------------------------------------------------------------------
; DATOS cara_cassi: La cara de Cassi: 32 por 24 puntos, de un solo color
;   0x0d6f..0x0dd4  (101 bytes)
DATA_cara_cassi:
	defb 048h,098h,0d3h,08dh,000h,002h,000h,040h,000h,008h,000h,010h,000h,010h,000h,000h	; 0d6f  H......@........
	defb 000h,020h,000h,008h,000h,020h,001h,080h,000h,040h,01fh,084h,000h,063h,0ffh,080h	; 0d7f  . ... ...@...c..
	defb 000h,047h,0ffh,0e0h,000h,048h,07eh,030h,000h,044h,03ch,040h,000h,042h,0dah,0a4h	; 0d8f  .G...H~0.D<@.B..
	defb 000h,007h,05dh,0f4h,000h,02ch,0deh,070h,000h,00fh,0a7h,0f0h,000h,00fh,03dh,0f0h	; 0d9f  ..]..,.p......=.
	defb 000h,00eh,092h,0f0h,000h,005h,0ffh,0e0h,000h,006h,0c3h,060h,000h,007h,000h,0e0h	; 0daf  ...........`....
	defb 000h,003h,0bdh,0c0h,000h,01bh,0c3h,0d8h,00fh,0fdh,0ffh,0bfh,07fh,0feh,06eh,07fh	; 0dbf  ..............n.
	defb 0feh,0bfh,081h,0ffh,047h	; 0dcf

; ----------------------------------------------------------------------
; DATOS cara_whitaker: La cara de Whitaker: 32 por 24 puntos, de un solo color
;   0x0dd4..0x0e39  (101 bytes)
DATA_cara_whitaker:
	defb 048h,098h,038h,08eh,000h,005h,000h,080h,000h,010h,000h,020h,000h,000h,000h,080h	; 0dd4  H.8........ ....
	defb 000h,043h,081h,0d0h,000h,007h,0ffh,0e0h,000h,04fh,0ffh,0e0h,000h,00fh,0ffh,0e4h	; 0de4  .C.......O......
	defb 000h,047h,0ffh,0f0h,000h,040h,036h,014h,000h,001h,049h,040h,000h,066h,02ah,034h	; 0df4  .G...@6...I@.f*4
	defb 000h,097h,0ddh,0f2h,000h,08fh,0e7h,0e2h,000h,0cfh,099h,0eah,000h,067h,05ah,0c4h	; 0e04  .............gZ.
	defb 000h,011h,020h,0e8h,000h,006h,07fh,040h,000h,002h,0c9h,080h,000h,005h,080h,0a0h	; 0e14  .. ....@........
	defb 000h,005h,03eh,020h,000h,01ch,0c1h,038h,00fh,0feh,07eh,07fh,07fh,0ffh,03ch,0ffh	; 0e24  ..> ...8..~...<.
	defb 0feh,0bfh,0c3h,0ffh,047h	; 0e34

; ----------------------------------------------------------------------
; DATOS letra_a: A, de ataque: 8 por 8 puntos, de un solo color
;   0x0e39..0x0e46  (13 bytes)
DATA_letra_a:
	defb 042h,088h,045h,08eh,03ch,066h,0c3h,0c3h,0ffh,0ffh,0c3h,0c3h,005h	; 0e39  B.E.<f.......

; ----------------------------------------------------------------------
; DATOS letra_d: D, de defensa: 8 por 8 puntos, de un solo color
;   0x0e46..0x0e53  (13 bytes)
DATA_letra_d:
	defb 042h,088h,052h,08eh,0fch,0c6h,0c3h,0c3h,0c3h,0c3h,0c6h,0fch,005h	; 0e46  B.R..........

; ----------------------------------------------------------------------
; DATOS letra_ninguna: El hueco: 8 por 8 puntos, de un solo color
;   0x0e53..0x0e60  (13 bytes)
DATA_letra_ninguna:
	defb 042h,088h,05fh,08eh,000h,000h,000h,000h,000h,000h,000h,000h,005h	; 0e53  B._..........

; ----------------------------------------------------------------------
; DATOS campana_1: El martillo en la campana: 16 por 16 puntos, y sus colores,
;   uno por caracter
;   0x0e60..0x0e88  (40 bytes)
DATA_campana_1:
	defb 044h,090h,084h,00eh,000h,000h,000h,03ah,000h,07dh,003h,07ch,003h,04dh,001h,05ch	; 0e60  D......:.}.|.M.\
	defb 001h,07dh,001h,07ch,000h,0b9h,000h,042h,000h,035h,000h,053h,000h,067h,000h,077h	; 0e70  .}.|...B.5.S.g.w
	defb 000h,077h,000h,077h,046h,047h,040h,046h	; 0e80  .w.wFG@F

; ----------------------------------------------------------------------
; DATOS campana_2: El martillo, fuera: 16 por 16 puntos, y sus colores, uno
;   por caracter
;   0x0e88..0x0eb0  (40 bytes)
DATA_campana_2:
	defb 044h,090h,0ach,00eh,000h,000h,000h,002h,000h,07dh,000h,0feh,019h,0cfh,019h,0dfh	; 0e88  D........}......
	defb 008h,0feh,004h,07ch,003h,001h,000h,0c2h,000h,035h,000h,053h,000h,067h,000h,077h	; 0e98  ...|.....5.S.g.w
	defb 000h,077h,000h,077h,046h,047h,046h,046h	; 0ea8  .w.wFGFF

; ----------------------------------------------------------------------
; DATOS suelto_busto: Un boxeador de medio cuerpo que no usa nadie: 40 por 40
;   puntos, de un solo color
;   0x0eb0..0x0f7d  (205 bytes)
DATA_suelto_busto:
	defb 04ah,0a8h,07ch,08fh,000h,000h,000h,000h,000h,000h,000h,0ffh,000h,000h,000h,003h	; 0eb0  J.|.............
	defb 000h,0c0h,000h,000h,004h,000h,020h,000h,000h,009h,000h,090h,000h,000h,00bh,0ffh	; 0ec0  ...... .........
	defb 0d0h,000h,000h,00ah,02ch,050h,000h,000h,007h,06eh,0e0h,000h,000h,007h,0efh,0e0h	; 0ed0  ....,P...n......
	defb 000h,000h,003h,0bdh,0c0h,000h,000h,003h,0c3h,0c0h,000h,000h,001h,0ffh,080h,000h	; 0ee0  ................
	defb 000h,001h,081h,000h,000h,000h,000h,0ffh,040h,000h,000h,07dh,07eh,03eh,000h,007h	; 0ef0  ........@..}~>..
	defb 0fbh,000h,05fh,0e0h,00fh,0efh,082h,0ffh,0f0h,01fh,0fdh,0d5h,0bfh,0f8h,03fh,0beh	; 0f00  .._...........?.
	defb 0e3h,07bh,0fch,03fh,0ffh,034h,0ffh,0fch,03eh,0ffh,0ffh,0ffh,07ch,03eh,0ffh,0ffh	; 0f10  .{.?.4..>...|>..
	defb 0ffh,07ch,03dh,0ffh,0ffh,0ffh,0bch,05dh,0e7h,0ffh,0e7h,0bah,06dh,0dbh,0ffh,0dbh	; 0f20  .|=....]....m...
	defb 0b6h,07fh,067h,0ffh,0e6h,0feh,07eh,09fh,0e7h,0f9h,07eh,07eh,0e0h,018h,007h,07eh	; 0f30  ..g...~...~~...~
	defb 03eh,0ffh,0ffh,0ffh,07ch,03eh,0efh,0efh,0f7h,07ch,01eh,0beh,07eh,07dh,078h,02dh	; 0f40  >...|>...|..~}x-
	defb 04dh,0ffh,0b2h,0b4h,07fh,073h,0efh,0ceh,0feh,07fh,02fh,0efh,0f4h,0feh,07fh,03fh	; 0f50  M....s..../....?
	defb 0ffh,0fch,0feh,07fh,01bh,0efh,0d8h,0feh,07eh,01fh,056h,0f8h,0feh,03eh,00fh,0efh	; 0f60  ........~.V..>..
	defb 0f0h,07ch,03eh,007h,0ffh,0e0h,07ch,03eh,000h,000h,000h,07ch,007h	; 0f70  .|>...|>...|.

; ----------------------------------------------------------------------
; DATOS pieza_0F7D: 24 por 22 puntos, con su mascara (Poli Diaz)
;   0x0f7d..0x1003  (134 bytes)
DATA_pieza_0F7D:
	defb 016h,003h,0fch,001h,001h,004h,0ffh,000h,0fch,001h,000h,0feh,0ffh,000h,0f8h,003h	; 0f7d  ................
	defb 000h,07eh,0ffh,000h,0f8h,003h,000h,07bh,07fh,000h,0f8h,002h,000h,0f4h,0ffh,000h	; 0f8d  .~.....{........
	defb 0f0h,006h,000h,0f2h,0ffh,000h,0f8h,002h,000h,0e6h,0ffh,000h,0f8h,001h,000h,00fh	; 0f9d  ................
	defb 07fh,000h,0f8h,003h,000h,0cfh,07fh,000h,0f8h,003h,010h,0c7h,07fh,000h,0fch,001h	; 0fad  ................
	defb 010h,0c7h,07fh,000h,0f8h,002h,000h,0cah,0ffh,000h,0f0h,007h,001h,09ch,0ffh,000h	; 0fbd  ................
	defb 0f0h,007h,040h,01ch,0ffh,000h,0e0h,008h,0e0h,00bh,07fh,000h,0e0h,00eh,0f0h,007h	; 0fcd  ..@.............
	defb 03fh,080h,0c1h,01ch,0f0h,007h,03fh,080h,0c0h,01ch,0f8h,000h,07fh,000h,0e0h,00bh	; 0fdd  ?.....?.........
	defb 07fh,000h,0ffh,000h,0f0h,007h,03fh,080h,0ffh,000h,0f0h,007h,03fh,080h,0ffh,000h	; 0fed  ......?.....?...
	defb 0f8h,000h,07fh,000h,0ffh,000h	; 0ffd

; ----------------------------------------------------------------------
; DATOS pieza_1003: 24 por 23 puntos, con su mascara (Poli Diaz)
;   0x1003..0x108f  (140 bytes)
DATA_pieza_1003:
	defb 017h,003h,0fch,001h,001h,004h,0ffh,000h,0fch,001h,001h,0fch,0ffh,000h,0f8h,003h	; 1003  ................
	defb 001h,07ch,0ffh,000h,0f8h,002h,000h,0feh,0ffh,000h,0f8h,002h,000h,0fah,0ffh,000h	; 1013  .|..............
	defb 0f0h,005h,000h,0f4h,0ffh,000h,0f0h,005h,000h,0e2h,0ffh,000h,0f0h,002h,000h,00eh	; 1023  ................
	defb 0ffh,000h,0f8h,003h,000h,0ceh,0ffh,000h,0f8h,003h,000h,0ceh,0ffh,000h,0f8h,003h	; 1033  ................
	defb 010h,0c6h,0ffh,000h,0f8h,003h,020h,08eh,0ffh,000h,0f0h,007h,021h,088h,0ffh,000h	; 1043  ...... .....!...
	defb 0f0h,007h,061h,00ch,0ffh,000h,0f0h,006h,0c0h,01ch,0ffh,000h,0e0h,008h,0c0h,01bh	; 1053  ..a.............
	defb 07fh,000h,0e0h,00eh,0c0h,01fh,03fh,080h,0e1h,00ch,0e0h,007h,03fh,080h,0c0h,01ch	; 1063  ......?.....?...
	defb 0f8h,000h,07fh,000h,0c0h,01bh,07fh,000h,0ffh,000h,0c0h,01fh,03fh,080h,0ffh,000h	; 1073  ............?...
	defb 0e0h,007h,03fh,080h,0ffh,000h,0f8h,000h,07fh,000h,0ffh,000h	; 1083  ..?.........

; ----------------------------------------------------------------------
; DATOS pieza_108F: 24 por 23 puntos, con su mascara (Poli Diaz)
;   0x108f..0x111b  (140 bytes)
DATA_pieza_108F:
	defb 017h,003h,0ffh,000h,07bh,000h,0ffh,000h,0feh,000h,001h,084h,0ffh,000h,0fch,001h	; 108f  ....{...........
	defb 001h,0fch,0ffh,000h,0fch,001h,000h,0beh,0ffh,000h,0fch,001h,000h,07eh,0ffh,000h	; 109f  .............~..
	defb 0fch,001h,000h,07bh,07fh,000h,0f8h,002h,000h,0f4h,07fh,000h,0f8h,002h,000h,0f3h	; 10af  ...{............
	defb 07fh,000h,0fch,001h,000h,00fh,07fh,000h,0fch,001h,000h,0e7h,07fh,000h,0fch,001h	; 10bf  ................
	defb 000h,0e7h,07fh,000h,0f8h,001h,018h,0c3h,03fh,080h,0f8h,003h,038h,0c3h,03fh,080h	; 10cf  ........?...8.?.
	defb 0f0h,005h,030h,087h,07fh,000h,0e0h,00fh,070h,005h,07fh,000h,0c0h,016h,0f0h,006h	; 10df  ..0.....p.......
	defb 0ffh,000h,081h,038h,0f8h,002h,0ffh,000h,007h,050h,0f8h,003h,03fh,000h,007h,070h	; 10ef  ...8.....P..?..p
	defb 0f0h,006h,01fh,0c0h,003h,068h,0f0h,007h,00fh,0e0h,081h,03ch,0f8h,001h,00fh,0e0h	; 10ff  .....h.....<....
	defb 0c1h,01ch,0feh,000h,01fh,000h,0e3h,000h,0ffh,000h,0ffh,000h	; 110f  ............

; ----------------------------------------------------------------------
; DATOS pieza_111B: 24 por 23 puntos, con su mascara (Poli Diaz)
;   0x111b..0x11a7  (140 bytes)
DATA_pieza_111B:
	defb 017h,003h,0feh,000h,0fbh,000h,0ffh,000h,0fch,001h,001h,004h,0ffh,000h,0fch,001h	; 111b  ................
	defb 001h,0fch,0ffh,000h,0f8h,002h,000h,0feh,0ffh,000h,0f8h,002h,000h,0fah,0ffh,000h	; 112b  ................
	defb 0f8h,002h,000h,0f4h,0ffh,000h,0f8h,003h,000h,072h,0ffh,000h,0f8h,002h,000h,086h	; 113b  .........r......
	defb 0ffh,000h,0fch,000h,000h,0f6h,0ffh,000h,0feh,000h,000h,0feh,0ffh,000h,0ffh,000h	; 114b  ................
	defb 000h,076h,0ffh,000h,0ffh,000h,000h,07ah,0ffh,000h,0ffh,000h,081h,038h,0ffh,000h	; 115b  .v.....z.....8..
	defb 0ffh,000h,083h,038h,0ffh,000h,0ffh,000h,007h,070h,0ffh,000h,0feh,000h,007h,050h	; 116b  ...8.....p.....P
	defb 0ffh,000h,0fch,001h,00fh,060h,0ffh,000h,0fch,001h,00fh,060h,0ffh,000h,0feh,000h	; 117b  .....`.....`....
	defb 007h,0e0h,0ffh,000h,0feh,000h,003h,0d8h,0ffh,000h,0ffh,000h,001h,07ch,0ffh,000h	; 118b  .............|..
	defb 0ffh,000h,081h,03ch,0ffh,000h,0ffh,000h,0c3h,000h,0ffh,000h	; 119b  ...<........

; ----------------------------------------------------------------------
; DATOS pieza_11A7: 16 por 16 puntos, con su mascara (Poli Diaz)
;   0x11a7..0x11e9  (66 bytes)
DATA_pieza_11A7:
	defb 010h,002h,0ffh,000h,017h,000h,0feh,000h,003h,000h,0fch,000h,003h,000h,0fch,000h	; 11a7  ................
	defb 003h,038h,0fch,001h,003h,010h,0fch,001h,003h,0d8h,0feh,000h,003h,0e8h,0feh,000h	; 11b7  .8..............
	defb 003h,0c0h,0ffh,000h,007h,070h,0ffh,000h,08fh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 11c7  .....p..........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 11d7  ................
	defb 0ffh,000h	; 11e7

; ----------------------------------------------------------------------
; DATOS pieza_11E9: 16 por 16 puntos, con su mascara (Poli Diaz)
;   0x11e9..0x122b  (66 bytes)
DATA_pieza_11E9:
	defb 010h,002h,0ffh,000h,00fh,000h,0feh,000h,007h,000h,0fch,000h,003h,010h,0fch,000h	; 11e9  ................
	defb 003h,060h,0fch,000h,001h,05ch,0fch,000h,000h,0aeh,0feh,000h,000h,072h,0ffh,000h	; 11f9  .`...\.......r..
	defb 000h,034h,0ffh,000h,0c0h,00ah,0ffh,000h,0f0h,006h,0ffh,000h,0ffh,000h,0ffh,000h	; 1209  .4..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1219  ................
	defb 0ffh,000h	; 1229

; ----------------------------------------------------------------------
; DATOS pieza_122B: 16 por 16 puntos, con su mascara (Poli Diaz)
;   0x122b..0x126d  (66 bytes)
DATA_pieza_122B:
	defb 010h,002h,0fch,000h,01fh,000h,0f8h,000h,00fh,000h,0f0h,002h,007h,000h,0f0h,004h	; 122b  ................
	defb 007h,000h,0e0h,003h,007h,060h,0c0h,017h,003h,020h,0e0h,017h,00fh,0c0h,0f0h,004h	; 123b  .....`... ......
	defb 00fh,0a0h,0f8h,002h,05fh,000h,0fch,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 124b  ...._...........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 125b  ................
	defb 0ffh,000h	; 126b

; ----------------------------------------------------------------------
; DATOS pieza_126D: 24 por 16 puntos, con su mascara (Poli Diaz)
;   0x126d..0x12cf  (98 bytes)
DATA_pieza_126D:
	defb 010h,003h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,01fh,000h,09fh,000h,0f8h,000h	; 126d  ................
	defb 00eh,000h,00fh,000h,0f0h,006h,004h,000h,007h,000h,0e0h,00ch,004h,000h,007h,010h	; 127d  ................
	defb 0e0h,00ch,000h,014h,007h,000h,0c0h,008h,000h,026h,007h,000h,0c0h,012h,000h,00bh	; 128d  .........&......
	defb 003h,008h,0c0h,00dh,000h,03bh,003h,078h,0c0h,01eh,000h,044h,003h,038h,0c0h,01ch	; 129d  .....;.x...D.8..
	defb 000h,0fbh,087h,010h,0e0h,009h,000h,0deh,0cfh,000h,0f0h,001h,000h,0bah,0ffh,000h	; 12ad  ................
	defb 0feh,000h,001h,0f4h,0ffh,000h,0feh,000h,001h,0e8h,0ffh,000h,0ffh,000h,0ffh,000h	; 12bd  ................
	defb 0ffh,000h	; 12cd

; ----------------------------------------------------------------------
; DATOS pieza_12CF: 24 por 16 puntos, con su mascara (Poli Diaz)
;   0x12cf..0x1331  (98 bytes)
DATA_pieza_12CF:
	defb 010h,003h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0cfh,000h,0ffh,000h,0ffh,000h	; 12cf  ................
	defb 00fh,010h,0ffh,000h,0feh,000h,007h,0e8h,09fh,000h,0fch,001h,003h,0bch,08fh,060h	; 12df  ...............`
	defb 0f8h,003h,000h,0ffh,007h,0f0h,0f8h,003h,000h,0feh,007h,0f0h,0f8h,001h,000h,0c2h	; 12ef  ................
	defb 003h,0c0h,0f0h,006h,000h,000h,001h,088h,0f0h,005h,000h,080h,001h,080h,0f0h,007h	; 12ff  ................
	defb 000h,080h,001h,000h,0f8h,003h,000h,005h,001h,000h,0fch,000h,000h,043h,003h,040h	; 130f  .............C.@
	defb 0ffh,000h,000h,07ah,087h,030h,0ffh,000h,081h,034h,0cfh,000h,0ffh,000h,0c3h,000h	; 131f  ...z.0...4......
	defb 0ffh,000h	; 132f

; ----------------------------------------------------------------------
; DATOS pieza_1331: 24 por 17 puntos, con su mascara (Poli Diaz)
;   0x1331..0x1399  (104 bytes)
DATA_pieza_1331:
	defb 011h,003h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1331  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,01fh,000h,0ffh,000h,0feh,000h,00fh,0e0h,0ffh,000h	; 1341  ................
	defb 0fch,001h,000h,0f0h,07fh,000h,0f8h,003h,000h,0f2h,031h,000h,0f8h,003h,000h,074h	; 1351  ..........1....t
	defb 020h,000h,0f0h,006h,000h,0b0h,000h,002h,0f0h,006h,000h,0e0h,000h,040h,0f0h,007h	; 1361   ............@..
	defb 000h,058h,000h,0c0h,0f0h,007h,000h,07dh,001h,080h,0f0h,005h,000h,078h,003h,038h	; 1371  .X.....}.....x.8
	defb 0f8h,003h,000h,0b6h,007h,0f0h,0f8h,003h,001h,04ch,00fh,060h,0fch,001h,003h,0f8h	; 1381  .........L.`....
	defb 09fh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1391  ........

; ----------------------------------------------------------------------
; DATOS pieza_1399: 24 por 24 puntos, con su mascara (Poli Diaz)
;   0x1399..0x142b  (146 bytes)
DATA_pieza_1399:
	defb 018h,003h,0ffh,000h,0ffh,000h,00fh,000h,0ffh,000h,0feh,000h,007h,020h,0ffh,000h	; 1399  ............. ..
	defb 0feh,000h,007h,000h,0ffh,000h,0feh,000h,007h,000h,0ffh,000h,0ffh,000h,007h,000h	; 13a9  ................
	defb 0ffh,000h,0ffh,000h,087h,000h,0ffh,000h,0ffh,000h,0c3h,018h,0ffh,000h,0ffh,000h	; 13b9  ................
	defb 0c1h,01ch,0ffh,000h,0ffh,000h,0c1h,01ch,0ffh,000h,07fh,000h,080h,01eh,0f8h,000h	; 13c9  ................
	defb 07ch,080h,000h,06eh,0f0h,006h,018h,003h,001h,0bch,0e0h,00ch,000h,007h,003h,070h	; 13d9  |..n...........p
	defb 0e0h,00ch,000h,007h,00fh,060h,0c0h,01ch,000h,027h,01fh,000h,080h,030h,000h,04fh	; 13e9  .....`...'...0.O
	defb 07fh,000h,000h,028h,000h,016h,0ffh,000h,000h,07ch,000h,008h,0ffh,000h,000h,07ch	; 13f9  ...(.....|.....|
	defb 000h,0b6h,0ffh,000h,080h,039h,000h,0deh,0ffh,000h,0c4h,001h,001h,0b4h,0ffh,000h	; 1409  .....9..........
	defb 0feh,000h,001h,0fch,0ffh,000h,0ffh,000h,001h,064h,0ffh,000h,0ffh,000h,0ffh,000h	; 1419  .........d......
	defb 0ffh,000h	; 1429

; ----------------------------------------------------------------------
; DATOS pieza_142B: 24 por 16 puntos, con su mascara (Poli Diaz)
;   0x142b..0x148d  (98 bytes)
DATA_pieza_142B:
	defb 010h,003h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0c3h,000h,0ffh,000h,0ffh,000h	; 142b  ................
	defb 001h,000h,08fh,000h,0feh,000h,001h,080h,007h,000h,0fch,001h,000h,0a0h,007h,000h	; 143b  ................
	defb 0fch,001h,000h,080h,007h,010h,0f8h,003h,000h,001h,007h,000h,0f8h,002h,000h,083h	; 144b  ................
	defb 007h,000h,0f0h,005h,000h,0e5h,003h,080h,0f0h,007h,000h,0cdh,003h,0d8h,0f0h,007h	; 145b  ................
	defb 000h,08bh,003h,098h,0f8h,003h,000h,013h,001h,03ch,0fch,000h,000h,03ch,001h,03ch	; 146b  .........<...<.<
	defb 0feh,000h,003h,070h,0c3h,018h,0ffh,000h,00fh,080h,0e7h,000h,0ffh,000h,0ffh,000h	; 147b  ...p............
	defb 0ffh,000h	; 148b

; ----------------------------------------------------------------------
; DATOS pieza_148D: 24 por 16 puntos, con su mascara (Poli Diaz)
;   0x148d..0x14ef  (98 bytes)
DATA_pieza_148D:
	defb 010h,003h,0ffh,000h,0f8h,000h,03fh,000h,0ffh,000h,0f8h,000h,01fh,040h,0f2h,000h	; 148d  ......?......@..
	defb 030h,000h,01fh,000h,0e0h,00ch,010h,080h,01fh,000h,0c0h,01dh,000h,000h,00fh,000h	; 149d  0...............
	defb 0c0h,01ch,000h,006h,007h,030h,0c0h,00ch,000h,00bh,003h,078h,0c0h,018h,000h,01bh	; 14ad  .....0.....x....
	defb 001h,03ch,0c0h,012h,000h,034h,003h,018h,0c0h,017h,000h,00fh,007h,080h,0c0h,01fh	; 14bd  .<...4..........
	defb 000h,01ah,00fh,080h,0e0h,00eh,000h,03bh,01fh,0c0h,0f0h,006h,000h,07fh,01fh,040h	; 14cd  .......;.......@
	defb 0f9h,000h,080h,017h,03fh,080h,0ffh,000h,0eeh,000h,07fh,000h,0ffh,000h,0ffh,000h	; 14dd  ....?...........
	defb 0ffh,000h	; 14ed

; ----------------------------------------------------------------------
; DATOS pieza_14EF: 24 por 20 puntos, con su mascara (Poli Diaz)
;   0x14ef..0x1569  (122 bytes)
DATA_pieza_14EF:
	defb 014h,003h,0feh,000h,0fbh,000h,0ffh,000h,0fch,001h,001h,004h,0ffh,000h,0fch,001h	; 14ef  ................
	defb 000h,0feh,0ffh,000h,0f8h,002h,000h,0fdh,07fh,000h,0f8h,002h,000h,0f8h,07fh,000h	; 14ff  ................
	defb 0fch,001h,000h,071h,03fh,080h,0fch,001h,000h,048h,01fh,0c0h,0feh,000h,000h,0bch	; 150f  ...q?....H......
	defb 01fh,0c0h,0ffh,000h,000h,03ch,00fh,0e0h,0ffh,000h,0c0h,01eh,01fh,040h,0ffh,000h	; 151f  .....<.......@..
	defb 0c0h,00eh,03fh,080h,0ffh,000h,080h,035h,07fh,000h,0ffh,000h,000h,06bh,01fh,080h	; 152f  ..?....5.....k..
	defb 0ffh,000h,000h,077h,00fh,060h,0feh,000h,008h,0e1h,007h,0f0h,0fch,001h,006h,0f0h	; 153f  ...w.`..........
	defb 007h,070h,0fch,001h,003h,0d8h,08fh,000h,0feh,000h,001h,07ch,0ffh,000h,0ffh,000h	; 154f  .p.........|....
	defb 081h,01ch,0ffh,000h,0ffh,000h,0e3h,000h,0ffh,000h	; 155f  ..........

; ----------------------------------------------------------------------
; DATOS pieza_1569: 24 por 20 puntos, con su mascara (Poli Diaz)
;   0x1569..0x15e3  (122 bytes)
DATA_pieza_1569:
	defb 014h,003h,0ffh,000h,0c0h,010h,01fh,040h,0ffh,000h,0c0h,01fh,00fh,0e0h,0ffh,000h	; 1569  .......@........
	defb 080h,037h,00fh,0e0h,0ffh,000h,080h,037h,007h,0b0h,0ffh,000h,080h,02fh,00fh,040h	; 1579  .7.....7...../.@
	defb 0ffh,000h,000h,06fh,00fh,020h,0ffh,000h,080h,02eh,00fh,060h,0ffh,000h,0c0h,010h	; 1589  ...o. .....`....
	defb 007h,0f0h,0feh,000h,000h,03ch,007h,0f0h,0fch,001h,000h,0bch,007h,070h,0f4h,001h	; 1599  .....<.......p..
	defb 000h,0ddh,007h,070h,0e0h,00bh,000h,01dh,00fh,0a0h,0c0h,01ch,000h,0fch,01fh,000h	; 15a9  ...p............
	defb 0c0h,01fh,003h,068h,0ffh,000h,080h,02fh,007h,070h,0ffh,000h,000h,078h,00fh,000h	; 15b9  ...h.../.p...x..
	defb 0ffh,000h,007h,070h,0ffh,000h,0ffh,000h,00fh,060h,0ffh,000h,0ffh,000h,09fh,000h	; 15c9  ...p.....`......
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 15d9  ..........

; ----------------------------------------------------------------------
; DATOS pieza_15E3: 32 por 16 puntos, con su mascara (Poli Diaz)
;   0x15e3..0x1665  (130 bytes)
DATA_pieza_15E3:
	defb 010h,004h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,00fh,000h	; 15e3  ................
	defb 0ffh,000h,08eh,000h,000h,001h,007h,0e0h,0ffh,000h,000h,011h,000h,027h,003h,0f0h	; 15f3  .............'..
	defb 0e3h,000h,000h,030h,000h,04eh,000h,02ch,0c1h,000h,080h,02ch,000h,04ch,000h,00fh	; 1603  ...0.N.,...,.L..
	defb 041h,000h,0c0h,00eh,000h,098h,000h,005h,001h,084h,0e0h,00dh,000h,098h,000h,001h	; 1613  A...............
	defb 003h,0c0h,0f0h,005h,000h,098h,000h,001h,00fh,0e0h,0f8h,000h,000h,0c8h,000h,006h	; 1623  ................
	defb 003h,040h,0feh,000h,000h,068h,000h,00fh,001h,008h,0ffh,000h,080h,014h,001h,01ch	; 1633  .@...h..........
	defb 001h,004h,0ffh,000h,0e0h,003h,003h,0f0h,001h,000h,0ffh,000h,0fch,000h,00fh,000h	; 1643  ................
	defb 001h,000h,0ffh,000h,0ffh,000h,0ffh,000h,083h,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1653  ................
	defb 0ffh,000h	; 1663

; ----------------------------------------------------------------------
; DATOS pieza_1665: 24 por 16 puntos, con su mascara (Poli Diaz)
;   0x1665..0x16c7  (98 bytes)
DATA_pieza_1665:
	defb 010h,003h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1665  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0c7h,000h,0ffh,000h,0ffh,000h,083h,038h,0ffh,000h	; 1675  .............8..
	defb 0ffh,000h,001h,07ch,0ffh,000h,0feh,000h,001h,0f0h,007h,000h,0feh,000h,000h,0ech	; 1685  ...|............
	defb 003h,048h,0fch,001h,000h,0a8h,003h,000h,0fch,001h,000h,098h,003h,000h,0fch,001h	; 1695  .H..............
	defb 000h,0c8h,007h,000h,0fch,001h,000h,0b0h,01fh,000h,0feh,000h,000h,0fch,03fh,000h	; 16a5  ..............?.
	defb 0feh,000h,000h,0eeh,0ffh,000h,0ffh,000h,001h,078h,0ffh,000h,0ffh,000h,081h,034h	; 16b5  .........x.....4
	defb 0ffh,000h	; 16c5

; ----------------------------------------------------------------------
; DATOS pieza_16C7: 24 por 16 puntos, con su mascara (Poli Diaz)
;   0x16c7..0x1729  (98 bytes)
DATA_pieza_16C7:
	defb 010h,003h,0ffh,000h,0ffh,000h,0ffh,000h,0fch,000h,07fh,000h,0ffh,000h,0f8h,000h	; 16c7  ................
	defb 03ch,000h,07fh,000h,0c0h,000h,018h,003h,03fh,080h,080h,010h,000h,007h,01fh,000h	; 16d7  <.......?.......
	defb 080h,030h,000h,09fh,003h,060h,080h,021h,000h,03eh,000h,0c4h,080h,008h,000h,06eh	; 16e7  .0...`.!.>.....n
	defb 000h,082h,000h,054h,000h,0ech,000h,000h,000h,079h,001h,010h,080h,000h,000h,07bh	; 16f7  ...T.....y.....{
	defb 001h,0ech,0c1h,000h,080h,033h,001h,0bch,0e3h,000h,0c0h,001h,003h,078h,0ffh,000h	; 1707  .....3.......x..
	defb 0fch,001h,003h,0e8h,0ffh,000h,0feh,000h,007h,0d0h,0ffh,000h,0ffh,000h,0ffh,000h	; 1717  ................
	defb 0ffh,000h	; 1727

; ----------------------------------------------------------------------
; DATOS pieza_1729: 24 por 24 puntos, con su mascara (Poli Diaz)
;   0x1729..0x17bb  (146 bytes)
DATA_pieza_1729:
	defb 018h,003h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1729  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0f1h,000h,0ffh,000h,0ffh,000h,0e0h,008h,0ffh,000h	; 1739  ................
	defb 0ffh,000h,0c0h,010h,07fh,000h,0ffh,000h,0c0h,000h,07fh,000h,0ffh,000h,0c0h,000h	; 1749  ................
	defb 03fh,000h,0ffh,000h,0e0h,000h,01fh,040h,0ffh,000h,0fch,000h,00fh,0a0h,0f8h,000h	; 1759  ?......@........
	defb 07ch,080h,007h,070h,0f0h,006h,018h,000h,003h,078h,0e0h,00ch,000h,002h,003h,078h	; 1769  |..p.....x.....x
	defb 0e0h,00ch,000h,006h,007h,030h,0c0h,018h,000h,027h,00fh,000h,080h,030h,000h,047h	; 1779  .....0...'...0.G
	defb 03fh,000h,000h,028h,000h,017h,07fh,000h,000h,07ch,000h,008h,0ffh,000h,000h,07ch	; 1789  ?..(.....|.....|
	defb 000h,0f6h,0ffh,000h,080h,039h,000h,0deh,0ffh,000h,0c4h,001h,001h,0bch,0ffh,000h	; 1799  .....9..........
	defb 0feh,000h,001h,0f4h,0ffh,000h,0ffh,000h,003h,068h,0ffh,000h,0ffh,000h,0ffh,000h	; 17a9  .........h......
	defb 0ffh,000h	; 17b9

; ----------------------------------------------------------------------
; DATOS pieza_17BB: 24 por 24 puntos, con su mascara (Poli Diaz)
;   0x17bb..0x184d  (146 bytes)
DATA_pieza_17BB:
	defb 018h,003h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 17bb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 17cb  ................
	defb 0ffh,000h,0f1h,000h,0ffh,000h,0ffh,000h,0e0h,000h,0ffh,000h,0ffh,000h,0c0h,006h	; 17db  ................
	defb 07fh,000h,0ffh,000h,0c0h,002h,07fh,000h,0ffh,000h,0c0h,000h,07fh,000h,0f8h,000h	; 17eb  ................
	defb 040h,000h,0ffh,000h,0f0h,003h,001h,000h,0ffh,000h,0f0h,007h,000h,090h,08fh,000h	; 17fb  @...............
	defb 0f0h,007h,000h,03ah,007h,010h,0f0h,007h,000h,073h,003h,008h,0f0h,003h,000h,0f3h	; 180b  ...:.....s......
	defb 003h,080h,0f8h,000h,000h,0f3h,003h,000h,0f8h,002h,000h,060h,007h,000h,0fch,000h	; 181b  ...........`....
	defb 000h,005h,00fh,060h,0fch,001h,000h,00ah,01fh,040h,0feh,000h,000h,0fah,03fh,000h	; 182b  ...`.....@....?.
	defb 0feh,000h,001h,0dch,0ffh,000h,0ffh,000h,001h,074h,0ffh,000h,0ffh,000h,0ffh,000h	; 183b  .........t......
	defb 0ffh,000h	; 184b

; ----------------------------------------------------------------------
; DATOS pieza_184D: 24 por 16 puntos, con su mascara (Poli Diaz)
;   0x184d..0x18af  (98 bytes)
DATA_pieza_184D:
	defb 010h,003h,0ffh,000h,0dfh,000h,0ffh,000h,0ffh,000h,01fh,020h,03fh,000h,0fch,000h	; 184d  ........... ?...
	defb 01fh,0e0h,01fh,0c0h,0f8h,003h,00eh,0f1h,00fh,0e0h,0f0h,007h,000h,0ffh,00fh,060h	; 185d  ...............`
	defb 0f0h,007h,000h,0bfh,00fh,0c0h,0f0h,003h,000h,03dh,003h,080h,0f0h,007h,000h,0ddh	; 186d  .........=......
	defb 001h,084h,0f0h,003h,000h,08dh,001h,000h,0f8h,003h,000h,0e2h,001h,000h,0f8h,000h	; 187d  ................
	defb 000h,0f0h,083h,000h,0fch,000h,000h,0e0h,047h,000h,0fch,001h,000h,020h,03fh,000h	; 188d  ........G.... ?.
	defb 0feh,000h,000h,0c0h,03fh,000h,0ffh,000h,0c0h,021h,03fh,000h,0ffh,000h,0e0h,010h	; 189d  ....?....!?.....
	defb 07fh,000h	; 18ad

; ----------------------------------------------------------------------
; DATOS pieza_18AF: 24 por 16 puntos, con su mascara (Poli Diaz)
;   0x18af..0x1911  (98 bytes)
DATA_pieza_18AF:
	defb 010h,003h,0ffh,000h,0ffh,000h,0ffh,000h,0f9h,000h,0f8h,000h,07fh,000h,0e0h,004h	; 18af  ................
	defb 038h,003h,03fh,080h,0c0h,018h,010h,00dh,01fh,0c0h,080h,030h,000h,01fh,00fh,0a0h	; 18bf  8.?........0....
	defb 080h,030h,000h,05fh,007h,070h,000h,020h,000h,09fh,007h,060h,000h,048h,000h,02eh	; 18cf  .0._.p. ...`.H..
	defb 003h,058h,000h,034h,000h,06ch,081h,020h,000h,078h,001h,010h,080h,000h,000h,073h	; 18df  .X.4.l. .x.....s
	defb 001h,0ech,080h,000h,080h,027h,001h,07ch,080h,001h,0c0h,002h,003h,0f8h,080h,002h	; 18ef  .....'.|........
	defb 0f8h,001h,003h,0e8h,0c0h,000h,0fch,001h,007h,0d0h,0e1h,000h,0ffh,000h,0ffh,000h	; 18ff  ................
	defb 0ffh,000h	; 190f

; ----------------------------------------------------------------------
; DATOS suelto_pieza_1911: 24 por 16 puntos: no la usa ninguna figura
;   0x1911..0x1973  (98 bytes)
DATA_suelto_pieza_1911:
	defb 010h,003h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07ch,000h,03fh,000h,0f8h,000h	; 1911  ..........|.?...
	defb 078h,081h,01fh,000h,0f0h,003h,010h,0cah,00fh,000h,0f0h,007h,000h,0a0h,00fh,000h	; 1921  x...............
	defb 0f0h,007h,000h,0d0h,00fh,000h,0f0h,007h,000h,0c8h,01fh,000h,0f8h,000h,000h,0bch	; 1931  ................
	defb 03fh,040h,0f8h,001h,000h,0fdh,00fh,080h,0f8h,000h,000h,0fbh,007h,000h,0fch,000h	; 1941  ?@..............
	defb 000h,070h,007h,000h,0fch,001h,000h,007h,007h,000h,0feh,000h,000h,08eh,007h,010h	; 1951  .p..............
	defb 0feh,000h,000h,07ah,08fh,000h,0ffh,000h,001h,074h,0ffh,000h,0ffh,000h,0ffh,000h	; 1961  ...z.....t......
	defb 0ffh,000h	; 1971

; ----------------------------------------------------------------------
; DATOS suelto_pieza_1973: 24 por 16 puntos: no la usa ninguna figura
;   0x1973..0x19d5  (98 bytes)
DATA_suelto_pieza_1973:
	defb 010h,003h,0feh,000h,047h,080h,0ffh,000h,0feh,000h,083h,000h,0ffh,000h,0f8h,001h	; 1973  ....G...........
	defb 000h,004h,07fh,000h,0e0h,007h,000h,002h,03fh,080h,0c0h,01dh,000h,000h,03fh,000h	; 1983  ........?.....?.
	defb 080h,037h,000h,000h,03fh,080h,080h,03bh,000h,081h,01fh,0c0h,080h,019h,000h,0e1h	; 1993  .7..?..;........
	defb 00fh,0e0h,080h,030h,000h,02ch,007h,0f0h,080h,020h,000h,00eh,007h,060h,000h,070h	; 19a3  ...0.,... ...`.p
	defb 000h,090h,00fh,000h,000h,071h,000h,01eh,0ffh,000h,080h,030h,001h,014h,0ffh,000h	; 19b3  .....q.....0....
	defb 0c8h,000h,001h,034h,0ffh,000h,0fch,000h,003h,0e8h,0ffh,000h,0ffh,000h,0ffh,000h	; 19c3  ...4............
	defb 0ffh,000h	; 19d3

; ----------------------------------------------------------------------
; DATOS pieza_19D5: 24 por 21 puntos, con su mascara (Poli Diaz)
;   0x19d5..0x1a55  (128 bytes)
DATA_pieza_19D5:
	defb 015h,003h,0feh,000h,0fdh,000h,0ffh,000h,0fch,001h,000h,002h,0ffh,000h,0fch,001h	; 19d5  ................
	defb 000h,0fah,0ffh,000h,0f8h,003h,000h,0ffh,07fh,000h,0f8h,003h,000h,07dh,07fh,000h	; 19e5  .............}..
	defb 0f8h,003h,000h,0bch,07fh,000h,0fch,001h,000h,01bh,03fh,080h,0feh,000h,000h,067h	; 19f5  ..........?....g
	defb 03fh,080h,0feh,000h,000h,0f7h,01fh,0c0h,0ffh,000h,000h,07bh,00fh,0e0h,0feh,000h	; 1a05  ?..........{....
	defb 004h,031h,00fh,0e0h,0fch,000h,00eh,0e0h,00fh,060h,0f8h,003h,01ch,041h,01fh,0c0h	; 1a15  .1.......`...A..
	defb 0f0h,007h,018h,082h,01fh,040h,0f0h,007h,008h,063h,01fh,080h,0e0h,00ah,018h,0c3h	; 1a25  .....@...c......
	defb 00fh,0a0h,0e0h,00fh,038h,083h,007h,070h,0f0h,006h,070h,005h,00fh,0e0h,0f9h,000h	; 1a35  ....8..p..p.....
	defb 0f0h,007h,01fh,0c0h,0ffh,000h,0f8h,003h,03fh,000h,0ffh,000h,0fch,000h,0ffh,000h	; 1a45  ........?.......

; ----------------------------------------------------------------------
; DATOS pieza_1A55: 24 por 23 puntos, con su mascara (Poli Diaz)
;   0x1a55..0x1ae1  (140 bytes)
DATA_pieza_1A55:
	defb 017h,003h,0feh,000h,0fdh,000h,0ffh,000h,0fch,001h,000h,002h,0ffh,000h,0fch,001h	; 1a55  ................
	defb 000h,0fah,0ffh,000h,0f8h,003h,000h,0fah,0ffh,000h,0f8h,003h,000h,0fah,0ffh,000h	; 1a65  ................
	defb 0f8h,001h,000h,07dh,07fh,000h,0f8h,002h,000h,03ch,07fh,000h,0f8h,003h,000h,0c3h	; 1a75  ...}.....<......
	defb 07fh,000h,0f8h,003h,000h,0cfh,07fh,000h,0fch,001h,000h,0cfh,07fh,000h,0fch,001h	; 1a85  ................
	defb 010h,0c7h,03fh,080h,0f8h,003h,030h,087h,03fh,080h,0f8h,003h,038h,081h,03fh,080h	; 1a95  ..?...0.?...8.?.
	defb 0f8h,001h,078h,003h,03fh,080h,0f0h,007h,038h,003h,07fh,000h,0f0h,006h,01ch,0c0h	; 1aa5  ..x.?...8.......
	defb 03fh,080h,0e0h,00eh,008h,0e3h,01fh,080h,0e0h,00bh,018h,0c3h,00fh,060h,0e0h,00fh	; 1ab5  ?............`..
	defb 038h,083h,007h,070h,0f0h,006h,070h,005h,00fh,0e0h,0f9h,000h,0f0h,007h,01fh,0c0h	; 1ac5  8..p..p.........
	defb 0ffh,000h,0f8h,003h,03fh,000h,0ffh,000h,0fch,000h,0ffh,000h	; 1ad5  ....?.......

; ----------------------------------------------------------------------
; DATOS pieza_1AE1: 24 por 23 puntos, con su mascara (Poli Diaz)
;   0x1ae1..0x1b6d  (140 bytes)
DATA_pieza_1AE1:
	defb 017h,003h,0feh,000h,0feh,000h,0ffh,000h,0fch,001h,000h,001h,07fh,000h,0fch,001h	; 1ae1  ................
	defb 000h,0fdh,07fh,000h,0f8h,003h,000h,0fdh,07fh,000h,0f8h,003h,000h,0feh,03fh,080h	; 1af1  ..............?.
	defb 0fch,001h,000h,0beh,03fh,000h,0feh,000h,000h,05dh,03fh,080h,0feh,000h,000h,083h	; 1b01  ....?....]?.....
	defb 03fh,080h,0feh,000h,000h,0e7h,01fh,0c0h,0feh,000h,000h,0f3h,01fh,0c0h,0feh,000h	; 1b11  ?...............
	defb 004h,0f1h,00fh,0a0h,0fch,000h,00eh,0e0h,00fh,060h,0f8h,003h,00eh,060h,01fh,0c0h	; 1b21  .........`...`..
	defb 0f0h,005h,01eh,0c0h,00fh,020h,0e0h,00eh,03eh,080h,007h,0e0h,0e0h,00fh,07eh,000h	; 1b31  ..... ..>.....~.
	defb 003h,0d8h,0c0h,01ah,0feh,000h,001h,0dch,081h,03ch,0fch,001h,003h,078h,081h,004h	; 1b41  .........<...x..
	defb 0fch,001h,007h,0f0h,080h,002h,0feh,000h,00fh,0c0h,0c0h,001h,07fh,000h,03fh,000h	; 1b51  ..............?.
	defb 0e0h,000h,07fh,000h,0ffh,000h,0f0h,000h,0ffh,000h,0ffh,000h	; 1b61  ............

; ----------------------------------------------------------------------
; DATOS pieza_1B6D: 24 por 24 puntos, con su mascara (Poli Diaz)
;   0x1b6d..0x1bff  (146 bytes)
DATA_pieza_1B6D:
	defb 018h,003h,0feh,000h,0ffh,000h,0ffh,000h,0fch,001h,07dh,000h,0ffh,000h,0fch,001h	; 1b6d  ..........}.....
	defb 000h,082h,0ffh,000h,0fch,001h,000h,0fah,0ffh,000h,0fch,001h,000h,0fah,0ffh,000h	; 1b7d  ................
	defb 0fch,001h,000h,0fbh,07fh,000h,0feh,000h,000h,0bdh,07fh,000h,0feh,000h,000h,01ch	; 1b8d  ................
	defb 07fh,000h,0feh,000h,000h,0c3h,07fh,000h,0ffh,000h,000h,06fh,07fh,000h,0ffh,000h	; 1b9d  ...........o....
	defb 000h,06fh,07fh,000h,0ffh,000h,080h,027h,07fh,000h,0ffh,000h,000h,077h,07fh,000h	; 1bad  .o.....'.....w..
	defb 0feh,000h,000h,0aeh,0ffh,000h,0feh,000h,000h,0deh,0ffh,000h,0fch,001h,001h,0cch	; 1bbd  ................
	defb 0ffh,000h,0f8h,003h,001h,0b4h,0ffh,000h,0f8h,000h,003h,0b8h,0ffh,000h,0fch,000h	; 1bcd  ................
	defb 001h,034h,0ffh,000h,0fch,000h,000h,056h,0ffh,000h,0feh,000h,001h,07ch,0ffh,000h	; 1bdd  .4.....V.....|..
	defb 0ffh,000h,003h,078h,0ffh,000h,0ffh,000h,087h,030h,0ffh,000h,0ffh,000h,0cfh,000h	; 1bed  ...x.....0......
	defb 0ffh,000h	; 1bfd

; ----------------------------------------------------------------------
; DATOS pieza_1BFF: 16 por 16 puntos, con su mascara (Poli Diaz)
;   0x1bff..0x1c41  (66 bytes)
DATA_pieza_1BFF:
	defb 010h,002h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,01fh,000h,0fch,000h	; 1bff  ................
	defb 007h,000h,0fch,000h,003h,000h,0f8h,000h,003h,000h,0f8h,000h,003h,008h,0f8h,000h	; 1c0f  ................
	defb 007h,020h,0f8h,000h,003h,038h,0fch,000h,003h,018h,0feh,000h,007h,070h,0ffh,000h	; 1c1f  . ...8.......p..
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1c2f  ................
	defb 0ffh,000h	; 1c3f

; ----------------------------------------------------------------------
; DATOS pieza_1C41: 16 por 16 puntos, con su mascara (Poli Diaz)
;   0x1c41..0x1c83  (66 bytes)
DATA_pieza_1C41:
	defb 010h,002h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0fdh,000h,07bh,000h,0f0h,000h	; 1c41  ............{...
	defb 031h,004h,0e0h,000h,01bh,000h,0c0h,000h,00fh,020h,0e0h,000h,007h,010h,0c0h,000h	; 1c51  1........ ......
	defb 00dh,060h,0e0h,000h,000h,032h,0f0h,000h,005h,070h,0f8h,000h,00fh,0e0h,0f0h,00fh	; 1c61  .`...2...p......
	defb 007h,0f0h,0ffh,000h,0f3h,008h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1c71  ................
	defb 0ffh,000h	; 1c81

; ----------------------------------------------------------------------
; DATOS pieza_1C83: 16 por 16 puntos, con su mascara (Poli Diaz)
;   0x1c83..0x1cc5  (66 bytes)
DATA_pieza_1C83:
	defb 010h,002h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h	; 1c83  ................
	defb 0bfh,000h,0f8h,000h,01fh,000h,0f0h,000h,00fh,000h,0e0h,000h,007h,000h,0e0h,000h	; 1c93  ................
	defb 007h,000h,0f0h,000h,00fh,000h,0f0h,000h,00fh,000h,0f8h,000h,03fh,000h,0feh,000h	; 1ca3  ............?...
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1cb3  ................
	defb 0ffh,000h	; 1cc3

; ----------------------------------------------------------------------
; DATOS pieza_1CC5: 24 por 16 puntos, con su mascara (Poli Diaz)
;   0x1cc5..0x1d27  (98 bytes)
DATA_pieza_1CC5:
	defb 010h,003h,0f3h,000h,0bfh,000h,0ffh,000h,0c0h,00fh,00eh,0c0h,07fh,000h,080h,03fh	; 1cc5  ...............?
	defb 000h,0f1h,03fh,000h,000h,07fh,000h,0fch,03fh,080h,000h,07bh,000h,0feh,03fh,000h	; 1cd5  ..?.....?..{..?.
	defb 000h,07bh,000h,0deh,01fh,000h,080h,02fh,000h,0ffh,01fh,040h,080h,02dh,000h,0f9h	; 1ce5  .{...../...@.-..
	defb 01fh,040h,0c0h,015h,000h,0f7h,01fh,0c0h,0e0h,00ah,000h,0fbh,01fh,0c0h,0f0h,002h	; 1cf5  .@..............
	defb 000h,0f4h,03fh,080h,0fch,001h,000h,06eh,07fh,000h,0feh,000h,000h,0feh,0ffh,000h	; 1d05  ..?....n........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1d15  ................
	defb 0ffh,000h	; 1d25

; ----------------------------------------------------------------------
; DATOS pieza_1D27: 24 por 16 puntos, con su mascara (Poli Diaz)
;   0x1d27..0x1d89  (98 bytes)
DATA_pieza_1D27:
	defb 010h,003h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,08fh,000h,0ffh,000h,0feh,000h	; 1d27  ................
	defb 000h,07fh,01fh,080h,0fch,001h,000h,0f7h,003h,0e0h,0f8h,003h,000h,07fh,001h,0f0h	; 1d37  ................
	defb 0f0h,006h,000h,0efh,001h,0f8h,0f0h,006h,000h,0ffh,001h,0f8h,0e0h,00eh,000h,0dfh	; 1d47  ................
	defb 001h,070h,0f0h,006h,000h,0dfh,001h,068h,0f8h,001h,000h,0feh,003h,078h,0fch,001h	; 1d57  .p.....h.....x..
	defb 000h,0bch,003h,0b8h,0fch,001h,000h,0b9h,047h,010h,0feh,001h,000h,0feh,0efh,000h	; 1d67  ........G.......
	defb 0ffh,000h,001h,0fch,0ffh,000h,0ffh,000h,0c3h,038h,0ffh,000h,0ffh,000h,0ffh,000h	; 1d77  .........8......
	defb 0ffh,000h	; 1d87

; ----------------------------------------------------------------------
; DATOS pieza_1D89: 24 por 16 puntos, con su mascara (Poli Diaz)
;   0x1d89..0x1deb  (98 bytes)
DATA_pieza_1D89:
	defb 010h,003h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1d89  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,007h,038h,0c3h,000h,0feh,000h,000h,0feh,041h,004h	; 1d99  .......8......A.
	defb 0fch,001h,000h,0dfh,001h,080h,0fch,001h,000h,0bfh,001h,0c0h,0fch,001h,000h,0fdh	; 1da9  ................
	defb 003h,0c0h,0f8h,003h,000h,0ffh,003h,0d0h,0f8h,003h,000h,07dh,007h,0b0h,0f8h,003h	; 1db9  ...........}....
	defb 000h,0f8h,00fh,0e0h,0f8h,003h,000h,072h,00fh,0e0h,0fch,001h,000h,07ch,01fh,040h	; 1dc9  .......r.....|.@
	defb 0fch,001h,001h,0fch,0bfh,000h,0feh,000h,003h,0f8h,0ffh,000h,0ffh,000h,0ffh,000h	; 1dd9  ................
	defb 0ffh,000h	; 1de9

; ----------------------------------------------------------------------
; DATOS pieza_1DEB: 24 por 24 puntos, con su mascara (Poli Diaz)
;   0x1deb..0x1e7d  (146 bytes)
DATA_pieza_1DEB:
	defb 018h,003h,0ffh,000h,0ffh,000h,08fh,000h,0ffh,000h,0ffh,000h,007h,020h,0ffh,000h	; 1deb  ............. ..
	defb 0ffh,000h,003h,000h,0ffh,000h,0ffh,000h,003h,000h,0ffh,000h,0ffh,000h,083h,008h	; 1dfb  ................
	defb 0ffh,000h,0ffh,000h,0e1h,00ch,0ffh,000h,0ffh,000h,0c1h,00ch,0ffh,000h,0bch,000h	; 1e0b  ................
	defb 001h,034h,0feh,000h,000h,07fh,001h,0dch,0fch,001h,000h,0deh,001h,0fch,0f8h,003h	; 1e1b  .4..............
	defb 000h,0ffh,003h,0e8h,0f0h,005h,000h,0bfh,007h,0f0h,0f0h,005h,000h,0bfh,007h,0e0h	; 1e2b  ................
	defb 0f0h,005h,000h,0bfh,00fh,0a0h,0e0h,00dh,000h,0bfh,01fh,040h,0e0h,00dh,000h,0beh	; 1e3b  ...........@....
	defb 03fh,080h,0e0h,00eh,000h,0f9h,03fh,080h,0f0h,006h,000h,0bfh,07fh,000h,0f8h,000h	; 1e4b  ?.....?.........
	defb 000h,07eh,0ffh,000h,0ffh,000h,001h,07ch,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1e5b  .~.....|........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1e6b  ................
	defb 0ffh,000h	; 1e7b

; ----------------------------------------------------------------------
; DATOS pieza_1E7D: 24 por 24 puntos, con su mascara (Poli Diaz)
;   0x1e7d..0x1f0f  (146 bytes)
DATA_pieza_1E7D:
	defb 018h,003h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1e7d  ................
	defb 0ffh,000h,03fh,000h,0ffh,000h,0feh,000h,01fh,040h,0ffh,000h,0feh,000h,00fh,020h	; 1e8d  ..?......@..... 
	defb 0ffh,000h,0fch,000h,00fh,000h,0ffh,000h,0f8h,002h,00fh,000h,0ffh,000h,0f8h,003h	; 1e9d  ................
	defb 01fh,000h,0ffh,000h,0fch,002h,03fh,000h,0fch,000h,000h,0e0h,01fh,080h,0f8h,003h	; 1ead  ......?.........
	defb 000h,0fch,01fh,040h,0f0h,007h,000h,0feh,01fh,000h,0e0h,00dh,000h,0deh,01fh,000h	; 1ebd  ...@............
	defb 0e0h,00fh,000h,0efh,01fh,040h,0e0h,00dh,000h,0f9h,01fh,040h,0f0h,005h,000h,0eeh	; 1ecd  .....@.....@....
	defb 01fh,0c0h,0f0h,005h,000h,0e7h,03fh,080h,0f0h,005h,000h,0f7h,03fh,080h,0f8h,003h	; 1edd  ......?.....?...
	defb 000h,0ebh,07fh,000h,0f8h,003h,000h,0dch,0ffh,000h,0fch,001h,001h,0fch,0ffh,000h	; 1eed  ................
	defb 0feh,001h,003h,078h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1efd  ...x............
	defb 0ffh,000h	; 1f0d

; ----------------------------------------------------------------------
; DATOS suelto_pieza_1F0F: 24 por 24 puntos: no la usa ninguna figura
;   0x1f0f..0x1fa1  (146 bytes)
DATA_suelto_pieza_1F0F:
	defb 018h,003h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f0h,000h,0ffh,000h,0ffh,000h	; 1f0f  ................
	defb 0e0h,008h,07fh,000h,0ffh,000h,0c0h,010h,07fh,000h,0ffh,000h,0c0h,000h,03fh,000h	; 1f1f  ..............?.
	defb 0ffh,000h,0e0h,000h,01fh,0c0h,0ffh,000h,0fch,001h,00fh,020h,0ffh,000h,0feh,000h	; 1f2f  ........... ....
	defb 00fh,0e0h,0feh,000h,01ch,001h,007h,0f0h,0f8h,001h,000h,0efh,007h,0f0h,0f0h,007h	; 1f3f  ................
	defb 000h,0feh,007h,0f0h,0e0h,00fh,000h,0dfh,007h,0b0h,0e0h,00fh,000h,0dfh,00fh,0e0h	; 1f4f  ................
	defb 0c0h,01bh,000h,0dfh,00fh,0e0h,0c0h,01bh,000h,0dfh,01fh,0c0h,080h,039h,000h,07fh	; 1f5f  .............9..
	defb 01fh,040h,0c0h,01dh,000h,0ddh,03fh,080h,0e0h,00ch,000h,0dfh,03fh,080h,0f0h,000h	; 1f6f  .@....?.....?...
	defb 000h,0ffh,07fh,000h,0ffh,000h,000h,06fh,07fh,000h,0ffh,000h,000h,06eh,0ffh,000h	; 1f7f  .......o.....n..
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1f8f  ................
	defb 0ffh,000h	; 1f9f

; ----------------------------------------------------------------------
; DATOS suelto_pieza_1FA1: 24 por 24 puntos: no la usa ninguna figura
;   0x1fa1..0x2033  (146 bytes)
DATA_suelto_pieza_1FA1:
	defb 018h,003h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1fa1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 1fb1  ................
	defb 0ffh,000h,0feh,000h,061h,000h,0ffh,000h,0f8h,001h,000h,082h,0fdh,000h,0f8h,007h	; 1fc1  ....a...........
	defb 000h,0c0h,0f8h,003h,040h,082h,000h,020h,0f0h,007h,000h,0fch,000h,080h,0e0h,00eh	; 1fd1  ....@.. ........
	defb 000h,0feh,013h,040h,0e0h,00fh,000h,0ffh,01fh,000h,0e0h,00dh,000h,0efh,01fh,000h	; 1fe1  ...@............
	defb 0e0h,00fh,000h,0f5h,01fh,040h,0e0h,00dh,000h,0ffh,01fh,040h,0f0h,005h,000h,0f6h	; 1ff1  .....@.....@....
	defb 01fh,0c0h,0f0h,005h,000h,0f7h,03fh,080h,0f0h,005h,000h,0e3h,03fh,080h,0f8h,003h	; 2001  ......?.....?...
	defb 000h,0d1h,07fh,000h,0f8h,003h,000h,0b8h,0ffh,000h,0fch,003h,007h,0f0h,0ffh,000h	; 2011  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2021  ................
	defb 0ffh,000h	; 2031

; ----------------------------------------------------------------------
; DATOS pieza_2033: 24 por 24 puntos, con su mascara (Poli Diaz)
;   0x2033..0x20c5  (146 bytes)
DATA_pieza_2033:
	defb 018h,003h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2033  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2043  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2053  ................
	defb 0ffh,000h,0feh,000h,07fh,000h,0e3h,000h,0f0h,001h,000h,0f8h,041h,004h,0e0h,00fh	; 2063  ............A...
	defb 000h,0bfh,001h,080h,0c0h,01fh,000h,0fdh,001h,0c0h,0c0h,01fh,000h,07fh,001h,0d8h	; 2073  ................
	defb 080h,037h,000h,07fh,003h,0b8h,080h,037h,000h,07fh,007h,070h,000h,077h,000h,07eh	; 2083  .7.....7...p.w.~
	defb 00fh,000h,000h,07bh,000h,05dh,07fh,000h,080h,03bh,000h,072h,0ffh,000h,0c4h,001h	; 2093  ...{.]...;.r....
	defb 000h,0feh,0ffh,000h,0fch,001h,001h,0bch,0ffh,000h,0feh,000h,001h,0bch,0ffh,000h	; 20a3  ................
	defb 0feh,000h,003h,0f8h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 20b3  ................
	defb 0ffh,000h	; 20c3

; ----------------------------------------------------------------------
; DATOS pieza_20C5: 24 por 24 puntos, con su mascara (Poli Diaz)
;   0x20c5..0x2157  (146 bytes)
DATA_pieza_20C5:
	defb 018h,003h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 20c5  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 20d5  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h	; 20e5  ................
	defb 07fh,000h,0ffh,000h,0e0h,000h,03fh,080h,0feh,000h,000h,0f8h,03fh,000h,0fch,001h	; 20f5  ......?.....?...
	defb 000h,0feh,03fh,000h,0f8h,003h,000h,0ffh,04fh,000h,0f0h,007h,000h,0efh,007h,020h	; 2105  ..?.....O...... 
	defb 0f0h,005h,000h,0feh,007h,010h,0f0h,005h,000h,0edh,007h,000h,0f0h,005h,000h,0efh	; 2115  ................
	defb 007h,040h,0f0h,005h,000h,0f6h,00fh,0c0h,0f0h,005h,000h,0f7h,01fh,080h,0f8h,002h	; 2125  .@..............
	defb 000h,0ebh,03fh,000h,0f8h,002h,000h,09ch,07fh,000h,0fch,001h,001h,0fch,0ffh,000h	; 2135  ..?.............
	defb 0feh,000h,003h,0f8h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2145  ................
	defb 0ffh,000h	; 2155

; ----------------------------------------------------------------------
; DATOS pieza_2157: 24 por 24 puntos, con su mascara (Poli Diaz)
;   0x2157..0x21e9  (146 bytes)
DATA_pieza_2157:
	defb 018h,003h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0e3h,000h,0ffh,000h	; 2157  ................
	defb 0ffh,000h,0c1h,008h,0ffh,000h,0ffh,000h,0c1h,004h,0ffh,000h,0ffh,000h,0c1h,000h	; 2167  ................
	defb 0ffh,000h,0ffh,000h,0e1h,004h,0ffh,000h,0ffh,000h,0c1h,01ch,0ffh,000h,0ffh,000h	; 2177  ................
	defb 081h,03ch,0feh,000h,03eh,001h,003h,018h,0f8h,001h,000h,0ffh,003h,0e8h,0f0h,007h	; 2187  .<..>...........
	defb 000h,0b7h,007h,0f0h,0e0h,00fh,000h,0eeh,007h,0f0h,0e0h,00fh,000h,0ffh,007h,070h	; 2197  ...............p
	defb 0e0h,00bh,000h,0dfh,00fh,0e0h,0c0h,01bh,000h,0ffh,00fh,0e0h,0c0h,01dh,000h,0bfh	; 21a7  ................
	defb 01fh,0c0h,0c0h,01dh,000h,0bfh,03fh,080h,0e0h,00ch,000h,0b9h,03fh,080h,0f2h,000h	; 21b7  ......?.....?...
	defb 000h,0ffh,07fh,000h,0feh,000h,000h,0dfh,07fh,000h,0ffh,000h,000h,07eh,0ffh,000h	; 21c7  .............~..
	defb 0ffh,000h,09fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 21d7  ................
	defb 0ffh,000h	; 21e7

; ----------------------------------------------------------------------
; DATOS pieza_21E9: 24 por 24 puntos, con su mascara (Poli Diaz)
;   0x21e9..0x227b  (146 bytes)
DATA_pieza_21E9:
	defb 018h,003h,0ffh,000h,0f8h,000h,07fh,000h,0ffh,000h,0f0h,006h,03fh,000h,0ffh,000h	; 21e9  ............?...
	defb 0f0h,001h,03fh,000h,0ffh,000h,0f0h,000h,03fh,000h,0ffh,000h,0f8h,000h,07fh,000h	; 21f9  ..?.....?.......
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,03fh,000h	; 2209  ..............?.
	defb 0ffh,000h,0fch,001h,003h,0f0h,03fh,000h,0f8h,003h,000h,0fch,01fh,040h,0f0h,006h	; 2219  ......?......@..
	defb 000h,0feh,00fh,020h,0f0h,007h,000h,0deh,00fh,000h,0e0h,00dh,000h,0eeh,00fh,000h	; 2229  ... ............
	defb 0e0h,00fh,000h,0f9h,01fh,000h,0e0h,00dh,000h,0efh,01fh,040h,0f0h,005h,000h,0eeh	; 2239  ...........@....
	defb 01fh,0c0h,0f0h,005h,000h,0e7h,03fh,080h,0f0h,005h,000h,0c7h,03fh,080h,0f8h,003h	; 2249  ......?.....?...
	defb 000h,09bh,07fh,000h,0fch,001h,000h,0f8h,0ffh,000h,0fch,001h,001h,0f4h,0ffh,000h	; 2259  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2269  ................
	defb 0ffh,000h	; 2279

; ----------------------------------------------------------------------
; DATOS pieza_227B: 24 por 24 puntos, con su mascara (Poli Diaz)
;   0x227b..0x230d  (146 bytes)
DATA_pieza_227B:
	defb 018h,003h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 227b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 228b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,09fh,000h,0ffh,000h,0ffh,000h	; 229b  ................
	defb 00fh,020h,0ffh,000h,03fh,000h,007h,010h,0fch,000h,001h,0c0h,007h,000h,0f8h,003h	; 22ab  . ..?...........
	defb 000h,07eh,007h,000h,0f0h,007h,000h,0ffh,007h,0b0h,0f0h,007h,000h,0ffh,007h,0d0h	; 22bb  .~..............
	defb 0f0h,006h,000h,0fbh,003h,0d8h,0f8h,002h,000h,0feh,003h,0b8h,0f8h,002h,000h,0ffh	; 22cb  ................
	defb 003h,0f8h,0f8h,002h,000h,0feh,007h,030h,0f8h,002h,000h,0fch,00fh,000h,0fch,001h	; 22db  .......0........
	defb 000h,0f9h,07fh,000h,0fch,001h,000h,066h,0ffh,000h,0feh,000h,000h,0beh,0ffh,000h	; 22eb  .......f........
	defb 0feh,000h,001h,0bch,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 22fb  ................
	defb 0ffh,000h	; 230b

; ----------------------------------------------------------------------
; DATOS pieza_230D: 24 por 16 puntos, con su mascara (Poli Diaz)
;   0x230d..0x236f  (98 bytes)
DATA_pieza_230D:
	defb 010h,003h,0fch,000h,03fh,000h,0ffh,000h,0f8h,003h,001h,0c0h,0ffh,000h,0f0h,007h	; 230d  ....?...........
	defb 000h,0beh,07fh,000h,0f0h,005h,000h,07fh,03fh,080h,0e0h,00fh,000h,0ffh,00fh,0c0h	; 231d  ........?.......
	defb 0e0h,00eh,000h,0fbh,007h,0d0h,0e0h,00ah,000h,0fdh,007h,080h,0e0h,00ah,000h,0dfh	; 232d  ................
	defb 007h,0c0h,0f0h,002h,000h,0fdh,00fh,0e0h,0f8h,002h,000h,0fch,00fh,0e0h,0f8h,002h	; 233d  ................
	defb 000h,0f8h,00fh,0e0h,0fch,001h,000h,0f2h,01fh,040h,0fch,001h,001h,07ch,0bfh,000h	; 234d  .........@...|..
	defb 0feh,000h,001h,0fch,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 235d  ................
	defb 0ffh,000h	; 236d

; ----------------------------------------------------------------------
; DATOS pieza_236F: 24 por 26 puntos, con su mascara (Poli Diaz)
;   0x236f..0x240d  (158 bytes)
DATA_pieza_236F:
	defb 01ah,003h,0ffh,000h,01fh,000h,0ffh,000h,0fch,000h,00fh,0f0h,07fh,000h,0f8h,003h	; 236f  ................
	defb 000h,0bfh,03fh,080h,0f0h,007h,000h,0ffh,01fh,0c0h,0e0h,00dh,000h,07fh,00fh,0e0h	; 237f  ..?.............
	defb 0e0h,00bh,000h,0fbh,00fh,0e0h,0c0h,01bh,000h,0ffh,00fh,060h,0c0h,01bh,000h,07dh	; 238f  ...........`...}
	defb 01fh,0c0h,0c0h,01bh,000h,07dh,00fh,0e0h,0e0h,00bh,000h,0fch,00fh,0e0h,0f0h,005h	; 239f  .....}..........
	defb 000h,07ch,00fh,0c0h,0f8h,001h,000h,07ah,003h,0b0h,0fch,001h,001h,074h,001h,070h	; 23af  .|.....z.....t.p
	defb 0fch,000h,001h,0b8h,081h,000h,0f8h,002h,001h,004h,0c1h,004h,0f8h,003h,001h,0f4h	; 23bf  ................
	defb 0e3h,000h,0f8h,003h,000h,0fah,0ffh,000h,0f8h,003h,000h,07ch,0ffh,000h,0f8h,001h	; 23cf  ...........|....
	defb 000h,0b1h,07fh,000h,0f0h,000h,000h,00fh,07fh,000h,0e0h,004h,000h,047h,07fh,000h	; 23df  .............G..
	defb 0c0h,008h,000h,07bh,03fh,080h,080h,010h,000h,0fbh,03fh,080h,080h,011h,000h,097h	; 23ef  ...{?.....?.....
	defb 07fh,000h,0e0h,007h,060h,000h,0ffh,000h,0f0h,000h,0ffh,000h,0ffh,000h	; 23ff  ....`.........

; ----------------------------------------------------------------------
; DATOS pieza_240D: 16 por 16 puntos, con su mascara (Hernando y el segundo
;   jugador)
;   0x240d..0x244f  (66 bytes)
DATA_pieza_240D:
	defb 010h,002h,0ffh,000h,00fh,000h,0feh,000h,007h,0f0h,0fch,001h,003h,0f8h,0fch,000h	; 240d  ................
	defb 003h,0f8h,0fch,001h,003h,010h,0fch,001h,003h,0c8h,0feh,000h,003h,0b8h,0feh,000h	; 241d  ................
	defb 003h,0c0h,0ffh,000h,007h,070h,0ffh,000h,08fh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 242d  .....p..........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 243d  ................
	defb 0ffh,000h	; 244d

; ----------------------------------------------------------------------
; DATOS pieza_244F: 16 por 16 puntos, con su mascara (Hernando y el segundo
;   jugador)
;   0x244f..0x2491  (66 bytes)
DATA_pieza_244F:
	defb 010h,002h,0ffh,000h,00fh,000h,0feh,000h,007h,0f0h,0fch,001h,003h,0f8h,0fch,001h	; 244f  ................
	defb 001h,0e4h,0fch,001h,001h,0dch,0fch,001h,000h,0aeh,0feh,000h,000h,0b2h,0feh,000h	; 245f  ................
	defb 000h,076h,0ffh,000h,081h,01ch,0ffh,000h,0e3h,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 246f  .v..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 247f  ................
	defb 0ffh,000h	; 248f

; ----------------------------------------------------------------------
; DATOS pieza_2491: 16 por 16 puntos, con su mascara (Hernando y el segundo
;   jugador)
;   0x2491..0x24d3  (66 bytes)
DATA_pieza_2491:
	defb 010h,002h,0fch,000h,01fh,000h,0f8h,003h,00fh,0e0h,0f0h,005h,007h,0f0h,0e0h,00fh	; 2491  ................
	defb 007h,0f0h,0f0h,007h,007h,070h,0e0h,00dh,00fh,0a0h,0c0h,017h,00fh,0e0h,0f0h,004h	; 24a1  .....p..........
	defb 01fh,080h,0f8h,003h,07fh,000h,0fch,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 24b1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 24c1  ................
	defb 0ffh,000h	; 24d1

; ----------------------------------------------------------------------
; DATOS pieza_24D3: 16 por 16 puntos, con su mascara (De Lorenzi y Cassi)
;   0x24d3..0x2515  (66 bytes)
DATA_pieza_24D3:
	defb 010h,002h,0feh,000h,00fh,000h,0fch,001h,007h,090h,0fch,000h,003h,0f8h,0f8h,000h	; 24d3  ................
	defb 003h,020h,0f8h,002h,003h,0b8h,0fch,001h,003h,0c8h,0feh,000h,003h,0b0h,0feh,000h	; 24e3  . ..............
	defb 003h,0c8h,0ffh,000h,007h,070h,0ffh,000h,08fh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 24f3  .....p..........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2503  ................
	defb 0ffh,000h	; 2513

; ----------------------------------------------------------------------
; DATOS pieza_2515: 16 por 16 puntos, con su mascara (De Lorenzi y Cassi)
;   0x2515..0x2557  (66 bytes)
DATA_pieza_2515:
	defb 010h,002h,0ffh,000h,00fh,000h,0feh,000h,007h,060h,0fch,000h,003h,030h,0fch,000h	; 2515  .........`...0..
	defb 001h,064h,0fch,001h,001h,0ech,0fch,000h,000h,096h,0feh,000h,000h,02ah,0feh,000h	; 2525  .d...........*..
	defb 000h,076h,0ffh,000h,081h,01ch,0ffh,000h,0e3h,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2535  .v..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2545  ................
	defb 0ffh,000h	; 2555

; ----------------------------------------------------------------------
; DATOS pieza_2557: 16 por 16 puntos, con su mascara (De Lorenzi y Cassi)
;   0x2557..0x2599  (66 bytes)
DATA_pieza_2557:
	defb 010h,002h,0f8h,000h,01fh,000h,0f0h,000h,00fh,0c0h,0f0h,004h,007h,060h,0e0h,00ch	; 2557  .............`..
	defb 007h,0e0h,0f0h,007h,007h,070h,0e0h,00dh,00fh,020h,0c0h,017h,00fh,0a0h,0f0h,004h	; 2567  .....p... ......
	defb 01fh,080h,0f8h,003h,07fh,000h,0fch,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2577  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2587  ................
	defb 0ffh,000h	; 2597

; ----------------------------------------------------------------------
; DATOS pieza_2599: 16 por 16 puntos, con su mascara (Jacobsen y Whitaker)
;   0x2599..0x25db  (66 bytes)
DATA_pieza_2599:
	defb 010h,002h,0feh,000h,007h,000h,0fch,000h,003h,010h,0fch,000h,001h,038h,0f8h,000h	; 2599  .............8..
	defb 001h,010h,0f8h,000h,001h,0f8h,0fch,001h,003h,0c8h,0feh,000h,003h,0f8h,0feh,000h	; 25a9  ................
	defb 003h,0c8h,0ffh,000h,007h,070h,0ffh,000h,08fh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 25b9  .....p..........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 25c9  ................
	defb 0ffh,000h	; 25d9

; ----------------------------------------------------------------------
; DATOS pieza_25DB: 16 por 16 puntos, con su mascara (Jacobsen y Whitaker)
;   0x25db..0x261d  (66 bytes)
DATA_pieza_25DB:
	defb 010h,002h,0ffh,000h,00bh,000h,0feh,000h,001h,000h,0fch,000h,001h,030h,0fch,000h	; 25db  .............0..
	defb 000h,064h,0fch,000h,001h,06ch,0fch,000h,000h,016h,0feh,000h,000h,02ah,0feh,000h	; 25eb  .d...l.......*..
	defb 000h,036h,0ffh,000h,081h,00ch,0ffh,000h,0e3h,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 25fb  .6..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 260b  ................
	defb 0ffh,000h	; 261b

; ----------------------------------------------------------------------
; DATOS pieza_261D: 16 por 16 puntos, con su mascara (Jacobsen y Whitaker)
;   0x261d..0x265f  (66 bytes)
DATA_pieza_261D:
	defb 010h,002h,0f8h,000h,01fh,000h,0f0h,000h,00fh,000h,0c0h,000h,007h,000h,0e0h,000h	; 261d  ................
	defb 003h,000h,0f0h,000h,007h,0a0h,0e0h,009h,00fh,0c0h,0c0h,017h,00fh,0a0h,0f0h,006h	; 262d  ................
	defb 01fh,080h,0f8h,003h,07fh,000h,0fch,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 263d  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 264d  ................
	defb 0ffh,000h	; 265d

; ----------------------------------------------------------------------
; DATOS pieza_265F: 16 por 16 puntos, con su mascara (Hernando y el segundo
;   jugador)
;   0x265f..0x26a1  (66 bytes)
DATA_pieza_265F:
	defb 010h,002h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h	; 265f  ................
	defb 00fh,000h,0fch,001h,007h,0f0h,0f8h,003h,003h,0f8h,0f8h,003h,003h,0d8h,0f8h,003h	; 266f  ................
	defb 007h,0b0h,0f8h,003h,003h,0b8h,0fch,001h,003h,0d8h,0feh,000h,007h,070h,0ffh,000h	; 267f  .............p..
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 268f  ................
	defb 0ffh,000h	; 269f

; ----------------------------------------------------------------------
; DATOS pieza_26A1: 16 por 16 puntos, con su mascara (Hernando y el segundo
;   jugador)
;   0x26a1..0x26e3  (66 bytes)
DATA_pieza_26A1:
	defb 010h,002h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f8h,000h,07bh,000h,0f0h,007h	; 26a1  ............{...
	defb 031h,084h,0e0h,00fh,01bh,0c0h,0c0h,01fh,00fh,0c0h,0c0h,01fh,007h,050h,0c0h,01eh	; 26b1  1............P..
	defb 00dh,0e0h,0e0h,00fh,000h,072h,0f0h,007h,005h,0f0h,0f8h,000h,00fh,0e0h,0f0h,00fh	; 26c1  .....r..........
	defb 007h,0f0h,0ffh,000h,0f3h,008h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 26d1  ................
	defb 0ffh,000h	; 26e1

; ----------------------------------------------------------------------
; DATOS pieza_26E3: 16 por 16 puntos, con su mascara (Hernando y el segundo
;   jugador)
;   0x26e3..0x2725  (66 bytes)
DATA_pieza_26E3:
	defb 010h,002h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 26e3  ................
	defb 0ffh,000h,0feh,000h,01fh,000h,0fch,001h,007h,0e0h,0f8h,003h,003h,0f0h,0f8h,003h	; 26f3  ................
	defb 003h,038h,0f8h,002h,003h,0d8h,0e0h,000h,003h,0b8h,0f0h,000h,007h,070h,0feh,000h	; 2703  .8...........p..
	defb 087h,010h,0ffh,000h,0efh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2713  ................
	defb 0ffh,000h	; 2723

; ----------------------------------------------------------------------
; DATOS pieza_2725: 16 por 16 puntos, con su mascara (De Lorenzi y Cassi)
;   0x2725..0x2767  (66 bytes)
DATA_pieza_2725:
	defb 010h,002h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h	; 2725  ................
	defb 00fh,000h,0fch,001h,007h,030h,0f8h,002h,003h,018h,0f8h,000h,003h,008h,0f8h,000h	; 2735  .....0..........
	defb 007h,030h,0f8h,000h,003h,038h,0fch,001h,003h,0d8h,0feh,000h,007h,070h,0ffh,000h	; 2745  .0...8.......p..
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2755  ................
	defb 0ffh,000h	; 2765

; ----------------------------------------------------------------------
; DATOS pieza_2767: 16 por 16 puntos, con su mascara (De Lorenzi y Cassi)
;   0x2767..0x27a9  (66 bytes)
DATA_pieza_2767:
	defb 010h,002h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f8h,000h,07bh,000h,0f0h,001h	; 2767  ............{...
	defb 031h,084h,0e0h,003h,01bh,0c0h,0c0h,010h,00fh,040h,0c0h,018h,007h,050h,0c0h,010h	; 2777  1........@...P..
	defb 00dh,0a0h,0e0h,000h,000h,072h,0f0h,000h,005h,0f0h,0f8h,000h,00fh,0e0h,0f0h,00fh	; 2787  .....r..........
	defb 007h,0f0h,0ffh,000h,0f3h,008h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2797  ................
	defb 0ffh,000h	; 27a7

; ----------------------------------------------------------------------
; DATOS pieza_27A9: 16 por 16 puntos, con su mascara (De Lorenzi y Cassi)
;   0x27a9..0x27eb  (66 bytes)
DATA_pieza_27A9:
	defb 010h,002h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 27a9  ................
	defb 0ffh,000h,0feh,000h,01fh,000h,0fch,001h,007h,080h,0f8h,000h,003h,030h,0f8h,000h	; 27b9  .............0..
	defb 003h,018h,0f8h,000h,003h,0d8h,0e0h,000h,003h,0b8h,0f0h,000h,007h,070h,0feh,000h	; 27c9  .............p..
	defb 087h,010h,0ffh,000h,0efh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 27d9  ................
	defb 0ffh,000h	; 27e9

; ----------------------------------------------------------------------
; DATOS pieza_27EB: 16 por 16 puntos, con su mascara (Jacobsen y Whitaker)
;   0x27eb..0x282d  (66 bytes)
DATA_pieza_27EB:
	defb 010h,002h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,01fh,000h,0feh,000h	; 27eb  ................
	defb 007h,000h,0fch,000h,003h,000h,0f8h,000h,003h,000h,0f8h,000h,003h,008h,0f8h,000h	; 27fb  ................
	defb 007h,010h,0f8h,000h,003h,018h,0fch,000h,003h,038h,0feh,000h,007h,070h,0ffh,000h	; 280b  .........8...p..
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 281b  ................
	defb 0ffh,000h	; 282b

; ----------------------------------------------------------------------
; DATOS pieza_282D: 16 por 16 puntos, con su mascara (Jacobsen y Whitaker)
;   0x282d..0x286f  (66 bytes)
DATA_pieza_282D:
	defb 010h,002h,0ffh,000h,0ffh,000h,0efh,000h,07fh,000h,0f8h,000h,01bh,000h,0e0h,000h	; 282d  ................
	defb 031h,004h,0e0h,000h,01bh,000h,0c0h,000h,00fh,040h,0c0h,000h,007h,010h,0c0h,000h	; 283d  1........@......
	defb 00dh,020h,0e0h,000h,000h,032h,0f0h,000h,005h,010h,0f8h,000h,00fh,0e0h,0f0h,00fh	; 284d  . ...2..........
	defb 007h,0f0h,0ffh,000h,0f3h,008h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 285d  ................
	defb 0ffh,000h	; 286d

; ----------------------------------------------------------------------
; DATOS pieza_286F: 16 por 16 puntos, con su mascara (Jacobsen y Whitaker)
;   0x286f..0x28b1  (66 bytes)
DATA_pieza_286F:
	defb 010h,002h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 286f  ................
	defb 0dfh,000h,0fah,000h,01fh,000h,0fch,000h,007h,000h,0f8h,000h,003h,000h,0f0h,000h	; 287f  ................
	defb 003h,000h,0f8h,000h,001h,000h,0e0h,000h,003h,018h,0f0h,000h,007h,030h,0feh,000h	; 288f  .............0..
	defb 087h,010h,0ffh,000h,0efh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 289f  ................
	defb 0ffh,000h	; 28af

; ----------------------------------------------------------------------
; DATOS pieza_28B1: 24 por 16 puntos, con su mascara (Jacobsen y Whitaker)
;   0x28b1..0x2913  (98 bytes)
DATA_pieza_28B1:
	defb 010h,003h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07eh,000h,01fh,000h,08eh,000h	; 28b1  ..........~.....
	defb 000h,081h,007h,0e0h,000h,011h,000h,0c7h,003h,0f0h,000h,030h,000h,08eh,000h,01ch	; 28c1  ...........0....
	defb 080h,02ch,000h,00ch,000h,00fh,0c0h,00eh,000h,018h,000h,005h,0e0h,00ch,000h,010h	; 28d1  .,..............
	defb 000h,001h,0f0h,004h,000h,010h,000h,001h,0f8h,001h,000h,010h,000h,006h,0feh,000h	; 28e1  ................
	defb 000h,058h,000h,00fh,0ffh,000h,080h,00ch,001h,01ch,0ffh,000h,0e0h,003h,003h,0f0h	; 28f1  .X..............
	defb 0ffh,000h,0fch,000h,00fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2901  ................
	defb 0ffh,000h	; 2911

; ----------------------------------------------------------------------
; DATOS pieza_2913: 16 por 16 puntos, con su mascara (Poli Diaz con el
;   sparring)
;   0x2913..0x2955  (66 bytes)
DATA_pieza_2913:
	defb 010h,002h,0ffh,000h,007h,000h,0feh,000h,003h,0c8h,0fch,001h,001h,0e4h,0f8h,002h	; 2913  ................
	defb 000h,080h,0f8h,003h,000h,012h,0f8h,001h,000h,04ah,0fch,000h,001h,0f8h,0feh,000h	; 2923  .........J......
	defb 003h,0c8h,0ffh,000h,007h,070h,0ffh,000h,08fh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2933  .....p..........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2943  ................
	defb 0ffh,000h	; 2953

; ----------------------------------------------------------------------
; DATOS pieza_2955: 16 por 16 puntos, con su mascara (Poli Diaz con el
;   sparring)
;   0x2955..0x2997  (66 bytes)
DATA_pieza_2955:
	defb 010h,002h,0f8h,000h,01fh,000h,0f0h,007h,00fh,0c0h,0e0h,00fh,007h,0c0h,0e0h,00bh	; 2955  ................
	defb 007h,010h,0e0h,00ch,007h,010h,0e0h,001h,00fh,080h,0c0h,017h,00fh,0e0h,0f0h,004h	; 2965  ................
	defb 01fh,080h,0f8h,003h,07fh,000h,0fch,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2975  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2985  ................
	defb 0ffh,000h	; 2995

; ----------------------------------------------------------------------
; DATOS pieza_2997: 16 por 16 puntos, con su mascara (Poli Diaz con el
;   sparring)
;   0x2997..0x29d9  (66 bytes)
DATA_pieza_2997:
	defb 010h,002h,0ffh,000h,08fh,000h,0ffh,000h,003h,030h,0feh,000h,001h,064h,0fch,001h	; 2997  .........0...d..
	defb 000h,002h,0f8h,003h,000h,01ah,0f8h,002h,000h,02ch,0fch,000h,000h,0b2h,0feh,000h	; 29a7  .........,......
	defb 000h,0b6h,0ffh,000h,001h,01ch,0ffh,000h,0e3h,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 29b7  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 29c7  ................
	defb 0ffh,000h	; 29d7

; ----------------------------------------------------------------------
; DATOS pieza_29D9: 16 por 16 puntos, con su mascara (el sparring)
;   0x29d9..0x2a1b  (66 bytes)
DATA_pieza_29D9:
	defb 010h,002h,0ffh,000h,007h,000h,0feh,000h,003h,030h,0fch,000h,001h,018h,0f8h,001h	; 29d9  .........0......
	defb 000h,002h,0f8h,000h,000h,010h,0f8h,000h,000h,048h,0fch,000h,001h,0f8h,0feh,000h	; 29e9  .........H......
	defb 003h,0c8h,0ffh,000h,007h,070h,0ffh,000h,08fh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 29f9  .....p..........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2a09  ................
	defb 0ffh,000h	; 2a19

; ----------------------------------------------------------------------
; DATOS pieza_2A1B: 16 por 16 puntos, con su mascara (el sparring)
;   0x2a1b..0x2a5d  (66 bytes)
DATA_pieza_2A1B:
	defb 010h,002h,0f8h,000h,01fh,000h,0f0h,000h,00fh,020h,0e0h,008h,007h,010h,0e0h,004h	; 2a1b  ......... ......
	defb 007h,010h,0e0h,000h,007h,000h,0e0h,001h,00fh,080h,0c0h,017h,00fh,0e0h,0f0h,004h	; 2a2b  ................
	defb 01fh,080h,0f8h,003h,07fh,000h,0fch,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2a3b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2a4b  ................
	defb 0ffh,000h	; 2a5b

; ----------------------------------------------------------------------
; DATOS pieza_2A5D: 16 por 16 puntos, con su mascara (el sparring)
;   0x2a5d..0x2a9f  (66 bytes)
DATA_pieza_2A5D:
	defb 010h,002h,0ffh,000h,08fh,000h,0ffh,000h,003h,000h,0feh,000h,001h,088h,0fch,000h	; 2a5d  ................
	defb 000h,040h,0f8h,000h,000h,018h,0f8h,000h,000h,0ach,0fch,001h,000h,032h,0feh,000h	; 2a6d  .@...........2..
	defb 000h,036h,0ffh,000h,001h,01ch,0ffh,000h,0e3h,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2a7d  .6..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2a8d  ................
	defb 0ffh,000h	; 2a9d

; ----------------------------------------------------------------------
; DATOS pieza_2A9F: 16 por 16 puntos, con su mascara (Poli Diaz con el
;   sparring)
;   0x2a9f..0x2ae1  (66 bytes)
DATA_pieza_2A9F:
	defb 010h,002h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h	; 2a9f  ................
	defb 00fh,000h,0fch,001h,007h,030h,0f8h,002h,003h,0f8h,0f8h,002h,003h,0c0h,0f8h,002h	; 2aaf  .....0..........
	defb 007h,020h,0f8h,000h,003h,0d8h,0fch,000h,003h,038h,0feh,000h,007h,070h,0ffh,000h	; 2abf  . .......8...p..
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2acf  ................
	defb 0ffh,000h	; 2adf

; ----------------------------------------------------------------------
; DATOS pieza_2AE1: 16 por 16 puntos, con su mascara (Poli Diaz con el
;   sparring)
;   0x2ae1..0x2b23  (66 bytes)
DATA_pieza_2AE1:
	defb 010h,002h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f8h,000h,07bh,000h,0f0h,003h	; 2ae1  ............{...
	defb 031h,084h,0e0h,007h,01bh,0c0h,0c0h,017h,00fh,000h,0c0h,016h,007h,010h,0c0h,014h	; 2af1  1...............
	defb 00dh,0a0h,0e0h,009h,000h,0b2h,0f0h,005h,005h,070h,0f8h,000h,00fh,0e0h,0f0h,00fh	; 2b01  .........p......
	defb 007h,0f0h,0ffh,000h,0f3h,008h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2b11  ................
	defb 0ffh,000h	; 2b21

; ----------------------------------------------------------------------
; DATOS pieza_2B23: 16 por 16 puntos, con su mascara (Poli Diaz con el
;   sparring)
;   0x2b23..0x2b65  (66 bytes)
DATA_pieza_2B23:
	defb 010h,002h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2b23  ................
	defb 0ffh,000h,0feh,000h,01fh,000h,0fch,001h,007h,000h,0f8h,002h,003h,070h,0f8h,002h	; 2b33  .............p..
	defb 003h,038h,0f8h,002h,003h,098h,0e0h,000h,003h,0c8h,0f0h,000h,007h,010h,0feh,000h	; 2b43  .8..............
	defb 087h,010h,0ffh,000h,0efh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2b53  ................
	defb 0ffh,000h	; 2b63

; ----------------------------------------------------------------------
; DATOS suelto_pieza_2B65: 24 por 16 puntos: no la usa ninguna figura
;   0x2b65..0x2bc7  (98 bytes)
DATA_suelto_pieza_2B65:
	defb 010h,003h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,00fh,000h,08eh,000h	; 2b65  ................
	defb 000h,001h,007h,0a0h,000h,011h,000h,027h,003h,0f0h,000h,030h,000h,04ch,000h,00ch	; 2b75  .......'...0.L..
	defb 080h,02ch,000h,04bh,000h,0f7h,0c0h,00eh,000h,097h,000h,0f9h,0e0h,00dh,000h,090h	; 2b85  .,.K............
	defb 000h,001h,0f0h,005h,000h,090h,000h,001h,0f8h,000h,000h,0c7h,000h,0fah,0feh,000h	; 2b95  ................
	defb 000h,06bh,000h,0b7h,0ffh,000h,080h,014h,001h,00ch,0ffh,000h,0e0h,003h,003h,0f0h	; 2ba5  .k..............
	defb 0ffh,000h,0fch,000h,00fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2bb5  ................
	defb 0ffh,000h	; 2bc5

; ----------------------------------------------------------------------
; DATOS pieza_2BC7: 16 por 16 puntos, con su mascara (el sparring)
;   0x2bc7..0x2c09  (66 bytes)
DATA_pieza_2BC7:
	defb 010h,002h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h	; 2bc7  ................
	defb 00fh,000h,0fch,000h,007h,080h,0f8h,001h,003h,000h,0f8h,002h,003h,000h,0f8h,002h	; 2bd7  ................
	defb 007h,0e0h,0f8h,002h,003h,018h,0fch,000h,003h,038h,0feh,000h,007h,070h,0ffh,000h	; 2be7  .........8...p..
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2bf7  ................
	defb 0ffh,000h	; 2c07

; ----------------------------------------------------------------------
; DATOS pieza_2C09: 16 por 16 puntos, con su mascara (el sparring)
;   0x2c09..0x2c4b  (66 bytes)
DATA_pieza_2C09:
	defb 010h,002h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f8h,000h,07bh,000h,0f0h,000h	; 2c09  ............{...
	defb 031h,004h,0e0h,000h,01bh,000h,0c0h,008h,00fh,000h,0c0h,008h,007h,050h,0c0h,008h	; 2c19  1............P..
	defb 00dh,0a0h,0e0h,004h,000h,032h,0f0h,002h,005h,070h,0f8h,000h,00fh,0e0h,0f0h,00fh	; 2c29  .....2...p......
	defb 007h,0f0h,0ffh,000h,0f3h,008h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2c39  ................
	defb 0ffh,000h	; 2c49

; ----------------------------------------------------------------------
; DATOS pieza_2C4B: 16 por 16 puntos, con su mascara (el sparring)
;   0x2c4b..0x2c8d  (66 bytes)
DATA_pieza_2C4B:
	defb 010h,002h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2c4b  ................
	defb 0ffh,000h,0feh,000h,01fh,000h,0fch,000h,007h,0c0h,0f8h,001h,003h,000h,0f8h,002h	; 2c5b  ................
	defb 003h,040h,0f8h,002h,003h,020h,0e0h,000h,003h,008h,0f0h,000h,007h,010h,0feh,000h	; 2c6b  .@... ..........
	defb 087h,010h,0ffh,000h,0efh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2c7b  ................
	defb 0ffh,000h	; 2c8b

; ----------------------------------------------------------------------
; DATOS pieza_2C8D: 24 por 16 puntos, con su mascara (el sparring)
;   0x2c8d..0x2cef  (98 bytes)
DATA_pieza_2C8D:
	defb 010h,003h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,07eh,000h,01fh,000h,08eh,000h	; 2c8d  ..........~.....
	defb 000h,081h,007h,0e0h,000h,011h,000h,0c7h,003h,0f0h,000h,030h,000h,08ch,000h,01ch	; 2c9d  ...........0....
	defb 080h,02ch,000h,008h,000h,08fh,0c0h,00eh,000h,018h,000h,005h,0e0h,00ch,000h,017h	; 2cad  .,..............
	defb 000h,0f1h,0f0h,004h,000h,017h,000h,0f1h,0f8h,001h,000h,010h,000h,006h,0feh,000h	; 2cbd  ................
	defb 000h,058h,000h,08fh,0ffh,000h,080h,00ch,001h,01ch,0ffh,000h,0e0h,003h,003h,0f0h	; 2ccd  .X..............
	defb 0ffh,000h,0fch,000h,00fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 2cdd  ................
	defb 0ffh,000h	; 2ced

; ----------------------------------------------------------------------
; DATOS pieza_2CEF: 16 por 32 puntos, con su mascara (el arbitro)
;   0x2cef..0x2d71  (130 bytes)
DATA_pieza_2CEF:
	defb 020h,002h,0ffh,000h,0ffh,000h,0f8h,000h,03fh,000h,0f0h,000h,01fh,0c0h,0e0h,000h	; 2cef   .......?.......
	defb 00fh,060h,0e0h,000h,007h,0f0h,0e0h,002h,007h,090h,0e0h,003h,007h,0f0h,0e0h,001h	; 2cff  .`..............
	defb 007h,0f0h,0f0h,001h,00fh,0c0h,0f0h,005h,007h,0f0h,0e0h,00eh,00fh,060h,0c0h,01fh	; 2d0f  .............`..
	defb 00fh,080h,0c0h,01dh,007h,0f0h,0c0h,01dh,007h,0f0h,0c0h,01dh,007h,0d0h,0c0h,01ah	; 2d1f  ................
	defb 003h,028h,0c0h,01dh,003h,0f8h,0e0h,00dh,001h,0f8h,0e0h,00eh,000h,0dah,0f0h,005h	; 2d2f  .(..............
	defb 000h,076h,0e0h,00bh,001h,0ach,0e0h,003h,003h,050h,0e0h,008h,007h,0a0h,0f0h,005h	; 2d3f  .v.......P......
	defb 007h,010h,0e0h,00ah,003h,028h,0c0h,015h,003h,050h,080h,02ah,000h,028h,081h,014h	; 2d4f  .....(...P.*.(..
	defb 000h,056h,003h,060h,080h,00eh,001h,07ch,081h,038h,080h,01eh,0c7h,000h,0e1h,000h	; 2d5f  .V.`...|.8......
	defb 0ffh,000h	; 2d6f

; ----------------------------------------------------------------------
; DATOS pieza_2D71: 16 por 32 puntos, con su mascara (el arbitro)
;   0x2d71..0x2df3  (130 bytes)
DATA_pieza_2D71:
	defb 020h,002h,0f0h,000h,07fh,000h,0e0h,003h,03fh,080h,0c0h,001h,01fh,0c0h,0c0h,003h	; 2d71   .......?.......
	defb 00fh,0e0h,0c0h,00ah,01fh,040h,0c0h,00fh,00fh,0e0h,0c0h,007h,00fh,0e0h,0e0h,007h	; 2d81  .....@..........
	defb 01fh,000h,0e0h,00bh,00fh,0e0h,0c0h,01ch,01fh,0c0h,080h,03fh,01fh,000h,080h,03fh	; 2d91  ...........?...?
	defb 00fh,0e0h,080h,03fh,00fh,0e0h,080h,037h,00fh,060h,080h,03ch,007h,090h,0c0h,01fh	; 2da1  ...?...7.`.<....
	defb 007h,0f0h,0c0h,01fh,007h,0f0h,0c0h,01fh,007h,0b0h,0e0h,003h,00fh,0e0h,0c0h,015h	; 2db1  ................
	defb 00fh,0c0h,0c0h,00ah,00fh,020h,0c0h,015h,00fh,040h,0e0h,00ah,00fh,0a0h,0f0h,005h	; 2dc1  ..... ...@......
	defb 01fh,040h,0f0h,002h,01fh,000h,0f0h,005h,01fh,040h,0e0h,00ah,01fh,000h,0e0h,004h	; 2dd1  .@.......@......
	defb 01fh,040h,0c0h,012h,00fh,0a0h,0c0h,019h,007h,070h,0e0h,007h,00fh,080h,0f8h,000h	; 2de1  .@.......p......
	defb 07fh,000h	; 2df1

; ----------------------------------------------------------------------
; DATOS pieza_2DF3: 16 por 32 puntos, con su mascara (el arbitro)
;   0x2df3..0x2e75  (130 bytes)
DATA_pieza_2DF3:
	defb 020h,002h,0ffh,000h,0ffh,000h,0f8h,000h,01fh,000h,0f0h,000h,00fh,020h,0e0h,000h	; 2df3   ............ ..
	defb 007h,010h,0e0h,000h,007h,030h,0e0h,000h,00fh,0a0h,0e0h,000h,007h,0f0h,0e0h,000h	; 2e03  .....0..........
	defb 007h,070h,0f0h,000h,00fh,060h,0e0h,008h,007h,090h,0c0h,01fh,00fh,0e0h,080h,03bh	; 2e13  .p...`.........;
	defb 007h,0f0h,080h,02fh,007h,070h,000h,05fh,007h,070h,000h,057h,003h,0b8h,000h,05fh	; 2e23  .../.p._.p.W..._
	defb 003h,0b8h,080h,01fh,001h,0dch,0c0h,017h,000h,0eah,0c0h,01fh,000h,0f6h,0c0h,003h	; 2e33  ................
	defb 008h,0e2h,0c0h,014h,011h,004h,0c0h,002h,01bh,080h,0c0h,011h,01fh,040h,0c0h,00ah	; 2e43  .............@..
	defb 01fh,080h,0c0h,011h,01fh,040h,0c0h,00ah,01fh,080h,0c0h,011h,01fh,040h,0e0h,00ah	; 2e53  .....@.......@..
	defb 01fh,080h,0c0h,011h,00fh,020h,0c0h,01ch,007h,0f0h,0e0h,003h,00fh,0c0h,0fch,000h	; 2e63  ..... ..........
	defb 03fh,000h	; 2e73

; ----------------------------------------------------------------------
; DATOS pieza_2E75: 16 por 32 puntos, con su mascara (el arbitro)
;   0x2e75..0x2ef7  (130 bytes)
DATA_pieza_2E75:
	defb 020h,002h,0fch,000h,00fh,000h,0f8h,000h,007h,030h,0f0h,000h,003h,018h,0f0h,000h	; 2e75   ........0......
	defb 003h,038h,0f0h,000h,007h,0a0h,0f0h,000h,003h,0f8h,0f0h,000h,003h,078h,0f8h,000h	; 2e85  .8...........x..
	defb 007h,060h,0f0h,004h,003h,098h,0e0h,00fh,007h,0e0h,0c0h,01dh,007h,0f0h,080h,037h	; 2e95  .`.............7
	defb 003h,0f8h,080h,02fh,003h,0b8h,000h,06bh,007h,0b0h,000h,06fh,007h,0b0h,080h,02fh	; 2ea5  .../...k...o.../
	defb 003h,0b8h,0c0h,00bh,003h,0d8h,0e0h,00fh,001h,0d4h,0f0h,001h,001h,0ech,0e0h,00ah	; 2eb5  ................
	defb 001h,024h,0e0h,005h,003h,048h,0e0h,008h,007h,0a0h,0c0h,014h,007h,050h,0c0h,00ah	; 2ec5  .$...H.......P..
	defb 007h,0a0h,080h,014h,003h,010h,081h,028h,003h,028h,083h,010h,001h,050h,001h,064h	; 2ed5  .......(.(...P.d
	defb 000h,026h,080h,03eh,081h,01ch,0c1h,000h,003h,078h,0ffh,000h,087h,000h,0ffh,000h	; 2ee5  .&.>.....x......
	defb 0ffh,000h	; 2ef5

; ----------------------------------------------------------------------
; DATOS pieza_2EF7: 16 por 10 puntos, con su mascara (el arbitro)
;   0x2ef7..0x2f21  (42 bytes)
DATA_pieza_2EF7:
	defb 00ah,002h,080h,03bh,00fh,0e0h,080h,03bh,00fh,0e0h,080h,033h,00fh,060h,080h,03ch	; 2ef7  ...;...;...3.`.<
	defb 007h,090h,0c0h,01eh,007h,0f0h,0e0h,00eh,007h,0f0h,0c0h,015h,007h,030h,0c0h,003h	; 2f07  .............0..
	defb 003h,0a8h,0c0h,015h,003h,098h,0c0h,00ah,007h,020h	; 2f17  ......... 

; ----------------------------------------------------------------------
; DATOS pieza_2F21: 16 por 7 puntos, con su mascara (el arbitro)
;   0x2f21..0x2f3f  (30 bytes)
DATA_pieza_2F21:
	defb 007h,002h,0c0h,009h,00fh,0e0h,080h,03eh,00fh,000h,000h,07fh,007h,0e0h,000h,07fh	; 2f21  .......>........
	defb 003h,0d8h,080h,030h,003h,038h,080h,027h,003h,058h,080h,03ch,007h,0a0h	; 2f31  ...0.8.'.X.<..

; ----------------------------------------------------------------------
; DATOS pieza_2F3F: 8 por 13 puntos, con su mascara (el arbitro)
;   0x2f3f..0x2f5b  (28 bytes)
DATA_pieza_2F3F:
	defb 00dh,001h,0e7h,000h,0c3h,018h,083h,038h,087h,030h,00fh,040h,00fh,060h,007h,060h	; 2f3f  .......8.0.@.`.`
	defb 007h,060h,003h,070h,000h,074h,000h,07bh,000h,05fh,080h,03fh	; 2f4f  .`.p.t.{._.?

; ----------------------------------------------------------------------
; DATOS pieza_2F5B: 24 por 40 puntos, con su mascara (la chica del cartel)
;   0x2f5b..0x304d  (242 bytes)
DATA_pieza_2F5B:
	defb 028h,003h,0ffh,000h,07fh,000h,0fbh,000h,0f8h,000h,038h,080h,041h,004h,0f8h,003h	; 2f5b  (.........8.A...
	defb 070h,007h,003h,098h,0fch,001h,060h,00bh,003h,048h,0fch,001h,040h,01eh,003h,088h	; 2f6b  p.....`..H..@...
	defb 0fch,001h,040h,01dh,003h,0c8h,0fch,001h,000h,094h,003h,088h,0fch,001h,020h,08bh	; 2f7b  ..@........... .
	defb 003h,0c8h,0fch,001h,000h,09bh,003h,0d8h,0fch,001h,000h,0c9h,007h,0b0h,0feh,000h	; 2f8b  ................
	defb 000h,0d6h,007h,070h,0feh,000h,000h,0eeh,00fh,0a0h,0ffh,000h,000h,063h,01fh,080h	; 2f9b  ...p.........c..
	defb 0ffh,000h,080h,01dh,00fh,060h,0ffh,000h,080h,03eh,007h,0f0h,0ffh,000h,0c0h,01dh	; 2fab  .....`...>......
	defb 00fh,060h,0ffh,000h,0e0h,003h,01fh,080h,0ffh,000h,0e0h,00fh,03fh,080h,0ffh,000h	; 2fbb  .`..........?...
	defb 0c0h,01fh,07fh,000h,0ffh,000h,080h,027h,03fh,080h,0ffh,000h,080h,01bh,03fh,080h	; 2fcb  .......'?.....?.
	defb 0ffh,000h,080h,03dh,03fh,000h,0ffh,000h,080h,03ch,03fh,080h,0ffh,000h,080h,03dh	; 2fdb  ...=?....<?....=
	defb 03fh,080h,0ffh,000h,0c0h,01dh,03fh,080h,0ffh,000h,0c0h,01dh,03fh,080h,0ffh,000h	; 2feb  ?.....?.....?...
	defb 0c0h,01dh,07fh,000h,0ffh,000h,0c0h,01dh,07fh,000h,0ffh,000h,0e0h,00dh,07fh,000h	; 2ffb  ................
	defb 0ffh,000h,0c0h,01dh,07fh,000h,0ffh,000h,0c0h,019h,07fh,000h,0ffh,000h,0c0h,01ah	; 300b  ................
	defb 0ffh,000h,0ffh,000h,0c0h,01ah,0ffh,000h,0ffh,000h,0c0h,01ah,0ffh,000h,0ffh,000h	; 301b  ................
	defb 0c0h,012h,0ffh,000h,0ffh,000h,0c0h,012h,0ffh,000h,0ffh,000h,080h,03bh,07fh,000h	; 302b  .............;..
	defb 0ffh,000h,080h,03dh,03fh,080h,0ffh,000h,0c0h,01ch,07fh,000h,0ffh,000h,0e3h,000h	; 303b  ...=?...........
	defb 0ffh,000h	; 304b

; ----------------------------------------------------------------------
; DATOS pieza_304D: 24 por 40 puntos, con su mascara (la chica del cartel)
;   0x304d..0x313f  (242 bytes)
DATA_pieza_304D:
	defb 028h,003h,0ffh,000h,0ffh,000h,0ffh,000h,0fbh,000h,064h,000h,0ffh,000h,0f0h,004h	; 304d  (.........d.....
	defb 000h,09bh,07fh,000h,0f8h,003h,000h,03eh,03fh,080h,0fch,001h,000h,03dh,03fh,000h	; 305d  .......>?....=?.
	defb 0fch,001h,000h,02bh,03fh,080h,0fch,001h,000h,0a4h,03fh,080h,0fch,001h,000h,0b7h	; 306d  ...+?.....?.....
	defb 03fh,080h,0fch,001h,000h,0d7h,03fh,080h,0feh,000h,000h,0dbh,07fh,000h,0ffh,000h	; 307d  ?.....?.........
	defb 000h,064h,07fh,000h,0ffh,000h,080h,03dh,01fh,080h,0ffh,000h,0c0h,01eh,00fh,0e0h	; 308d  .d.....=........
	defb 0ffh,000h,0e0h,007h,007h,050h,0ffh,000h,0e0h,008h,007h,030h,0ffh,000h,0f0h,007h	; 309d  .....P.....0....
	defb 00fh,0e0h,0ffh,000h,0f0h,007h,01fh,000h,0ffh,000h,0f0h,007h,03fh,080h,0ffh,000h	; 30ad  ............?...
	defb 0e0h,00fh,07fh,000h,0ffh,000h,0c0h,01ch,07fh,000h,0ffh,000h,0c0h,01bh,07fh,000h	; 30bd  ................
	defb 0ffh,000h,0c0h,017h,03fh,080h,0ffh,000h,0c0h,00fh,03fh,080h,0ffh,000h,080h,02fh	; 30cd  ....?.....?..../
	defb 01fh,0c0h,0ffh,000h,080h,02fh,01fh,0c0h,0ffh,000h,080h,037h,01fh,0c0h,0ffh,000h	; 30dd  ...../.....7....
	defb 000h,07bh,00fh,0e0h,0ffh,000h,004h,071h,00fh,0e0h,0ffh,000h,006h,070h,00fh,0e0h	; 30ed  .{.....q.....p..
	defb 0feh,000h,00fh,0e0h,00fh,060h,0feh,000h,00fh,0e0h,007h,070h,0feh,000h,00fh,0e0h	; 30fd  .....`.....p....
	defb 007h,070h,0feh,000h,01fh,0c0h,007h,070h,0fch,001h,03fh,080h,087h,030h,0fch,001h	; 310d  .p.....p..?..0..
	defb 03fh,080h,087h,030h,0f8h,003h,01fh,080h,080h,030h,0f8h,003h,00fh,0e0h,000h,07eh	; 311d  ?..0.....0.....~
	defb 0fch,001h,007h,0f0h,001h,078h,0feh,000h,00fh,000h,087h,000h,0ffh,000h,0ffh,000h	; 312d  .....x..........
	defb 0ffh,000h	; 313d

; ----------------------------------------------------------------------
; DATOS pieza_313F: 24 por 40 puntos, con su mascara (la chica del cartel)
;   0x313f..0x3231  (242 bytes)
DATA_pieza_313F:
	defb 028h,003h,0fbh,000h,064h,000h,0ffh,000h,0f0h,004h,000h,09bh,07fh,000h,0f8h,003h	; 313f  (...d...........
	defb 000h,03eh,03fh,080h,0fch,001h,000h,03dh,03fh,000h,0fch,001h,000h,02bh,03fh,080h	; 314f  .>?....=?....+?.
	defb 0fch,001h,000h,0b4h,03fh,080h,0fch,001h,000h,0b7h,03fh,080h,0fch,001h,000h,097h	; 315f  ....?.....?.....
	defb 03fh,080h,0feh,000h,000h,0dbh,07fh,000h,0feh,000h,000h,0e8h,0ffh,000h,0ffh,000h	; 316f  ?...............
	defb 000h,073h,03fh,000h,0ffh,000h,080h,03dh,01fh,0c0h,0ffh,000h,0c0h,01eh,00fh,0a0h	; 317f  .s?....=........
	defb 0ffh,000h,0e0h,000h,00fh,060h,0ffh,000h,0e0h,00fh,01fh,0c0h,0ffh,000h,0f0h,006h	; 318f  .....`..........
	defb 03fh,000h,0ffh,000h,0f0h,007h,03fh,080h,0ffh,000h,0e0h,00fh,03fh,080h,0ffh,000h	; 319f  ?.....?.....?...
	defb 0c0h,01fh,07fh,000h,0ffh,000h,0c0h,019h,07fh,000h,0ffh,000h,0c0h,016h,07fh,000h	; 31af  ................
	defb 0ffh,000h,0e0h,00fh,07fh,000h,0ffh,000h,0e0h,00fh,07fh,000h,0ffh,000h,0e0h,00fh	; 31bf  ................
	defb 07fh,000h,0ffh,000h,0f0h,007h,07fh,000h,0ffh,000h,0f0h,007h,07fh,000h,0ffh,000h	; 31cf  ................
	defb 0f0h,007h,07fh,000h,0ffh,000h,0f0h,007h,07fh,000h,0ffh,000h,0f8h,003h,07fh,000h	; 31df  ................
	defb 0ffh,000h,0f0h,007h,07fh,000h,0ffh,000h,0f0h,006h,0ffh,000h,0ffh,000h,0f0h,006h	; 31ef  ................
	defb 0ffh,000h,0ffh,000h,0f0h,006h,0ffh,000h,0ffh,000h,0f1h,004h,0ffh,000h,0ffh,000h	; 31ff  ................
	defb 0f1h,004h,0ffh,000h,0ffh,000h,0e0h,00eh,0ffh,000h,0ffh,000h,0e0h,00fh,07fh,000h	; 320f  ................
	defb 0ffh,000h,0f0h,007h,03fh,080h,0ffh,000h,0f8h,000h,07fh,000h,0ffh,000h,0ffh,000h	; 321f  ....?...........
	defb 0ffh,000h	; 322f

; ----------------------------------------------------------------------
; DATOS pieza_3231: 24 por 40 puntos, con su mascara (la chica del cartel)
;   0x3231..0x3323  (242 bytes)
DATA_pieza_3231:
	defb 028h,003h,0ffh,000h,0ffh,000h,0ffh,000h,0fbh,000h,064h,000h,0ffh,000h,0f0h,004h	; 3231  (.........d.....
	defb 000h,09bh,07fh,000h,0f8h,003h,000h,03eh,03fh,080h,0fch,001h,000h,03dh,03fh,000h	; 3241  .......>?....=?.
	defb 0fch,001h,000h,02bh,03fh,080h,0fch,001h,000h,0a4h,03fh,080h,0fch,001h,000h,0b7h	; 3251  ...+?.....?.....
	defb 03fh,080h,0fch,001h,000h,0d7h,03fh,080h,0feh,000h,000h,0ebh,07fh,000h,0ffh,000h	; 3261  ?.....?.........
	defb 000h,06ch,07fh,000h,0ffh,000h,080h,031h,01fh,080h,0ffh,000h,0c0h,01eh,00fh,0e0h	; 3271  .l.....1........
	defb 0ffh,000h,0e0h,007h,007h,050h,0ffh,000h,0e0h,008h,007h,030h,0ffh,000h,0f0h,007h	; 3281  .....P.....0....
	defb 00fh,0e0h,0ffh,000h,0f0h,007h,01fh,000h,0ffh,000h,0e0h,00fh,03fh,080h,0ffh,000h	; 3291  ............?...
	defb 0c0h,01fh,07fh,000h,0ffh,000h,080h,023h,07fh,000h,0ffh,000h,080h,01dh,07fh,000h	; 32a1  .......#........
	defb 0ffh,000h,080h,03eh,07fh,000h,0ffh,000h,080h,03eh,03fh,080h,0ffh,000h,080h,03dh	; 32b1  ...>.....>?....=
	defb 03fh,080h,0ffh,000h,080h,01dh,01fh,0c0h,0ffh,000h,080h,03dh,01fh,0c0h,0ffh,000h	; 32c1  ?..........=....
	defb 000h,07bh,01fh,0c0h,0ffh,000h,000h,079h,00fh,0e0h,0ffh,000h,006h,070h,00fh,0e0h	; 32d1  .{.....y.....p..
	defb 0feh,000h,00fh,0e0h,00fh,060h,0feh,000h,00fh,0e0h,007h,070h,0feh,000h,00fh,0e0h	; 32e1  .....`.....p....
	defb 007h,070h,0feh,000h,01fh,0c0h,007h,070h,0fch,001h,03fh,080h,087h,030h,0fch,001h	; 32f1  .p.....p..?..0..
	defb 03fh,080h,087h,030h,0f8h,003h,01fh,080h,080h,030h,0f8h,003h,00fh,0e0h,000h,07eh	; 3301  ?..0.....0.....~
	defb 0fch,001h,007h,0f0h,001h,078h,0feh,000h,00fh,000h,087h,000h,0ffh,000h,0ffh,000h	; 3311  .....x..........
	defb 0ffh,000h	; 3321

; ----------------------------------------------------------------------
; DATOS pieza_3323: 8 por 16 puntos, con su mascara (la chica del cartel)
;   0x3323..0x3345  (34 bytes)
DATA_pieza_3323:
	defb 010h,001h,08fh,000h,08fh,020h,08fh,020h,08fh,020h,08fh,020h,08fh,020h,08fh,020h	; 3323  ..... . . . . . 
	defb 08fh,020h,08fh,020h,08fh,020h,08fh,020h,08fh,020h,08fh,020h,08fh,020h,08fh,020h	; 3333  . . . . . . . . 
	defb 0cfh,000h	; 3343

; ----------------------------------------------------------------------
; DATOS pieza_3345: 16 por 16 puntos, con su mascara (la chica del cartel)
;   0x3345..0x3387  (66 bytes)
DATA_pieza_3345:
	defb 010h,002h,000h,000h,000h,000h,000h,07fh,000h,0feh,000h,07fh,000h,0feh,000h,07fh	; 3345  ................
	defb 000h,0feh,000h,07fh,000h,0feh,000h,07fh,000h,0feh,000h,07fh,000h,0feh,000h,07fh	; 3355  ................
	defb 000h,0feh,000h,07fh,000h,0feh,000h,07fh,000h,0feh,000h,07fh,000h,0feh,000h,07fh	; 3365  ................
	defb 000h,0feh,000h,07fh,000h,0feh,000h,07fh,000h,0feh,000h,07fh,000h,0feh,000h,000h	; 3375  ................
	defb 000h,000h	; 3385

; ----------------------------------------------------------------------
; DATOS pieza_3387: 16 por 16 puntos, con su mascara (Poli Diaz)
;   0x3387..0x33c9  (66 bytes)
DATA_pieza_3387:
	defb 010h,002h,0ffh,000h,0ffh,000h,0efh,000h,07fh,000h,0c6h,010h,03fh,080h,083h,038h	; 3387  ............?..8
	defb 07fh,000h,0c7h,010h,0f7h,000h,0efh,000h,063h,008h,0feh,000h,037h,080h,0fch,000h	; 3397  ........c...7...
	defb 01fh,080h,0f8h,003h,00fh,0e0h,0fch,000h,01fh,080h,0eeh,000h,037h,080h,0c7h,010h	; 33a7  ............7...
	defb 063h,008h,0efh,000h,0c1h,01ch,0ffh,000h,0e3h,008h,0ffh,000h,0f7h,000h,0ffh,000h	; 33b7  c...............
	defb 0ffh,000h	; 33c7

; ----------------------------------------------------------------------
; DATOS pieza_33C9: 16 por 16 puntos, con su mascara (Poli Diaz)
;   0x33c9..0x340b  (66 bytes)
DATA_pieza_33C9:
	defb 010h,002h,0efh,000h,0ffh,000h,0c7h,010h,07fh,000h,082h,010h,03fh,080h,000h,07dh	; 33c9  ............?..}
	defb 017h,0c0h,082h,010h,023h,088h,0c7h,010h,041h,01ch,0efh,000h,063h,008h,0feh,000h	; 33d9  ....#...A...c...
	defb 037h,080h,0fch,001h,01fh,0c0h,0eeh,000h,037h,080h,0c7h,010h,063h,008h,083h,038h	; 33e9  7.......7...c..8
	defb 0c1h,008h,0c7h,010h,080h,03eh,0efh,000h,0c1h,008h,0ffh,000h,0e3h,008h,0ffh,000h	; 33f9  .....>..........
	defb 0f7h,000h	; 3409

; ----------------------------------------------------------------------
; DATOS pieza_340B: 16 por 16 puntos, con su mascara (Poli Diaz)
;   0x340b..0x344d  (66 bytes)
DATA_pieza_340B:
	defb 010h,002h,0ffh,000h,07fh,000h,0feh,000h,03fh,080h,0ech,000h,017h,080h,0c0h,013h	; 340b  ........?.......
	defb 003h,0e8h,0ech,000h,001h,088h,0feh,000h,000h,0beh,0ffh,000h,041h,008h,0ffh,000h	; 341b  ............A...
	defb 0e3h,008h,0efh,000h,077h,000h,0c6h,010h,03fh,080h,083h,010h,07fh,000h,001h,07ch	; 342b  ....w...?......|
	defb 0f7h,000h,083h,010h,0e3h,008h,0c7h,010h,0f7h,000h,0efh,000h,0ffh,000h,0ffh,000h	; 343b  ................
	defb 0ffh,000h	; 344b

; ----------------------------------------------------------------------
; DATOS pieza_344D: 16 por 24 puntos, con su mascara (la chica del cartel)
;   0x344d..0x34af  (98 bytes)
DATA_pieza_344D:
	defb 018h,002h,0ffh,000h,0ffh,000h,0f0h,000h,07fh,000h,0e0h,004h,03fh,080h,0c0h,00fh	; 344d  ............?...
	defb 03fh,080h,0c0h,007h,03fh,000h,0c0h,015h,03fh,080h,0c0h,01fh,03fh,080h,0e0h,00fh	; 345d  ?...?...?...?...
	defb 03fh,080h,0e0h,007h,01fh,040h,0c0h,008h,00fh,0e0h,080h,037h,007h,050h,000h,07fh	; 346d  ?....@.....7.P..
	defb 007h,010h,000h,07ah,007h,050h,000h,073h,007h,050h,000h,067h,007h,050h,000h,077h	; 347d  ...z.P.s.P.g.P.w
	defb 003h,050h,000h,07bh,001h,0ach,080h,03ch,003h,030h,0c0h,01bh,001h,07ch,0e0h,003h	; 348d  .P.{...<.0...|..
	defb 000h,0aeh,0f8h,003h,000h,073h,0fch,000h,003h,0fch,0ffh,000h,00fh,030h,0ffh,000h	; 349d  .....s.......0..
	defb 0dfh,000h	; 34ad

; ----------------------------------------------------------------------
; DATOS suelto_pieza_34AF: 16 por 24 puntos: no la usa ninguna figura
;   0x34af..0x3511  (98 bytes)
DATA_suelto_pieza_34AF:
	defb 018h,002h,0f0h,000h,07fh,000h,0e0h,004h,03fh,080h,0c0h,00fh,03fh,080h,0c0h,007h	; 34af  ........?...?...
	defb 03fh,000h,0c0h,015h,03fh,080h,0c0h,01fh,03fh,080h,0e0h,00eh,03fh,080h,0e0h,007h	; 34bf  ?...?...?...?...
	defb 01fh,040h,0c0h,008h,009h,0e0h,080h,035h,000h,056h,000h,07bh,000h,096h,000h,07bh	; 34cf  .@.....5.V.{...{
	defb 000h,092h,000h,075h,001h,05ch,000h,06eh,003h,050h,000h,07dh,00fh,040h,080h,03bh	; 34df  ...u.\.n.P.}.@.;
	defb 00fh,0a0h,0c0h,007h,007h,090h,0e0h,00eh,003h,078h,0f0h,001h,001h,0fch,0f0h,007h	; 34ef  .........x......
	defb 000h,0eeh,0f8h,003h,000h,0f3h,0fch,000h,003h,0fch,0ffh,000h,00fh,030h,0ffh,000h	; 34ff  .............0..
	defb 0dfh,000h	; 350f

; ----------------------------------------------------------------------
; DATOS suelto_pieza_3511: 16 por 32 puntos: no la usa ninguna figura
;   0x3511..0x3593  (130 bytes)
DATA_suelto_pieza_3511:
	defb 020h,002h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3511   ...............
	defb 0ffh,000h,0f7h,000h,0fbh,000h,0e3h,008h,0f1h,004h,0c1h,01ch,000h,006h,0c2h,008h	; 3521  ................
	defb 000h,04ah,0c4h,010h,000h,0f8h,0c0h,018h,000h,072h,0c0h,019h,000h,05ah,0c0h,01dh	; 3531  .J.......r...Z..
	defb 000h,0fah,0e0h,00ch,000h,0cah,0e0h,00eh,000h,076h,0e0h,00fh,000h,08eh,0f0h,007h	; 3541  .........v......
	defb 001h,0f4h,0f8h,002h,001h,0f0h,0fch,001h,001h,0c4h,0fch,001h,001h,0b4h,0feh,000h	; 3551  ................
	defb 000h,0f6h,0feh,000h,000h,0fah,0fch,001h,000h,0f8h,0fch,001h,000h,0fah,0fch,000h	; 3561  ................
	defb 000h,0e6h,0fch,001h,000h,01eh,0feh,000h,000h,0fch,0feh,000h,000h,0f2h,0ffh,000h	; 3571  ................
	defb 000h,07ah,0ffh,000h,000h,07ah,0ffh,000h,003h,078h,0ffh,000h,08fh,030h,0ffh,000h	; 3581  .z...z...x...0..
	defb 0bfh,000h	; 3591

; ----------------------------------------------------------------------
; DATOS pieza_3593: 16 por 16 puntos, con su mascara (la chica del cartel)
;   0x3593..0x35d5  (66 bytes)
DATA_pieza_3593:
	defb 010h,002h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ddh,000h,0ffh,000h,0e0h,006h	; 3593  ................
	defb 0ffh,000h,0f0h,00bh,07fh,000h,0c0h,01dh,07fh,000h,0c0h,01dh,07fh,000h,0c0h,01dh	; 35a3  ................
	defb 07fh,000h,0c0h,01dh,07fh,000h,0c0h,01dh,01fh,000h,0c0h,01ch,00fh,060h,0c0h,013h	; 35b3  .............`..
	defb 007h,0b0h,0e0h,00fh,00fh,0c0h,0e0h,00eh,03fh,000h,0f1h,000h,0ffh,000h,0ffh,000h	; 35c3  ........?.......
	defb 0ffh,000h	; 35d3

; ----------------------------------------------------------------------
; DATOS suelto_pieza_35D5: 16 por 24 puntos: no la usa ninguna figura
;   0x35d5..0x3637  (98 bytes)
DATA_suelto_pieza_35D5:
	defb 018h,002h,0ffh,000h,0ffh,000h,0f0h,000h,07fh,000h,0e0h,000h,03fh,000h,0c0h,000h	; 35d5  ............?...
	defb 03fh,080h,0c0h,007h,03fh,000h,0c0h,015h,03fh,080h,0c0h,01fh,03fh,080h,0e0h,00fh	; 35e5  ?...?...?...?...
	defb 03fh,080h,0e0h,007h,01fh,040h,0c0h,008h,00fh,0e0h,080h,037h,007h,0a0h,000h,03fh	; 35f5  ?....@.....7...?
	defb 007h,050h,000h,04bh,007h,0d0h,000h,073h,007h,090h,000h,064h,007h,050h,000h,077h	; 3605  .P.K...s...d.P.w
	defb 003h,0d0h,000h,07bh,001h,0ach,080h,03ch,003h,030h,0c0h,01fh,001h,07ch,0e0h,007h	; 3615  ...{...<.0...|..
	defb 000h,0aeh,0f8h,003h,000h,073h,0fch,000h,003h,0fch,0ffh,000h,00fh,030h,0ffh,000h	; 3625  .....s.......0..
	defb 0dfh,000h	; 3635

; ----------------------------------------------------------------------
; DATOS suelto_pieza_3637: 16 por 24 puntos: no la usa ninguna figura
;   0x3637..0x3699  (98 bytes)
DATA_suelto_pieza_3637:
	defb 018h,002h,0f0h,000h,07fh,000h,0e0h,000h,03fh,000h,0c0h,000h,03fh,080h,0c0h,007h	; 3637  ........?...?...
	defb 03fh,000h,0c0h,015h,03fh,080h,0c0h,01fh,03fh,080h,0e0h,00eh,03fh,080h,0e0h,007h	; 3647  ?...?...?...?...
	defb 01fh,040h,0c0h,008h,009h,0e0h,080h,03dh,000h,056h,000h,05bh,000h,096h,000h,06bh	; 3657  .@.....=.V.[...k
	defb 000h,0a2h,000h,077h,001h,06ch,000h,06eh,003h,0d0h,000h,07dh,00fh,040h,080h,03ah	; 3667  ...w.l.n...}.@.:
	defb 00fh,0c0h,0c0h,007h,007h,090h,0e0h,00eh,003h,078h,0f0h,001h,001h,0fch,0f0h,007h	; 3677  .........x......
	defb 000h,0eeh,0f8h,003h,000h,0f3h,0fch,000h,003h,0fch,0ffh,000h,00fh,030h,0ffh,000h	; 3687  .............0..
	defb 0dfh,000h	; 3697

; ----------------------------------------------------------------------
; DATOS suelto_pieza_3699: 16 por 32 puntos: no la usa ninguna figura
;   0x3699..0x371b  (130 bytes)
DATA_suelto_pieza_3699:
	defb 020h,002h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f7h,000h,0ffh,000h	; 3699   ...............
	defb 0e3h,008h,0f7h,000h,0e1h,00ch,0e3h,008h,0e1h,00ch,0c1h,01ch,000h,006h,0c0h,01eh	; 36a9  ................
	defb 000h,002h,0c0h,01ch,000h,00ah,0c0h,018h,000h,072h,0c0h,019h,000h,05ah,0c0h,01dh	; 36b9  .........r...Z..
	defb 000h,0f2h,0e0h,00eh,000h,0cah,0e0h,00fh,000h,074h,0e0h,00fh,001h,00ch,0f0h,007h	; 36c9  .........t......
	defb 000h,076h,0f8h,002h,000h,0feh,0fch,001h,000h,0f4h,0fch,001h,000h,08eh,0feh,000h	; 36d9  .v..............
	defb 001h,0fch,0feh,000h,001h,0dch,0feh,000h,001h,0bch,0feh,000h,000h,0fah,0feh,000h	; 36e9  ................
	defb 000h,066h,0feh,000h,000h,09eh,0feh,000h,000h,0fch,0feh,000h,000h,0f2h,0ffh,000h	; 36f9  .f..............
	defb 000h,07ah,0ffh,000h,000h,07ah,0ffh,000h,003h,078h,0ffh,000h,08fh,030h,0ffh,000h	; 3709  .z...z...x...0..
	defb 0bfh,000h	; 3719

; ----------------------------------------------------------------------
; DATOS suelto_pieza_371B: 16 por 24 puntos: no la usa ninguna figura
;   0x371b..0x377d  (98 bytes)
DATA_suelto_pieza_371B:
	defb 018h,002h,0ffh,000h,0ffh,000h,0f0h,000h,0ffh,000h,0e0h,00fh,07fh,000h,0c0h,01fh	; 371b  ................
	defb 03fh,080h,0c0h,00fh,03fh,000h,0c0h,015h,03fh,080h,0c0h,01fh,03fh,080h,0e0h,00fh	; 372b  ?...?...?...?...
	defb 03fh,080h,0e0h,007h,01fh,040h,0c0h,018h,00fh,0e0h,080h,03fh,007h,0d0h,000h,07fh	; 373b  ?....@.....?....
	defb 007h,050h,000h,07bh,007h,0d0h,000h,073h,007h,050h,000h,067h,007h,0d0h,000h,077h	; 374b  .P.{...s.P.g...w
	defb 003h,050h,000h,07bh,001h,0ach,080h,03ch,003h,030h,0c0h,01bh,001h,07ch,0e0h,003h	; 375b  .P.{...<.0...|..
	defb 000h,0aeh,0f8h,003h,000h,073h,0fch,000h,003h,0fch,0ffh,000h,00fh,030h,0ffh,000h	; 376b  .....s.......0..
	defb 0dfh,000h	; 377b

; ----------------------------------------------------------------------
; DATOS suelto_pieza_377D: 16 por 24 puntos: no la usa ninguna figura
;   0x377d..0x37df  (98 bytes)
DATA_suelto_pieza_377D:
	defb 018h,002h,0f0h,000h,0ffh,000h,0e0h,00fh,07fh,000h,0c0h,01fh,03fh,080h,0c0h,00fh	; 377d  ............?...
	defb 03fh,000h,0c0h,015h,03fh,080h,0c0h,01fh,03fh,080h,0e0h,00eh,03fh,080h,0e0h,007h	; 378d  ?...?...?...?...
	defb 01fh,040h,0c0h,008h,009h,0e0h,080h,03dh,000h,056h,000h,07bh,000h,096h,000h,07bh	; 379d  .@.....=.V.{...{
	defb 000h,092h,000h,075h,001h,05ch,000h,06eh,003h,0d0h,000h,07dh,00fh,040h,080h,03bh	; 37ad  ...u.\.n...}.@.;
	defb 00fh,0e0h,0c0h,007h,007h,090h,0e0h,00eh,003h,078h,0f0h,001h,001h,0fch,0f0h,007h	; 37bd  .........x......
	defb 000h,0eeh,0f8h,003h,000h,0f3h,0fch,000h,003h,0fch,0ffh,000h,00fh,030h,0ffh,000h	; 37cd  .............0..
	defb 0dfh,000h	; 37dd

; ----------------------------------------------------------------------
; DATOS suelto_pieza_37DF: 16 por 32 puntos: no la usa ninguna figura
;   0x37df..0x3861  (130 bytes)
DATA_suelto_pieza_37DF:
	defb 020h,002h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 37df   ...............
	defb 0ffh,000h,0f7h,000h,0fbh,000h,0e3h,008h,0f1h,004h,0c1h,01ch,000h,006h,0c2h,008h	; 37ef  ................
	defb 000h,0f6h,0c4h,011h,000h,0f8h,0c0h,018h,000h,0f2h,0c0h,019h,000h,05ah,0c0h,01dh	; 37ff  .............Z..
	defb 000h,0f2h,0e0h,00ch,000h,082h,0e0h,00eh,000h,04ah,0e0h,00fh,000h,0b6h,0f0h,007h	; 380f  .........J......
	defb 001h,0c4h,0f8h,002h,001h,0fch,0fch,001h,001h,0f4h,0fch,001h,001h,0fch,0feh,000h	; 381f  ................
	defb 000h,0f6h,0feh,000h,000h,0feh,0fch,001h,000h,0f4h,0fch,001h,000h,0fah,0fch,000h	; 382f  ................
	defb 000h,0e6h,0fch,001h,000h,01eh,0feh,000h,000h,0fch,0feh,000h,000h,0f2h,0ffh,000h	; 383f  ................
	defb 000h,07ah,0ffh,000h,000h,07ah,0ffh,000h,003h,078h,0ffh,000h,08fh,030h,0ffh,000h	; 384f  .z...z...x...0..
	defb 0bfh,000h	; 385f

; ----------------------------------------------------------------------
; DATOS suelto_pieza_3861: 16 por 40 puntos: no la usa ninguna figura
;   0x3861..0x3903  (162 bytes)
DATA_suelto_pieza_3861:
	defb 028h,002h,03fh,000h,0ffh,000h,00fh,0c0h,0ffh,000h,003h,070h,0ffh,000h,080h,01ch	; 3861  (.?........p....
	defb 0ffh,000h,0e0h,007h,03fh,000h,0f8h,001h,00fh,0c0h,0feh,000h,003h,070h,0ffh,000h	; 3871  ....?........p..
	defb 080h,01ch,03fh,000h,0e0h,007h,00fh,0c0h,0f8h,001h,003h,070h,0feh,000h,080h,01ch	; 3881  ..?........p....
	defb 0ffh,000h,0e0h,007h,03fh,000h,0f8h,001h,00fh,0c0h,0feh,000h,003h,070h,0ffh,000h	; 3891  ....?........p..
	defb 080h,01ch,03fh,000h,0e0h,007h,00fh,0c0h,0f8h,001h,003h,070h,0feh,000h,080h,01ch	; 38a1  ..?........p....
	defb 0ffh,000h,0e0h,007h,03fh,000h,0f8h,001h,00fh,0c0h,0feh,000h,003h,070h,0ffh,000h	; 38b1  ....?........p..
	defb 080h,01ch,03fh,000h,0e0h,007h,00fh,0c0h,0f8h,001h,003h,070h,0feh,000h,080h,01ch	; 38c1  ..?........p....
	defb 0ffh,000h,0e0h,007h,03fh,000h,0f8h,001h,00fh,0c0h,0feh,000h,003h,070h,0ffh,000h	; 38d1  ....?........p..
	defb 080h,01ch,0ffh,000h,0e0h,007h,0ffh,000h,0f8h,001h,0ffh,000h,0feh,000h,0ffh,000h	; 38e1  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 38f1  ................
	defb 0ffh,000h	; 3901

; ----------------------------------------------------------------------
; DATOS suelto_pieza_3903: 32 por 40 puntos: no la usa ninguna figura
;   0x3903..0x3a45  (322 bytes)
DATA_suelto_pieza_3903:
	defb 028h,004h,03fh,000h,0ffh,000h,0ffh,000h,0fch,000h,00fh,0c0h,0ffh,000h,0ffh,000h	; 3903  (.?.............
	defb 0f0h,003h,003h,070h,0ffh,000h,0ffh,000h,0c0h,00eh,080h,01ch,0ffh,000h,0ffh,000h	; 3913  ...p............
	defb 001h,038h,0e0h,007h,038h,000h,01ch,000h,007h,0e0h,0f8h,001h,000h,0c7h,000h,0e3h	; 3923  .8..8...........
	defb 01fh,080h,0feh,000h,000h,06eh,000h,076h,07fh,000h,0ffh,000h,080h,01ch,001h,0b8h	; 3933  .....n.v........
	defb 0ffh,000h,03fh,000h,0e0h,00dh,007h,0b0h,0fch,000h,00fh,0c0h,0f0h,002h,00fh,040h	; 3943  ..?............@
	defb 0f0h,003h,003h,070h,0fch,000h,03fh,080h,0c0h,00eh,080h,01ch,0fch,001h,03fh,080h	; 3953  ...p..?.......?.
	defb 001h,038h,0e0h,007h,038h,001h,01ch,000h,007h,0e0h,0f8h,001h,000h,0c6h,000h,0a3h	; 3963  .8..8...........
	defb 01fh,080h,0feh,000h,000h,06dh,000h,0b6h,07fh,000h,0ffh,000h,080h,01dh,001h,078h	; 3973  .....m.........x
	defb 0ffh,000h,03fh,000h,0e0h,00eh,007h,0b0h,0fch,000h,00fh,0c0h,0f0h,001h,00fh,080h	; 3983  ..?.............
	defb 0f0h,003h,003h,070h,0fch,001h,07fh,000h,0c0h,00eh,080h,01ch,0feh,000h,03fh,080h	; 3993  ...p..........?.
	defb 001h,038h,0e0h,007h,038h,001h,01ch,080h,007h,0e0h,0f8h,001h,000h,0c5h,000h,063h	; 39a3  .8..8..........c
	defb 01fh,080h,0feh,000h,000h,06eh,000h,0b6h,07fh,000h,0ffh,000h,080h,01dh,001h,0b8h	; 39b3  .....n..........
	defb 0ffh,000h,03fh,000h,0e0h,00dh,007h,070h,0fch,000h,00fh,0c0h,0f0h,002h,00fh,080h	; 39c3  ..?....p........
	defb 0f0h,003h,003h,070h,0fch,001h,03fh,080h,0c0h,00eh,080h,01ch,0fch,001h,07fh,000h	; 39d3  ...p..?.........
	defb 001h,038h,0e0h,007h,038h,000h,01ch,080h,007h,0e0h,0f8h,001h,000h,0c5h,000h,0a3h	; 39e3  .8..8...........
	defb 01fh,080h,0feh,000h,000h,06dh,000h,076h,07fh,000h,0ffh,000h,080h,01eh,001h,0b8h	; 39f3  .....m.v........
	defb 0ffh,000h,0ffh,000h,0e0h,00dh,007h,0b0h,0ffh,000h,0ffh,000h,0f0h,001h,00fh,000h	; 3a03  ................
	defb 0ffh,000h,0ffh,000h,0e0h,00ah,007h,050h,0ffh,000h,0ffh,000h,0c0h,019h,003h,098h	; 3a13  .......P........
	defb 0ffh,000h,0ffh,000h,0c0h,01ch,003h,038h,0ffh,000h,0ffh,000h,0c0h,01fh,003h,0f8h	; 3a23  .......8........
	defb 0ffh,000h,0ffh,000h,0e0h,00fh,007h,0f0h,0ffh,000h,0ffh,000h,0c0h,017h,003h,068h	; 3a33  ...............h
	defb 0ffh,000h	; 3a43

; ----------------------------------------------------------------------
; DATOS pieza_3A45: 24 por 8 puntos, con su mascara (el sparring)
;   0x3a45..0x3a77  (50 bytes)
DATA_pieza_3A45:
	defb 008h,003h,0fch,000h,001h,000h,0ffh,000h,0fch,000h,000h,080h,0ffh,000h,0f8h,000h	; 3a45  ................
	defb 000h,080h,0ffh,000h,0f8h,000h,000h,084h,07fh,000h,0f8h,001h,000h,008h,0ffh,000h	; 3a55  ................
	defb 0f0h,001h,000h,002h,0ffh,000h,0f8h,000h,000h,006h,0ffh,000h,0f8h,001h,000h,00fh	; 3a65  ................
	defb 07fh,000h	; 3a75

; ----------------------------------------------------------------------
; DATOS pieza_3A77: 24 por 8 puntos, con su mascara (el sparring)
;   0x3a77..0x3aa9  (50 bytes)
DATA_pieza_3A77:
	defb 008h,003h,0fch,000h,001h,000h,0ffh,000h,0fch,000h,001h,000h,0ffh,000h,0f8h,000h	; 3a77  ................
	defb 001h,080h,0ffh,000h,0f8h,001h,000h,000h,0ffh,000h,0f8h,001h,000h,004h,0ffh,000h	; 3a87  ................
	defb 0f0h,002h,000h,008h,0ffh,000h,0f0h,000h,000h,082h,0ffh,000h,0f0h,002h,000h,00eh	; 3a97  ................
	defb 0ffh,000h	; 3aa7

; ----------------------------------------------------------------------
; DATOS pieza_3AA9: 24 por 8 puntos, con su mascara (el sparring)
;   0x3aa9..0x3adb  (50 bytes)
DATA_pieza_3AA9:
	defb 008h,003h,0ffh,000h,07bh,000h,0ffh,000h,0feh,000h,001h,000h,0ffh,000h,0fch,000h	; 3aa9  ....{...........
	defb 001h,040h,0ffh,000h,0fch,000h,000h,080h,0ffh,000h,0fch,000h,000h,080h,0ffh,000h	; 3ab9  .@..............
	defb 0fch,000h,000h,084h,07fh,000h,0f8h,001h,000h,008h,07fh,000h,0f8h,000h,000h,003h	; 3ac9  ................
	defb 07fh,000h	; 3ad9

; ----------------------------------------------------------------------
; DATOS pieza_3ADB: 24 por 8 puntos, con su mascara (el sparring)
;   0x3adb..0x3b0d  (50 bytes)
DATA_pieza_3ADB:
	defb 008h,003h,0feh,000h,0fbh,000h,0ffh,000h,0fch,000h,001h,000h,0ffh,000h,0fch,000h	; 3adb  ................
	defb 001h,000h,0ffh,000h,0f8h,001h,000h,000h,0ffh,000h,0f8h,001h,000h,004h,0ffh,000h	; 3aeb  ................
	defb 0f8h,001h,000h,008h,0ffh,000h,0f8h,000h,000h,002h,0ffh,000h,0f8h,000h,000h,086h	; 3afb  ................
	defb 0ffh,000h	; 3b0b

; ----------------------------------------------------------------------
; DATOS pieza_3B0D: 24 por 8 puntos, con su mascara (el sparring)
;   0x3b0d..0x3b3f  (50 bytes)
DATA_pieza_3B0D:
	defb 008h,003h,0feh,000h,0fbh,000h,0ffh,000h,0fch,000h,001h,000h,0ffh,000h,0fch,000h	; 3b0d  ................
	defb 000h,000h,0ffh,000h,0f8h,001h,000h,002h,07fh,000h,0f8h,001h,000h,004h,07fh,000h	; 3b1d  ................
	defb 0fch,000h,000h,081h,03fh,080h,0fch,000h,000h,088h,01fh,0c0h,0feh,000h,000h,03ch	; 3b2d  ....?..........<
	defb 01fh,0c0h	; 3b3d

; ----------------------------------------------------------------------
; DATOS pieza_3B3F: 24 por 8 puntos, con su mascara (el sparring)
;   0x3b3f..0x3b71  (50 bytes)
DATA_pieza_3B3F:
	defb 008h,003h,0ffh,000h,0c0h,000h,01fh,000h,0ffh,000h,0c0h,008h,00fh,000h,0ffh,000h	; 3b3f  ................
	defb 080h,008h,00fh,000h,0ffh,000h,080h,008h,007h,040h,0ffh,000h,080h,010h,00fh,080h	; 3b4f  .........@......
	defb 0ffh,000h,000h,010h,00fh,0a0h,0ffh,000h,080h,000h,00fh,060h,0ffh,000h,0c0h,010h	; 3b5f  ...........`....
	defb 007h,0f0h	; 3b6f

; ----------------------------------------------------------------------
; DATOS pieza_3B71: 24 por 8 puntos, con su mascara (el sparring)
;   0x3b71..0x3ba3  (50 bytes)
DATA_pieza_3B71:
	defb 008h,003h,0feh,000h,0fdh,000h,0ffh,000h,0fch,000h,000h,000h,0ffh,000h,0fch,000h	; 3b71  ................
	defb 000h,004h,0ffh,000h,0f8h,000h,000h,002h,07fh,000h,0f8h,000h,000h,082h,07fh,000h	; 3b81  ................
	defb 0fch,000h,000h,042h,07fh,000h,0feh,000h,000h,000h,07fh,000h,0feh,000h,000h,0e3h	; 3b91  ...B............
	defb 03fh,080h	; 3ba1

; ----------------------------------------------------------------------
; DATOS pieza_3BA3: 24 por 8 puntos, con su mascara (el sparring)
;   0x3ba3..0x3bd5  (50 bytes)
DATA_pieza_3BA3:
	defb 008h,003h,0feh,000h,0fdh,000h,0ffh,000h,0fch,000h,000h,000h,0ffh,000h,0fch,000h	; 3ba3  ................
	defb 000h,004h,0ffh,000h,0f8h,000h,000h,004h,0ffh,000h,0f8h,000h,000h,004h,0ffh,000h	; 3bb3  ................
	defb 0f8h,000h,000h,082h,07fh,000h,0f8h,002h,000h,000h,07fh,000h,0f8h,003h,000h,0c1h	; 3bc3  ................
	defb 07fh,000h	; 3bd3

; ----------------------------------------------------------------------
; DATOS pieza_3BD5: 24 por 8 puntos, con su mascara (el sparring)
;   0x3bd5..0x3c07  (50 bytes)
DATA_pieza_3BD5:
	defb 008h,003h,0ffh,000h,07dh,000h,0ffh,000h,0feh,000h,000h,000h,0ffh,000h,0fch,000h	; 3bd5  ....}...........
	defb 000h,004h,0ffh,000h,0fch,000h,000h,004h,0ffh,000h,0fch,000h,000h,004h,07fh,000h	; 3be5  ................
	defb 0fch,000h,000h,042h,07fh,000h,0feh,000h,000h,020h,07fh,000h,0feh,000h,000h,083h	; 3bf5  ...B..... ......
	defb 07fh,000h	; 3c05

; ----------------------------------------------------------------------
; DATOS pieza_3C07: 24 por 8 puntos, con su mascara (el sparring)
;   0x3c07..0x3c39  (50 bytes)
DATA_pieza_3C07:
	defb 008h,003h,0feh,000h,0ffh,000h,0ffh,000h,0fch,000h,07dh,000h,0ffh,000h,0fch,000h	; 3c07  ..........}.....
	defb 000h,002h,0ffh,000h,0fch,000h,000h,002h,0ffh,000h,0fch,000h,000h,002h,0ffh,000h	; 3c17  ................
	defb 0fch,000h,000h,002h,07fh,000h,0feh,000h,000h,041h,07fh,000h,0feh,000h,000h,000h	; 3c27  .........A......
	defb 07fh,000h	; 3c37

; ----------------------------------------------------------------------
; DATOS pieza_3C39: 24 por 20 puntos, con su mascara (el sparring)
;   0x3c39..0x3cb3  (122 bytes)
DATA_pieza_3C39:
	defb 014h,003h,0ffh,000h,01fh,000h,0ffh,000h,0fch,000h,00fh,0f0h,07fh,000h,0f8h,003h	; 3c39  ................
	defb 000h,0bfh,03fh,080h,0f0h,007h,000h,0ffh,01fh,0c0h,0e0h,00dh,000h,07fh,00fh,0e0h	; 3c49  ..?.............
	defb 0e0h,00bh,000h,0fbh,00fh,0e0h,0c0h,01bh,000h,0ffh,00fh,060h,0c0h,01bh,000h,07dh	; 3c59  ...........`...}
	defb 01fh,0c0h,0c0h,01bh,000h,07dh,00fh,0e0h,0e0h,00bh,000h,0fch,00fh,0e0h,0f0h,005h	; 3c69  .....}..........
	defb 000h,07ch,00fh,0c0h,0f8h,001h,000h,07ah,003h,0b0h,0fch,001h,001h,074h,001h,070h	; 3c79  .|.....z.....t.p
	defb 0fch,000h,001h,0b8h,081h,000h,0f8h,000h,001h,000h,0c1h,004h,0f8h,000h,001h,008h	; 3c89  ................
	defb 0e3h,000h,0f8h,000h,000h,004h,0ffh,000h,0f8h,000h,000h,080h,0ffh,000h,0f8h,000h	; 3c99  ................
	defb 000h,041h,07fh,000h,0f0h,000h,000h,00fh,07fh,000h	; 3ca9  .A........

; ----------------------------------------------------------------------
; DATOS figura_3CB3: Poli Diaz con el sparring: 3 piezas, con su sitio y su
;   dibujo
;   0x3cb3..0x3cc2  (15 bytes)
DATA_figura_3CB3:
	defb 02ah,018h,003h,000h,002h,013h,029h,005h,000h,06dh,012h,014h,000h,07dh,00fh	; 3cb3  *.....)..m...}.

; ----------------------------------------------------------------------
; DATOS figura_3CC2: Poli Diaz con el sparring: 3 piezas, con su sitio y su
;   dibujo
;   0x3cc2..0x3cd1  (15 bytes)
DATA_figura_3CC2:
	defb 02bh,018h,003h,000h,002h,013h,029h,014h,000h,003h,010h,005h,000h,06dh,012h	; 3cc2  +.....)......m.

; ----------------------------------------------------------------------
; DATOS figura_3CD1: Poli Diaz con el sparring: 3 piezas, con su sitio y su
;   dibujo
;   0x3cd1..0x3ce0  (15 bytes)
DATA_figura_3CD1:
	defb 02ah,018h,003h,000h,002h,013h,029h,005h,000h,06dh,012h,013h,000h,08fh,010h	; 3cd1  *.....)..m.....

; ----------------------------------------------------------------------
; DATOS figura_3CE0: Poli Diaz con el sparring: 3 piezas, con su sitio y su
;   dibujo
;   0x3ce0..0x3cef  (15 bytes)
DATA_figura_3CE0:
	defb 02ah,018h,003h,000h,002h,013h,029h,005h,000h,06dh,012h,013h,000h,01bh,011h	; 3ce0  *.....)..m.....

; ----------------------------------------------------------------------
; DATOS figura_3CEF: Poli Diaz con el sparring: 3 piezas, con su sitio y su
;   dibujo
;   0x3cef..0x3cfe  (15 bytes)
DATA_figura_3CEF:
	defb 028h,01ah,003h,000h,008h,013h,029h,011h,000h,08fh,010h,004h,002h,02bh,014h	; 3cef  (.....)......+.

; ----------------------------------------------------------------------
; DATOS figura_3CFE: Poli Diaz con el sparring: 3 piezas, con su sitio y su
;   dibujo
;   0x3cfe..0x3d0d  (15 bytes)
DATA_figura_3CFE:
	defb 029h,01dh,003h,000h,000h,013h,029h,005h,000h,08dh,014h,012h,005h,01bh,011h	; 3cfe  ).....)........

; ----------------------------------------------------------------------
; DATOS figura_3D0D: Poli Diaz con el sparring: 3 piezas, con su sitio y su
;   dibujo
;   0x3d0d..0x3d1c  (15 bytes)
DATA_figura_3D0D:
	defb 026h,019h,003h,001h,006h,013h,029h,003h,001h,031h,013h,012h,000h,0efh,014h	; 3d0d  &.....)..1.....

; ----------------------------------------------------------------------
; DATOS figura_3D1C: Poli Diaz con el sparring: 3 piezas, con su sitio y su
;   dibujo
;   0x3d1c..0x3d2b  (15 bytes)
DATA_figura_3D1C:
	defb 028h,01ah,003h,000h,007h,013h,029h,002h,002h,031h,013h,012h,001h,07dh,00fh	; 3d1c  (.....)..1...}.

; ----------------------------------------------------------------------
; DATOS suelto_figura_3D2B: 3 piezas: no la usa nadie
;   0x3d2b..0x3d3a  (15 bytes)
DATA_suelto_figura_3D2B:
	defb 02bh,018h,003h,000h,000h,013h,029h,006h,000h,073h,019h,014h,000h,01bh,011h	; 3d2b  +.....)..s.....

; ----------------------------------------------------------------------
; DATOS suelto_figura_3D3A: 3 piezas: no la usa nadie
;   0x3d3a..0x3d49  (15 bytes)
DATA_suelto_figura_3D3A:
	defb 02ah,019h,003h,013h,001h,08fh,010h,000h,002h,013h,029h,005h,000h,011h,019h	; 3d3a  *.........)....

; ----------------------------------------------------------------------
; DATOS figura_3D49: Poli Diaz con el sparring: 3 piezas, con su sitio y su
;   dibujo
;   0x3d49..0x3d58  (15 bytes)
DATA_figura_3D49:
	defb 02ah,018h,003h,000h,000h,013h,029h,005h,000h,0c7h,016h,013h,000h,01bh,011h	; 3d49  *.....)........

; ----------------------------------------------------------------------
; DATOS figura_3D58: Poli Diaz con el sparring: 3 piezas, con su sitio y su
;   dibujo
;   0x3d58..0x3d67  (15 bytes)
DATA_figura_3D58:
	defb 029h,019h,003h,000h,005h,013h,029h,003h,000h,065h,016h,012h,001h,08fh,010h	; 3d58  ).....)..e.....

; ----------------------------------------------------------------------
; DATOS figura_3D67: Poli Diaz con el sparring: 3 piezas, con su sitio y su
;   dibujo
;   0x3d67..0x3d76  (15 bytes)
DATA_figura_3D67:
	defb 02dh,019h,003h,002h,001h,013h,029h,000h,000h,029h,017h,016h,001h,01bh,011h	; 3d67  -.....)..).....

; ----------------------------------------------------------------------
; DATOS figura_3D76: Poli Diaz con el sparring: 3 piezas, con su sitio y su
;   dibujo
;   0x3d76..0x3d85  (15 bytes)
DATA_figura_3D76:
	defb 02dh,019h,003h,003h,001h,013h,029h,000h,000h,0bbh,017h,016h,001h,08fh,010h	; 3d76  -.....)........

; ----------------------------------------------------------------------
; DATOS figura_3D85: Poli Diaz con el sparring: 3 piezas, con su sitio y su
;   dibujo
;   0x3d85..0x3d94  (15 bytes)
DATA_figura_3D85:
	defb 02bh,01ah,003h,000h,002h,013h,029h,006h,002h,0afh,018h,014h,001h,01bh,011h	; 3d85  +.....)........

; ----------------------------------------------------------------------
; DATOS figura_3D94: Poli Diaz con el sparring: 3 piezas, con su sitio y su
;   dibujo
;   0x3d94..0x3da3  (15 bytes)
DATA_figura_3D94:
	defb 02ah,01ah,003h,000h,005h,013h,029h,013h,001h,08fh,010h,006h,002h,04dh,018h	; 3d94  *.....)......M.

; ----------------------------------------------------------------------
; DATOS figura_3DA3: Poli Diaz con el sparring: 3 piezas, con su sitio y su
;   dibujo
;   0x3da3..0x3db2  (15 bytes)
DATA_figura_3DA3:
	defb 02dh,019h,003h,002h,001h,013h,029h,016h,001h,003h,010h,000h,000h,099h,013h	; 3da3  -.....)........

; ----------------------------------------------------------------------
; DATOS figura_3DB2: Poli Diaz con el sparring: 3 piezas, con su sitio y su
;   dibujo
;   0x3db2..0x3dc1  (15 bytes)
DATA_figura_3DB2:
	defb 02ah,01ah,003h,005h,001h,0cfh,012h,000h,002h,097h,029h,014h,002h,07dh,00fh	; 3db2  *.........)..}.

; ----------------------------------------------------------------------
; DATOS figura_3DC1: Poli Diaz con el sparring: 3 piezas, con su sitio y su
;   dibujo
;   0x3dc1..0x3dd0  (15 bytes)
DATA_figura_3DC1:
	defb 025h,018h,003h,000h,008h,055h,029h,002h,000h,031h,013h,011h,000h,0efh,014h	; 3dc1  %....U)..1.....

; ----------------------------------------------------------------------
; DATOS figura_3DD0: Poli Diaz con el sparring: 3 piezas, con su sitio y su
;   dibujo
;   0x3dd0..0x3ddf  (15 bytes)
DATA_figura_3DD0:
	defb 027h,01ch,003h,013h,000h,069h,015h,004h,003h,0cfh,012h,000h,00ch,055h,029h	; 3dd0  '....i.......U)

; ----------------------------------------------------------------------
; DATOS figura_3DDF: Poli Diaz con el sparring: 2 piezas, con su sitio y su
;   dibujo
;   0x3ddf..0x3dea  (11 bytes)
DATA_figura_3DDF:
	defb 010h,020h,002h,000h,000h,0e3h,015h,000h,00ah,087h,033h	; 3ddf  . ........3

; ----------------------------------------------------------------------
; DATOS figura_3DEA: Poli Diaz con el sparring: 2 piezas, con su sitio y su
;   dibujo
;   0x3dea..0x3df5  (11 bytes)
DATA_figura_3DEA:
	defb 010h,020h,002h,000h,000h,0e3h,015h,000h,00ah,0c9h,033h	; 3dea  . ........3

; ----------------------------------------------------------------------
; DATOS figura_3DF5: Poli Diaz con el sparring: 2 piezas, con su sitio y su
;   dibujo
;   0x3df5..0x3e00  (11 bytes)
DATA_figura_3DF5:
	defb 010h,020h,002h,000h,000h,0e3h,015h,000h,00ah,00bh,034h	; 3df5  . ........4

; ----------------------------------------------------------------------
; DATOS figura_3E00: Poli Diaz con el sparring: 3 piezas, con su sitio y su
;   dibujo
;   0x3e00..0x3e0f  (15 bytes)
DATA_figura_3E00:
	defb 02ch,018h,003h,001h,003h,09fh,02ah,002h,000h,07bh,022h,017h,000h,0d5h,019h	; 3e00  ,.....*..{"....

; ----------------------------------------------------------------------
; DATOS figura_3E0F: Poli Diaz con el sparring: 3 piezas, con su sitio y su
;   dibujo
;   0x3e0f..0x3e1e  (15 bytes)
DATA_figura_3E0F:
	defb 02eh,018h,003h,001h,003h,09fh,02ah,002h,000h,07bh,022h,017h,000h,055h,01ah	; 3e0f  ......*..{"..U.

; ----------------------------------------------------------------------
; DATOS figura_3E1E: Poli Diaz con el sparring: 3 piezas, con su sitio y su
;   dibujo
;   0x3e1e..0x3e2d  (15 bytes)
DATA_figura_3E1E:
	defb 02eh,018h,003h,001h,003h,09fh,02ah,017h,000h,0e1h,01ah,002h,000h,07bh,022h	; 3e1e  ......*......{"

; ----------------------------------------------------------------------
; DATOS figura_3E2D: Poli Diaz con el sparring: 3 piezas, con su sitio y su
;   dibujo
;   0x3e2d..0x3e3c  (15 bytes)
DATA_figura_3E2D:
	defb 02eh,018h,003h,001h,003h,09fh,02ah,002h,000h,07bh,022h,016h,000h,06dh,01bh	; 3e2d  ......*..{"..m.

; ----------------------------------------------------------------------
; DATOS figura_3E3C: Poli Diaz con el sparring: 3 piezas, con su sitio y su
;   dibujo
;   0x3e3c..0x3e4b  (15 bytes)
DATA_figura_3E3C:
	defb 02ch,019h,003h,000h,007h,09fh,02ah,008h,001h,027h,01dh,014h,000h,06dh,01bh	; 3e3c  ,.....*..'...m.

; ----------------------------------------------------------------------
; DATOS figura_3E4B: Poli Diaz con el sparring: 3 piezas, con su sitio y su
;   dibujo
;   0x3e4b..0x3e5a  (15 bytes)
DATA_figura_3E4B:
	defb 02ch,01bh,003h,009h,003h,0c5h,01ch,000h,000h,09fh,02ah,015h,003h,0e1h,01ah	; 3e4b  ,.........*....

; ----------------------------------------------------------------------
; DATOS figura_3E5A: Poli Diaz con el sparring: 3 piezas, con su sitio y su
;   dibujo
;   0x3e5a..0x3e69  (15 bytes)
DATA_figura_3E5A:
	defb 02ch,01bh,003h,000h,006h,09fh,02ah,006h,001h,089h,01dh,014h,000h,0d5h,019h	; 3e5a  ,.....*........

; ----------------------------------------------------------------------
; DATOS figura_3E69: Poli Diaz con el sparring: 3 piezas, con su sitio y su
;   dibujo
;   0x3e69..0x3e78  (15 bytes)
DATA_figura_3E69:
	defb 02dh,018h,003h,000h,003h,09fh,02ah,016h,000h,055h,01ah,009h,000h,00dh,023h	; 3e69  -.....*..U....#

; ----------------------------------------------------------------------
; DATOS suelto_figura_3E78: 3 piezas: no la usa nadie
;   0x3e78..0x3e87  (15 bytes)
DATA_suelto_figura_3E78:
	defb 02dh,019h,003h,002h,000h,00fh,01fh,015h,001h,06dh,01bh,000h,002h,09fh,02ah	; 3e78  -........m....*

; ----------------------------------------------------------------------
; DATOS suelto_figura_3E87: 3 piezas: no la usa nadie
;   0x3e87..0x3e96  (15 bytes)
DATA_suelto_figura_3E87:
	defb 02dh,01bh,003h,016h,001h,0e1h,01ah,002h,003h,0a1h,01fh,000h,005h,09fh,02ah	; 3e87  -.............*

; ----------------------------------------------------------------------
; DATOS figura_3E96: Poli Diaz con el sparring: 3 piezas, con su sitio y su
;   dibujo
;   0x3e96..0x3ea5  (15 bytes)
DATA_figura_3E96:
	defb 02eh,019h,003h,016h,001h,06dh,01bh,003h,000h,057h,021h,001h,003h,09fh,02ah	; 3e96  .....m...W!...*

; ----------------------------------------------------------------------
; DATOS figura_3EA5: Poli Diaz con el sparring: 3 piezas, con su sitio y su
;   dibujo
;   0x3ea5..0x3eb4  (15 bytes)
DATA_figura_3EA5:
	defb 02dh,019h,003h,002h,001h,0e9h,021h,000h,002h,09fh,02ah,016h,000h,0e1h,01ah	; 3ea5  -.....!...*....

; ----------------------------------------------------------------------
; DATOS figura_3EB4: Poli Diaz con el sparring: 3 piezas, con su sitio y su
;   dibujo
;   0x3eb4..0x3ec3  (15 bytes)
DATA_figura_3EB4:
	defb 02dh,01ah,003h,000h,003h,09fh,02ah,003h,000h,0ebh,01dh,015h,001h,06dh,01bh	; 3eb4  -.....*......m.

; ----------------------------------------------------------------------
; DATOS figura_3EC3: Poli Diaz con el sparring: 3 piezas, con su sitio y su
;   dibujo
;   0x3ec3..0x3ed2  (15 bytes)
DATA_figura_3EC3:
	defb 02dh,01ah,003h,016h,001h,0e1h,01ah,000h,002h,09fh,02ah,001h,002h,07dh,01eh	; 3ec3  -.........*..}.

; ----------------------------------------------------------------------
; DATOS figura_3ED2: Poli Diaz con el sparring: 3 piezas, con su sitio y su
;   dibujo
;   0x3ed2..0x3ee1  (15 bytes)
DATA_figura_3ED2:
	defb 02dh,018h,003h,015h,000h,06dh,01bh,000h,002h,09fh,02ah,001h,000h,033h,020h	; 3ed2  -....m....*..3 

; ----------------------------------------------------------------------
; DATOS figura_3EE1: Poli Diaz con el sparring: 3 piezas, con su sitio y su
;   dibujo
;   0x3ee1..0x3ef0  (15 bytes)
DATA_figura_3EE1:
	defb 02eh,019h,003h,017h,000h,0e1h,01ah,002h,001h,0c5h,020h,001h,002h,09fh,02ah	; 3ee1  .......... ...*

; ----------------------------------------------------------------------
; DATOS figura_3EF0: Poli Diaz con el sparring: 3 piezas, con su sitio y su
;   dibujo
;   0x3ef0..0x3eff  (15 bytes)
DATA_figura_3EF0:
	defb 02eh,018h,003h,00ah,000h,00dh,023h,000h,003h,0e1h,02ah,017h,000h,055h,01ah	; 3ef0  ......#...*..U.

; ----------------------------------------------------------------------
; DATOS figura_3EFF: Poli Diaz con el sparring: 3 piezas, con su sitio y su
;   dibujo
;   0x3eff..0x3f0e  (15 bytes)
DATA_figura_3EFF:
	defb 02ah,018h,003h,000h,007h,023h,02bh,015h,000h,0d5h,019h,007h,000h,089h,01dh	; 3eff  *....#+........

; ----------------------------------------------------------------------
; DATOS figura_3F0E: Poli Diaz con el sparring: 2 piezas, con su sitio y su
;   dibujo
;   0x3f0e..0x3f19  (11 bytes)
DATA_figura_3F0E:
	defb 023h,019h,002h,000h,008h,023h,02bh,009h,001h,06fh,023h	; 3f0e  #....#+..o#

; ----------------------------------------------------------------------
; DATOS ventana: Donde se monta la escena: 32 por 17 caracteres. En la cinta
;   trae una ya pintada
;   0x3f19..0x5019  (4352 bytes)
DATA_ventana:
	defb 022h,023h,0ffh,03bh,0bbh,03fh,03fh,022h,023h,0ffh,0dbh,0b8h,04ch,000h,000h,00ah	; 3f19  "#.;.??"#...L...
	defb 0b0h,000h,000h,032h,01dh,0dbh,0ffh,0c4h,044h,0fch,0fch,0ddh,0dch,0ffh,0c4h,044h	; 3f29  ...2....D......D
	defb 088h,08fh,0fch,0bbh,0b8h,0cfh,0cch,088h,08fh,0ffh,03bh,0b8h,093h,000h,000h,00dh	; 3f39  ..........;.....
	defb 0b0h,000h,000h,0c9h,01dh,0dch,0ffh,0f1h,011h,033h,0f3h,01dh,0ddh,03fh,0f1h,011h	; 3f49  .........3...?..
	defb 022h,03fh,0f3h,0bbh,0b3h,0f3h,0f2h,022h,03fh,0fch,0bbh,0b9h,044h,0c0h,000h,005h	; 3f59  "?....."?...D...
	defb 060h,000h,003h,022h,09dh,0ddh,03fh,0fch,044h,04fh,0cfh,0cdh,0ddh,0cfh,0fch,044h	; 3f69  `.."..?.DO.....D
	defb 088h,0ffh,0cbh,0bbh,08ch,0fch,0c8h,088h,0ffh,0f3h,0bbh,0b8h,0a9h,030h,000h,008h	; 3f79  .............0..
	defb 010h,000h,00ch,095h,01dh,0ddh,0cfh,0ffh,011h,013h,03fh,031h,0ddh,0d3h,0ffh,011h	; 3f89  ..........?1....
	defb 023h,0ffh,03bh,0bbh,03fh,03fh,022h,023h,0ffh,0cbh,0bbh,0b3h,014h,04ch,000h,007h	; 3f99  #.;.??"#.....L..
	defb 0e0h,000h,032h,028h,0cdh,0ddh,0d3h,0ffh,0c4h,044h,0fch,0fch,0ddh,0dch,0ffh,0c4h	; 3fa9  ..2(.....D......
	defb 08fh,0fch,0bbh,0b8h,0cfh,0cch,088h,08fh,0ffh,03bh,0bbh,08fh,0cah,092h,000h,00fh	; 3fb9  .........;......
	defb 0f0h,000h,049h,053h,0f1h,0ddh,0dch,0ffh,0f1h,011h,033h,0f3h,01dh,0ddh,03fh,0f1h	; 3fc9  ..IS......3...?.
	defb 03fh,0f3h,0bbh,0b3h,0f3h,0f2h,022h,03fh,0fch,0bbh,0bbh,033h,0f1h,041h,000h,003h	; 3fd9  ?....."?...3.A..
	defb 0c0h,000h,082h,08fh,0cch,0ddh,0ddh,03fh,0fch,044h,04fh,0cfh,0cdh,0ddh,0cfh,0fch	; 3fe9  .......?.DO.....
	defb 0ffh,0cbh,0bbh,08ch,0fch,0c8h,088h,0ffh,0f3h,0bbh,0b8h,0fch,0fch,085h,000h,01dh	; 3ff9  ................
	defb 0b8h,000h,0a1h,03fh,03fh,01dh,0ddh,0cfh,0ffh,011h,013h,03fh,031h,0ddh,0d3h,0ffh	; 4009  ...??......?1...
	defb 0ffh,03bh,0bbh,03fh,03fh,022h,023h,0ffh,0cbh,0bbh,0b3h,03fh,03fh,012h,000h,073h	; 4019  .;.??"#....??..s
	defb 0ceh,000h,048h,0fch,0fch,0cdh,0ddh,0d3h,0ffh,0c4h,044h,0fch,0fch,0ddh,0dch,0ffh	; 4029  ..H.......D.....
	defb 0fch,0bbh,0b8h,0cfh,0cch,088h,08fh,0ffh,03bh,0bbh,08fh,0cfh,0cch,04ch,001h,0cch	; 4039  ........;....L..
	defb 033h,080h,032h,033h,0f3h,0f1h,0ddh,0dch,0ffh,0f1h,011h,033h,0f3h,01dh,0ddh,03fh	; 4049  3.23.......3...?
	defb 0f3h,0bbh,0b3h,0f3h,0f2h,022h,03fh,0fch,0bbh,0bbh,033h,0f3h,0f1h,030h,007h,005h	; 4059  ....."?...3..0..
	defb 060h,0e0h,00ch,08fh,0cfh,0cch,0ddh,0ddh,03fh,0fch,044h,04fh,0cfh,0cdh,0ddh,0cfh	; 4069  `.......?.DO....
	defb 0cbh,0bbh,08ch,0fch,0c8h,088h,0ffh,0f3h,0bbh,0b8h,0fch,0fch,0c4h,0c8h,01ch,008h	; 4079  ................
	defb 010h,038h,013h,023h,03fh,03fh,01dh,0ddh,0cfh,0ffh,011h,013h,03fh,031h,0ddh,0d3h	; 4089  .8.#??......?1..
	defb 03bh,0bbh,03fh,03fh,022h,023h,0ffh,0cbh,0bbh,0b3h,03fh,03fh,013h,014h,070h,007h	; 4099  ;.??"#....??..p.
	defb 0e0h,00eh,028h,0c8h,0fch,0fch,0cdh,0ddh,0d3h,0ffh,0c4h,044h,0fch,0fch,0ddh,0dch	; 40a9  ..(........D....
	defb 0bbh,0b8h,0cfh,0cch,088h,08fh,0ffh,03bh,0bbh,08fh,0cfh,0cch,04ch,089h,0c0h,00fh	; 40b9  .......;....L...
	defb 0f0h,003h,091h,032h,033h,0f3h,0f1h,0ddh,0dch,0ffh,0f1h,011h,033h,0f3h,01dh,0ddh	; 40c9  ...23.......3...
	defb 0bbh,0b3h,0f3h,0f2h,022h,03fh,0fch,0bbh,0bbh,033h,0f3h,0f1h,031h,047h,000h,003h	; 40d9  ...."?...3..1G..
	defb 0c0h,000h,0e2h,08ch,08fh,0cfh,0cch,0ddh,0ddh,03fh,0fch,044h,04fh,0cfh,0cdh,0ddh	; 40e9  .........?.DO...
	defb 0bbh,08ch,0fch,0c8h,088h,0ffh,0f3h,0bbh,0b8h,0fch,0fch,0c4h,0c8h,09ch,000h,01dh	; 40f9  ................
	defb 0b8h,000h,039h,013h,023h,03fh,03fh,01dh,0ddh,0cfh,0ffh,011h,013h,03fh,031h,0ddh	; 4109  ..9.#??......?1.
	defb 0bbh,03fh,03fh,022h,023h,0ffh,0cbh,0bbh,0b3h,03fh,03fh,013h,014h,070h,000h,073h	; 4119  .??"#....??..p.s
	defb 0ceh,000h,00eh,028h,0c8h,0fch,0fch,0cdh,0ddh,0d3h,0ffh,0c4h,044h,0fch,0fch,0ddh	; 4129  ...(........D...
	defb 0b8h,0cfh,0cch,088h,08fh,0ffh,03bh,0bbh,08fh,0cfh,0cch,04ch,089h,0cch,001h,0c8h	; 4139  ......;....L....
	defb 013h,080h,033h,091h,032h,033h,0f3h,0f1h,0ddh,0dch,0ffh,0f1h,011h,033h,0f3h,01dh	; 4149  ..3.23.......3..
	defb 0b3h,0f3h,0f2h,022h,03fh,0fch,0bbh,0bbh,033h,0f3h,0f1h,031h,047h,01ch,007h,005h	; 4159  ..."?...3..1G...
	defb 0a0h,0e0h,038h,0e2h,08ch,08fh,0cfh,0cch,0ddh,0ddh,03fh,0fch,044h,04fh,0cfh,0cdh	; 4169  ..8.......?.DO..
	defb 08ch,0fch,0c8h,088h,0ffh,0f3h,0bbh,0b8h,0fch,0fch,0c4h,0c8h,09ch,0cch,01ch,008h	; 4179  ................
	defb 010h,038h,033h,039h,013h,023h,03fh,03fh,01dh,0ddh,0cfh,0ffh,011h,013h,03fh,031h	; 4189  .839.#??......?1
	defb 03fh,03fh,022h,023h,0ffh,0cbh,0bbh,0b3h,03fh,03fh,013h,014h,071h,0dch,070h,007h	; 4199  ??"#....??..q.p.
	defb 0e0h,00eh,03bh,08eh,028h,0c8h,0fch,0fch,0cdh,0ddh,0d3h,0ffh,0c4h,044h,0fch,0fch	; 41a9  ..;.(........D..
	defb 0cfh,0cch,088h,08fh,0ffh,03bh,0bbh,08fh,0cfh,0cch,04ch,089h,0cch,0d9h,0c0h,00fh	; 41b9  .....;....L.....
	defb 0f0h,003h,09bh,033h,091h,032h,033h,0f3h,0f1h,0ddh,0dch,0ffh,0f1h,011h,033h,0f3h	; 41c9  ...3.23.......3.
	defb 0f3h,0f2h,022h,03fh,0fch,0bbh,0bbh,033h,0f3h,0f1h,031h,047h,01dh,0c7h,000h,003h	; 41d9  .."?...3..1G....
	defb 0c0h,000h,0e3h,0b8h,0e2h,08ch,08fh,0cfh,0cch,0ddh,0ddh,03fh,0fch,044h,04fh,0cfh	; 41e9  ...........?.DO.
	defb 0fch,0c8h,088h,0ffh,0f3h,0bbh,0b8h,0fch,0fch,0c4h,0c8h,09ch,0cdh,09ch,000h,01dh	; 41f9  ................
	defb 0b8h,000h,039h,0b3h,039h,013h,023h,03fh,03fh,01dh,0ddh,0cfh,0ffh,011h,013h,03fh	; 4209  ..9.9.#??......?
	defb 03fh,022h,023h,0ffh,0cbh,0bbh,0b3h,03fh,03fh,013h,014h,071h,0dch,070h,000h,073h	; 4219  ?"#....??..q.p.s
	defb 0ceh,000h,00eh,03bh,08eh,028h,0c8h,0fch,0fch,0cdh,0ddh,0d3h,0ffh,0c4h,044h,0fch	; 4229  ...;.(........D.
	defb 0cch,088h,08fh,0ffh,03bh,0bbh,08fh,0cfh,0cch,04ch,089h,0cch,0d9h,0c0h,001h,0cch	; 4239  ....;....L......
	defb 033h,080h,003h,09bh,033h,091h,032h,033h,0f3h,0f1h,0ddh,0dch,0ffh,0f1h,011h,033h	; 4249  3...3.23.......3
	defb 0f2h,022h,03fh,0fch,0bbh,0bbh,033h,0f3h,0f1h,031h,047h,01dh,0c7h,000h,007h,03dh	; 4259  ."?...3..1G....=
	defb 0bch,0e0h,000h,0e3h,0b8h,0e2h,08ch,08fh,0cfh,0cch,0ddh,0ddh,03fh,0fch,044h,04fh	; 4269  ............?.DO
	defb 0c8h,088h,0ffh,0f3h,0bbh,0b8h,0fch,0fch,0c4h,0c8h,09ch,0cdh,09ch,000h,01ch,0f8h	; 4279  ................
	defb 01fh,038h,000h,039h,0b3h,039h,013h,023h,03fh,03fh,01dh,0ddh,0cfh,0ffh,011h,013h	; 4289  .8.9.9.#??......
	defb 022h,023h,0ffh,0cbh,0bbh,0b3h,03fh,03fh,013h,014h,071h,0dch,070h,000h,073h,0f7h	; 4299  "#....??..q.p.s.
	defb 0efh,0ceh,000h,00eh,03bh,08eh,028h,0c8h,0fch,0fch,0cdh,0ddh,0d3h,0ffh,0c4h,044h	; 42a9  ....;.(........D
	defb 088h,08fh,0ffh,03bh,0bbh,08fh,0cfh,0cch,04ch,089h,0cch,0d9h,0c0h,001h,0cfh,0efh	; 42b9  ...;....L.......
	defb 0f7h,0f3h,080h,003h,09bh,033h,091h,032h,033h,0f3h,0f1h,0ddh,0dch,0ffh,0f1h,011h	; 42c9  .....3.23.......
	defb 022h,03fh,0fch,0bbh,0bbh,033h,0f3h,0f1h,031h,047h,01dh,0c7h,000h,007h,03fh,0e3h	; 42d9  "?...3..1G....?.
	defb 0c7h,0fch,0e0h,000h,0e3h,0b8h,0e2h,08ch,08fh,0cfh,0cch,0ddh,0ddh,03fh,0fch,044h	; 42e9  .............?.D
	defb 088h,0ffh,0f3h,0bbh,0b8h,0fch,0fch,0c4h,0c8h,09ch,0cdh,09ch,000h,01ch,0ffh,09dh	; 42f9  ................
	defb 0b9h,0ffh,038h,000h,039h,0b3h,039h,013h,023h,03fh,03fh,01dh,0ddh,0cfh,0ffh,011h	; 4309  ..8.9.9.#??.....
	defb 023h,0ffh,0cbh,0bbh,0b3h,03fh,03fh,013h,014h,071h,0dch,070h,000h,073h,0feh,073h	; 4319  #....??..q.p.s.s
	defb 0ceh,07fh,0ceh,000h,00eh,03bh,08eh,028h,0c8h,0fch,0fch,0cdh,0ddh,0d3h,0ffh,0c4h	; 4329  .....;.(........
	defb 08fh,0ffh,03bh,0bbh,08fh,0cfh,0cch,04ch,089h,0cch,0d9h,0c0h,001h,0cfh,0f9h,0c0h	; 4339  ..;....L........
	defb 003h,09fh,0f3h,080h,003h,09bh,033h,091h,032h,033h,0f3h,0f1h,0ddh,0dch,0ffh,0f1h	; 4349  ......3.23......
	defb 03fh,0fch,0bbh,0bbh,033h,0f3h,0f1h,031h,047h,01dh,0c7h,000h,007h,03fh,0e7h,000h	; 4359  ?...3..1G....?..
	defb 000h,0e7h,0fch,0e0h,000h,0e3h,0b8h,0e2h,08ch,08fh,0cfh,0cch,0ddh,0ddh,03fh,0fch	; 4369  ..............?.
	defb 0ffh,0f3h,0bbh,0b8h,0fch,0fch,0c4h,0c8h,09ch,0cdh,09ch,000h,01ch,0ffh,09ch,000h	; 4379  ................
	defb 000h,039h,0ffh,038h,000h,039h,0b3h,039h,013h,023h,03fh,03fh,01dh,0ddh,0cfh,0ffh	; 4389  .9.8.9.9.#??....
	defb 0ffh,0cbh,0bbh,0b3h,03fh,03fh,013h,014h,071h,0dch,070h,000h,073h,0feh,070h,003h	; 4399  ....??..q.p.s.p.
	defb 0c0h,00eh,07fh,0ceh,000h,00eh,03bh,08eh,028h,0c8h,0fch,0fch,0cdh,0ddh,0d3h,0ffh	; 43a9  ......;.(.......
	defb 0ffh,03bh,0bbh,08fh,0cfh,0cch,04ch,089h,0cch,0d9h,0c0h,001h,0cfh,0f9h,0c0h,00fh	; 43b9  .;....L.........
	defb 0f0h,003h,09fh,0f3h,080h,003h,09bh,033h,091h,032h,033h,0f3h,0f1h,0ddh,0dch,0ffh	; 43c9  .......3.23.....
	defb 0fch,0bbh,0bbh,033h,0f3h,0f2h,031h,047h,01dh,0c7h,000h,007h,03fh,0e7h,000h,03fh	; 43d9  ...3..1G....?..?
	defb 0fch,000h,0e7h,0fch,0e0h,000h,0e3h,0b8h,0e2h,08ch,04fh,0cfh,0cch,0ddh,0ddh,03fh	; 43e9  ..........O....?
	defb 0f3h,0bbh,0b8h,0fch,0fch,0c8h,0c8h,09ch,0cdh,09ch,000h,01ch,0ffh,09ch,000h,0ffh	; 43f9  ................
	defb 0ffh,000h,039h,0ffh,038h,000h,039h,0b3h,039h,013h,013h,03fh,03fh,01dh,0ddh,0cfh	; 4409  ..9.8.9.9..??...
	defb 0cbh,0bbh,0b3h,03fh,03fh,033h,014h,071h,0dch,070h,000h,073h,0feh,070h,003h,000h	; 4419  ...??3.q.p.s.p..
	defb 000h,0c0h,00eh,07fh,0ceh,000h,00eh,03bh,08eh,028h,0cch,0fch,0fch,0cdh,0ddh,0d3h	; 4429  .......;.(......
	defb 03bh,0bbh,08fh,0cfh,0cch,04ch,089h,0cch,0d9h,0c0h,001h,0cfh,0f9h,0c0h,00ch,0ffh	; 4439  ;....L..........
	defb 0ffh,030h,003h,09fh,0f3h,080h,003h,09bh,033h,091h,032h,033h,0f3h,0f1h,0ddh,0dch	; 4449  .0......3.23....
	defb 0bbh,0bbh,033h,0f3h,0f1h,031h,047h,01dh,0c7h,000h,007h,03fh,0e7h,000h,033h,0ffh	; 4459  ..3..1G....?..3.
	defb 0ffh,0cch,000h,0e7h,0fch,0e0h,000h,0e3h,0b8h,0e2h,08ch,08fh,0cfh,0cch,0ddh,0ddh	; 4469  ................
	defb 0bbh,0b8h,0fch,0fch,0c4h,0c8h,09ch,0cdh,09ch,000h,01ch,0ffh,09ch,000h,0cfh,0ffh	; 4479  ................
	defb 0ffh,0f3h,000h,039h,0ffh,038h,000h,039h,0b3h,039h,013h,023h,03fh,03fh,01dh,0ddh	; 4489  ...9.8.9.9.#??..
	defb 0bbh,0b3h,03fh,03fh,013h,014h,071h,0dch,070h,000h,073h,0feh,070h,003h,03fh,0ffh	; 4499  ..??..q.p.s.p.?.
	defb 0ffh,0fch,0c0h,00eh,07fh,0ceh,000h,00eh,03bh,08eh,028h,0c8h,0fch,0fch,0cdh,0ddh	; 44a9  ........;.(.....
	defb 0bbh,08fh,0cfh,0cch,04ch,089h,0cch,0d9h,0c0h,001h,0cfh,0f9h,0c0h,00ch,0ffh,0ffh	; 44b9  ....L...........
	defb 0ffh,0ffh,030h,003h,09fh,0f3h,080h,003h,09bh,033h,091h,032h,033h,0f3h,0f1h,0ddh	; 44c9  ..0......3.23...
	defb 0bbh,033h,0f3h,0f1h,031h,047h,01dh,0c7h,000h,007h,03fh,0e7h,000h,033h,0ffh,0ffh	; 44d9  .3..1G....?..3..
	defb 0ffh,0ffh,0cch,000h,0e7h,0fch,0e0h,000h,0e3h,0b8h,0e2h,08ch,08fh,0cfh,0cch,0ddh	; 44e9  ................
	defb 0b8h,0fch,0fch,0c4h,0c8h,09ch,0cdh,09ch,000h,01ch,0ffh,09ch,000h,0cfh,0ffh,0ffh	; 44f9  ................
	defb 0ffh,0ffh,0f3h,000h,039h,0ffh,038h,000h,039h,0b3h,039h,013h,023h,03fh,03fh,01dh	; 4509  ....9.8.9.9.#??.
	defb 0b3h,03fh,03fh,013h,014h,071h,0dch,070h,000h,073h,0feh,070h,003h,03fh,0ffh,0ffh	; 4519  .??..q.p.s.p.?..
	defb 0ffh,0ffh,0fch,0c0h,00eh,07fh,0ceh,000h,00eh,03bh,08eh,028h,0c8h,0fch,0fch,0cdh	; 4529  .........;.(....
	defb 08fh,0cfh,0cch,04ch,089h,0cch,0d9h,0c0h,001h,0cfh,0f9h,0c0h,00ch,0ffh,0ffh,0ffh	; 4539  ...L............
	defb 0ffh,0ffh,0ffh,030h,003h,09fh,0f3h,080h,003h,09bh,033h,091h,032h,033h,0f3h,0f1h	; 4549  ...0......3.23..
	defb 033h,0f3h,0f1h,031h,047h,01dh,0c7h,000h,007h,03fh,0e7h,000h,033h,0ffh,0ffh,0ffh	; 4559  3..1G....?..3...
	defb 0ffh,0ffh,0ffh,0cch,000h,0e7h,0fch,0e0h,000h,0e3h,0b8h,0e2h,08ch,08fh,0cfh,0cch	; 4569  ................
	defb 0fch,0fch,0c4h,0c8h,09ch,0cdh,09ch,000h,01ch,0ffh,09ch,000h,0cfh,0ffh,0ffh,0ffh	; 4579  ................
	defb 0ffh,0ffh,0ffh,0f3h,000h,039h,0ffh,038h,000h,039h,0b3h,039h,013h,023h,03fh,03fh	; 4589  .....9.8.9.9.#??
	defb 03fh,03fh,013h,001h,071h,0dch,070h,000h,073h,0feh,070h,003h,03fh,0ffh,0ffh,0ffh	; 4599  ??..q.p.s.p.?...
	defb 0ffh,0ffh,0ffh,0fch,0c0h,00eh,07fh,0ceh,000h,00eh,03bh,08eh,080h,0c8h,0fch,0fch	; 45a9  ..........;.....
	defb 049h,004h,000h,01eh,0cch,0d9h,0c0h,001h,0cfh,0f9h,0c0h,00ch,0ffh,0ffh,0ffh,0ffh	; 45b9  I...............
	defb 0ffh,0ffh,0ffh,0ffh,030h,003h,09fh,0f3h,080h,003h,09bh,033h,078h,000h,020h,092h	; 45c9  ....0......3x. .
	defb 0b6h,0dbh,06dh,0afh,01dh,0c7h,000h,007h,03fh,0e7h,000h,033h,0ffh,0ffh,0ffh,0ffh	; 45d9  ..m.....?..3....
	defb 0ffh,0ffh,0ffh,0ffh,0cch,000h,0e7h,0fch,0e0h,000h,0e3h,0b8h,0f5h,0b6h,0dbh,06dh	; 45e9  ...............m
	defb 06dh,0b6h,0dbh,05ch,0cdh,09ch,000h,01ch,0ffh,09ch,000h,0cfh,0ffh,0ffh,0ffh,0ffh	; 45f9  m..\............
	defb 0ffh,0ffh,0ffh,0ffh,0f3h,000h,039h,0ffh,038h,000h,039h,0b3h,03ah,0dbh,06dh,0b6h	; 4609  ......9.8.9.:.m.
	defb 012h,001h,004h,03bh,0dch,070h,000h,073h,0feh,070h,003h,03fh,0ffh,0ffh,0ffh,0ffh	; 4619  ...;.p.s.p.?....
	defb 0ffh,0ffh,0ffh,0ffh,0fch,0c0h,00eh,07fh,0ceh,000h,00eh,03bh,0dch,020h,080h,048h	; 4629  ...........;. .H
	defb 0cch,04ch,08ch,0ddh,0d9h,0c0h,001h,0cfh,0f9h,0c0h,00ch,0ffh,0ffh,0ffh,0ffh,0ffh	; 4639  .L..............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,030h,003h,09fh,0f3h,080h,003h,09bh,0bbh,031h,032h,033h	; 4649  .....0.......123
	defb 0f1h,031h,055h,040h,0c7h,000h,007h,03fh,0e7h,000h,033h,0ffh,0ffh,0ffh,0ffh,0ffh	; 4659  .1U@...?..3.....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0cch,000h,0e7h,0fch,0e0h,000h,0e3h,002h,0aah,08ch,08fh	; 4669  ................
	defb 0c4h,0c8h,0cch,0cdh,09ch,000h,01ch,0ffh,09ch,000h,0cfh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4679  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0f3h,000h,039h,0ffh,038h,000h,039h,0b3h,033h,013h,023h	; 4689  .......9.8.9.3.#
	defb 013h,015h,055h,0c1h,070h,000h,073h,0feh,070h,003h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4699  ..U.p.s.p.?.....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0c0h,00eh,07fh,0ceh,000h,00eh,083h,0aah,0a8h,0c8h	; 46a9  ................
	defb 048h,004h,080h,05eh,0c0h,001h,0cfh,0f9h,0c0h,00ch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 46b9  H..^............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,030h,003h,09fh,0f3h,080h,003h,07ah,001h,020h,012h	; 46c9  ......0.....z. .
	defb 0b6h,0dbh,06dh,0afh,000h,007h,03fh,0e7h,000h,033h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 46d9  ..m...?..3......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0cch,000h,0e7h,0fch,0e0h,000h,0f5h,0b6h,0dbh,06dh	; 46e9  ...............m
	defb 06dh,0b6h,0dbh,05ch,000h,01ch,0ffh,09ch,000h,0cfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 46f9  m..\............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f3h,000h,039h,0ffh,038h,000h,03ah,0dbh,06dh,0b6h	; 4709  ........9.8.:.m.
	defb 090h,001h,004h,0bbh,000h,073h,0feh,070h,003h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4719  .....s.p.?......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0c0h,00eh,07fh,0ceh,000h,0ddh,020h,080h,009h	; 4729  ............. ..
	defb 04dh,04ch,0ddh,0ddh,001h,0cfh,0f9h,0c0h,00ch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4739  ML..............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,030h,003h,09fh,0f3h,080h,0bbh,0bbh,032h,0b2h	; 4749  .......0......2.
	defb 0d4h,0ddh,0ddh,000h,007h,03fh,0e7h,000h,033h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4759  .....?..3.......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0cch,000h,0e7h,0fch,0e0h,000h,0bbh,0bbh,02bh	; 4769  ...............+
	defb 04dh,0cdh,0dch,000h,01ch,0ffh,09ch,000h,0cfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4779  M...............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f3h,000h,039h,0ffh,038h,000h,03bh,0b3h,0b2h	; 4789  .........9.8.;..
	defb 0d4h,0ddh,0d0h,000h,073h,0feh,070h,003h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4799  ....s.p.?.......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0c0h,00eh,07fh,0ceh,000h,00bh,0bbh,02bh	; 47a9  ...............+
	defb 049h,004h,080h,01eh,0cfh,0f9h,0c0h,00ch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 47b9  I...............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,030h,003h,09fh,0f3h,078h,001h,020h,092h	; 47c9  ........0...x. .
	defb 0b6h,0dbh,06dh,0afh,03fh,0e7h,000h,033h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 47d9  ..m.?..3........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0cch,000h,0e7h,0fch,0f5h,0b6h,0dbh,06dh	; 47e9  ...............m
	defb 06dh,0b6h,0dbh,05ch,0ffh,09ch,000h,0cfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 47f9  m..\............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f3h,000h,039h,0ffh,03ah,0dbh,06dh,0b6h	; 4809  ..........9.:.m.
	defb 090h,040h,000h,03bh,0feh,070h,003h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4819  .@.;.p.?........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0c0h,00eh,07fh,0dch,000h,002h,009h	; 4829  ................
	defb 05dh,0c0h,000h,01dh,0f9h,0c0h,00ch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4839  ]...............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,030h,003h,09fh,0b8h,000h,003h,0bah	; 4849  .........0......
	defb 0ddh,000h,000h,022h,0e7h,000h,033h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4859  ..."..3.........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0cch,000h,0e7h,044h,000h,000h,0bbh	; 4869  ............D...
	defb 0dch,000h,000h,0ffh,09ch,000h,0cfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4879  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f3h,000h,039h,0ffh,000h,000h,03bh	; 4889  ...........9...;
	defb 0d0h,000h,003h,0e0h,070h,003h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4899  ....p.?.........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0c0h,00eh,007h,0c0h,000h,00bh	; 48a9  ................
	defb 040h,000h,002h,05eh,0c0h,00ch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 48b9  @..^............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,030h,003h,07ah,040h,000h,002h	; 48c9  ..........0.z@..
	defb 0b6h,0dbh,06dh,0afh,000h,033h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 48d9  ..m..3..........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0cch,000h,0f5h,0b6h,0dbh,06dh	; 48e9  ...............m
	defb 06dh,0b6h,0dbh,05ch,000h,0cfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 48f9  m..\............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f3h,000h,03ah,0dbh,06dh,0b6h	; 4909  ............:.m.
	defb 000h,001h,024h,03bh,003h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4919  ..$;.?..........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0c0h,0dch,024h,080h,000h	; 4929  .............$..
	defb 000h,00fh,0fch,01dh,00fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4939  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0f0h,0b8h,03fh,0f0h,000h	; 4949  .............?..
	defb 000h,03fh,0f0h,000h,03fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4959  .?..?...........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0fch,000h,00fh,0fch,000h	; 4969  ................
	defb 000h,06dh,0a1h,028h,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4979  .m.(............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,014h,085h,0b6h,000h	; 4989  ................
	defb 000h,05bh,062h,054h,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4999  .[bT............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,02ah,046h,0dah,000h	; 49a9  ............*F..
	defb 000h,03fh,0f0h,028h,03fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 49b9  .?.(?...........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0fch,014h,00fh,0fch,000h	; 49c9  ................
	defb 000h,04fh,0fch,000h,00fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 49d9  .O..............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0f0h,000h,03fh,0f2h,000h	; 49e9  .............?..
	defb 000h,053h,0ffh,000h,003h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 49f9  .S...?..........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0c0h,000h,0ffh,0cah,000h	; 4a09  ................
	defb 000h,000h,0ffh,0c0h,000h,0cfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4a19  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f3h,000h,003h,0ffh,028h,000h	; 4a29  ..............(.
	defb 000h,03ah,03fh,0f0h,000h,033h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4a39  .:?..3..........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0cch,000h,00fh,0fch,0a2h,000h	; 4a49  ................
	defb 000h,07dh,04fh,0fch,000h,00ch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4a59  .}O.............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,030h,000h,03fh,0f2h,08eh,000h	; 4a69  ..........0.?...
	defb 003h,07ch,053h,0ffh,000h,003h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4a79  .|S...?.........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0c0h,000h,0ffh,0cah,02eh,000h	; 4a89  ................
	defb 003h,04dh,014h,0ffh,0c0h,000h,0cfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4a99  .M..............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f3h,000h,003h,0ffh,028h,0eeh,000h	; 4aa9  .............(..
	defb 001h,05ch,045h,03fh,0f0h,000h,033h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4ab9  .\E?..3.........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0cch,000h,00fh,0fch,0a2h,0eeh,000h	; 4ac9  ................
	defb 001h,07dh,071h,04fh,0fch,000h,00ch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4ad9  .}qO............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,030h,000h,03fh,0f2h,08eh,0eeh,000h	; 4ae9  .........0.?....
	defb 001h,07ch,074h,053h,0ffh,000h,003h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4af9  .|tS...?........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0c0h,000h,0ffh,0cah,02eh,0eeh,000h	; 4b09  ................
	defb 000h,0b9h,077h,014h,0ffh,0c0h,000h,0cfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4b19  ..w.............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f3h,000h,003h,0ffh,028h,0eeh,0eeh,000h	; 4b29  ............(...
	defb 000h,042h,077h,045h,03fh,0f0h,000h,033h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4b39  .BwE?..3........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0cch,000h,00fh,0fch,0a2h,0eeh,0eeh,000h	; 4b49  ................
	defb 000h,035h,077h,071h,04fh,0fch,000h,00ch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4b59  .5wqO...........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,030h,000h,03fh,0f2h,08eh,0eeh,0eeh,000h	; 4b69  ........0.?.....
	defb 000h,053h,077h,074h,083h,0ffh,000h,003h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4b79  .Swt....?.......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0c0h,000h,0ffh,0cah,02eh,0eeh,0eeh,000h	; 4b89  ................
	defb 000h,067h,077h,077h,058h,0ffh,0c0h,000h,0cfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4b99  .gwwX...........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f3h,000h,003h,0ffh,028h,0eeh,0eeh,0eeh,000h	; 4ba9  ...........(....
	defb 000h,077h,077h,076h,036h,03fh,0f0h,000h,033h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4bb9  .wwv6?..3.......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0cch,000h,00fh,0fch,0a2h,0eeh,0eeh,0eeh,000h	; 4bc9  ................
	defb 000h,077h,077h,075h,06dh,08fh,0fch,000h,00ch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4bd9  .wwum...........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,030h,000h,03fh,0f2h,08eh,0eeh,0eeh,0eeh,000h	; 4be9  .......0.?......
	defb 000h,077h,077h,070h,0dbh,003h,0ffh,000h,003h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4bf9  .wwp.....?......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0c0h,000h,0ffh,0cah,02eh,0eeh,0eeh,0eeh,000h	; 4c09  ................
	defb 000h,077h,077h,075h,0b6h,0b4h,0ffh,0c0h,000h,0cfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4c19  .wwu............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f3h,000h,003h,0ffh,028h,0eeh,0eeh,0eeh,0eeh,000h	; 4c29  ..........(.....
	defb 000h,077h,077h,063h,06dh,060h,03fh,0f0h,000h,033h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4c39  .wwcm`?..3......
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0cch,000h,00fh,0fch,0a2h,0eeh,0eeh,0eeh,0eeh,000h	; 4c49  ................
	defb 000h,077h,077h,056h,0dah,040h,00fh,0fch,000h,00ch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4c59  .wwV.@..........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,030h,000h,03fh,0f2h,08eh,0eeh,0eeh,0eeh,0eeh,000h	; 4c69  ......0.?.......
	defb 000h,077h,077h,00dh,0b5h,011h,063h,0ffh,000h,003h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4c79  .ww...c...?.....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0c0h,000h,0ffh,0c1h,02eh,0eeh,0eeh,0eeh,0eeh,000h	; 4c89  ................
	defb 000h,077h,077h,05bh,06ch,080h,058h,0ffh,0c0h,000h,0cfh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4c99  .ww[l.X.........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0f3h,000h,003h,0ffh,01ah,0eeh,0eeh,0eeh,0eeh,0eeh,000h	; 4ca9  ................
	defb 000h,037h,077h,036h,0d9h,006h,0b6h,03fh,0f0h,000h,033h,0ffh,0ffh,0ffh,0ffh,0ffh	; 4cb9  .7w6...?..3.....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0cch,000h,00fh,0fch,06ch,06eh,0eeh,0eeh,0eeh,0ech,000h	; 4cc9  .........ln.....
	defb 000h,007h,077h,04dh,0b2h,086h,06ch,0cfh,0fch,000h,00ch,0ffh,0ffh,0ffh,0ffh,0ffh	; 4cd9  ..wM..l.........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,030h,000h,03fh,0f1h,096h,0aeh,0eeh,0eeh,0eeh,0e0h,000h	; 4ce9  .....0.?........
	defb 000h,003h,077h,023h,065h,00bh,059h,063h,0ffh,000h,003h,03fh,0ffh,0ffh,0ffh,0ffh	; 4cf9  ..w#e.Yc...?....
	defb 0ffh,0ffh,0ffh,0ffh,0fch,0c0h,000h,0ffh,036h,00bh,00eh,0eeh,0eeh,0eeh,0c0h,000h	; 4d09  ........6.......
	defb 000h,000h,077h,054h,093h,05fh,034h,0a0h,0ffh,0c0h,000h,0cfh,0ffh,0ffh,0ffh,0ffh	; 4d19  ..wT._4.........
	defb 0ffh,0ffh,0ffh,0ffh,0f3h,000h,003h,0feh,008h,0e5h,0aeh,0eeh,0eeh,0eeh,000h,000h	; 4d29  ................
	defb 000h,000h,037h,02ah,045h,0a8h,06bh,04eh,03fh,0f0h,000h,033h,0ffh,0ffh,0ffh,0ffh	; 4d39  ..7*E.kN?..3....
	defb 0ffh,0ffh,0ffh,0ffh,0cch,000h,00fh,0fch,035h,092h,0c6h,0eeh,0eeh,0ech,000h,000h	; 4d49  ........5.......
	defb 000h,000h,007h,054h,0f3h,057h,017h,093h,08fh,0fch,000h,00ch,0ffh,0ffh,0ffh,0ffh	; 4d59  ...T.W..........
	defb 0ffh,0ffh,0ffh,0ffh,030h,000h,03fh,0f4h,06ah,079h,06ah,0eeh,0eeh,0e0h,000h,000h	; 4d69  ....0.?.jyj.....
	defb 000h,000h,003h,06ah,0dch,0beh,0cfh,03ch,0a3h,0ffh,000h,003h,03fh,0ffh,0ffh,0ffh	; 4d79  ...j...<....?...
	defb 0ffh,0ffh,0ffh,0fch,0c0h,000h,0ffh,0c4h,076h,0cch,0b0h,0eeh,0eeh,0c0h,000h,000h	; 4d89  ........v.......
	defb 000h,000h,000h,074h,0afh,07fh,0b6h,04fh,058h,0ffh,0c0h,000h,0cfh,0ffh,0ffh,0ffh	; 4d99  ...t...OX.......
	defb 0ffh,0ffh,0ffh,0f3h,000h,003h,0ffh,01ah,0bah,03eh,05ah,0eeh,0eeh,000h,000h,000h	; 4da9  .........>Z.....
	defb 000h,000h,000h,05ah,0d5h,0bfh,0fch,0f2h,0b6h,03fh,0f0h,000h,033h,0ffh,0ffh,0ffh	; 4db9  ...Z.....?..3...
	defb 0ffh,0ffh,0ffh,0cch,000h,00fh,0fch,06ch,05ch,073h,06ch,0eeh,0ech,000h,000h,000h	; 4dc9  .......l\sl.....
	defb 000h,000h,000h,074h,0aah,0b5h,0f9h,03dh,06dh,08fh,0fch,000h,00ch,0ffh,0ffh,0ffh	; 4dd9  ...t...=m.......
	defb 0ffh,0ffh,0ffh,030h,000h,03fh,0f3h,036h,0e1h,00ch,032h,0eeh,0e0h,000h,000h,000h	; 4de9  ...0.?.6..2.....
	defb 000h,000h,000h,07ah,0f5h,0bah,0f4h,0cah,0dbh,043h,0ffh,000h,003h,03fh,0ffh,0ffh	; 4df9  ...z.....C...?..
	defb 0ffh,0ffh,0fch,0c0h,000h,0ffh,0c6h,09ah,0c0h,092h,0c4h,0eeh,0c0h,000h,000h,000h	; 4e09  ................
	defb 000h,000h,000h,06ch,0bah,0b4h,0cbh,035h,0b6h,0b4h,0ffh,0c0h,000h,0cfh,0ffh,0ffh	; 4e19  ...l...5........
	defb 0ffh,0ffh,0f3h,000h,003h,0ffh,013h,02ch,0e2h,049h,02ah,0eeh,000h,000h,000h,000h	; 4e29  .......,.I*.....
	defb 000h,000h,000h,07ah,08fh,0a9h,036h,0cbh,06dh,060h,03fh,0f0h,000h,033h,0ffh,0ffh	; 4e39  ...z..6.m`?..3..
	defb 0ffh,0ffh,0cch,000h,00fh,0fch,068h,0d6h,015h,0b2h,054h,0ech,000h,000h,000h,000h	; 4e49  ......h...T.....
	defb 000h,000h,000h,07ch,0a3h,0b4h,00dh,0b6h,0dbh,04ah,00fh,0fch,000h,00ch,0ffh,0ffh	; 4e59  ...|.....J......
	defb 0ffh,0ffh,030h,000h,03fh,0f1h,0b5h,0e8h,0eah,0cfh,02ah,0e0h,000h,000h,000h,000h	; 4e69  ..0.?.....*.....
	defb 000h,000h,000h,05eh,0a8h,0abh,0c3h,06dh,0b6h,01fh,063h,0ffh,000h,003h,03fh,0ffh	; 4e79  ...^...m..c...?.
	defb 0ffh,0fch,0c0h,000h,0ffh,0c6h,0dah,0f3h,07dh,03bh,056h,0c0h,000h,000h,000h,000h	; 4e89  ........};V.....
	defb 000h,000h,000h,07ch,0aeh,0a7h,0e0h,0dbh,06ch,0bbh,058h,0ffh,0c0h,000h,0cfh,0ffh	; 4e99  ...|....l.X.....
	defb 0ffh,0f3h,000h,003h,0ffh,01bh,06dh,06dh,0feh,0f5h,02eh,000h,000h,000h,000h,000h	; 4ea9  ......mm........
	defb 000h,000h,000h,07eh,08ah,09fh,0b4h,036h,0d9h,016h,036h,03fh,0f0h,000h,033h,0ffh	; 4eb9  ...~...6..6?..3.
	defb 0ffh,0cch,000h,00fh,0fch,00dh,0b6h,0bfh,0fdh,0abh,05ah,000h,000h,000h,000h,000h	; 4ec9  ..........Z.....
	defb 000h,000h,000h,06eh,0b2h,0beh,032h,00dh,0b2h,0a7h,06ch,0cfh,0fch,000h,00ch,0ffh	; 4ed9  ...n..2...l.....
	defb 0ffh,030h,000h,03fh,0f2h,0d6h,0dbh,05fh,0adh,055h,02eh,000h,000h,000h,000h,000h	; 4ee9  .0.?..._.U......
	defb 000h,000h,000h,078h,0fch,0b9h,0c5h,043h,069h,00bh,059h,063h,0ffh,000h,003h,000h	; 4ef9  ...x...Ci.Yc....
	defb 000h,0c0h,000h,0ffh,0cah,0e3h,06dh,0a0h,05dh,0afh,05eh,000h,000h,000h,000h,000h	; 4f09  ......m.].^.....
	defb 000h,000h,000h,060h,03eh,087h,012h,030h,092h,05fh,034h,0a0h,0ffh,0c0h,000h,0f4h	; 4f19  ...`>..0._4.....
	defb 02fh,000h,003h,0ffh,028h,0b5h,0b6h,0dbh,02dh,05dh,036h,000h,000h,000h,000h,000h	; 4f29  /...(...-]6.....
	defb 000h,000h,000h,000h,0ceh,0bch,0c5h,054h,04dh,0a8h,06bh,04eh,03fh,0f0h,000h,02bh	; 4f39  .......TM.kN?..+
	defb 0d4h,000h,00fh,0fch,0a2h,098h,0dbh,06ch,095h,0f1h,05eh,000h,000h,000h,000h,000h	; 4f49  .......l..^.....
	defb 000h,000h,000h,000h,0c2h,0b0h,0d2h,022h,0f3h,057h,017h,093h,08fh,0fch,000h,00ah	; 4f59  .......".W......
	defb 050h,000h,03fh,0f2h,08eh,08dh,06dh,0b0h,02dh,0c1h,03eh,000h,000h,000h,000h,000h	; 4f69  P.?...m.-.>.....
	defb 000h,000h,000h,000h,0c0h,0c8h,0c5h,054h,0dch,0beh,0cfh,03ch,0a3h,0ffh,000h,019h	; 4f79  .......T...<....
	defb 098h,000h,0ffh,0cah,02eh,0a6h,036h,0c3h,0d5h,019h,07ah,000h,000h,000h,000h,000h	; 4f89  ......6...z.....
	defb 000h,000h,000h,000h,0c0h,014h,0d2h,022h,0afh,07fh,0b6h,04fh,058h,0ffh,0c0h,01ch	; 4f99  ......."...OX...
	defb 038h,003h,0ffh,028h,0eeh,0a3h,05bh,007h,0e5h,079h,03eh,000h,000h,000h,000h,000h	; 4fa9  8..(..[..y>.....
	defb 000h,000h,000h,000h,0c0h,0cah,0c0h,054h,0d5h,0bfh,0feh,0f2h,0b0h,03fh,0f0h,01fh	; 4fb9  .......T.....?..
	defb 0f8h,00fh,0fch,0a2h,0eeh,0a9h,08ch,0adh,0f9h,051h,07eh,000h,000h,000h,000h,000h	; 4fc9  .........Q~.....
	defb 000h,000h,000h,000h,0c0h,0d4h,0c8h,022h,0aah,0b5h,0f9h,03dh,06bh,04fh,0fch,00fh	; 4fd9  ......."...=kO..
	defb 0f0h,03fh,0f2h,08eh,0eeh,0a8h,0d0h,04ch,07dh,04dh,076h,000h,000h,000h,000h,000h	; 4fe9  .?.....L}Mv.....
	defb 000h,000h,000h,000h,0c0h,0c0h,0d4h,004h,0f5h,0bah,004h,0cah,0c7h,053h,0ffh,017h	; 4ff9  .............S..
	defb 068h,0ffh,0cah,02eh,0eeh,0aah,064h,0abh,09dh,03fh,01eh,000h,000h,000h,000h,000h	; 5009  h.....d..?......

; ----------------------------------------------------------------------
; DATOS colores_de_la_ventana: Uno por caracter, a la manera del Spectrum
;   0x5019..0x5239  (544 bytes)
DATA_colores_de_la_ventana:
	defb 047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,046h,046h	; 5019  GGGGGGGGGGGGGGFF
	defb 046h,046h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h	; 5029  FFGGGGGGGGGGGGGG
	defb 047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,046h,046h,046h	; 5039  GGGGGGGGGGGGGFFF
	defb 046h,046h,046h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h	; 5049  FFFGGGGGGGGGGGGG
	defb 047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,046h,046h,046h,046h,046h	; 5059  GGGGGGGGGGGFFFFF
	defb 046h,046h,046h,046h,046h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h	; 5069  FFFFFGGGGGGGGGGG
	defb 047h,047h,047h,047h,047h,047h,047h,047h,047h,046h,046h,046h,046h,046h,046h,046h	; 5079  GGGGGGGGGFFFFFFF
	defb 046h,046h,046h,046h,046h,046h,046h,047h,047h,047h,047h,047h,047h,047h,047h,047h	; 5089  FFFFFFFGGGGGGGGG
	defb 047h,047h,047h,047h,047h,047h,047h,046h,046h,046h,046h,046h,046h,046h,046h,006h	; 5099  GGGGGGGFFFFFFFF.
	defb 006h,046h,046h,046h,046h,046h,046h,046h,046h,047h,047h,047h,047h,047h,047h,047h	; 50a9  .FFFFFFFFGGGGGGG
	defb 047h,047h,047h,047h,047h,046h,046h,046h,046h,046h,046h,046h,046h,047h,047h,047h	; 50b9  GGGGGFFFFFFFFGGG
	defb 047h,047h,047h,046h,046h,046h,046h,046h,046h,046h,046h,047h,047h,047h,047h,047h	; 50c9  GGGFFFFFFFFGGGGG
	defb 047h,047h,047h,046h,046h,046h,046h,046h,046h,046h,046h,047h,047h,047h,047h,047h	; 50d9  GGGFFFFFFFFGGGGG
	defb 047h,047h,047h,047h,047h,046h,046h,046h,046h,046h,046h,046h,046h,047h,047h,047h	; 50e9  GGGGGFFFFFFFFGGG
	defb 046h,046h,046h,046h,046h,046h,046h,046h,046h,047h,047h,047h,047h,047h,047h,047h	; 50f9  FFFFFFFFFGGGGGGG
	defb 047h,047h,047h,047h,047h,047h,047h,046h,046h,046h,046h,046h,046h,046h,046h,046h	; 5109  GGGGGGGFFFFFFFFF
	defb 046h,046h,046h,046h,046h,046h,046h,047h,047h,047h,047h,047h,047h,047h,047h,047h	; 5119  FFFFFFFGGGGGGGGG
	defb 047h,047h,047h,047h,047h,047h,047h,047h,047h,046h,046h,046h,046h,046h,046h,046h	; 5129  GGGGGGGGGFFFFFFF
	defb 046h,046h,046h,046h,046h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h	; 5139  FFFFFGGGGGGGGGGG
	defb 047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,046h,046h,046h,046h,046h	; 5149  GGGGGGGGGGGFFFFF
	defb 040h,046h,046h,046h,006h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h	; 5159  @FFF.GGGGGGGGGGG
	defb 047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,006h,046h,046h,046h,040h	; 5169  GGGGGGGGGGG.FFF@
	defb 046h,047h,046h,046h,046h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h	; 5179  FGFFFGGGGGGGGGGG
	defb 047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,047h,046h,046h,046h,046h,040h	; 5189  GGGGGGGGGGGFFFF@
	defb 040h,046h,046h,046h,046h,046h,046h,047h,047h,047h,047h,047h,047h,047h,047h,047h	; 5199  @FFFFFFGGGGGGGGG
	defb 047h,047h,047h,047h,047h,047h,047h,047h,047h,046h,046h,046h,046h,046h,046h,040h	; 51a9  GGGGGGGGGFFFFFF@
	defb 040h,046h,046h,046h,046h,047h,046h,046h,046h,047h,047h,047h,047h,047h,047h,047h	; 51b9  @FFFFGFFFGGGGGGG
	defb 047h,047h,047h,047h,047h,047h,047h,046h,046h,046h,046h,046h,046h,046h,046h,040h	; 51c9  GGGGGGGFFFFFFFF@
	defb 040h,040h,046h,006h,047h,047h,047h,047h,046h,046h,046h,047h,047h,047h,047h,047h	; 51d9  @@F.GGGGFFFGGGGG
	defb 047h,047h,047h,047h,047h,046h,046h,046h,047h,047h,046h,046h,046h,046h,040h,040h	; 51e9  GGGGGFFFGGFFFF@@
	defb 040h,040h,040h,006h,047h,047h,006h,046h,046h,047h,046h,046h,046h,047h,047h,047h	; 51f9  @@@.GG.FFGFFFGGG
	defb 047h,047h,047h,046h,046h,046h,046h,047h,047h,047h,006h,046h,040h,040h,040h,040h	; 5209  GGGFFFFGGG.F@@@@
	defb 040h,040h,040h,006h,047h,007h,006h,006h,047h,047h,047h,047h,046h,046h,046h,006h	; 5219  @@@.G...GGGGFFF.
	defb 006h,046h,046h,046h,046h,046h,046h,006h,007h,047h,006h,040h,040h,040h,040h,040h	; 5229  .FFFFFF..G.@@@@@

; ----------------------------------------------------------------------
; DATOS piezas_del_tablero: Once dibujos de 8 por 8: el tablero, sus bordes y
;   las barras de energia
;   0x5239..0x5291  (88 bytes)
DATA_piezas_del_tablero:
	defb 06ah,072h,06ah,072h,06ah,072h,06ah,072h,06ah,072h,03ch,081h,0ffh,000h,0ffh,000h	; 5239  jrjrjrjrjr<.....
	defb 000h,03fh,060h,04fh,057h,05ah,05dh,05bh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h	; 5249  .?`OWZ][........
	defb 000h,0fch,006h,0f2h,0eah,05ah,0bah,0dah,05ah,05ah,05ah,05ah,05ah,05ah,05ah,05ah	; 5259  .....Z..ZZZZZZZZ
	defb 0dah,0bah,05ah,0eah,0f2h,006h,0fch,000h,05bh,05dh,05ah,057h,04fh,060h,03fh,000h	; 5269  ..Z.....[]ZWO`?.
	defb 05ah,05ah,05ah,05ah,05ah,05ah,05ah,05ah,000h,000h,000h,000h,000h,000h,000h,000h	; 5279  ZZZZZZZZ........
	defb 000h,077h,077h,077h,077h,077h,077h,000h	; 5289  .wwwwww.

; ----------------------------------------------------------------------
; DATOS figura_5291: De Lorenzi y Cassi: 3 piezas, con su sitio y su dibujo
;   0x5291..0x52a0  (15 bytes)
DATA_figura_5291:
	defb 02ah,018h,003h,000h,002h,0d3h,024h,005h,000h,06dh,012h,014h,000h,07dh,00fh	; 5291  *.....$..m...}.

; ----------------------------------------------------------------------
; DATOS figura_52A0: De Lorenzi y Cassi: 3 piezas, con su sitio y su dibujo
;   0x52a0..0x52af  (15 bytes)
DATA_figura_52A0:
	defb 02bh,018h,003h,000h,002h,0d3h,024h,014h,000h,003h,010h,005h,000h,06dh,012h	; 52a0  +.....$......m.

; ----------------------------------------------------------------------
; DATOS figura_52AF: De Lorenzi y Cassi: 3 piezas, con su sitio y su dibujo
;   0x52af..0x52be  (15 bytes)
DATA_figura_52AF:
	defb 02ah,018h,003h,000h,002h,0d3h,024h,005h,000h,06dh,012h,013h,000h,08fh,010h	; 52af  *.....$..m.....

; ----------------------------------------------------------------------
; DATOS figura_52BE: De Lorenzi y Cassi: 3 piezas, con su sitio y su dibujo
;   0x52be..0x52cd  (15 bytes)
DATA_figura_52BE:
	defb 02ah,018h,003h,000h,002h,0d3h,024h,005h,000h,06dh,012h,013h,000h,01bh,011h	; 52be  *.....$..m.....

; ----------------------------------------------------------------------
; DATOS figura_52CD: De Lorenzi y Cassi: 3 piezas, con su sitio y su dibujo
;   0x52cd..0x52dc  (15 bytes)
DATA_figura_52CD:
	defb 028h,01ah,003h,000h,008h,0d3h,024h,011h,000h,08fh,010h,004h,002h,02bh,014h	; 52cd  (.....$......+.

; ----------------------------------------------------------------------
; DATOS figura_52DC: De Lorenzi y Cassi: 3 piezas, con su sitio y su dibujo
;   0x52dc..0x52eb  (15 bytes)
DATA_figura_52DC:
	defb 029h,01dh,003h,000h,000h,0d3h,024h,005h,000h,08dh,014h,012h,005h,01bh,011h	; 52dc  ).....$........

; ----------------------------------------------------------------------
; DATOS figura_52EB: De Lorenzi y Cassi: 3 piezas, con su sitio y su dibujo
;   0x52eb..0x52fa  (15 bytes)
DATA_figura_52EB:
	defb 026h,019h,003h,001h,006h,0d3h,024h,003h,001h,031h,013h,012h,000h,0efh,014h	; 52eb  &.....$..1.....

; ----------------------------------------------------------------------
; DATOS figura_52FA: De Lorenzi y Cassi: 3 piezas, con su sitio y su dibujo
;   0x52fa..0x5309  (15 bytes)
DATA_figura_52FA:
	defb 028h,01ah,003h,000h,007h,0d3h,024h,002h,002h,031h,013h,012h,001h,07dh,00fh	; 52fa  (.....$..1...}.

; ----------------------------------------------------------------------
; DATOS suelto_figura_5309: 3 piezas: no la usa nadie
;   0x5309..0x5318  (15 bytes)
DATA_suelto_figura_5309:
	defb 02bh,018h,003h,000h,000h,0d3h,024h,006h,000h,073h,019h,014h,000h,01bh,011h	; 5309  +.....$..s.....

; ----------------------------------------------------------------------
; DATOS suelto_figura_5318: 3 piezas: no la usa nadie
;   0x5318..0x5327  (15 bytes)
DATA_suelto_figura_5318:
	defb 02ah,019h,003h,013h,001h,08fh,010h,000h,002h,0d3h,024h,005h,000h,011h,019h	; 5318  *.........$....

; ----------------------------------------------------------------------
; DATOS figura_5327: De Lorenzi y Cassi: 3 piezas, con su sitio y su dibujo
;   0x5327..0x5336  (15 bytes)
DATA_figura_5327:
	defb 02ah,018h,003h,000h,000h,0d3h,024h,005h,000h,0c7h,016h,013h,000h,01bh,011h	; 5327  *.....$........

; ----------------------------------------------------------------------
; DATOS figura_5336: De Lorenzi y Cassi: 3 piezas, con su sitio y su dibujo
;   0x5336..0x5345  (15 bytes)
DATA_figura_5336:
	defb 029h,019h,003h,000h,005h,0d3h,024h,003h,000h,065h,016h,012h,001h,08fh,010h	; 5336  ).....$..e.....

; ----------------------------------------------------------------------
; DATOS figura_5345: De Lorenzi y Cassi: 3 piezas, con su sitio y su dibujo
;   0x5345..0x5354  (15 bytes)
DATA_figura_5345:
	defb 02dh,019h,003h,002h,001h,0d3h,024h,000h,000h,029h,017h,016h,001h,01bh,011h	; 5345  -.....$..).....

; ----------------------------------------------------------------------
; DATOS figura_5354: De Lorenzi y Cassi: 3 piezas, con su sitio y su dibujo
;   0x5354..0x5363  (15 bytes)
DATA_figura_5354:
	defb 02dh,019h,003h,003h,001h,0d3h,024h,000h,000h,0bbh,017h,016h,001h,08fh,010h	; 5354  -.....$........

; ----------------------------------------------------------------------
; DATOS figura_5363: De Lorenzi y Cassi: 3 piezas, con su sitio y su dibujo
;   0x5363..0x5372  (15 bytes)
DATA_figura_5363:
	defb 02bh,01ah,003h,000h,002h,0d3h,024h,006h,002h,0afh,018h,014h,001h,01bh,011h	; 5363  +.....$........

; ----------------------------------------------------------------------
; DATOS figura_5372: De Lorenzi y Cassi: 3 piezas, con su sitio y su dibujo
;   0x5372..0x5381  (15 bytes)
DATA_figura_5372:
	defb 02ah,01ah,003h,000h,005h,0d3h,024h,013h,001h,08fh,010h,006h,002h,04dh,018h	; 5372  *.....$......M.

; ----------------------------------------------------------------------
; DATOS figura_5381: De Lorenzi y Cassi: 3 piezas, con su sitio y su dibujo
;   0x5381..0x5390  (15 bytes)
DATA_figura_5381:
	defb 02dh,019h,003h,002h,001h,0d3h,024h,016h,001h,003h,010h,000h,000h,099h,013h	; 5381  -.....$........

; ----------------------------------------------------------------------
; DATOS figura_5390: De Lorenzi y Cassi: 3 piezas, con su sitio y su dibujo
;   0x5390..0x539f  (15 bytes)
DATA_figura_5390:
	defb 02ah,01ah,003h,005h,001h,0cfh,012h,000h,002h,015h,025h,014h,002h,07dh,00fh	; 5390  *.........%..}.

; ----------------------------------------------------------------------
; DATOS figura_539F: De Lorenzi y Cassi: 3 piezas, con su sitio y su dibujo
;   0x539f..0x53ae  (15 bytes)
DATA_figura_539F:
	defb 025h,018h,003h,000h,008h,057h,025h,002h,000h,031h,013h,011h,000h,0efh,014h	; 539f  %....W%..1.....

; ----------------------------------------------------------------------
; DATOS figura_53AE: De Lorenzi y Cassi: 3 piezas, con su sitio y su dibujo
;   0x53ae..0x53bd  (15 bytes)
DATA_figura_53AE:
	defb 027h,01ch,003h,013h,000h,069h,015h,004h,003h,0cfh,012h,000h,00ch,057h,025h	; 53ae  '....i.......W%

; ----------------------------------------------------------------------
; DATOS figura_53BD: De Lorenzi y Cassi: 2 piezas, con su sitio y su dibujo
;   0x53bd..0x53c8  (11 bytes)
DATA_figura_53BD:
	defb 010h,020h,002h,000h,000h,0e3h,015h,000h,00ah,087h,033h	; 53bd  . ........3

; ----------------------------------------------------------------------
; DATOS figura_53C8: De Lorenzi y Cassi: 2 piezas, con su sitio y su dibujo
;   0x53c8..0x53d3  (11 bytes)
DATA_figura_53C8:
	defb 010h,020h,002h,000h,000h,0e3h,015h,000h,00ah,0c9h,033h	; 53c8  . ........3

; ----------------------------------------------------------------------
; DATOS figura_53D3: De Lorenzi y Cassi: 2 piezas, con su sitio y su dibujo
;   0x53d3..0x53de  (11 bytes)
DATA_figura_53D3:
	defb 010h,020h,002h,000h,000h,0e3h,015h,000h,00ah,00bh,034h	; 53d3  . ........4

; ----------------------------------------------------------------------
; DATOS figura_53DE: De Lorenzi y Cassi: 3 piezas, con su sitio y su dibujo
;   0x53de..0x53ed  (15 bytes)
DATA_figura_53DE:
	defb 02ch,018h,003h,001h,003h,025h,027h,002h,000h,07bh,022h,017h,000h,0d5h,019h	; 53de  ,....%'..{"....

; ----------------------------------------------------------------------
; DATOS figura_53ED: De Lorenzi y Cassi: 3 piezas, con su sitio y su dibujo
;   0x53ed..0x53fc  (15 bytes)
DATA_figura_53ED:
	defb 02eh,018h,003h,001h,003h,025h,027h,002h,000h,07bh,022h,017h,000h,055h,01ah	; 53ed  .....%'..{"..U.

; ----------------------------------------------------------------------
; DATOS figura_53FC: De Lorenzi y Cassi: 3 piezas, con su sitio y su dibujo
;   0x53fc..0x540b  (15 bytes)
DATA_figura_53FC:
	defb 02eh,018h,003h,001h,003h,025h,027h,017h,000h,0e1h,01ah,002h,000h,07bh,022h	; 53fc  .....%'......{"

; ----------------------------------------------------------------------
; DATOS figura_540B: De Lorenzi y Cassi: 3 piezas, con su sitio y su dibujo
;   0x540b..0x541a  (15 bytes)
DATA_figura_540B:
	defb 02eh,018h,003h,001h,003h,025h,027h,002h,000h,07bh,022h,016h,000h,06dh,01bh	; 540b  .....%'..{"..m.

; ----------------------------------------------------------------------
; DATOS figura_541A: De Lorenzi y Cassi: 3 piezas, con su sitio y su dibujo
;   0x541a..0x5429  (15 bytes)
DATA_figura_541A:
	defb 02eh,018h,003h,000h,007h,025h,027h,008h,001h,027h,01dh,014h,000h,06dh,01bh	; 541a  .....%'..'...m.

; ----------------------------------------------------------------------
; DATOS figura_5429: De Lorenzi y Cassi: 3 piezas, con su sitio y su dibujo
;   0x5429..0x5438  (15 bytes)
DATA_figura_5429:
	defb 02ch,019h,003h,009h,003h,0c5h,01ch,000h,000h,025h,027h,015h,003h,0e1h,01ah	; 5429  ,........%'....

; ----------------------------------------------------------------------
; DATOS figura_5438: De Lorenzi y Cassi: 3 piezas, con su sitio y su dibujo
;   0x5438..0x5447  (15 bytes)
DATA_figura_5438:
	defb 029h,019h,003h,000h,006h,025h,027h,006h,001h,089h,01dh,014h,000h,0d5h,019h	; 5438  )....%'........

; ----------------------------------------------------------------------
; DATOS figura_5447: De Lorenzi y Cassi: 3 piezas, con su sitio y su dibujo
;   0x5447..0x5456  (15 bytes)
DATA_figura_5447:
	defb 02dh,018h,003h,000h,003h,025h,027h,016h,000h,055h,01ah,009h,000h,00dh,023h	; 5447  -....%'..U....#

; ----------------------------------------------------------------------
; DATOS suelto_figura_5456: 3 piezas: no la usa nadie
;   0x5456..0x5465  (15 bytes)
DATA_suelto_figura_5456:
	defb 02dh,019h,003h,002h,000h,00fh,01fh,015h,001h,06dh,01bh,000h,002h,025h,027h	; 5456  -........m...%'

; ----------------------------------------------------------------------
; DATOS suelto_figura_5465: 3 piezas: no la usa nadie
;   0x5465..0x5474  (15 bytes)
DATA_suelto_figura_5465:
	defb 02dh,01bh,003h,016h,001h,0e1h,01ah,002h,003h,0a1h,01fh,000h,005h,025h,027h	; 5465  -............%'

; ----------------------------------------------------------------------
; DATOS figura_5474: De Lorenzi y Cassi: 3 piezas, con su sitio y su dibujo
;   0x5474..0x5483  (15 bytes)
DATA_figura_5474:
	defb 02eh,019h,003h,016h,001h,06dh,01bh,003h,000h,057h,021h,001h,003h,025h,027h	; 5474  .....m...W!..%'

; ----------------------------------------------------------------------
; DATOS figura_5483: De Lorenzi y Cassi: 3 piezas, con su sitio y su dibujo
;   0x5483..0x5492  (15 bytes)
DATA_figura_5483:
	defb 02dh,019h,003h,002h,001h,0e9h,021h,000h,002h,025h,027h,016h,000h,0e1h,01ah	; 5483  -.....!..%'....

; ----------------------------------------------------------------------
; DATOS figura_5492: De Lorenzi y Cassi: 3 piezas, con su sitio y su dibujo
;   0x5492..0x54a1  (15 bytes)
DATA_figura_5492:
	defb 02dh,01ah,003h,000h,003h,025h,027h,003h,000h,0ebh,01dh,015h,001h,06dh,01bh	; 5492  -....%'......m.

; ----------------------------------------------------------------------
; DATOS figura_54A1: De Lorenzi y Cassi: 3 piezas, con su sitio y su dibujo
;   0x54a1..0x54b0  (15 bytes)
DATA_figura_54A1:
	defb 02dh,01ah,003h,016h,001h,0e1h,01ah,000h,002h,025h,027h,001h,002h,07dh,01eh	; 54a1  -........%'..}.

; ----------------------------------------------------------------------
; DATOS figura_54B0: De Lorenzi y Cassi: 3 piezas, con su sitio y su dibujo
;   0x54b0..0x54bf  (15 bytes)
DATA_figura_54B0:
	defb 02dh,018h,003h,015h,000h,06dh,01bh,000h,002h,025h,027h,001h,000h,033h,020h	; 54b0  -....m...%'..3 

; ----------------------------------------------------------------------
; DATOS figura_54BF: De Lorenzi y Cassi: 3 piezas, con su sitio y su dibujo
;   0x54bf..0x54ce  (15 bytes)
DATA_figura_54BF:
	defb 02eh,019h,003h,017h,000h,0e1h,01ah,002h,001h,0c5h,020h,001h,002h,025h,027h	; 54bf  .......... ..%'

; ----------------------------------------------------------------------
; DATOS figura_54CE: De Lorenzi y Cassi: 3 piezas, con su sitio y su dibujo
;   0x54ce..0x54dd  (15 bytes)
DATA_figura_54CE:
	defb 02eh,018h,003h,00ah,000h,00dh,023h,000h,003h,067h,027h,017h,000h,055h,01ah	; 54ce  ......#..g'..U.

; ----------------------------------------------------------------------
; DATOS figura_54DD: De Lorenzi y Cassi: 3 piezas, con su sitio y su dibujo
;   0x54dd..0x54ec  (15 bytes)
DATA_figura_54DD:
	defb 02ah,018h,003h,000h,007h,0a9h,027h,015h,000h,0d5h,019h,007h,000h,089h,01dh	; 54dd  *.....'........

; ----------------------------------------------------------------------
; DATOS figura_54EC: De Lorenzi y Cassi: 2 piezas, con su sitio y su dibujo
;   0x54ec..0x54f7  (11 bytes)
DATA_figura_54EC:
	defb 023h,019h,002h,000h,008h,0a9h,027h,009h,001h,06fh,023h	; 54ec  #.....'..o#

; ----------------------------------------------------------------------
; DATOS figura_54F7: Jacobsen y Whitaker: 4 piezas, con su sitio y su dibujo
;   0x54f7..0x550a  (19 bytes)
DATA_figura_54F7:
	defb 02ah,018h,004h,000h,002h,099h,025h,005h,000h,06dh,012h,014h,000h,07dh,00fh,014h	; 54f7  *.....%..m...}..
	defb 000h,045h,03ah	; 5507

; ----------------------------------------------------------------------
; DATOS figura_550A: Jacobsen y Whitaker: 4 piezas, con su sitio y su dibujo
;   0x550a..0x551d  (19 bytes)
DATA_figura_550A:
	defb 02bh,018h,004h,000h,002h,099h,025h,014h,000h,003h,010h,014h,000h,077h,03ah,005h	; 550a  +.....%......w:.
	defb 000h,06dh,012h	; 551a

; ----------------------------------------------------------------------
; DATOS figura_551D: Jacobsen y Whitaker: 4 piezas, con su sitio y su dibujo
;   0x551d..0x5530  (19 bytes)
DATA_figura_551D:
	defb 02ah,018h,004h,000h,002h,099h,025h,005h,000h,06dh,012h,013h,000h,08fh,010h,013h	; 551d  *.....%..m......
	defb 000h,0a9h,03ah	; 552d

; ----------------------------------------------------------------------
; DATOS figura_5530: Jacobsen y Whitaker: 4 piezas, con su sitio y su dibujo
;   0x5530..0x5543  (19 bytes)
DATA_figura_5530:
	defb 02ah,018h,004h,000h,002h,099h,025h,005h,000h,06dh,012h,013h,000h,01bh,011h,013h	; 5530  *.....%..m......
	defb 000h,0dbh,03ah	; 5540

; ----------------------------------------------------------------------
; DATOS figura_5543: Jacobsen y Whitaker: 4 piezas, con su sitio y su dibujo
;   0x5543..0x5556  (19 bytes)
DATA_figura_5543:
	defb 028h,01ah,004h,000h,008h,099h,025h,011h,000h,08fh,010h,011h,000h,0a9h,03ah,004h	; 5543  (.....%.......:.
	defb 002h,02bh,014h	; 5553

; ----------------------------------------------------------------------
; DATOS figura_5556: Jacobsen y Whitaker: 4 piezas, con su sitio y su dibujo
;   0x5556..0x5569  (19 bytes)
DATA_figura_5556:
	defb 029h,01dh,004h,000h,000h,099h,025h,005h,000h,08dh,014h,012h,005h,01bh,011h,012h	; 5556  ).....%.........
	defb 005h,0dbh,03ah	; 5566

; ----------------------------------------------------------------------
; DATOS figura_5569: Jacobsen y Whitaker: 4 piezas, con su sitio y su dibujo
;   0x5569..0x557c  (19 bytes)
DATA_figura_5569:
	defb 026h,019h,004h,001h,006h,099h,025h,003h,001h,031h,013h,012h,000h,0efh,014h,012h	; 5569  &.....%..1......
	defb 000h,00dh,03bh	; 5579

; ----------------------------------------------------------------------
; DATOS figura_557C: Jacobsen y Whitaker: 4 piezas, con su sitio y su dibujo
;   0x557c..0x558f  (19 bytes)
DATA_figura_557C:
	defb 028h,01ah,004h,000h,007h,099h,025h,002h,002h,031h,013h,012h,001h,07dh,00fh,012h	; 557c  (.....%..1...}..
	defb 001h,045h,03ah	; 558c

; ----------------------------------------------------------------------
; DATOS suelto_figura_558F: 4 piezas: no la usa nadie
;   0x558f..0x55a2  (19 bytes)
DATA_suelto_figura_558F:
	defb 02bh,018h,004h,000h,000h,099h,025h,006h,000h,073h,019h,014h,000h,01bh,011h,014h	; 558f  +.....%..s......
	defb 000h,0dbh,03ah	; 559f

; ----------------------------------------------------------------------
; DATOS suelto_figura_55A2: 4 piezas: no la usa nadie
;   0x55a2..0x55b5  (19 bytes)
DATA_suelto_figura_55A2:
	defb 02ah,019h,004h,013h,001h,08fh,010h,013h,001h,0a9h,03ah,000h,002h,099h,025h,005h	; 55a2  *.........:...%.
	defb 000h,011h,019h	; 55b2

; ----------------------------------------------------------------------
; DATOS figura_55B5: Jacobsen y Whitaker: 4 piezas, con su sitio y su dibujo
;   0x55b5..0x55c8  (19 bytes)
DATA_figura_55B5:
	defb 02ah,018h,004h,000h,000h,099h,025h,005h,000h,0c7h,016h,013h,000h,01bh,011h,013h	; 55b5  *.....%.........
	defb 000h,0dbh,03ah	; 55c5

; ----------------------------------------------------------------------
; DATOS figura_55C8: Jacobsen y Whitaker: 4 piezas, con su sitio y su dibujo
;   0x55c8..0x55db  (19 bytes)
DATA_figura_55C8:
	defb 029h,019h,004h,000h,005h,099h,025h,003h,000h,065h,016h,012h,001h,08fh,010h,012h	; 55c8  ).....%..e......
	defb 001h,0a9h,03ah	; 55d8

; ----------------------------------------------------------------------
; DATOS figura_55DB: Jacobsen y Whitaker: 4 piezas, con su sitio y su dibujo
;   0x55db..0x55ee  (19 bytes)
DATA_figura_55DB:
	defb 02dh,019h,004h,002h,001h,099h,025h,000h,000h,029h,017h,016h,001h,01bh,011h,016h	; 55db  -.....%..)......
	defb 001h,0dbh,03ah	; 55eb

; ----------------------------------------------------------------------
; DATOS figura_55EE: Jacobsen y Whitaker: 4 piezas, con su sitio y su dibujo
;   0x55ee..0x5601  (19 bytes)
DATA_figura_55EE:
	defb 02dh,019h,004h,003h,001h,099h,025h,000h,000h,0bbh,017h,016h,001h,08fh,010h,016h	; 55ee  -.....%.........
	defb 001h,0a9h,03ah	; 55fe

; ----------------------------------------------------------------------
; DATOS figura_5601: Jacobsen y Whitaker: 4 piezas, con su sitio y su dibujo
;   0x5601..0x5614  (19 bytes)
DATA_figura_5601:
	defb 02bh,01ah,004h,000h,002h,099h,025h,006h,002h,0afh,018h,014h,001h,01bh,011h,014h	; 5601  +.....%.........
	defb 001h,0dbh,03ah	; 5611

; ----------------------------------------------------------------------
; DATOS figura_5614: Jacobsen y Whitaker: 4 piezas, con su sitio y su dibujo
;   0x5614..0x5627  (19 bytes)
DATA_figura_5614:
	defb 02ah,01ah,004h,000h,005h,099h,025h,013h,001h,08fh,010h,013h,001h,0a9h,03ah,006h	; 5614  *.....%.......:.
	defb 002h,04dh,018h	; 5624

; ----------------------------------------------------------------------
; DATOS figura_5627: Jacobsen y Whitaker: 4 piezas, con su sitio y su dibujo
;   0x5627..0x563a  (19 bytes)
DATA_figura_5627:
	defb 02dh,019h,004h,002h,001h,099h,025h,016h,001h,003h,010h,016h,001h,077h,03ah,000h	; 5627  -.....%......w:.
	defb 000h,099h,013h	; 5637

; ----------------------------------------------------------------------
; DATOS figura_563A: Jacobsen y Whitaker: 4 piezas, con su sitio y su dibujo
;   0x563a..0x564d  (19 bytes)
DATA_figura_563A:
	defb 02ah,01ah,004h,005h,001h,0cfh,012h,000h,002h,0dbh,025h,014h,002h,07dh,00fh,014h	; 563a  *.........%..}..
	defb 002h,045h,03ah	; 564a

; ----------------------------------------------------------------------
; DATOS figura_564D: Jacobsen y Whitaker: 4 piezas, con su sitio y su dibujo
;   0x564d..0x5660  (19 bytes)
DATA_figura_564D:
	defb 025h,018h,004h,000h,008h,01dh,026h,002h,000h,031h,013h,011h,000h,0efh,014h,011h	; 564d  %.....&..1......
	defb 000h,00dh,03bh	; 565d

; ----------------------------------------------------------------------
; DATOS figura_5660: Jacobsen y Whitaker: 4 piezas, con su sitio y su dibujo
;   0x5660..0x5673  (19 bytes)
DATA_figura_5660:
	defb 027h,01ch,004h,013h,000h,069h,015h,004h,003h,0cfh,012h,000h,00ch,01dh,026h,012h	; 5660  '....i........&.
	defb 000h,03fh,03bh	; 5670

; ----------------------------------------------------------------------
; DATOS figura_5673: Jacobsen y Whitaker: 3 piezas, con su sitio y su dibujo
;   0x5673..0x5682  (15 bytes)
DATA_figura_5673:
	defb 010h,020h,003h,000h,000h,0e3h,015h,000h,000h,0b1h,028h,000h,00ah,087h,033h	; 5673  . ........(...3

; ----------------------------------------------------------------------
; DATOS figura_5682: Jacobsen y Whitaker: 3 piezas, con su sitio y su dibujo
;   0x5682..0x5691  (15 bytes)
DATA_figura_5682:
	defb 010h,020h,003h,000h,000h,0e3h,015h,000h,000h,0b1h,028h,000h,00ah,0c9h,033h	; 5682  . ........(...3

; ----------------------------------------------------------------------
; DATOS figura_5691: Jacobsen y Whitaker: 3 piezas, con su sitio y su dibujo
;   0x5691..0x56a0  (15 bytes)
DATA_figura_5691:
	defb 010h,020h,003h,000h,000h,0e3h,015h,000h,000h,0b1h,028h,000h,00ah,00bh,034h	; 5691  . ........(...4

; ----------------------------------------------------------------------
; DATOS figura_56A0: Jacobsen y Whitaker: 4 piezas, con su sitio y su dibujo
;   0x56a0..0x56b3  (19 bytes)
DATA_figura_56A0:
	defb 02ch,018h,004h,001h,003h,0ebh,027h,002h,000h,07bh,022h,017h,000h,0d5h,019h,017h	; 56a0  ,.....'..{".....
	defb 000h,071h,03bh	; 56b0

; ----------------------------------------------------------------------
; DATOS figura_56B3: Jacobsen y Whitaker: 4 piezas, con su sitio y su dibujo
;   0x56b3..0x56c6  (19 bytes)
DATA_figura_56B3:
	defb 02eh,018h,004h,001h,003h,0ebh,027h,002h,000h,07bh,022h,017h,000h,055h,01ah,017h	; 56b3  ......'..{"..U..
	defb 000h,0a3h,03bh	; 56c3

; ----------------------------------------------------------------------
; DATOS figura_56C6: Jacobsen y Whitaker: 4 piezas, con su sitio y su dibujo
;   0x56c6..0x56d9  (19 bytes)
DATA_figura_56C6:
	defb 02eh,018h,004h,001h,003h,0ebh,027h,017h,000h,0e1h,01ah,017h,000h,0d5h,03bh,002h	; 56c6  ......'.......;.
	defb 000h,07bh,022h	; 56d6

; ----------------------------------------------------------------------
; DATOS figura_56D9: Jacobsen y Whitaker: 4 piezas, con su sitio y su dibujo
;   0x56d9..0x56ec  (19 bytes)
DATA_figura_56D9:
	defb 02eh,018h,004h,001h,003h,0ebh,027h,002h,000h,07bh,022h,016h,000h,06dh,01bh,016h	; 56d9  ......'..{"..m..
	defb 000h,007h,03ch	; 56e9

; ----------------------------------------------------------------------
; DATOS figura_56EC: Jacobsen y Whitaker: 4 piezas, con su sitio y su dibujo
;   0x56ec..0x56ff  (19 bytes)
DATA_figura_56EC:
	defb 02ch,019h,004h,000h,007h,0ebh,027h,008h,001h,027h,01dh,014h,000h,06dh,01bh,014h	; 56ec  ,.....'..'...m..
	defb 000h,007h,03ch	; 56fc

; ----------------------------------------------------------------------
; DATOS figura_56FF: Jacobsen y Whitaker: 4 piezas, con su sitio y su dibujo
;   0x56ff..0x5712  (19 bytes)
DATA_figura_56FF:
	defb 02ch,01bh,004h,009h,003h,0c5h,01ch,000h,000h,0ebh,027h,015h,003h,0e1h,01ah,015h	; 56ff  ,.........'.....
	defb 003h,0d5h,03bh	; 570f

; ----------------------------------------------------------------------
; DATOS figura_5712: Jacobsen y Whitaker: 4 piezas, con su sitio y su dibujo
;   0x5712..0x5725  (19 bytes)
DATA_figura_5712:
	defb 029h,019h,004h,000h,006h,0ebh,027h,006h,001h,089h,01dh,014h,000h,0d5h,019h,014h	; 5712  ).....'.........
	defb 000h,071h,03bh	; 5722

; ----------------------------------------------------------------------
; DATOS figura_5725: Jacobsen y Whitaker: 4 piezas, con su sitio y su dibujo
;   0x5725..0x5738  (19 bytes)
DATA_figura_5725:
	defb 02dh,018h,004h,000h,003h,0ebh,027h,016h,000h,055h,01ah,016h,000h,0a3h,03bh,009h	; 5725  -.....'..U....;.
	defb 000h,00dh,023h	; 5735

; ----------------------------------------------------------------------
; DATOS suelto_figura_5738: 4 piezas: no la usa nadie
;   0x5738..0x574b  (19 bytes)
DATA_suelto_figura_5738:
	defb 02dh,019h,004h,002h,000h,00fh,01fh,015h,001h,06dh,01bh,015h,001h,007h,03ch,000h	; 5738  -........m....<.
	defb 002h,0ebh,027h	; 5748

; ----------------------------------------------------------------------
; DATOS suelto_figura_574B: 4 piezas: no la usa nadie
;   0x574b..0x575e  (19 bytes)
DATA_suelto_figura_574B:
	defb 02dh,01bh,004h,016h,001h,0e1h,01ah,016h,001h,0d5h,03bh,002h,003h,0a1h,01fh,000h	; 574b  -.........;.....
	defb 005h,0ebh,027h	; 575b

; ----------------------------------------------------------------------
; DATOS figura_575E: Jacobsen y Whitaker: 4 piezas, con su sitio y su dibujo
;   0x575e..0x5771  (19 bytes)
DATA_figura_575E:
	defb 02eh,019h,004h,016h,001h,06dh,01bh,016h,001h,007h,03ch,003h,000h,057h,021h,001h	; 575e  .....m....<..W!.
	defb 003h,0ebh,027h	; 576e

; ----------------------------------------------------------------------
; DATOS figura_5771: Jacobsen y Whitaker: 4 piezas, con su sitio y su dibujo
;   0x5771..0x5784  (19 bytes)
DATA_figura_5771:
	defb 02dh,019h,004h,002h,001h,0e9h,021h,000h,002h,0ebh,027h,016h,000h,0e1h,01ah,016h	; 5771  -.....!...'.....
	defb 000h,0d5h,03bh	; 5781

; ----------------------------------------------------------------------
; DATOS figura_5784: Jacobsen y Whitaker: 4 piezas, con su sitio y su dibujo
;   0x5784..0x5797  (19 bytes)
DATA_figura_5784:
	defb 02dh,01ah,004h,000h,003h,0ebh,027h,003h,000h,0ebh,01dh,015h,001h,06dh,01bh,015h	; 5784  -.....'......m..
	defb 001h,007h,03ch	; 5794

; ----------------------------------------------------------------------
; DATOS figura_5797: Jacobsen y Whitaker: 4 piezas, con su sitio y su dibujo
;   0x5797..0x57aa  (19 bytes)
DATA_figura_5797:
	defb 02dh,01ah,004h,016h,001h,0e1h,01ah,016h,001h,0a9h,03ah,000h,002h,0ebh,027h,001h	; 5797  -.........:...'.
	defb 002h,07dh,01eh	; 57a7

; ----------------------------------------------------------------------
; DATOS figura_57AA: Jacobsen y Whitaker: 4 piezas, con su sitio y su dibujo
;   0x57aa..0x57bd  (19 bytes)
DATA_figura_57AA:
	defb 02dh,018h,004h,015h,000h,06dh,01bh,015h,000h,007h,03ch,000h,002h,0ebh,027h,001h	; 57aa  -....m....<...'.
	defb 000h,033h,020h	; 57ba

; ----------------------------------------------------------------------
; DATOS figura_57BD: Jacobsen y Whitaker: 4 piezas, con su sitio y su dibujo
;   0x57bd..0x57d0  (19 bytes)
DATA_figura_57BD:
	defb 02eh,019h,004h,017h,000h,0e1h,01ah,016h,000h,0d5h,03bh,002h,001h,0c5h,020h,001h	; 57bd  ..........;... .
	defb 002h,0ebh,027h	; 57cd

; ----------------------------------------------------------------------
; DATOS figura_57D0: Jacobsen y Whitaker: 4 piezas, con su sitio y su dibujo
;   0x57d0..0x57e3  (19 bytes)
DATA_figura_57D0:
	defb 02eh,018h,004h,00ah,000h,00dh,023h,000h,003h,02dh,028h,017h,000h,055h,01ah,017h	; 57d0  ......#..-(..U..
	defb 000h,0a3h,03bh	; 57e0

; ----------------------------------------------------------------------
; DATOS figura_57E3: Jacobsen y Whitaker: 4 piezas, con su sitio y su dibujo
;   0x57e3..0x57f6  (19 bytes)
DATA_figura_57E3:
	defb 02ah,018h,004h,000h,007h,06fh,028h,015h,000h,0d5h,019h,015h,000h,071h,03bh,007h	; 57e3  *....o(......q;.
	defb 000h,089h,01dh	; 57f3

; ----------------------------------------------------------------------
; DATOS figura_57F6: Jacobsen y Whitaker: 3 piezas, con su sitio y su dibujo
;   0x57f6..0x5805  (15 bytes)
DATA_figura_57F6:
	defb 023h,019h,003h,000h,008h,06fh,028h,009h,001h,06fh,023h,009h,001h,039h,03ch	; 57f6  #....o(..o#..9<

; ----------------------------------------------------------------------
; DATOS figura_5805: el sparring: 4 piezas, con su sitio y su dibujo
;   0x5805..0x5818  (19 bytes)
DATA_figura_5805:
	defb 02ah,018h,004h,000h,002h,0d9h,029h,005h,000h,06dh,012h,014h,000h,07dh,00fh,014h	; 5805  *.....)..m...}..
	defb 000h,045h,03ah	; 5815

; ----------------------------------------------------------------------
; DATOS figura_5818: el sparring: 4 piezas, con su sitio y su dibujo
;   0x5818..0x582b  (19 bytes)
DATA_figura_5818:
	defb 02bh,018h,004h,000h,002h,0d9h,029h,014h,000h,003h,010h,014h,000h,077h,03ah,005h	; 5818  +.....)......w:.
	defb 000h,06dh,012h	; 5828

; ----------------------------------------------------------------------
; DATOS figura_582B: el sparring: 4 piezas, con su sitio y su dibujo
;   0x582b..0x583e  (19 bytes)
DATA_figura_582B:
	defb 02ah,018h,004h,000h,002h,0d9h,029h,005h,000h,06dh,012h,013h,000h,08fh,010h,013h	; 582b  *.....)..m......
	defb 000h,0a9h,03ah	; 583b

; ----------------------------------------------------------------------
; DATOS figura_583E: el sparring: 4 piezas, con su sitio y su dibujo
;   0x583e..0x5851  (19 bytes)
DATA_figura_583E:
	defb 02ah,018h,004h,000h,002h,0d9h,029h,005h,000h,06dh,012h,013h,000h,01bh,011h,013h	; 583e  *.....)..m......
	defb 000h,0dbh,03ah	; 584e

; ----------------------------------------------------------------------
; DATOS figura_5851: el sparring: 4 piezas, con su sitio y su dibujo
;   0x5851..0x5864  (19 bytes)
DATA_figura_5851:
	defb 028h,01ah,004h,000h,008h,0d9h,029h,011h,000h,08fh,010h,011h,000h,0a9h,03ah,004h	; 5851  (.....).......:.
	defb 002h,02bh,014h	; 5861

; ----------------------------------------------------------------------
; DATOS figura_5864: el sparring: 4 piezas, con su sitio y su dibujo
;   0x5864..0x5877  (19 bytes)
DATA_figura_5864:
	defb 029h,01dh,004h,000h,000h,0d9h,029h,005h,000h,08dh,014h,012h,005h,01bh,011h,012h	; 5864  ).....).........
	defb 005h,0dbh,03ah	; 5874

; ----------------------------------------------------------------------
; DATOS figura_5877: el sparring: 4 piezas, con su sitio y su dibujo
;   0x5877..0x588a  (19 bytes)
DATA_figura_5877:
	defb 026h,019h,004h,001h,006h,0d9h,029h,003h,001h,031h,013h,012h,000h,0efh,014h,012h	; 5877  &.....)..1......
	defb 000h,00dh,03bh	; 5887

; ----------------------------------------------------------------------
; DATOS figura_588A: el sparring: 4 piezas, con su sitio y su dibujo
;   0x588a..0x589d  (19 bytes)
DATA_figura_588A:
	defb 028h,01ah,004h,000h,007h,0d9h,029h,002h,002h,031h,013h,012h,001h,07dh,00fh,012h	; 588a  (.....)..1...}..
	defb 001h,045h,03ah	; 589a

; ----------------------------------------------------------------------
; DATOS suelto_figura_589D: 4 piezas: no la usa nadie
;   0x589d..0x58b0  (19 bytes)
DATA_suelto_figura_589D:
	defb 02bh,018h,004h,000h,000h,0d9h,029h,006h,000h,073h,019h,014h,000h,01bh,011h,014h	; 589d  +.....)..s......
	defb 000h,0dbh,03ah	; 58ad

; ----------------------------------------------------------------------
; DATOS suelto_figura_58B0: 4 piezas: no la usa nadie
;   0x58b0..0x58c3  (19 bytes)
DATA_suelto_figura_58B0:
	defb 02ah,019h,004h,013h,001h,08fh,010h,013h,001h,0a9h,03ah,000h,002h,0d9h,029h,005h	; 58b0  *.........:...).
	defb 000h,011h,019h	; 58c0

; ----------------------------------------------------------------------
; DATOS figura_58C3: el sparring: 4 piezas, con su sitio y su dibujo
;   0x58c3..0x58d6  (19 bytes)
DATA_figura_58C3:
	defb 02ah,018h,004h,000h,000h,0d9h,029h,005h,000h,0c7h,016h,013h,000h,01bh,011h,013h	; 58c3  *.....).........
	defb 000h,0dbh,03ah	; 58d3

; ----------------------------------------------------------------------
; DATOS figura_58D6: el sparring: 4 piezas, con su sitio y su dibujo
;   0x58d6..0x58e9  (19 bytes)
DATA_figura_58D6:
	defb 029h,019h,004h,000h,005h,0d9h,029h,003h,000h,065h,016h,012h,001h,08fh,010h,012h	; 58d6  ).....)..e......
	defb 001h,0a9h,03ah	; 58e6

; ----------------------------------------------------------------------
; DATOS figura_58E9: el sparring: 4 piezas, con su sitio y su dibujo
;   0x58e9..0x58fc  (19 bytes)
DATA_figura_58E9:
	defb 02dh,019h,004h,002h,001h,0d9h,029h,000h,000h,029h,017h,016h,001h,01bh,011h,016h	; 58e9  -.....)..)......
	defb 001h,0dbh,03ah	; 58f9

; ----------------------------------------------------------------------
; DATOS figura_58FC: el sparring: 4 piezas, con su sitio y su dibujo
;   0x58fc..0x590f  (19 bytes)
DATA_figura_58FC:
	defb 02dh,019h,004h,003h,001h,0d9h,029h,000h,000h,0bbh,017h,016h,001h,08fh,010h,016h	; 58fc  -.....).........
	defb 001h,0a9h,03ah	; 590c

; ----------------------------------------------------------------------
; DATOS figura_590F: el sparring: 4 piezas, con su sitio y su dibujo
;   0x590f..0x5922  (19 bytes)
DATA_figura_590F:
	defb 02bh,01ah,004h,000h,002h,0d9h,029h,006h,002h,0afh,018h,014h,001h,01bh,011h,014h	; 590f  +.....).........
	defb 001h,0dbh,03ah	; 591f

; ----------------------------------------------------------------------
; DATOS figura_5922: el sparring: 4 piezas, con su sitio y su dibujo
;   0x5922..0x5935  (19 bytes)
DATA_figura_5922:
	defb 02ah,01ah,004h,000h,005h,0d9h,029h,013h,001h,08fh,010h,013h,001h,0a9h,03ah,006h	; 5922  *.....).......:.
	defb 002h,04dh,018h	; 5932

; ----------------------------------------------------------------------
; DATOS figura_5935: el sparring: 4 piezas, con su sitio y su dibujo
;   0x5935..0x5948  (19 bytes)
DATA_figura_5935:
	defb 02dh,019h,004h,002h,001h,0d9h,029h,016h,001h,003h,010h,016h,001h,077h,03ah,000h	; 5935  -.....)......w:.
	defb 000h,099h,013h	; 5945

; ----------------------------------------------------------------------
; DATOS figura_5948: el sparring: 4 piezas, con su sitio y su dibujo
;   0x5948..0x595b  (19 bytes)
DATA_figura_5948:
	defb 02ah,01ah,004h,005h,001h,0cfh,012h,000h,002h,05dh,02ah,014h,002h,07dh,00fh,014h	; 5948  *........]*..}..
	defb 002h,045h,03ah	; 5958

; ----------------------------------------------------------------------
; DATOS figura_595B: el sparring: 4 piezas, con su sitio y su dibujo
;   0x595b..0x596e  (19 bytes)
DATA_figura_595B:
	defb 025h,018h,004h,000h,008h,01bh,02ah,002h,000h,031h,013h,011h,000h,0efh,014h,011h	; 595b  %.....*..1......
	defb 000h,00dh,03bh	; 596b

; ----------------------------------------------------------------------
; DATOS figura_596E: el sparring: 4 piezas, con su sitio y su dibujo
;   0x596e..0x5981  (19 bytes)
DATA_figura_596E:
	defb 027h,01ch,004h,013h,000h,069h,015h,004h,003h,0cfh,012h,000h,00ch,01bh,02ah,012h	; 596e  '....i........*.
	defb 000h,03fh,03bh	; 597e

; ----------------------------------------------------------------------
; DATOS figura_5981: el sparring: 3 piezas, con su sitio y su dibujo
;   0x5981..0x5990  (15 bytes)
DATA_figura_5981:
	defb 010h,020h,003h,000h,000h,0e3h,015h,000h,000h,08dh,02ch,000h,00ah,087h,033h	; 5981  . ........,...3

; ----------------------------------------------------------------------
; DATOS figura_5990: el sparring: 3 piezas, con su sitio y su dibujo
;   0x5990..0x599f  (15 bytes)
DATA_figura_5990:
	defb 010h,020h,003h,000h,000h,0e3h,015h,000h,000h,08dh,02ch,000h,00ah,0c9h,033h	; 5990  . ........,...3

; ----------------------------------------------------------------------
; DATOS figura_599F: el sparring: 3 piezas, con su sitio y su dibujo
;   0x599f..0x59ae  (15 bytes)
DATA_figura_599F:
	defb 010h,020h,003h,000h,000h,0e3h,015h,000h,000h,08dh,02ch,000h,00ah,00bh,034h	; 599f  . ........,...4

; ----------------------------------------------------------------------
; DATOS figura_59AE: el sparring: 4 piezas, con su sitio y su dibujo
;   0x59ae..0x59c1  (19 bytes)
DATA_figura_59AE:
	defb 02ch,018h,004h,001h,003h,0c7h,02bh,002h,000h,07bh,022h,017h,000h,0d5h,019h,017h	; 59ae  ,.....+..{".....
	defb 000h,071h,03bh	; 59be

; ----------------------------------------------------------------------
; DATOS figura_59C1: el sparring: 4 piezas, con su sitio y su dibujo
;   0x59c1..0x59d4  (19 bytes)
DATA_figura_59C1:
	defb 02eh,018h,004h,001h,003h,0c7h,02bh,002h,000h,07bh,022h,017h,000h,055h,01ah,017h	; 59c1  ......+..{"..U..
	defb 000h,0a3h,03bh	; 59d1

; ----------------------------------------------------------------------
; DATOS figura_59D4: el sparring: 4 piezas, con su sitio y su dibujo
;   0x59d4..0x59e7  (19 bytes)
DATA_figura_59D4:
	defb 02eh,018h,004h,001h,003h,0c7h,02bh,017h,000h,0e1h,01ah,017h,000h,0d5h,03bh,002h	; 59d4  ......+.......;.
	defb 000h,07bh,022h	; 59e4

; ----------------------------------------------------------------------
; DATOS figura_59E7: el sparring: 4 piezas, con su sitio y su dibujo
;   0x59e7..0x59fa  (19 bytes)
DATA_figura_59E7:
	defb 02eh,018h,004h,001h,003h,0c7h,02bh,002h,000h,07bh,022h,016h,000h,06dh,01bh,016h	; 59e7  ......+..{"..m..
	defb 000h,007h,03ch	; 59f7

; ----------------------------------------------------------------------
; DATOS figura_59FA: el sparring: 4 piezas, con su sitio y su dibujo
;   0x59fa..0x5a0d  (19 bytes)
DATA_figura_59FA:
	defb 02ch,019h,004h,000h,007h,0c7h,02bh,008h,001h,027h,01dh,014h,000h,06dh,01bh,014h	; 59fa  ,.....+..'...m..
	defb 000h,007h,03ch	; 5a0a

; ----------------------------------------------------------------------
; DATOS figura_5A0D: el sparring: 4 piezas, con su sitio y su dibujo
;   0x5a0d..0x5a20  (19 bytes)
DATA_figura_5A0D:
	defb 02ch,01bh,004h,009h,003h,0c5h,01ch,000h,000h,0c7h,02bh,015h,003h,0e1h,01ah,015h	; 5a0d  ,.........+.....
	defb 003h,0d5h,03bh	; 5a1d

; ----------------------------------------------------------------------
; DATOS figura_5A20: el sparring: 4 piezas, con su sitio y su dibujo
;   0x5a20..0x5a33  (19 bytes)
DATA_figura_5A20:
	defb 029h,019h,004h,000h,006h,0c7h,02bh,006h,001h,089h,01dh,014h,000h,0d5h,019h,014h	; 5a20  ).....+.........
	defb 000h,071h,03bh	; 5a30

; ----------------------------------------------------------------------
; DATOS figura_5A33: el sparring: 4 piezas, con su sitio y su dibujo
;   0x5a33..0x5a46  (19 bytes)
DATA_figura_5A33:
	defb 02dh,018h,004h,000h,003h,0c7h,02bh,016h,000h,055h,01ah,016h,000h,0a3h,03bh,009h	; 5a33  -.....+..U....;.
	defb 000h,00dh,023h	; 5a43

; ----------------------------------------------------------------------
; DATOS suelto_figura_5A46: 4 piezas: no la usa nadie
;   0x5a46..0x5a59  (19 bytes)
DATA_suelto_figura_5A46:
	defb 02dh,019h,004h,002h,000h,00fh,01fh,015h,001h,06dh,01bh,015h,001h,007h,03ch,000h	; 5a46  -........m....<.
	defb 002h,0c7h,02bh	; 5a56

; ----------------------------------------------------------------------
; DATOS suelto_figura_5A59: 4 piezas: no la usa nadie
;   0x5a59..0x5a6c  (19 bytes)
DATA_suelto_figura_5A59:
	defb 02dh,01bh,004h,016h,001h,0e1h,01ah,016h,001h,0d5h,03bh,002h,003h,0a1h,01fh,000h	; 5a59  -.........;.....
	defb 005h,0c7h,02bh	; 5a69

; ----------------------------------------------------------------------
; DATOS figura_5A6C: el sparring: 4 piezas, con su sitio y su dibujo
;   0x5a6c..0x5a7f  (19 bytes)
DATA_figura_5A6C:
	defb 02eh,019h,004h,016h,001h,06dh,01bh,016h,001h,007h,03ch,003h,000h,057h,021h,001h	; 5a6c  .....m....<..W!.
	defb 003h,0c7h,02bh	; 5a7c

; ----------------------------------------------------------------------
; DATOS figura_5A7F: el sparring: 4 piezas, con su sitio y su dibujo
;   0x5a7f..0x5a92  (19 bytes)
DATA_figura_5A7F:
	defb 02dh,019h,004h,002h,001h,0e9h,021h,000h,002h,0c7h,02bh,016h,000h,0e1h,01ah,016h	; 5a7f  -.....!...+.....
	defb 000h,0d5h,03bh	; 5a8f

; ----------------------------------------------------------------------
; DATOS figura_5A92: el sparring: 4 piezas, con su sitio y su dibujo
;   0x5a92..0x5aa5  (19 bytes)
DATA_figura_5A92:
	defb 02dh,01ah,004h,000h,003h,0c7h,02bh,003h,000h,0ebh,01dh,015h,001h,06dh,01bh,015h	; 5a92  -.....+......m..
	defb 001h,007h,03ch	; 5aa2

; ----------------------------------------------------------------------
; DATOS figura_5AA5: el sparring: 4 piezas, con su sitio y su dibujo
;   0x5aa5..0x5ab8  (19 bytes)
DATA_figura_5AA5:
	defb 02dh,01ah,004h,016h,001h,0e1h,01ah,016h,001h,0a9h,03ah,000h,002h,0c7h,02bh,001h	; 5aa5  -.........:...+.
	defb 002h,07dh,01eh	; 5ab5

; ----------------------------------------------------------------------
; DATOS figura_5AB8: el sparring: 4 piezas, con su sitio y su dibujo
;   0x5ab8..0x5acb  (19 bytes)
DATA_figura_5AB8:
	defb 02dh,018h,004h,015h,000h,06dh,01bh,015h,000h,007h,03ch,000h,002h,0c7h,02bh,001h	; 5ab8  -....m....<...+.
	defb 000h,033h,020h	; 5ac8

; ----------------------------------------------------------------------
; DATOS figura_5ACB: el sparring: 4 piezas, con su sitio y su dibujo
;   0x5acb..0x5ade  (19 bytes)
DATA_figura_5ACB:
	defb 02eh,019h,004h,017h,000h,0e1h,01ah,016h,000h,0d5h,03bh,002h,001h,0c5h,020h,001h	; 5acb  ..........;... .
	defb 002h,0c7h,02bh	; 5adb

; ----------------------------------------------------------------------
; DATOS figura_5ADE: el sparring: 4 piezas, con su sitio y su dibujo
;   0x5ade..0x5af1  (19 bytes)
DATA_figura_5ADE:
	defb 02eh,018h,004h,00ah,000h,00dh,023h,000h,003h,009h,02ch,017h,000h,055h,01ah,017h	; 5ade  ......#...,..U..
	defb 000h,0a3h,03bh	; 5aee

; ----------------------------------------------------------------------
; DATOS figura_5AF1: el sparring: 4 piezas, con su sitio y su dibujo
;   0x5af1..0x5b04  (19 bytes)
DATA_figura_5AF1:
	defb 02ah,018h,004h,000h,007h,04bh,02ch,015h,000h,0d5h,019h,015h,000h,071h,03bh,007h	; 5af1  *....K,......q;.
	defb 000h,089h,01dh	; 5b01

; ----------------------------------------------------------------------
; DATOS figura_5B04: el sparring: 3 piezas, con su sitio y su dibujo
;   0x5b04..0x5b13  (15 bytes)
DATA_figura_5B04:
	defb 023h,019h,003h,000h,008h,04bh,02ch,009h,001h,06fh,023h,009h,001h,039h,03ch	; 5b04  #....K,..o#..9<

; ----------------------------------------------------------------------
; DATOS figuras_por_boxeador: Ocho, con cuatro listas cada uno: hacia donde
;   mira
;   0x5b13..0x5b53  (64 bytes)
DATA_figuras_por_boxeador:
	defb 08bh,0dbh,053h,0dbh,08bh,05bh,053h,05bh,05bh,0dch,023h,0dch,05bh,05ch,023h,05ch	; 5b13  ..S..[S[[.#.[\#\
	defb 0c3h,0dch,08bh,0dch,0c3h,05ch,08bh,05ch,02bh,0ddh,0f3h,0dch,02bh,05dh,0f3h,05ch	; 5b23  .....\.\+...+].\
	defb 093h,0ddh,05bh,0ddh,093h,05dh,05bh,05dh,02bh,0ddh,0f3h,0dch,02bh,05dh,0f3h,05ch	; 5b33  ..[..][]+...+].\
	defb 093h,0ddh,05bh,0ddh,093h,05dh,05bh,05dh,0f3h,0dbh,0bbh,0dbh,0f3h,05bh,0bbh,05bh	; 5b43  ..[..][].....[.[

; ----------------------------------------------------------------------
; DATOS posturas_5B53: Las 24 posturas: Poli Diaz
;   0x5b53..0x5b83  (48 bytes)
DATA_posturas_5B53:
	defb 0f7h,071h,006h,072h,015h,072h,024h,072h,033h,072h,042h,072h,051h,072h,060h,072h	; 5b53  .q.r.r$r3rBrQr`r
	defb 033h,072h,042h,072h,08dh,072h,09ch,072h,0abh,072h,0bah,072h,0c9h,072h,0d8h,072h	; 5b63  3rBr.r.r.r.r.r.r
	defb 0bah,072h,0c9h,072h,005h,073h,014h,073h,083h,05bh,0e7h,072h,005h,073h,0f6h,072h	; 5b73  .r.r.s.s.[.r.s.r

; ----------------------------------------------------------------------
; DATOS caidos_5B83: Las cuatro de la postura 20
;   0x5b83..0x5b8b  (8 bytes)
DATA_caidos_5B83:
	defb 023h,073h,02eh,073h,039h,073h,02eh,073h	; 5b83  #s.s9s.s

; ----------------------------------------------------------------------
; DATOS posturas_5B8B: Las 24 posturas: Poli Diaz
;   0x5b8b..0x5bbb  (48 bytes)
DATA_posturas_5B8B:
	defb 044h,073h,053h,073h,062h,073h,071h,073h,080h,073h,08fh,073h,09eh,073h,0adh,073h	; 5b8b  DsSsbsqs.s.s.s.s
	defb 080h,073h,08fh,073h,0dah,073h,0e9h,073h,0f8h,073h,007h,074h,016h,074h,025h,074h	; 5b9b  .s.s.s.s.s.t.t%t
	defb 007h,074h,016h,074h,052h,074h,014h,073h,083h,05bh,034h,074h,043h,074h,034h,074h	; 5bab  .t.tRt.s.[4tCt4t

; ----------------------------------------------------------------------
; DATOS posturas_5BBB: Las 24 posturas: Poli Diaz con el sparring
;   0x5bbb..0x5beb  (48 bytes)
DATA_posturas_5BBB:
	defb 0b3h,03ch,0c2h,03ch,0d1h,03ch,0e0h,03ch,0efh,03ch,0feh,03ch,00dh,03dh,01ch,03dh	; 5bbb  .<.<.<.<.<.<.=.=
	defb 0efh,03ch,0feh,03ch,049h,03dh,058h,03dh,067h,03dh,076h,03dh,085h,03dh,094h,03dh	; 5bcb  .<.<I=X=g=v=.=.=
	defb 076h,03dh,085h,03dh,0c1h,03dh,0d0h,03dh,0ebh,05bh,0a3h,03dh,0c1h,03dh,0b2h,03dh	; 5bdb  v=.=.=.=.[.=.=.=

; ----------------------------------------------------------------------
; DATOS caidos_5BEB: Las cuatro de la postura 20
;   0x5beb..0x5bf3  (8 bytes)
DATA_caidos_5BEB:
	defb 0dfh,03dh,0eah,03dh,0f5h,03dh,0eah,03dh	; 5beb  .=.=.=.=

; ----------------------------------------------------------------------
; DATOS posturas_5BF3: Las 24 posturas: Poli Diaz con el sparring
;   0x5bf3..0x5c23  (48 bytes)
DATA_posturas_5BF3:
	defb 000h,03eh,00fh,03eh,01eh,03eh,02dh,03eh,03ch,03eh,04bh,03eh,05ah,03eh,069h,03eh	; 5bf3  .>.>.>-><>K>Z>i>
	defb 03ch,03eh,04bh,03eh,096h,03eh,0a5h,03eh,0b4h,03eh,0c3h,03eh,0d2h,03eh,0e1h,03eh	; 5c03  <>K>.>.>.>.>.>.>
	defb 0c3h,03eh,0d2h,03eh,00eh,03fh,0d0h,03dh,0ebh,05bh,0f0h,03eh,0ffh,03eh,0f0h,03eh	; 5c13  .>.>.?.=.[.>.>.>

; ----------------------------------------------------------------------
; DATOS posturas_5C23: Las 24 posturas: el sparring
;   0x5c23..0x5c53  (48 bytes)
DATA_posturas_5C23:
	defb 005h,058h,018h,058h,02bh,058h,03eh,058h,051h,058h,064h,058h,077h,058h,08ah,058h	; 5c23  .X.X+X>XQXdXwX.X
	defb 051h,058h,064h,058h,0c3h,058h,0d6h,058h,0e9h,058h,0fch,058h,00fh,059h,022h,059h	; 5c33  QXdX.X.X.X.X.Y"Y
	defb 0fch,058h,00fh,059h,05bh,059h,06eh,059h,053h,05ch,035h,059h,048h,059h,05bh,059h	; 5c43  .X.Y[YnYS\5YHY[Y

; ----------------------------------------------------------------------
; DATOS caidos_5C53: Las cuatro de la postura 20
;   0x5c53..0x5c5b  (8 bytes)
DATA_caidos_5C53:
	defb 081h,059h,090h,059h,09fh,059h,090h,059h	; 5c53  .Y.Y.Y.Y

; ----------------------------------------------------------------------
; DATOS posturas_5C5B: Las 24 posturas: el sparring
;   0x5c5b..0x5c8b  (48 bytes)
DATA_posturas_5C5B:
	defb 0aeh,059h,0c1h,059h,0d4h,059h,0e7h,059h,0fah,059h,00dh,05ah,020h,05ah,033h,05ah	; 5c5b  .Y.Y.Y.Y.Y.Z Z3Z
	defb 0fah,059h,00dh,05ah,06ch,05ah,07fh,05ah,092h,05ah,0a5h,05ah,0b8h,05ah,0cbh,05ah	; 5c6b  .Y.ZlZ.Z.Z.Z.Z.Z
	defb 0a5h,05ah,0b8h,05ah,004h,05bh,06eh,059h,053h,05ch,0deh,05ah,0f1h,05ah,0deh,05ah	; 5c7b  .Z.Z.[nYS\.Z.Z.Z

; ----------------------------------------------------------------------
; DATOS posturas_5C8B: Las 24 posturas: Hernando y el segundo jugador
;   0x5c8b..0x5cbb  (48 bytes)
DATA_posturas_5C8B:
	defb 05dh,074h,06ch,074h,07bh,074h,08ah,074h,099h,074h,0a8h,074h,0b7h,074h,0c6h,074h	; 5c8b  ]tlt{t.t.t.t.t.t
	defb 099h,074h,0a8h,074h,0f3h,074h,002h,075h,011h,075h,020h,075h,02fh,075h,03eh,075h	; 5c9b  .t.t.t.u.u u/u>u
	defb 020h,075h,02fh,075h,06bh,075h,07ah,075h,0bbh,05ch,04dh,075h,06bh,075h,05ch,075h	; 5cab   u/ukuzu.\Muku\u

; ----------------------------------------------------------------------
; DATOS caidos_5CBB: Las cuatro de la postura 20
;   0x5cbb..0x5cc3  (8 bytes)
DATA_caidos_5CBB:
	defb 089h,075h,094h,075h,09fh,075h,094h,075h	; 5cbb  .u.u.u.u

; ----------------------------------------------------------------------
; DATOS posturas_5CC3: Las 24 posturas: Hernando y el segundo jugador
;   0x5cc3..0x5cf3  (48 bytes)
DATA_posturas_5CC3:
	defb 0aah,075h,0b9h,075h,0c8h,075h,0d7h,075h,0e6h,075h,0f5h,075h,004h,076h,013h,076h	; 5cc3  .u.u.u.u.u.u.v.v
	defb 0e6h,075h,0f5h,075h,040h,076h,04fh,076h,05eh,076h,06dh,076h,07ch,076h,08bh,076h	; 5cd3  .u.u@vOv^vmv|v.v
	defb 06dh,076h,07ch,076h,0b8h,076h,07ah,075h,0bbh,05ch,09ah,076h,0a9h,076h,09ah,076h	; 5ce3  mv|v.vzu.\.v.v.v

; ----------------------------------------------------------------------
; DATOS posturas_5CF3: Las 24 posturas: De Lorenzi y Cassi
;   0x5cf3..0x5d23  (48 bytes)
DATA_posturas_5CF3:
	defb 091h,052h,0a0h,052h,0afh,052h,0beh,052h,0cdh,052h,0dch,052h,0ebh,052h,0fah,052h	; 5cf3  .R.R.R.R.R.R.R.R
	defb 0cdh,052h,0dch,052h,027h,053h,036h,053h,045h,053h,054h,053h,063h,053h,072h,053h	; 5d03  .R.R'S6SESTScSrS
	defb 054h,053h,063h,053h,09fh,053h,0aeh,053h,023h,05dh,081h,053h,09fh,053h,090h,053h	; 5d13  TScS.S.S#].S.S.S

; ----------------------------------------------------------------------
; DATOS caidos_5D23: Las cuatro de la postura 20
;   0x5d23..0x5d2b  (8 bytes)
DATA_caidos_5D23:
	defb 0bdh,053h,0c8h,053h,0d3h,053h,0c8h,053h	; 5d23  .S.S.S.S

; ----------------------------------------------------------------------
; DATOS posturas_5D2B: Las 24 posturas: De Lorenzi y Cassi
;   0x5d2b..0x5d5b  (48 bytes)
DATA_posturas_5D2B:
	defb 0deh,053h,0edh,053h,0fch,053h,00bh,054h,01ah,054h,029h,054h,038h,054h,047h,054h	; 5d2b  .S.S.S.T.T)T8TGT
	defb 01ah,054h,029h,054h,074h,054h,083h,054h,092h,054h,0a1h,054h,0b0h,054h,0bfh,054h	; 5d3b  .T)TtT.T.T.T.T.T
	defb 0a1h,054h,0b0h,054h,0ech,054h,0aeh,053h,023h,05dh,0ceh,054h,0ddh,054h,0ceh,054h	; 5d4b  .T.T.T.S#].T.T.T

; ----------------------------------------------------------------------
; DATOS posturas_5D5B: Las 24 posturas: Jacobsen y Whitaker
;   0x5d5b..0x5d8b  (48 bytes)
DATA_posturas_5D5B:
	defb 0f7h,054h,00ah,055h,01dh,055h,030h,055h,043h,055h,056h,055h,069h,055h,07ch,055h	; 5d5b  .T.U.U0UCUVUiU|U
	defb 043h,055h,056h,055h,0b5h,055h,0c8h,055h,0dbh,055h,0eeh,055h,001h,056h,014h,056h	; 5d6b  CUVU.U.U.U.U.V.V
	defb 0eeh,055h,001h,056h,04dh,056h,060h,056h,08bh,05dh,027h,056h,04dh,056h,03ah,056h	; 5d7b  .U.VMV`V.]'VMV:V

; ----------------------------------------------------------------------
; DATOS caidos_5D8B: Las cuatro de la postura 20
;   0x5d8b..0x5d93  (8 bytes)
DATA_caidos_5D8B:
	defb 073h,056h,082h,056h,091h,056h,082h,056h	; 5d8b  sV.V.V.V

; ----------------------------------------------------------------------
; DATOS posturas_5D93: Las 24 posturas: Jacobsen y Whitaker
;   0x5d93..0x5dc3  (48 bytes)
DATA_posturas_5D93:
	defb 0a0h,056h,0b3h,056h,0c6h,056h,0d9h,056h,0ech,056h,0ffh,056h,012h,057h,025h,057h	; 5d93  .V.V.V.V.V.V.W%W
	defb 0ech,056h,0ffh,056h,05eh,057h,071h,057h,084h,057h,097h,057h,0aah,057h,0bdh,057h	; 5da3  .V.V^WqW.W.W.W.W
	defb 097h,057h,0aah,057h,0f6h,057h,060h,056h,08bh,05dh,0d0h,057h,0e3h,057h,0d0h,057h	; 5db3  .W.W.W`V.].W.W.W

; ----------------------------------------------------------------------
; DATOS teclas_del_1: PAUSA, FUEGO, ARRIBA, ABAJO, IZQUIERDA, DERECHA: fila y
;   bit
;   0x5dc3..0x5dcf  (12 bytes)
DATA_teclas_del_1:
	defb 007h,010h,008h,001h,004h,040h,002h,040h,004h,010h,004h,020h	; 5dc3  .....@.@... 

; ----------------------------------------------------------------------
; DATOS teclas_del_2: Lo mismo: el 0 y los cursores
;   0x5dcf..0x5ddb  (12 bytes)
DATA_teclas_del_2:
	defb 007h,010h,000h,001h,008h,020h,008h,040h,008h,010h,008h,080h	; 5dcf  ..... .@....

; ----------------------------------------------------------------------
; DATOS colores_del_msx: Que color del MSX es cada uno del Spectrum, normales
;   y con brillo
;   0x5ddb..0x5dfb  (32 bytes)
DATA_colores_del_msx:
	defb 001h,004h,006h,00dh,002h,005h,00ah,00eh,001h,004h,008h,00dh,003h,007h,00bh,00fh	; 5ddb  ................
	defb 011h,014h,016h,01dh,012h,015h,01ah,01eh,011h,014h,018h,01dh,013h,017h,01bh,01fh	; 5deb  ................

; ----------------------------------------------------------------------
; DATOS tecla_apuntada: Donde se guarda, y su letra
;   0x5dfb..0x5dfe  (3 bytes)
DATA_tecla_apuntada:
	defb 000h,000h,000h	; 5dfb

; ----------------------------------------------------------------------
; DATOS suelto_atributos: No lo mira nadie
;   0x5dfe..0x5e34  (54 bytes)
DATA_suelto_atributos:
	defb 004h,040h,004h,041h,004h,042h,004h,043h,004h,044h,004h,045h,004h,046h,004h,047h	; 5dfe  .@.A.B.C.D.E.F.G
	defb 024h,040h,024h,041h,024h,042h,024h,043h,024h,044h,024h,045h,024h,046h,024h,047h	; 5e0e  $@$A$B$C$D$E$F$G
	defb 044h,040h,044h,041h,044h,042h,044h,043h,044h,044h,044h,045h,044h,046h,044h,047h	; 5e1e  D@DADBDCDDDEDFDG
	defb 064h,040h,064h,041h,064h,042h	; 5e2e

; ----------------------------------------------------------------------
; DATOS letras_bajas: Los dibujos de antes del espacio
;   0x5e34..0x5f1e  (234 bytes)
DATA_letras_bajas:
	defb 064h,043h,064h,044h,064h,045h,064h,046h,064h,047h,084h,040h,084h,041h,084h,042h	; 5e34  dCdDdEdFdG.@.A.B
	defb 084h,043h,084h,044h,084h,045h,084h,046h,084h,047h,0a4h,040h,0a4h,041h,0a4h,042h	; 5e44  .C.D.E.F.G.@.A.B
	defb 0a4h,043h,0a4h,044h,0a4h,045h,0a4h,046h,0a4h,047h,0c4h,040h,0c4h,041h,0c4h,042h	; 5e54  .C.D.E.F.G.@.A.B
	defb 0c4h,043h,0c4h,044h,0c4h,045h,0c4h,046h,0c4h,047h,0e4h,040h,0e4h,041h,0e4h,042h	; 5e64  .C.D.E.F.G.@.A.B
	defb 0e4h,043h,0e4h,044h,0e4h,045h,0e4h,046h,0e4h,047h,004h,048h,004h,049h,004h,04ah	; 5e74  .C.D.E.F.G.H.I.J
	defb 004h,04bh,004h,04ch,004h,04dh,004h,04eh,004h,04fh,024h,048h,024h,049h,024h,04ah	; 5e84  .K.L.M.N.O$H$I$J
	defb 024h,04bh,024h,04ch,024h,04dh,024h,04eh,024h,04fh,044h,048h,044h,049h,044h,04ah	; 5e94  $K$L$M$N$ODHDIDJ
	defb 044h,04bh,044h,04ch,044h,04dh,044h,04eh,044h,04fh,064h,048h,064h,049h,064h,04ah	; 5ea4  DKDLDMDNDOdHdIdJ
	defb 064h,04bh,064h,04ch,064h,04dh,064h,04eh,064h,04fh,084h,048h,084h,049h,084h,04ah	; 5eb4  dKdLdMdNdO.H.I.J
	defb 084h,04bh,084h,04ch,084h,04dh,084h,04eh,084h,04fh,0a4h,048h,0a4h,049h,0a4h,04ah	; 5ec4  .K.L.M.N.O.H.I.J
	defb 0a4h,04bh,0a4h,04ch,0a4h,04dh,0a4h,04eh,0a4h,04fh,0c4h,048h,0c4h,049h,0c4h,04ah	; 5ed4  .K.L.M.N.O.H.I.J
	defb 0c4h,04bh,0c4h,04ch,0c4h,04dh,0c4h,04eh,0c4h,04fh,0e4h,048h,0e4h,049h,0e4h,04ah	; 5ee4  .K.L.M.N.O.H.I.J
	defb 0e4h,04bh,0e4h,04ch,0e4h,04dh,0e4h,04eh,0e4h,04fh,004h,050h,004h,051h,004h,052h	; 5ef4  .K.L.M.N.O.P.Q.R
	defb 004h,053h,004h,054h,004h,055h,004h,056h,004h,057h,024h,050h,024h,051h,024h,052h	; 5f04  .S.T.U.V.W$P$Q$R
	defb 024h,053h,024h,054h,024h,055h,024h,056h,024h,057h	; 5f14  $S$T$U$V$W

; ----------------------------------------------------------------------
; DATOS colores_de_energia: Los 22 caracteres de las dos barras
;   0x5f1e..0x5f34  (22 bytes)
DATA_colores_de_energia:
	defb 042h,042h,044h,044h,045h,045h,046h,046h,057h,057h,057h,057h,057h,057h,046h,046h	; 5f1e  BBDDEEFFWWWWWWFF
	defb 045h,045h,044h,044h,042h,042h	; 5f2e

; ----------------------------------------------------------------------
; DATOS letras: Del espacio a la Z
;   0x5f34..0x610c  (472 bytes)
DATA_letras:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,038h,028h,028h,028h,028h,038h,028h,038h	; 5f34  ........8((((8(8
	defb 07eh,05ah,05ah,07eh,000h,000h,000h,000h,0f8h,08fh,0b1h,087h,0e1h,08dh,0f1h,01fh	; 5f44  ~ZZ~............
	defb 0ffh,081h,081h,081h,081h,081h,081h,0ffh,0f7h,09dh,09bh,0f6h,06fh,0d9h,0b9h,0efh	; 5f54  ............o...
	defb 007h,03dh,06dh,0cdh,081h,0cfh,068h,038h,0f0h,09fh,0b1h,0b7h,0b1h,09dh,0f1h,01fh	; 5f64  .=m...h8........
	defb 03eh,06bh,041h,041h,041h,063h,036h,01ch,07fh,041h,041h,077h,041h,077h,02ah,03eh	; 5f74  >kAAAc6..AAwAw*>
	defb 000h,03eh,02ah,077h,041h,077h,02ah,03eh,000h,01ch,014h,077h,041h,077h,014h,01ch	; 5f84  .>*wAw*>...wAw..
	defb 000h,000h,000h,01eh,012h,012h,026h,03ch,000h,000h,000h,07fh,041h,07fh,000h,000h	; 5f94  ......&<....A...
	defb 000h,000h,000h,000h,03ch,024h,024h,03ch,000h,006h,00dh,019h,033h,066h,04ch,038h	; 5fa4  ....<$$<....3fL8
	defb 07eh,0c3h,0b9h,0b5h,0adh,09dh,0c3h,07eh,03ch,064h,054h,074h,014h,077h,041h,07fh	; 5fb4  ~......~<dTt.wA.
	defb 07eh,0c3h,0bdh,07dh,0c3h,0beh,081h,0ffh,07eh,0c3h,0bdh,073h,07dh,0bdh,0c3h,07eh	; 5fc4  ~..}....~..s}..~
	defb 01ch,034h,064h,0d4h,0b7h,081h,0f7h,01ch,0ffh,081h,0beh,083h,0fdh,0bdh,0c3h,07eh	; 5fd4  .4d............~
	defb 07eh,0c3h,0bfh,083h,0bdh,0bdh,0c3h,07eh,0ffh,081h,0fdh,01bh,036h,02ch,028h,038h	; 5fe4  ~......~....6,(8
	defb 073h,0c3h,0bdh,0c3h,0bdh,0bdh,0c3h,07eh,07eh,0c3h,0bdh,0bdh,0c1h,07dh,043h,07eh	; 5ff4  s......~~....}C~
	defb 000h,03ch,024h,024h,03ch,024h,024h,03ch,0c3h,0bdh,066h,05eh,05eh,066h,0bdh,0c3h	; 6004  .<$$<$$<..f^^f..
	defb 000h,01eh,032h,066h,04ch,066h,032h,01eh,000h,000h,07fh,041h,07fh,041h,07fh,000h	; 6014  ..2fLf2....A.A..
	defb 000h,038h,02ch,036h,01ah,036h,02ch,038h,0c3h,0ffh,09dh,0adh,0b5h,0b9h,0bdh,0ffh	; 6024  .8,6.6,8........
	defb 07eh,0c3h,0a5h,099h,081h,099h,0c3h,07eh,07eh,0c3h,0bdh,0bdh,081h,0bdh,0a5h,0e7h	; 6034  ~......~~.......
	defb 0feh,083h,0bdh,083h,0bdh,0bdh,083h,0feh,07fh,0c1h,0bfh,0a0h,0a0h,0bfh,0c1h,07fh	; 6044  ................
	defb 0fch,086h,0bbh,0adh,0adh,0bbh,086h,0fch,0ffh,081h,0bfh,082h,0beh,0bfh,081h,0ffh	; 6054  ................
	defb 0ffh,081h,0bfh,082h,0beh,0a0h,0a0h,0e0h,07eh,0c3h,0bdh,0afh,0a9h,0bdh,0c3h,07eh	; 6064  ........~......~
	defb 0e7h,0a5h,0bdh,081h,0bdh,0a5h,0a5h,0e7h,07fh,041h,077h,014h,014h,077h,041h,07fh	; 6074  .........Aw..wA.
	defb 007h,005h,005h,0e5h,0a5h,0bdh,0c3h,07eh,0efh,0bbh,0b6h,08ch,0b6h,0bbh,0adh,0e7h	; 6084  .......~........
	defb 0e0h,0a0h,0a0h,0a0h,0a0h,0bfh,081h,0ffh,0e7h,0bdh,099h,0a5h,0bdh,0a5h,0a5h,0e7h	; 6094  ................
	defb 0e7h,0b5h,09dh,0adh,0b5h,0b9h,0adh,0e7h,07eh,0c3h,0bdh,0a5h,0a5h,0bdh,0c3h,07eh	; 60a4  ........~......~
	defb 0feh,083h,0bdh,0bdh,083h,0beh,0a0h,0e0h,07eh,0c3h,0bdh,0bdh,0adh,0b5h,0c3h,07eh	; 60b4  ........~......~
	defb 0feh,083h,0bdh,0bdh,083h,0bbh,0adh,0e7h,07eh,0c3h,0beh,0c3h,0fdh,0bdh,0c3h,07eh	; 60c4  ........~......~
	defb 07fh,041h,077h,014h,014h,014h,014h,01ch,0e7h,0a5h,0a5h,0a5h,0a5h,0bdh,0c3h,07eh	; 60d4  .Aw............~
	defb 0e7h,0a5h,0a5h,0a5h,0bdh,0dbh,066h,03ch,0e7h,0a5h,0a5h,0a5h,0bdh,0a5h,0dbh,07eh	; 60e4  ......f<.......~
	defb 0e7h,0bdh,0dbh,066h,066h,0dbh,0bdh,0e7h,077h,055h,05dh,06bh,036h,014h,014h,01ch	; 60f4  ...ff...wU]k6...
	defb 0ffh,081h,0fbh,036h,06ch,0dfh,081h,0ffh	; 6104  ...6l...

; ----------------------------------------------------------------------
; DATOS suelto_filas: Diecisiete parejas de direccion y largo: no lo mira
;   nadie
;   0x610c..0x6150  (68 bytes)
DATA_suelto_filas:
	defb 019h,03fh,000h,010h,019h,040h,000h,00fh,019h,041h,000h,00eh,019h,042h,000h,00dh	; 610c  .?...@...A...B..
	defb 019h,043h,000h,00ch,019h,044h,000h,00bh,019h,045h,000h,00ah,019h,046h,000h,009h	; 611c  .C...D...E...F..
	defb 019h,047h,000h,008h,019h,048h,000h,007h,019h,049h,000h,006h,019h,04ah,000h,005h	; 612c  .G...H...I...J..
	defb 019h,04bh,000h,004h,019h,04ch,000h,003h,019h,04dh,000h,002h,019h,04eh,000h,001h	; 613c  .K...L...M...N..
	defb 017h,04fh,001h,000h	; 614c

; ----------------------------------------------------------------------
; DATOS luces_del_golpe: Donde se enciende, en la foto del que recibe: cinco
;   sitios en la cara y tres en el cuerpo
;   0x6150..0x6160  (16 bytes)
DATA_luces_del_golpe:
	defb 050h,010h,0d0h,010h,058h,010h,0d8h,010h,098h,010h,078h,010h,0f8h,010h,0b8h,010h	; 6150  P...X.....x.....

; ----------------------------------------------------------------------
; DATOS texto_hueco_6160: Lineas de color
;   0x6160..0x6166  (6 bytes)
DATA_texto_hueco_6160:
	defb 0feh,007h,0fch,003h,012h,0ffh	; 6160

; ----------------------------------------------------------------------
; DATOS texto_hueco_6166: Lineas de color
;   0x6166..0x616a  (4 bytes)
DATA_texto_hueco_6166:
	defb 0fch,005h,012h,0ffh	; 6166

; ----------------------------------------------------------------------
; DATOS texto_hueco_616A: Lineas de color
;   0x616a..0x616e  (4 bytes)
DATA_texto_hueco_616A:
	defb 0fch,007h,012h,0ffh	; 616a

; ----------------------------------------------------------------------
; DATOS texto_hueco_616E: Lineas de color
;   0x616e..0x6172  (4 bytes)
DATA_texto_hueco_616E:
	defb 0fch,009h,012h,0ffh	; 616e

; ----------------------------------------------------------------------
; DATOS texto_hueco_6172: Lineas de color
;   0x6172..0x6176  (4 bytes)
DATA_texto_hueco_6172:
	defb 0fch,00bh,012h,0ffh	; 6172

; ----------------------------------------------------------------------
; DATOS texto_hueco_6176: Lineas de color
;   0x6176..0x617a  (4 bytes)
DATA_texto_hueco_6176:
	defb 0fch,00dh,012h,0ffh	; 6176

; ----------------------------------------------------------------------
; DATOS texto_poli_617A: POLI
;   0x617a..0x6185  (11 bytes)
DATA_texto_poli_617A:
	defb 0fch,017h,000h,0feh,004h,050h,04fh,04ch,049h,020h,0ffh	; 617a  .....POLI .

; ----------------------------------------------------------------------
; DATOS texto_sparr_6185: SPARR
;   0x6185..0x6190  (11 bytes)
DATA_texto_sparr_6185:
	defb 0fch,017h,01bh,0feh,004h,053h,050h,041h,052h,052h,0ffh	; 6185  .....SPARR.

; ----------------------------------------------------------------------
; DATOS texto_hueco_6190: Lineas de color
;   0x6190..0x6192  (2 bytes)
DATA_texto_hueco_6190:
	defb 000h,000h	; 6190

; ----------------------------------------------------------------------
; DATOS puntos: Los de los doce asaltos
;   0x6192..0x61ae  (28 bytes)
DATA_puntos:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6192  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 61a2  ............

; ----------------------------------------------------------------------
; DATOS sitios_de_los_puntos: Linea y columna de cada asalto
;   0x61ae..0x61c6  (24 bytes)
DATA_sitios_de_los_puntos:
	defb 003h,005h,003h,00ch,003h,013h,006h,005h,006h,00ch,006h,013h,009h,005h,009h,00ch	; 61ae  ................
	defb 009h,013h,00ch,005h,00ch,00ch,00ch,013h	; 61be  ........

; ----------------------------------------------------------------------
; DATOS ficha_1: X, Y, marcas, donde pega, energia, figuras, postura
;   0x61c6..0x61d6  (16 bytes)
DATA_ficha_1:
	defb 000h,000h,000h,000h,000h,000h,000h,040h,000h,000h,000h,000h,00ah,013h,05bh,001h	; 61c6  .......@......[.

; ----------------------------------------------------------------------
; DATOS ficha_2: El segundo
;   0x61d6..0x61e6  (16 bytes)
DATA_ficha_2:
	defb 02ah,02ah,000h,000h,000h,000h,000h,040h,000h,000h,000h,000h,005h,023h,05bh,001h	; 61d6  **.....@.....#[.

; ----------------------------------------------------------------------
; DATOS ficha_del_arbitro_d: El arbitro, o la chica del cartel
;   0x61e6..0x61f6  (16 bytes)
DATA_ficha_del_arbitro_d:
	defb 002h,028h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0f9h,076h,000h	; 61e6  .(............v.

; ----------------------------------------------------------------------
; DATOS cuentas_del_rival: Lo que espera
;   0x61f6..0x6205  (15 bytes)
DATA_cuentas_del_rival:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 61f6  ...............

; ----------------------------------------------------------------------
; DATOS publico: Veinte: X, Y, postura y su lista
;   0x6205..0x6269  (100 bytes)
DATA_publico:
	defb 000h,020h,000h,039h,077h,010h,018h,001h,047h,077h,020h,010h,000h,02bh,077h,030h	; 6205  . .9w...Gw ..+w0
	defb 008h,000h,02bh,077h,002h,037h,000h,04fh,077h,010h,030h,000h,033h,077h,020h,028h	; 6215  ..+w.7.Ow.0.3w (
	defb 001h,041h,077h,030h,020h,002h,033h,077h,040h,018h,000h,04fh,077h,050h,00fh,000h	; 6225  .Aw0 .3w@..OwP..
	defb 041h,077h,0ech,020h,003h,02bh,077h,0e0h,018h,000h,047h,077h,0d0h,010h,000h,039h	; 6235  Aw. .+w...Gw...9
	defb 077h,0c0h,008h,000h,039h,077h,0f5h,037h,002h,041h,077h,0e7h,030h,000h,04fh,077h	; 6245  w...9w.7.Aw.0.Ow
	defb 0d7h,028h,000h,033h,077h,0c7h,020h,000h,04fh,077h,0b7h,018h,001h,041h,077h,0a7h	; 6255  .(.3w. .Ow...Aw.
	defb 00fh,000h,04fh,077h	; 6265

; ----------------------------------------------------------------------
; DATOS van_con_el_1: Nueve que aplauden al primero
;   0x6269..0x6272  (9 bytes)
DATA_van_con_el_1:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6269  .........

; ----------------------------------------------------------------------
; DATOS van_con_el_2: Los del segundo
;   0x6272..0x627d  (11 bytes)
DATA_van_con_el_2:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6272  ...........

; ----------------------------------------------------------------------
; DATOS tablero_baja: Los pasos: cae y rebota
;   0x627d..0x629c  (31 bytes)
DATA_tablero_baja:
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,0ffh	; 627d  ................
	defb 0ffh,0ffh,0ffh,0ffh,001h,001h,001h,001h,001h,0ffh,0ffh,001h,001h,0ffh,001h	; 628d  ...............

; ----------------------------------------------------------------------
; DATOS tablero_sube: Los pasos
;   0x629c..0x62ac  (16 bytes)
DATA_tablero_sube:
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 629c  ................

; ----------------------------------------------------------------------
; DATOS salida_del_1: Como empieza la ficha
;   0x62ac..0x62ba  (14 bytes)
DATA_salida_del_1:
	defb 000h,000h,000h,000h,000h,040h,000h,000h,000h,000h,00ah,013h,05bh,001h	; 62ac  .....@......[.

; ----------------------------------------------------------------------
; DATOS salida_del_2: Como empieza, con dos jugadores
;   0x62ba..0x62c8  (14 bytes)
DATA_salida_del_2:
	defb 000h,000h,000h,000h,000h,040h,000h,000h,000h,000h,00ah,023h,05bh,001h	; 62ba  .....@.....#[.

; ----------------------------------------------------------------------
; DATOS salidas_de_los_rivales: Donde esta la de cada uno
;   0x62c8..0x62d4  (12 bytes)
DATA_salidas_de_los_rivales:
	defb 0d4h,062h,0e2h,062h,0f0h,062h,0feh,062h,00ch,063h,01ah,063h	; 62c8  .b.b.b.b.c.c

; ----------------------------------------------------------------------
; DATOS salida_sparring: Rapidez 5
;   0x62d4..0x62e2  (14 bytes)
DATA_salida_sparring:
	defb 000h,000h,000h,000h,000h,040h,000h,000h,000h,000h,005h,01bh,05bh,001h	; 62d4  .....@......[.

; ----------------------------------------------------------------------
; DATOS salida_hernando: Rapidez 7
;   0x62e2..0x62f0  (14 bytes)
DATA_salida_hernando:
	defb 000h,000h,000h,000h,000h,040h,000h,000h,000h,000h,007h,023h,05bh,001h	; 62e2  .....@.....#[.

; ----------------------------------------------------------------------
; DATOS salida_de_lorenzi: Rapidez 8
;   0x62f0..0x62fe  (14 bytes)
DATA_salida_de_lorenzi:
	defb 000h,000h,000h,000h,000h,040h,000h,000h,000h,000h,008h,02bh,05bh,001h	; 62f0  .....@.....+[.

; ----------------------------------------------------------------------
; DATOS salida_jacobsen: Rapidez 9
;   0x62fe..0x630c  (14 bytes)
DATA_salida_jacobsen:
	defb 000h,000h,000h,000h,000h,040h,000h,000h,000h,000h,009h,033h,05bh,001h	; 62fe  .....@.....3[.

; ----------------------------------------------------------------------
; DATOS salida_cassi: Rapidez 8
;   0x630c..0x631a  (14 bytes)
DATA_salida_cassi:
	defb 000h,000h,000h,000h,000h,040h,000h,000h,000h,000h,008h,03bh,05bh,001h	; 630c  .....@.....;[.

; ----------------------------------------------------------------------
; DATOS salida_whitaker: Rapidez 10
;   0x631a..0x6328  (14 bytes)
DATA_salida_whitaker:
	defb 000h,000h,000h,000h,000h,040h,000h,000h,000h,000h,00ah,043h,05bh,001h	; 631a  .....@.....C[.

; ----------------------------------------------------------------------
; DATOS repartos: Los cuatro del publico
;   0x6328..0x6330  (8 bytes)
DATA_repartos:
	defb 030h,063h,044h,063h,058h,063h,06ch,063h	; 6328  0cDcXclc

; ----------------------------------------------------------------------
; DATOS publico_repartido: Con quien va cada uno, de cuatro maneras
;   0x6330..0x6380  (80 bytes)
DATA_publico_repartido:
	defb 000h,001h,003h,004h,009h,011h,012h,013h,00ch,005h,006h,008h,00ah,00bh,00dh,00eh	; 6330  ................
	defb 00fh,010h,002h,007h,005h,006h,008h,002h,00bh,00dh,00eh,00fh,010h,000h,001h,003h	; 6340  ................
	defb 007h,009h,011h,012h,013h,00ch,00ah,004h,004h,005h,006h,007h,008h,009h,00ah,00bh	; 6350  ................
	defb 00ch,001h,002h,003h,00dh,00eh,00fh,010h,011h,012h,013h,000h,001h,002h,003h,013h	; 6360  ................
	defb 000h,00fh,010h,011h,012h,004h,005h,006h,007h,008h,009h,00ah,00bh,00ch,00dh,00eh	; 6370  ................

; ----------------------------------------------------------------------
; DATOS texto_primer_jugador_6380: PRIMER JUGADOR
;   0x6380..0x6395  (21 bytes)
DATA_texto_primer_jugador_6380:
	defb 0fch,00eh,008h,0feh,002h,050h,052h,049h,04dh,045h,052h,020h,04ah,055h,047h,041h	; 6380  .....PRIMER JUGA
	defb 044h,04fh,052h,020h,0ffh	; 6390

; ----------------------------------------------------------------------
; DATOS texto_segundo_jugador_6395: SEGUNDO JUGADOR
;   0x6395..0x63aa  (21 bytes)
DATA_texto_segundo_jugador_6395:
	defb 0fch,00eh,008h,0feh,002h,053h,045h,047h,055h,04eh,044h,04fh,020h,04ah,055h,047h	; 6395  .....SEGUNDO JUG
	defb 041h,044h,04fh,052h,0ffh	; 63a5

; ----------------------------------------------------------------------
; DATOS texto_un_jugador_63AA: UN JUGADOR
;   0x63aa..0x63bd  (19 bytes)
DATA_texto_un_jugador_63AA:
	defb 0fch,003h,00bh,0feh,044h,055h,04eh,020h,04ah,055h,047h,041h,044h,04fh,052h,020h	; 63aa  ....DUN JUGADOR 
	defb 020h,020h,0ffh	; 63ba

; ----------------------------------------------------------------------
; DATOS texto_dos_jugadores_63BD: DOS JUGADORES
;   0x63bd..0x63d0  (19 bytes)
DATA_texto_dos_jugadores_63BD:
	defb 0fch,003h,00bh,0feh,044h,044h,04fh,053h,020h,04ah,055h,047h,041h,044h,04fh,052h	; 63bd  ....DDOS JUGADOR
	defb 045h,053h,0ffh	; 63cd

; ----------------------------------------------------------------------
; DATOS texto_1_primer_jugador_2_segundo_63D0: 1.- PRIMER JUGADOR 2.- SEGUNDO
;   JUGADOR
;   0x63d0..0x6408  (56 bytes)
DATA_texto_1_primer_jugador_2_segundo_63D0:
	defb 0fch,003h,006h,0feh,045h,031h,0feh,046h,02eh,02dh,0feh,044h,020h,050h,052h,049h	; 63d0  ....E1.F.-.D PRI
	defb 04dh,045h,052h,020h,04ah,055h,047h,041h,044h,04fh,052h,0fch,009h,006h,0feh,045h	; 63e0  MER JUGADOR....E
	defb 032h,0feh,046h,02eh,02dh,0feh,044h,020h,053h,045h,047h,055h,04eh,044h,04fh,020h	; 63f0  2.F.-.D SEGUNDO 
	defb 04ah,055h,047h,041h,044h,04fh,052h,0ffh	; 6400  JUGADOR.

; ----------------------------------------------------------------------
; DATOS texto_1_teclado_2_redefinir_3_jo_6408: 1.- TECLADO 2.- REDEFINIR 3.-
;   JOYSTICK
;   0x6408..0x6448  (64 bytes)
DATA_texto_1_teclado_2_redefinir_3_jo_6408:
	defb 0fch,003h,007h,0feh,045h,031h,0feh,046h,02eh,02dh,0feh,044h,020h,054h,045h,043h	; 6408  ....E1.F.-.D TEC
	defb 04ch,041h,044h,04fh,0fch,007h,007h,0feh,045h,032h,0feh,046h,02eh,02dh,0feh,044h	; 6418  LADO....E2.F.-.D
	defb 020h,052h,045h,044h,045h,046h,049h,04eh,049h,052h,0fch,00bh,007h,0feh,045h,033h	; 6428   REDEFINIR....E3
	defb 0feh,046h,02eh,02dh,0feh,044h,020h,04ah,04fh,059h,053h,054h,049h,043h,04bh,0ffh	; 6438  .F.-.D JOYSTICK.

; ----------------------------------------------------------------------
; DATOS texto_1_un_jugador_2_controles_3_6448: 1.- UN JUGADOR 2.- CONTROLES
;   3.- ENTRAR NOMBRES 4.- DURACION 0.- PELEAR
;   0x6448..0x64be  (118 bytes)
DATA_texto_1_un_jugador_2_controles_3_6448:
	defb 0feh,007h,0fdh,034h,05eh,0fch,003h,007h,0feh,045h,031h,0feh,046h,02eh,02dh,0feh	; 6448  ...4^....E1.F.-.
	defb 044h,020h,055h,04eh,020h,04ah,055h,047h,041h,044h,04fh,052h,0fch,005h,007h,0feh	; 6458  D UN JUGADOR....
	defb 045h,032h,0feh,046h,02eh,02dh,0feh,044h,020h,043h,04fh,04eh,054h,052h,04fh,04ch	; 6468  E2.F.-.D CONTROL
	defb 045h,053h,0fch,007h,007h,0feh,045h,033h,0feh,046h,02eh,02dh,0feh,044h,020h,045h	; 6478  ES....E3.F.-.D E
	defb 04eh,054h,052h,041h,052h,020h,04eh,04fh,04dh,042h,052h,045h,053h,0fch,009h,007h	; 6488  NTRAR NOMBRES...
	defb 0feh,045h,034h,0feh,046h,02eh,02dh,0feh,044h,020h,044h,055h,052h,041h,043h,049h	; 6498  .E4.F.-.D DURACI
	defb 04fh,04eh,0fch,00dh,007h,0feh,045h,030h,0feh,046h,02eh,02dh,0feh,047h,020h,050h	; 64a8  ON....E0.F.-.G P
	defb 045h,04ch,045h,041h,052h,0ffh	; 64b8

; ----------------------------------------------------------------------
; DATOS texto_pausa_fuego_arriba_abajo_i_64BE: PAUSA...... FUEGO......
;   ARRIBA..... ABAJO...... IZQUIERDA.. DERECHA....
;   0x64be..0x6515  (87 bytes)
DATA_texto_pausa_fuego_arriba_abajo_i_64BE:
	defb 0feh,005h,0fch,003h,006h,050h,041h,055h,053h,041h,02eh,02eh,02eh,02eh,02eh,02eh	; 64be  .....PAUSA......
	defb 0fch,005h,006h,046h,055h,045h,047h,04fh,02eh,02eh,02eh,02eh,02eh,02eh,0fch,007h	; 64ce  ...FUEGO........
	defb 006h,041h,052h,052h,049h,042h,041h,02eh,02eh,02eh,02eh,02eh,0fch,009h,006h,041h	; 64de  .ARRIBA........A
	defb 042h,041h,04ah,04fh,02eh,02eh,02eh,02eh,02eh,02eh,0fch,00bh,006h,049h,05ah,051h	; 64ee  BAJO.........IZQ
	defb 055h,049h,045h,052h,044h,041h,02eh,02eh,0fch,00dh,006h,044h,045h,052h,045h,043h	; 64fe  UIERDA.....DEREC
	defb 048h,041h,02eh,02eh,02eh,02eh,0ffh	; 650e

; ----------------------------------------------------------------------
; DATOS texto_1_30_segundos_2_1_minuto_3_6515: 1.- 30 SEGUNDOS 2.- 1 MINUTO
;   3.- 2 MINUTOS 4.- 3 MINUTOS
;   0x6515..0x6571  (92 bytes)
DATA_texto_1_30_segundos_2_1_minuto_3_6515:
	defb 0feh,007h,0fch,003h,007h,0feh,045h,031h,0feh,046h,02eh,02dh,0feh,044h,020h,033h	; 6515  ......E1.F.-.D 3
	defb 030h,020h,053h,045h,047h,055h,04eh,044h,04fh,053h,0fch,005h,007h,0feh,045h,032h	; 6525  0 SEGUNDOS....E2
	defb 0feh,046h,02eh,02dh,0feh,044h,020h,031h,020h,04dh,049h,04eh,055h,054h,04fh,0fch	; 6535  .F.-.D 1 MINUTO.
	defb 007h,007h,0feh,045h,033h,0feh,046h,02eh,02dh,0feh,044h,020h,032h,020h,04dh,049h	; 6545  ...E3.F.-.D 2 MI
	defb 04eh,055h,054h,04fh,053h,0fch,009h,007h,0feh,045h,034h,0feh,046h,02eh,02dh,0feh	; 6555  NUTOS....E4.F.-.
	defb 044h,020h,033h,020h,04dh,049h,04eh,055h,054h,04fh,053h,0ffh	; 6565  D 3 MINUTOS.

; ----------------------------------------------------------------------
; DATOS texto_1_3_asaltos_2_6_asaltos_3_6571: 1.- 3 ASALTOS 2.- 6 ASALTOS 3.-
;   12 ASALTOS
;   0x6571..0x65b7  (70 bytes)
DATA_texto_1_3_asaltos_2_6_asaltos_3_6571:
	defb 0feh,007h,0fch,003h,007h,0feh,045h,031h,0feh,046h,02eh,02dh,0feh,044h,020h,033h	; 6571  ......E1.F.-.D 3
	defb 020h,041h,053h,041h,04ch,054h,04fh,053h,0fch,006h,007h,0feh,045h,032h,0feh,046h	; 6581   ASALTOS....E2.F
	defb 02eh,02dh,0feh,044h,020h,036h,020h,041h,053h,041h,04ch,054h,04fh,053h,0fch,009h	; 6591  .-.D 6 ASALTOS..
	defb 007h,0feh,045h,033h,0feh,046h,02eh,02dh,0feh,044h,020h,031h,032h,020h,041h,053h	; 65a1  ..E3.F.-.D 12 AS
	defb 041h,04ch,054h,04fh,053h,0ffh	; 65b1

; ----------------------------------------------------------------------
; DATOS texto_hueco_65B7: Lineas de color
;   0x65b7..0x65bd  (6 bytes)
DATA_texto_hueco_65B7:
	defb 0feh,006h,0fch,015h,018h,0ffh	; 65b7

; ----------------------------------------------------------------------
; DATOS texto_no_lo_has_hecho_mal_pero_n_65BD: NO LO HAS HECHO MAL, PERO NO
;   HAS LOGRADO VENCERLE POR KO. AHORA TENDRAS QUE ESPERAR LO QUE DIGAN LOS
;   JUECES. S
;   0x65bd..0x6640  (131 bytes)
DATA_texto_no_lo_has_hecho_mal_pero_n_65BD:
	defb 0feh,044h,0fch,003h,006h,04eh,04fh,020h,04ch,04fh,020h,048h,041h,053h,020h,048h	; 65bd  .D...NO LO HAS H
	defb 045h,043h,048h,04fh,020h,04dh,041h,04ch,02ch,0fch,005h,006h,050h,045h,052h,04fh	; 65cd  ECHO MAL,...PERO
	defb 020h,04eh,04fh,020h,048h,041h,053h,020h,04ch,04fh,047h,052h,041h,044h,04fh,0fch	; 65dd   NO HAS LOGRADO.
	defb 007h,006h,056h,045h,04eh,043h,045h,052h,04ch,045h,020h,050h,04fh,052h,020h,04bh	; 65ed  ..VENCERLE POR K
	defb 04fh,02eh,0fch,009h,006h,041h,048h,04fh,052h,041h,020h,054h,045h,04eh,044h,052h	; 65fd  O....AHORA TENDR
	defb 041h,053h,020h,051h,055h,045h,0fch,00bh,006h,045h,053h,050h,045h,052h,041h,052h	; 660d  AS QUE...ESPERAR
	defb 020h,04ch,04fh,020h,051h,055h,045h,020h,044h,049h,047h,041h,04eh,0fch,00dh,006h	; 661d   LO QUE DIGAN...
	defb 04ch,04fh,053h,020h,04ah,055h,045h,043h,045h,053h,02eh,020h,053h,055h,045h,052h	; 662d  LOS JUECES. SUER
	defb 054h,045h,0ffh	; 663d

; ----------------------------------------------------------------------
; DATOS texto_no_lo_has_hecho_mal_pero_n_6640: NO LO HAS HECHO MAL, PERO NO
;   HAS LOGRADO VENCERLE POR KO. SEGUN TU ENTRENADOR, RICARDO, HAS HECHO LA
;   SIGUIENTE
;   0x6640..0x66c9  (137 bytes)
DATA_texto_no_lo_has_hecho_mal_pero_n_6640:
	defb 0feh,044h,0fch,003h,006h,04eh,04fh,020h,04ch,04fh,020h,048h,041h,053h,020h,048h	; 6640  .D...NO LO HAS H
	defb 045h,043h,048h,04fh,020h,04dh,041h,04ch,02ch,0fch,005h,006h,050h,045h,052h,04fh	; 6650  ECHO MAL,...PERO
	defb 020h,04eh,04fh,020h,048h,041h,053h,020h,04ch,04fh,047h,052h,041h,044h,04fh,0fch	; 6660   NO HAS LOGRADO.
	defb 007h,006h,056h,045h,04eh,043h,045h,052h,04ch,045h,020h,050h,04fh,052h,020h,04bh	; 6670  ..VENCERLE POR K
	defb 04fh,02eh,0fch,009h,006h,053h,045h,047h,055h,04eh,020h,054h,055h,020h,045h,04eh	; 6680  O....SEGUN TU EN
	defb 054h,052h,045h,04eh,041h,044h,04fh,052h,02ch,0fch,00bh,006h,052h,049h,043h,041h	; 6690  TRENADOR,...RICA
	defb 052h,044h,04fh,02ch,020h,048h,041h,053h,020h,048h,045h,043h,048h,04fh,020h,04ch	; 66a0  RDO, HAS HECHO L
	defb 041h,0fch,00dh,006h,053h,049h,047h,055h,049h,045h,04eh,054h,045h,020h,050h,055h	; 66b0  A...SIGUIENTE PU
	defb 04eh,054h,055h,041h,043h,049h,04fh,04eh,0ffh	; 66c0  NTUACION.

; ----------------------------------------------------------------------
; DATOS texto_muy_bien_has_logrado_vence_66C9: MUY BIEN HAS LOGRADO VENCERLE
;   POR KO. AHORA DISFRUTA TU VICTORIA
;   0x66c9..0x6719  (80 bytes)
DATA_texto_muy_bien_has_logrado_vence_66C9:
	defb 0feh,044h,0fch,003h,008h,04dh,055h,059h,020h,042h,049h,045h,04eh,0fch,005h,008h	; 66c9  .D...MUY BIEN...
	defb 048h,041h,053h,020h,04ch,04fh,047h,052h,041h,044h,04fh,0fch,007h,008h,056h,045h	; 66d9  HAS LOGRADO...VE
	defb 04eh,043h,045h,052h,04ch,045h,020h,050h,04fh,052h,020h,04bh,04fh,02eh,0fch,009h	; 66e9  NCERLE POR KO...
	defb 008h,041h,048h,04fh,052h,041h,0fch,00bh,008h,044h,049h,053h,046h,052h,055h,054h	; 66f9  .AHORA...DISFRUT
	defb 041h,020h,054h,055h,0fch,00dh,008h,056h,049h,043h,054h,04fh,052h,049h,041h,0ffh	; 6709  A TU...VICTORIA.

; ----------------------------------------------------------------------
; DATOS texto_has_vencido_por_ko_segun_r_6719: HAS VENCIDO POR KO. SEGUN
;   RICARDO, TU ENTRENADOR, YA PUEDES LUCHAR POR EL TITULO DE ESPA?A
;   0x6719..0x6783  (106 bytes)
DATA_texto_has_vencido_por_ko_segun_r_6719:
	defb 0feh,044h,0fch,003h,006h,048h,041h,053h,020h,056h,045h,04eh,043h,049h,044h,04fh	; 6719  .D...HAS VENCIDO
	defb 0fch,005h,006h,050h,04fh,052h,020h,04bh,04fh,02eh,0fch,007h,006h,053h,045h,047h	; 6729  ...POR KO....SEG
	defb 055h,04eh,020h,052h,049h,043h,041h,052h,044h,04fh,02ch,0fch,009h,006h,054h,055h	; 6739  UN RICARDO,...TU
	defb 020h,045h,04eh,054h,052h,045h,04eh,041h,044h,04fh,052h,02ch,020h,059h,041h,0fch	; 6749   ENTRENADOR, YA.
	defb 00bh,006h,050h,055h,045h,044h,045h,053h,020h,04ch,055h,043h,048h,041h,052h,020h	; 6759  ..PUEDES LUCHAR 
	defb 050h,04fh,052h,0fch,00dh,006h,045h,04ch,020h,054h,049h,054h,055h,04ch,04fh,020h	; 6769  POR...EL TITULO 
	defb 044h,045h,020h,045h,053h,050h,041h,03fh,041h,0ffh	; 6779  DE ESPA?A.

; ----------------------------------------------------------------------
; DATOS texto_no_lo_has_hecho_mal_pero_h_6783: NO LO HAS HECHO MAL, PERO HAS
;   PERDIDO POR KO. AHORA TENDRAS QUE VER COMO LO CELEBRA TU CONTRARIO
;   0x6783..0x67f3  (112 bytes)
DATA_texto_no_lo_has_hecho_mal_pero_h_6783:
	defb 0feh,044h,0fch,003h,006h,04eh,04fh,020h,04ch,04fh,020h,048h,041h,053h,020h,048h	; 6783  .D...NO LO HAS H
	defb 045h,043h,048h,04fh,020h,04dh,041h,04ch,02ch,0fch,005h,006h,050h,045h,052h,04fh	; 6793  ECHO MAL,...PERO
	defb 020h,048h,041h,053h,020h,050h,045h,052h,044h,049h,044h,04fh,0fch,007h,006h,050h	; 67a3   HAS PERDIDO...P
	defb 04fh,052h,020h,04bh,04fh,02eh,0fch,009h,006h,041h,048h,04fh,052h,041h,020h,054h	; 67b3  OR KO....AHORA T
	defb 045h,04eh,044h,052h,041h,053h,020h,051h,055h,045h,0fch,00bh,006h,056h,045h,052h	; 67c3  ENDRAS QUE...VER
	defb 020h,043h,04fh,04dh,04fh,020h,04ch,04fh,020h,043h,045h,04ch,045h,042h,052h,041h	; 67d3   COMO LO CELEBRA
	defb 0fch,00dh,006h,054h,055h,020h,043h,04fh,04eh,054h,052h,041h,052h,049h,04fh,0ffh	; 67e3  ...TU CONTRARIO.

; ----------------------------------------------------------------------
; DATOS texto_has_perdido_por_ko_segun_r_67F3: HAS PERDIDO POR KO SEGUN
;   RICARDO, TU ENTRENADOR, NO PUEDES LUCHAR POR EL TITULO DE ESPA?A
;   0x67f3..0x685d  (106 bytes)
DATA_texto_has_perdido_por_ko_segun_r_67F3:
	defb 0feh,044h,0fch,003h,006h,048h,041h,053h,020h,050h,045h,052h,044h,049h,044h,04fh	; 67f3  .D...HAS PERDIDO
	defb 020h,0fch,005h,006h,050h,04fh,052h,020h,04bh,04fh,0fch,007h,006h,053h,045h,047h	; 6803   ...POR KO...SEG
	defb 055h,04eh,020h,052h,049h,043h,041h,052h,044h,04fh,02ch,0fch,009h,006h,054h,055h	; 6813  UN RICARDO,...TU
	defb 020h,045h,04eh,054h,052h,045h,04eh,041h,044h,04fh,052h,02ch,020h,04eh,04fh,0fch	; 6823   ENTRENADOR, NO.
	defb 00bh,006h,050h,055h,045h,044h,045h,053h,020h,04ch,055h,043h,048h,041h,052h,020h	; 6833  ..PUEDES LUCHAR 
	defb 050h,04fh,052h,0fch,00dh,006h,045h,04ch,020h,054h,049h,054h,055h,04ch,04fh,020h	; 6843  POR...EL TITULO 
	defb 044h,045h,020h,045h,053h,050h,041h,03fh,041h,0ffh	; 6853  DE ESPA?A.

; ----------------------------------------------------------------------
; DATOS texto_muy_bien_has_vencido_por_k_685D: MUY BIEN HAS VENCIDO POR KO
;   TECNICO. AHORA DISFRUTA TU VICTORIA
;   0x685d..0x68ac  (79 bytes)
DATA_texto_muy_bien_has_vencido_por_k_685D:
	defb 0feh,044h,0fch,003h,008h,04dh,055h,059h,020h,042h,049h,045h,04eh,0fch,005h,008h	; 685d  .D...MUY BIEN...
	defb 048h,041h,053h,020h,056h,045h,04eh,043h,049h,044h,04fh,020h,050h,04fh,052h,0fch	; 686d  HAS VENCIDO POR.
	defb 007h,008h,04bh,04fh,020h,054h,045h,043h,04eh,049h,043h,04fh,02eh,0fch,009h,008h	; 687d  ..KO TECNICO....
	defb 041h,048h,04fh,052h,041h,0fch,00bh,008h,044h,049h,053h,046h,052h,055h,054h,041h	; 688d  AHORA...DISFRUTA
	defb 020h,054h,055h,0fch,00dh,008h,056h,049h,043h,054h,04fh,052h,049h,041h,0ffh	; 689d   TU...VICTORIA.

; ----------------------------------------------------------------------
; DATOS texto_has_vencido_por_ko_tecnico_68AC: HAS VENCIDO POR KO TECNICO.
;   SEGUN RICARDO, TU ENTRENADOR, YA PUEDES LUCHAR POR EL TITULO DE ESPA?A
;   0x68ac..0x691e  (114 bytes)
DATA_texto_has_vencido_por_ko_tecnico_68AC:
	defb 0feh,044h,0fch,003h,006h,048h,041h,053h,020h,056h,045h,04eh,043h,049h,044h,04fh	; 68ac  .D...HAS VENCIDO
	defb 0fch,005h,006h,050h,04fh,052h,020h,04bh,04fh,020h,054h,045h,043h,04eh,049h,043h	; 68bc  ...POR KO TECNIC
	defb 04fh,02eh,0fch,007h,006h,053h,045h,047h,055h,04eh,020h,052h,049h,043h,041h,052h	; 68cc  O....SEGUN RICAR
	defb 044h,04fh,02ch,0fch,009h,006h,054h,055h,020h,045h,04eh,054h,052h,045h,04eh,041h	; 68dc  DO,...TU ENTRENA
	defb 044h,04fh,052h,02ch,020h,059h,041h,0fch,00bh,006h,050h,055h,045h,044h,045h,053h	; 68ec  DOR, YA...PUEDES
	defb 020h,04ch,055h,043h,048h,041h,052h,020h,050h,04fh,052h,0fch,00dh,006h,045h,04ch	; 68fc   LUCHAR POR...EL
	defb 020h,054h,049h,054h,055h,04ch,04fh,020h,044h,045h,020h,045h,053h,050h,041h,03fh	; 690c   TITULO DE ESPA?
	defb 041h,0ffh	; 691c

; ----------------------------------------------------------------------
; DATOS texto_no_lo_has_hecho_mal_pero_h_691E: NO LO HAS HECHO MAL, PERO HAS
;   PERDIDO POR KO TECNICO. AHORA TENDRAS QUE VER COMO LO CELEBRA TU CONTRARIO
;   0x691e..0x6996  (120 bytes)
DATA_texto_no_lo_has_hecho_mal_pero_h_691E:
	defb 0feh,044h,0fch,003h,006h,04eh,04fh,020h,04ch,04fh,020h,048h,041h,053h,020h,048h	; 691e  .D...NO LO HAS H
	defb 045h,043h,048h,04fh,020h,04dh,041h,04ch,02ch,0fch,005h,006h,050h,045h,052h,04fh	; 692e  ECHO MAL,...PERO
	defb 020h,048h,041h,053h,020h,050h,045h,052h,044h,049h,044h,04fh,020h,050h,04fh,052h	; 693e   HAS PERDIDO POR
	defb 0fch,007h,006h,04bh,04fh,020h,054h,045h,043h,04eh,049h,043h,04fh,02eh,0fch,009h	; 694e  ...KO TECNICO...
	defb 006h,041h,048h,04fh,052h,041h,020h,054h,045h,04eh,044h,052h,041h,053h,020h,051h	; 695e  .AHORA TENDRAS Q
	defb 055h,045h,0fch,00bh,006h,056h,045h,052h,020h,043h,04fh,04dh,04fh,020h,04ch,04fh	; 696e  UE...VER COMO LO
	defb 020h,043h,045h,04ch,045h,042h,052h,041h,0fch,00dh,006h,054h,055h,020h,043h,04fh	; 697e   CELEBRA...TU CO
	defb 04eh,054h,052h,041h,052h,049h,04fh,0ffh	; 698e  NTRARIO.

; ----------------------------------------------------------------------
; DATOS texto_has_perdido_por_ko_tecnico_6996: HAS PERDIDO POR KO TECNICO.
;   SEGUN RICARDO, TU ENTRENADOR, NO PUEDES LUCHAR POR EL TITULO DE ESPA?A
;   0x6996..0x6a09  (115 bytes)
DATA_texto_has_perdido_por_ko_tecnico_6996:
	defb 0feh,044h,0fch,003h,006h,048h,041h,053h,020h,050h,045h,052h,044h,049h,044h,04fh	; 6996  .D...HAS PERDIDO
	defb 020h,0fch,005h,006h,050h,04fh,052h,020h,04bh,04fh,020h,054h,045h,043h,04eh,049h	; 69a6   ...POR KO TECNI
	defb 043h,04fh,02eh,0fch,007h,006h,053h,045h,047h,055h,04eh,020h,052h,049h,043h,041h	; 69b6  CO....SEGUN RICA
	defb 052h,044h,04fh,02ch,0fch,009h,006h,054h,055h,020h,045h,04eh,054h,052h,045h,04eh	; 69c6  RDO,...TU ENTREN
	defb 041h,044h,04fh,052h,02ch,020h,04eh,04fh,0fch,00bh,006h,050h,055h,045h,044h,045h	; 69d6  ADOR, NO...PUEDE
	defb 053h,020h,04ch,055h,043h,048h,041h,052h,020h,050h,04fh,052h,0fch,00dh,006h,045h	; 69e6  S LUCHAR POR...E
	defb 04ch,020h,054h,049h,054h,055h,04ch,04fh,020h,044h,045h,020h,045h,053h,050h,041h	; 69f6  L TITULO DE ESPA
	defb 03fh,041h,0ffh	; 6a06

; ----------------------------------------------------------------------
; DATOS texto_y_el_ganador_es_6A09: Y EL GANADOR ES....
;   0x6a09..0x6a22  (25 bytes)
DATA_texto_y_el_ganador_es_6A09:
	defb 0feh,042h,0fch,00eh,005h,059h,020h,045h,04ch,020h,047h,041h,04eh,041h,044h,04fh	; 6a09  .B...Y EL GANADO
	defb 052h,020h,045h,053h,02eh,02eh,02eh,02eh,0ffh	; 6a19  R ES.....

; ----------------------------------------------------------------------
; DATOS texto_con_lo_que_6A22: CON LO QUE....
;   0x6a22..0x6a3a  (24 bytes)
DATA_texto_con_lo_que_6A22:
	defb 0feh,042h,0fch,00eh,005h,020h,020h,020h,020h,043h,04fh,04eh,020h,04ch,04fh,020h	; 6a22  .B...    CON LO 
	defb 051h,055h,045h,02eh,02eh,02eh,02eh,0ffh	; 6a32  QUE.....

; ----------------------------------------------------------------------
; DATOS texto_muy_bien_hecho_has_consegu_6A3A: MUY BIEN HECHO. HAS CONSEGUIDO
;   ALCANZAR EL CINTURON UNIFICADO DE LA CATEGORIA DE LOS PESOS LIGEROS
;   0x6a3a..0x6aaa  (112 bytes)
DATA_texto_muy_bien_hecho_has_consegu_6A3A:
	defb 0feh,042h,0fch,003h,006h,04dh,055h,059h,020h,042h,049h,045h,04eh,020h,048h,045h	; 6a3a  .B...MUY BIEN HE
	defb 043h,048h,04fh,02eh,020h,048h,041h,053h,0fch,005h,006h,043h,04fh,04eh,053h,045h	; 6a4a  CHO. HAS...CONSE
	defb 047h,055h,049h,044h,04fh,020h,041h,04ch,043h,041h,04eh,05ah,041h,052h,0fch,007h	; 6a5a  GUIDO ALCANZAR..
	defb 006h,045h,04ch,020h,043h,049h,04eh,054h,055h,052h,04fh,04eh,020h,055h,04eh,049h	; 6a6a  .EL CINTURON UNI
	defb 046h,049h,043h,041h,044h,04fh,0fch,009h,006h,044h,045h,020h,04ch,041h,020h,043h	; 6a7a  FICADO...DE LA C
	defb 041h,054h,045h,047h,04fh,052h,049h,041h,020h,044h,045h,0fch,00bh,006h,04ch,04fh	; 6a8a  ATEGORIA DE...LO
	defb 053h,020h,050h,045h,053h,04fh,053h,020h,04ch,049h,047h,045h,052h,04fh,053h,0ffh	; 6a9a  S PESOS LIGEROS.

; ----------------------------------------------------------------------
; DATOS texto_player1_player2_6AAA: PLAYER1: PLAYER2:
;   0x6aaa..0x6ac5  (27 bytes)
DATA_texto_player1_player2_6AAA:
	defb 0feh,043h,0fch,005h,005h,050h,04ch,041h,059h,045h,052h,031h,03ah,020h,0fch,009h	; 6aaa  .C...PLAYER1: ..
	defb 005h,050h,04ch,041h,059h,045h,052h,032h,03ah,020h,0ffh	; 6aba  .PLAYER2: .

; ----------------------------------------------------------------------
; DATOS texto_sparr_6AC5: SPARR
;   0x6ac5..0x6ad3  (14 bytes)
DATA_texto_sparr_6AC5:
	defb 0feh,047h,0fch,009h,00eh,053h,050h,041h,052h,052h,0fch,005h,00eh,0ffh	; 6ac5  .G...SPARR....

; ----------------------------------------------------------------------
; DATOS texto_poli_6AD3: POLI
;   0x6ad3..0x6ae1  (14 bytes)
DATA_texto_poli_6AD3:
	defb 0feh,047h,0fch,005h,00eh,050h,04fh,04ch,049h,020h,0fch,009h,00eh,0ffh	; 6ad3  .G...POLI ....

; ----------------------------------------------------------------------
; DATOS texto_hueco_6AE1: Lineas de color
;   0x6ae1..0x6ae5  (4 bytes)
DATA_texto_hueco_6AE1:
	defb 0fdh,034h,05eh,0ffh	; 6ae1

; ----------------------------------------------------------------------
; DATOS nombres_cortos: Los seis rivales, de cinco letras
;   0x6ae5..0x6b03  (30 bytes)
DATA_nombres_cortos:
	defb 053h,050h,041h,052h,052h,04ah,02eh,041h,02eh,048h,04ch,055h,043h,041h,053h,042h	; 6ae5  SPARRJ.A.HLUCASB
	defb 04fh,020h,04ah,02eh,043h,041h,053h,053h,049h,057h,048h,049h,054h,041h	; 6af5  O J.CASSIWHITA

; ----------------------------------------------------------------------
; DATOS parejas_del_cartel: Que dos caras salen
;   0x6b03..0x6b0f  (12 bytes)
DATA_parejas_del_cartel:
	defb 007h,000h,007h,001h,007h,002h,003h,007h,004h,007h,007h,005h	; 6b03  ............

; ----------------------------------------------------------------------
; DATOS carteles_del_titulo: El texto de cada combate
;   0x6b0f..0x6b1b  (12 bytes)
DATA_carteles_del_titulo:
	defb 01bh,06bh,079h,06bh,0cch,06bh,01dh,06ch,069h,06ch,0b8h,06ch	; 6b0f  .kyk.k.lil.l

; ----------------------------------------------------------------------
; DATOS texto_entrenamiento_con_sparring_6B1B: ENTRENAMIENTO CON SPARRING NO
;   PODRAS LUCHAR HASTA QUE NO SEAS CAPAZ DE VENCERLO.
;   0x6b1b..0x6b79  (94 bytes)
DATA_texto_entrenamiento_con_sparring_6B1B:
	defb 0feh,044h,0fch,003h,007h,045h,04eh,054h,052h,045h,04eh,041h,04dh,049h,045h,04eh	; 6b1b  .D...ENTRENAMIEN
	defb 054h,04fh,0fch,005h,007h,043h,04fh,04eh,020h,053h,050h,041h,052h,052h,049h,04eh	; 6b2b  TO...CON SPARRIN
	defb 047h,0fch,007h,007h,04eh,04fh,020h,050h,04fh,044h,052h,041h,053h,020h,04ch,055h	; 6b3b  G...NO PODRAS LU
	defb 043h,048h,041h,052h,0fch,009h,007h,048h,041h,053h,054h,041h,020h,051h,055h,045h	; 6b4b  CHAR...HASTA QUE
	defb 020h,04eh,04fh,020h,053h,045h,041h,053h,0fch,00bh,007h,043h,041h,050h,041h,05ah	; 6b5b   NO SEAS...CAPAZ
	defb 020h,044h,045h,020h,056h,045h,04eh,043h,045h,052h,04ch,04fh,02eh,0ffh	; 6b6b   DE VENCERLO..

; ----------------------------------------------------------------------
; DATOS texto_campeonato_de_espa_a_aspir_6B79: CAMPEONATO DE ESPA?A ASPIRANTE:
;   POLI DIAZ CAMPEON: JOSE A. HERNANDO
;   0x6b79..0x6bcc  (83 bytes)
DATA_texto_campeonato_de_espa_a_aspir_6B79:
	defb 0feh,044h,0fch,003h,005h,043h,041h,04dh,050h,045h,04fh,04eh,041h,054h,04fh,020h	; 6b79  .D...CAMPEONATO 
	defb 044h,045h,020h,045h,053h,050h,041h,03fh,041h,0fch,006h,005h,041h,053h,050h,049h	; 6b89  DE ESPA?A...ASPI
	defb 052h,041h,04eh,054h,045h,03ah,0fch,008h,005h,020h,050h,04fh,04ch,049h,020h,044h	; 6b99  RANTE:... POLI D
	defb 049h,041h,05ah,0fch,00bh,005h,043h,041h,04dh,050h,045h,04fh,04eh,03ah,0fch,00dh	; 6ba9  IAZ...CAMPEON:..
	defb 005h,020h,04ah,04fh,053h,045h,020h,041h,02eh,020h,048h,045h,052h,04eh,041h,04eh	; 6bb9  . JOSE A. HERNAN
	defb 044h,04fh,0ffh	; 6bc9

; ----------------------------------------------------------------------
; DATOS texto_campeonato_de_europa_aspir_6BCC: CAMPEONATO DE EUROPA ASPIRANTE:
;   POLI DIAZ CAMPEON: LUCAS DE LORENZI
;   0x6bcc..0x6c1d  (81 bytes)
DATA_texto_campeonato_de_europa_aspir_6BCC:
	defb 0feh,044h,0fch,003h,005h,043h,041h,04dh,050h,045h,04fh,04eh,041h,054h,04fh,020h	; 6bcc  .D...CAMPEONATO 
	defb 044h,045h,020h,045h,055h,052h,04fh,050h,041h,0fch,006h,005h,041h,053h,050h,049h	; 6bdc  DE EUROPA...ASPI
	defb 052h,041h,04eh,054h,045h,03ah,0fch,008h,005h,050h,04fh,04ch,049h,020h,044h,049h	; 6bec  RANTE:...POLI DI
	defb 041h,05ah,0fch,00bh,005h,043h,041h,04dh,050h,045h,04fh,04eh,03ah,0fch,00dh,005h	; 6bfc  AZ...CAMPEON:...
	defb 04ch,055h,043h,041h,053h,020h,044h,045h,020h,04ch,04fh,052h,045h,04eh,05ah,049h	; 6c0c  LUCAS DE LORENZI
	defb 0ffh	; 6c1c

; ----------------------------------------------------------------------
; DATOS texto_campeonato_de_europa_aspir_6C1D: CAMPEONATO DE EUROPA ASPIRANTE:
;   BO JACOBSEN CAMPEON: POLI DIAZ
;   0x6c1d..0x6c69  (76 bytes)
DATA_texto_campeonato_de_europa_aspir_6C1D:
	defb 0feh,044h,0fch,003h,005h,043h,041h,04dh,050h,045h,04fh,04eh,041h,054h,04fh,020h	; 6c1d  .D...CAMPEONATO 
	defb 044h,045h,020h,045h,055h,052h,04fh,050h,041h,0fch,006h,005h,041h,053h,050h,049h	; 6c2d  DE EUROPA...ASPI
	defb 052h,041h,04eh,054h,045h,03ah,0fch,008h,005h,042h,04fh,020h,04ah,041h,043h,04fh	; 6c3d  RANTE:...BO JACO
	defb 042h,053h,045h,04eh,0fch,00bh,005h,043h,041h,04dh,050h,045h,04fh,04eh,03ah,0fch	; 6c4d  BSEN...CAMPEON:.
	defb 00dh,005h,050h,04fh,04ch,049h,020h,044h,049h,041h,05ah,0ffh	; 6c5d  ..POLI DIAZ.

; ----------------------------------------------------------------------
; DATOS texto_campeonato_de_europa_aspir_6C69: CAMPEONATO DE EUROPA ASPIRANTE:
;   ESTEFANO CASSI CAMPEON: POLI DIAZ
;   0x6c69..0x6cb8  (79 bytes)
DATA_texto_campeonato_de_europa_aspir_6C69:
	defb 0feh,044h,0fch,003h,005h,043h,041h,04dh,050h,045h,04fh,04eh,041h,054h,04fh,020h	; 6c69  .D...CAMPEONATO 
	defb 044h,045h,020h,045h,055h,052h,04fh,050h,041h,0fch,006h,005h,041h,053h,050h,049h	; 6c79  DE EUROPA...ASPI
	defb 052h,041h,04eh,054h,045h,03ah,0fch,008h,005h,045h,053h,054h,045h,046h,041h,04eh	; 6c89  RANTE:...ESTEFAN
	defb 04fh,020h,043h,041h,053h,053h,049h,0fch,00bh,005h,043h,041h,04dh,050h,045h,04fh	; 6c99  O CASSI...CAMPEO
	defb 04eh,03ah,0fch,00dh,005h,050h,04fh,04ch,049h,020h,044h,049h,041h,05ah,0ffh	; 6ca9  N:...POLI DIAZ.

; ----------------------------------------------------------------------
; DATOS texto_campeonato_del_mundo_aspir_6CB8: CAMPEONATO DEL MUNDO ASPIRANTE:
;   POLI DIAZ CAMPEON: WHITAKER
;   0x6cb8..0x6d01  (73 bytes)
DATA_texto_campeonato_del_mundo_aspir_6CB8:
	defb 0feh,044h,0fch,003h,005h,043h,041h,04dh,050h,045h,04fh,04eh,041h,054h,04fh,020h	; 6cb8  .D...CAMPEONATO 
	defb 044h,045h,04ch,020h,04dh,055h,04eh,044h,04fh,0fch,006h,005h,041h,053h,050h,049h	; 6cc8  DEL MUNDO...ASPI
	defb 052h,041h,04eh,054h,045h,03ah,0fch,008h,005h,050h,04fh,04ch,049h,020h,044h,049h	; 6cd8  RANTE:...POLI DI
	defb 041h,05ah,0fch,00bh,005h,043h,041h,04dh,050h,045h,04fh,04eh,03ah,0fch,00dh,005h	; 6ce8  AZ...CAMPEON:...
	defb 057h,048h,049h,054h,041h,04bh,045h,052h,0ffh	; 6cf8  WHITAKER.

; ----------------------------------------------------------------------
; DATOS fichas_de_boxeador: El texto de cada uno
;   0x6d01..0x6d11  (16 bytes)
DATA_fichas_de_boxeador:
	defb 000h,000h,011h,06dh,070h,06dh,0d1h,06dh,029h,06eh,087h,06eh,0e0h,06eh,0e0h,06eh	; 6d01  ...mpm.m)n.n.n.n

; ----------------------------------------------------------------------
; DATOS texto_jose_a_hernando_espa_ol_n_6D11: JOSE A. HERNANDO ESPA?OL N.
;   COMBATES: 15 GANADOS: 14 PERDIDOS: 0 NULOS: 1
;   0x6d11..0x6d70  (95 bytes)
DATA_texto_jose_a_hernando_espa_ol_n_6D11:
	defb 0feh,044h,0fch,003h,00ah,04ah,04fh,053h,045h,020h,041h,02eh,020h,048h,045h,052h	; 6d11  .D...JOSE A. HER
	defb 04eh,041h,04eh,044h,04fh,0fch,005h,00ch,045h,053h,050h,041h,03fh,04fh,04ch,0fch	; 6d21  NANDO...ESPA?OL.
	defb 007h,005h,04eh,02eh,020h,043h,04fh,04dh,042h,041h,054h,045h,053h,03ah,020h,031h	; 6d31  ..N. COMBATES: 1
	defb 035h,0fch,009h,005h,047h,041h,04eh,041h,044h,04fh,053h,03ah,020h,020h,031h,034h	; 6d41  5...GANADOS:  14
	defb 0fch,00bh,005h,050h,045h,052h,044h,049h,044h,04fh,053h,03ah,020h,020h,030h,0fch	; 6d51  ...PERDIDOS:  0.
	defb 00dh,005h,04eh,055h,04ch,04fh,053h,03ah,020h,020h,020h,020h,020h,031h,0ffh	; 6d61  ..NULOS:     1.

; ----------------------------------------------------------------------
; DATOS texto_luccas_de_lorenzi_italiano_6D70: LUCCAS DE LORENZI ITALIANO N.
;   COMBATES: 29 GANADOS: 28 PERDIDOS: 1 NULOS: 0
;   0x6d70..0x6dd1  (97 bytes)
DATA_texto_luccas_de_lorenzi_italiano_6D70:
	defb 0feh,044h,0fch,003h,00ah,04ch,055h,043h,043h,041h,053h,020h,044h,045h,020h,04ch	; 6d70  .D...LUCCAS DE L
	defb 04fh,052h,045h,04eh,05ah,049h,0fch,005h,00ch,049h,054h,041h,04ch,049h,041h,04eh	; 6d80  ORENZI...ITALIAN
	defb 04fh,0fch,007h,005h,04eh,02eh,020h,043h,04fh,04dh,042h,041h,054h,045h,053h,03ah	; 6d90  O...N. COMBATES:
	defb 020h,032h,039h,0fch,009h,005h,047h,041h,04eh,041h,044h,04fh,053h,03ah,020h,020h	; 6da0   29...GANADOS:  
	defb 032h,038h,0fch,00bh,005h,050h,045h,052h,044h,049h,044h,04fh,053h,03ah,020h,020h	; 6db0  28...PERDIDOS:  
	defb 031h,0fch,00dh,005h,04eh,055h,04ch,04fh,053h,03ah,020h,020h,020h,020h,020h,030h	; 6dc0  1...NULOS:     0
	defb 0ffh	; 6dd0

; ----------------------------------------------------------------------
; DATOS texto_bo_jaconsen_danes_n_combat_6DD1: BO JACONSEN DANES N. COMBATES:
;   32 GANADOS: 31 PERDIDOS: 1 NULOS: 0
;   0x6dd1..0x6e29  (88 bytes)
DATA_texto_bo_jaconsen_danes_n_combat_6DD1:
	defb 0feh,044h,0fch,003h,00ah,042h,04fh,020h,04ah,041h,043h,04fh,04eh,053h,045h,04eh	; 6dd1  .D...BO JACONSEN
	defb 0fch,005h,00ch,044h,041h,04eh,045h,053h,0fch,007h,005h,04eh,02eh,020h,043h,04fh	; 6de1  ...DANES...N. CO
	defb 04dh,042h,041h,054h,045h,053h,03ah,020h,033h,032h,0fch,009h,005h,047h,041h,04eh	; 6df1  MBATES: 32...GAN
	defb 041h,044h,04fh,053h,03ah,020h,020h,033h,031h,0fch,00bh,005h,050h,045h,052h,044h	; 6e01  ADOS:  31...PERD
	defb 049h,044h,04fh,053h,03ah,020h,020h,031h,0fch,00dh,005h,04eh,055h,04ch,04fh,053h	; 6e11  IDOS:  1...NULOS
	defb 03ah,020h,020h,020h,020h,020h,030h,0ffh	; 6e21  :     0.

; ----------------------------------------------------------------------
; DATOS texto_stephano_cassi_italiano_n_6E29: STEPHANO CASSI ITALIANO N.
;   COMBATES: 29 GANADOS: 29 PERDIDOS: 0 NULOS: 0
;   0x6e29..0x6e87  (94 bytes)
DATA_texto_stephano_cassi_italiano_n_6E29:
	defb 0feh,044h,0fch,003h,00ah,053h,054h,045h,050h,048h,041h,04eh,04fh,020h,043h,041h	; 6e29  .D...STEPHANO CA
	defb 053h,053h,049h,0fch,005h,00ch,049h,054h,041h,04ch,049h,041h,04eh,04fh,0fch,007h	; 6e39  SSI...ITALIANO..
	defb 005h,04eh,02eh,020h,043h,04fh,04dh,042h,041h,054h,045h,053h,03ah,020h,032h,039h	; 6e49  .N. COMBATES: 29
	defb 0fch,009h,005h,047h,041h,04eh,041h,044h,04fh,053h,03ah,020h,020h,032h,039h,0fch	; 6e59  ...GANADOS:  29.
	defb 00bh,005h,050h,045h,052h,044h,049h,044h,04fh,053h,03ah,020h,020h,030h,0fch,00dh	; 6e69  ..PERDIDOS:  0..
	defb 005h,04eh,055h,04ch,04fh,053h,03ah,020h,020h,020h,020h,020h,030h,0ffh	; 6e79  .NULOS:     0.

; ----------------------------------------------------------------------
; DATOS texto_whitaker_americano_n_comba_6E87: WHITAKER AMERICANO N. COMBATES:
;   34 GANADOS: 34 PERDIDOS: 0 NULOS: 0
;   0x6e87..0x6ee0  (89 bytes)
DATA_texto_whitaker_americano_n_comba_6E87:
	defb 0feh,044h,0fch,003h,00ah,057h,048h,049h,054h,041h,04bh,045h,052h,0fch,005h,00ch	; 6e87  .D...WHITAKER...
	defb 041h,04dh,045h,052h,049h,043h,041h,04eh,04fh,0fch,007h,005h,04eh,02eh,020h,043h	; 6e97  AMERICANO...N. C
	defb 04fh,04dh,042h,041h,054h,045h,053h,03ah,020h,033h,034h,0fch,009h,005h,047h,041h	; 6ea7  OMBATES: 34...GA
	defb 04eh,041h,044h,04fh,053h,03ah,020h,020h,033h,034h,0fch,00bh,005h,050h,045h,052h	; 6eb7  NADOS:  34...PER
	defb 044h,049h,044h,04fh,053h,03ah,020h,020h,030h,0fch,00dh,005h,04eh,055h,04ch,04fh	; 6ec7  DIDOS:  0...NULO
	defb 053h,03ah,020h,020h,020h,020h,020h,030h,0ffh	; 6ed7  S:     0.

; ----------------------------------------------------------------------
; DATOS texto_poli_diaz_espa_ol_n_combat_6EE0: POLI DIAZ ESPA?OL N. COMBATES:
;   6 GANADOS: 6 PERDIDOS: 0 NULOS: 0
;   0x6ee0..0x6f38  (88 bytes)
DATA_texto_poli_diaz_espa_ol_n_combat_6EE0:
	defb 0feh,044h,0fch,003h,00ah,050h,04fh,04ch,049h,020h,044h,049h,041h,05ah,0fch,005h	; 6ee0  .D...POLI DIAZ..
	defb 00ch,045h,053h,050h,041h,03fh,04fh,04ch,0fch,007h,005h,04eh,02eh,020h,043h,04fh	; 6ef0  .ESPA?OL...N. CO
	defb 04dh,042h,041h,054h,045h,053h,03ah,020h,020h,036h,0fch,009h,005h,047h,041h,04eh	; 6f00  MBATES:  6...GAN
	defb 041h,044h,04fh,053h,03ah,020h,020h,020h,036h,0fch,00bh,005h,050h,045h,052h,044h	; 6f10  ADOS:   6...PERD
	defb 049h,044h,04fh,053h,03ah,020h,020h,030h,0fch,00dh,005h,04eh,055h,04ch,04fh,053h	; 6f20  IDOS:  0...NULOS
	defb 03ah,020h,020h,020h,020h,020h,030h,0ffh	; 6f30  :     0.

; ----------------------------------------------------------------------
; DATOS combates_de_poli: Cuantos lleva antes de cada uno
;   0x6f38..0x6f3d  (5 bytes)
DATA_combates_de_poli:
	defb 006h,016h,018h,01ch,01eh	; 6f38

; ----------------------------------------------------------------------
; DATOS texto_arbitro_alberto_ochoa_espa_6F3D: ARBITRO: ALBERTO OCHOA ESPA?OL
;   CATEGORIA: NACIONAL
;   0x6f3d..0x6f7b  (62 bytes)
DATA_texto_arbitro_alberto_ochoa_espa_6F3D:
	defb 0feh,044h,0fch,003h,005h,041h,052h,042h,049h,054h,052h,04fh,03ah,020h,041h,04ch	; 6f3d  .D...ARBITRO: AL
	defb 042h,045h,052h,054h,04fh,020h,04fh,043h,048h,04fh,041h,0fch,005h,00ch,045h,053h	; 6f4d  BERTO OCHOA...ES
	defb 050h,041h,03fh,04fh,04ch,0fch,007h,005h,043h,041h,054h,045h,047h,04fh,052h,049h	; 6f5d  PA?OL...CATEGORI
	defb 041h,03ah,0fch,009h,005h,04eh,041h,043h,049h,04fh,04eh,041h,04ch,0ffh	; 6f6d  A:...NACIONAL.

; ----------------------------------------------------------------------
; DATOS arbitros: El texto de los cuatro
;   0x6f7b..0x6f83  (8 bytes)
DATA_arbitros:
	defb 083h,06fh,0c5h,06fh,006h,070h,0c5h,06fh	; 6f7b  .o.o.p.o

; ----------------------------------------------------------------------
; DATOS texto_arb_charles_castro_america_6F83: ARB: CHARLES CASTRO AMERICANO
;   CATEGORIA: INTERNACIONAL
;   0x6f83..0x6fc5  (66 bytes)
DATA_texto_arb_charles_castro_america_6F83:
	defb 0feh,044h,0fch,003h,005h,041h,052h,042h,03ah,020h,043h,048h,041h,052h,04ch,045h	; 6f83  .D...ARB: CHARLE
	defb 053h,020h,043h,041h,053h,054h,052h,04fh,0fch,005h,00ch,041h,04dh,045h,052h,049h	; 6f93  S CASTRO...AMERI
	defb 043h,041h,04eh,04fh,0fch,007h,005h,043h,041h,054h,045h,047h,04fh,052h,049h,041h	; 6fa3  CANO...CATEGORIA
	defb 03ah,0fch,009h,005h,049h,04eh,054h,045h,052h,04eh,041h,043h,049h,04fh,04eh,041h	; 6fb3  :...INTERNACIONA
	defb 04ch,0ffh	; 6fc3

; ----------------------------------------------------------------------
; DATOS texto_arb_konstandin_igor_france_6FC5: ARB: KONSTANDIN IGOR FRANCES
;   CATEGORIA: INTERNACIONAL
;   0x6fc5..0x7006  (65 bytes)
DATA_texto_arb_konstandin_igor_france_6FC5:
	defb 0feh,044h,0fch,003h,005h,041h,052h,042h,03ah,020h,04bh,04fh,04eh,053h,054h,041h	; 6fc5  .D...ARB: KONSTA
	defb 04eh,044h,049h,04eh,020h,049h,047h,04fh,052h,0fch,005h,00ch,046h,052h,041h,04eh	; 6fd5  NDIN IGOR...FRAN
	defb 043h,045h,053h,0fch,007h,005h,043h,041h,054h,045h,047h,04fh,052h,049h,041h,03ah	; 6fe5  CES...CATEGORIA:
	defb 0fch,009h,005h,049h,04eh,054h,045h,052h,04eh,041h,043h,049h,04fh,04eh,041h,04ch	; 6ff5  ...INTERNACIONAL
	defb 0ffh	; 7005

; ----------------------------------------------------------------------
; DATOS texto_arb_michael_kuskrich_alema_7006: ARB: MICHAEL KUSKRICH ALEMAN
;   CATEGORIA: INTERNACIONAL
;   0x7006..0x7047  (65 bytes)
DATA_texto_arb_michael_kuskrich_alema_7006:
	defb 0feh,044h,0fch,003h,005h,041h,052h,042h,03ah,020h,04dh,049h,043h,048h,041h,045h	; 7006  .D...ARB: MICHAE
	defb 04ch,020h,04bh,055h,053h,04bh,052h,049h,043h,048h,0fch,005h,00ch,041h,04ch,045h	; 7016  L KUSKRICH...ALE
	defb 04dh,041h,04eh,0fch,007h,005h,043h,041h,054h,045h,047h,04fh,052h,049h,041h,03ah	; 7026  MAN...CATEGORIA:
	defb 0fch,009h,005h,049h,04eh,054h,045h,052h,04eh,041h,043h,049h,04fh,04eh,041h,04ch	; 7036  ...INTERNACIONAL
	defb 0ffh	; 7046

; ----------------------------------------------------------------------
; DATOS texto_siguiente_asalto_7047: SIGUIENTE ASALTO
;   0x7047..0x705d  (22 bytes)
DATA_texto_siguiente_asalto_7047:
	defb 0feh,044h,0fch,00bh,008h,053h,049h,047h,055h,049h,045h,04eh,054h,045h,020h,041h	; 7047  .D...SIGUIENTE A
	defb 053h,041h,04ch,054h,04fh,0ffh	; 7057

; ----------------------------------------------------------------------
; DATOS golpes: Nueve direcciones por cuatro distancias: postura, danio y
;   donde
;   0x705d..0x70c9  (108 bytes)
DATA_golpes:
	defb 007h,000h,080h,007h,000h,080h,007h,000h,080h,007h,000h,080h,0feh,002h,010h,0feh	; 705d  ................
	defb 003h,010h,00dh,009h,010h,00dh,000h,010h,00ah,006h,004h,00ah,006h,004h,00ch,006h	; 706d  ................
	defb 001h,00ch,000h,001h,011h,006h,008h,011h,006h,008h,011h,006h,002h,011h,000h,002h	; 707d  ................
	defb 00eh,004h,080h,00fh,006h,080h,00eh,008h,080h,00fh,000h,080h,011h,007h,008h,011h	; 708d  ................
	defb 007h,008h,011h,008h,008h,011h,000h,010h,010h,007h,002h,010h,007h,002h,010h,008h	; 709d  ................
	defb 002h,010h,000h,002h,00eh,009h,040h,00eh,009h,040h,00eh,009h,040h,00eh,000h,040h	; 70ad  ......@..@..@..@
	defb 00fh,008h,020h,00fh,008h,020h,00fh,009h,020h,00fh,000h,020h	; 70bd  .. .. .. .. 

; ----------------------------------------------------------------------
; DATOS guardias: Lo mismo, con la guardia puesta: postura, cuanto y que tapa
;   0x70c9..0x7135  (108 bytes)
DATA_guardias:
	defb 000h,003h,01fh,000h,003h,01fh,000h,003h,01fh,000h,000h,01fh,000h,005h,01fh,000h	; 70c9  ................
	defb 005h,01fh,000h,005h,01fh,000h,000h,01fh,000h,00ah,01fh,000h,00ah,01fh,000h,00ah	; 70d9  ................
	defb 01fh,000h,000h,01fh,000h,00ah,01fh,000h,00ah,01fh,000h,00ah,01fh,000h,000h,01fh	; 70e9  ................
	defb 007h,007h,0e0h,006h,00ah,01fh,006h,00ah,01fh,006h,000h,01fh,000h,007h,0e0h,008h	; 70f9  ................
	defb 00ah,040h,008h,00ah,040h,008h,000h,040h,000h,007h,0e0h,009h,00ah,020h,009h,00ah	; 7109  .@..@..@..... ..
	defb 020h,009h,000h,020h,000h,008h,01fh,004h,008h,01fh,004h,009h,01fh,004h,000h,01fh	; 7119   .. ............
	defb 000h,008h,01fh,005h,008h,01fh,005h,009h,01fh,005h,000h,01fh	; 7129  ............

; ----------------------------------------------------------------------
; DATOS figura_7135: la chica del cartel: 2 piezas, con su sitio y su dibujo
;   0x7135..0x7140  (11 bytes)
DATA_figura_7135:
	defb 03ah,018h,002h,000h,005h,045h,033h,00eh,000h,05bh,02fh	; 7135  :....E3..[/

; ----------------------------------------------------------------------
; DATOS figura_7140: la chica del cartel: 2 piezas, con su sitio y su dibujo
;   0x7140..0x714b  (11 bytes)
DATA_figura_7140:
	defb 03ah,018h,002h,001h,004h,023h,033h,00eh,000h,031h,032h	; 7140  :....#3..12

; ----------------------------------------------------------------------
; DATOS figura_714B: la chica del cartel: 2 piezas, con su sitio y su dibujo
;   0x714b..0x7156  (11 bytes)
DATA_figura_714B:
	defb 03ah,018h,002h,000h,004h,023h,033h,00dh,000h,03fh,031h	; 714b  :....#3..?1

; ----------------------------------------------------------------------
; DATOS figura_7156: la chica del cartel: 2 piezas, con su sitio y su dibujo
;   0x7156..0x7161  (11 bytes)
DATA_figura_7156:
	defb 03ah,018h,002h,001h,004h,023h,033h,00eh,000h,04dh,030h	; 7156  :....#3..M0

; ----------------------------------------------------------------------
; DATOS publico_figura_7161: uno del publico: 2 piezas, con su sitio y su
;   dibujo
;   0x7161..0x716c  (11 bytes)
DATA_publico_figura_7161:
	defb 028h,018h,002h,008h,000h,04dh,034h,018h,008h,093h,035h	; 7161  (....M4...5

; ----------------------------------------------------------------------
; DATOS publico_figura_716C: 2 piezas: uno del publico
;   0x716c..0x7177  (11 bytes)
DATA_publico_figura_716C:
	defb 028h,018h,002h,008h,000h,0afh,034h,018h,008h,093h,035h	; 716c  (.....4...5

; ----------------------------------------------------------------------
; DATOS publico_figura_7177: 1 piezas: uno del publico
;   0x7177..0x717e  (7 bytes)
DATA_publico_figura_7177:
	defb 020h,010h,001h,000h,000h,011h,035h	; 7177

; ----------------------------------------------------------------------
; DATOS publico_figura_717E: 1 piezas: uno del publico
;   0x717e..0x7185  (7 bytes)
DATA_publico_figura_717E:
	defb 020h,010h,001h,008h,000h,04dh,034h	; 717e

; ----------------------------------------------------------------------
; DATOS publico_figura_7185: 1 piezas: uno del publico
;   0x7185..0x718c  (7 bytes)
DATA_publico_figura_7185:
	defb 020h,010h,001h,008h,000h,0afh,034h	; 7185

; ----------------------------------------------------------------------
; DATOS publico_figura_718C: 2 piezas: uno del publico
;   0x718c..0x7197  (11 bytes)
DATA_publico_figura_718C:
	defb 028h,018h,002h,008h,000h,0d5h,035h,018h,008h,093h,035h	; 718c  (.....5...5

; ----------------------------------------------------------------------
; DATOS publico_figura_7197: 2 piezas: uno del publico
;   0x7197..0x71a2  (11 bytes)
DATA_publico_figura_7197:
	defb 028h,018h,002h,008h,000h,037h,036h,018h,008h,093h,035h	; 7197  (....76...5

; ----------------------------------------------------------------------
; DATOS publico_figura_71A2: 1 piezas: uno del publico
;   0x71a2..0x71a9  (7 bytes)
DATA_publico_figura_71A2:
	defb 020h,010h,001h,000h,000h,099h,036h	; 71a2

; ----------------------------------------------------------------------
; DATOS publico_figura_71A9: 1 piezas: uno del publico
;   0x71a9..0x71b0  (7 bytes)
DATA_publico_figura_71A9:
	defb 020h,010h,001h,008h,000h,0d5h,035h	; 71a9

; ----------------------------------------------------------------------
; DATOS publico_figura_71B0: 1 piezas: uno del publico
;   0x71b0..0x71b7  (7 bytes)
DATA_publico_figura_71B0:
	defb 020h,010h,001h,008h,000h,037h,036h	; 71b0

; ----------------------------------------------------------------------
; DATOS publico_figura_71B7: 2 piezas: uno del publico
;   0x71b7..0x71c2  (11 bytes)
DATA_publico_figura_71B7:
	defb 028h,018h,002h,008h,000h,01bh,037h,018h,008h,093h,035h	; 71b7  (.....7...5

; ----------------------------------------------------------------------
; DATOS publico_figura_71C2: 2 piezas: uno del publico
;   0x71c2..0x71cd  (11 bytes)
DATA_publico_figura_71C2:
	defb 028h,018h,002h,008h,000h,07dh,037h,018h,008h,093h,035h	; 71c2  (....}7...5

; ----------------------------------------------------------------------
; DATOS publico_figura_71CD: 1 piezas: uno del publico
;   0x71cd..0x71d4  (7 bytes)
DATA_publico_figura_71CD:
	defb 020h,010h,001h,000h,000h,0dfh,037h	; 71cd

; ----------------------------------------------------------------------
; DATOS publico_figura_71D4: 1 piezas: uno del publico
;   0x71d4..0x71db  (7 bytes)
DATA_publico_figura_71D4:
	defb 020h,010h,001h,008h,000h,01bh,037h	; 71d4

; ----------------------------------------------------------------------
; DATOS publico_figura_71DB: 1 piezas: uno del publico
;   0x71db..0x71e2  (7 bytes)
DATA_publico_figura_71DB:
	defb 020h,010h,001h,008h,000h,07dh,037h	; 71db

; ----------------------------------------------------------------------
; DATOS publico_figura_71E2: 1 piezas: uno del publico
;   0x71e2..0x71e9  (7 bytes)
DATA_publico_figura_71E2:
	defb 010h,010h,001h,000h,000h,087h,033h	; 71e2

; ----------------------------------------------------------------------
; DATOS publico_figura_71E9: 1 piezas: uno del publico
;   0x71e9..0x71f0  (7 bytes)
DATA_publico_figura_71E9:
	defb 010h,010h,001h,000h,000h,0c9h,033h	; 71e9

; ----------------------------------------------------------------------
; DATOS publico_figura_71F0: 1 piezas: uno del publico
;   0x71f0..0x71f7  (7 bytes)
DATA_publico_figura_71F0:
	defb 010h,010h,001h,000h,000h,00bh,034h	; 71f0

; ----------------------------------------------------------------------
; DATOS figura_71F7: Poli Diaz: 3 piezas, con su sitio y su dibujo
;   0x71f7..0x7206  (15 bytes)
DATA_figura_71F7:
	defb 02ah,018h,003h,000h,002h,0a7h,011h,005h,000h,06dh,012h,014h,000h,07dh,00fh	; 71f7  *........m...}.

; ----------------------------------------------------------------------
; DATOS figura_7206: Poli Diaz: 3 piezas, con su sitio y su dibujo
;   0x7206..0x7215  (15 bytes)
DATA_figura_7206:
	defb 02bh,018h,003h,000h,002h,0a7h,011h,014h,000h,003h,010h,005h,000h,06dh,012h	; 7206  +............m.

; ----------------------------------------------------------------------
; DATOS figura_7215: Poli Diaz: 3 piezas, con su sitio y su dibujo
;   0x7215..0x7224  (15 bytes)
DATA_figura_7215:
	defb 02ah,018h,003h,000h,002h,0a7h,011h,005h,000h,06dh,012h,013h,000h,08fh,010h	; 7215  *........m.....

; ----------------------------------------------------------------------
; DATOS figura_7224: Poli Diaz: 3 piezas, con su sitio y su dibujo
;   0x7224..0x7233  (15 bytes)
DATA_figura_7224:
	defb 02ah,018h,003h,000h,002h,0a7h,011h,005h,000h,06dh,012h,013h,000h,01bh,011h	; 7224  *........m.....

; ----------------------------------------------------------------------
; DATOS figura_7233: Poli Diaz: 3 piezas, con su sitio y su dibujo
;   0x7233..0x7242  (15 bytes)
DATA_figura_7233:
	defb 028h,01ah,003h,000h,008h,0a7h,011h,011h,000h,08fh,010h,004h,002h,02bh,014h	; 7233  (............+.

; ----------------------------------------------------------------------
; DATOS figura_7242: Poli Diaz: 3 piezas, con su sitio y su dibujo
;   0x7242..0x7251  (15 bytes)
DATA_figura_7242:
	defb 029h,01dh,003h,000h,000h,0a7h,011h,005h,000h,08dh,014h,012h,005h,01bh,011h	; 7242  )..............

; ----------------------------------------------------------------------
; DATOS figura_7251: Poli Diaz: 3 piezas, con su sitio y su dibujo
;   0x7251..0x7260  (15 bytes)
DATA_figura_7251:
	defb 026h,019h,003h,001h,006h,0a7h,011h,003h,001h,031h,013h,012h,000h,0efh,014h	; 7251  &........1.....

; ----------------------------------------------------------------------
; DATOS figura_7260: Poli Diaz: 3 piezas, con su sitio y su dibujo
;   0x7260..0x726f  (15 bytes)
DATA_figura_7260:
	defb 028h,01ah,003h,000h,007h,0a7h,011h,002h,002h,031h,013h,012h,001h,07dh,00fh	; 7260  (........1...}.

; ----------------------------------------------------------------------
; DATOS suelto_figura_726F: 3 piezas: no la usa nadie
;   0x726f..0x727e  (15 bytes)
DATA_suelto_figura_726F:
	defb 02bh,018h,003h,000h,000h,0a7h,011h,006h,000h,073h,019h,014h,000h,01bh,011h	; 726f  +........s.....

; ----------------------------------------------------------------------
; DATOS suelto_figura_727E: 3 piezas: no la usa nadie
;   0x727e..0x728d  (15 bytes)
DATA_suelto_figura_727E:
	defb 02ah,019h,003h,013h,001h,08fh,010h,000h,002h,0a7h,011h,005h,000h,011h,019h	; 727e  *..............

; ----------------------------------------------------------------------
; DATOS figura_728D: Poli Diaz: 3 piezas, con su sitio y su dibujo
;   0x728d..0x729c  (15 bytes)
DATA_figura_728D:
	defb 02ah,018h,003h,000h,000h,0a7h,011h,005h,000h,0c7h,016h,013h,000h,01bh,011h	; 728d  *..............

; ----------------------------------------------------------------------
; DATOS figura_729C: Poli Diaz: 3 piezas, con su sitio y su dibujo
;   0x729c..0x72ab  (15 bytes)
DATA_figura_729C:
	defb 029h,019h,003h,000h,005h,0a7h,011h,003h,000h,065h,016h,012h,001h,08fh,010h	; 729c  )........e.....

; ----------------------------------------------------------------------
; DATOS figura_72AB: Poli Diaz: 3 piezas, con su sitio y su dibujo
;   0x72ab..0x72ba  (15 bytes)
DATA_figura_72AB:
	defb 02dh,019h,003h,002h,001h,0a7h,011h,000h,000h,029h,017h,016h,001h,01bh,011h	; 72ab  -........).....

; ----------------------------------------------------------------------
; DATOS figura_72BA: Poli Diaz: 3 piezas, con su sitio y su dibujo
;   0x72ba..0x72c9  (15 bytes)
DATA_figura_72BA:
	defb 02dh,019h,003h,003h,001h,0a7h,011h,000h,000h,0bbh,017h,016h,001h,08fh,010h	; 72ba  -..............

; ----------------------------------------------------------------------
; DATOS figura_72C9: Poli Diaz: 3 piezas, con su sitio y su dibujo
;   0x72c9..0x72d8  (15 bytes)
DATA_figura_72C9:
	defb 02bh,01ah,003h,000h,002h,0a7h,011h,006h,002h,0afh,018h,014h,001h,01bh,011h	; 72c9  +..............

; ----------------------------------------------------------------------
; DATOS figura_72D8: Poli Diaz: 3 piezas, con su sitio y su dibujo
;   0x72d8..0x72e7  (15 bytes)
DATA_figura_72D8:
	defb 02ah,01ah,003h,000h,005h,0a7h,011h,013h,001h,08fh,010h,006h,002h,04dh,018h	; 72d8  *............M.

; ----------------------------------------------------------------------
; DATOS figura_72E7: Poli Diaz: 3 piezas, con su sitio y su dibujo
;   0x72e7..0x72f6  (15 bytes)
DATA_figura_72E7:
	defb 02dh,019h,003h,002h,001h,0a7h,011h,016h,001h,003h,010h,000h,000h,099h,013h	; 72e7  -..............

; ----------------------------------------------------------------------
; DATOS figura_72F6: Poli Diaz: 3 piezas, con su sitio y su dibujo
;   0x72f6..0x7305  (15 bytes)
DATA_figura_72F6:
	defb 02ah,01ah,003h,005h,001h,0cfh,012h,000h,002h,0e9h,011h,014h,002h,07dh,00fh	; 72f6  *............}.

; ----------------------------------------------------------------------
; DATOS figura_7305: Poli Diaz: 3 piezas, con su sitio y su dibujo
;   0x7305..0x7314  (15 bytes)
DATA_figura_7305:
	defb 025h,018h,003h,000h,008h,02bh,012h,002h,000h,031h,013h,011h,000h,0efh,014h	; 7305  %....+...1.....

; ----------------------------------------------------------------------
; DATOS figura_7314: Poli Diaz: 3 piezas, con su sitio y su dibujo
;   0x7314..0x7323  (15 bytes)
DATA_figura_7314:
	defb 027h,01ch,003h,013h,000h,069h,015h,004h,003h,0cfh,012h,000h,00ch,02bh,012h	; 7314  '....i.......+.

; ----------------------------------------------------------------------
; DATOS figura_7323: Poli Diaz: 2 piezas, con su sitio y su dibujo
;   0x7323..0x732e  (11 bytes)
DATA_figura_7323:
	defb 010h,020h,002h,000h,000h,0e3h,015h,000h,00ah,087h,033h	; 7323  . ........3

; ----------------------------------------------------------------------
; DATOS figura_732E: Poli Diaz: 2 piezas, con su sitio y su dibujo
;   0x732e..0x7339  (11 bytes)
DATA_figura_732E:
	defb 010h,020h,002h,000h,000h,0e3h,015h,000h,00ah,0c9h,033h	; 732e  . ........3

; ----------------------------------------------------------------------
; DATOS figura_7339: Poli Diaz: 2 piezas, con su sitio y su dibujo
;   0x7339..0x7344  (11 bytes)
DATA_figura_7339:
	defb 010h,020h,002h,000h,000h,0e3h,015h,000h,00ah,00bh,034h	; 7339  . ........4

; ----------------------------------------------------------------------
; DATOS figura_7344: Poli Diaz: 3 piezas, con su sitio y su dibujo
;   0x7344..0x7353  (15 bytes)
DATA_figura_7344:
	defb 02ch,018h,003h,001h,003h,0ffh,01bh,002h,000h,07bh,022h,017h,000h,0d5h,019h	; 7344  ,........{"....

; ----------------------------------------------------------------------
; DATOS figura_7353: Poli Diaz: 3 piezas, con su sitio y su dibujo
;   0x7353..0x7362  (15 bytes)
DATA_figura_7353:
	defb 02eh,018h,003h,001h,003h,0ffh,01bh,002h,000h,07bh,022h,017h,000h,055h,01ah	; 7353  .........{"..U.

; ----------------------------------------------------------------------
; DATOS figura_7362: Poli Diaz: 3 piezas, con su sitio y su dibujo
;   0x7362..0x7371  (15 bytes)
DATA_figura_7362:
	defb 02eh,018h,003h,001h,003h,0ffh,01bh,017h,000h,0e1h,01ah,002h,000h,07bh,022h	; 7362  .............{"

; ----------------------------------------------------------------------
; DATOS figura_7371: Poli Diaz: 3 piezas, con su sitio y su dibujo
;   0x7371..0x7380  (15 bytes)
DATA_figura_7371:
	defb 02eh,018h,003h,001h,003h,0ffh,01bh,002h,000h,07bh,022h,016h,000h,06dh,01bh	; 7371  .........{"..m.

; ----------------------------------------------------------------------
; DATOS figura_7380: Poli Diaz: 3 piezas, con su sitio y su dibujo
;   0x7380..0x738f  (15 bytes)
DATA_figura_7380:
	defb 02ch,019h,003h,000h,007h,0ffh,01bh,008h,001h,027h,01dh,014h,000h,06dh,01bh	; 7380  ,........'...m.

; ----------------------------------------------------------------------
; DATOS figura_738F: Poli Diaz: 3 piezas, con su sitio y su dibujo
;   0x738f..0x739e  (15 bytes)
DATA_figura_738F:
	defb 02ch,01bh,003h,009h,003h,0c5h,01ch,000h,000h,0ffh,01bh,015h,003h,0e1h,01ah	; 738f  ,..............

; ----------------------------------------------------------------------
; DATOS figura_739E: Poli Diaz: 3 piezas, con su sitio y su dibujo
;   0x739e..0x73ad  (15 bytes)
DATA_figura_739E:
	defb 02ch,01bh,003h,000h,006h,0ffh,01bh,006h,001h,089h,01dh,014h,000h,0d5h,019h	; 739e  ,..............

; ----------------------------------------------------------------------
; DATOS figura_73AD: Poli Diaz: 3 piezas, con su sitio y su dibujo
;   0x73ad..0x73bc  (15 bytes)
DATA_figura_73AD:
	defb 02dh,018h,003h,000h,003h,0ffh,01bh,016h,000h,055h,01ah,009h,000h,00dh,023h	; 73ad  -........U....#

; ----------------------------------------------------------------------
; DATOS suelto_figura_73BC: 3 piezas: no la usa nadie
;   0x73bc..0x73cb  (15 bytes)
DATA_suelto_figura_73BC:
	defb 02dh,019h,003h,002h,000h,00fh,01fh,015h,001h,06dh,01bh,000h,002h,0ffh,01bh	; 73bc  -........m.....

; ----------------------------------------------------------------------
; DATOS suelto_figura_73CB: 3 piezas: no la usa nadie
;   0x73cb..0x73da  (15 bytes)
DATA_suelto_figura_73CB:
	defb 02dh,01bh,003h,016h,001h,0e1h,01ah,002h,003h,0a1h,01fh,000h,005h,0ffh,01bh	; 73cb  -..............

; ----------------------------------------------------------------------
; DATOS figura_73DA: Poli Diaz: 3 piezas, con su sitio y su dibujo
;   0x73da..0x73e9  (15 bytes)
DATA_figura_73DA:
	defb 02eh,019h,003h,016h,001h,06dh,01bh,003h,000h,057h,021h,001h,003h,0ffh,01bh	; 73da  .....m...W!....

; ----------------------------------------------------------------------
; DATOS figura_73E9: Poli Diaz: 3 piezas, con su sitio y su dibujo
;   0x73e9..0x73f8  (15 bytes)
DATA_figura_73E9:
	defb 02dh,019h,003h,002h,001h,0e9h,021h,000h,002h,0ffh,01bh,016h,000h,0e1h,01ah	; 73e9  -.....!........

; ----------------------------------------------------------------------
; DATOS figura_73F8: Poli Diaz: 3 piezas, con su sitio y su dibujo
;   0x73f8..0x7407  (15 bytes)
DATA_figura_73F8:
	defb 02dh,01ah,003h,000h,003h,0ffh,01bh,003h,000h,0ebh,01dh,015h,001h,06dh,01bh	; 73f8  -............m.

; ----------------------------------------------------------------------
; DATOS figura_7407: Poli Diaz: 3 piezas, con su sitio y su dibujo
;   0x7407..0x7416  (15 bytes)
DATA_figura_7407:
	defb 02dh,01ah,003h,016h,001h,0e1h,01ah,000h,002h,0ffh,01bh,001h,002h,07dh,01eh	; 7407  -............}.

; ----------------------------------------------------------------------
; DATOS figura_7416: Poli Diaz: 3 piezas, con su sitio y su dibujo
;   0x7416..0x7425  (15 bytes)
DATA_figura_7416:
	defb 02dh,018h,003h,015h,000h,06dh,01bh,000h,002h,0ffh,01bh,001h,000h,033h,020h	; 7416  -....m.......3 

; ----------------------------------------------------------------------
; DATOS figura_7425: Poli Diaz: 3 piezas, con su sitio y su dibujo
;   0x7425..0x7434  (15 bytes)
DATA_figura_7425:
	defb 02eh,019h,003h,017h,000h,0e1h,01ah,002h,001h,0c5h,020h,001h,002h,0ffh,01bh	; 7425  .......... ....

; ----------------------------------------------------------------------
; DATOS figura_7434: Poli Diaz: 3 piezas, con su sitio y su dibujo
;   0x7434..0x7443  (15 bytes)
DATA_figura_7434:
	defb 02eh,018h,003h,00ah,000h,00dh,023h,000h,003h,041h,01ch,017h,000h,055h,01ah	; 7434  ......#..A...U.

; ----------------------------------------------------------------------
; DATOS figura_7443: Poli Diaz: 3 piezas, con su sitio y su dibujo
;   0x7443..0x7452  (15 bytes)
DATA_figura_7443:
	defb 02ah,018h,003h,000h,007h,083h,01ch,015h,000h,0d5h,019h,007h,000h,089h,01dh	; 7443  *..............

; ----------------------------------------------------------------------
; DATOS figura_7452: Poli Diaz: 2 piezas, con su sitio y su dibujo
;   0x7452..0x745d  (11 bytes)
DATA_figura_7452:
	defb 023h,019h,002h,000h,008h,083h,01ch,009h,001h,06fh,023h	; 7452  #........o#

; ----------------------------------------------------------------------
; DATOS figura_745D: Hernando y el segundo jugador: 3 piezas, con su sitio y
;   su dibujo
;   0x745d..0x746c  (15 bytes)
DATA_figura_745D:
	defb 02ah,018h,003h,000h,002h,00dh,024h,005h,000h,06dh,012h,014h,000h,07dh,00fh	; 745d  *.....$..m...}.

; ----------------------------------------------------------------------
; DATOS figura_746C: Hernando y el segundo jugador: 3 piezas, con su sitio y
;   su dibujo
;   0x746c..0x747b  (15 bytes)
DATA_figura_746C:
	defb 02bh,018h,003h,000h,002h,00dh,024h,014h,000h,003h,010h,005h,000h,06dh,012h	; 746c  +.....$......m.

; ----------------------------------------------------------------------
; DATOS figura_747B: Hernando y el segundo jugador: 3 piezas, con su sitio y
;   su dibujo
;   0x747b..0x748a  (15 bytes)
DATA_figura_747B:
	defb 02ah,018h,003h,000h,002h,00dh,024h,005h,000h,06dh,012h,013h,000h,08fh,010h	; 747b  *.....$..m.....

; ----------------------------------------------------------------------
; DATOS figura_748A: Hernando y el segundo jugador: 3 piezas, con su sitio y
;   su dibujo
;   0x748a..0x7499  (15 bytes)
DATA_figura_748A:
	defb 02ah,018h,003h,000h,002h,00dh,024h,005h,000h,06dh,012h,013h,000h,01bh,011h	; 748a  *.....$..m.....

; ----------------------------------------------------------------------
; DATOS figura_7499: Hernando y el segundo jugador: 3 piezas, con su sitio y
;   su dibujo
;   0x7499..0x74a8  (15 bytes)
DATA_figura_7499:
	defb 028h,01ah,003h,000h,008h,00dh,024h,011h,000h,08fh,010h,004h,002h,02bh,014h	; 7499  (.....$......+.

; ----------------------------------------------------------------------
; DATOS figura_74A8: Hernando y el segundo jugador: 3 piezas, con su sitio y
;   su dibujo
;   0x74a8..0x74b7  (15 bytes)
DATA_figura_74A8:
	defb 029h,01dh,003h,000h,000h,00dh,024h,005h,000h,08dh,014h,012h,005h,01bh,011h	; 74a8  ).....$........

; ----------------------------------------------------------------------
; DATOS figura_74B7: Hernando y el segundo jugador: 3 piezas, con su sitio y
;   su dibujo
;   0x74b7..0x74c6  (15 bytes)
DATA_figura_74B7:
	defb 026h,019h,003h,001h,006h,00dh,024h,003h,001h,031h,013h,012h,000h,0efh,014h	; 74b7  &.....$..1.....

; ----------------------------------------------------------------------
; DATOS figura_74C6: Hernando y el segundo jugador: 3 piezas, con su sitio y
;   su dibujo
;   0x74c6..0x74d5  (15 bytes)
DATA_figura_74C6:
	defb 028h,01ah,003h,000h,007h,00dh,024h,002h,002h,031h,013h,012h,001h,07dh,00fh	; 74c6  (.....$..1...}.

; ----------------------------------------------------------------------
; DATOS suelto_figura_74D5: 3 piezas: no la usa nadie
;   0x74d5..0x74e4  (15 bytes)
DATA_suelto_figura_74D5:
	defb 02bh,018h,003h,000h,000h,00dh,024h,006h,000h,073h,019h,014h,000h,01bh,011h	; 74d5  +.....$..s.....

; ----------------------------------------------------------------------
; DATOS suelto_figura_74E4: 3 piezas: no la usa nadie
;   0x74e4..0x74f3  (15 bytes)
DATA_suelto_figura_74E4:
	defb 02ah,019h,003h,013h,001h,08fh,010h,000h,002h,00dh,024h,005h,000h,011h,019h	; 74e4  *.........$....

; ----------------------------------------------------------------------
; DATOS figura_74F3: Hernando y el segundo jugador: 3 piezas, con su sitio y
;   su dibujo
;   0x74f3..0x7502  (15 bytes)
DATA_figura_74F3:
	defb 02ah,018h,003h,000h,000h,00dh,024h,005h,000h,0c7h,016h,013h,000h,01bh,011h	; 74f3  *.....$........

; ----------------------------------------------------------------------
; DATOS figura_7502: Hernando y el segundo jugador: 3 piezas, con su sitio y
;   su dibujo
;   0x7502..0x7511  (15 bytes)
DATA_figura_7502:
	defb 029h,019h,003h,000h,005h,00dh,024h,003h,000h,065h,016h,012h,001h,08fh,010h	; 7502  ).....$..e.....

; ----------------------------------------------------------------------
; DATOS figura_7511: Hernando y el segundo jugador: 3 piezas, con su sitio y
;   su dibujo
;   0x7511..0x7520  (15 bytes)
DATA_figura_7511:
	defb 02dh,019h,003h,002h,001h,00dh,024h,000h,000h,029h,017h,016h,001h,01bh,011h	; 7511  -.....$..).....

; ----------------------------------------------------------------------
; DATOS figura_7520: Hernando y el segundo jugador: 3 piezas, con su sitio y
;   su dibujo
;   0x7520..0x752f  (15 bytes)
DATA_figura_7520:
	defb 02dh,019h,003h,003h,001h,00dh,024h,000h,000h,0bbh,017h,016h,001h,08fh,010h	; 7520  -.....$........

; ----------------------------------------------------------------------
; DATOS figura_752F: Hernando y el segundo jugador: 3 piezas, con su sitio y
;   su dibujo
;   0x752f..0x753e  (15 bytes)
DATA_figura_752F:
	defb 02bh,01ah,003h,000h,002h,00dh,024h,006h,002h,0afh,018h,014h,001h,01bh,011h	; 752f  +.....$........

; ----------------------------------------------------------------------
; DATOS figura_753E: Hernando y el segundo jugador: 3 piezas, con su sitio y
;   su dibujo
;   0x753e..0x754d  (15 bytes)
DATA_figura_753E:
	defb 02ah,01ah,003h,000h,005h,00dh,024h,013h,001h,08fh,010h,006h,002h,04dh,018h	; 753e  *.....$......M.

; ----------------------------------------------------------------------
; DATOS figura_754D: Hernando y el segundo jugador: 3 piezas, con su sitio y
;   su dibujo
;   0x754d..0x755c  (15 bytes)
DATA_figura_754D:
	defb 02dh,019h,003h,002h,001h,00dh,024h,016h,001h,003h,010h,000h,000h,099h,013h	; 754d  -.....$........

; ----------------------------------------------------------------------
; DATOS figura_755C: Hernando y el segundo jugador: 3 piezas, con su sitio y
;   su dibujo
;   0x755c..0x756b  (15 bytes)
DATA_figura_755C:
	defb 02ah,01ah,003h,005h,001h,0cfh,012h,000h,002h,04fh,024h,014h,002h,07dh,00fh	; 755c  *........O$..}.

; ----------------------------------------------------------------------
; DATOS figura_756B: Hernando y el segundo jugador: 3 piezas, con su sitio y
;   su dibujo
;   0x756b..0x757a  (15 bytes)
DATA_figura_756B:
	defb 025h,018h,003h,000h,008h,091h,024h,002h,000h,031h,013h,011h,000h,0efh,014h	; 756b  %.....$..1.....

; ----------------------------------------------------------------------
; DATOS figura_757A: Hernando y el segundo jugador: 3 piezas, con su sitio y
;   su dibujo
;   0x757a..0x7589  (15 bytes)
DATA_figura_757A:
	defb 027h,01ch,003h,013h,000h,069h,015h,004h,003h,0cfh,012h,000h,00ch,091h,024h	; 757a  '....i........$

; ----------------------------------------------------------------------
; DATOS figura_7589: Hernando y el segundo jugador: 2 piezas, con su sitio y
;   su dibujo
;   0x7589..0x7594  (11 bytes)
DATA_figura_7589:
	defb 010h,020h,002h,000h,000h,0e3h,015h,000h,00ah,087h,033h	; 7589  . ........3

; ----------------------------------------------------------------------
; DATOS figura_7594: Hernando y el segundo jugador: 2 piezas, con su sitio y
;   su dibujo
;   0x7594..0x759f  (11 bytes)
DATA_figura_7594:
	defb 010h,020h,002h,000h,000h,0e3h,015h,000h,00ah,0c9h,033h	; 7594  . ........3

; ----------------------------------------------------------------------
; DATOS figura_759F: Hernando y el segundo jugador: 2 piezas, con su sitio y
;   su dibujo
;   0x759f..0x75aa  (11 bytes)
DATA_figura_759F:
	defb 010h,020h,002h,000h,000h,0e3h,015h,000h,00ah,00bh,034h	; 759f  . ........4

; ----------------------------------------------------------------------
; DATOS figura_75AA: Hernando y el segundo jugador: 3 piezas, con su sitio y
;   su dibujo
;   0x75aa..0x75b9  (15 bytes)
DATA_figura_75AA:
	defb 02ch,018h,003h,001h,003h,05fh,026h,002h,000h,07bh,022h,017h,000h,0d5h,019h	; 75aa  ,...._&..{"....

; ----------------------------------------------------------------------
; DATOS figura_75B9: Hernando y el segundo jugador: 3 piezas, con su sitio y
;   su dibujo
;   0x75b9..0x75c8  (15 bytes)
DATA_figura_75B9:
	defb 02eh,018h,003h,001h,003h,05fh,026h,002h,000h,07bh,022h,017h,000h,055h,01ah	; 75b9  ....._&..{"..U.

; ----------------------------------------------------------------------
; DATOS figura_75C8: Hernando y el segundo jugador: 3 piezas, con su sitio y
;   su dibujo
;   0x75c8..0x75d7  (15 bytes)
DATA_figura_75C8:
	defb 02eh,018h,003h,001h,003h,05fh,026h,017h,000h,0e1h,01ah,002h,000h,07bh,022h	; 75c8  ....._&......{"

; ----------------------------------------------------------------------
; DATOS figura_75D7: Hernando y el segundo jugador: 3 piezas, con su sitio y
;   su dibujo
;   0x75d7..0x75e6  (15 bytes)
DATA_figura_75D7:
	defb 02eh,018h,003h,001h,003h,05fh,026h,002h,000h,07bh,022h,016h,000h,06dh,01bh	; 75d7  ....._&..{"..m.

; ----------------------------------------------------------------------
; DATOS figura_75E6: Hernando y el segundo jugador: 3 piezas, con su sitio y
;   su dibujo
;   0x75e6..0x75f5  (15 bytes)
DATA_figura_75E6:
	defb 02eh,018h,003h,000h,007h,05fh,026h,008h,001h,027h,01dh,014h,000h,06dh,01bh	; 75e6  ....._&..'...m.

; ----------------------------------------------------------------------
; DATOS figura_75F5: Hernando y el segundo jugador: 3 piezas, con su sitio y
;   su dibujo
;   0x75f5..0x7604  (15 bytes)
DATA_figura_75F5:
	defb 02ch,019h,003h,009h,003h,0c5h,01ch,000h,000h,05fh,026h,015h,003h,0e1h,01ah	; 75f5  ,........_&....

; ----------------------------------------------------------------------
; DATOS figura_7604: Hernando y el segundo jugador: 3 piezas, con su sitio y
;   su dibujo
;   0x7604..0x7613  (15 bytes)
DATA_figura_7604:
	defb 029h,019h,003h,000h,006h,05fh,026h,006h,001h,089h,01dh,014h,000h,0d5h,019h	; 7604  )...._&........

; ----------------------------------------------------------------------
; DATOS figura_7613: Hernando y el segundo jugador: 3 piezas, con su sitio y
;   su dibujo
;   0x7613..0x7622  (15 bytes)
DATA_figura_7613:
	defb 02dh,018h,003h,000h,003h,05fh,026h,016h,000h,055h,01ah,009h,000h,00dh,023h	; 7613  -...._&..U....#

; ----------------------------------------------------------------------
; DATOS suelto_figura_7622: 3 piezas: no la usa nadie
;   0x7622..0x7631  (15 bytes)
DATA_suelto_figura_7622:
	defb 02dh,019h,003h,002h,000h,00fh,01fh,015h,001h,06dh,01bh,000h,002h,05fh,026h	; 7622  -........m..._&

; ----------------------------------------------------------------------
; DATOS suelto_figura_7631: 3 piezas: no la usa nadie
;   0x7631..0x7640  (15 bytes)
DATA_suelto_figura_7631:
	defb 02dh,01bh,003h,016h,001h,0e1h,01ah,002h,003h,0a1h,01fh,000h,005h,05fh,026h	; 7631  -............_&

; ----------------------------------------------------------------------
; DATOS figura_7640: Hernando y el segundo jugador: 3 piezas, con su sitio y
;   su dibujo
;   0x7640..0x764f  (15 bytes)
DATA_figura_7640:
	defb 02eh,019h,003h,016h,001h,06dh,01bh,003h,000h,057h,021h,001h,003h,05fh,026h	; 7640  .....m...W!.._&

; ----------------------------------------------------------------------
; DATOS figura_764F: Hernando y el segundo jugador: 3 piezas, con su sitio y
;   su dibujo
;   0x764f..0x765e  (15 bytes)
DATA_figura_764F:
	defb 02dh,019h,003h,002h,001h,0e9h,021h,000h,002h,05fh,026h,016h,000h,0e1h,01ah	; 764f  -.....!.._&....

; ----------------------------------------------------------------------
; DATOS figura_765E: Hernando y el segundo jugador: 3 piezas, con su sitio y
;   su dibujo
;   0x765e..0x766d  (15 bytes)
DATA_figura_765E:
	defb 02dh,01ah,003h,000h,003h,05fh,026h,003h,000h,0ebh,01dh,015h,001h,06dh,01bh	; 765e  -...._&......m.

; ----------------------------------------------------------------------
; DATOS figura_766D: Hernando y el segundo jugador: 3 piezas, con su sitio y
;   su dibujo
;   0x766d..0x767c  (15 bytes)
DATA_figura_766D:
	defb 02dh,01ah,003h,016h,001h,0e1h,01ah,000h,002h,05fh,026h,001h,002h,07dh,01eh	; 766d  -........_&..}.

; ----------------------------------------------------------------------
; DATOS figura_767C: Hernando y el segundo jugador: 3 piezas, con su sitio y
;   su dibujo
;   0x767c..0x768b  (15 bytes)
DATA_figura_767C:
	defb 02dh,018h,003h,015h,000h,06dh,01bh,000h,002h,05fh,026h,001h,000h,033h,020h	; 767c  -....m..._&..3 

; ----------------------------------------------------------------------
; DATOS figura_768B: Hernando y el segundo jugador: 3 piezas, con su sitio y
;   su dibujo
;   0x768b..0x769a  (15 bytes)
DATA_figura_768B:
	defb 02eh,019h,003h,017h,000h,0e1h,01ah,002h,001h,0c5h,020h,001h,002h,05fh,026h	; 768b  .......... .._&

; ----------------------------------------------------------------------
; DATOS figura_769A: Hernando y el segundo jugador: 3 piezas, con su sitio y
;   su dibujo
;   0x769a..0x76a9  (15 bytes)
DATA_figura_769A:
	defb 02eh,018h,003h,00ah,000h,00dh,023h,000h,003h,0a1h,026h,017h,000h,055h,01ah	; 769a  ......#...&..U.

; ----------------------------------------------------------------------
; DATOS figura_76A9: Hernando y el segundo jugador: 3 piezas, con su sitio y
;   su dibujo
;   0x76a9..0x76b8  (15 bytes)
DATA_figura_76A9:
	defb 02ah,018h,003h,000h,007h,0e3h,026h,015h,000h,0d5h,019h,007h,000h,089h,01dh	; 76a9  *.....&........

; ----------------------------------------------------------------------
; DATOS figura_76B8: Hernando y el segundo jugador: 2 piezas, con su sitio y
;   su dibujo
;   0x76b8..0x76c3  (11 bytes)
DATA_figura_76B8:
	defb 023h,019h,002h,000h,008h,0e3h,026h,009h,001h,06fh,023h	; 76b8  #.....&..o#

; ----------------------------------------------------------------------
; DATOS figura_76C3: el arbitro: 2 piezas, con su sitio y su dibujo
;   0x76c3..0x76ce  (11 bytes)
DATA_figura_76C3:
	defb 020h,010h,002h,000h,000h,071h,02dh,00bh,000h,0f7h,02eh	; 76c3   ....q-....

; ----------------------------------------------------------------------
; DATOS figura_76CE: el arbitro: 1 piezas, con su sitio y su dibujo
;   0x76ce..0x76d5  (7 bytes)
DATA_figura_76CE:
	defb 020h,010h,001h,000h,000h,0efh,02ch	; 76ce

; ----------------------------------------------------------------------
; DATOS figura_76D5: el arbitro: 2 piezas, con su sitio y su dibujo
;   0x76d5..0x76e0  (11 bytes)
DATA_figura_76D5:
	defb 020h,010h,002h,000h,000h,071h,02dh,008h,000h,021h,02fh	; 76d5   ....q-..!/

; ----------------------------------------------------------------------
; DATOS figura_76E0: el arbitro: 2 piezas, con su sitio y su dibujo
;   0x76e0..0x76eb  (11 bytes)
DATA_figura_76E0:
	defb 020h,010h,002h,000h,000h,071h,02dh,000h,000h,03fh,02fh	; 76e0   ....q-..?/

; ----------------------------------------------------------------------
; DATOS figura_76EB: el arbitro: 1 piezas, con su sitio y su dibujo
;   0x76eb..0x76f2  (7 bytes)
DATA_figura_76EB:
	defb 020h,010h,001h,000h,000h,0f3h,02dh	; 76eb

; ----------------------------------------------------------------------
; DATOS figura_76F2: el arbitro: 1 piezas, con su sitio y su dibujo
;   0x76f2..0x76f9  (7 bytes)
DATA_figura_76F2:
	defb 020h,010h,001h,000h,000h,075h,02eh	; 76f2

; ----------------------------------------------------------------------
; DATOS figuras_del_arbitro: Cuatro listas
;   0x76f9..0x7701  (8 bytes)
DATA_figuras_del_arbitro:
	defb 00dh,0f7h,001h,0f7h,00dh,077h,001h,077h	; 76f9  .....w.w

; ----------------------------------------------------------------------
; DATOS posturas_7701: Las seis: el arbitro
;   0x7701..0x770d  (12 bytes)
DATA_posturas_7701:
	defb 0c3h,076h,0ceh,076h,0c3h,076h,0d5h,076h,0e0h,076h,0d5h,076h	; 7701  .v.v.v.v.v.v

; ----------------------------------------------------------------------
; DATOS posturas_770D: Las seis: el arbitro
;   0x770d..0x7719  (12 bytes)
DATA_posturas_770D:
	defb 0ebh,076h,0f2h,076h,0c3h,076h,0d5h,076h,0e0h,076h,0d5h,076h	; 770d  .v.v.v.v.v.v

; ----------------------------------------------------------------------
; DATOS figuras_de_la_chica: Cuatro listas, la misma
;   0x7719..0x7721  (8 bytes)
DATA_figuras_de_la_chica:
	defb 021h,077h,021h,077h,021h,077h,021h,077h	; 7719  !w!w!w!w

; ----------------------------------------------------------------------
; DATOS posturas_7721: Las cinco: la chica del cartel
;   0x7721..0x772b  (10 bytes)
DATA_posturas_7721:
	defb 040h,071h,04bh,071h,056h,071h,04bh,071h,035h,071h	; 7721  @qKqVqKq5q

; ----------------------------------------------------------------------
; DATOS figuras_del_publico: De que figura es cada postura, en cinco clases
;   0x772b..0x7755  (42 bytes)
DATA_figuras_del_publico:
	defb 061h,071h,06ch,071h,06ch,071h,077h,071h,07eh,071h,085h,071h,077h,071h,08ch,071h	; 772b  aqlqlqwq~q.qwq.q
	defb 097h,071h,097h,071h,0a2h,071h,0a9h,071h,0b0h,071h,0a2h,071h,0b7h,071h,0c2h,071h	; 773b  .q.q.q.q.q.q.q.q
	defb 0c2h,071h,0cdh,071h,0d4h,071h,0dbh,071h,0cdh,071h	; 774b  .q.q.q.q.q

; ----------------------------------------------------------------------
; DATOS cerebros: Los mandos de cada rival
;   0x7755..0x7761  (12 bytes)
DATA_cerebros:
	defb 020h,07eh,060h,07eh,0a9h,07eh,0f2h,07eh,084h,07fh,03bh,07fh	; 7755   ~`~.~.~..;.

; ----------------------------------------------------------------------
; DATOS caras: La imagen de cada uno
;   0x7761..0x7771  (16 bytes)
DATA_caras:
	defb 0dbh,00bh,0a5h,00ch,00ah,00dh,040h,00ch,06fh,00dh,0d4h,00dh,0dbh,00bh,076h,00bh	; 7761  ......@.o.....v.

; ======================================================================
; CODIGO 0x7771..0x804b  (2266 bytes)
; ======================================================================


empieza:		; Las variables a cero, la musica y la primera pantalla
	di			;7771   ; sin interrupciones mientras: la rutina: los tres letreros
	ld hl,0a03fh		;7772   ; la rutina: los tres letreros
	ld de,0a040h		;7775
	ld (hl),000h		;7778   ; 0, en los tres letreros
	ld bc,005c9h		;777a   ; 1481 bytes
	ldir		;777d   ; copia los tres letreros
	exx			;777f   ; cambia al otro juego de registros: la pila de la vuelta principal
	push hl			;7780   ; guarda HL: se saca mas adelante, en otra parte
	push iy		;7781   ; guarda IY: se saca mas adelante, en otra parte
	ld (00302h),sp		;7783   ; guarda la pila de la vuelta principal
	ld sp,0a608h		;7787
	call pon_ret_en_0038		;778a   ; la interrupcion no hace nada
	call pinta_la_pantalla		;778d   ; las caras, los marcadores y los letreros
	call pinta_el_fondo		;7790   ; la grada y los veinte del publico
	xor a			;7793   ; A a cero, para que rival toca
	ld (0a40ah),a		;7794   ; guarda que rival toca
	ld hl,(077f3h)		;7797
	ld (0a40bh),hl		;779a   ; guarda los mandos que habia
	ld hl,cerebro_sparring		;779d   ; la rutina: anda hacia ti
	ld (077f3h),hl		;77a0   ; lo escribe dentro de la instruccion de 0x77F2
otra_vez:		; El cuadrilatero, el publico y los menus
	call colores_del_cuadro		;77a3   ; los de la ventana, de las tres zonas de la pantalla
	call pinta_las_cuerdas		;77a6   ; las de delante, a los dos lados
	call ventana_a_la_pantalla		;77a9   ; de la memoria a la VRAM, 32 por 17 caracteres
	jp pantalla_de_menus		;77ac   ; la musica, el tablero y el menu
colores_del_cuadro:		; Los de la ventana, de las tres zonas de la pantalla
	ld a,013h		;77af   ; 0x13, para 0 si la imagen es de un solo color
	ld (09496h),a		;77b1   ; 0 si la imagen es de un solo color
	ld de,05019h		;77b4   ; uno por caracter, a la manera del Spectrum
	ld hl,00000h		;77b7   ; direccion de la VRAM: 0
	ld bc,02040h		;77ba   ; columnas 32, lineas 64
	call pinta_colores		;77bd   ; los de un rectangulo de caracteres
	ld de,05119h		;77c0   ; los colores: 0x5119
	ld hl,00800h		;77c3   ; direccion de la VRAM: 0x0800
	ld bc,02040h		;77c6   ; columnas 32, lineas 64
	call pinta_colores		;77c9   ; los de un rectangulo de caracteres
	ld de,05219h		;77cc   ; los colores: 0x5219
	ld hl,01000h		;77cf   ; direccion de la VRAM: 0x1000
	ld bc,02008h		;77d2   ; columnas 32, lineas 8
	jp pinta_colores		;77d5   ; los de un rectangulo de caracteres
suelto_vuelve:		; Devolveria la pila y los registros; nadie lo llama
	ld sp,(00302h)		;77d8   ; la pila de la vuelta principal
	pop iy		;77dc   ; saca IY, que se guardo antes de llegar aqui
	pop hl			;77de   ; saca HL, que se guardo antes de llegar aqui
	exx			;77df   ; cambia al otro juego de registros
	ret			;77e0   ; fin de suelto_vuelve
empieza_el_combate:		; Los marcadores, los puntos y la campana
	call vacia_las_energias		;77e1   ; las dos barras, sin nada
	call prepara_el_combate		;77e4   ; puntos, fichas, cartel y tiempo
	ld a,001h		;77e7   ; de quien: 1
	call icono_del_que_cuenta		;77e9   ; encendido uno y apagado el otro
vuelta:		; Una imagen: los dos boxeadores, el arbitro, la pantalla y el reloj
	ld hl,05dcfh		;77ec   ; el numero se escribe aqui desde 0x9C1D: lo mismo
	ld (09ce8h),hl		;77ef   ; guarda las teclas que se miran
	ld hl,09ceah		;77f2   ; el numero se escribe aqui desde 0x77A0 y 0x8F16 y 0x8FE9: la rutina: anda hacia ti
	ld (mueve_boxeador+1),hl		;77f5   ; lo escribe dentro de la instruccion de 0x7869
	ld ix,061d6h		;77f8   ; X del segundo
	ld iy,061c6h		;77fc   ; X del primero
	ld a,001h		;7800   ; 1, para de quien es el turno: 0 el primero, 1 el segundo
	ld (0a408h),a		;7802   ; guarda de quien es el turno: 0 el primero, 1 el segundo
	call mueve_boxeador		;7805   ; IX, el que se mueve
	ld a,(ix+002h)		;7808   ; marcas
	and 0e0h		;780b   ; marcas: solo los bits de 0xE0
	call z,mira_al_otro		;780d   ; de donde queda el otro, hacia donde mira
	ld hl,05dc3h		;7810   ; el numero se escribe aqui desde 0x9C0F: PAUSA
	ld (09ce8h),hl		;7813   ; guarda las teclas que se miran
	ld hl,09ceah		;7816   ; el numero se escribe aqui desde 0x9C15 y 0x9C52: la rutina: E
	ld (mueve_boxeador+1),hl		;7819   ; lo escribe dentro de la instruccion de 0x7869
	ld ix,061c6h		;781c   ; X del primero
	ld iy,061d6h		;7820   ; X del segundo
	xor a			;7824   ; A a cero, para de quien es el turno: 0 el primero, 1 el segundo
	ld (0a408h),a		;7825   ; guarda de quien es el turno: 0 el primero, 1 el segundo
	call mueve_boxeador		;7828   ; IX, el que se mueve
	ld a,(iy+002h)		;782b   ; marcas
	and 0e0h		;782e   ; marcas: solo los bits de 0xE0
	jr z,orientaciones		;7830   ; si: cada uno, mirando al otro
	call mira_al_otro		;7832   ; de donde queda el otro, hacia donde mira
	jr pinta_todo		;7835   ; el arbitro, el combate, la cuenta y el tiempo
orientaciones:		; Cada uno, mirando al otro
	ld a,(061d8h)		;7837   ; marcas del segundo
	cpl			;783a
	and 003h		;783b   ; marcas del segundo: solo los bits de 3
	ld e,a			;783d   ; marcas del segundo, a E
	ld a,(061c8h)		;783e   ; marcas del primero
	and 0fch		;7841   ; marcas del primero: solo los bits de 0xFC
	or e			;7843   ; marcas del primero, junto con marcas del segundo
	ld (061c8h),a		;7844   ; guarda marcas del primero
pinta_todo:		; El arbitro, el combate, la cuenta y el tiempo
	call mueve_al_arbitro		;7847   ; A un lado de los dos, o a contar
	call cuenta_del_arbitro		;784a   ; de uno a diez
	call pinta_el_combate		;784d   ; los tres, de atras adelante
	call ventana_a_la_pantalla		;7850   ; de la memoria a la VRAM, 32 por 17 caracteres
	call borra_lo_pintado		;7853   ; devuelve el fondo que habia debajo
	call el_tiempo		;7856   ; cada siete imagenes, un segundo
	ld a,0dfh		;7859
	ld a,007h		;785b
	out (0aah),a		;785d
	in a,(0a9h)		;785f
	and 020h		;7861   ; A: solo los bits de 0x20
	jp z,pantalla_de_menus		;7863   ; si: la musica, el tablero y el menu
	jp vuelta		;7866   ; una imagen
mueve_boxeador:		; IX, el que se mueve; IY, el otro
	call lee_teclas		;7869   ; E
	bit 5,e		;786c   ; bit 5 de las teclas?
	jp z,boxeador		;786e   ; no: lo de cada imagen
	call espera_una_tecla		;7871   ; que se suelten todas y se pulse una
	jp mueve_boxeador		;7874   ; IX, el que se mueve
boxeador:		; Lo de cada imagen: andar, pegar, cubrirse o estar en el suelo
	ld a,(ix+002h)		;7877   ; marcas
	and 0e0h		;787a   ; marcas: solo los bits de 0xE0
	jp nz,en_el_suelo		;787c   ; no: cae, espera la cuenta y se levanta
	ld a,(iy+00fh)		;787f   ; postura
	cp 016h		;7882   ; postura: 0x16?
	jr z,sin_encajar		;7884   ; si: deja la postura de encajar el golpe
	cp 017h		;7886   ; postura: 0x17?
	jr nz,puede_moverse		;7888   ; no: no, si acaba de encajar
sin_encajar:		; Deja la postura de encajar el golpe
	xor a			;788a   ; A a cero, para postura
	ld (iy+00fh),a		;788b   ; guarda postura
puede_moverse:		; No, si acaba de encajar
	ld a,(ix+00fh)		;788e   ; postura
	cp 016h		;7891   ; postura: 0x16?
	ret z			;7893   ; sale de puede_moverse si es igual (postura)
	cp 017h		;7894   ; postura: 0x17?
	ret z			;7896   ; sale de puede_moverse si es igual
	ld a,(ix+006h)		;7897   ; imagenes de golpe
	and a			;789a   ; es cero? (imagenes de golpe)
	jp nz,golpe_en_marcha		;789b   ; no: espera, pega y vuelve
	bit 4,(ix+002h)		;789e   ; disparo pulsado?
	jr z,mira_el_disparo		;78a2   ; no: pega solo al pulsar, no al dejarlo pulsado
	bit 4,e		;78a4   ; bit 4 de las teclas?
	jr nz,anda		;78a6   ; si: las cuatro direcciones, sin salirse de la lona
	res 4,(ix+002h)		;78a8   ; quita la marca: disparo pulsado
mira_el_disparo:		; Pega solo al pulsar, no al dejarlo pulsado
	bit 4,e		;78ac   ; bit 4 de las teclas?
	jp nz,golpe		;78ae   ; si: el disparo
anda:		; Las cuatro direcciones, sin salirse de la lona
	exx			;78b1   ; cambia al otro juego de registros: X
	ld l,(ix+000h)		;78b2   ; X
	ld h,(ix+001h)		;78b5   ; Y
	exx			;78b8   ; vuelve a los de antes: Y
	ld d,000h		;78b9
	ld a,(ix+001h)		;78bb   ; Y
	bit 0,e		;78be   ; bit 0 de las teclas?
	jr z,anda_1		;78c0   ; no: adelante, a 0x78C5
	dec a			;78c2   ; Y - 1
	ld d,003h		;78c3
anda_1:
	bit 1,e		;78c5   ; bit 1 de las teclas?
	jr z,anda_2		;78c7   ; no: adelante, a 0x78CC: Y
	inc a			;78c9   ; Y + 1
	ld d,002h		;78ca
anda_2:
	cp 02bh		;78cc   ; Y: 0x2B?
	jr nc,anda_3		;78ce   ; no: adelante, a 0x78D3: X
	ld (ix+001h),a		;78d0   ; guarda Y
anda_3:
	ld a,(ix+000h)		;78d3   ; X
	bit 2,e		;78d6   ; bit 2 de las teclas?
	jr z,anda_4		;78d8   ; no: adelante, a 0x78DD
	inc a			;78da   ; X + 1
	ld d,002h		;78db
anda_4:
	bit 3,e		;78dd   ; bit 3 de las teclas?
	jr z,anda_5		;78df   ; no: adelante, a 0x78E4: X
	dec a			;78e1   ; X - 1
	ld d,003h		;78e2
anda_5:
	cp 02bh		;78e4   ; X: 0x2B?
	jr nc,anda_6		;78e6   ; no: adelante, a 0x78EB: X
	ld (ix+000h),a		;78e8   ; guarda X
anda_6:
	push de			;78eb   ; guarda DE mientras llama a se_chocan
	ld e,(iy+000h)		;78ec   ; X
	ld d,(iy+001h)		;78ef   ; Y
	ld l,(ix+000h)		;78f2   ; X
	exx			;78f5   ; cambia al otro juego de registros: acarreo si quedarian demasiado cerca
	ld a,h			;78f6   ; Y, a A
	exx			;78f7   ; vuelve a los de antes: acarreo si quedarian demasiado cerca
	ld h,a			;78f8   ; Y, a H
	call se_chocan		;78f9   ; acarreo si quedarian demasiado cerca
	jr nc,anda_en_y		;78fc   ; no: lo mismo, de lado
	exx			;78fe   ; cambia al otro juego de registros: X
	ld (ix+000h),l		;78ff   ; guarda X
	exx			;7902   ; vuelve a los de antes: X
anda_en_y:		; Lo mismo, de lado
	ld e,(iy+000h)		;7903   ; X
	ld d,(iy+001h)		;7906   ; Y
	ld h,(ix+001h)		;7909   ; Y
	exx			;790c   ; cambia al otro juego de registros: acarreo si quedarian demasiado cerca
	ld a,l			;790d
	exx			;790e   ; vuelve a los de antes: acarreo si quedarian demasiado cerca
	ld l,a			;790f
	call se_chocan		;7910   ; acarreo si quedarian demasiado cerca
	jr nc,postura_de_andar		;7913   ; no: un pie y otro
	exx			;7915   ; cambia al otro juego de registros: Y
	ld (ix+001h),h		;7916   ; guarda Y
	exx			;7919   ; vuelve a los de antes
postura_de_andar:		; Un pie y otro
	pop de			;791a   ; DE otra vez: postura
	ld a,d			;791b
	and a			;791c   ; mira si A es cero
	jr z,alterna_los_pies		;791d   ; si: de dos en dos
	ld a,(ix+00fh)		;791f   ; postura
	and 0feh		;7922   ; postura: solo los bits de 0xFE
	jr nz,alterna_los_pies		;7924   ; no: de dos en dos
	ld (ix+00fh),d		;7926   ; guarda postura
	ret			;7929   ; fin de postura_de_andar
alterna_los_pies:		; De dos en dos
	ld a,(ix+00fh)		;792a   ; postura
	inc a			;792d   ; postura + 1
	and 001h		;792e   ; postura: solo los bits de 1
	ld (ix+00fh),a		;7930   ; guarda postura
	ret			;7933   ; fin de alterna_los_pies
mira_al_otro:		; De donde queda el otro, hacia donde mira
	ld e,(ix+000h)		;7934   ; X
	ld d,(ix+001h)		;7937   ; Y
	ld a,02ch		;793a   ; 0x2C menos Y
	add a,e			;793c   ; 0x2C menos Y + X
	add a,d			;793d   ; 0x2C menos Y + X + Y
	ld b,a			;793e   ; 0x2C menos Y + X + Y, a B
	ld a,054h		;793f   ; 0x54 menos Y
	add a,e			;7941   ; 0x54 menos Y + X
	add a,e			;7942   ; 0x54 menos Y + X + X
	sub d			;7943   ; 0x54 menos Y + X + X - Y
	sub d			;7944   ; 0x54 menos Y + X + X - Y - Y
	ld e,a			;7945   ; 0x54 menos Y + X + X - Y - Y, a E
	ld d,b			;7946   ; 0x2C menos Y + X + Y, a D
	ld l,(iy+000h)		;7947   ; X
	ld h,(iy+001h)		;794a   ; Y
	ld a,02ch		;794d   ; 0x2C menos Y
	add a,l			;794f   ; 0x2C menos Y + X
	add a,h			;7950   ; 0x2C menos Y + X + Y
	ld b,a			;7951   ; 0x2C menos Y + X + Y, a B
	ld a,054h		;7952   ; 0x54 menos Y
	add a,l			;7954   ; 0x54 menos Y + X
	add a,l			;7955   ; 0x54 menos Y + X + X
	sub h			;7956   ; 0x54 menos Y + X + X - Y
	sub h			;7957   ; 0x54 menos Y + X + X - Y - Y
	ld l,a			;7958   ; 0x54 menos Y + X + X - Y - Y, a L
	ld h,b			;7959   ; 0x2C menos Y + X + Y, a H
	ld a,e			;795a   ; 0x54 menos Y + X + X - Y - Y, a A
	cp l			;795b   ; 0x54 menos Y + X + X - Y - Y, contra 0x54 menos Y + X + X - Y - Y
	jr nc,mira_al_otro_1		;795c   ; no: adelante, a 0x7964: quita el bit 1: marcas
	set 1,(ix+002h)		;795e   ; pone el bit 1: marcas
	jr mira_al_otro_2		;7962   ; adelante, a 0x7968: pone el bit 0: marcas
mira_al_otro_1:
	res 1,(ix+002h)		;7964   ; quita el bit 1: marcas
mira_al_otro_2:
	ld a,d			;7968   ; 0x2C menos Y + X + Y, a A
	cp h			;7969   ; 0x2C menos Y + X + Y, contra 0x2C menos Y + X + Y
	jr nc,mira_al_otro_3		;796a   ; no: adelante, a 0x7971: quita el bit 0: marcas
	set 0,(ix+002h)		;796c   ; pone el bit 0: marcas
	ret			;7970   ; fin de mira_al_otro
mira_al_otro_3:
	res 0,(ix+002h)		;7971   ; quita el bit 0: marcas
	ret			;7975   ; fin de mira_al_otro
golpe:		; El disparo: con una direccion, un golpe; solo, la guardia
	set 4,(ix+002h)		;7976   ; pone la marca: disparo pulsado
	xor a			;797a   ; A a cero, y sin acarreo
	bit 2,e		;797b   ; ABAJO?
	jr z,golpe_1		;797d   ; no: adelante, a 0x7983: ARRIBA
	ld a,004h		;797f   ; la fila de ABAJO, en la tabla
	jr golpe_2		;7981   ; adelante, a 0x7989: DERECHA
golpe_1:
	bit 3,e		;7983   ; ARRIBA?
	jr z,golpe_4		;7985   ; no: adelante, a 0x7998: DERECHA
	ld a,001h		;7987   ; la fila de ARRIBA
golpe_2:
	bit 0,e		;7989   ; DERECHA?
	jr z,golpe_3		;798b   ; no: adelante, a 0x7990: IZQUIERDA
	inc a			;798d   ; la fila de ARRIBA + 1
	jr golpe_6		;798e   ; adelante, a 0x79A6: sin direccion: pone o quita la guardia
golpe_3:
	bit 1,e		;7990   ; IZQUIERDA?
	jr z,golpe_6		;7992   ; no: adelante, a 0x79A6: sin direccion: pone o quita la guardia
	inc a			;7994   ; la fila de ARRIBA + 1
	inc a			;7995   ; la fila de ARRIBA + 1
	jr golpe_6		;7996   ; adelante, a 0x79A6: sin direccion: pone o quita la guardia
golpe_4:
	bit 0,e		;7998   ; DERECHA?
	jr z,golpe_5		;799a   ; no: adelante, a 0x79A0: IZQUIERDA
	ld a,007h		;799c   ; la fila de DERECHA
	jr golpe_6		;799e   ; adelante, a 0x79A6: sin direccion: pone o quita la guardia
golpe_5:
	bit 1,e		;79a0   ; IZQUIERDA?
	jr z,golpe_6		;79a2   ; no: adelante, a 0x79A6: sin direccion: pone o quita la guardia
	ld a,008h		;79a4   ; la fila de IZQUIERDA
golpe_6:
	and a			;79a6   ; mira si A es cero
	jr nz,elige_el_golpe		;79a7   ; no: la tabla de los golpes o la de la guardia, segun la direccion y la distancia
	ld e,000h		;79a9   ; sin direccion: pone o quita la guardia
	ld a,(ix+002h)		;79ab   ; marcas
	xor 004h		;79ae   ; marcas, con los bits de 4 del reves
	ld (ix+002h),a		;79b0   ; guarda marcas
	bit 2,a		;79b3   ; en guardia?
	jr z,golpe_7		;79b5   ; no: adelante, a 0x79B9: de quien es el turno
	ld e,001h		;79b7   ; en guardia o no: 1
golpe_7:
	ld a,(0a408h)		;79b9   ; de quien es el turno: 0 el primero, 1 el segundo
	jp letra_de_guardia		;79bc   ; A si ataca y D si se defiende
suelto_ret:		; Un RET suelto
	ret			;79bf   ; un RET al que no llega nadie
elige_el_golpe:		; La tabla de los golpes o la de la guardia, segun la direccion y la distancia
	add a,a			;79c0   ; la direccion, por 12: cuatro distancias
	add a,a			;79c1   ; la direccion, por 4
	ld c,a			;79c2
	add a,a			;79c3   ; la direccion, por 8, y mas 4
	add a,c			;79c4
	ld l,a			;79c5
	ld h,000h		;79c6
	ld bc,0705dh		;79c8   ; los golpes
	bit 2,(ix+002h)		;79cb   ; en guardia?
	jr z,elige_el_golpe_1		;79cf   ; no: adelante, a 0x79D4: A, de 0 a 3
	ld bc,070c9h		;79d1   ; las guardias
elige_el_golpe_1:
	add hl,bc			;79d4   ; HL + lo mismo, con la guardia puesta
	push hl			;79d5   ; guarda HL mientras llama a a_que_distancia
	call a_que_distancia		;79d6   ; A, de 0 a 3
	ld (ix+009h),a		;79d9   ; guarda a que distancia
	ld c,a			;79dc   ; la distancia, de 0 a 3, a C
	add a,a			;79dd   ; x 2: A, de 0 a 3
	add a,c			;79de   ; la distancia + la distancia, de 0 a 3
	pop hl			;79df   ; HL otra vez, como en 0x79D5
	ld b,000h		;79e0   ; B a cero: solo cuenta C
	ld c,a			;79e2   ; la distancia + la distancia, de 0 a 3, a C
	add hl,bc			;79e3   ; HL + BC
	inc hl			;79e4   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;79e5   ; lee el byte que toca: danio
	ld (ix+008h),a		;79e6   ; guarda danio
	inc hl			;79e9   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;79ea   ; lee el byte que toca
	push hl			;79eb   ; guarda HL mientras llama a luz_del_golpe
	push bc			;79ec   ; guarda BC mientras llama a luz_del_golpe
	push de			;79ed   ; guarda DE mientras llama a luz_del_golpe
	push af			;79ee   ; guarda A y banderas mientras llama a luz_del_golpe
	ld c,a			;79ef   ; donde ha pegado para luz_del_golpe
	ld a,(0a408h)		;79f0   ; de quien es el turno: 0 el primero, 1 el segundo
	ld b,042h		;79f3   ; el color: 0x42
	bit 2,(ix+002h)		;79f5   ; en guardia?
	call z,luz_del_golpe		;79f9   ; en la foto del que recibe, donde apunta el golpe
	pop af			;79fc   ; A y banderas otra vez: donde pega, o que tapa
	pop de			;79fd   ; DE otra vez: donde pega, o que tapa
	pop bc			;79fe   ; BC otra vez: donde pega, o que tapa
	pop hl			;79ff   ; HL otra vez: donde pega, o que tapa
	ld (ix+003h),a		;7a00   ; guarda donde pega, o que tapa
	dec hl			;7a03   ; HL, al byte de antes
	dec hl			;7a04   ; HL, al byte de antes
	ld a,(hl)			;7a05   ; lee el byte que toca
	cp 0feh		;7a06   ; 0xFE?
	jr z,alterna_la_mano		;7a08   ; si: la izquierda y la derecha, una vez cada una
lanza_el_golpe:		; Cuanto tarda, segun lo rapido que sea
	ld (ix+004h),a		;7a0a   ; guarda la postura del golpe
	ld a,00ah		;7a0d   ; 0x0A, para lo que tarda el golpe
	sub (ix+00ch)		;7a0f   ; rapidez
	ld (ix+005h),a		;7a12   ; guarda lo que tarda el golpe
	ld a,003h		;7a15   ; 3, para imagenes de golpe
	ld (ix+006h),a		;7a17   ; guarda imagenes de golpe
	jp golpe_en_marcha		;7a1a   ; espera, pega y vuelve
alterna_la_mano:		; La izquierda y la derecha, una vez cada una
	ld a,(ix+002h)		;7a1d   ; marcas
	xor 008h		;7a20   ; marcas, con los bits de 8 del reves
	ld (ix+002h),a		;7a22   ; guarda marcas
	ld e,00eh		;7a25   ; la izquierda, o la 0x0F, la otra
	bit 3,a		;7a27   ; la otra mano?
	jp z,alterna_la_mano_1		;7a29   ; no: adelante, a 0x7A2D
	inc e			;7a2c   ; la izquierda, o la 0x0F, la otra + 1
alterna_la_mano_1:
	ld a,e			;7a2d   ; la izquierda, o la 0x0F, la otra, a A
	jr lanza_el_golpe		;7a2e   ; cuanto tarda, segun lo rapido que sea
en_el_suelo:		; Cae, espera la cuenta y se levanta
	bit 7,(ix+002h)		;7a30   ; levantandose?
	jp nz,levantandose		;7a34   ; si: hasta que esta en pie
	bit 5,(ix+002h)		;7a37   ; en el suelo?
	jr z,cuenta_en_marcha		;7a3b   ; no: con tres caidas, KO tecnico
	ld a,(ix+00ah)		;7a3d   ; cuenta en el suelo
	dec a			;7a40   ; cuenta en el suelo - 1
	ld (ix+00ah),a		;7a41   ; guarda cuenta en el suelo
	jr nz,una_caida_mas_1		;7a44   ; no: adelante, a 0x7A65: postura
	res 5,(ix+002h)		;7a46   ; quita la marca: en el suelo
	ld hl,0a40fh		;7a4a   ; caidas del primero en el asalto
	ld a,(0a408h)		;7a4d   ; de quien es el turno: 0 el primero, 1 el segundo
	and a			;7a50   ; es cero? (de quien es el turno: 0 el primero, 1 el segundo)
	jr z,una_caida_mas		;7a51   ; si: una mas para el que ha caido
	ld hl,0a410h		;7a53   ; caidas del segundo en el asalto
una_caida_mas:		; Una mas para el que ha caido
	inc (hl)			;7a56   ; caidas del primero en el asalto + 1
	ld a,000h		;7a57   ; de quien: 0
	call icono_del_que_cuenta		;7a59   ; encendido uno y apagado el otro
	xor a			;7a5c   ; A a cero, para cuanto lleva el arbitro
	ld (0030bh),a		;7a5d   ; guarda cuanto lleva el arbitro: 0xFA, 0xFB... nadie en el suelo
	ld a,00ah		;7a60   ; 0x0A, para imagenes hasta el numero siguiente
	ld (0a405h),a		;7a62   ; guarda imagenes hasta el numero siguiente
una_caida_mas_1:
	ld a,012h		;7a65   ; 0x12, para postura
	ld (ix+00fh),a		;7a67   ; guarda postura
	ld hl,061e8h		;7a6a   ; marcas del arbitro
	set 6,(hl)		;7a6d   ; pone el bit 6 de marcas del arbitro
	ret			;7a6f   ; fin de una_caida_mas
cuenta_en_marcha:		; Con tres caidas, KO tecnico
	ld a,014h		;7a70   ; 0x14, para postura
	ld (ix+00fh),a		;7a72   ; guarda postura
	ld a,(0030bh)		;7a75   ; cuanto lleva el arbitro: 0xFA, 0xFB... nadie en el suelo
	cp 001h		;7a78   ; cuanto lleva el arbitro: 1?
	jr nz,cuenta_en_marcha_1		;7a7a   ; no: adelante, a 0x7A8C: mientras se cuenta, cada dos numeros
	ld a,(0a410h)		;7a7c   ; caidas del segundo en el asalto
	cp 003h		;7a7f   ; caidas del segundo en el asalto: 3?
	jp z,gana_por_ko_tecnico		;7a81   ; si: tres caidas en el mismo asalto
	ld a,(0a40fh)		;7a84   ; caidas del primero en el asalto
	cp 003h		;7a87   ; caidas del primero en el asalto: 3?
	jp z,gana_por_ko_tecnico		;7a89   ; si: tres caidas en el mismo asalto
cuenta_en_marcha_1:
	ld a,(0a405h)		;7a8c   ; mientras se cuenta, cada dos numeros
	cp 002h		;7a8f   ; imagenes hasta el numero siguiente: 2?
	ret nz			;7a91   ; sale de cuenta_en_marcha si no es igual (mientras se cuenta, cada dos numeros)
	ld a,(0030bh)		;7a92   ; cuanto lleva el arbitro: 0xFA, 0xFB... nadie en el suelo
	bit 0,a		;7a95   ; bit 0 de cuanto lleva el arbitro?
	ret z			;7a97   ; sale de cuenta_en_marcha si es cero: cuanto lleva el arbitro
	call truco_dagon		;7a98   ; TRUCO: con D, A, G, O y N a la vez
	jr nz,se_levanta		;7a9b   ; no: el publico se calma y la energia se pinta
	ld a,0ffh		;7a9d   ; la energia, a punto de pasar de cero: se levanta ya
	ld (ix+007h),a		;7a9f   ; guarda energia
se_levanta:		; El publico se calma y la energia se pinta
	ld a,(ix+007h)		;7aa2   ; la energia quedo en negativo: sube de uno en uno
	inc a			;7aa5   ; la energia quedo en negativo: sube de uno en uno + 1
	ld (ix+007h),a		;7aa6   ; guarda energia
	ret nz			;7aa9   ; sale de se_levanta si no es cero: energia
	ld a,000h		;7aaa   ; la postura: 0
	call publico_en		;7aac   ; los veinte, en la postura A
	res 5,(ix+002h)		;7aaf   ; quita la marca: en el suelo
	res 6,(ix+002h)		;7ab3   ; quita la marca: tumbado
	set 7,(ix+002h)		;7ab7   ; pone la marca: levantandose
	ld a,005h		;7abb   ; al levantarse, 5 de energia; y con el truco
	ld (ix+00ah),a		;7abd   ; guarda cuenta en el suelo
	ld (ix+007h),a		;7ac0   ; guarda energia
	call truco_dagon		;7ac3   ; Z con D, A, G, O y N pulsadas a la vez
	jr nz,se_levanta_1		;7ac6   ; no: adelante, a 0x7ACD: las dos barras, sin nada
	ld a,040h		;7ac8   ; toda: 0x40
	ld (ix+007h),a		;7aca   ; guarda energia
se_levanta_1:
	call vacia_las_energias		;7acd   ; las dos barras, sin nada
	ld a,(061cdh)		;7ad0   ; energia del primero
	ld b,a			;7ad3   ; energia del primero, a B
	call pinta_energia_1		;7ad4   ; la del primero, de derecha a izquierda
	ld a,(061ddh)		;7ad7   ; energia del segundo
	ld b,a			;7ada   ; energia del segundo, a B
	jp pinta_energia_2		;7adb   ; la del segundo
levantandose:		; Hasta que esta en pie
	ld hl,061e8h		;7ade   ; marcas del arbitro
	res 6,(hl)		;7ae1   ; quita el bit 6 de marcas del arbitro
	ld a,(ix+00ah)		;7ae3   ; cuenta en el suelo
	dec a			;7ae6   ; cuenta en el suelo - 1
	ld (ix+00ah),a		;7ae7   ; guarda cuenta en el suelo
	jr nz,levantandose_1		;7aea   ; no: adelante, a 0x7B03: postura
	res 7,(ix+002h)		;7aec   ; quita la marca: levantandose
	ld hl,0a404h		;7af0   ; que asalto es
	ld de,011a8h		;7af3   ; direccion de la VRAM: 0x11A8
	call dos_cifras_grandes		;7af6   ; un byte en BCD
	ld a,001h		;7af9   ; de quien: 1
	call icono_del_que_cuenta		;7afb   ; encendido uno y apagado el otro
	ld a,0feh		;7afe   ; 0xFE, para cuanto lleva el arbitro
	ld (0030bh),a		;7b00   ; guarda cuanto lleva el arbitro: 0xFA, 0xFB... nadie en el suelo
levantandose_1:
	ld a,012h		;7b03   ; 0x12, para postura
	ld (ix+00fh),a		;7b05   ; guarda postura
	ret			;7b08   ; fin de levantandose
golpe_en_marcha:		; Espera, pega y vuelve
	ld a,(ix+005h)		;7b09   ; lo que tarda el golpe
	and a			;7b0c   ; es cero? (lo que tarda el golpe)
	jr z,golpe_en_marcha_1		;7b0d   ; si: adelante, a 0x7B16: la postura del golpe
	dec a			;7b0f
	ld (ix+005h),a		;7b10   ; guarda lo que tarda el golpe
	jp nz,baila		;7b13   ; no: un pie y otro mientras espera
golpe_en_marcha_1:
	ld a,(ix+004h)		;7b16   ; la postura del golpe
	ld (ix+00fh),a		;7b19   ; guarda postura
	bit 2,(ix+002h)		;7b1c   ; en guardia?
	and a			;7b20   ; es cero? (la postura del golpe)
	call nz,encaja		;7b21   ; la postura del que recibe, si le llega
	ld a,(ix+006h)		;7b24   ; imagenes de golpe
	dec a			;7b27   ; imagenes de golpe - 1
	ld (ix+006h),a		;7b28   ; guarda imagenes de golpe
	call z,llega_el_golpe		;7b2b   ; al acabar el movimiento
	ld a,(ix+006h)		;7b2e   ; imagenes de golpe
	and a			;7b31   ; es cero? (imagenes de golpe)
	ret nz			;7b32   ; sale de golpe_en_marcha si no es cero: imagenes de golpe
	ld hl,(0a41bh)		;7b33   ; el ruido del golpe
	ld a,(0a41dh)		;7b36   ; en que canal
	jp pon_la_voz		;7b39   ; la partitura HL, en el canal A
baila:		; Un pie y otro mientras espera
	ld a,(ix+00fh)		;7b3c   ; postura
	inc a			;7b3f   ; postura + 1
	and 001h		;7b40   ; postura: solo los bits de 1
	ld (ix+00fh),a		;7b42   ; guarda postura
	ret			;7b45   ; fin de baila
encaja:		; La postura del que recibe, si le llega
	ld a,(iy+002h)		;7b46   ; marcas
	and 0e0h		;7b49   ; marcas: solo los bits de 0xE0
	ret nz			;7b4b   ; sale de encaja si no es cero: marcas
	bit 2,(ix+002h)		;7b4c   ; en guardia?
	ret nz			;7b50   ; si: sale de encaja
	call a_que_distancia		;7b51   ; A, de 0 a 3
	cp 003h		;7b54   ; la distancia, de 0 a 3: 3?
	ret z			;7b56   ; sale de encaja si es igual (A, de 0 a 3)
	ld a,(ix+003h)		;7b57   ; donde pega, o que tapa
	and (iy+003h)		;7b5a   ; donde pega, o que tapa
	ret nz			;7b5d   ; sale de encaja si no es cero: donde pega, o que tapa
	ld a,(ix+003h)		;7b5e   ; donde pega, o que tapa
	and 01fh		;7b61   ; donde pega, o que tapa: solo los bits de 0x1F
	ld (iy+00fh),017h		;7b63   ; postura: 0x17
	jr nz,encaja_1		;7b67   ; no: adelante, a 0x7B6C: el golpe que no llega
	dec (iy+00fh)		;7b69   ; postura, uno menos
encaja_1:
	ret			;7b6c   ; fin de encaja
llega_el_golpe:		; Al acabar el movimiento: si alcanza, dania
	ld hl,0822ch		;7b6d   ; el golpe que no llega
	ld (0a41bh),hl		;7b70   ; guarda el ruido del golpe
	xor a			;7b73   ; A a cero, para en que canal
	ld (0a41dh),a		;7b74   ; guarda en que canal
	ld a,(ix+003h)		;7b77   ; donde pega, o que tapa
	ld c,a			;7b7a   ; donde pega, o que tapa, a C
	bit 2,(ix+002h)		;7b7b   ; en guardia?
	ret nz			;7b7f   ; si: sale de llega_el_golpe
	ld a,(0a408h)		;7b80   ; de quien es el turno: 0 el primero, 1 el segundo
	ld b,047h		;7b83   ; el color: 0x47
	call luz_del_golpe		;7b85   ; en la foto del que recibe, donde apunta el golpe
	ld a,(iy+002h)		;7b88   ; marcas
	and 0e0h		;7b8b   ; marcas: solo los bits de 0xE0
	ret nz			;7b8d   ; sale de llega_el_golpe si no es cero: marcas
	ld a,(ix+009h)		;7b8e   ; a que distancia
	cp 003h		;7b91   ; a que distancia: 3?
	ret z			;7b93   ; sale de llega_el_golpe si es igual (a que distancia)
	ld a,(ix+003h)		;7b94   ; donde pega, o que tapa
	and (iy+003h)		;7b97   ; donde pega, o que tapa
	ret nz			;7b9a   ; sale de llega_el_golpe si no es cero: donde pega, o que tapa
	ld hl,08216h		;7b9b   ; el golpe que llega, y el tablero
	ld (0a41bh),hl		;7b9e   ; guarda el ruido del golpe
	ld a,002h		;7ba1   ; 2, para en que canal
	ld (0a41dh),a		;7ba3   ; guarda en que canal
	jp dania_al_otro		;7ba6   ; le quita la energia, si no se cubre ahi
a_que_distancia:		; A, de 0 a 3; con 3 no se llega
	ld a,(061c8h)		;7ba9   ; marcas del primero
	and 003h		;7bac   ; marcas del primero: solo los bits de 3
	jr z,a_que_distancia_3		;7bae   ; si: adelante, a 0x7BD3: X del primero
	cp 001h		;7bb0   ; marcas del primero: 1?
	jr z,a_que_distancia_2		;7bb2   ; si: adelante, a 0x7BCA: Y del segundo
	cp 002h		;7bb4   ; marcas del primero: 2?
	jr z,a_que_distancia_1		;7bb6   ; si: adelante, a 0x7BC1: Y del primero
	ld a,(061d6h)		;7bb8   ; X del segundo
	ld hl,061c6h		;7bbb   ; X del primero
	sub (hl)			;7bbe   ; X del segundo - X del primero
	jr mide_el_lado		;7bbf   ; si no estan alineados, no se llega
a_que_distancia_1:
	ld a,(061c7h)		;7bc1   ; Y del primero
	ld hl,061d7h		;7bc4   ; Y del segundo
	sub (hl)			;7bc7   ; Y del primero - Y del segundo
	jr mide_el_lado_1		;7bc8   ; adelante, a 0x7BEA: X del segundo
a_que_distancia_2:
	ld a,(061d7h)		;7bca   ; Y del segundo
	ld hl,061c7h		;7bcd   ; Y del primero
	sub (hl)			;7bd0   ; Y del segundo - Y del primero
	jr mide_el_lado_1		;7bd1   ; adelante, a 0x7BEA: X del segundo
a_que_distancia_3:
	ld a,(061c6h)		;7bd3   ; X del primero
	ld hl,061d6h		;7bd6   ; X del segundo
	sub (hl)			;7bd9   ; X del primero - X del segundo
mide_el_lado:		; Si no estan alineados, no se llega
	ex af,af'			;7bda   ; guarda A en el otro juego: Y del segundo
	ld a,(061d7h)		;7bdb   ; Y del segundo
	ld hl,061c7h		;7bde   ; Y del primero
	sub (hl)			;7be1   ; Y del segundo - Y del primero
	cp 002h		;7be2   ; Y del segundo - Y del primero: 2?
	jr c,mide_el_lado_2		;7be4   ; si: adelante, a 0x7BFA
	cp 0fdh		;7be6   ; Y del segundo - Y del primero: 0xFD?
	jr c,mide_el_lado_3		;7be8   ; si: adelante, a 0x7C07
mide_el_lado_1:
	ex af,af'			;7bea   ; recupera el A guardado: X del segundo
	ld a,(061d6h)		;7beb   ; X del segundo
	ld hl,061c6h		;7bee   ; X del primero
	sub (hl)			;7bf1   ; X del segundo - X del primero
	cp 002h		;7bf2   ; X del segundo - X del primero: 2?
	jr c,mide_el_lado_2		;7bf4   ; si: adelante, a 0x7BFA
	cp 0fdh		;7bf6   ; X del segundo - X del primero: 0xFD?
	jr c,mide_el_lado_3		;7bf8   ; si: adelante, a 0x7C07
mide_el_lado_2:
	ex af,af'			;7bfa   ; guarda A en el otro juego
	cp 007h		;7bfb   ; Y del segundo - Y del primero: 7?
	jr c,mide_el_lado_6		;7bfd   ; si: adelante, a 0x7C10
	cp 008h		;7bff   ; Y del segundo - Y del primero: 8?
	jr c,mide_el_lado_5		;7c01   ; si: adelante, a 0x7C0D
	cp 009h		;7c03   ; Y del segundo - Y del primero: 9?
	jr c,mide_el_lado_4		;7c05   ; si: adelante, a 0x7C0A
mide_el_lado_3:
	ld a,003h		;7c07
	ret			;7c09   ; fin de mide_el_lado
mide_el_lado_4:
	ld a,002h		;7c0a
	ret			;7c0c   ; fin de mide_el_lado
mide_el_lado_5:
	ld a,001h		;7c0d
	ret			;7c0f   ; fin de mide_el_lado
mide_el_lado_6:
	xor a			;7c10   ; A a cero y Z
	ret			;7c11   ; sale con A a cero y Z de mide_el_lado
dania_al_otro:		; Le quita la energia, si no se cubre ahi
	bit 2,(ix+002h)		;7c12   ; en guardia?
	ret nz			;7c16   ; si: sale de dania_al_otro
	call a_que_distancia		;7c17   ; A, de 0 a 3
	cp 003h		;7c1a   ; la distancia, de 0 a 3: 3?
	ret z			;7c1c   ; sale de dania_al_otro si es igual (A, de 0 a 3)
	ld hl,0a40eh		;7c1d   ; golpes del primero en el asalto
	ld a,(0a408h)		;7c20   ; de quien es el turno: 0 el primero, 1 el segundo
	and a			;7c23   ; es cero? (de quien es el turno: 0 el primero, 1 el segundo)
	jr z,dania_al_otro_1		;7c24   ; si: adelante, a 0x7C29: donde pega, o que tapa
	ld hl,0a411h		;7c26   ; golpes del segundo en el asalto
dania_al_otro_1:
	inc (hl)			;7c29   ; golpes del segundo en el asalto + 1
	ld a,(ix+003h)		;7c2a   ; donde pega, o que tapa
	and (iy+003h)		;7c2d   ; donde pega, o que tapa
	cp (ix+003h)		;7c30   ; si la guardia tapa todo lo que pega, nada
	ret z			;7c33   ; sale de dania_al_otro si es igual (si la guardia tapa todo lo que pega)
	ld a,(iy+007h)		;7c34   ; energia
	sub (ix+008h)		;7c37   ; la energia, menos el danio
	ld (iy+007h),a		;7c3a   ; guarda energia
	jr c,al_suelo		;7c3d   ; si: se ha quedado sin energia
	ld a,(0a408h)		;7c3f   ; de quien es el turno: 0 el primero, 1 el segundo
	and a			;7c42   ; es cero? (de quien es el turno: 0 el primero, 1 el segundo)
	jr z,pinta_las_energias		;7c43   ; si: las dos barras
	ld hl,0a40ah		;7c45   ; que rival toca
	ld a,(hl)			;7c48   ; lee que rival toca
	cp 005h		;7c49   ; Whitaker?
	jr nz,pinta_las_energias		;7c4b   ; no: las dos barras
	ld a,(iy+007h)		;7c4d   ; energia
	sub 007h		;7c50   ; sus golpes quitan siete mas
	ld (iy+007h),a		;7c52   ; guarda energia
	jr c,al_suelo		;7c55   ; si: se ha quedado sin energia
pinta_las_energias:		; Las dos barras
	ld a,(061cdh)		;7c57   ; energia del primero
	ld b,a			;7c5a   ; energia del primero, a B
	call pinta_energia_1		;7c5b   ; la del primero, de derecha a izquierda
	ld a,(061ddh)		;7c5e   ; energia del segundo
	ld b,a			;7c61   ; energia del segundo, a B
	jp pinta_energia_2		;7c62   ; la del segundo
al_suelo:		; Se ha quedado sin energia
	ld a,(iy+002h)		;7c65   ; marcas
	set 5,a		;7c68   ; pone: en el suelo
	set 6,a		;7c6a   ; pone: tumbado
	ld (iy+002h),a		;7c6c   ; guarda marcas
	ld a,005h		;7c6f   ; 5, para cuenta en el suelo
	ld (iy+00ah),a		;7c71   ; guarda cuenta en el suelo
	ld a,002h		;7c74   ; la postura: 2
	call publico_en		;7c76   ; los veinte, en la postura A
	jr pinta_las_energias		;7c79   ; las dos barras
publico_en:		; Los veinte, en la postura A
	ld hl,06207h		;7c7b   ; la postura del primero del publico
	ld b,014h		;7c7e   ; 20 vueltas
	ld de,00005h		;7c80   ; 5: para sumarlo
publico_en_1:
	ld (hl),a			;7c83   ; lo guarda en la postura del primero del publico
	add hl,de			;7c84   ; la postura del primero del publico + 5: para sumarlo
	djnz publico_en_1		;7c85   ; repite desde 0x7C83, 20 vueltas
	jp pinta_el_fondo		;7c87   ; la grada y los veinte del publico
suelto_publico:		; Cambiaria a uno del publico al azar; nadie lo llama
	call azar		;7c8a   ; con el registro R y lo que haya en la memoria
	and 003h		;7c8d   ; un numero al azar: solo los bits de 3
	jp nz,pinta_el_fondo		;7c8f   ; no: la grada y los veinte del publico
	ld bc,06205h		;7c92   ; los veinte del publico
	call azar		;7c95   ; con el registro R y lo que haya en la memoria
	and 001h		;7c98   ; un numero al azar: solo los bits de 1
	jr z,suelto_publico_1		;7c9a   ; si: adelante, a 0x7C9F: con el registro R y lo que haya
	ld bc,06237h		;7c9c
suelto_publico_1:
	call azar		;7c9f   ; con el registro R y lo que haya en la memoria
	and 003h		;7ca2   ; un numero al azar: solo los bits de 3
	ld h,000h		;7ca4   ; H a cero, para multiplicar solo L
	ld l,a			;7ca6   ; un numero al azar, a L
	ld d,h			;7ca7   ; H a cero, para multiplicar solo L, a D
	ld e,l			;7ca8   ; un numero al azar, a E
	add hl,hl			;7ca9   ; x 4: con el registro R y lo que haya en la memoria
	add hl,hl			;7caa   ; HL x 2, y ya esta
	add hl,de			;7cab   ; HL + DE
	inc hl			;7cac   ; HL al byte siguiente, para la proxima
	inc hl			;7cad   ; HL al byte siguiente, que es el que toca
	add hl,bc			;7cae   ; HL + BC
	ld a,(hl)			;7caf   ; lee el byte que toca
	xor 001h		;7cb0   ; A, con los bits de 1 del reves
	ld (hl),a			;7cb2   ; lo guarda donde apunta HL
pinta_el_fondo:		; La grada y los veinte del publico
	ld a,0c9h		;7cb3   ; 0xC9, para lo escribe dentro de la instruccion de 0x9709
	ld (09709h),a		;7cb5   ; lo escribe dentro de la instruccion de 0x9709
	ld hl,0083eh		;7cb8   ; la parte mas alta del fondo
	ld de,03f19h		;7cbb   ; donde se monta la escena
	call pinta_grada		;7cbe   ; una imagen, en la ventana
	ld hl,0093eh		;7cc1   ; la siguiente
	ld de,03f1dh		;7cc4   ; donde: 0x3F1D
	call pinta_grada		;7cc7   ; una imagen, en la ventana
	ld hl,009e4h		;7cca   ; la siguiente
	ld de,03f20h		;7ccd   ; donde: 0x3F20
	call pinta_grada		;7cd0   ; una imagen, en la ventana
	ld hl,00a54h		;7cd3   ; la mas baja
	ld de,03f23h		;7cd6   ; donde: 0x3F23
	call pinta_grada		;7cd9   ; una imagen, en la ventana
	ld hl,0083eh		;7cdc   ; la parte mas alta del fondo
	ld de,03f38h		;7cdf   ; donde: 0x3F38
	call pinta_grada_reves		;7ce2   ; la misma, dada la vuelta
	ld hl,0093eh		;7ce5   ; la siguiente
	ld de,03f34h		;7ce8   ; donde: 0x3F34
	call pinta_grada_reves		;7ceb   ; la misma, dada la vuelta
	ld hl,009e4h		;7cee   ; la siguiente
	ld de,03f31h		;7cf1   ; donde: 0x3F31
	call pinta_grada_reves		;7cf4   ; la misma, dada la vuelta
	ld hl,00a54h		;7cf7   ; la mas baja
	ld de,03f2eh		;7cfa   ; donde: 0x3F2E
	call pinta_grada_reves		;7cfd   ; la misma, dada la vuelta
	ld a,(0a40ah)		;7d00   ; que rival toca
	and a			;7d03   ; es cero? (que rival toca)
	jp z,fondo_pintado		;7d04   ; si: Y las cajas, a guardar otra vez
	ld b,00ah		;7d07   ; 10 vueltas
	ld hl,06205h		;7d09   ; los veinte del publico
pinta_el_fondo_1:
	push bc			;7d0c   ; guarda BC mientras llama a pinta_figura
	ld e,(hl)			;7d0d   ; E, byte bajo de los veinte del publico
	inc hl			;7d0e   ; HL al byte siguiente de los veinte del publico
	ld d,(hl)			;7d0f   ; D, byte alto de los veinte del publico
	inc hl			;7d10   ; HL al byte siguiente de los veinte del publico
	ld a,(hl)			;7d11   ; lee los veinte del publico
	inc hl			;7d12   ; HL al byte siguiente de los veinte del publico
	ld c,(hl)			;7d13   ; C, byte bajo de los veinte del publico
	inc hl			;7d14   ; HL al byte siguiente de los veinte del publico
	ld b,(hl)			;7d15   ; B, byte alto de los veinte del publico
	inc hl			;7d16   ; HL al byte siguiente de los veinte del publico
	push hl			;7d17   ; guarda HL mientras llama a pinta_figura
	add a,a			;7d18   ; x 2: los veinte del publico
	ld h,000h		;7d19
	ld l,a			;7d1b   ; los veinte del publico + los veinte del publico, a L
	add hl,bc			;7d1c   ; HL + BC
	ld a,(hl)			;7d1d   ; lee el byte que toca
	inc hl			;7d1e   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;7d1f
	ld l,a			;7d20
	call pinta_figura		;7d21   ; HL, la figura
	pop hl			;7d24   ; HL otra vez: 10 vueltas
	pop bc			;7d25   ; BC otra vez: 10 vueltas
	djnz pinta_el_fondo_1		;7d26   ; repite desde 0x7D0C, 10 vueltas
	ld b,00ah		;7d28   ; 10 vueltas
pinta_el_fondo_2:
	push bc			;7d2a   ; guarda BC mientras llama a pinta_figura_al_reves
	ld e,(hl)			;7d2b   ; E, byte bajo de la direccion leida
	inc hl			;7d2c   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;7d2d   ; D, byte alto de la direccion leida
	inc hl			;7d2e   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;7d2f   ; lee el byte que toca
	inc hl			;7d30   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;7d31   ; C, byte bajo de la direccion leida
	inc hl			;7d32   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;7d33   ; B, byte alto: la postura, por 2: una palabra
	inc hl			;7d34   ; HL al byte siguiente, para la proxima
	push hl			;7d35   ; guarda HL mientras llama a pinta_figura_al_reves
	add a,a			;7d36   ; la postura, por 2: una palabra
	ld h,000h		;7d37
	ld l,a			;7d39
	add hl,bc			;7d3a   ; HL + BC
	ld a,(hl)			;7d3b   ; lee el byte que toca
	inc hl			;7d3c   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;7d3d
	ld l,a			;7d3e
	call pinta_figura_al_reves		;7d3f   ; la misma, mirando al otro lado
	pop hl			;7d42   ; HL otra vez, como en 0x7D35
	pop bc			;7d43   ; BC otra vez, como en 0x7D2A
	djnz pinta_el_fondo_2		;7d44   ; repite desde 0x7D2A, 10 vueltas
fondo_pintado:		; Y las cajas, a guardar otra vez
	xor a			;7d46   ; A a cero, y sin acarreo
	ld (09709h),a		;7d47   ; lo escribe dentro de la instruccion de 0x9709
	ret			;7d4a   ; fin de fondo_pintado
prepara_el_combate:		; Puntos, fichas, cartel y tiempo
	call vacia_las_energias		;7d4b   ; las dos barras, sin nada
	call reparte_el_publico		;7d4e   ; con cual de los cuatro repartos animan
	xor a			;7d51   ; A a cero, para los veinte, en la postura A
	call publico_en		;7d52   ; los veinte, en la postura A
	call fichas_del_combate		;7d55   ; los tres a su esquina
	ld hl,06192h		;7d58   ; los puntos de cada asalto
	ld de,06193h		;7d5b
	ld (hl),000h		;7d5e   ; 0, en los puntos de cada asalto
	ld bc,00018h		;7d60   ; 24 bytes
	ldir		;7d63   ; copia los puntos de cada asalto
	ld hl,06192h		;7d65   ; los puntos de cada asalto
	ld (00309h),hl		;7d68   ; guarda donde se apunta el asalto en la tabla de puntos
	xor a			;7d6b   ; A a cero, para que asalto es
	ld (0a404h),a		;7d6c   ; guarda que asalto es
	ld a,(0a40ah)		;7d6f   ; que rival toca
	and a			;7d72   ; es cero? (que rival toca)
	call nz,la_chica_del_cartel		;7d73   ; cruza el cuadrilatero con el numero del asalto
	call campana		;7d76   ; quince golpes, con el cartel parpadeando
	xor a			;7d79   ; A a cero, para A si ataca y D si se defiende
	ld e,a			;7d7a   ; en guardia o no para letra_de_guardia
	call letra_de_guardia		;7d7b   ; A si ataca y D si se defiende
	ld a,001h		;7d7e   ; de quien: 1
	ld e,000h		;7d80   ; en guardia o no: 0
	call letra_de_guardia		;7d82   ; A si ataca y D si se defiende
	ld a,0fah		;7d85   ; 0xFA, para cuanto lleva el arbitro
	ld (0030bh),a		;7d87   ; guarda cuanto lleva el arbitro: 0xFA, 0xFB... nadie en el suelo
	ld hl,(0030ch)		;7d8a   ; lo que dura un asalto
	ld (00313h),hl		;7d8d   ; guarda minutos que quedan
	jp asalto_siguiente		;7d90   ; el numero, en el marcador
fichas_del_combate:		; Los tres a su esquina; el rival, el que toca
	ld hl,00202h		;7d93
	ld (061d6h),hl		;7d96   ; guarda X del segundo
	ld hl,02828h		;7d99
	ld (061c6h),hl		;7d9c   ; guarda X del primero
	ld hl,02802h		;7d9f
	ld (061e6h),hl		;7da2   ; guarda X del arbitro
	ld hl,062ach		;7da5   ; como empieza la ficha
	ld de,061c8h		;7da8   ; marcas del primero
	ld bc,0000eh		;7dab   ; 14 bytes
	ldir		;7dae   ; copia como empieza la ficha en: marcas del primero
	ld de,062bah		;7db0   ; como empieza, con dos jugadores
	ld a,(0a402h)		;7db3   ; 1 si juegan dos
	cp 001h		;7db6   ; 1 si juegan dos: 1?
	jr z,ficha_del_rival_1		;7db8   ; si: adelante, a 0x7DC8: marcas del segundo
ficha_del_rival:		; DE, la del numero 0xA40A
	ld a,(0a40ah)		;7dba   ; que rival toca
	add a,a			;7dbd   ; x 2: que rival toca
	ld h,000h		;7dbe
	ld l,a			;7dc0   ; que rival toca + que rival toca, a L
	ld bc,062c8h		;7dc1
	add hl,bc			;7dc4   ; HL + donde esta la de cada uno
	ld e,(hl)			;7dc5   ; E, byte bajo: marcas del segundo
	inc hl			;7dc6   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;7dc7   ; D, byte alto: marcas del segundo
ficha_del_rival_1:
	ld hl,061d8h		;7dc8   ; marcas del segundo
	ex de,hl			;7dcb   ; HL pasa a DE: marcas del segundo
	ld bc,0000eh		;7dcc   ; 14 bytes
	ldir		;7dcf   ; copia BC bytes de HL a DE
	ld hl,061e8h		;7dd1   ; marcas del arbitro
	ld de,061e9h		;7dd4
	ld (hl),000h		;7dd7   ; 0, en marcas del arbitro
	ld bc,0000ah		;7dd9   ; 10 bytes
	ldir		;7ddc   ; copia marcas del arbitro
	ld a,(061c8h)		;7dde   ; marcas del primero
	and 0fch		;7de1   ; marcas del primero: solo los bits de 0xFC
	ld (061c8h),a		;7de3   ; guarda marcas del primero
	ld a,(061d8h)		;7de6   ; marcas del segundo
	or 003h		;7de9   ; marcas del segundo, con los bits de 3 puestos
	ld (061d8h),a		;7deb   ; guarda marcas del segundo
	ld hl,05b13h		;7dee   ; ocho, con cuatro listas cada uno
	ld (061d3h),hl		;7df1   ; guarda las figuras del primero
	ld a,(0a40ah)		;7df4   ; que rival toca
	and a			;7df7   ; es cero? (que rival toca)
	ret nz			;7df8   ; sale de ficha_del_rival si no es cero: que rival toca
	ld a,(0a402h)		;7df9   ; 1 si juegan dos
	cp 001h		;7dfc   ; 1 si juegan dos: 1?
	ret z			;7dfe   ; sale de ficha_del_rival si es igual (1 si juegan dos)
	ld hl,05b4bh		;7dff
	ld (061d3h),hl		;7e02   ; guarda las figuras del primero
	ret			;7e05   ; fin de ficha_del_rival
reparte_el_publico:		; Con cual de los cuatro repartos animan
	call azar		;7e06   ; con el registro R y lo que haya en la memoria
	and 003h		;7e09   ; un numero al azar: solo los bits de 3
	add a,a			;7e0b   ; el reparto, por 2: una palabra
	ld h,000h		;7e0c
	ld l,a			;7e0e   ; un numero al azar + un numero al azar, a L
	ld de,06328h		;7e0f   ; los cuatro del publico
	add hl,de			;7e12   ; HL + los cuatro del publico
	ld e,(hl)			;7e13   ; E, byte bajo: nueve que aplauden al primero
	inc hl			;7e14   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;7e15   ; D, byte alto: nueve que aplauden al primero
	ex de,hl			;7e16   ; HL pasa a DE, y al reves
	ld de,06269h		;7e17   ; nueve que aplauden al primero
	ld bc,00014h		;7e1a   ; 20 bytes
	ldir		;7e1d   ; copia BC bytes de HL a DE en: nueve que aplauden al primero
	ret			;7e1f   ; fin de reparte_el_publico
cerebro_sparring:		; Anda hacia ti; pega una de cada cinco veces que llega
	ld a,(061f7h)		;7e20   ; cuanto le queda de apartarse al rival
	and a			;7e23   ; es cero? (cuanto le queda de apartarse al rival)
	jr z,cerebro_sparring_1		;7e24   ; si: adelante, a 0x7E2D: A, de 0 a 3
	dec a			;7e26
	ld (061f7h),a		;7e27   ; guarda cuanto le queda de apartarse al rival
	jp se_aparta		;7e2a   ; lo contrario
cerebro_sparring_1:
	call a_que_distancia		;7e2d   ; A, de 0 a 3
	and a			;7e30   ; es cero? (A, de 0 a 3)
	jr z,cerebro_sparring_2		;7e31   ; si: adelante, a 0x7E3B: cuantas veces lo ha tenido a tiro el rival
	call va_hacia_el_otro		;7e33   ; primero, el eje en que mas le falta
	xor a			;7e36   ; A a cero, para cuantas veces lo ha tenido a tiro el rival
	ld (061f6h),a		;7e37   ; guarda cuantas veces lo ha tenido a tiro el rival
	ret			;7e3a   ; fin de cerebro_sparring
cerebro_sparring_2:
	ld e,000h		;7e3b
	ld a,(061f6h)		;7e3d   ; cuantas veces lo ha tenido a tiro el rival
	inc a			;7e40   ; cuantas veces lo ha tenido a tiro el rival + 1
	ld (061f6h),a		;7e41   ; guarda cuantas veces lo ha tenido a tiro el rival
	cp 005h		;7e44   ; cuantas veces lo ha tenido a tiro el rival: 5?
	ret nz			;7e46   ; sale de cerebro_sparring si no es igual
	xor a			;7e47   ; A a cero, para cuantas veces lo ha tenido a tiro el rival
	ld (061f6h),a		;7e48   ; guarda cuantas veces lo ha tenido a tiro el rival
	ld a,00ah		;7e4b   ; 0x0A, para cuanto le queda de apartarse al rival
	ld (061f7h),a		;7e4d   ; guarda cuanto le queda de apartarse al rival
	ld a,r		;7e50
	and 00fh		;7e52   ; 0x0A, para cuanto le queda de apartarse al rival: solo los bits de 0x0F
	jr nz,le_da_al_disparo		;7e54   ; no: con una direccion al azar
	inc a			;7e56   ; 0x0A, para cuanto le queda de apartarse al rival + 1
le_da_al_disparo:		; Con una direccion al azar
	set 4,a		;7e57   ; pone el bit 4 de 0x0A, para cuanto le queda de apartarse al rival
	ld e,a			;7e59   ; 0x0A, para cuanto le queda de apartarse al rival, a E
	ld hl,061d8h		;7e5a   ; marcas del segundo
	res 4,(hl)		;7e5d   ; quita el bit 4 de marcas del segundo
	ret			;7e5f   ; fin de le_da_al_disparo
cerebro_hernando:		; Pega en cuanto llega, y descansa diez imagenes
	ld e,000h		;7e60
	ld a,(iy+002h)		;7e62   ; marcas
	and 0e0h		;7e65   ; marcas: solo los bits de 0xE0
	jp nz,se_aparta		;7e67   ; no: lo contrario
	ld a,(061f7h)		;7e6a   ; cuanto le queda de apartarse al rival
	and a			;7e6d   ; es cero? (cuanto le queda de apartarse al rival)
	jr z,cerebro_hernando_1		;7e6e   ; si: adelante, a 0x7E77: A, de 0 a 3
	dec a			;7e70
	ld (061f7h),a		;7e71   ; guarda cuanto le queda de apartarse al rival
	jp se_aparta		;7e74   ; lo contrario
cerebro_hernando_1:
	call a_que_distancia		;7e77   ; A, de 0 a 3
	cp 003h		;7e7a   ; la distancia, de 0 a 3: 3?
	jr nz,cerebro_hernando_2		;7e7c   ; no: adelante, a 0x7E86: cuantas veces lo ha tenido a tiro el rival
	call va_hacia_el_otro		;7e7e   ; primero, el eje en que mas le falta
	xor a			;7e81   ; A a cero, para cuantas veces lo ha tenido a tiro el rival
	ld (061f6h),a		;7e82   ; guarda cuantas veces lo ha tenido a tiro el rival
	ret			;7e85   ; fin de cerebro_hernando
cerebro_hernando_2:
	ld a,(061f6h)		;7e86   ; cuantas veces lo ha tenido a tiro el rival
	inc a			;7e89   ; cuantas veces lo ha tenido a tiro el rival + 1
	ld (061f6h),a		;7e8a   ; guarda cuantas veces lo ha tenido a tiro el rival
	cp 001h		;7e8d   ; cuantas veces lo ha tenido a tiro el rival: 1?
	ret nz			;7e8f   ; sale de cerebro_hernando si no es igual
	xor a			;7e90   ; A a cero, para cuantas veces lo ha tenido a tiro el rival
	ld (061f6h),a		;7e91   ; guarda cuantas veces lo ha tenido a tiro el rival
	ld a,00ah		;7e94   ; 0x0A, para cuanto le queda de apartarse al rival
	ld (061f7h),a		;7e96   ; guarda cuanto le queda de apartarse al rival
	ld a,r		;7e99
	and 00fh		;7e9b   ; una direccion al azar
	jr nz,cerebro_hernando_3		;7e9d   ; no: adelante, a 0x7EA0: y el disparo
	inc a			;7e9f   ; 0x0A, para cuanto le queda de apartarse al rival + 1
cerebro_hernando_3:
	set 4,a		;7ea0   ; y el disparo
	ld e,a			;7ea2   ; 0x0A, para cuanto le queda de apartarse al rival, a E
	ld hl,061d8h		;7ea3   ; marcas del segundo
	res 4,(hl)		;7ea6   ; quita el bit 4 de marcas del segundo
	ret			;7ea8   ; fin de cerebro_hernando
cerebro_de_lorenzi:		; Pega en cuanto llega, y descansa tres
	ld e,000h		;7ea9
	ld a,(iy+002h)		;7eab   ; marcas
	and 0e0h		;7eae   ; marcas: solo los bits de 0xE0
	jp nz,se_aparta		;7eb0   ; no: lo contrario
	ld a,(061f7h)		;7eb3   ; cuanto le queda de apartarse al rival
	and a			;7eb6   ; es cero? (cuanto le queda de apartarse al rival)
	jr z,cerebro_de_lorenzi_1		;7eb7   ; si: adelante, a 0x7EC0: A, de 0 a 3
	dec a			;7eb9
	ld (061f7h),a		;7eba   ; guarda cuanto le queda de apartarse al rival
	jp se_aparta		;7ebd   ; lo contrario
cerebro_de_lorenzi_1:
	call a_que_distancia		;7ec0   ; A, de 0 a 3
	cp 003h		;7ec3   ; la distancia, de 0 a 3: 3?
	jr nz,cerebro_de_lorenzi_2		;7ec5   ; no: adelante, a 0x7ECF: cuantas veces lo ha tenido a tiro el rival
	call va_hacia_el_otro		;7ec7   ; primero, el eje en que mas le falta
	xor a			;7eca   ; A a cero, para cuantas veces lo ha tenido a tiro el rival
	ld (061f6h),a		;7ecb   ; guarda cuantas veces lo ha tenido a tiro el rival
	ret			;7ece   ; fin de cerebro_de_lorenzi
cerebro_de_lorenzi_2:
	ld a,(061f6h)		;7ecf   ; cuantas veces lo ha tenido a tiro el rival
	inc a			;7ed2   ; cuantas veces lo ha tenido a tiro el rival + 1
	ld (061f6h),a		;7ed3   ; guarda cuantas veces lo ha tenido a tiro el rival
	cp 001h		;7ed6   ; cuantas veces lo ha tenido a tiro el rival: 1?
	ret nz			;7ed8   ; sale de cerebro_de_lorenzi si no es igual
	xor a			;7ed9   ; A a cero, para cuantas veces lo ha tenido a tiro el rival
	ld (061f6h),a		;7eda   ; guarda cuantas veces lo ha tenido a tiro el rival
	ld a,003h		;7edd   ; 3, para cuanto le queda de apartarse al rival
	ld (061f7h),a		;7edf   ; guarda cuanto le queda de apartarse al rival
	ld a,r		;7ee2
	and 00fh		;7ee4   ; 3, para cuanto le queda de apartarse al rival: solo los bits de 0x0F
	jr nz,cerebro_de_lorenzi_3		;7ee6   ; no: adelante, a 0x7EE9: marcas del segundo
	inc a			;7ee8   ; 3, para cuanto le queda de apartarse al rival + 1
cerebro_de_lorenzi_3:
	set 4,a		;7ee9   ; pone el bit 4 de 3, para cuanto le queda de apartarse al rival
	ld e,a			;7eeb   ; 3, para cuanto le queda de apartarse al rival, a E
	ld hl,061d8h		;7eec   ; marcas del segundo
	res 4,(hl)		;7eef   ; quita el bit 4 de marcas del segundo
	ret			;7ef1   ; fin de cerebro_de_lorenzi
cerebro_jacobsen:		; El mismo que el de De Lorenzi
	ld e,000h		;7ef2
	ld a,(iy+002h)		;7ef4   ; marcas
	and 0e0h		;7ef7   ; marcas: solo los bits de 0xE0
	jp nz,se_aparta		;7ef9   ; no: lo contrario
	ld a,(061f7h)		;7efc   ; cuanto le queda de apartarse al rival
	and a			;7eff   ; es cero? (cuanto le queda de apartarse al rival)
	jr z,cerebro_jacobsen_1		;7f00   ; si: adelante, a 0x7F09: A, de 0 a 3
	dec a			;7f02
	ld (061f7h),a		;7f03   ; guarda cuanto le queda de apartarse al rival
	jp se_aparta		;7f06   ; lo contrario
cerebro_jacobsen_1:
	call a_que_distancia		;7f09   ; A, de 0 a 3
	cp 003h		;7f0c   ; la distancia, de 0 a 3: 3?
	jr nz,cerebro_jacobsen_2		;7f0e   ; no: adelante, a 0x7F18: cuantas veces lo ha tenido a tiro el rival
	call va_hacia_el_otro		;7f10   ; primero, el eje en que mas le falta
	xor a			;7f13   ; A a cero, para cuantas veces lo ha tenido a tiro el rival
	ld (061f6h),a		;7f14   ; guarda cuantas veces lo ha tenido a tiro el rival
	ret			;7f17   ; fin de cerebro_jacobsen
cerebro_jacobsen_2:
	ld a,(061f6h)		;7f18   ; cuantas veces lo ha tenido a tiro el rival
	inc a			;7f1b   ; cuantas veces lo ha tenido a tiro el rival + 1
	ld (061f6h),a		;7f1c   ; guarda cuantas veces lo ha tenido a tiro el rival
	cp 001h		;7f1f   ; cuantas veces lo ha tenido a tiro el rival: 1?
	ret nz			;7f21   ; sale de cerebro_jacobsen si no es igual
	xor a			;7f22   ; A a cero, para cuantas veces lo ha tenido a tiro el rival
	ld (061f6h),a		;7f23   ; guarda cuantas veces lo ha tenido a tiro el rival
	ld a,003h		;7f26   ; 3, para cuanto le queda de apartarse al rival
	ld (061f7h),a		;7f28   ; guarda cuanto le queda de apartarse al rival
	ld a,r		;7f2b
	and 00fh		;7f2d   ; 3, para cuanto le queda de apartarse al rival: solo los bits de 0x0F
	jr nz,cerebro_jacobsen_3		;7f2f   ; no: adelante, a 0x7F32: marcas del segundo
	inc a			;7f31   ; 3, para cuanto le queda de apartarse al rival + 1
cerebro_jacobsen_3:
	set 4,a		;7f32   ; pone el bit 4 de 3, para cuanto le queda de apartarse al rival
	ld e,a			;7f34   ; 3, para cuanto le queda de apartarse al rival, a E
	ld hl,061d8h		;7f35   ; marcas del segundo
	res 4,(hl)		;7f38   ; quita el bit 4 de marcas del segundo
	ret			;7f3a   ; fin de cerebro_jacobsen
cerebro_whitaker:		; El mismo; su ventaja es otra
	ld e,000h		;7f3b
	ld a,(iy+002h)		;7f3d   ; marcas
	and 0e0h		;7f40   ; marcas: solo los bits de 0xE0
	jp nz,se_aparta		;7f42   ; no: lo contrario
	ld a,(061f7h)		;7f45   ; cuanto le queda de apartarse al rival
	and a			;7f48   ; es cero? (cuanto le queda de apartarse al rival)
	jr z,cerebro_whitaker_1		;7f49   ; si: adelante, a 0x7F52: A, de 0 a 3
	dec a			;7f4b
	ld (061f7h),a		;7f4c   ; guarda cuanto le queda de apartarse al rival
	jp se_aparta		;7f4f   ; lo contrario
cerebro_whitaker_1:
	call a_que_distancia		;7f52   ; A, de 0 a 3
	cp 003h		;7f55   ; la distancia, de 0 a 3: 3?
	jr nz,cerebro_whitaker_2		;7f57   ; no: adelante, a 0x7F61: cuantas veces lo ha tenido a tiro el rival
	call va_hacia_el_otro		;7f59   ; primero, el eje en que mas le falta
	xor a			;7f5c   ; A a cero, para cuantas veces lo ha tenido a tiro el rival
	ld (061f6h),a		;7f5d   ; guarda cuantas veces lo ha tenido a tiro el rival
	ret			;7f60   ; fin de cerebro_whitaker
cerebro_whitaker_2:
	ld a,(061f6h)		;7f61   ; cuantas veces lo ha tenido a tiro el rival
	inc a			;7f64   ; cuantas veces lo ha tenido a tiro el rival + 1
	ld (061f6h),a		;7f65   ; guarda cuantas veces lo ha tenido a tiro el rival
	cp 001h		;7f68   ; cuantas veces lo ha tenido a tiro el rival: 1?
	ret nz			;7f6a   ; sale de cerebro_whitaker si no es igual
	xor a			;7f6b   ; A a cero, para cuantas veces lo ha tenido a tiro el rival
	ld (061f6h),a		;7f6c   ; guarda cuantas veces lo ha tenido a tiro el rival
	ld a,003h		;7f6f   ; 3, para cuanto le queda de apartarse al rival
	ld (061f7h),a		;7f71   ; guarda cuanto le queda de apartarse al rival
	ld a,r		;7f74
	and 00fh		;7f76   ; 3, para cuanto le queda de apartarse al rival: solo los bits de 0x0F
	jr nz,cerebro_whitaker_3		;7f78   ; no: adelante, a 0x7F7B: marcas del segundo
	inc a			;7f7a   ; 3, para cuanto le queda de apartarse al rival + 1
cerebro_whitaker_3:
	set 4,a		;7f7b   ; pone el bit 4 de 3, para cuanto le queda de apartarse al rival
	ld e,a			;7f7d   ; 3, para cuanto le queda de apartarse al rival, a E
	ld hl,061d8h		;7f7e   ; marcas del segundo
	res 4,(hl)		;7f81   ; quita el bit 4 de marcas del segundo
	ret			;7f83   ; fin de cerebro_whitaker
cerebro_cassi:		; Mira tus mandos: si pulsas el disparo, se cubre
	ld e,000h		;7f84
	ld hl,061d8h		;7f86   ; marcas del segundo
	res 4,(hl)		;7f89   ; quita el bit 4 de marcas del segundo
	ld a,(ix+006h)		;7f8b   ; imagenes de golpe
	and a			;7f8e   ; es cero? (imagenes de golpe)
	jr nz,cerebro_cassi_1		;7f8f   ; no: adelante, a 0x7F95: marcas
	res 2,(ix+002h)		;7f91   ; quita la marca: en guardia
cerebro_cassi_1:
	ld a,(iy+002h)		;7f95   ; marcas
	and 0e0h		;7f98   ; marcas: solo los bits de 0xE0
	jp nz,se_aparta		;7f9a   ; no: lo contrario
	ld a,(061f7h)		;7f9d   ; cuanto le queda de apartarse al rival
	and a			;7fa0   ; es cero? (cuanto le queda de apartarse al rival)
	jr z,cerebro_cassi_2		;7fa1   ; si: adelante, a 0x7FAA: A, de 0 a 3
	dec a			;7fa3
	ld (061f7h),a		;7fa4   ; guarda cuanto le queda de apartarse al rival
	jp se_aparta		;7fa7   ; lo contrario
cerebro_cassi_2:
	call a_que_distancia		;7faa   ; A, de 0 a 3
	cp 003h		;7fad   ; la distancia, de 0 a 3: 3?
	jr nz,cerebro_cassi_3		;7faf   ; no: adelante, a 0x7FB9: en guardia
	call va_hacia_el_otro		;7fb1   ; primero, el eje en que mas le falta
	xor a			;7fb4   ; A a cero, para cuantas veces lo ha tenido a tiro el rival
	ld (061f6h),a		;7fb5   ; guarda cuantas veces lo ha tenido a tiro el rival
	ret			;7fb8   ; fin de cerebro_cassi
cerebro_cassi_3:
	ld a,r		;7fb9
	call espia_los_mandos		;7fbb   ; lee las teclas del jugador 1
	bit 2,(ix+002h)		;7fbe   ; en guardia?
	jr nz,cerebro_cassi_4		;7fc2   ; si: adelante, a 0x7FCE: cuantas veces lo ha tenido a tiro el rival
	ld a,(061f6h)		;7fc4   ; cuantas veces lo ha tenido a tiro el rival
	inc a			;7fc7   ; cuantas veces lo ha tenido a tiro el rival + 1
	ld (061f6h),a		;7fc8   ; guarda cuantas veces lo ha tenido a tiro el rival
	cp 001h		;7fcb   ; cuantas veces lo ha tenido a tiro el rival: 1?
	ret nz			;7fcd   ; sale de cerebro_cassi si no es igual
cerebro_cassi_4:
	xor a			;7fce   ; A a cero, para cuantas veces lo ha tenido a tiro el rival
	ld (061f6h),a		;7fcf   ; guarda cuantas veces lo ha tenido a tiro el rival
	ld a,003h		;7fd2   ; 3, para cuanto le queda de apartarse al rival
	ld (061f7h),a		;7fd4   ; guarda cuanto le queda de apartarse al rival
	ld a,r		;7fd7
	and 00fh		;7fd9   ; 3, para cuanto le queda de apartarse al rival: solo los bits de 0x0F
	jr nz,cerebro_cassi_5		;7fdb   ; no: adelante, a 0x7FDE
	inc a			;7fdd   ; 3, para cuanto le queda de apartarse al rival + 1
cerebro_cassi_5:
	set 4,a		;7fde   ; pone el bit 4 de 3, para cuanto le queda de apartarse al rival
	ld e,a			;7fe0   ; 3, para cuanto le queda de apartarse al rival, a E
	ret			;7fe1   ; fin de cerebro_cassi
espia_los_mandos:		; Lee las teclas del jugador 1
	ld hl,(09ce8h)		;7fe2   ; las teclas que se miran
	push hl			;7fe5   ; guarda HL mientras llama a lee_teclas
	ld hl,(07811h)		;7fe6
	ld (09ce8h),hl		;7fe9   ; guarda las teclas que se miran
	ld hl,(07817h)		;7fec
	ld (07ff3h),hl		;7fef   ; lo escribe dentro de la instruccion de 0x7FF2
	call lee_teclas		;7ff2   ; E
	pop hl			;7ff5   ; HL otra vez: las teclas que se miran
	ld (09ce8h),hl		;7ff6   ; guarda las teclas que se miran
	bit 4,e		;7ff9   ; bit 4 de las teclas?
	ret z			;7ffb   ; sale de espia_los_mandos si es cero: las teclas que se miran
	set 2,(ix+002h)		;7ffc   ; pone la marca: en guardia
	ret			;8000   ; fin de espia_los_mandos
va_hacia_el_otro:		; Primero, el eje en que mas le falta
	ld e,000h		;8001
	ld a,(iy+001h)		;8003   ; Y
	sub (ix+001h)		;8006   ; Y
	ld d,a			;8009   ; Y, a D
	jr z,en_el_otro_eje		;800a   ; si: compara el otro eje
	jr nc,va_hacia_el_otro_1		;800c   ; no: adelante, a 0x8012: X
	ld e,001h		;800e
	jr en_el_otro_eje		;8010   ; compara el otro eje
va_hacia_el_otro_1:
	ld e,002h		;8012
en_el_otro_eje:		; Compara el otro eje
	ld a,(iy+000h)		;8014   ; X
	sub (ix+000h)		;8017   ; X
	ret z			;801a   ; sale de en_el_otro_eje si es cero: X
	jr c,en_el_otro_eje_1		;801b   ; si: adelante, a 0x8021
	set 2,e		;801d   ; pone el bit 2 de E
	jr en_el_otro_eje_2		;801f   ; adelante, a 0x8023
en_el_otro_eje_1:
	set 3,e		;8021   ; pone el bit 3 de E
en_el_otro_eje_2:
	cp d			;8023   ; X, contra Y
	ret nz			;8024   ; sale de en_el_otro_eje si no es igual
	ld a,e			;8025
	and 003h		;8026   ; A: solo los bits de 3
	ld e,a			;8028
	ret			;8029   ; fin de en_el_otro_eje
se_aparta:		; Lo contrario: se aleja
	ld e,000h		;802a
	ld a,(iy+001h)		;802c   ; Y
	sub (ix+001h)		;802f   ; Y
	jr z,se_aparta_en_x		;8032   ; si: en el otro eje
	jr c,se_aparta_1		;8034   ; si: adelante, a 0x803A: X
	ld e,001h		;8036
	jr se_aparta_en_x		;8038   ; en el otro eje
se_aparta_1:
	ld e,002h		;803a
se_aparta_en_x:		; En el otro eje
	ld a,(iy+000h)		;803c   ; X
	sub (ix+000h)		;803f   ; X
	ret z			;8042   ; sale de se_aparta_en_x si es cero: X
	jr nc,se_aparta_en_x_1		;8043   ; no: adelante, a 0x8048
	set 2,e		;8045   ; pone el bit 2 de E
	ret			;8047   ; fin de se_aparta_en_x
se_aparta_en_x_1:
	set 3,e		;8048   ; pone el bit 3 de E
	ret			;804a   ; fin de se_aparta_en_x

; ----------------------------------------------------------------------
; DATOS musica_1: La primera voz
;   0x804b..0x80f4  (169 bytes)
DATA_musica_1:
	defb 062h,008h,067h,002h,0f0h,081h,03ch,010h,06bh,002h,03ch,010h,034h,008h,037h,008h	; 804b  b.g...<.k.<.4.7.
	defb 06ch,040h,010h,03ch,008h,03ch,008h,03ch,010h,040h,010h,06bh,002h,040h,010h,037h	; 805b  l@.<.<.<.@.k.@.7
	defb 008h,03ch,008h,06ch,043h,010h,040h,008h,040h,008h,040h,020h,03eh,010h,035h,008h	; 806b  .<.lC.@.@.@ >.5.
	defb 039h,008h,06bh,002h,03eh,010h,03eh,008h,06ch,03eh,030h,066h,010h,06bh,003h,03eh	; 807b  9.k.>.>.l>0f.k.>
	defb 008h,06ch,03eh,010h,03eh,028h,040h,008h,043h,018h,06bh,002h,06bh,002h,045h,028h	; 808b  .l>.>(@.C.k.k.E(
	defb 040h,008h,043h,008h,045h,028h,045h,008h,047h,018h,06dh,0b5h,080h,040h,028h,045h	; 809b  @.C.E(E.G.m..@(E
	defb 008h,047h,008h,040h,028h,040h,008h,043h,018h,06ch,040h,080h,066h,010h,03eh,008h	; 80ab  .G.@(@.C.l@.f.>.
	defb 03ch,008h,03eh,018h,03ch,008h,03eh,008h,040h,048h,06dh,0dfh,080h,03ch,008h,03ch	; 80bb  <.>.<.>.@Hm..<.<
	defb 008h,03ch,010h,03ch,008h,039h,010h,039h,008h,037h,020h,035h,010h,034h,0e0h,040h	; 80cb  .<.<.9.9.7 5.4.@
	defb 008h,043h,018h,06ch,048h,008h,048h,008h,048h,010h,048h,008h,045h,010h,045h,008h	; 80db  .C.lH.H.H.H.E.E.
	defb 043h,020h,041h,010h,040h,0e0h,069h,091h,080h	; 80eb  C A.@.i..

; ----------------------------------------------------------------------
; DATOS musica_2: La segunda
;   0x80f4..0x817f  (139 bytes)
DATA_musica_2:
	defb 062h,006h,066h,010h,066h,080h,066h,080h,066h,060h,01dh,020h,01ch,03ch,066h,004h	; 80f4  b.f.f.f.f`. .<f.
	defb 01ch,020h,066h,020h,062h,009h,06bh,002h,067h,004h,00ah,082h,01ah,038h,067h,002h	; 8104  . f b.k.g....8g.
	defb 00ah,082h,023h,008h,024h,008h,025h,008h,026h,018h,01ah,018h,01ch,010h,01ah,010h	; 8114  ..#.$.%.&.......
	defb 01ch,018h,024h,008h,026h,008h,027h,008h,028h,018h,01ch,018h,06ch,01ah,010h,026h	; 8124  ..$.&.'.(...l..&
	defb 018h,01ah,010h,01bh,008h,01ch,010h,028h,018h,01ch,010h,01ch,008h,067h,004h,00ah	; 8134  .......(.....g..
	defb 082h,01dh,028h,021h,008h,024h,010h,029h,028h,024h,008h,029h,010h,01ch,038h,023h	; 8144  ..(!.$.)($.)..8#
	defb 008h,028h,038h,023h,008h,067h,002h,00ah,082h,02bh,008h,029h,008h,06bh,002h,028h	; 8154  .(8#.g...+.).k.(
	defb 008h,026h,008h,06ch,024h,008h,023h,008h,024h,008h,023h,008h,021h,008h,01fh,008h	; 8164  .&.l$.#.$.#.!...
	defb 021h,008h,01fh,008h,01dh,008h,01ch,008h,069h,008h,081h	; 8174  !.......i..

; ----------------------------------------------------------------------
; DATOS musica_3: La tercera
;   0x817f..0x820c  (141 bytes)
DATA_musica_3:
	defb 062h,008h,067h,002h,0f0h,081h,037h,010h,06bh,002h,037h,010h,037h,008h,037h,008h	; 817f  b.g...7.k.7.7.7.
	defb 06ch,037h,010h,037h,008h,037h,008h,037h,010h,03ch,010h,06bh,002h,03ch,010h,03ch	; 818f  l7.7.7.7.<.k.<.<
	defb 008h,03ch,008h,06ch,03ch,010h,03ch,008h,03ch,008h,03ch,020h,039h,010h,039h,008h	; 819f  .<.l<.<.<.< 9.9.
	defb 06bh,002h,039h,008h,039h,010h,06ch,039h,008h,039h,030h,066h,010h,06bh,003h,039h	; 81af  k.9.9.l9.90f.k.9
	defb 008h,06ch,039h,010h,039h,028h,067h,001h,008h,082h,065h,01fh,063h,066h,008h,064h	; 81bf  .l9.9(g...e.cf.d
	defb 067h,001h,00ah,082h,065h,000h,063h,066h,018h,064h,067h,001h,008h,082h,065h,01fh	; 81cf  g...e.cf.dg...e.
	defb 063h,066h,010h,064h,067h,001h,00ah,082h,065h,000h,063h,066h,010h,064h,069h,0d9h	; 81df  cf.dg...e.cf.di.
	defb 081h,0feh,0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 81ef  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,081h,0fdh,080h,0ffh,080h	; 81ff  .............

; ----------------------------------------------------------------------
; DATOS sonido_campana: La campana
;   0x820c..0x8216  (10 bytes)
DATA_sonido_campana:
	defb 064h,062h,00bh,067h,001h,00ah,082h,051h,00ah,060h	; 820c  db.g...Q.`

; ----------------------------------------------------------------------
; DATOS sonido_golpe: El golpe que llega, y el tablero
;   0x8216..0x8227  (17 bytes)
DATA_sonido_golpe:
	defb 064h,065h,01fh,062h,00bh,067h,001h,028h,082h,068h,001h,02ah,082h,063h,018h,00ah	; 8216  de.b.g.(.h.*.c..
	defb 064h	; 8226

; ----------------------------------------------------------------------
; DATOS sonido_nada: Un final
;   0x8227..0x822c  (5 bytes)
DATA_sonido_nada:
	defb 060h,0fch,080h,004h,080h	; 8227

; ----------------------------------------------------------------------
; DATOS sonido_al_aire: El golpe que no llega
;   0x822c..0x8236  (10 bytes)
DATA_sonido_al_aire:
	defb 064h,062h,00bh,065h,000h,063h,066h,001h,064h,060h	; 822c  db.e.cf.d`

; ----------------------------------------------------------------------
; DATOS ordenes: Las catorce de la partitura
;   0x8236..0x8252  (28 bytes)
DATA_ordenes:
	defb 0fdh,085h,061h,085h,0d9h,085h,0bfh,085h,0e2h,085h,009h,085h,097h,084h,014h,085h	; 8236  ..a.............
	defb 026h,085h,038h,085h,061h,085h,084h,085h,091h,085h,044h,085h	; 8246  &.8.a.....D.

; ======================================================================
; CODIGO 0x8252..0x8607  (949 bytes)
; ======================================================================


musica_del_menu:		; Las tres voces de la musica
	ld hl,0804bh		;8252   ; la primera voz
	ld de,080f4h		;8255   ; la segunda
	ld bc,0817fh		;8258
musica_en:		; Las tres voces, en HL, DE y BC
	di			;825b   ; sin interrupciones mientras: el primer canal
	push hl			;825c   ; guarda HL: el bucle lo gasta
	push de			;825d   ; guarda DE: el bucle lo gasta
	push bc			;825e   ; guarda BC: el bucle lo gasta
	ld hl,0a43dh		;825f   ; el primer canal
	ld (hl),000h		;8262   ; 0, en el primer canal
	ld de,0a43eh		;8264
	ld bc,00047h		;8267   ; 71 bytes
	ldir		;826a   ; copia el primer canal
	ld a,038h		;826c   ; en que canal: 0x38
	ld (0a486h),a		;826e   ; guarda el mezclador del chip
	pop bc			;8271   ; BC otra vez: la partitura HL, en el canal A
	pop de			;8272   ; DE otra vez: la partitura HL, en el canal A
	pop hl			;8273   ; HL otra vez: la partitura HL, en el canal A
	xor a			;8274   ; A a cero, para la partitura HL, en el canal A
	call pon_la_voz		;8275   ; la partitura HL, en el canal A
	push de			;8278   ; DE pasa a HL
	pop hl			;8279   ; y ya esta en HL
	ld a,001h		;827a   ; en que canal: 1
	call pon_la_voz		;827c   ; la partitura HL, en el canal A
	push bc			;827f   ; BC pasa a HL
	pop hl			;8280   ; y ya esta en HL
	ld a,002h		;8281   ; en que canal: 2
	call pon_la_voz		;8283   ; la partitura HL, en el canal A
	ret			;8286   ; fin de musica_en
efecto_libre:		; En el primer canal callado
	xor a			;8287   ; A a cero, para Z si el canal A esta libre
	call canal_callado		;8288   ; Z si el canal A esta libre
	jr z,pon_la_voz		;828b   ; si: la partitura HL, en el canal A
	inc a			;828d
	call canal_callado		;828e   ; Z si el canal A esta libre
	jr z,pon_la_voz		;8291   ; si: la partitura HL, en el canal A
	inc a			;8293
	call canal_callado		;8294   ; Z si el canal A esta libre
	ret nz			;8297   ; sale de efecto_libre si canal_callado vuelve con NZ
pon_la_voz:		; La partitura HL, en el canal A
	push af			;8298   ; guarda A y banderas: hace falta para otra cosa (el primer canal)
prepara_canal:		; Pone el guion HL en el canal A: envolventes vacias, pila, en marcha
	push ix		;8299   ; guarda IX: hace falta para otra cosa (el primer canal)
	push de			;829b   ; guarda DE: hace falta para otra cosa (el primer canal)
	or a			;829c   ; en que canal: es cero?
	jr nz,prepara_canal_1		;829d   ; no: adelante, a 0x82A8: el segundo canal
	ld ix,0a43dh		;829f   ; el primer canal
	ld de,0a488h		;82a3   ; la pila del primer canal
	jr prepara_el_canal		;82a6   ; sin envolventes y con su pila vacia
prepara_canal_1:
	dec a			;82a8   ; en que canal - 1
	jr nz,prepara_canal_2		;82a9   ; no: adelante, a 0x82B4: el tercer canal
	ld ix,0a455h		;82ab   ; el segundo canal
	ld de,0a48eh		;82af   ; la pila del segundo canal
	jr prepara_el_canal		;82b2   ; sin envolventes y con su pila vacia
prepara_canal_2:
	ld ix,0a46dh		;82b4   ; el tercer canal
	ld de,0a494h		;82b8   ; la pila del tercer canal
prepara_el_canal:		; Sin envolventes y con su pila vacia
	ld (ix+010h),l		;82bb   ; guarda la partitura
	ld (ix+011h),h		;82be   ; guarda la partitura, byte alto
	ld hl,08229h		;82c1
	ld (ix+004h),l		;82c4   ; guarda envolvente de volumen
	ld (ix+005h),h		;82c7   ; guarda envolvente de volumen, byte alto
	ld (ix+00ah),l		;82ca   ; guarda envolvente de tono
	ld (ix+00bh),h		;82cd   ; guarda envolvente de tono, byte alto
	ld (ix+012h),e		;82d0   ; guarda su pila
	ld (ix+016h),e		;82d3   ; guarda fondo de su pila
	ld (ix+013h),d		;82d6   ; guarda su pila, byte alto
	ld (ix+017h),d		;82d9   ; guarda fondo de su pila, byte alto
	xor a			;82dc   ; A a cero, para lo que queda de la nota
	ld (ix+003h),a		;82dd   ; guarda lo que queda de la nota
	set 7,a		;82e0   ; pone el bit 7 de A
	ld (ix+000h),a		;82e2   ; guarda marcas del canal
	pop de			;82e5   ; DE otra vez, como en 0x829B
	pop ix		;82e6   ; IX otra vez, como en 0x8299
	pop af			;82e8   ; A y banderas otra vez, como en 0x8298
	ret			;82e9   ; fin de prepara_el_canal
canal_callado:		; Z si el canal A esta libre
	ld c,a			;82ea
	or a			;82eb   ; A es cero?
	jr z,mira_canal_a		;82ec   ; si: el canal A
	dec a			;82ee
	jr z,mira_canal_b		;82ef   ; si: el canal B
	ld a,(0a46dh)		;82f1   ; el tercer canal
	bit 7,a		;82f4   ; bit 7 del tercer canal?
	ld a,c			;82f6
	ret			;82f7   ; fin de canal_callado
mira_canal_b:		; El canal B
	ld a,(0a455h)		;82f8   ; el segundo canal
	bit 7,a		;82fb   ; bit 7 del segundo canal?
	ld a,c			;82fd
	ret			;82fe   ; fin de mira_canal_b
mira_canal_a:		; El canal A
	ld a,(0a43dh)		;82ff   ; el primer canal
	bit 7,a		;8302   ; bit 7 del primer canal?
	ld a,c			;8304
	ret			;8305   ; fin de mira_canal_a
suelto_nop:		; Un hueco
	nop			;8306
silencio:		; Las tres voces, a nada
	ld hl,08227h		;8307   ; un final
	ld e,l			;830a   ; un final, byte bajo, a E
	ld d,h			;830b   ; un final, byte alto, a D
	ld c,l			;830c   ; un final, byte bajo, a C
	ld b,h			;830d   ; un final, byte alto, a B
	call musica_en		;830e   ; las tres voces, en HL, DE y BC
	jr toca		;8311   ; un paso de los tres canales
si_hay_musica:		; NOP o RET: quien lo cambia calla la musica
	nop			;8313
toca:		; Un paso de los tres canales
	push ix		;8314   ; guarda IX mientras llama a toca_un_canal y manda_al_chip
	ld ix,0a43dh		;8316   ; el primer canal
	ld a,001h		;831a
	call toca_un_canal		;831c   ; la nota, la envolvente y el tono
	ld ix,0a455h		;831f   ; el segundo canal
	ld a,002h		;8323
	call toca_un_canal		;8325   ; la nota, la envolvente y el tono
	ld ix,0a46dh		;8328   ; el tercer canal
	ld a,003h		;832c
	call toca_un_canal		;832e   ; la nota, la envolvente y el tono
	call manda_al_chip		;8331   ; volumen y tono de los que suenan
	pop ix		;8334   ; IX otra vez, como en 0x8314
	ret			;8336   ; fin de toca
manda_al_chip:		; Volumen y tono de los que suenan
	ld ix,0a43dh		;8337   ; el primer canal
	bit 6,(ix+000h)		;833b   ; callado?
	jr nz,manda_al_chip_1		;833f   ; si: adelante, a 0x8359: el segundo canal
	ld a,00ah		;8341   ; registro del PSG: 0x0A
	ld c,(ix+014h)		;8343   ; volumen
	call escribe_psg		;8346   ; A, el registro
	ld a,004h		;8349   ; registro del PSG: 4
	ld c,(ix+001h)		;834b   ; periodo
	call escribe_psg		;834e   ; A, el registro
	ld a,005h		;8351   ; registro del PSG: 5
	ld c,(ix+002h)		;8353   ; periodo, byte alto
	call escribe_psg		;8356   ; A, el registro
manda_al_chip_1:
	ld ix,0a455h		;8359   ; el segundo canal
	bit 6,(ix+000h)		;835d   ; callado?
	jr nz,manda_al_chip_2		;8361   ; si: adelante, a 0x837B: el tercer canal
	ld a,009h		;8363   ; registro del PSG: 9
	ld c,(ix+014h)		;8365   ; volumen
	call escribe_psg		;8368   ; A, el registro
	ld a,002h		;836b   ; registro del PSG: 2
	ld c,(ix+001h)		;836d   ; periodo
	call escribe_psg		;8370   ; A, el registro
	ld a,003h		;8373   ; registro del PSG: 3
	ld c,(ix+002h)		;8375   ; periodo, byte alto
	call escribe_psg		;8378   ; A, el registro
manda_al_chip_2:
	ld ix,0a46dh		;837b   ; el tercer canal
	bit 6,(ix+000h)		;837f   ; callado?
	jr nz,manda_el_mezclador		;8383   ; si: Y el ruido, si ha cambiado
	ld a,008h		;8385   ; registro del PSG: 8
	ld c,(ix+014h)		;8387   ; volumen
	call escribe_psg		;838a   ; A, el registro
	ld a,000h		;838d   ; registro del PSG: 0
	ld c,(ix+001h)		;838f   ; periodo
	call escribe_psg		;8392   ; A, el registro
	ld a,001h		;8395   ; registro del PSG: 1
	ld c,(ix+002h)		;8397   ; periodo, byte alto
	call escribe_psg		;839a   ; A, el registro
manda_el_mezclador:		; Y el ruido, si ha cambiado
	ld a,(0a486h)		;839d   ; el mezclador del chip
	ld c,a			;83a0   ; el mezclador del chip, a C
	ld a,007h		;83a1   ; registro del PSG: 7
	call escribe_psg		;83a3   ; A, el registro
	ld a,(0a485h)		;83a6   ; el periodo del ruido, y si ha cambiado
	bit 7,a		;83a9   ; bit 7 del periodo del ruido, y si ha cambiado?
	ret z			;83ab   ; sale de manda_el_mezclador si es cero: el periodo del ruido, y si ha cambiado
	res 7,a		;83ac   ; quita el bit 7 del periodo del ruido, y si ha cambiado
	ld (0a485h),a		;83ae   ; guarda el periodo del ruido, y si ha cambiado
	ld c,a			;83b1   ; el periodo del ruido, y si ha cambiado, a C
	ld a,006h		;83b2   ; registro del PSG: 6
	jp escribe_psg		;83b4   ; A, el registro
toca_un_canal:		; La nota, la envolvente y el tono
	bit 7,(ix+000h)		;83b7   ; sonando?
	jr nz,toca_un_canal_1		;83bb   ; si: adelante, a 0x83C2: que canal se toca
	set 6,(ix+000h)		;83bd   ; pone la marca: callado
	ret			;83c1   ; fin de toca_un_canal
toca_un_canal_1:
	ld (0a487h),a		;83c2   ; guarda que canal se toca
	ld a,(ix+003h)		;83c5   ; lo que queda de la nota
	or a			;83c8   ; lo que queda de la nota: es cero?
	jr z,nota_siguiente		;83c9   ; si: ordenes hasta la proxima nota
	dec (ix+003h)		;83cb   ; lo que queda de la nota, uno menos
	call envolvente_del_volumen		;83ce   ; segun su lista
	bit 2,(ix+000h)		;83d1   ; envolvente de tono acabada?
	ret nz			;83d5   ; si: sale de toca_un_canal
	ld a,(ix+00eh)		;83d6   ; pasos hasta el tono siguiente
	or a			;83d9   ; pasos hasta el tono siguiente: es cero?
	jr z,envolvente_del_tono		;83da   ; si: vibrato, segun su lista
	dec (ix+00eh)		;83dc   ; pasos hasta el tono siguiente, uno menos
	ret			;83df   ; fin de toca_un_canal
envolvente_del_tono:		; Vibrato, segun su lista
	ld a,(ix+00fh)		;83e0   ; cada cuantos pasos, el tono
	ld (ix+00eh),a		;83e3   ; guarda pasos hasta el tono siguiente
	ld l,(ix+00ch)		;83e6   ; por donde va la de tono
	ld h,(ix+00dh)		;83e9   ; por donde va, byte alto
	ld a,080h		;83ec
	cp (hl)			;83ee
	jr nz,envolvente_del_tono_1		;83ef   ; no: adelante, a 0x83FB: pone la marca: envolvente de tono acabada
	ld l,(ix+00ah)		;83f1   ; envolvente de tono
	ld h,(ix+00bh)		;83f4   ; envolvente de tono, byte alto
	cp (hl)			;83f7
	ret z			;83f8   ; sale de envolvente_del_tono si es igual
	jr envolvente_del_tono_2		;83f9   ; adelante, a 0x8405: por donde va la de tono
envolvente_del_tono_1:
	ld a,081h		;83fb
	cp (hl)			;83fd
	jr nz,envolvente_del_tono_2		;83fe   ; no: adelante, a 0x8405: por donde va la de tono
	set 2,(ix+000h)		;8400   ; pone la marca: envolvente de tono acabada
	ret			;8404   ; fin de envolvente_del_tono
envolvente_del_tono_2:
	ld c,(hl)			;8405
	inc hl			;8406   ; HL al byte siguiente, para la proxima
	ld (ix+00ch),l		;8407   ; guarda por donde va la de tono
	ld (ix+00dh),h		;840a   ; guarda por donde va, byte alto
	ld l,(ix+001h)		;840d   ; periodo
	ld h,(ix+002h)		;8410   ; periodo, byte alto
	ld b,000h		;8413   ; B a cero: solo cuenta C
	bit 7,c		;8415   ; bit 7 de C?
	jr z,envolvente_del_tono_3		;8417   ; no: adelante, a 0x841A: periodo
	dec b			;8419   ; B a cero: solo cuenta C - 1
envolvente_del_tono_3:
	add hl,bc			;841a   ; HL + BC
	ld (ix+001h),l		;841b   ; guarda periodo
	ld (ix+002h),h		;841e   ; guarda periodo, byte alto
	ret			;8421   ; fin de envolvente_del_tono
nota_siguiente:		; Ordenes hasta la proxima nota
	bit 0,(ix+000h)		;8422   ; nota nueva?
	jr nz,nota_siguiente_1		;8426   ; si: adelante, a 0x842D: quita la marca: nota nueva
	call lee_una_orden		;8428   ; nota si es menor que 0x60
	jr nota_siguiente		;842b   ; ordenes hasta la proxima nota
nota_siguiente_1:
	res 0,(ix+000h)		;842d   ; quita la marca: nota nueva
	ret			;8431   ; fin de nota_siguiente
envolvente_del_volumen:		; Segun su lista
	bit 1,(ix+000h)		;8432   ; envolvente de volumen acabada?
	ret nz			;8436   ; si: sale de envolvente_del_volumen
	ld a,(ix+008h)		;8437   ; pasos hasta el volumen siguiente
	or a			;843a   ; pasos hasta el volumen siguiente: es cero?
	jr z,envolvente_del_volumen_1		;843b   ; si: adelante, a 0x8441: cada cuantos pasos, el volumen
	dec (ix+008h)		;843d   ; pasos hasta el volumen siguiente, uno menos
	ret			;8440   ; fin de envolvente_del_volumen
envolvente_del_volumen_1:
	ld a,(ix+009h)		;8441   ; cada cuantos pasos, el volumen
	ld (ix+008h),a		;8444   ; guarda pasos hasta el volumen siguiente
	ld l,(ix+006h)		;8447   ; por donde va la de volumen
	ld h,(ix+007h)		;844a   ; por donde va, byte alto
	ld a,080h		;844d
	cp (hl)			;844f
	jr nz,envolvente_del_volumen_2		;8450   ; no: adelante, a 0x845C: pone la marca: envolvente de volumen acabada
	ld l,(ix+004h)		;8452   ; envolvente de volumen
	ld h,(ix+005h)		;8455   ; envolvente de volumen, byte alto
	cp (hl)			;8458
	ret z			;8459   ; sale de envolvente_del_volumen si es igual
	jr envolvente_del_volumen_3		;845a   ; adelante, a 0x8466: por donde va la de volumen
envolvente_del_volumen_2:
	ld a,081h		;845c
	cp (hl)			;845e
	jr nz,envolvente_del_volumen_3		;845f   ; no: adelante, a 0x8466: por donde va la de volumen
	set 1,(ix+000h)		;8461   ; pone la marca: envolvente de volumen acabada
	ret			;8465   ; fin de envolvente_del_volumen
envolvente_del_volumen_3:
	ld c,(hl)			;8466
	inc hl			;8467   ; HL al byte siguiente, para la proxima
	ld (ix+006h),l		;8468   ; guarda por donde va la de volumen
	ld (ix+007h),h		;846b   ; guarda por donde va, byte alto
	ld a,(ix+014h)		;846e   ; volumen
	add a,c			;8471   ; volumen + C
	ld c,a			;8472
	bit 7,a		;8473   ; bit 7 de A?
	jr z,envolvente_del_volumen_4		;8475   ; no: adelante, a 0x8478: volumen
	xor a			;8477   ; A a cero, para volumen
envolvente_del_volumen_4:
	ld (ix+014h),a		;8478   ; guarda volumen
	ret			;847b   ; fin de envolvente_del_volumen
lee_una_orden:		; Nota si es menor que 0x60; si no, a su rutina
	ld l,(ix+010h)		;847c   ; la partitura
	ld h,(ix+011h)		;847f   ; la partitura, byte alto
	ld a,(hl)			;8482   ; lee el byte que toca
	cp 060h		;8483   ; 0x60?
	jr c,una_nota		;8485   ; si: su duracion y su frecuencia
	sub 060h		;8487   ; A - 0x60
	add a,a			;8489   ; la orden, por 2: una palabra
	push hl			;848a   ; guarda HL: hace falta para otra cosa (las catorce de la partitura)
	ld e,a			;848b
	ld d,000h		;848c   ; D a cero: solo cuenta E
	ld hl,08236h		;848e   ; las catorce de la partitura
	add hl,de			;8491   ; las catorce de la partitura + DE
	ld e,(hl)			;8492   ; E, byte bajo de las catorce de la partitura
	inc hl			;8493   ; HL al byte siguiente de las catorce de la partitura
	ld d,(hl)			;8494   ; D, byte alto de las catorce de la partitura
	ex de,hl			;8495   ; HL pasa a DE: las catorce de la partitura
	jp (hl)			;8496   ; salta a donde diga HL
orden_silencio:		; Calla lo que diga
	pop hl			;8497   ; HL otra vez: lo que queda de la nota
	inc hl			;8498   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;8499
	dec c			;849a
	ld (ix+003h),c		;849b   ; guarda lo que queda de la nota
	ld de,00000h		;849e
	push hl			;84a1   ; guarda HL: se saca mas adelante, en otra parte
	jr empieza_la_nota		;84a2   ; las envolventes, desde el principio
una_nota:		; Su duracion y su frecuencia
	inc hl			;84a4   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;84a5
	dec c			;84a6
	ld (ix+003h),c		;84a7   ; guarda lo que queda de la nota
	push hl			;84aa   ; guarda HL: se saca mas adelante, en otra parte
	ld hl,08607h		;84ab   ; en que nota empieza cada una
	ld b,0ffh		;84ae   ; 255 vueltas
una_nota_1:
	cp (hl)			;84b0   ; A, contra en que nota empieza cada una
	jr c,una_nota_2		;84b1   ; si: adelante, a 0x84B7
	inc b			;84b3   ; 255 vueltas + 1
	inc hl			;84b4   ; HL al byte siguiente de en que nota empieza cada
	jr una_nota_1		;84b5   ; atras, a 0x84B0
una_nota_2:
	dec hl			;84b7   ; HL, al byte de antes de en que nota empieza cada una
	sub (hl)			;84b8   ; A - en que nota empieza cada una
	ld l,a			;84b9
	ld h,000h		;84ba   ; H a cero, para multiplicar solo L
	add hl,hl			;84bc   ; HL x 2, y ya esta
	ld de,08610h		;84bd   ; los periodos de una octava
	add hl,de			;84c0   ; HL + los periodos de una octava
	ld e,(hl)			;84c1   ; E, byte bajo de la direccion leida
	inc hl			;84c2   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;84c3   ; D, byte alto de la direccion leida
	inc b			;84c4   ; 255 vueltas + 1
	jr una_nota_4		;84c5   ; adelante, a 0x84CB: marcas del canal:
una_nota_3:
	srl d		;84c7   ; D: entre 2
	rr e		;84c9   ; E: a la derecha, con el acarreo
una_nota_4:
	djnz una_nota_3		;84cb   ; repite desde 0x84C7, B vueltas: marcas del canal:
empieza_la_nota:		; Las envolventes, desde el principio
	ld (ix+000h),081h		;84cd   ; marcas del canal: 0x81
	ld (ix+001h),e		;84d1   ; guarda periodo
	ld (ix+002h),d		;84d4   ; guarda periodo, byte alto
	ld a,(ix+015h)		;84d7   ; volumen de salida
	bit 7,a		;84da   ; bit 7 de volumen de salida?
	jr z,empieza_la_nota_1		;84dc   ; no: adelante, a 0x84DF: volumen
	xor a			;84de   ; A a cero, para volumen
empieza_la_nota_1:
	ld (ix+014h),a		;84df   ; guarda volumen
	ld e,(ix+004h)		;84e2   ; envolvente de volumen
	ld d,(ix+005h)		;84e5   ; envolvente de volumen, byte alto
	ld (ix+006h),e		;84e8   ; guarda por donde va la de volumen
	ld (ix+007h),d		;84eb   ; guarda por donde va, byte alto
	ld a,(ix+009h)		;84ee   ; cada cuantos pasos, el volumen
	ld (ix+008h),a		;84f1   ; guarda pasos hasta el volumen siguiente
	ld e,(ix+00ah)		;84f4   ; envolvente de tono
	ld d,(ix+00bh)		;84f7   ; envolvente de tono, byte alto
	ld (ix+00ch),e		;84fa   ; guarda por donde va la de tono
	ld (ix+00dh),d		;84fd   ; guarda por donde va, byte alto
	ld a,(ix+00fh)		;8500   ; cada cuantos pasos, el tono
	ld (ix+00eh),a		;8503   ; guarda pasos hasta el tono siguiente
	jp sigue_leyendo		;8506   ; un byte mas alla
orden_ruido:		; El periodo del ruido
	pop hl			;8509   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;850a   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;850b   ; lee el byte que toca
	or 080h		;850c   ; A, con los bits de 0x80 puestos
	ld (0a485h),a		;850e   ; guarda el periodo del ruido, y si ha cambiado
sigue_1:		; A la orden siguiente
	jp guarda_la_partitura		;8511   ; por donde iba
orden_envolvente:		; El volumen: cada cuanto y su lista
	pop hl			;8514   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;8515   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8516   ; lee el byte que toca: cada cuantos pasos, el volumen
	ld (ix+009h),a		;8517   ; guarda cada cuantos pasos, el volumen
	inc hl			;851a   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;851b   ; E, byte bajo: envolvente de volumen
	inc hl			;851c   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;851d   ; D, byte alto: envolvente de volumen
	ld (ix+004h),e		;851e   ; guarda envolvente de volumen
	ld (ix+005h),d		;8521   ; guarda envolvente de volumen, byte alto
	jr sigue_1		;8524   ; A la orden siguiente
orden_vibrato:		; El tono: cada cuanto y su lista
	pop hl			;8526   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;8527   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8528   ; lee el byte que toca: cada cuantos pasos, el tono
	ld (ix+00fh),a		;8529   ; guarda cada cuantos pasos, el tono
	inc hl			;852c   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;852d   ; E, byte bajo: envolvente de tono
	inc hl			;852e   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;852f   ; D, byte alto: envolvente de tono
	ld (ix+00ah),e		;8530   ; guarda envolvente de tono
	ld (ix+00bh),d		;8533   ; guarda envolvente de tono, byte alto
	jr guarda_la_partitura		;8536   ; por donde iba
orden_salta:		; A otro sitio de la partitura
	pop hl			;8538   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;8539   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;853a   ; E, byte bajo: la partitura
	inc hl			;853b   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;853c   ; D, byte alto: la partitura
	ld (ix+010h),e		;853d   ; guarda la partitura
	ld (ix+011h),d		;8540   ; guarda la partitura, byte alto
	ret			;8543   ; fin de orden_salta
orden_repite_hasta:		; Repite, menos la ultima vez
	call desapila_la_cuenta		;8544   ; B, de la pila del canal
	call desapila		;8547   ; DE, de la pila del canal
	dec b			;854a
	jr z,orden_salta		;854b   ; si: A otro sitio de la partitura
	inc b			;854d
	call apila		;854e   ; DE, en la pila del canal
	call apila_la_cuenta		;8551   ; B, en la pila del canal
	pop hl			;8554   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;8555   ; HL al byte siguiente, para la proxima
	inc hl			;8556   ; HL al byte siguiente, para la proxima
	jr guarda_la_partitura		;8557   ; por donde iba
sigue_leyendo:		; Un byte mas alla
	pop hl			;8559   ; saca HL, que se guardo antes de llegar aqui
guarda_la_partitura:		; Por donde iba
	inc hl			;855a   ; HL al byte siguiente, para la proxima
	ld (ix+010h),l		;855b   ; guarda la partitura
	ld (ix+011h),h		;855e   ; guarda la partitura, byte alto
guarda_la_partitura_1:
	ret			;8561   ; fin de guarda_la_partitura
apila:		; DE, en la pila del canal
	ld l,(ix+012h)		;8562   ; su pila
	ld h,(ix+013h)		;8565   ; su pila, byte alto
	ld (hl),e			;8568
	inc hl			;8569   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;856a
	inc hl			;856b   ; HL al byte siguiente, para la proxima
	ld (ix+012h),l		;856c   ; guarda su pila
	ld (ix+013h),h		;856f   ; guarda su pila, byte alto
	ret			;8572   ; fin de apila
desapila:		; DE, de la pila del canal
	ld l,(ix+012h)		;8573   ; su pila
	ld h,(ix+013h)		;8576   ; su pila, byte alto
	dec hl			;8579   ; HL, al byte de antes
	ld d,(hl)			;857a
	dec hl			;857b   ; HL, al byte de antes
	ld e,(hl)			;857c
	ld (ix+012h),l		;857d   ; guarda su pila
	ld (ix+013h),h		;8580   ; guarda su pila, byte alto
	ret			;8583   ; fin de desapila
orden_repite:		; Cuantas veces
	pop hl			;8584   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;8585   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;8586
	ex de,hl			;8587   ; HL pasa a DE, y al reves
	call apila		;8588   ; DE, en la pila del canal
	call apila_la_cuenta		;858b   ; B, en la pila del canal
	ex de,hl			;858e   ; HL pasa a DE: B, en la pila del canal
sigue_2:		; A la orden siguiente
	jr guarda_la_partitura		;858f   ; por donde iba
orden_fin_de_repite:		; Vuelve al principio, si quedan
	call desapila_la_cuenta		;8591   ; B, de la pila del canal
	call desapila		;8594   ; DE, de la pila del canal
	dec b			;8597
	jr z,sigue_leyendo		;8598   ; si: un byte mas alla
	pop hl			;859a   ; saca HL, que se guardo antes de llegar aqui
	ld l,e			;859b
	ld h,d			;859c
	push hl			;859d   ; guarda HL: se saca mas adelante, en otra parte
	call apila		;859e   ; DE, en la pila del canal
	call apila_la_cuenta		;85a1   ; B, en la pila del canal
	jr sigue_leyendo		;85a4   ; un byte mas alla
apila_la_cuenta:		; B, en la pila del canal
	ld l,(ix+012h)		;85a6   ; su pila
	ld h,(ix+013h)		;85a9   ; su pila, byte alto
	ld (hl),b			;85ac
	inc hl			;85ad   ; HL al byte siguiente, para la proxima
	jr guarda_la_pila		;85ae   ; por donde va la pila
desapila_la_cuenta:		; B, de la pila del canal
	ld l,(ix+012h)		;85b0   ; su pila
	ld h,(ix+013h)		;85b3   ; su pila, byte alto
	dec hl			;85b6   ; HL, al byte de antes
	ld b,(hl)			;85b7
guarda_la_pila:		; Por donde va la pila
	ld (ix+012h),l		;85b8   ; guarda su pila
	ld (ix+013h),h		;85bb   ; guarda su pila, byte alto
	ret			;85be   ; fin de guarda_la_pila
orden_con_ruido:		; El canal suena con ruido
	ld hl,0a486h		;85bf   ; el mezclador del chip
	ld a,(0a487h)		;85c2   ; que canal se toca
	cp 003h		;85c5   ; que canal se toca: 3?
	jr nz,orden_con_ruido_1		;85c7   ; no: adelante, a 0x85CD
	res 3,(hl)		;85c9   ; quita el bit 3 del mezclador del chip
	jr sigue_leyendo		;85cb   ; un byte mas alla
orden_con_ruido_1:
	cp 002h		;85cd   ; que canal se toca: 2?
	jr nz,orden_con_ruido_2		;85cf   ; no: adelante, a 0x85D5
	res 4,(hl)		;85d1   ; quita el bit 4 del mezclador del chip
	jr sigue_leyendo		;85d3   ; un byte mas alla
orden_con_ruido_2:
	res 5,(hl)		;85d5   ; quita el bit 5 del mezclador del chip
	jr sigue_leyendo		;85d7   ; un byte mas alla
orden_volumen:		; El volumen de salida
	pop hl			;85d9   ; saca HL, que se guardo antes de llegar aqui
	inc hl			;85da   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;85db   ; lee el byte que toca: volumen de salida
	ld (ix+015h),a		;85dc   ; guarda volumen de salida
	jp sigue_2		;85df   ; A la orden siguiente
orden_sin_ruido:		; El canal, sin ruido
	ld hl,0a486h		;85e2   ; el mezclador del chip
	ld a,(0a487h)		;85e5   ; que canal se toca
	cp 003h		;85e8   ; que canal se toca: 3?
	jr nz,orden_sin_ruido_2		;85ea   ; no: adelante, a 0x85F1
	set 3,(hl)		;85ec   ; pone el bit 3 del mezclador del chip
orden_sin_ruido_1:
	jp sigue_leyendo		;85ee   ; un byte mas alla
orden_sin_ruido_2:
	cp 002h		;85f1   ; que canal se toca: 2?
	jr nz,orden_sin_ruido_3		;85f3   ; no: adelante, a 0x85F9
	set 4,(hl)		;85f5   ; pone el bit 4 del mezclador del chip
	jr orden_sin_ruido_1		;85f7   ; atras, a 0x85EE: un byte mas alla
orden_sin_ruido_3:
	set 5,(hl)		;85f9   ; pone el bit 5 del mezclador del chip
	jr orden_sin_ruido_1		;85fb   ; atras, a 0x85EE: un byte mas alla
orden_fin:		; El canal se calla
	pop hl			;85fd   ; saca HL, que se guardo antes de llegar aqui
	ld (ix+000h),001h		;85fe   ; marcas del canal: 1
	ld (ix+014h),000h		;8602   ; volumen, a cero
	ret			;8606   ; fin de orden_fin

; ----------------------------------------------------------------------
; DATOS primera_nota_de_octava: En que nota empieza cada una
;   0x8607..0x8610  (9 bytes)
DATA_primera_nota_de_octava:
	defb 000h,00ch,018h,024h,030h,03ch,048h,054h,060h	; 8607  ...$0<HT`

; ----------------------------------------------------------------------
; DATOS frecuencias: Los periodos de una octava
;   0x8610..0x8628  (24 bytes)
DATA_frecuencias:
	defb 0dch,01dh,030h,01ch,09ah,01ah,01ch,019h,0b4h,017h,05eh,016h,01eh,015h,0eeh,013h	; 8610  ..0.......^.....
	defb 0d0h,012h,0c2h,011h,0c2h,010h,0d2h,00fh	; 8620  ........

; ======================================================================
; CODIGO 0x8628..0x92df  (3255 bytes)
; ======================================================================


pon_ret_en_0038:		; La interrupcion no hace nada
	ld a,0c9h		;8628   ; 0xC9, para la interrupcion del Z80
	ld (00038h),a		;862a   ; guarda la interrupcion del Z80
	ret			;862d   ; fin de pon_ret_en_0038
pinta_el_combate:		; Los tres, de atras adelante
	xor a			;862e   ; A a cero, y sin acarreo
	ld (09709h),a		;862f   ; lo escribe dentro de la instruccion de 0x9709
	ld (00300h),sp		;8632   ; guarda la pila, guardada
	ld sp,0a43ch		;8636
	ld b,003h		;8639
	ld a,(0a40ah)		;863b   ; que rival toca
	and a			;863e   ; es cero? (que rival toca)
	jr nz,pinta_el_combate_1		;863f   ; no: adelante, a 0x8646: X del primero
	ld sp,0a438h		;8641
	ld b,002h		;8644
pinta_el_combate_1:
	ld ix,061c6h		;8646   ; X del primero
apunta_a_uno:		; Su sitio en la ventana, su figura y a que altura van los pies
	exx			;864a   ; cambia al otro juego de registros: X
	ld e,(ix+000h)		;864b   ; X
	ld d,(ix+001h)		;864e   ; Y
	ld a,02ch		;8651   ; 0x2C menos Y
	add a,e			;8653   ; 0x2C menos Y + X
	add a,d			;8654   ; 0x2C menos Y + X + Y
	ld b,a			;8655   ; 0x2C menos Y + X + Y, a B
	ld a,074h		;8656   ; 0x74 menos Y
	add a,e			;8658   ; 0x74 menos Y + X
	add a,e			;8659   ; 0x74 menos Y + X + X
	sub d			;865a   ; 0x74 menos Y + X + X - Y
	sub d			;865b   ; 0x74 menos Y + X + X - Y - Y
	ld e,a			;865c   ; 0x74 menos Y + X + X - Y - Y, a E
	ld d,b			;865d   ; 0x2C menos Y + X + Y, a D
	ld l,(ix+00dh)		;865e   ; sus figuras
	ld h,(ix+00eh)		;8661   ; sus figuras, byte alto
	ld a,(ix+002h)		;8664   ; marcas
	and 003h		;8667   ; marcas: solo los bits de 3
	add a,a			;8669   ; marcas + marcas
	ld b,000h		;866a   ; B a cero: solo cuenta C
	ld c,a			;866c   ; marcas + marcas, a C
	add hl,bc			;866d   ; HL + BC
	ld a,(hl)			;866e   ; lee el byte que toca
	inc hl			;866f   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;8670
	ld l,a			;8671
	ld a,080h		;8672
	bit 7,h		;8674   ; bit 7 de H?
	jr nz,apunta_a_uno_1		;8676   ; si: adelante, a 0x8679: postura
	xor a			;8678   ; A a cero, y sin acarreo
apunta_a_uno_1:
	ex af,af'			;8679   ; guarda A en el otro juego: postura
	res 7,h		;867a   ; quita el bit 7 de H
	ld a,(ix+00fh)		;867c   ; postura
	add a,a			;867f   ; x 2: postura
	ld b,000h		;8680   ; 0 vueltas
	ld c,a			;8682   ; postura + postura, a C
	add hl,bc			;8683   ; HL + BC
	srl a		;8684   ; postura + postura: entre 2
	ld c,a			;8686   ; postura + postura, a C
	ld a,(hl)			;8687   ; lee el byte que toca
	inc hl			;8688   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;8689
	ld l,a			;868a
	ld a,c			;868b   ; postura + postura, a A
	cp 014h		;868c   ; postura + postura: 0x14?
	jr nz,apunta_a_uno_2		;868e   ; no: adelante, a 0x86A2
	ld a,(0a419h)		;8690   ; cual de las cuatro del suelo toca
	inc a			;8693   ; cual de las cuatro del suelo toca + 1
	and 003h		;8694   ; cual de las cuatro del suelo toca: solo los bits de 3
	ld (0a419h),a		;8696   ; guarda cual de las cuatro del suelo toca
	add a,a			;8699   ; cual de las cuatro del suelo toca + cual de las cuatro del suelo toca
	ld b,000h		;869a   ; 0 vueltas
	ld c,a			;869c   ; cual de las cuatro del suelo + cual de las cuatro, a C
	add hl,bc			;869d   ; HL + BC
	ld a,(hl)			;869e   ; lee el byte que toca
	inc hl			;869f   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;86a0
	ld l,a			;86a1
apunta_a_uno_2:
	ex af,af'			;86a2   ; recupera el A guardado
	add a,h			;86a3
	ld h,a			;86a4
	push hl			;86a5   ; guarda HL, que saldra en A y banderas
	push de			;86a6   ; guarda DE, que saldra en A y banderas
	exx			;86a7   ; vuelve a los de antes: la pila, guardada
	ld de,00010h		;86a8   ; 16: para sumarlo
	add ix,de		;86ab   ; IX, 16 mas: a lo que sigue
	djnz apunta_a_uno		;86ad   ; repite desde 0x864A, 2 vueltas: X
	ld sp,(00300h)		;86af   ; la pila, guardada
pinta_el_de_mas_atras:		; El que tenga los pies mas arriba
	ld (00300h),sp		;86b3   ; guarda la pila, guardada
	ld sp,0a430h		;86b7   ; que se ve de cada uno
	ld a,(0a40ah)		;86ba   ; que rival toca
	and a			;86bd   ; es cero? (que rival toca)
	ld a,003h		;86be
	jr nz,pinta_el_de_mas_atras_1		;86c0   ; no: adelante, a 0x86C3
	dec a			;86c2
pinta_el_de_mas_atras_1:
	ld e,0ffh		;86c3
	ld b,a			;86c5
	ld l,000h		;86c6
pinta_el_de_mas_atras_2:
	pop af			;86c8   ; A y banderas, con lo que habia en DE
	cp e			;86c9
	jr nc,pinta_el_de_mas_atras_3		;86ca   ; no: adelante, a 0x86CE
	ld e,a			;86cc
	ld d,l			;86cd
pinta_el_de_mas_atras_3:
	inc l			;86ce
	pop af			;86cf   ; A y banderas, con lo que habia en HL
	djnz pinta_el_de_mas_atras_2		;86d0   ; repite desde 0x86C8, B vueltas
	ld a,e			;86d2
	cp 0ffh		;86d3   ; es 0xFF?
	jp z,todos_pintados		;86d5   ; si: Y las cuerdas de delante
	ld l,d			;86d8
	ld h,000h		;86d9   ; H a cero, para multiplicar solo L
	add hl,hl			;86db   ; x 4: es
	add hl,hl			;86dc   ; x 4: es
	ld de,0a430h		;86dd   ; que se ve de cada uno
	add hl,de			;86e0   ; HL + que se ve de cada uno
	ld sp,hl			;86e1
	pop de			;86e2   ; saca DE, que se guardo antes de llegar aqui
	inc hl			;86e3   ; HL al byte siguiente, que es el que toca
	ld (hl),0ffh		;86e4   ; 0xFF, en que se ve de cada uno
	pop hl			;86e6   ; saca HL, que se guardo antes de llegar aqui
	ld sp,(00300h)		;86e7   ; la pila, guardada
	bit 7,h		;86eb   ; bit 7 de H?
	jr nz,pinta_el_de_mas_atras_4		;86ed   ; si: adelante, a 0x86F4: la misma, mirando al otro lado
	call pinta_figura		;86ef   ; HL, la figura
	jr pinta_el_de_mas_atras		;86f2   ; el que tenga los pies mas arriba
pinta_el_de_mas_atras_4:
	res 7,h		;86f4   ; quita el bit 7 de H
	call pinta_figura_al_reves		;86f6   ; la misma, mirando al otro lado
	jr pinta_el_de_mas_atras		;86f9   ; el que tenga los pies mas arriba
todos_pintados:		; Y las cuerdas de delante
	ld sp,(00300h)		;86fb   ; la pila, guardada
	jp pinta_las_cuerdas		;86ff   ; las de delante, a los dos lados
pinta_figura:		; HL, la figura; D y E, los pies
	ld c,(hl)			;8702
	ld a,d			;8703
	sub c			;8704
	ld d,a			;8705
	inc hl			;8706   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;8707
	inc hl			;8708   ; HL al byte siguiente, que es el que toca
	call guarda_el_fondo		;8709   ; lo que hay donde se va a pintar
	ld b,(hl)			;870c
	inc hl			;870d   ; HL al byte siguiente, que es el que toca
pinta_una_pieza:		; Su sitio y su dibujo
	push bc			;870e   ; guarda BC mientras llama a pinta_pieza
	push de			;870f   ; guarda DE mientras llama a pinta_pieza
	ld a,(hl)			;8710   ; lee el byte que toca
	add a,d			;8711
	ld b,a			;8712
	inc hl			;8713   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8714   ; lee el byte que toca
	add a,e			;8715
	ld c,a			;8716
	inc hl			;8717   ; HL al byte siguiente, que es el que toca
	ld de,09497h		;8718   ; la rutina: con su mascara, y corrida los puntos que toque
	ld (08726h),de		;871b   ; lo escribe dentro de la instruccion de 0x8725
	ld e,(hl)			;871f   ; E, byte bajo de la direccion leida
	inc hl			;8720   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;8721   ; D, byte alto: con su mascara, y corrida los puntos que toque
	inc hl			;8722   ; HL al byte siguiente, para la proxima
	push hl			;8723   ; guarda HL mientras llama a pinta_pieza
	ex de,hl			;8724   ; HL pasa a DE, y al reves
	call pinta_pieza		;8725   ; con su mascara, y corrida los puntos que toque
	pop hl			;8728   ; HL otra vez, como en 0x8723
	pop de			;8729   ; DE otra vez, como en 0x870F
	pop bc			;872a   ; BC otra vez, como en 0x870E
	djnz pinta_una_pieza		;872b   ; repite desde 0x870E, B vueltas
	ret			;872d   ; fin de pinta_una_pieza
pinta_figura_al_reves:		; La misma, mirando al otro lado
	ld a,e			;872e
	sub 008h		;872f   ; A - 8
	ld e,a			;8731
	ld c,(hl)			;8732
	ld a,d			;8733
	sub c			;8734
	ld d,a			;8735
	inc hl			;8736   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8737   ; lee el byte que toca
	add a,008h		;8738   ; A + 8
	ld b,a			;873a
	call guarda_el_fondo		;873b   ; lo que hay donde se va a pintar
	ld a,(hl)			;873e   ; lee el byte que toca
	add a,e			;873f
	ld e,a			;8740
	inc hl			;8741   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;8742
	inc hl			;8743   ; HL al byte siguiente, que es el que toca
pinta_pieza_al_reves:		; El dibujo, dado la vuelta
	push bc			;8744   ; guarda BC mientras llama a pinta_pieza
	push de			;8745   ; guarda DE mientras llama a pinta_pieza
	ld a,(hl)			;8746   ; lee el byte que toca
	add a,d			;8747
	ld b,a			;8748
	inc hl			;8749   ; HL al byte siguiente, para la proxima
	ld a,e			;874a
	sub (hl)			;874b
	ld c,a			;874c
	inc hl			;874d   ; HL al byte siguiente, que es el que toca
	ld de,095a0h		;874e   ; la rutina: la misma, dada la vuelta
	ld (08766h),de		;8751   ; lo escribe dentro de la instruccion de 0x8765
	ld e,(hl)			;8755   ; E, byte bajo de la direccion leida
	inc hl			;8756   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;8757   ; D, byte alto de la direccion leida
	inc hl			;8758   ; HL al byte siguiente, para la proxima
	push hl			;8759   ; guarda HL mientras llama a pinta_pieza
	ex de,hl			;875a   ; HL pasa a DE, y al reves
	inc hl			;875b   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;875c   ; lee el byte que toca: el ancho, por 8: en puntos
	add a,a			;875d   ; el ancho, por 8: en puntos
	add a,a			;875e   ; el ancho, por 4
	add a,a			;875f   ; el ancho, en puntos
	ld e,a			;8760
	ld a,c			;8761
	sub e			;8762
	ld c,a			;8763
	dec hl			;8764   ; HL, al byte de antes
	call pinta_pieza		;8765   ; con su mascara, y corrida los puntos que toque
	pop hl			;8768   ; HL otra vez, como en 0x8759
	pop de			;8769   ; DE otra vez, como en 0x8745
	pop bc			;876a   ; BC otra vez, como en 0x8744
	djnz pinta_pieza_al_reves		;876b   ; repite desde 0x8744, B vueltas
	ret			;876d   ; fin de pinta_pieza_al_reves
cuenta_del_arbitro:		; De uno a diez; a los diez, KO
	ld hl,061e8h		;876e   ; marcas del arbitro
	res 7,(hl)		;8771   ; quita el bit 7 de marcas del arbitro
	exx			;8773   ; cambia al otro juego de registros: cuanto lleva el arbitro
	ld hl,0030bh		;8774   ; cuanto lleva el arbitro: 0xFA, 0xFB... nadie en el suelo
	ld a,(hl)			;8777   ; lee cuanto lleva el arbitro: 0xFA, 0xFB... nadie en el suelo
	sub 011h		;8778   ; cuanto lleva el arbitro - 0x11
	ret nc			;877a   ; sale de cuenta_del_arbitro si no hay acarreo
	exx			;877b   ; vuelve a los de antes: imagenes hasta el numero siguiente
	set 7,(hl)		;877c   ; pone el bit 7 de cuanto lleva el arbitro
	exx			;877e   ; cambia al otro juego de registros: imagenes hasta el numero siguiente
	ld a,(0a405h)		;877f   ; imagenes hasta el numero siguiente
	dec a			;8782   ; imagenes hasta el numero siguiente - 1
	ld (0a405h),a		;8783   ; guarda imagenes hasta el numero siguiente
	jr nz,pinta_la_cuenta		;8786   ; no: con las cifras grandes
	ld a,007h		;8788   ; 7, para imagenes hasta el numero siguiente
	ld (0a405h),a		;878a   ; guarda imagenes hasta el numero siguiente
	xor a			;878d   ; A a cero, y sin acarreo
	ld a,(hl)			;878e   ; lee el byte que toca
	inc a			;878f   ; cuanto lleva el arbitro + 1
	daa			;8790
	ld (hl),a			;8791   ; lo guarda donde apunta HL
	cp 011h		;8792   ; cuanto lleva el arbitro: 0x11?
	jp z,gana_por_ko		;8794   ; si: el mensaje, segun quien
pinta_la_cuenta:		; Con las cifras grandes
	ld de,011a8h		;8797   ; direccion de la VRAM: 0x11A8
	jp dos_cifras_grandes		;879a   ; un byte en BCD
el_tiempo:		; Cada siete imagenes, un segundo
	call toca		;879d   ; un paso de los tres canales
	ld a,(00315h)		;87a0   ; imagenes de este segundo
	inc a			;87a3   ; imagenes de este segundo + 1
	ld (00315h),a		;87a4   ; guarda imagenes de este segundo
	cp 007h		;87a7   ; imagenes de este segundo: 7?
	ret nz			;87a9   ; sale de el_tiempo si no es igual
	xor a			;87aa   ; A a cero, para imagenes de este segundo
	ld (00315h),a		;87ab   ; guarda imagenes de este segundo
	ld a,(00314h)		;87ae   ; segundos que quedan
	and a			;87b1   ; es cero? (segundos que quedan)
	jr z,pinta_el_tiempo_1		;87b2   ; si: adelante, a 0x87CB: minutos que quedan
	dec a			;87b4   ; la cifra: una menos
	daa			;87b5
	ld (00314h),a		;87b6   ; guarda segundos que quedan
pinta_el_tiempo:		; Minutos y segundos
	ld de,014e8h		;87b9   ; direccion de la VRAM: 0x14E8
	ld a,(00313h)		;87bc   ; minutos que quedan
	call cifra_grande		;87bf   ; la cifra A, de 16 por 16
	ld de,015a8h		;87c2   ; direccion de la VRAM: 0x15A8
	ld hl,00314h		;87c5   ; segundos que quedan
	jp dos_cifras_grandes		;87c8   ; un byte en BCD
pinta_el_tiempo_1:
	ld a,(00313h)		;87cb   ; minutos que quedan
	dec a			;87ce   ; minutos que quedan - 1
	cp 0ffh		;87cf   ; es 0xFF?
	ld (00313h),a		;87d1   ; guarda minutos que quedan
	jp z,acaba_el_asalto		;87d4   ; si: apunta los puntos, y a las esquinas
	ld a,059h		;87d7   ; 0x59, para segundos que quedan
	ld (00314h),a		;87d9   ; guarda segundos que quedan
	jp pinta_el_tiempo		;87dc   ; minutos y segundos
acaba_el_asalto:		; Apunta los puntos, y a las esquinas
	ld a,002h		;87df   ; 2, para un 2 que no mira nadie
	ld (00312h),a		;87e1   ; guarda un 2 que no mira nadie
	call campana		;87e4   ; quince golpes, con el cartel parpadeando
	call puntua_el_asalto		;87e7   ; diez al mejor y nueve al otro
	call descansa_un_asalto		;87ea   ; recuperan 30 de energia, hasta 64
	ld a,(061c8h)		;87ed   ; marcas del primero
	and 00fh		;87f0   ; marcas del primero: solo los bits de 0x0F
	ld (061c8h),a		;87f2   ; guarda marcas del primero
	ld a,(061d8h)		;87f5   ; marcas del segundo
	and 00fh		;87f8   ; marcas del segundo: solo los bits de 0x0F
	ld (061d8h),a		;87fa   ; guarda marcas del segundo
	ld hl,00202h		;87fd
	ld (061d6h),hl		;8800   ; guarda X del segundo
	ld hl,02828h		;8803
	ld (061c6h),hl		;8806   ; guarda X del primero
ventana_al_principio:		; La ventana, al principio del nivel
	ld hl,02802h		;8809
	ld (061e6h),hl		;880c   ; guarda X del arbitro
	ld a,001h		;880f   ; la postura: 1
	ld (061d5h),a		;8811   ; guarda postura del primero
	ld (061e5h),a		;8814   ; guarda postura del segundo
	ld a,(061c8h)		;8817   ; marcas del primero
	and 0fch		;881a   ; marcas del primero: solo los bits de 0xFC
	ld (061c8h),a		;881c   ; guarda marcas del primero
	ld a,(061d8h)		;881f   ; marcas del segundo
	or 003h		;8822   ; marcas del segundo, con los bits de 3 puestos
	ld (061d8h),a		;8824   ; guarda marcas del segundo
	xor a			;8827   ; A a cero, para los veinte, en la postura A
	call publico_en		;8828   ; los veinte, en la postura A
	ld a,0fah		;882b   ; 0xFA, para cuanto lleva el arbitro
	ld (0030bh),a		;882d   ; guarda cuanto lleva el arbitro: 0xFA, 0xFB... nadie en el suelo
	ld a,001h		;8830   ; de quien: 1
	call icono_del_que_cuenta		;8832   ; encendido uno y apagado el otro
	ld hl,(0030ch)		;8835   ; lo que dura un asalto
	ld (00313h),hl		;8838   ; guarda minutos que quedan
	call pinta_el_combate		;883b   ; los tres, de atras adelante
	call ventana_a_la_pantalla		;883e   ; de la memoria a la VRAM, 32 por 17 caracteres
	call borra_lo_pintado		;8841   ; devuelve el fondo que habia debajo
	ld a,(0a40ah)		;8844   ; que rival toca
	and a			;8847   ; es cero? (que rival toca)
	call nz,la_chica_del_cartel		;8848   ; cruza el cuadrilatero con el numero del asalto
	call campana		;884b   ; quince golpes, con el cartel parpadeando
asalto_siguiente:		; El numero, en el marcador
	ld a,(0a404h)		;884e   ; que asalto es
	inc a			;8851   ; que asalto es + 1
	daa			;8852
	ld (0a404h),a		;8853   ; guarda que asalto es
	xor a			;8856   ; A a cero, y sin acarreo
	ld hl,0a40eh		;8857   ; golpes del primero en el asalto
	ld (hl),a			;885a   ; lo guarda en golpes del primero en el asalto
	inc hl			;885b   ; HL al byte siguiente de golpes del primero en el asalto
	ld (hl),a			;885c   ; lo guarda en golpes del primero en el asalto
	inc hl			;885d   ; HL al byte siguiente de golpes del primero en el asalto
energia_y_dinero:		; Sin mas herramientas, energia llena y dinero a cero
	ld (hl),a			;885e   ; lo guarda en golpes del primero en el asalto
	inc hl			;885f   ; HL al byte siguiente de golpes del primero en el asalto
	ld (hl),a			;8860   ; lo guarda en golpes del primero en el asalto
	ld hl,0a404h		;8861   ; que asalto es
	ld de,011a8h		;8864   ; direccion de la VRAM: 0x11A8
dos_cifras_grandes:		; Un byte en BCD
	xor a			;8867   ; A a cero, para la cifra A, de 16 por 16
	rld		;8868
	push hl			;886a   ; guarda HL mientras llama a cifra_grande
	push af			;886b   ; guarda A y banderas mientras llama a cifra_grande
	push de			;886c   ; guarda DE, que saldra en HL
	call cifra_grande		;886d   ; la cifra A, de 16 por 16
	pop hl			;8870   ; HL, con lo que habia en DE
	ld de,00080h		;8871   ; direccion de la VRAM: 0x0080
	add hl,de			;8874   ; HL + direccion de la VRAM: 0x0080
	ex de,hl			;8875   ; HL pasa a DE, y al reves
	pop af			;8876   ; A y banderas otra vez, como en 0x886B
	pop hl			;8877   ; HL otra vez: la cifra A, de 16 por 16
	rld		;8878
	push hl			;887a   ; guarda HL mientras llama a cifra_grande
	push af			;887b   ; guarda A y banderas mientras llama a cifra_grande
	call cifra_grande		;887c   ; la cifra A, de 16 por 16
	pop af			;887f   ; A y banderas otra vez, como en 0x887B
	pop hl			;8880   ; HL otra vez, como en 0x887A
	rld		;8881
	ret			;8883   ; fin de dos_cifras_grandes
dos_cifras:		; Lo mismo, con las letras pequenias
	xor a			;8884   ; A a cero, para la letra A, con su color
	rld		;8885
	push hl			;8887   ; guarda HL mientras llama a una_letra
	push af			;8888   ; guarda A y banderas mientras llama a una_letra
	push de			;8889   ; guarda DE mientras llama a una_letra
	add a,030h		;888a   ; A + 0x30
	call una_letra		;888c   ; la letra A, con su color
	pop de			;888f   ; DE otra vez, como en 0x8889
	pop af			;8890   ; A y banderas otra vez, como en 0x8888
	pop hl			;8891   ; HL otra vez, como en 0x8887
	rld		;8892
	push hl			;8894   ; guarda HL mientras llama a una_letra
	push af			;8895   ; guarda A y banderas mientras llama a una_letra
	inc e			;8896
	inc e			;8897
	add a,030h		;8898   ; A + 0x30
	call una_letra		;889a   ; la letra A, con su color
	pop af			;889d   ; A y banderas otra vez, como en 0x8895
	pop hl			;889e   ; HL otra vez, como en 0x8894
	rld		;889f
	ret			;88a1   ; fin de dos_cifras
campana:		; Quince golpes, con el cartel parpadeando
	ld a,(08313h)		;88a2   ; la rutina: NOP o RET
	push af			;88a5   ; guarda A y banderas mientras llama a pinta_imagen y pon_la_voz
	xor a			;88a6   ; A a cero, y sin acarreo
	ld (08313h),a		;88a7   ; lo escribe dentro de la instruccion de 0x8313
	ld b,00fh		;88aa   ; 15 vueltas
campana_1:
	push bc			;88ac   ; guarda BC mientras llama a pinta_imagen y pon_la_voz
	ld de,00e88h		;88ad   ; el martillo, fuera
	ld bc,00b00h		;88b0   ; linea 11, columna 0
	call pinta_imagen		;88b3   ; DE, la imagen
	ld hl,0820ch		;88b6   ; la campana
	ld a,001h		;88b9   ; en que canal: 1
	call pon_la_voz		;88bb   ; la partitura HL, en el canal A
	ld bc,030d4h		;88be
espera_y_suena:		; Unas vueltas de reloj
	dec bc			;88c1   ; BC, una vuelta menos
	ld a,b			;88c2   ; queda algo en BC?
	or c			;88c3   ; cero si los dos bytes de BC lo son
	jr nz,espera_y_suena		;88c4   ; no: unas vueltas de reloj
	call toca		;88c6   ; un paso de los tres canales
	ld de,00e60h		;88c9   ; el martillo en la campana
	ld bc,00b00h		;88cc   ; linea 11, columna 0
	call pinta_imagen		;88cf   ; DE, la imagen
	ld bc,009c4h		;88d2
espera_y_suena_1:
	dec bc			;88d5   ; BC, al byte de antes
	ld hl,(09af1h)		;88d6   ; cuenta entre pasos de la musica del menu
	inc hl			;88d9   ; HL al byte siguiente de cuenta entre pasos de la musica del menu
	ld (09af1h),hl		;88da   ; guarda cuenta entre pasos de la musica del menu
	ld de,00085h		;88dd   ; 133: para restarlo
	or a			;88e0   ; sin acarreo, para restar bien
	sbc hl,de		;88e1   ; cuenta entre pasos de la musica del menu - 133: para restarlo
	jr c,espera_y_suena_2		;88e3   ; si: adelante, a 0x88F0
	ld hl,00000h		;88e5
	ld (09af1h),hl		;88e8   ; guarda cuenta entre pasos de la musica del menu
	push bc			;88eb   ; guarda BC mientras llama a toca
	call toca		;88ec   ; un paso de los tres canales
	pop bc			;88ef   ; BC otra vez, como en 0x88EB
espera_y_suena_2:
	ld a,b			;88f0   ; BC es cero?
	or c			;88f1   ; cero si los dos bytes de BC lo son
	jr nz,espera_y_suena_1		;88f2   ; no: atras, a 0x88D5: cuenta entre pasos de la musica del menu
	pop bc			;88f4   ; BC otra vez: las tres voces, a nada
	djnz campana_1		;88f5   ; repite desde 0x88AC, 15 vueltas: el martillo, fuera
	pop af			;88f7   ; A y banderas otra vez: las tres voces, a nada
	ld (08313h),a		;88f8   ; lo escribe dentro de la instruccion de 0x8313
	call silencio		;88fb   ; las tres voces, a nada
	ret			;88fe   ; fin de espera_y_suena
a_los_puntos:		; Se han acabado los asaltos: deciden los jueces
	pop bc			;88ff   ; saca BC, que se guardo antes de llegar aqui
	pop bc			;8900   ; saca BC, que se guardo antes de llegar aqui
	call suma_los_puntos		;8901   ; 1 si gana el primero, 2 el otro, 0 empate
	ld (0a418h),a		;8904   ; guarda quien ha ganado
	call hueco_1		;8907   ; un RET
	call baja_el_tablero		;890a   ; con sus rebotes
	ld de,065bdh		;890d   ; NO LO HAS HECHO MAL, PERO NO HAS LOGRADO VENCERLE POR KO
	ld a,(0a40ah)		;8910   ; que rival toca
	and a			;8913   ; es cero? (que rival toca)
	jr nz,a_los_puntos_1		;8914   ; no: adelante, a 0x8919: el texto DE
	ld de,06640h		;8916   ; NO LO HAS HECHO MAL, PERO NO HAS LOGRADO VENCERLE POR KO
a_los_puntos_1:
	call escribe		;8919   ; el texto DE
	call espera_una_tecla		;891c   ; que se suelten todas y se pulse una
	call pinta_el_tablero		;891f   ; A la altura que lleve
	call tabla_de_puntos		;8922   ; asalto a asalto
	call espera_una_tecla		;8925   ; que se suelten todas y se pulse una
	call sube_el_tablero		;8928   ; hasta quitarlo
	call colores_otra_vez		;892b   ; los de la ventana
	ld a,001h		;892e   ; 1, para marcas del primero
	ld (061c8h),a		;8930   ; guarda marcas del primero
	ld (061d8h),a		;8933   ; guarda marcas del segundo
	ld (061e8h),a		;8936   ; guarda marcas del arbitro
	ld hl,01515h		;8939
	ld (061c6h),hl		;893c   ; guarda X del primero
	ld hl,0130ch		;893f
	ld (061e6h),hl		;8942   ; guarda X del arbitro
	ld hl,01525h		;8945
	ld (061d6h),hl		;8948   ; guarda X del segundo
	ld a,(0a418h)		;894b   ; quien ha ganado
	and a			;894e   ; es cero? (quien ha ganado)
	jr z,combate_nulo		;894f   ; si: no levanta ninguno
	cp 002h		;8951   ; 2?
	jr z,gana_el_otro		;8953   ; si: lo mismo, con el otro
	ld a,015h		;8955   ; 0x15, para postura del primero
	ld (061d5h),a		;8957   ; guarda postura del primero
	xor a			;895a   ; A a cero, para postura del segundo
	ld (061e5h),a		;895b   ; guarda postura del segundo
	ld a,001h		;895e   ; a quien aplauden: 1
	ld c,002h		;8960   ; la postura: 2
	call aplaude		;8962   ; los del publico que van con el que gana
al_centro:		; El arbitro levanta el brazo del que gana
	ld a,004h		;8965   ; 4, para postura del arbitro
	ld (061f5h),a		;8967   ; guarda postura del arbitro
	call pinta_el_fondo		;896a   ; la grada y los veinte del publico
	call pinta_el_combate		;896d   ; los tres, de atras adelante
	call ventana_a_la_pantalla		;8970   ; de la memoria a la VRAM, 32 por 17 caracteres
	call borra_lo_pintado		;8973   ; devuelve el fondo que habia debajo
	call espera_una_tecla		;8976   ; que se suelten todas y se pulse una
	jp despues_del_combate		;8979   ; el rival siguiente, o a empezar
gana_el_otro:		; Lo mismo, con el otro
	ld a,015h		;897c   ; 0x15, para postura del segundo
	ld (061e5h),a		;897e   ; guarda postura del segundo
	xor a			;8981   ; A a cero, para postura del primero
	ld (061d5h),a		;8982   ; guarda postura del primero
	ld hl,0131ch		;8985
	ld (061e6h),hl		;8988   ; guarda X del arbitro
	ld a,002h		;898b   ; a quien aplauden: 2
	ld c,002h		;898d   ; la postura: 2
	call aplaude		;898f   ; los del publico que van con el que gana
	jr al_centro		;8992   ; el arbitro levanta el brazo del que gana
combate_nulo:		; No levanta ninguno
	ld a,015h		;8994   ; 0x15, para postura del segundo
	ld (061e5h),a		;8996   ; guarda postura del segundo
	ld (061d5h),a		;8999   ; guarda postura del primero
	ld a,000h		;899c   ; 0, para marcas del arbitro
	ld (061e8h),a		;899e   ; guarda marcas del arbitro
	ld hl,0131ah		;89a1
	ld (061e6h),hl		;89a4   ; guarda X del arbitro
	jr al_centro		;89a7   ; el arbitro levanta el brazo del que gana
gana_por_ko:		; El mensaje, segun quien
	pop bc			;89a9   ; saca BC, que se guardo antes de llegar aqui
	xor a			;89aa   ; A a cero, para los veinte, en la postura A
	call publico_en		;89ab   ; los veinte, en la postura A
	call hueco_1		;89ae   ; un RET
	call baja_el_tablero		;89b1   ; con sus rebotes
	ld a,001h		;89b4   ; 1, para quien ha ganado
	ld (0a418h),a		;89b6   ; guarda quien ha ganado
	ld de,066c9h		;89b9   ; MUY BIEN HAS LOGRADO VENCERLE POR KO
	ld a,(0a40ah)		;89bc   ; que rival toca
	and a			;89bf   ; es cero? (que rival toca)
	jr nz,gana_por_ko_1		;89c0   ; no: adelante, a 0x89C5: 1 si juegan dos
	ld de,06719h		;89c2   ; HAS VENCIDO POR KO
gana_por_ko_1:
	ld a,(0a402h)		;89c5   ; 1 si juegan dos
	cp 001h		;89c8   ; 1 si juegan dos: 1?
	jr z,gana_por_ko_3		;89ca   ; si: adelante, a 0x89E6: el texto DE
	ld a,(061cdh)		;89cc   ; energia del primero
	ld hl,061ddh		;89cf   ; energia del segundo
	sub (hl)			;89d2   ; energia del primero - energia del segundo
	jr c,gana_por_ko_3		;89d3   ; si: adelante, a 0x89E6: el texto DE
	ld de,06783h		;89d5   ; NO LO HAS HECHO MAL, PERO HAS PERDIDO POR KO
	ld a,(0a40ah)		;89d8   ; que rival toca
	and a			;89db   ; es cero? (que rival toca)
	jr nz,gana_por_ko_2		;89dc   ; no: adelante, a 0x89E1: quien ha ganado
	ld de,067f3h		;89de   ; HAS PERDIDO POR KO SEGUN RICARDO, TU ENTRENADOR, NO PUEDES LUCHAR POR EL TITULO DE ESPA?A
gana_por_ko_2:
	ld a,002h		;89e1   ; 2, para quien ha ganado
	ld (0a418h),a		;89e3   ; guarda quien ha ganado
gana_por_ko_3:
	call escribe		;89e6   ; el texto DE
	call espera_una_tecla		;89e9   ; que se suelten todas y se pulse una
	call pinta_el_tablero		;89ec   ; A la altura que lleve
	call sube_el_tablero		;89ef   ; hasta quitarlo
	call colores_otra_vez		;89f2   ; los de la ventana
	ld a,001h		;89f5   ; 1, para marcas del primero
	ld (061c8h),a		;89f7   ; guarda marcas del primero
	ld (061d8h),a		;89fa   ; guarda marcas del segundo
	ld (061e8h),a		;89fd   ; guarda marcas del arbitro
	ld hl,01515h		;8a00
	ld (061c6h),hl		;8a03   ; guarda X del primero
	ld hl,0130ch		;8a06
	ld (061e6h),hl		;8a09   ; guarda X del arbitro
	ld hl,01525h		;8a0c
	ld (061d6h),hl		;8a0f   ; guarda X del segundo
	ld a,(061cdh)		;8a12   ; energia del primero
	ld hl,061ddh		;8a15   ; energia del segundo
	sub (hl)			;8a18   ; energia del primero - energia del segundo
	jr nc,gana_el_otro_ko		;8a19   ; no: lo mismo, con el otro
	ld a,015h		;8a1b   ; 0x15, para postura del primero
	ld (061d5h),a		;8a1d   ; guarda postura del primero
	xor a			;8a20   ; A a cero, para postura del segundo
	ld (061e5h),a		;8a21   ; guarda postura del segundo
	ld a,001h		;8a24   ; a quien aplauden: 1
	ld c,002h		;8a26   ; la postura: 2
	call aplaude		;8a28   ; los del publico que van con el que gana
al_centro_ko:		; El arbitro y el que gana
	ld a,004h		;8a2b   ; 4, para postura del arbitro
	ld (061f5h),a		;8a2d   ; guarda postura del arbitro
	call pinta_el_fondo		;8a30   ; la grada y los veinte del publico
	call pinta_el_combate		;8a33   ; los tres, de atras adelante
	call ventana_a_la_pantalla		;8a36   ; de la memoria a la VRAM, 32 por 17 caracteres
	call borra_lo_pintado		;8a39   ; devuelve el fondo que habia debajo
	call espera_una_tecla		;8a3c   ; que se suelten todas y se pulse una
	jp despues_del_combate		;8a3f   ; el rival siguiente, o a empezar
gana_el_otro_ko:		; Lo mismo, con el otro
	ld a,015h		;8a42   ; 0x15, para postura del segundo
	ld (061e5h),a		;8a44   ; guarda postura del segundo
	xor a			;8a47   ; A a cero, para postura del primero
	ld (061d5h),a		;8a48   ; guarda postura del primero
	ld hl,0131ch		;8a4b
	ld (061e6h),hl		;8a4e   ; guarda X del arbitro
	ld a,002h		;8a51   ; a quien aplauden: 2
	ld c,002h		;8a53   ; la postura: 2
	call aplaude		;8a55   ; los del publico que van con el que gana
	jr al_centro_ko		;8a58   ; el arbitro y el que gana
gana_por_ko_tecnico:		; Tres caidas en el mismo asalto
	pop bc			;8a5a   ; saca BC, que se guardo antes de llegar aqui
	xor a			;8a5b   ; A a cero, para los veinte, en la postura A
	call publico_en		;8a5c   ; los veinte, en la postura A
	call hueco_1		;8a5f   ; un RET
	call baja_el_tablero		;8a62   ; con sus rebotes
	ld a,001h		;8a65   ; 1, para quien ha ganado
	ld (0a418h),a		;8a67   ; guarda quien ha ganado
	ld de,0685dh		;8a6a   ; MUY BIEN HAS VENCIDO POR KO TECNICO
	ld a,(0a40ah)		;8a6d   ; que rival toca
	and a			;8a70   ; es cero? (que rival toca)
	jr nz,gana_por_ko_tecnico_1		;8a71   ; no: adelante, a 0x8A76: 1 si juegan dos
	ld de,068ach		;8a73   ; HAS VENCIDO POR KO TECNICO
gana_por_ko_tecnico_1:
	ld a,(0a402h)		;8a76   ; 1 si juegan dos
	cp 001h		;8a79   ; 1 si juegan dos: 1?
	jr z,gana_por_ko_tecnico_2		;8a7b   ; si: adelante, a 0x8A97: el texto DE
	ld a,(061cdh)		;8a7d   ; energia del primero
	ld hl,061ddh		;8a80   ; energia del segundo
	sub (hl)			;8a83   ; energia del primero - energia del segundo
	jr c,gana_por_ko_tecnico_2		;8a84   ; si: adelante, a 0x8A97: el texto DE
	ld a,002h		;8a86   ; 2, para quien ha ganado
	ld (0a418h),a		;8a88   ; guarda quien ha ganado
	ld de,0691eh		;8a8b   ; NO LO HAS HECHO MAL, PERO HAS PERDIDO POR KO TECNICO
	ld a,(0a40ah)		;8a8e   ; que rival toca
	and a			;8a91   ; es cero? (que rival toca)
	jr nz,gana_por_ko_tecnico_2		;8a92   ; no: adelante, a 0x8A97: el texto DE
	ld de,06996h		;8a94   ; HAS PERDIDO POR KO TECNICO
gana_por_ko_tecnico_2:
	call escribe		;8a97   ; el texto DE
	call espera_una_tecla		;8a9a   ; que se suelten todas y se pulse una
	call pinta_el_tablero		;8a9d   ; A la altura que lleve
	call sube_el_tablero		;8aa0   ; hasta quitarlo
	call colores_otra_vez		;8aa3   ; los de la ventana
	ld a,001h		;8aa6   ; 1, para marcas del primero
	ld (061c8h),a		;8aa8   ; guarda marcas del primero
	ld (061d8h),a		;8aab   ; guarda marcas del segundo
	ld (061e8h),a		;8aae   ; guarda marcas del arbitro
	ld hl,01515h		;8ab1
	ld (061c6h),hl		;8ab4   ; guarda X del primero
	ld hl,0130ch		;8ab7
	ld (061e6h),hl		;8aba   ; guarda X del arbitro
	ld hl,01525h		;8abd
	ld (061d6h),hl		;8ac0   ; guarda X del segundo
	ld a,(061cdh)		;8ac3   ; energia del primero
	ld hl,061ddh		;8ac6   ; energia del segundo
	sub (hl)			;8ac9   ; energia del primero - energia del segundo
	jr nc,gana_el_otro_ko_tecnico		;8aca   ; no: lo mismo, con el otro
	ld a,015h		;8acc   ; 0x15, para postura del primero
	ld (061d5h),a		;8ace   ; guarda postura del primero
	xor a			;8ad1   ; A a cero, para postura del segundo
	ld (061e5h),a		;8ad2   ; guarda postura del segundo
	ld a,001h		;8ad5   ; a quien aplauden: 1
	ld c,002h		;8ad7   ; la postura: 2
	call aplaude		;8ad9   ; los del publico que van con el que gana
al_centro_ko_tecnico:		; El arbitro y el que gana
	ld a,004h		;8adc   ; 4, para postura del arbitro
	ld (061f5h),a		;8ade   ; guarda postura del arbitro
	call pinta_el_fondo		;8ae1   ; la grada y los veinte del publico
	call pinta_el_combate		;8ae4   ; los tres, de atras adelante
	call ventana_a_la_pantalla		;8ae7   ; de la memoria a la VRAM, 32 por 17 caracteres
	call borra_lo_pintado		;8aea   ; devuelve el fondo que habia debajo
	call espera_una_tecla		;8aed   ; que se suelten todas y se pulse una
	jp despues_del_combate		;8af0   ; el rival siguiente, o a empezar
gana_el_otro_ko_tecnico:		; Lo mismo, con el otro
	ld a,015h		;8af3   ; 0x15, para postura del segundo
	ld (061e5h),a		;8af5   ; guarda postura del segundo
	xor a			;8af8   ; A a cero, para postura del primero
	ld (061d5h),a		;8af9   ; guarda postura del primero
	ld hl,0131ch		;8afc
	ld (061e6h),hl		;8aff   ; guarda X del arbitro
	ld a,002h		;8b02   ; a quien aplauden: 2
	ld c,002h		;8b04   ; la postura: 2
	call aplaude		;8b06   ; los del publico que van con el que gana
	jr al_centro_ko_tecnico		;8b09   ; el arbitro y el que gana
espera_una_tecla:		; Que se suelten todas y se pulse una
	call espera_que_suelten		;8b0b   ; todas
	jp espera_que_pulsen		;8b0e   ; una tecla
aplaude:		; Los del publico que van con el que gana
	and a			;8b11   ; mira si A es cero
	ret z			;8b12   ; sale de aplaude si es cero
	ld de,06269h		;8b13   ; nueve que aplauden al primero
	cp 002h		;8b16   ; 2?
	jr nz,aplaude_1		;8b18   ; no: adelante, a 0x8B1D: 9 vueltas
	ld de,06272h		;8b1a   ; los del segundo
aplaude_1:
	ld b,009h		;8b1d   ; 9 vueltas
aplaude_2:
	push bc			;8b1f   ; guarda BC: hace falta para otra cosa
	ld a,(de)			;8b20   ; lee los del segundo
	ld l,a			;8b21
	add a,a			;8b22   ; x 4: los del segundo
	add a,a			;8b23   ; x 4: los del segundo
	add a,l			;8b24
	ld l,a			;8b25
	ld h,000h		;8b26
	ld bc,06207h		;8b28   ; la postura del primero del publico
	add hl,bc			;8b2b   ; HL + la postura del primero del publico
	pop bc			;8b2c   ; BC otra vez, como en 0x8B1F
	ld (hl),c			;8b2d   ; guarda C en la postura del primero del publico
	inc de			;8b2e   ; DE al byte siguiente de los del segundo
	djnz aplaude_2		;8b2f   ; repite desde 0x8B1F, 9 vueltas
	ret			;8b31   ; fin de aplaude
se_chocan:		; Acarreo si quedarian demasiado cerca
	ld a,h			;8b32
	sub d			;8b33
	cp 006h		;8b34   ; 6?
	jr c,se_chocan_1		;8b36   ; si: adelante, a 0x8B3E
	cp 0fch		;8b38   ; 0xFC?
	jr nc,se_chocan_1		;8b3a   ; no: adelante, a 0x8B3E
	jr se_chocan_3		;8b3c   ; adelante, a 0x8B4C
se_chocan_1:
	ld a,l			;8b3e
	sub e			;8b3f
	cp 006h		;8b40   ; 6?
	jr c,se_chocan_2		;8b42   ; si: adelante, a 0x8B4A
	cp 0fch		;8b44   ; 0xFC?
	jr nc,se_chocan_2		;8b46   ; no: adelante, a 0x8B4A
	jr se_chocan_3		;8b48   ; adelante, a 0x8B4C
se_chocan_2:
	scf			;8b4a   ; acarreo: se_chocan dice que no
	ret			;8b4b   ; sale con acarreo de se_chocan
se_chocan_3:
	and a			;8b4c   ; sale sin acarreo, y con Z si A es cero
	ret			;8b4d   ; sale con Z si A es cero, y sin acarreo de se_chocan
descansa_un_asalto:		; Recuperan 30 de energia, hasta 64
	call vacia_las_energias		;8b4e   ; las dos barras, sin nada
	ld a,(061cdh)		;8b51   ; energia del primero
	add a,01eh		;8b54   ; energia del primero + 0x1E
	cp 040h		;8b56   ; energia del primero: 0x40?
	jr c,descansa_un_asalto_1		;8b58   ; si: adelante, a 0x8B5C: energia del primero
	ld a,040h		;8b5a   ; 0x40, para energia del primero
descansa_un_asalto_1:
	ld (061cdh),a		;8b5c   ; guarda energia del primero
	ld b,a			;8b5f   ; 0x40, para energia del primero, a B
	call pinta_energia_1		;8b60   ; la del primero, de derecha a izquierda
	ld a,(061ddh)		;8b63   ; energia del segundo
	add a,01eh		;8b66   ; energia del segundo + 0x1E
	cp 040h		;8b68   ; energia del segundo: 0x40?
	jr c,descansa_un_asalto_2		;8b6a   ; si: adelante, a 0x8B6E: energia del segundo
	ld a,040h		;8b6c   ; 0x40, para energia del segundo
descansa_un_asalto_2:
	ld (061ddh),a		;8b6e   ; guarda energia del segundo
	ld b,a			;8b71   ; 0x40, para energia del segundo, a B
	jp pinta_energia_2		;8b72   ; la del segundo
mueve_al_arbitro:		; A un lado de los dos, o a contar
	ld a,(0a40ah)		;8b75   ; que rival toca
	and a			;8b78   ; es cero? (que rival toca)
	ret z			;8b79   ; sale de mueve_al_arbitro si es cero: que rival toca
	ld a,(061e8h)		;8b7a   ; marcas del arbitro
	bit 6,a		;8b7d   ; bit 6 de marcas del arbitro?
	call nz,arbitro_se_acerca		;8b7f   ; hasta el caido
	ld a,(061e8h)		;8b82   ; marcas del arbitro
	bit 7,a		;8b85   ; bit 7 de marcas del arbitro?
	jp nz,arbitro_cuenta		;8b87   ; si: mueve el brazo a cada numero
	call donde_va_el_arbitro		;8b8a   ; en medio de los dos, y aparte
	ld a,(ix+004h)		;8b8d   ; si va primero de lado
	cp 001h		;8b90   ; si va primero de lado: 1?
	jr z,mueve_al_arbitro_7		;8b92   ; si: adelante, a 0x8BC2: Y del arbitro
	ld a,(ix+000h)		;8b94   ; X del arbitro
	cp (ix+005h)		;8b97   ; la X a la que va
	jr z,mueve_al_arbitro_3		;8b9a   ; si: adelante, a 0x8BA9: Y del arbitro
	jr c,mueve_al_arbitro_1		;8b9c   ; si: adelante, a 0x8BA2: X del arbitro
	dec a			;8b9e   ; X del arbitro - 1
	dec a			;8b9f   ; X del arbitro - 1
	jr mueve_al_arbitro_2		;8ba0   ; adelante, a 0x8BA4: X del arbitro
mueve_al_arbitro_1:
	inc a			;8ba2   ; X del arbitro + 1
	inc a			;8ba3   ; X del arbitro + 1
mueve_al_arbitro_2:
	ld (ix+000h),a		;8ba4   ; guarda X del arbitro
	jr pie_del_arbitro		;8ba7   ; un pie y otro
mueve_al_arbitro_3:
	ld a,(ix+001h)		;8ba9   ; Y del arbitro
	ld a,(ix+001h)		;8bac   ; Y del arbitro
	cp (ix+003h)		;8baf   ; la Y a la que va
	jr z,mueve_al_arbitro_6		;8bb2   ; si: adelante, a 0x8BC1: Y del arbitro
	jr c,mueve_al_arbitro_4		;8bb4   ; si: adelante, a 0x8BBA: Y del arbitro
	dec a			;8bb6   ; Y del arbitro - 1
	dec a			;8bb7   ; Y del arbitro - 1
	jr mueve_al_arbitro_5		;8bb8   ; adelante, a 0x8BBC: Y del arbitro
mueve_al_arbitro_4:
	inc a			;8bba   ; Y del arbitro + 1
	inc a			;8bbb   ; Y del arbitro + 1
mueve_al_arbitro_5:
	ld (ix+001h),a		;8bbc   ; guarda Y del arbitro
	jr pie_del_arbitro		;8bbf   ; un pie y otro
mueve_al_arbitro_6:
	ret			;8bc1   ; fin de mueve_al_arbitro
mueve_al_arbitro_7:
	ld a,(ix+001h)		;8bc2   ; Y del arbitro
	cp (ix+003h)		;8bc5   ; la Y a la que va
	jr z,mueve_al_arbitro_10		;8bc8   ; si: adelante, a 0x8BD7: X del arbitro
	jr c,mueve_al_arbitro_8		;8bca   ; si: adelante, a 0x8BD0: Y del arbitro
	dec a			;8bcc   ; Y del arbitro - 1
	dec a			;8bcd   ; Y del arbitro - 1
	jr mueve_al_arbitro_9		;8bce   ; adelante, a 0x8BD2: Y del arbitro
mueve_al_arbitro_8:
	inc a			;8bd0   ; Y del arbitro + 1
	inc a			;8bd1   ; Y del arbitro + 1
mueve_al_arbitro_9:
	ld (ix+001h),a		;8bd2   ; guarda Y del arbitro
	jr pie_del_arbitro		;8bd5   ; un pie y otro
mueve_al_arbitro_10:
	ld a,(ix+000h)		;8bd7   ; X del arbitro
	ld a,(ix+000h)		;8bda   ; X del arbitro
	cp (ix+005h)		;8bdd   ; la X a la que va
	jr z,mueve_al_arbitro_13		;8be0   ; si: adelante, a 0x8BEF: postura del arbitro
	jr c,mueve_al_arbitro_11		;8be2   ; si: adelante, a 0x8BE8: X del arbitro
	dec a			;8be4   ; X del arbitro - 1
	dec a			;8be5   ; X del arbitro - 1
	jr mueve_al_arbitro_12		;8be6   ; adelante, a 0x8BEA: X del arbitro
mueve_al_arbitro_11:
	inc a			;8be8   ; X del arbitro + 1
	inc a			;8be9   ; X del arbitro + 1
mueve_al_arbitro_12:
	ld (ix+000h),a		;8bea   ; guarda X del arbitro
	jr pie_del_arbitro		;8bed   ; un pie y otro
mueve_al_arbitro_13:
	ret			;8bef   ; fin de mueve_al_arbitro
pie_del_arbitro:		; Un pie y otro
	ld a,(ix+00fh)		;8bf0   ; postura del arbitro
	inc a			;8bf3   ; postura del arbitro + 1
	and 001h		;8bf4   ; postura del arbitro: solo los bits de 1
	ld (ix+00fh),a		;8bf6   ; guarda postura del arbitro
	ld iy,061c6h		;8bf9   ; X del primero
	jp mira_al_otro		;8bfd   ; de donde queda el otro, hacia donde mira
donde_va_el_arbitro:		; En medio de los dos, y aparte
	ld ix,061c6h		;8c00   ; X del primero
	ld iy,061d6h		;8c04   ; X del segundo
	ld a,(ix+000h)		;8c08   ; X
	cp (iy+000h)		;8c0b   ; X
	jr nc,donde_va_el_arbitro_1		;8c0e   ; no: adelante, a 0x8C18: X
	ld ix,061d6h		;8c10   ; X del segundo
	ld iy,061c6h		;8c14   ; X del primero
donde_va_el_arbitro_1:
	ld a,(ix+000h)		;8c18   ; X
	sub (iy+000h)		;8c1b   ; X
	srl a		;8c1e   ; entre 2: X
	add a,(iy+000h)		;8c20   ; X
	res 0,a		;8c23   ; quita el bit 0 de X
	ld (0a406h),a		;8c25   ; guarda X de en medio de los dos
	ld ix,061c6h		;8c28   ; X del primero
	ld iy,061d6h		;8c2c   ; X del segundo
	ld a,(ix+001h)		;8c30   ; Y
	cp (iy+001h)		;8c33   ; Y
	jr nc,donde_va_el_arbitro_2		;8c36   ; no: adelante, a 0x8C40: Y del arbitro
	ld ix,061d6h		;8c38   ; X del segundo
	ld iy,061c6h		;8c3c   ; X del primero
donde_va_el_arbitro_2:
	ld a,(ix+001h)		;8c40   ; Y del arbitro
	sub (iy+001h)		;8c43   ; Y
	srl a		;8c46   ; entre 2: Y
	add a,(iy+001h)		;8c48   ; Y
	res 0,a		;8c4b   ; quita el bit 0 de Y del arbitro
	ld (0a407h),a		;8c4d   ; guarda Y de en medio de los dos
	ld ix,061e6h		;8c50   ; X del arbitro
	ld a,(061c8h)		;8c54   ; marcas del primero
	and 003h		;8c57   ; marcas del primero: solo los bits de 3
	jr z,donde_va_el_arbitro_3		;8c59   ; si: adelante, a 0x8C79: si va primero de lado
	cp 003h		;8c5b   ; marcas del primero: 3?
	jr z,donde_va_el_arbitro_3		;8c5d   ; si: adelante, a 0x8C79: si va primero de lado
	ld a,002h		;8c5f   ; 2, para si va primero de lado
	ld (ix+004h),a		;8c61   ; guarda si va primero de lado
	ld a,(0a407h)		;8c64   ; Y de en medio de los dos
	ld (ix+003h),a		;8c67   ; guarda la Y a la que va
	ld (ix+005h),002h		;8c6a   ; la X a la que va: 2
	ld a,(0a406h)		;8c6e   ; X de en medio de los dos
	cp 015h		;8c71   ; X de en medio de los dos: 0x15?
	ret nc			;8c73   ; sale de donde_va_el_arbitro si es mayor o igual (X de en medio de los dos)
	ld (ix+005h),028h		;8c74   ; la X a la que va: 0x28
	ret			;8c78   ; fin de donde_va_el_arbitro
donde_va_el_arbitro_3:
	ld a,001h		;8c79   ; 1, para si va primero de lado
	ld (ix+004h),a		;8c7b   ; guarda si va primero de lado
	ld a,(0a406h)		;8c7e   ; X de en medio de los dos
	ld (ix+005h),a		;8c81   ; guarda la X a la que va
	ld a,(0a407h)		;8c84   ; Y de en medio de los dos
	ld (ix+003h),002h		;8c87   ; la Y a la que va: 2
	cp 015h		;8c8b   ; Y de en medio de los dos: 0x15?
	ret nc			;8c8d   ; sale de donde_va_el_arbitro si es mayor o igual (Y de en medio de los dos)
	ld (ix+003h),028h		;8c8e   ; la Y a la que va: 0x28
	ret			;8c92   ; fin de donde_va_el_arbitro
arbitro_cuenta:		; Mueve el brazo a cada numero
	ld a,(0a40dh)		;8c93   ; cuenta para mover el brazo
	inc a			;8c96   ; cuenta para mover el brazo + 1
	ld (0a40dh),a		;8c97   ; guarda cuenta para mover el brazo
	and 003h		;8c9a   ; cuenta para mover el brazo: solo los bits de 3
	ret nz			;8c9c   ; sale de arbitro_cuenta si no es cero: cuenta para mover el brazo
	ld a,(061ech)		;8c9d   ; que brazo mueve el arbitro
	inc a			;8ca0   ; que brazo mueve el arbitro + 1
	and 003h		;8ca1   ; que brazo mueve el arbitro: solo los bits de 3
	ld (061ech),a		;8ca3   ; guarda que brazo mueve el arbitro
	inc a			;8ca6   ; que brazo mueve el arbitro + 1
	inc a			;8ca7   ; que brazo mueve el arbitro + 1
	ld (061f5h),a		;8ca8   ; guarda postura del arbitro
	ret			;8cab   ; fin de arbitro_cuenta
arbitro_se_acerca:		; Hasta el caido
	ld iy,061c6h		;8cac   ; X del primero
	ld a,(061c8h)		;8cb0   ; marcas del primero
	and 0e0h		;8cb3   ; marcas del primero: solo los bits de 0xE0
	jr nz,arbitro_se_acerca_1		;8cb5   ; no: adelante, a 0x8CBB: X del arbitro
	ld iy,061d6h		;8cb7   ; X del segundo
arbitro_se_acerca_1:
	ld ix,061e6h		;8cbb   ; X del arbitro
	ld e,001h		;8cbf
	ld a,(ix+000h)		;8cc1   ; X
	sub (iy+000h)		;8cc4   ; X
	jr nc,arbitro_se_acerca_2		;8cc7   ; no: adelante, a 0x8CD1
	ld a,(iy+000h)		;8cc9   ; X
	sub (ix+000h)		;8ccc   ; X
	ld e,002h		;8ccf
arbitro_se_acerca_2:
	cp 00ah		;8cd1   ; X: 0x0A?
	jr c,arbitro_se_acerca_4		;8cd3   ; si: adelante, a 0x8CEB: Y
	ld a,e			;8cd5
	cp 001h		;8cd6   ; 1?
	jr nz,arbitro_se_acerca_3		;8cd8   ; no: adelante, a 0x8CE3: X del arbitro
	ld a,(061e6h)		;8cda   ; X del arbitro
	dec a			;8cdd   ; X del arbitro - 1
	ld (061e6h),a		;8cde   ; guarda X del arbitro
	jr arbitro_se_acerca_4		;8ce1   ; adelante, a 0x8CEB: Y
arbitro_se_acerca_3:
	ld a,(061e6h)		;8ce3   ; X del arbitro
	inc a			;8ce6   ; X del arbitro + 1
	inc a			;8ce7   ; X del arbitro + 1
	ld (061e6h),a		;8ce8   ; guarda X del arbitro
arbitro_se_acerca_4:
	ld e,001h		;8ceb
	ld a,(ix+001h)		;8ced   ; Y
	sub (iy+001h)		;8cf0   ; Y
	jr nc,arbitro_se_acerca_5		;8cf3   ; no: adelante, a 0x8CFD
	ld a,(iy+001h)		;8cf5   ; Y
	sub (ix+001h)		;8cf8   ; Y
	ld e,002h		;8cfb
arbitro_se_acerca_5:
	cp 00ah		;8cfd   ; Y: 0x0A?
	ret c			;8cff   ; sale de arbitro_se_acerca si es menor
	ld a,e			;8d00
	cp 001h		;8d01   ; 1?
	jr nz,arbitro_se_acerca_6		;8d03   ; no: adelante, a 0x8D0D: Y del arbitro
	ld a,(061e7h)		;8d05   ; Y del arbitro
	dec a			;8d08   ; Y del arbitro - 1
	ld (061e7h),a		;8d09   ; guarda Y del arbitro
	ret			;8d0c   ; fin de arbitro_se_acerca
arbitro_se_acerca_6:
	ld a,(061e7h)		;8d0d   ; Y del arbitro
	inc a			;8d10   ; Y del arbitro + 1
	inc a			;8d11   ; Y del arbitro + 1
	ld (061e7h),a		;8d12   ; guarda Y del arbitro
	ret			;8d15   ; fin de arbitro_se_acerca
pinta_la_pantalla:		; Las caras, los marcadores y los letreros
	call prepara_la_vram		;8d16   ; SCREEN 2, todo a cero
	call hueco_2		;8d19   ; un RET
	ld de,004c3h		;8d1c   ; la esquina del cuadrilatero, debajo de la ventana
	ld bc,01105h		;8d1f   ; linea 17, columna 5
	call pinta_imagen		;8d22   ; DE, la imagen
	ld bc,0170dh		;8d25   ; linea 23, columna 13
	ld de,0048eh		;8d28   ; POWER
	call pinta_imagen		;8d2b   ; DE, la imagen
	ld bc,01300h		;8d2e   ; linea 19, columna 0
	ld de,00aa9h		;8d31   ; el pecho, debajo de cada cara
	call pinta_imagen		;8d34   ; DE, la imagen
	ld bc,01100h		;8d37   ; linea 17, columna 0
	ld de,00b76h		;8d3a   ; la cara de Poli Diaz
	call pinta_imagen		;8d3d   ; DE, la imagen
	ld bc,0131bh		;8d40   ; linea 19, columna 27
	ld de,00aa9h		;8d43   ; el pecho, debajo de cada cara
	call pinta_imagen		;8d46   ; DE, la imagen
	ld bc,0111bh		;8d49
	ld de,00bdbh		;8d4c   ; la cara del sparring
	call pinta_imagen		;8d4f   ; DE, la imagen
pinta_los_letreros:		; Los de energia, caidas y tiempo
	ld bc,01600h		;8d52   ; linea 22, columna 0
	ld de,00457h		;8d55   ; PLAYER
	call pinta_imagen		;8d58   ; DE, la imagen
	ld bc,0161ch		;8d5b   ; linea 22, columna 28
	ld de,00457h		;8d5e   ; PLAYER
	call pinta_imagen		;8d61   ; DE, la imagen
	ld bc,01603h		;8d64   ; linea 22, columna 3
	ld de,00474h		;8d67   ; el 1 de PLAYER
	call pinta_imagen		;8d6a   ; DE, la imagen
	ld bc,0161fh		;8d6d   ; linea 22, columna 31
	ld de,00481h		;8d70   ; el 2
	call pinta_imagen		;8d73   ; DE, la imagen
	ld bc,01610h		;8d76   ; linea 22, columna 16
	ld de,007dfh		;8d79   ; TIME
	call pinta_imagen		;8d7c   ; DE, la imagen
	ld bc,0160ah		;8d7f   ; linea 22, columna 10
	ld de,00819h		;8d82   ; ROUND
	call pinta_imagen		;8d85   ; DE, la imagen
	ld bc,0150ah		;8d88   ; linea 21, columna 10
	ld de,007fch		;8d8b   ; KO
	call pinta_imagen		;8d8e   ; DE, la imagen
	call colores_del_marcador		;8d91   ; los 22 caracteres de las energias
	ld de,06ae1h		;8d94   ; lineas de color
	call escribe		;8d97   ; el texto DE
	ld de,0617ah		;8d9a   ; POLI
	call escribe		;8d9d   ; el texto DE
	ld de,06185h		;8da0   ; SPARR
	call escribe		;8da3   ; el texto DE
	jp hueco_2		;8da6   ; un RET
pinta_la_cara:		; La del rival A, a la derecha
	push af			;8da9   ; guarda A y banderas mientras llama a pinta_imagen
	ld de,00aa9h		;8daa   ; el pecho, debajo de cada cara
	ld bc,0131bh		;8dad   ; linea 19, columna 27
	call pinta_imagen		;8db0   ; DE, la imagen
	pop af			;8db3   ; A y banderas otra vez: la cara, por 2: una palabra
	ld bc,0111bh		;8db4
una_cara:		; La numero A
	add a,a			;8db7   ; la cara, por 2: una palabra
	ld h,000h		;8db8
	ld l,a			;8dba
	ld de,07761h		;8dbb   ; la imagen de cada uno
	add hl,de			;8dbe   ; HL + la imagen de cada uno
	ld e,(hl)			;8dbf   ; E, byte bajo de la direccion leida
	inc hl			;8dc0   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;8dc1   ; D, byte alto de la direccion leida
	jp pinta_imagen		;8dc2   ; DE, la imagen
letra_de_guardia:		; A si ataca y D si se defiende
	ld bc,01306h		;8dc5   ; linea 19
	and a			;8dc8   ; mira si A es cero
	jr z,letra_de_guardia_1		;8dc9   ; si: adelante, a 0x8DD9: A, de ataque
	ld c,019h		;8dcb   ; columna: 0x19
	ld a,(0a402h)		;8dcd   ; 1 si juegan dos
	and a			;8dd0   ; es cero? (1 si juegan dos)
	jr nz,letra_de_guardia_1		;8dd1   ; no: adelante, a 0x8DD9: A, de ataque
	ld de,00e53h		;8dd3   ; el hueco
	jp pinta_imagen		;8dd6   ; DE, la imagen
letra_de_guardia_1:
	ld a,e			;8dd9   ; en guardia o no: 1, a A
	ld de,00e39h		;8dda   ; A, de ataque
	and a			;8ddd   ; mira si A es cero
	jr z,letra_de_guardia_2		;8dde   ; si: adelante, a 0x8DE3: DE, la imagen
	ld de,00e46h		;8de0   ; D, de defensa
letra_de_guardia_2:
	jp pinta_imagen		;8de3   ; DE, la imagen
pausa_larga:		; A vueltas de copiar la memoria sobre si misma
	ld hl,00000h		;8de6
	ld de,00000h		;8de9
	ld bc,04000h		;8dec   ; 16384 bytes
	ldir		;8def   ; copia BC bytes de HL a DE
	dec a			;8df1
	jr nz,pausa_larga		;8df2   ; no: A vueltas de copiar la memoria sobre si misma
	ret			;8df4   ; fin de pausa_larga
escribe:		; El texto DE: letras y ordenes, hasta 0xFF
	ld a,(de)			;8df5   ; lee el byte que toca
	cp 0ffh		;8df6   ; es 0xFF?
	ret z			;8df8   ; sale de escribe si es igual
	cp 0feh		;8df9   ; 0xFE?
	jr nz,escribe_letras_de		;8dfb   ; no: la orden 0xFD
	inc de			;8dfd   ; DE al byte siguiente, que es el que toca
	ld a,(de)			;8dfe   ; lee el byte que toca: el color de lo que se escribe
	ld (00306h),a		;8dff   ; guarda el color de lo que se escribe
	inc de			;8e02   ; DE al byte siguiente, para la proxima
	jp escribe		;8e03   ; el texto DE
escribe_letras_de:		; La orden 0xFD: donde estan las letras
	cp 0fdh		;8e06   ; 0xFD?
	jr nz,escribe_en		;8e08   ; no: la orden 0xFC
	inc de			;8e0a   ; DE al byte siguiente, que es el que toca
	ld a,(de)			;8e0b   ; lee el byte que toca: donde estan las letras
	ld (00307h),a		;8e0c   ; guarda donde estan las letras
	inc de			;8e0f   ; DE al byte siguiente, que es el que toca
	ld a,(de)			;8e10   ; lee el byte que toca: donde estan las letras, byte alto
	ld (00308h),a		;8e11   ; guarda donde estan las letras, byte alto
	inc de			;8e14   ; DE al byte siguiente, para la proxima
	jp escribe		;8e15   ; el texto DE
escribe_en:		; La orden 0xFC: linea y columna
	cp 0fch		;8e18   ; 0xFC?
	jr nz,escribe_letra		;8e1a   ; no: una letra
	inc de			;8e1c   ; DE al byte siguiente, que es el que toca
	ld a,(de)			;8e1d   ; lee el byte que toca
	ld b,a			;8e1e   ; linea para cursor_en
	inc de			;8e1f   ; DE al byte siguiente, que es el que toca
	ld a,(de)			;8e20   ; lee el byte que toca
	ld c,a			;8e21   ; columna para cursor_en
	inc de			;8e22   ; DE al byte siguiente, para la proxima
	push de			;8e23   ; guarda DE mientras llama a cursor_en
	call cursor_en		;8e24   ; la direccion de la linea B y la columna C
	pop de			;8e27   ; DE otra vez, como en 0x8E23
	jp escribe		;8e28   ; el texto DE
escribe_letra:		; Una letra
	push de			;8e2b   ; guarda DE mientras llama a una_letra
	call una_letra		;8e2c   ; la letra A, con su color
	pop de			;8e2f   ; DE otra vez, como en 0x8E2B
	inc de			;8e30   ; DE al byte siguiente, para la proxima
	jp escribe		;8e31   ; el texto DE
cartel_del_combate:		; Que titulo se disputa, y la ficha de los dos
	call pinta_el_tablero		;8e34   ; A la altura que lleve
	ld a,(0a40ah)		;8e37   ; que rival toca
	add a,a			;8e3a   ; x 2: que rival toca
	ld h,000h		;8e3b
	ld l,a			;8e3d   ; que rival toca + que rival toca, a L
	push hl			;8e3e   ; guarda HL mientras llama a escribe y espera_una_tecla
	ld bc,06b0fh		;8e3f
	add hl,bc			;8e42   ; HL + el texto de cada combate
	ld e,(hl)			;8e43   ; E, byte bajo: el texto DE
	inc hl			;8e44   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;8e45   ; D, byte alto: el texto DE
	call escribe		;8e46   ; el texto DE
	call espera_una_tecla		;8e49   ; que se suelten todas y se pulse una
	ld a,010h		;8e4c   ; quien es: 0x10
	call ficha_de_boxeador		;8e4e   ; la cara y el historial del numero A
	pop hl			;8e51   ; HL otra vez, como en 0x8E3E
	ld bc,06b03h		;8e52
	add hl,bc			;8e55   ; HL + que dos caras salen
	ld a,(hl)			;8e56   ; lee el byte que toca
	inc hl			;8e57   ; HL al byte siguiente, para la proxima
	push hl			;8e58   ; guarda HL mientras llama a ficha_de_boxeador
	call ficha_de_boxeador		;8e59   ; la cara y el historial del numero A
	pop hl			;8e5c   ; HL otra vez, como en 0x8E58
	ld a,(hl)			;8e5d   ; lee el byte que toca: la cara y el historial del numero A
	jp ficha_de_boxeador		;8e5e   ; la cara y el historial del numero A
ficha_de_boxeador:		; La cara y el historial del numero A
	push af			;8e61   ; guarda A y banderas mientras llama a pinta_el_tablero
	ld a,(0a40ah)		;8e62   ; que rival toca
	and a			;8e65   ; es cero? (que rival toca)
	jp z,sin_ficha		;8e66   ; si: con el sparring no hay
	call pinta_el_tablero		;8e69   ; A la altura que lleve
	pop af			;8e6c   ; A y banderas otra vez, como en 0x8E61
	cp 010h		;8e6d   ; 0x10?
	jr z,ficha_del_arbitro		;8e6f   ; si: uno de cuatro al azar
	push af			;8e71   ; guarda A y banderas mientras llama a una_cara
	ld bc,00205h		;8e72   ; linea 2, columna 5
	call una_cara		;8e75   ; la numero A
	pop af			;8e78   ; A y banderas otra vez: que rival toca
	push af			;8e79   ; guarda A y banderas: hace falta para otra cosa (que rival toca)
	cp 007h		;8e7a   ; 7?
	jr nz,ficha_de_boxeador_4		;8e7c   ; no: adelante, a 0x8EB7
	ld a,(0a40ah)		;8e7e   ; que rival toca
	dec a			;8e81   ; que rival toca - 1
	ld h,000h		;8e82
	ld l,a			;8e84   ; que rival toca, a L
	ld de,06f38h		;8e85   ; cuantos lleva antes de cada uno
	add hl,de			;8e88   ; HL + cuantos lleva antes de cada uno
	ld a,(hl)			;8e89   ; lee el byte que toca
	ld hl,06f08h		;8e8a
	cp 006h		;8e8d   ; cuantos lleva antes de cada uno: 6?
	jr z,ficha_de_boxeador_1		;8e8f   ; si: adelante, a 0x8E9A
	cp 01eh		;8e91   ; cuantos lleva antes de cada uno: 0x1E?
	jr nz,ficha_de_boxeador_3		;8e93   ; no: adelante, a 0x8EA8
	ld de,03330h		;8e95
	jr ficha_de_boxeador_2		;8e98   ; adelante, a 0x8E9D
ficha_de_boxeador_1:
	ld de,02036h		;8e9a
ficha_de_boxeador_2:
	ld (hl),d			;8e9d
	inc hl			;8e9e   ; HL al byte siguiente, que es el que toca
	ld (hl),e			;8e9f
	ld hl,06f17h		;8ea0
	ld (hl),d			;8ea3
	inc hl			;8ea4   ; HL al byte siguiente, que es el que toca
	ld (hl),e			;8ea5
	jr ficha_de_boxeador_4		;8ea6   ; adelante, a 0x8EB7
ficha_de_boxeador_3:
	ld (hl),032h		;8ea8
	inc hl			;8eaa   ; HL al byte siguiente, que es el que toca
	add a,01ch		;8eab   ; cuantos lleva antes de cada uno + 0x1C
	ld (hl),a			;8ead   ; lo guarda donde apunta HL
	ld hl,06f17h		;8eae
	ld (hl),032h		;8eb1
	inc hl			;8eb3   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;8eb4   ; lo guarda donde apunta HL
	sub 01ch		;8eb5   ; cuantos lleva antes de cada uno - 0x1C
ficha_de_boxeador_4:
	pop af			;8eb7   ; A y banderas otra vez, como en 0x8E79
	add a,a			;8eb8   ; x 2: A y banderas otra vez, como
	ld h,000h		;8eb9
	ld l,a			;8ebb
	ld bc,06d01h		;8ebc
	add hl,bc			;8ebf   ; HL + el texto de cada uno
	ld e,(hl)			;8ec0   ; E, byte bajo: el texto DE
	inc hl			;8ec1   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;8ec2   ; D, byte alto: el texto DE
	call escribe		;8ec3   ; el texto DE
	cp 007h		;8ec6   ; 7?
	jr nz,ficha_de_boxeador_5		;8ec8   ; no: adelante, a 0x8ECA: que se suelten todas y se pulse
ficha_de_boxeador_5:
	jp espera_una_tecla		;8eca   ; que se suelten todas y se pulse una
sin_ficha:		; Con el sparring no hay
	pop af			;8ecd   ; saca A y banderas, que se guardo antes de llegar aqui
	ret			;8ece   ; fin de sin_ficha
ficha_del_arbitro:		; Uno de cuatro al azar; en Espania, siempre el mismo
	ld a,(0a40ah)		;8ecf   ; que rival toca
	ld de,06f3dh		;8ed2   ; ARBITRO
	cp 001h		;8ed5   ; que rival toca: Hernando?
	jr z,ficha_del_arbitro_1		;8ed7   ; si: adelante, a 0x8EE8: el texto DE
	call azar		;8ed9   ; con el registro R y lo que haya en la memoria
	and 006h		;8edc   ; un numero al azar: solo los bits de 6
	ld h,000h		;8ede
	ld l,a			;8ee0   ; un numero al azar, a L
	ld bc,06f7bh		;8ee1
	add hl,bc			;8ee4   ; HL + el texto de los cuatro
	ld e,(hl)			;8ee5   ; E, byte bajo: el texto DE
	inc hl			;8ee6   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;8ee7   ; D, byte alto: el texto DE
ficha_del_arbitro_1:
	call escribe		;8ee8   ; el texto DE
	jp espera_una_tecla		;8eeb   ; que se suelten todas y se pulse una
pantalla_de_menus:		; La musica, el tablero y el menu
	call musica_del_menu		;8eee   ; las tres voces de la musica
	ld a,001h		;8ef1   ; 1, para que asalto es
	ld (0a404h),a		;8ef3   ; guarda que asalto es
	call pinta_los_letreros		;8ef6   ; los de energia, caidas y tiempo
	ld a,001h		;8ef9   ; de quien: 1
	call icono_del_que_cuenta		;8efb   ; encendido uno y apagado el otro
	call pinta_las_cuerdas		;8efe   ; las de delante, a los dos lados
	call pinta_el_fondo		;8f01   ; la grada y los veinte del publico
	call hueco_1		;8f04   ; un RET
	call baja_el_tablero		;8f07   ; con sus rebotes
menu_otra_vez:		; Quien es el rival, y el cartel
	call pinta_el_tablero		;8f0a   ; A la altura que lleve
	call escribe_el_menu		;8f0d   ; las seis opciones
	call espera_que_suelten		;8f10   ; todas
	ld hl,(0a40bh)		;8f13   ; los mandos que habia
	ld (077f3h),hl		;8f16   ; lo escribe dentro de la instruccion de 0x77F2
	ld a,(0a402h)		;8f19   ; 1 si juegan dos
	inc a			;8f1c   ; 1 si juegan dos + 1
	and 001h		;8f1d   ; 1 si juegan dos: solo los bits de 1
	ld (0a402h),a		;8f1f   ; guarda 1 si juegan dos
	call uno_o_dos		;8f22   ; UN JUGADOR o DOS JUGADORES
	call silencio		;8f25   ; las tres voces, a nada
	ld a,(0a402h)		;8f28   ; 1 si juegan dos
	cp 001h		;8f2b   ; 1 si juegan dos: 1?
	jr z,menu_otra_vez_1		;8f2d   ; si: adelante, a 0x8F4B: 1 si juegan dos
	ld a,(0a40ah)		;8f2f   ; que rival toca
	ld c,a			;8f32   ; que rival toca, a C
	add a,a			;8f33   ; x 4: que rival toca
	add a,a			;8f34   ; x 4: que rival toca
	add a,c			;8f35   ; que rival toca + que rival + que rival + que rival toca
	ld h,000h		;8f36
	ld l,a			;8f38   ; que rival toca + que rival + + que rival toca, a L
	ld bc,06ae5h		;8f39
	add hl,bc			;8f3c   ; HL + los seis rivales, de cinco letras
	ld de,0618ah		;8f3d   ; el nombre del segundo
	ld bc,00005h		;8f40   ; 5 bytes
	ldir		;8f43   ; copia BC bytes de HL a DE en: el nombre del segundo
	ld de,06185h		;8f45   ; SPARR
	call escribe		;8f48   ; el texto DE
menu_otra_vez_1:
	ld a,(0a402h)		;8f4b   ; 1 si juegan dos
	cp 001h		;8f4e   ; 1 si juegan dos: 1?
	jr z,al_cuadrilatero		;8f50   ; si: quita el tablero y empieza
	call cartel_del_combate		;8f52   ; que titulo se disputa, y la ficha de los dos
al_cuadrilatero:		; Quita el tablero y empieza
	call sube_el_tablero		;8f55   ; hasta quitarlo
	call colores_otra_vez		;8f58   ; los de la ventana
	call ventana_a_la_pantalla		;8f5b   ; de la memoria a la VRAM, 32 por 17 caracteres
	ld bc,01300h		;8f5e   ; linea 19, columna 0
	ld de,00aa9h		;8f61   ; el pecho, debajo de cada cara
	call pinta_imagen		;8f64   ; DE, la imagen
	ld bc,01100h		;8f67   ; linea 17, columna 0
	ld de,00b76h		;8f6a   ; la cara de Poli Diaz
	call pinta_imagen		;8f6d   ; DE, la imagen
	ld a,(0a40ah)		;8f70   ; que rival toca
	call pinta_la_cara		;8f73   ; la del rival A, a la derecha
	jp empieza_el_combate		;8f76   ; los marcadores, los puntos y la campana
escribe_el_menu:		; Las seis opciones
	ld de,06448h		;8f79   ; 1
	jp escribe		;8f7c   ; el texto DE
escribe_las_teclas:		; PAUSA, FUEGO, ARRIBA...
	ld de,064beh		;8f7f   ; PAUSA
	jp escribe		;8f82   ; el texto DE
espera_un_poco:		; Una cuenta de 65.536
	ld bc,00000h		;8f85
espera_un_poco_1:
	dec bc			;8f88   ; BC, una vuelta menos
	ld a,b			;8f89   ; queda algo en BC?
	or c			;8f8a   ; cero si los dos bytes de BC lo son
	jr nz,espera_un_poco_1		;8f8b   ; no: atras, a 0x8F88
	ret			;8f8d   ; fin de espera_un_poco
menu_cambia_rival:		; Calla la musica y cambia
	call silencio		;8f8e   ; las tres voces, a nada
uno_o_dos:		; UN JUGADOR o DOS JUGADORES
	ld a,(0a402h)		;8f91   ; 1 si juegan dos
	inc a			;8f94   ; 1 si juegan dos + 1
	and 001h		;8f95   ; 1 si juegan dos: solo los bits de 1
	ld (0a402h),a		;8f97   ; guarda 1 si juegan dos
	jr z,un_jugador		;8f9a   ; si: su letrero
	ld de,063bdh		;8f9c   ; DOS JUGADORES
uno_o_dos_1:
	call escribe		;8f9f   ; el texto DE
	call espera_un_poco		;8fa2   ; una cuenta de 65
	ld a,(0a402h)		;8fa5   ; 1 si juegan dos
	and a			;8fa8   ; es cero? (1 si juegan dos)
	jp nz,dos_jugadores		;8fa9   ; no: el rival lleva teclas
	call truco_yhl		;8fac   ; TRUCO: con Y, H y L a la vez, el rival es Whitaker
	jr nz,uno_o_dos_2		;8faf   ; no: adelante, a 0x8FB9: que rival toca
	ld a,005h		;8fb1   ; 5, para que rival toca
	ld (0a40ah),a		;8fb3   ; guarda que rival toca
	call ficha_del_rival		;8fb6   ; DE, la del numero 0xA40A
uno_o_dos_2:
	ld a,(0a40ah)		;8fb9   ; que rival toca
	ld c,a			;8fbc   ; que rival toca, a C
	add a,a			;8fbd   ; x 4: que rival toca
	add a,a			;8fbe   ; x 4: que rival toca
	add a,c			;8fbf   ; que rival toca + que rival + que rival + que rival toca
	ld h,000h		;8fc0
	ld l,a			;8fc2   ; que rival toca + que rival + + que rival toca, a L
	ld bc,06ae5h		;8fc3
	add hl,bc			;8fc6   ; HL + los seis rivales, de cinco letras
	ld de,0618ah		;8fc7   ; el nombre del segundo
	ld bc,00005h		;8fca   ; 5 bytes
	ldir		;8fcd   ; copia BC bytes de HL a DE en: el nombre del segundo
	ld de,06185h		;8fcf   ; SPARR
	call escribe		;8fd2   ; el texto DE
	ld a,(0a40ah)		;8fd5   ; que rival toca
	add a,a			;8fd8   ; x 2: que rival toca
	ld h,000h		;8fd9
	ld l,a			;8fdb   ; que rival toca + que rival toca, a L
	ld bc,07755h		;8fdc
	add hl,bc			;8fdf   ; HL + los mandos de cada rival
	ld e,(hl)			;8fe0   ; E, byte bajo: los mandos que habia
	inc hl			;8fe1   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;8fe2   ; D, byte alto: los mandos que habia
	ld hl,(077f3h)		;8fe3
	ld (0a40bh),hl		;8fe6   ; guarda los mandos que habia
	ld (077f3h),de		;8fe9   ; lo escribe dentro de la instruccion de 0x77F2
uno_o_dos_3:
	ld a,(0a40ah)		;8fed   ; que rival toca
	ld bc,0111bh		;8ff0
	call una_cara		;8ff3   ; la numero A
	jp menu		;8ff6   ; las teclas del 1 al 5, y la musica mientras
un_jugador:		; Su letrero
	ld de,063aah		;8ff9   ; UN JUGADOR
	jr uno_o_dos_1		;8ffc   ; atras, a 0x8F9F: el texto DE
dos_jugadores:		; El rival lleva teclas
	ld hl,(0a40bh)		;8ffe   ; los mandos que habia
	ld (077f3h),hl		;9001   ; lo escribe dentro de la instruccion de 0x77F2
	jr uno_o_dos_3		;9004   ; atras, a 0x8FED: que rival toca
truco_yhl:		; Z con Y, H y L pulsadas a la vez
	ld a,005h		;9006   ; la fila 5
	out (0aah),a		;9008
	in a,(0a9h)		;900a
	bit 6,a		;900c   ; la Y
	ret nz			;900e   ; sale de truco_yhl si no es cero: la Y
	ld a,003h		;900f   ; la fila 3
	out (0aah),a		;9011
	in a,(0a9h)		;9013   ; lee la fila
	bit 5,a		;9015   ; la H
	ret nz			;9017   ; sale de truco_yhl si no es cero: lee la fila
	ld a,004h		;9018   ; la fila 4
	out (0aah),a		;901a
	in a,(0a9h)		;901c
	bit 1,a		;901e   ; la L
	ret			;9020   ; fin de truco_yhl
truco_dagon:		; Z con D, A, G, O y N pulsadas a la vez
	ld a,002h		;9021   ; la fila 2
	out (0aah),a		;9023
	in a,(0a9h)		;9025
	bit 6,a		;9027   ; la A
	ret nz			;9029   ; sale de truco_dagon si no es cero: la A
	ld a,003h		;902a   ; la fila 3
	out (0aah),a		;902c
	in a,(0a9h)		;902e
	bit 1,a		;9030   ; la D
	ret nz			;9032   ; sale de truco_dagon si no es cero: la D
	bit 4,a		;9033   ; la G
	ret nz			;9035   ; sale de truco_dagon si no es cero: la G
	ld a,004h		;9036   ; la fila 4
	out (0aah),a		;9038
	in a,(0a9h)		;903a
	bit 4,a		;903c   ; la O
	ret nz			;903e   ; sale de truco_dagon si no es cero: la O
	bit 3,a		;903f   ; la N
	ret			;9041   ; fin de truco_dagon
raya_del_tablero:		; Una linea de 24 dibujos
	ld hl,05271h		;9042   ; el dibujo: 0x5271
	push de			;9045   ; guarda DE mientras llama a un_dibujo_de_8
	call un_dibujo_de_8		;9046   ; el caracter HL
	pop de			;9049   ; DE otra vez: 23 vueltas
	ld b,017h		;904a   ; 23 vueltas
raya_del_tablero_1:
	ld hl,05251h		;904c   ; el dibujo: 0x5251
	inc de			;904f   ; DE al byte siguiente, para la proxima
	push de			;9050   ; guarda DE mientras llama a un_dibujo_de_8
	push bc			;9051   ; guarda BC mientras llama a un_dibujo_de_8
	call un_dibujo_de_8		;9052   ; el caracter HL
	pop bc			;9055   ; BC otra vez, como en 0x9051
	pop de			;9056   ; DE otra vez, como en 0x9050
	djnz raya_del_tablero_1		;9057   ; repite desde 0x904C, 23 vueltas: el caracter HL
	ld hl,05269h		;9059   ; el dibujo: 0x5269
	jp un_dibujo_de_8		;905c   ; el caracter HL
suelto_apunta_asalto:		; Escribiria una linea de puntos; nadie lo llama
	push bc			;905f   ; guarda BC mientras llama a escribe
	push hl			;9060   ; guarda HL mientras llama a escribe
	ld de,065b7h		;9061   ; lineas de color
	call escribe		;9064   ; el texto DE
	pop hl			;9067   ; HL otra vez, como en 0x9060
	pop bc			;9068   ; BC otra vez, como en 0x905F
suelto_apunta_asalto_1:
	push bc			;9069   ; guarda BC mientras llama a una_letra
	xor a			;906a   ; A a cero, para la letra A, con su color
	rld		;906b
	push hl			;906d   ; guarda HL mientras llama a una_letra
	push af			;906e   ; guarda A y banderas mientras llama a una_letra
	add a,030h		;906f   ; A + 0x30
	call una_letra		;9071   ; la letra A, con su color
	pop af			;9074   ; A y banderas otra vez, como en 0x906E
	pop hl			;9075   ; HL otra vez, como en 0x906D
	rld		;9076
	push hl			;9078   ; guarda HL mientras llama a una_letra
	push af			;9079   ; guarda A y banderas mientras llama a una_letra
	add a,030h		;907a   ; A + 0x30
	call una_letra		;907c   ; la letra A, con su color
	pop af			;907f   ; A y banderas otra vez, como en 0x9079
	pop hl			;9080   ; HL otra vez, como en 0x9078
	pop bc			;9081   ; BC otra vez, como en 0x9069
	rld		;9082
	inc hl			;9084   ; HL al byte siguiente, para la proxima
	djnz suelto_apunta_asalto_1		;9085   ; repite desde 0x9069, B vueltas
	ret			;9087   ; fin de suelto_apunta_asalto
puntua_el_asalto:		; Diez al mejor y nueve al otro
	ld a,(0a40fh)		;9088   ; caidas del primero en el asalto
	ld hl,0a410h		;908b   ; caidas del segundo en el asalto
	sub (hl)			;908e   ; caidas del primero en el asalto - caidas del segundo en el asalto
	jr z,a_igual_caidas		;908f   ; si: deciden los golpes que han llegado
	ld hl,(00309h)		;9091   ; donde se apunta el asalto en la tabla de puntos
	jr c,puntua_el_asalto_1		;9094   ; si: adelante, a 0x909D
	ld (hl),009h		;9096   ; 9, en donde se apunta el asalto en la tabla de puntos
	inc hl			;9098   ; HL al byte siguiente de donde se apunta el asalto en la tabla
	ld (hl),010h		;9099   ; 0x10, en donde se apunta el asalto en la tabla de puntos
	jr siguiente_asalto		;909b   ; Y si era el ultimo, a los puntos
puntua_el_asalto_1:
	ld (hl),010h		;909d   ; 0x10, en donde se apunta el asalto en la tabla de puntos
	inc hl			;909f   ; HL al byte siguiente de donde se apunta el asalto en la tabla
	ld (hl),009h		;90a0   ; 9, en donde se apunta el asalto en la tabla de puntos
	jr siguiente_asalto		;90a2   ; Y si era el ultimo, a los puntos
a_igual_caidas:		; Deciden los golpes que han llegado
	ld a,(0a40eh)		;90a4   ; golpes del primero en el asalto
	ld hl,0a411h		;90a7   ; golpes del segundo en el asalto
	sub (hl)			;90aa   ; golpes del primero en el asalto - golpes del segundo en el asalto
	jr z,asalto_nulo		;90ab   ; si: diez a cada uno
	ld hl,(00309h)		;90ad   ; donde se apunta el asalto en la tabla de puntos
	jr nc,a_igual_caidas_1		;90b0   ; no: adelante, a 0x90B9
	ld (hl),009h		;90b2   ; 9, en donde se apunta el asalto en la tabla de puntos
	inc hl			;90b4   ; HL al byte siguiente de donde se apunta el asalto en la tabla
	ld (hl),010h		;90b5   ; 0x10, en donde se apunta el asalto en la tabla de puntos
	jr siguiente_asalto		;90b7   ; Y si era el ultimo, a los puntos
a_igual_caidas_1:
	ld (hl),010h		;90b9   ; 0x10, en donde se apunta el asalto en la tabla de puntos
	inc hl			;90bb   ; HL al byte siguiente de donde se apunta el asalto en la tabla
	ld (hl),009h		;90bc   ; 9, en donde se apunta el asalto en la tabla de puntos
	jr siguiente_asalto		;90be   ; Y si era el ultimo, a los puntos
asalto_nulo:		; Diez a cada uno
	ld hl,(00309h)		;90c0   ; donde se apunta el asalto en la tabla de puntos
	ld (hl),010h		;90c3   ; 0x10, en donde se apunta el asalto en la tabla de puntos
	inc hl			;90c5   ; HL al byte siguiente de donde se apunta el asalto en la tabla
	ld (hl),010h		;90c6   ; 0x10, en donde se apunta el asalto en la tabla de puntos
siguiente_asalto:		; Y si era el ultimo, a los puntos
	ld hl,00309h		;90c8   ; donde se apunta el asalto en la tabla de puntos
	inc (hl)			;90cb   ; donde se apunta el asalto en la tabla de puntos + 1
	inc (hl)			;90cc   ; donde se apunta el asalto en la tabla de puntos + 1
	ld a,(0a404h)		;90cd   ; que asalto es
	cp 003h		;90d0   ; el numero se escribe aqui desde 0x9B49
	jp z,a_los_puntos		;90d2   ; si: se han acabado los asaltos
	call hueco_1		;90d5   ; un RET
	call baja_el_tablero		;90d8   ; con sus rebotes
	ld de,07047h		;90db   ; SIGUIENTE ASALTO
dibuja_todo:		; Un cuadro entero: mover, desplazar, pintar y volcar
	call escribe		;90de   ; el texto DE
pinta_cuadro:		; La ventana, los personajes y la pantalla
	call espera_una_tecla		;90e1   ; que se suelten todas y se pulse una
	call sube_el_tablero		;90e4   ; hasta quitarlo
	call colores_otra_vez		;90e7   ; los de la ventana
	jp ventana_a_la_pantalla		;90ea   ; de la memoria a la VRAM, 32 por 17 caracteres
despues_del_combate:		; El rival siguiente, o a empezar
	ld a,(00316h)		;90ed   ; sin la clave acertada, se queda aqui para siempre
	cp 07eh		;90f0   ; 0x7E si se ha acertado la clave: 0x7E?
	jr nz,despues_del_combate		;90f2   ; no: el rival siguiente, o a empezar
	ld a,(0a402h)		;90f4   ; 1 si juegan dos
	and a			;90f7   ; es cero? (1 si juegan dos)
	jp nz,otra_vez		;90f8   ; no: el cuadrilatero, el publico y los menus
	ld a,(0a418h)		;90fb   ; quien ha ganado
	cp 001h		;90fe   ; quien ha ganado: el segundo?
	jr nz,vuelve_al_sparring		;9100   ; no: has perdido
	ld a,(0a40ah)		;9102   ; que rival toca
	inc a			;9105   ; que rival toca + 1
	ld (0a40ah),a		;9106   ; guarda que rival toca
	cp 006h		;9109   ; que rival toca: ya no quedan?
	jr z,campeon_del_mundo		;910b   ; si: el mensaje del final
nombre_del_rival:		; En el marcador
	ld a,(0a40ah)		;910d   ; que rival toca
	ld c,a			;9110   ; que rival toca, a C
	add a,a			;9111   ; x 4: que rival toca
	add a,a			;9112   ; x 4: que rival toca
	add a,c			;9113   ; que rival toca + que rival + que rival + que rival toca
	ld h,000h		;9114
	ld l,a			;9116   ; que rival toca + que rival + + que rival toca, a L
	ld bc,06ae5h		;9117
	add hl,bc			;911a   ; HL + los seis rivales, de cinco letras
	ld de,0618ah		;911b   ; el nombre del segundo
	ld bc,00005h		;911e   ; 5 bytes
	ldir		;9121   ; copia BC bytes de HL a DE en: el nombre del segundo
	ld de,06185h		;9123   ; SPARR
	call escribe		;9126   ; el texto DE
	ld a,(0a40ah)		;9129   ; que rival toca
	call pinta_la_cara		;912c   ; la del rival A, a la derecha
	jp otra_vez		;912f   ; el cuadrilatero, el publico y los menus
vuelve_al_sparring:		; Has perdido
	xor a			;9132   ; A a cero, para que rival toca
	ld (0a40ah),a		;9133   ; guarda que rival toca
	jr nombre_del_rival		;9136   ; en el marcador
campeon_del_mundo:		; El mensaje del final
	call hueco_1		;9138   ; un RET
	call baja_el_tablero		;913b   ; con sus rebotes
	ld de,06a3ah		;913e   ; MUY BIEN HECHO
	call escribe		;9141   ; el texto DE
	call espera_una_tecla		;9144   ; que se suelten todas y se pulse una
	call sube_el_tablero		;9147   ; hasta quitarlo
	call colores_otra_vez		;914a   ; los de la ventana
	xor a			;914d   ; A a cero, para que rival toca
	ld (0a40ah),a		;914e   ; guarda que rival toca
	jp nombre_del_rival		;9151   ; en el marcador
baja_el_tablero:		; Con sus rebotes: es el que cuelga del techo
	xor a			;9154   ; A a cero, y sin acarreo
	ld (08313h),a		;9155   ; lo escribe dentro de la instruccion de 0x8313
	ld (0a409h),a		;9158   ; guarda hasta donde ha bajado el tablero
	ld hl,0627dh		;915b   ; los pasos
	ld b,01fh		;915e   ; 31 vueltas
mueve_el_tablero:		; La lista HL, de B pasos
	ld a,(0a409h)		;9160   ; hasta donde ha bajado el tablero
	add a,(hl)			;9163   ; hasta donde ha bajado el tablero + .
	ld (0a409h),a		;9164   ; guarda hasta donde ha bajado el tablero
	dec hl			;9167   ; HL, al byte de antes
	ld a,(hl)			;9168   ; lee los pasos
	inc hl			;9169   ; HL al byte siguiente de los pasos
	cp 001h		;916a   ; 1?
	jr nz,mueve_el_tablero_1		;916c   ; no: adelante, a 0x917D: lo que habia detras del tablero
	ld a,(hl)			;916e   ; lee los pasos
	cp 0ffh		;916f   ; es 0xFF?
	jr nz,mueve_el_tablero_1		;9171   ; no: adelante, a 0x917D: lo que habia detras del tablero
	push hl			;9173   ; guarda HL mientras llama a efecto_libre
	push bc			;9174   ; guarda BC mientras llama a efecto_libre
	ld hl,08216h		;9175   ; el golpe que llega, y el tablero
	call efecto_libre		;9178   ; en el primer canal callado
	pop bc			;917b   ; BC otra vez, como en 0x9174
	pop hl			;917c   ; HL otra vez: lo que habia detras del tablero
mueve_el_tablero_1:
	inc hl			;917d   ; HL al byte siguiente, para la proxima
	push hl			;917e   ; guarda HL mientras llama a deja_ver_una_linea y pinta_el_tablero
	push bc			;917f   ; guarda BC mientras llama a deja_ver_una_linea y pinta_el_tablero
	call deja_ver_una_linea		;9180   ; lo que habia detras del tablero
	call pinta_el_tablero		;9183   ; A la altura que lleve
	pop bc			;9186   ; BC otra vez, como en 0x917F
	pop hl			;9187   ; HL otra vez, como en 0x917E
	djnz mueve_el_tablero		;9188   ; repite desde 0x9160, 31 vueltas: hasta donde ha bajado el tablero
	ret			;918a   ; fin de mueve_el_tablero
sube_el_tablero:		; Hasta quitarlo
	ld hl,0629dh		;918b   ; los pasos: 0x629D
	ld b,00eh		;918e   ; 14 vueltas
	call mueve_el_tablero		;9190   ; la lista HL, de B pasos
	ld a,0c9h		;9193   ; 0xC9, para lo escribe dentro de la instruccion de 0x8313
	ld (08313h),a		;9195   ; lo escribe dentro de la instruccion de 0x8313
	ret			;9198   ; fin de sube_el_tablero
tabla_de_puntos:		; Asalto a asalto
	ld a,(090d1h)		;9199   ; cuantos asaltos son
	ld b,a			;919c   ; cuantos asaltos son, a B
	ld hl,061aeh		;919d   ; linea y columna de cada asalto
	ld de,06192h		;91a0   ; los puntos de cada asalto
tabla_de_puntos_1:
	push bc			;91a3   ; guarda BC mientras llama a cursor_en y dos_cifras
	ld b,(hl)			;91a4   ; B, de linea y columna de cada asalto
	inc hl			;91a5   ; HL al byte siguiente de linea y columna de cada asalto
	ld c,(hl)			;91a6   ; C, de linea y columna de cada asalto
	inc hl			;91a7   ; HL al byte siguiente de linea y columna de cada asalto
	push hl			;91a8   ; guarda HL mientras llama a cursor_en y dos_cifras
	push de			;91a9   ; guarda DE, que saldra en HL
	call cursor_en		;91aa   ; la direccion de la linea B y la columna C
	pop hl			;91ad   ; HL, con lo que habia en DE
	push hl			;91ae   ; guarda HL mientras llama a dos_cifras y una_letra
	call dos_cifras		;91af   ; lo mismo, con las letras pequenias
	ld a,02fh		;91b2   ; la letra: 0x2F
	call una_letra		;91b4   ; la letra A, con su color
	pop hl			;91b7   ; HL otra vez: lo mismo, con las letras pequenias
	inc hl			;91b8   ; HL al byte siguiente, para la proxima
	push hl			;91b9   ; guarda HL, que saldra en DE
	call dos_cifras		;91ba   ; lo mismo, con las letras pequenias
	pop de			;91bd   ; DE, con lo que habia en HL
	inc de			;91be   ; DE al byte siguiente, para la proxima
	pop hl			;91bf   ; HL otra vez: Y EL GANADOR ES
	pop bc			;91c0   ; BC otra vez: Y EL GANADOR ES
	djnz tabla_de_puntos_1		;91c1   ; repite desde 0x91A3, B vueltas
	ld de,06a09h		;91c3   ; Y EL GANADOR ES
	ld a,(0a40ah)		;91c6   ; que rival toca
	and a			;91c9   ; es cero? (que rival toca)
	jr nz,tabla_de_puntos_2		;91ca   ; no: adelante, a 0x91CF: el texto DE
	ld de,06a22h		;91cc   ; CON LO QUE
tabla_de_puntos_2:
	jp escribe		;91cf   ; el texto DE
suma_los_puntos:		; 1 si gana el primero, 2 el otro, 0 empate
	ld hl,06192h		;91d2   ; los puntos de cada asalto
	ld b,00ch		;91d5   ; 12 vueltas
	ld de,00000h		;91d7
suma_los_puntos_1:
	ld a,e			;91da
	add a,(hl)			;91db   ; A + los puntos de cada asalto
	ld e,a			;91dc
	inc hl			;91dd   ; HL al byte siguiente de los puntos de cada asalto
	ld a,d			;91de
	add a,(hl)			;91df   ; A + los puntos de cada asalto
	ld d,a			;91e0
	inc hl			;91e1   ; HL al byte siguiente de los puntos de cada asalto
	djnz suma_los_puntos_1		;91e2   ; repite desde 0x91DA, 12 vueltas
	ld a,e			;91e4
	cp d			;91e5
	jr z,suma_los_puntos_3		;91e6   ; si: adelante, a 0x91F0
	jr c,suma_los_puntos_2		;91e8   ; si: adelante, a 0x91ED
	ld a,001h		;91ea
	ret			;91ec   ; fin de suma_los_puntos
suma_los_puntos_2:
	ld a,002h		;91ed
	ret			;91ef   ; fin de suma_los_puntos
suma_los_puntos_3:
	xor a			;91f0   ; A a cero y Z
	ret			;91f1   ; sale con A a cero y Z de suma_los_puntos
la_chica_del_cartel:		; Cruza el cuadrilatero con el numero del asalto
	ld hl,07719h		;91f2   ; cuatro listas, la misma
	ld (061f3h),hl		;91f5   ; guarda las figuras del tercero
	ld hl,(061e6h)		;91f8   ; X del arbitro
	push hl			;91fb   ; guarda HL mientras llama a pinta_el_combate y ventana_a_la_pantalla
	ld b,00fh		;91fc   ; 15 vueltas
la_chica_del_cartel_1:
	ld ix,061e6h		;91fe   ; X del arbitro
	inc (ix+000h)		;9202   ; X de la chica, uno mas
	dec (ix+001h)		;9205   ; Y de la chica, uno menos
	ld a,(ix+00fh)		;9208   ; postura de la chica
	inc a			;920b   ; postura de la chica + 1
	and 003h		;920c   ; postura de la chica: solo los bits de 3
	ld (ix+00fh),a		;920e   ; guarda postura de la chica
	push bc			;9211   ; guarda BC mientras llama a pinta_el_combate y ventana_a_la_pantalla
	call pinta_el_combate		;9212   ; los tres, de atras adelante
	call ventana_a_la_pantalla		;9215   ; de la memoria a la VRAM, 32 por 17 caracteres
	call borra_lo_pintado		;9218   ; devuelve el fondo que habia debajo
	pop bc			;921b   ; BC otra vez: postura del arbitro
	djnz la_chica_del_cartel_1		;921c   ; repite desde 0x91FE, 15 vueltas: X del arbitro
	ld a,004h		;921e   ; 4, para postura del arbitro
	ld (061f5h),a		;9220   ; guarda postura del arbitro
	call pinta_el_combate		;9223   ; los tres, de atras adelante
	call ventana_a_la_pantalla		;9226   ; de la memoria a la VRAM, 32 por 17 caracteres
	ld a,046h		;9229   ; 0x46, para el color de lo que se escribe
	ld (00306h),a		;922b   ; guarda el color de lo que se escribe
	ld bc,0040dh		;922e   ; linea 4, columna 13
	call cursor_en		;9231   ; la direccion de la linea B y la columna C
	ld a,001h		;9234   ; 1, para si las cifras van sin color
	ld (0a41ah),a		;9236   ; guarda si las cifras van sin color
	ld hl,0a404h		;9239   ; que asalto es
	xor a			;923c   ; A a cero, y sin acarreo
	ld a,(hl)			;923d   ; lee que asalto es
	inc a			;923e   ; que asalto es + 1
	daa			;923f
	ld (hl),a			;9240   ; lo guarda en que asalto es
	call dos_cifras		;9241   ; lo mismo, con las letras pequenias
	xor a			;9244   ; A a cero, para si las cifras van sin color
	ld (0a41ah),a		;9245   ; guarda si las cifras van sin color
	ld hl,0a404h		;9248   ; que asalto es
	xor a			;924b   ; A a cero, y sin acarreo
	ld a,(hl)			;924c   ; lee que asalto es
	dec a			;924d   ; que asalto es - 1
	daa			;924e
	ld (hl),a			;924f   ; lo guarda en que asalto es
	ld a,01eh		;9250   ; cuantas vueltas: 0x1E
	call pausa_larga		;9252   ; A vueltas de copiar la memoria sobre si misma
	call borra_lo_pintado		;9255   ; devuelve el fondo que habia debajo
	ld ix,061e6h		;9258   ; X del arbitro
	ld b,00fh		;925c   ; 15 vueltas
la_chica_del_cartel_2:
	ld ix,061e6h		;925e   ; X del arbitro
	inc (ix+000h)		;9262   ; X de la chica, uno mas
	dec (ix+001h)		;9265   ; Y de la chica, uno menos
	ld a,(ix+00fh)		;9268   ; postura de la chica
	inc a			;926b   ; postura de la chica + 1
	and 003h		;926c   ; postura de la chica: solo los bits de 3
	ld (ix+00fh),a		;926e   ; guarda postura de la chica
	push bc			;9271   ; guarda BC mientras llama a pinta_el_combate y ventana_a_la_pantalla
	call pinta_el_combate		;9272   ; los tres, de atras adelante
	call ventana_a_la_pantalla		;9275   ; de la memoria a la VRAM, 32 por 17 caracteres
	call borra_lo_pintado		;9278   ; devuelve el fondo que habia debajo
	pop bc			;927b   ; BC otra vez: cuatro listas
	djnz la_chica_del_cartel_2		;927c   ; repite desde 0x925E, 15 vueltas: X del arbitro
	pop hl			;927e   ; HL otra vez: cuatro listas
	ld hl,076f9h		;927f   ; cuatro listas
	ld (061f3h),hl		;9282   ; guarda las figuras del tercero
	ret			;9285   ; fin de la_chica_del_cartel
traduce_color:		; Los del Spectrum, a los del MSX
	exx			;9286   ; cambia al otro juego de registros
	ld e,a			;9287
	and 007h		;9288   ; A: solo los bits de 7
	bit 6,e		;928a   ; bit 6 de E?
	jr z,traduce_color_1		;928c   ; no: adelante, a 0x9290
	set 3,a		;928e   ; pone el bit 3 de A
traduce_color_1:
	ld h,000h		;9290
	ld l,a			;9292
	ld bc,05ddbh		;9293
	add hl,bc			;9296   ; HL + que color del MSX es cada uno del
	ld a,(hl)			;9297   ; lee el byte que toca
	rl a		;9298   ; que color del MSX es cada uno del Spectrum: a la izquierda, con el acarreo
	rl a		;929a   ; que color del MSX es cada uno del Spectrum: a la izquierda, con el acarreo
	rl a		;929c   ; que color del MSX es cada uno del Spectrum: a la izquierda, con el acarreo
	rl a		;929e   ; que color del MSX es cada uno del Spectrum: a la izquierda, con el acarreo
	and 0f0h		;92a0   ; que color del MSX es cada uno del Spectrum: solo los bits de 0xF0
	ld d,a			;92a2   ; que color del MSX es cada uno del Spectrum, a D
	ld a,e			;92a3
	and 038h		;92a4   ; A: solo los bits de 0x38
	srl a		;92a6   ; A: entre 2
	srl a		;92a8   ; A: entre 2
	srl a		;92aa   ; A: entre 2
	bit 6,e		;92ac   ; bit 6 de E?
	jr z,traduce_color_2		;92ae   ; no: adelante, a 0x92B2
	set 3,a		;92b0   ; pone el bit 3 de A
traduce_color_2:
	ld h,000h		;92b2
	ld l,a			;92b4
	ld bc,05ddbh		;92b5
	add hl,bc			;92b8   ; HL + que color del MSX es cada uno del
	ld a,(hl)			;92b9   ; lee el byte que toca
	or d			;92ba   ; que color del MSX es cada uno del, junto con que color del MSX es cada uno del
	exx			;92bb   ; vuelve a los de antes
	ret			;92bc   ; fin de traduce_color
suelto_interrupcion:		; Una interrupcion que tocaria la musica; nadie la pone
	di			;92bd   ; sin interrupciones: va a usar la pila o el VDP
	push af			;92be   ; guarda A y banderas mientras llama a si_hay_musica
	push bc			;92bf   ; guarda BC mientras llama a si_hay_musica
	push de			;92c0   ; guarda DE mientras llama a si_hay_musica
	push hl			;92c1   ; guarda HL mientras llama a si_hay_musica
	push ix		;92c2   ; guarda IX mientras llama a si_hay_musica
	push iy		;92c4   ; guarda IY mientras llama a si_hay_musica
	call si_hay_musica		;92c6   ; NOP o RET
	pop iy		;92c9   ; IY otra vez, como en 0x92C4
	pop ix		;92cb   ; IX otra vez, como en 0x92C2
	pop hl			;92cd   ; HL otra vez, como en 0x92C1
	pop de			;92ce   ; DE otra vez, como en 0x92C0
	pop bc			;92cf   ; BC otra vez, como en 0x92BF
	pop af			;92d0   ; A y banderas otra vez: elige el registro del PSG
	ld (hl),c			;92d1
	ld (hl),c			;92d2
	ld de,00111h		;92d3
escribe_psg:		; A, el registro; C, lo que lleva
	out (0a0h),a		;92d6   ; elige el registro del PSG
	push af			;92d8   ; guarda A y banderas: hace falta para otra cosa (su valor)
	ld a,c			;92d9   ; el periodo del ruido, y si ha cambiado, a A
	out (0a1h),a		;92da   ; su valor
	pop af			;92dc   ; A y banderas otra vez, como en 0x92D8
	ret			;92dd   ; fin de escribe_psg
suelto_ret_2:		; Un RET suelto
	ret			;92de   ; un RET al que no llega nadie

; ----------------------------------------------------------------------
; DATOS suelto_registros: Mas restos: no lo ejecuta nadie
;   0x92df..0x931e  (63 bytes)
DATA_suelto_registros:
	defb 006h,00eh,0c5h,03eh,00eh,090h,05eh,023h,001h,0fdh,0ffh,0edh,079h,001h,0fdh,0bfh	; 92df  ...>..^#....y...
	defb 0edh,059h,0c1h,010h,0edh,0c9h,04bh,0feh,007h,020h,006h,047h,03eh,03fh,0a1h,04fh	; 92ef  .Y....K.. .G>?.O
	defb 078h,006h,0f4h,0edh,079h,006h,0f6h,0edh,078h,0f6h,0c0h,0edh,079h,0e6h,03fh,0edh	; 92ff  x...y...x...y.?.
	defb 079h,006h,0f4h,0edh,049h,006h,0f6h,04fh,0f6h,080h,0edh,079h,0edh,049h,0c9h	; 930f  y...I..O...y.I.

; ======================================================================
; CODIGO 0x931e..0x9496  (376 bytes)
; ======================================================================


cifra_grande:		; La cifra A, de 16 por 16
	ld h,000h		;931e   ; H a cero, para multiplicar solo L
	ld l,a			;9320
	add hl,hl			;9321   ; HL x 2, y quedan 4
	add hl,hl			;9322   ; HL x 2, y quedan 3
	add hl,hl			;9323   ; HL x 2, y quedan 2
	add hl,hl			;9324   ; HL x 2, y quedan 1
	add hl,hl			;9325   ; HL x 2, y ya esta
	ld bc,00317h		;9326   ; 791: para sumarlo
	add hl,bc			;9329   ; HL + 791: para sumarlo
vuelca_16x16:		; Un dibujo de 16 por 16, a la pantalla
	ex de,hl			;932a   ; HL pasa a DE, y al reves
	call escribe_en_vram		;932b   ; la direccion HL, para escribir
	push de			;932e   ; guarda DE, que saldra en HL
	push hl			;932f   ; guarda HL: hace falta para otra cosa (a la VRAM)
	ex de,hl			;9330   ; HL pasa a DE, y al reves
	ld de,00002h		;9331   ; 2: para sumarlo
	ld a,(hl)			;9334   ; lee el byte que toca: a la VRAM
	out (098h),a		;9335   ; a la VRAM
	add hl,de			;9337   ; HL + 2: para sumarlo
	ld a,(hl)			;9338   ; lee el byte que toca: a la VRAM
	out (098h),a		;9339   ; a la VRAM
	add hl,de			;933b   ; 2: para sumarlo + 2: para sumarlo
	ld a,(hl)			;933c   ; lee el byte que toca: a la VRAM
	out (098h),a		;933d   ; a la VRAM
	add hl,de			;933f   ; 2: para sumarlo + 2: para sumarlo
	ld a,(hl)			;9340   ; lee el byte que toca: a la VRAM
	out (098h),a		;9341   ; a la VRAM
	add hl,de			;9343   ; 2: para sumarlo + 2: para sumarlo
	ld a,(hl)			;9344   ; lee el byte que toca: a la VRAM
	out (098h),a		;9345   ; a la VRAM
	add hl,de			;9347   ; 2: para sumarlo + 2: para sumarlo
	ld a,(hl)			;9348   ; lee el byte que toca: a la VRAM
	out (098h),a		;9349   ; a la VRAM
	add hl,de			;934b   ; 2: para sumarlo + 2: para sumarlo
	ld a,(hl)			;934c   ; lee el byte que toca: a la VRAM
	out (098h),a		;934d   ; a la VRAM
	add hl,de			;934f   ; 2: para sumarlo + 2: para sumarlo
	ld a,(hl)			;9350   ; lee el byte que toca: a la VRAM
	out (098h),a		;9351   ; a la VRAM
	add hl,de			;9353   ; 2: para sumarlo + 2: para sumarlo
	ld a,(hl)			;9354   ; lee el byte que toca: a la VRAM
	out (098h),a		;9355   ; a la VRAM
	add hl,de			;9357   ; 2: para sumarlo + 2: para sumarlo
	ld a,(hl)			;9358   ; lee el byte que toca: a la VRAM
	out (098h),a		;9359   ; a la VRAM
	add hl,de			;935b   ; 2: para sumarlo + 2: para sumarlo
	ld a,(hl)			;935c   ; lee el byte que toca: a la VRAM
	out (098h),a		;935d   ; a la VRAM
	add hl,de			;935f   ; 2: para sumarlo + 2: para sumarlo
	ld a,(hl)			;9360   ; lee el byte que toca: a la VRAM
	out (098h),a		;9361   ; a la VRAM
	add hl,de			;9363   ; 2: para sumarlo + 2: para sumarlo
	ld a,(hl)			;9364   ; lee el byte que toca: a la VRAM
	out (098h),a		;9365   ; a la VRAM
	add hl,de			;9367   ; 2: para sumarlo + 2: para sumarlo
	ld a,(hl)			;9368   ; lee el byte que toca: a la VRAM
	out (098h),a		;9369   ; a la VRAM
	add hl,de			;936b   ; 2: para sumarlo + 2: para sumarlo
	ld a,(hl)			;936c   ; lee el byte que toca: a la VRAM
	out (098h),a		;936d   ; a la VRAM
	add hl,de			;936f   ; 2: para sumarlo + 2: para sumarlo
	ld a,(hl)			;9370   ; lee el byte que toca: a la VRAM
	out (098h),a		;9371   ; a la VRAM
	add hl,de			;9373   ; 2: para sumarlo + 2: para sumarlo
	pop hl			;9374   ; HL otra vez: la direccion HL, para escribir
	ld de,00040h		;9375   ; 64: para sumarlo
	add hl,de			;9378   ; HL + 64: para sumarlo
	call escribe_en_vram		;9379   ; la direccion HL, para escribir
	pop hl			;937c   ; HL, con lo que habia en DE
	inc hl			;937d   ; HL al byte siguiente, que es el que toca
	ld de,00002h		;937e   ; 2: para sumarlo
	ld a,(hl)			;9381   ; lee el byte que toca: a la VRAM
	out (098h),a		;9382   ; a la VRAM
	add hl,de			;9384   ; HL + 2: para sumarlo
	ld a,(hl)			;9385   ; lee el byte que toca: a la VRAM
	out (098h),a		;9386   ; a la VRAM
	add hl,de			;9388   ; 2: para sumarlo + 2: para sumarlo
	ld a,(hl)			;9389   ; lee el byte que toca: a la VRAM
	out (098h),a		;938a   ; a la VRAM
	add hl,de			;938c   ; 2: para sumarlo + 2: para sumarlo
	ld a,(hl)			;938d   ; lee el byte que toca: a la VRAM
	out (098h),a		;938e   ; a la VRAM
	add hl,de			;9390   ; 2: para sumarlo + 2: para sumarlo
	ld a,(hl)			;9391   ; lee el byte que toca: a la VRAM
	out (098h),a		;9392   ; a la VRAM
	add hl,de			;9394   ; 2: para sumarlo + 2: para sumarlo
	ld a,(hl)			;9395   ; lee el byte que toca: a la VRAM
	out (098h),a		;9396   ; a la VRAM
	add hl,de			;9398   ; 2: para sumarlo + 2: para sumarlo
	ld a,(hl)			;9399   ; lee el byte que toca: a la VRAM
	out (098h),a		;939a   ; a la VRAM
	add hl,de			;939c   ; 2: para sumarlo + 2: para sumarlo
	ld a,(hl)			;939d   ; lee el byte que toca: a la VRAM
	out (098h),a		;939e   ; a la VRAM
	add hl,de			;93a0   ; 2: para sumarlo + 2: para sumarlo
	ld a,(hl)			;93a1   ; lee el byte que toca: a la VRAM
	out (098h),a		;93a2   ; a la VRAM
	add hl,de			;93a4   ; 2: para sumarlo + 2: para sumarlo
	ld a,(hl)			;93a5   ; lee el byte que toca: a la VRAM
	out (098h),a		;93a6   ; a la VRAM
	add hl,de			;93a8   ; 2: para sumarlo + 2: para sumarlo
	ld a,(hl)			;93a9   ; lee el byte que toca: a la VRAM
	out (098h),a		;93aa   ; a la VRAM
	add hl,de			;93ac   ; 2: para sumarlo + 2: para sumarlo
	ld a,(hl)			;93ad   ; lee el byte que toca: a la VRAM
	out (098h),a		;93ae   ; a la VRAM
	add hl,de			;93b0   ; 2: para sumarlo + 2: para sumarlo
	ld a,(hl)			;93b1   ; lee el byte que toca: a la VRAM
	out (098h),a		;93b2   ; a la VRAM
	add hl,de			;93b4   ; 2: para sumarlo + 2: para sumarlo
	ld a,(hl)			;93b5   ; lee el byte que toca: a la VRAM
	out (098h),a		;93b6   ; a la VRAM
	add hl,de			;93b8   ; 2: para sumarlo + 2: para sumarlo
	ld a,(hl)			;93b9   ; lee el byte que toca: a la VRAM
	out (098h),a		;93ba   ; a la VRAM
	add hl,de			;93bc   ; 2: para sumarlo + 2: para sumarlo
	ld a,(hl)			;93bd   ; lee el byte que toca: a la VRAM
	out (098h),a		;93be   ; a la VRAM
	add hl,de			;93c0   ; 2: para sumarlo + 2: para sumarlo
	ret			;93c1   ; fin de vuelca_16x16
pinta_imagen:		; DE, la imagen; B y C, linea y columna
	push de			;93c2   ; guarda DE mientras llama a cursor_en
	call cursor_en		;93c3   ; la direccion de la linea B y la columna C
	pop de			;93c6   ; DE otra vez: donde se escribe en la VRAM
	ld hl,(00304h)		;93c7   ; donde se escribe en la VRAM
	push hl			;93ca   ; guarda HL mientras llama a escribe_en_vram
	call escribe_en_vram		;93cb   ; la direccion HL, para escribir
	ld a,(de)			;93ce   ; lee el byte que toca
	and 03fh		;93cf   ; A: solo los bits de 0x3F
	srl a		;93d1   ; A: entre 2
	ld b,a			;93d3
	inc de			;93d4   ; DE al byte siguiente, que es el que toca
	ld a,(de)			;93d5   ; lee el byte que toca
	and 07fh		;93d6   ; A: solo los bits de 0x7F
	ld c,a			;93d8
	inc de			;93d9   ; DE al byte siguiente, para la proxima
	push hl			;93da   ; guarda HL: hace falta para otra cosa
	ex de,hl			;93db   ; HL pasa a DE, y al reves
	ld e,(hl)			;93dc   ; E, byte bajo de la direccion leida
	inc hl			;93dd   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;93de   ; D, byte alto: 0 si la imagen es de un solo color
	inc hl			;93df   ; HL al byte siguiente, para la proxima
	ex de,hl			;93e0   ; HL pasa a DE, y al reves
	ld a,013h		;93e1   ; 0x13, para 0 si la imagen es de un solo color
	ld (09496h),a		;93e3   ; 0 si la imagen es de un solo color
	bit 7,h		;93e6   ; bit 7 de H?
	jr z,pinta_imagen_1		;93e8   ; no: adelante, a 0x93F0
	res 7,h		;93ea   ; quita el bit 7 de H
	xor a			;93ec   ; A a cero, para 0 si la imagen es de un solo color
	ld (09496h),a		;93ed   ; 0 si la imagen es de un solo color
pinta_imagen_1:
	ld (09443h),hl		;93f0   ; lo escribe dentro de la instruccion de 0x9442
	pop hl			;93f3   ; HL otra vez, como en 0x93DA
	ld (09446h),bc		;93f4   ; lo escribe dentro de la instruccion de 0x9445
	ex de,hl			;93f8   ; HL pasa a DE, y al reves
	ld a,b			;93f9
	ld (0940bh),a		;93fa   ; lo escribe dentro de la instruccion de 0x940A
	ld a,c			;93fd
	srl a		;93fe   ; A: entre 2
	srl a		;9400   ; A: entre 2
	srl a		;9402   ; A: entre 2
	ld (una_linea_de_caracteres+1),a		;9404   ; lo escribe dentro de la instruccion de 0x9408
	ld c,b			;9407
una_linea_de_caracteres:		; Los puntos de la imagen, de columna en columna
	ld b,000h		;9408   ; el numero se escribe aqui desde 0x9404
	ld de,00000h		;940a   ; 0: para sumarlo
	push hl			;940d   ; guarda HL mientras llama a escribe_en_vram
una_linea_de_caracteres_1:
	ld a,(hl)			;940e   ; lee el byte que toca: a la VRAM
	out (098h),a		;940f   ; a la VRAM
	add hl,de			;9411   ; HL + 0: para sumarlo
	ld a,(hl)			;9412   ; lee el byte que toca: a la VRAM
	out (098h),a		;9413   ; a la VRAM
	add hl,de			;9415   ; 0: para sumarlo + 0: para sumarlo
	ld a,(hl)			;9416   ; lee el byte que toca: a la VRAM
	out (098h),a		;9417   ; a la VRAM
	add hl,de			;9419   ; 0: para sumarlo + 0: para sumarlo
	ld a,(hl)			;941a   ; lee el byte que toca: a la VRAM
	out (098h),a		;941b   ; a la VRAM
	add hl,de			;941d   ; 0: para sumarlo + 0: para sumarlo
	ld a,(hl)			;941e   ; lee el byte que toca: a la VRAM
	out (098h),a		;941f   ; a la VRAM
	add hl,de			;9421   ; 0: para sumarlo + 0: para sumarlo
	ld a,(hl)			;9422   ; lee el byte que toca: a la VRAM
	out (098h),a		;9423   ; a la VRAM
	add hl,de			;9425   ; 0: para sumarlo + 0: para sumarlo
	ld a,(hl)			;9426   ; lee el byte que toca: a la VRAM
	out (098h),a		;9427   ; a la VRAM
	add hl,de			;9429   ; 0: para sumarlo + 0: para sumarlo
	ld a,(hl)			;942a   ; lee el byte que toca: a la VRAM
	out (098h),a		;942b   ; a la VRAM
	add hl,de			;942d   ; 0: para sumarlo + 0: para sumarlo
	djnz una_linea_de_caracteres_1		;942e   ; repite desde 0x940E, 256 vueltas: a la VRAM
	ld hl,(00304h)		;9430   ; donde se escribe en la VRAM
	ld de,00040h		;9433   ; 64: para sumarlo
	add hl,de			;9436   ; donde se escribe en la VRAM + 64: para sumarlo
	ld (00304h),hl		;9437   ; guarda donde se escribe en la VRAM
	call escribe_en_vram		;943a   ; la direccion HL, para escribir
	pop hl			;943d   ; HL otra vez, como en 0x940D
	inc hl			;943e   ; HL al byte siguiente, para la proxima
	dec c			;943f
	jr nz,una_linea_de_caracteres		;9440   ; no: los puntos de la imagen, de columna en columna
	ld de,00000h		;9442
	ld bc,00000h		;9445
	ld a,h			;9448
	pop hl			;9449   ; HL otra vez: donde se escribe en la VRAM
pinta_colores:		; Los de un rectangulo de caracteres
	set 5,h		;944a   ; pone el bit 5 de direccion de la VRAM: 0x1000, byte alto
	ld (00304h),hl		;944c   ; guarda donde se escribe en la VRAM
	call escribe_en_vram		;944f   ; la direccion HL, para escribir
	ex de,hl			;9452   ; HL pasa a DE: la direccion HL, para escribir
	ld a,b			;9453
	ld (09465h),a		;9454   ; lo escribe dentro de la instruccion de 0x9464
	ld a,c			;9457
	srl a		;9458   ; A: entre 2
	srl a		;945a   ; A: entre 2
	srl a		;945c   ; A: entre 2
	ld (pinta_colores_1+1),a		;945e   ; lo escribe dentro de la instruccion de 0x9462
	ld c,b			;9461
pinta_colores_1:
	ld b,000h		;9462   ; el numero se escribe aqui desde 0x945E
	ld de,00000h		;9464
	push hl			;9467   ; guarda HL mientras llama a traduce_color y escribe_en_vram
pinta_colores_2:
	ld a,(hl)			;9468   ; lee el byte que toca: los del Spectrum, a los del MSX
	call traduce_color		;9469   ; los del Spectrum, a los del MSX
	exx			;946c   ; cambia al otro juego de registros: 8 vueltas
	ld b,008h		;946d   ; 8 vueltas
pinta_colores_3:
	out (098h),a		;946f   ; a la VRAM
	djnz pinta_colores_3		;9471   ; repite desde 0x946F, 8 vueltas: a la VRAM
	exx			;9473   ; vuelve a los de antes: 0 si la imagen es de un solo color
	ld a,(09496h)		;9474   ; 0 si la imagen es de un solo color
	and a			;9477   ; es cero? (0 si la imagen es de un solo color)
	jr z,pinta_colores_4		;9478   ; si: adelante, a 0x947B: donde se escribe en la VRAM
	add hl,de			;947a   ; HL + DE
pinta_colores_4:
	djnz pinta_colores_2		;947b   ; repite desde 0x9468, 256 vueltas: los del Spectrum, a los del MSX
	ld hl,(00304h)		;947d   ; donde se escribe en la VRAM
	ld de,00040h		;9480   ; 64: para sumarlo
	add hl,de			;9483   ; donde se escribe en la VRAM + 64: para sumarlo
	ld (00304h),hl		;9484   ; guarda donde se escribe en la VRAM
	call escribe_en_vram		;9487   ; la direccion HL, para escribir
	pop hl			;948a   ; HL otra vez: 0 si la imagen es de un solo color
	ld a,(09496h)		;948b   ; 0 si la imagen es de un solo color
	and a			;948e   ; es cero? (0 si la imagen es de un solo color)
	jr z,pinta_colores_5		;948f   ; si: adelante, a 0x9492
	inc hl			;9491   ; HL al byte siguiente, para la proxima
pinta_colores_5:
	dec c			;9492
	jr nz,pinta_colores_1		;9493   ; no: atras, a 0x9462: los del Spectrum, a los del MSX
	ret			;9495   ; fin de pinta_colores

; ----------------------------------------------------------------------
; DATOS hay_colores: 0 si la imagen es de un solo color
;   0x9496..0x9497  (1 bytes)
DATA_hay_colores:
	defb 000h	; 9496

; ======================================================================
; CODIGO 0x9497..0x952a  (147 bytes)
; ======================================================================


pinta_pieza:		; Con su mascara, y corrida los puntos que toque
	inc hl			;9497   ; HL al byte siguiente, para la proxima
	inc hl			;9498   ; HL al byte siguiente, para la proxima
	ld (0950ch),hl		;9499   ; lo escribe dentro de la instruccion de 0x950B
	xor a			;949c   ; A a cero, y sin acarreo
	ld (09509h),a		;949d   ; lo escribe dentro de la instruccion de 0x9508
	ld a,b			;94a0
	cp 088h		;94a1   ; 0x88?
	jp c,pinta_pieza_1		;94a3   ; si: adelante, a 0x94BA: la pila, guardada
	ld a,0ffh		;94a6   ; 0xFF menos B
	sub b			;94a8   ; 0xFF menos B - B
	ld (09509h),a		;94a9   ; lo escribe dentro de la instruccion de 0x9508
	add a,a			;94ac   ; lo que se sale por arriba, por 4: cada linea son 4 bytes o mas
	add a,a			;94ad   ; lo que se sale, por 4
	ld d,000h		;94ae   ; D a cero: solo cuenta E
	ld e,a			;94b0
	add hl,de			;94b1   ; HL + DE
	ld de,(0950ch)		;94b2
	ld (0950ch),hl		;94b6   ; lo escribe dentro de la instruccion de 0x950B
	ex de,hl			;94b9   ; HL pasa a DE, y al reves
pinta_pieza_1:
	dec hl			;94ba   ; HL, al byte de antes
	dec hl			;94bb   ; HL, al byte de antes
	ld (00300h),sp		;94bc   ; guarda la pila, guardada
	ld sp,hl			;94c0
	ld a,b			;94c1
	cp 088h		;94c2   ; 0x88?
	jp c,pinta_pieza_2		;94c4   ; si: adelante, a 0x94C9
	ld b,000h		;94c7
pinta_pieza_2:
	ld h,000h		;94c9   ; H a cero, para multiplicar solo L
	ld l,b			;94cb
	add hl,hl			;94cc   ; HL x 2, y quedan 4
	add hl,hl			;94cd   ; HL x 2, y quedan 3
	add hl,hl			;94ce   ; HL x 2, y quedan 2
	add hl,hl			;94cf   ; HL x 2, y quedan 1
	add hl,hl			;94d0   ; HL x 2, y ya esta
	ld b,000h		;94d1   ; B a cero: solo cuenta C
	ld a,c			;94d3
	srl c		;94d4   ; C: entre 2
	srl c		;94d6   ; C: entre 2
	srl c		;94d8   ; C: entre 2
	add hl,bc			;94da   ; HL + BC
	ld de,03f19h		;94db   ; donde se monta la escena
	add hl,de			;94de   ; HL + donde se monta la escena
	ex de,hl			;94df   ; HL pasa a DE: donde se monta la escena
	ld hl,0952eh		;94e0   ; la rutina: sigue en pinta_pieza
	ld (09528h),hl		;94e3   ; lo escribe dentro de la instruccion de 0x9527
	cpl			;94e6
	and 007h		;94e7   ; A: solo los bits de 7
	cp 007h		;94e9   ; 7?
	ld hl,09585h		;94eb   ; la rutina: lo que asoma por la derecha
	jp nz,pinta_pieza_3		;94ee   ; no: adelante, a 0x94F4: los puntos que no hay que correr
	ld hl,0958bh		;94f1
pinta_pieza_3:
	ld (09583h),hl		;94f4   ; lo escribe dentro de la instruccion de 0x9582
	ld c,a			;94f7
	add a,a			;94f8   ; los puntos que no hay que correr, por 9: lo que ocupa cada paso
	add a,a			;94f9   ; por 4
	add a,a			;94fa   ; por 8, y luego mas uno
	add a,c			;94fb
	ld h,000h		;94fc
	ld l,a			;94fe
	ld bc,09531h		;94ff
	add hl,bc			;9502   ; HL + siete pasos
	ld (0952fh),hl		;9503   ; lo escribe dentro de la instruccion de 0x952E
	pop bc			;9506   ; saca BC, que se guardo antes de llegar aqui
	ld a,c			;9507
	sub 000h		;9508   ; el numero se escribe aqui desde 0x949D y 0x94A9
	ld c,a			;950a
	ld sp,00000h		;950b   ; el numero se escribe aqui desde 0x9499 y 0x94B6
	ld a,020h		;950e   ; 0x20 menos B
	sub b			;9510   ; 0x20 menos B - B
	ld (0958dh),a		;9511   ; lo escribe dentro de la instruccion de 0x958C
	ld a,b			;9514
	ld (09592h),a		;9515   ; lo escribe dentro de la instruccion de 0x9591
	ex de,hl			;9518   ; HL pasa a DE, y al reves
	ld de,(00310h)		;9519   ; donde se guarda el fondo
pinta_pieza_4:
	exx			;951d   ; cambia al otro juego de registros
	ld hl,000ffh		;951e
	exx			;9521   ; vuelve a los de antes
pinta_pieza_5:
	exx			;9522   ; cambia al otro juego de registros
	ld bc,000ffh		;9523
	pop de			;9526   ; saca DE, que se guardo antes de llegar aqui
	jp pinta_pieza_6		;9527   ; adelante, a 0x952E: siete pasos

; ----------------------------------------------------------------------
; DATOS suelto_952A: Un hueco
;   0x952a..0x952e  (4 bytes)
DATA_suelto_952A:
	defb 06ah,056h,06bh,05eh	; 952a

; ======================================================================
; CODIGO 0x952e..0x9978  (1098 bytes)
; ======================================================================


pinta_pieza_6:
	jp corre_los_puntos		;952e   ; siete pasos
corre_los_puntos:		; Siete pasos: se entra por el que haga falta
	srl d		;9531   ; D: entre 2
	rr b		;9533   ; B: a la derecha, con el acarreo
	scf			;9535   ; acarreo: corre_los_puntos dice que no
	rr e		;9536   ; E: a la derecha, con el acarreo
	rr c		;9538   ; C: a la derecha, con el acarreo
	srl d		;953a   ; D: entre 2
	rr b		;953c   ; B: a la derecha, con el acarreo
	scf			;953e   ; acarreo: corre_los_puntos dice que no
	rr e		;953f   ; E: a la derecha, con el acarreo
	rr c		;9541   ; C: a la derecha, con el acarreo
	srl d		;9543   ; D: entre 2
	rr b		;9545   ; B: a la derecha, con el acarreo
	scf			;9547   ; acarreo: corre_los_puntos dice que no
	rr e		;9548   ; E: a la derecha, con el acarreo
	rr c		;954a   ; C: a la derecha, con el acarreo
	srl d		;954c   ; D: entre 2
	rr b		;954e   ; B: a la derecha, con el acarreo
	scf			;9550   ; acarreo: corre_los_puntos dice que no
	rr e		;9551   ; E: a la derecha, con el acarreo
	rr c		;9553   ; C: a la derecha, con el acarreo
	srl d		;9555   ; D: entre 2
	rr b		;9557   ; B: a la derecha, con el acarreo
	scf			;9559   ; acarreo: corre_los_puntos dice que no
	rr e		;955a   ; E: a la derecha, con el acarreo
	rr c		;955c   ; C: a la derecha, con el acarreo
	srl d		;955e   ; D: entre 2
	rr b		;9560   ; B: a la derecha, con el acarreo
	scf			;9562   ; acarreo: corre_los_puntos dice que no
	rr e		;9563   ; E: a la derecha, con el acarreo
	rr c		;9565   ; C: a la derecha, con el acarreo
	srl d		;9567   ; D: entre 2
	rr b		;9569   ; B: a la derecha, con el acarreo
	scf			;956b   ; acarreo: corre_los_puntos dice que no
	rr e		;956c   ; E: a la derecha, con el acarreo
	rr c		;956e   ; C: a la derecha, con el acarreo
	ld a,d			;9570
	or h			;9571
	ld d,a			;9572
	ld h,b			;9573
	ld a,e			;9574
	and l			;9575
	ld e,a			;9576
	ld l,c			;9577
	exx			;9578   ; cambia al otro juego de registros
	ld a,(hl)			;9579   ; lee el byte que toca
	exx			;957a   ; vuelve a los de antes
	and e			;957b
	or d			;957c
	exx			;957d   ; cambia al otro juego de registros
	ld (hl),a			;957e   ; lo guarda donde apunta HL
	inc hl			;957f   ; HL al byte siguiente, que es el que toca
	djnz $-94		;9580   ; repite desde 0x9522, B vueltas
	jp punto_final_de_linea		;9582   ; lo que asoma por la derecha
punto_final_de_linea:		; Lo que asoma por la derecha
	ld a,(hl)			;9585   ; lee el byte que toca
	exx			;9586   ; cambia al otro juego de registros
	and l			;9587
	or h			;9588
	exx			;9589   ; vuelve a los de antes
	ld (hl),a			;958a   ; lo guarda donde apunta HL
	ld a,c			;958b
	ld bc,00000h		;958c   ; 0: para sumarlo
	add hl,bc			;958f   ; HL + 0: para sumarlo
	ld c,a			;9590
	ld b,000h		;9591   ; el numero se escribe aqui desde 0x9515
	dec c			;9593
	jp nz,pinta_pieza_4		;9594   ; no: atras, a 0x951D
	ld (00310h),de		;9597   ; guarda donde se guarda el fondo
	ld sp,(00300h)		;959b   ; la pila, guardada
	ret			;959f   ; fin de punto_final_de_linea
pinta_pieza_reves:		; La misma, dada la vuelta
	inc hl			;95a0   ; HL al byte siguiente, para la proxima
	inc hl			;95a1   ; HL al byte siguiente, para la proxima
	ld (0960eh),hl		;95a2   ; lo escribe dentro de la instruccion de 0x960D
	xor a			;95a5   ; A a cero, y sin acarreo
	ld (0960bh),a		;95a6   ; lo escribe dentro de la instruccion de 0x960A
	ld a,b			;95a9
	cp 088h		;95aa   ; 0x88?
	jp c,pinta_pieza_reves_1		;95ac   ; si: adelante, a 0x95C3: la pila, guardada
	ld a,0ffh		;95af   ; 0xFF menos B
	sub b			;95b1   ; 0xFF menos B - B
	ld (0960bh),a		;95b2   ; lo escribe dentro de la instruccion de 0x960A
	add a,a			;95b5   ; lo que se sale por arriba, por 4
	add a,a			;95b6   ; lo que se sale, por 4
	ld d,000h		;95b7   ; D a cero: solo cuenta E
	ld e,a			;95b9
	add hl,de			;95ba   ; HL + DE
	ld de,(0960eh)		;95bb
	ld (0960eh),hl		;95bf   ; lo escribe dentro de la instruccion de 0x960D
	ex de,hl			;95c2   ; HL pasa a DE, y al reves
pinta_pieza_reves_1:
	dec hl			;95c3   ; HL, al byte de antes
	dec hl			;95c4   ; HL, al byte de antes
	ld (00300h),sp		;95c5   ; guarda la pila, guardada
	ld sp,hl			;95c9
	ld a,b			;95ca
	cp 088h		;95cb   ; 0x88?
	jp c,pinta_pieza_reves_2		;95cd   ; si: adelante, a 0x95D2
	ld b,000h		;95d0
pinta_pieza_reves_2:
	ld h,000h		;95d2   ; H a cero, para multiplicar solo L
	ld l,b			;95d4
	add hl,hl			;95d5   ; HL x 2, y quedan 4
	add hl,hl			;95d6   ; HL x 2, y quedan 3
	add hl,hl			;95d7   ; HL x 2, y quedan 2
	add hl,hl			;95d8   ; HL x 2, y quedan 1
	add hl,hl			;95d9   ; HL x 2, y ya esta
	ld b,000h		;95da   ; B a cero: solo cuenta C
	ld a,c			;95dc
	srl c		;95dd   ; C: entre 2
	srl c		;95df   ; C: entre 2
	srl c		;95e1   ; C: entre 2
	add hl,bc			;95e3   ; HL + BC
	ld de,03f19h		;95e4   ; donde se monta la escena
	add hl,de			;95e7   ; HL + donde se monta la escena
	ex de,hl			;95e8   ; HL pasa a DE: donde se monta la escena
	and 007h		;95e9   ; A: solo los bits de 7
	cp 007h		;95eb   ; 7?
	ld hl,pinta_pieza_reves_7		;95ed   ; la rutina: sigue en pinta_pieza_reves
	jp nz,pinta_pieza_reves_3		;95f0   ; no: adelante, a 0x95F6: los puntos que no hay que correr, por 9
	ld hl,l96a8h		;95f3
pinta_pieza_reves_3:
	ld (09693h),hl		;95f6   ; lo escribe dentro de la instruccion de 0x9692
	ld c,a			;95f9
	add a,a			;95fa   ; los puntos que no hay que correr, por 9
	add a,a			;95fb   ; por 4
	add a,a			;95fc   ; por 8, y luego mas uno
	add a,c			;95fd
	ld h,000h		;95fe
	ld l,a			;9600
	ld bc,pinta_pieza_reves_6		;9601   ; 27083 menos, al sumarlo
	add hl,bc			;9604   ; HL + 27083 menos, al sumarlo
	ld (09633h),hl		;9605   ; lo escribe dentro de la instruccion de 0x9632
	pop bc			;9608   ; saca BC, que se guardo antes de llegar aqui
	ld a,c			;9609
	sub 000h		;960a   ; el numero se escribe aqui desde 0x95A6 y 0x95B2
	ld c,a			;960c
	ld sp,00000h		;960d   ; el numero se escribe aqui desde 0x95A2 y 0x95BF
	ex de,hl			;9610   ; HL pasa a DE, y al reves
	ld a,c			;9611
	ld c,b			;9612
	ld b,000h		;9613   ; B a cero: solo cuenta C
	add hl,bc			;9615   ; donde se monta la escena + BC
	ld b,c			;9616
	ld c,a			;9617
	ex de,hl			;9618   ; HL pasa a DE, y al reves
	ld a,020h		;9619   ; 0x20, para lo escribe dentro de la instruccion de 0x96A9
	add a,b			;961b   ; 0x20 + B
	ld (096aah),a		;961c   ; lo escribe dentro de la instruccion de 0x96A9
	ld a,b			;961f
	ld (096afh),a		;9620   ; lo escribe dentro de la instruccion de 0x96AE
	ex de,hl			;9623   ; HL pasa a DE, y al reves
	ld de,(00310h)		;9624   ; donde se guarda el fondo
pinta_pieza_reves_4:
	exx			;9628   ; cambia al otro juego de registros
	ld hl,000ffh		;9629
	exx			;962c   ; vuelve a los de antes
pinta_pieza_reves_5:
	exx			;962d   ; cambia al otro juego de registros
	ld bc,000ffh		;962e
	pop de			;9631   ; saca DE, que se guardo antes de llegar aqui
	jp pinta_pieza_reves_6		;9632   ; adelante, a 0x9635
pinta_pieza_reves_6:
	srl d		;9635   ; D: entre 2
	rr b		;9637   ; B: a la derecha, con el acarreo
	scf			;9639   ; acarreo: pinta_pieza_reves dice que no
	rr e		;963a   ; E: a la derecha, con el acarreo
	rr c		;963c   ; C: a la derecha, con el acarreo
	srl d		;963e   ; D: entre 2
	rr b		;9640   ; B: a la derecha, con el acarreo
	scf			;9642   ; acarreo: pinta_pieza_reves dice que no
	rr e		;9643   ; E: a la derecha, con el acarreo
	rr c		;9645   ; C: a la derecha, con el acarreo
	srl d		;9647   ; D: entre 2
	rr b		;9649   ; B: a la derecha, con el acarreo
	scf			;964b   ; acarreo: pinta_pieza_reves dice que no
	rr e		;964c   ; E: a la derecha, con el acarreo
	rr c		;964e   ; C: a la derecha, con el acarreo
	srl d		;9650   ; D: entre 2
	rr b		;9652   ; B: a la derecha, con el acarreo
	scf			;9654   ; acarreo: pinta_pieza_reves dice que no
	rr e		;9655   ; E: a la derecha, con el acarreo
	rr c		;9657   ; C: a la derecha, con el acarreo
	srl d		;9659   ; D: entre 2
	rr b		;965b   ; B: a la derecha, con el acarreo
	scf			;965d   ; acarreo: pinta_pieza_reves dice que no
	rr e		;965e   ; E: a la derecha, con el acarreo
	rr c		;9660   ; C: a la derecha, con el acarreo
	srl d		;9662   ; D: entre 2
	rr b		;9664   ; B: a la derecha, con el acarreo
	scf			;9666   ; acarreo: pinta_pieza_reves dice que no
	rr e		;9667   ; E: a la derecha, con el acarreo
	rr c		;9669   ; C: a la derecha, con el acarreo
	srl d		;966b   ; D: entre 2
	rr b		;966d   ; B: a la derecha, con el acarreo
	scf			;966f   ; acarreo: pinta_pieza_reves dice que no
	rr e		;9670   ; E: a la derecha, con el acarreo
	rr c		;9672   ; C: a la derecha, con el acarreo
	ld a,d			;9674
	or h			;9675
	ld d,a			;9676
	ld h,b			;9677
	ld a,e			;9678
	and l			;9679
	ld e,a			;967a
	ld l,c			;967b
	exx			;967c   ; vuelve a los de antes: las medidas del recuadro
	ld a,(hl)			;967d   ; lee el byte que toca
	exx			;967e   ; cambia al otro juego de registros: las medidas del recuadro
	ld (0a400h),hl		;967f   ; guarda las medidas del recuadro
	ld h,002h		;9682
	ld l,d			;9684
	ld d,(hl)			;9685
	ld l,e			;9686
	ld e,(hl)			;9687
	ld hl,(0a400h)		;9688   ; las medidas del recuadro
	and e			;968b
	or d			;968c
	exx			;968d   ; vuelve a los de antes
	ld (hl),a			;968e   ; lo guarda donde apunta HL
	dec hl			;968f   ; HL, al byte de antes de las medidas del recuadro
	djnz pinta_pieza_reves_5		;9690   ; repite desde 0x962D, B vueltas
	jp pinta_pieza_reves_7		;9692   ; adelante, a 0x9695: las medidas del recuadro
pinta_pieza_reves_7:
	ld a,(hl)			;9695   ; lee el byte que toca
	exx			;9696   ; cambia al otro juego de registros: las medidas del recuadro
	ld (0a400h),hl		;9697   ; guarda las medidas del recuadro
	ex de,hl			;969a   ; HL pasa a DE: las medidas del recuadro
	ld h,002h		;969b
	ld l,d			;969d   ; las medidas del recuadro, byte alto, a L
	ld d,(hl)			;969e
	ld l,e			;969f
	ld e,(hl)			;96a0
	ld hl,(0a400h)		;96a1   ; las medidas del recuadro
	and e			;96a4   ; las medidas del recuadro, solo lo comun con E
	or d			;96a5   ; las medidas del recuadro, junto con D
	exx			;96a6   ; vuelve a los de antes
	ld (hl),a			;96a7   ; lo guarda donde apunta HL
L_96A8:
	ld a,c			;96a8
	ld bc,00000h		;96a9   ; 0: para sumarlo
	add hl,bc			;96ac   ; las medidas del recuadro + 0: para sumarlo
	ld c,a			;96ad
	ld b,000h		;96ae   ; el numero se escribe aqui desde 0x9620
	dec c			;96b0
	jp nz,pinta_pieza_reves_4		;96b1   ; no: atras, a 0x9628
	ld (00310h),de		;96b4   ; guarda donde se guarda el fondo
	ld sp,(00300h)		;96b8   ; la pila, guardada
	ret			;96bc   ; fin de pinta_pieza_reves
borra_lo_pintado:		; Devuelve el fondo que habia debajo
	ld a,(0a3ffh)		;96bd   ; cuantos recuadros hay por borrar
	and a			;96c0   ; es cero? (cuantos recuadros hay por borrar)
	ret z			;96c1   ; sale de borra_lo_pintado si es cero: cuantos recuadros hay por borrar
	ld (00300h),sp		;96c2   ; guarda la pila, guardada
	ld sp,(0030eh)		;96c6   ; la lista de recuadros por borrar
borra_un_recuadro:		; De la lista, uno
	ex af,af'			;96ca   ; guarda A en el otro juego
	pop hl			;96cb   ; saca HL, que se guardo antes de llegar aqui
	pop de			;96cc   ; saca DE, que se guardo antes de llegar aqui
	pop bc			;96cd   ; saca BC, que se guardo antes de llegar aqui
	ld a,020h		;96ce   ; 0x20 menos B
	sub b			;96d0   ; 0x20 menos B - B
	ld (096e5h),a		;96d1   ; lo escribe dentro de la instruccion de 0x96E4
	ld a,b			;96d4
	ld (096dfh),a		;96d5   ; lo escribe dentro de la instruccion de 0x96DE
borra_un_recuadro_1:
	ld a,(de)			;96d8   ; lee el byte que toca
	ld (hl),a			;96d9   ; lo guarda donde apunta HL
	inc hl			;96da   ; HL al byte siguiente, para la proxima
	inc de			;96db   ; DE al byte siguiente, para la proxima
	djnz borra_un_recuadro_1		;96dc   ; repite desde 0x96D8, B vueltas
	ld b,000h		;96de   ; el numero se escribe aqui desde 0x96D5
	ld (0a400h),bc		;96e0   ; guarda las medidas del recuadro
	ld bc,00020h		;96e4   ; 32: una fila del mapa mas abajo
	add hl,bc			;96e7   ; HL + 32: una fila del mapa mas abajo
	ld bc,(0a400h)		;96e8   ; las medidas del recuadro
	dec c			;96ec   ; las medidas del recuadro, byte bajo - 1
	jp nz,borra_un_recuadro_1		;96ed   ; no: atras, a 0x96D8
	ex af,af'			;96f0   ; recupera el A guardado: cuantos recuadros hay por borrar
	dec a			;96f1
	jp nz,borra_un_recuadro		;96f2   ; no: de la lista, uno
	ld (0a3ffh),a		;96f5   ; guarda cuantos recuadros hay por borrar
	ld hl,0a4d2h		;96f8
	ld (0030eh),hl		;96fb   ; guarda la lista de recuadros por borrar
	ld hl,0a03fh		;96fe   ; la rutina: los tres letreros
	ld (00310h),hl		;9701   ; guarda donde se guarda el fondo
	ld sp,(00300h)		;9704   ; la pila, guardada
	ret			;9708   ; fin de borra_un_recuadro
guarda_el_fondo:		; Lo que hay donde se va a pintar; con un RET, no guarda
	nop			;9709
	push hl			;970a   ; guarda HL: se saca mas adelante, en otra parte
	push de			;970b   ; guarda DE: se saca mas adelante, en otra parte
	push bc			;970c   ; guarda BC: hace falta para otra cosa
	ld h,000h		;970d   ; H a cero, para multiplicar solo L
	ld l,d			;970f
	add hl,hl			;9710   ; HL x 2, y quedan 4
	add hl,hl			;9711   ; HL x 2, y quedan 3
	add hl,hl			;9712   ; HL x 2, y quedan 2
	add hl,hl			;9713   ; HL x 2, y quedan 1
	add hl,hl			;9714   ; HL x 2, y ya esta
	ld d,000h		;9715   ; D a cero: solo cuenta E
	ld a,e			;9717
	srl e		;9718   ; E: entre 2
	srl e		;971a   ; E: entre 2
	srl e		;971c   ; E: entre 2
	add hl,de			;971e   ; HL + DE
	ld de,03f19h		;971f   ; donde se monta la escena
	add hl,de			;9722   ; HL + donde se monta la escena
	pop bc			;9723   ; BC otra vez, como en 0x970C
	srl b		;9724   ; B: entre 2
	srl b		;9726   ; B: entre 2
	srl b		;9728   ; B: entre 2
	inc b			;972a
	ld (00300h),sp		;972b   ; guarda la pila, guardada
	ld sp,(0030eh)		;972f   ; la lista de recuadros por borrar
	ld de,(00310h)		;9733   ; donde se guarda el fondo
	push bc			;9737   ; guarda BC: se saca mas adelante, en otra parte
	push de			;9738   ; guarda DE: se saca mas adelante, en otra parte
	push hl			;9739   ; guarda HL: se saca mas adelante, en otra parte
	ld (0030eh),sp		;973a   ; guarda la lista de recuadros por borrar
	ld sp,(00300h)		;973e   ; la pila, guardada
	ld a,020h		;9742   ; 0x20 menos B
	sub b			;9744   ; 0x20 menos B - B
	ld (0977fh),a		;9745   ; lo escribe dentro de la instruccion de 0x977E
	ld a,010h		;9748   ; 0x10 menos B
	sub b			;974a   ; 0x10 menos B - B
	add a,a			;974b   ; el ancho que sobra, por 2: cada LDI son dos bytes
	push hl			;974c   ; guarda HL: hace falta para otra cosa (0 vueltas)
	push bc			;974d   ; guarda BC: hace falta para otra cosa (0 vueltas)
	ld b,000h		;974e   ; 0 vueltas
	ld c,a			;9750
	ld hl,copia_seguida		;9751   ; la rutina: treinta y dos LDI
	add hl,bc			;9754   ; treinta y dos LDI + BC
	ld (guarda_el_fondo_1+1),hl		;9755   ; lo escribe dentro de la instruccion de 0x975B
	pop bc			;9758   ; BC otra vez, como en 0x974D
	pop hl			;9759   ; HL otra vez, como en 0x974C
	ld a,c			;975a
guarda_el_fondo_1:
	jp 00000h		;975b   ; BIOS CHKRAM - Tests RAM and sets RAM slot for the system  [alias: STARTUP, RESET, BOOT]
copia_seguida:		; Treinta y dos LDI: se entra segun el ancho
	ldi		;975e   ; copia un byte
	ldi		;9760   ; copia un byte
	ldi		;9762   ; copia un byte
	ldi		;9764   ; copia un byte
	ldi		;9766   ; copia un byte
	ldi		;9768   ; copia un byte
	ldi		;976a   ; copia un byte
	ldi		;976c   ; copia un byte
	ldi		;976e   ; copia un byte
	ldi		;9770   ; copia un byte
	ldi		;9772   ; copia un byte
	ldi		;9774   ; copia un byte
	ldi		;9776   ; copia un byte
	ldi		;9778   ; copia un byte
	ldi		;977a   ; copia un byte
	ldi		;977c   ; copia un byte
	ld bc,00000h		;977e   ; 0: para sumarlo
	add hl,bc			;9781   ; HL + 0: para sumarlo
	dec a			;9782
	jp nz,guarda_el_fondo_1		;9783   ; no: atras, a 0x975B
	ld (00310h),de		;9786   ; guarda donde se guarda el fondo
	ld hl,0a3ffh		;978a   ; cuantos recuadros hay por borrar
	inc (hl)			;978d   ; cuantos recuadros hay por borrar + 1
	pop de			;978e   ; saca DE, que se guardo antes de llegar aqui
	pop hl			;978f   ; saca HL, que se guardo antes de llegar aqui
	ret			;9790   ; fin de copia_seguida
vacia_las_energias:		; Las dos barras, sin nada
	ld bc,01705h		;9791   ; linea 23, columna 5
	call cursor_en		;9794   ; la direccion de la linea B y la columna C
	call vacia_una_barra		;9797   ; ocho caracteres
	ld hl,(00304h)		;979a   ; donde se escribe en la VRAM
	ld de,00180h		;979d   ; 384: para sumarlo
	add hl,de			;97a0   ; donde se escribe en la VRAM + 384: para sumarlo
	ld (00304h),hl		;97a1   ; guarda donde se escribe en la VRAM
	call vacia_una_barra		;97a4   ; ocho caracteres
	jp colores_del_marcador		;97a7   ; los 22 caracteres de las energias
vacia_una_barra:		; Ocho caracteres
	ld b,008h		;97aa   ; 8 vueltas
vacia_una_barra_1:
	push bc			;97ac   ; guarda BC mientras llama a un_dibujo_de_8
	ld hl,05289h		;97ad   ; el dibujo: 0x5289
	call un_dibujo_de_8		;97b0   ; el caracter HL
	pop bc			;97b3   ; BC otra vez, como en 0x97AC
	djnz vacia_una_barra_1		;97b4   ; repite desde 0x97AC, 8 vueltas: el caracter HL
	ret			;97b6   ; fin de vacia_una_barra
pinta_energia_2:		; La del segundo
	ld a,040h		;97b7   ; 0x40 menos energia del segundo
	sub b			;97b9   ; 0x40 menos energia del segundo - energia del segundo
	jr nc,pinta_energia_2_1		;97ba   ; no: adelante, a 0x97BE
	ld a,040h		;97bc
pinta_energia_2_1:
	ld e,a			;97be
	push de			;97bf   ; guarda DE mientras llama a cursor_en y un_dibujo_de_8
	srl a		;97c0   ; A: entre 2
	srl a		;97c2   ; A: entre 2
	srl a		;97c4   ; A: entre 2
	push af			;97c6   ; guarda A y banderas mientras llama a cursor_en
	ld bc,01713h		;97c7   ; linea 23, columna 19
	call cursor_en		;97ca   ; la direccion de la linea B y la columna C
	pop af			;97cd   ; A y banderas otra vez, como en 0x97C6
	and a			;97ce   ; mira si A es cero
	jr z,pinta_energia_2_3		;97cf   ; si: adelante, a 0x97DC
	ld b,a			;97d1
pinta_energia_2_2:
	push bc			;97d2   ; guarda BC mientras llama a un_dibujo_de_8
	ld hl,05281h		;97d3   ; el dibujo: 0x5281
	call un_dibujo_de_8		;97d6   ; el caracter HL
	pop bc			;97d9   ; BC otra vez, como en 0x97D2
	djnz pinta_energia_2_2		;97da   ; repite desde 0x97D2, B vueltas: el caracter HL
pinta_energia_2_3:
	pop de			;97dc   ; DE otra vez, como en 0x97BF
	ret			;97dd   ; fin de pinta_energia_2
suelto_pico_2:		; El trozo que no llega a un caracter; nadie lo llama
	ld hl,(00304h)		;97de   ; donde se escribe en la VRAM
	ld a,e			;97e1
	and 007h		;97e2   ; A: solo los bits de 7
	ret z			;97e4   ; sale de suelto_pico_2 si es cero
	ld e,0ffh		;97e5
	ld b,a			;97e7
suelto_pico_2_1:
	srl e		;97e8   ; E: entre 2
	djnz suelto_pico_2_1		;97ea   ; repite desde 0x97E8, B vueltas: donde se escribe en la VRAM
	ld hl,(00304h)		;97ec   ; donde se escribe en la VRAM
	call lee_de_vram		;97ef   ; la direccion HL, para leer
	in a,(098h)		;97f2   ; a la VRAM
	nop			;97f4
	nop			;97f5
	nop			;97f6
	nop			;97f7
	in a,(098h)		;97f8   ; a la VRAM
	and e			;97fa
	ld hl,(00304h)		;97fb   ; donde se escribe en la VRAM
	call escribe_en_vram		;97fe   ; la direccion HL, para escribir
	ld e,a			;9801
	xor a			;9802   ; A a cero, y sin acarreo
	out (098h),a		;9803   ; a la VRAM
	ld a,e			;9805
	out (098h),a		;9806   ; a la VRAM
	out (098h),a		;9808   ; a la VRAM
	out (098h),a		;980a   ; a la VRAM
	out (098h),a		;980c   ; a la VRAM
	out (098h),a		;980e   ; a la VRAM
	out (098h),a		;9810   ; a la VRAM
	ret			;9812   ; fin de suelto_pico_2
pinta_energia_1:		; La del primero, de derecha a izquierda
	ld a,040h		;9813   ; 0x40 menos B
	sub b			;9815   ; 0x40 menos B - B
	jr nc,pinta_energia_1_1		;9816   ; no: adelante, a 0x981A: la direccion de la linea B y la columna C
	ld a,040h		;9818
pinta_energia_1_1:
	ld e,a			;981a
	push de			;981b   ; guarda DE mientras llama a cursor_en y un_dibujo_de_8
	push af			;981c   ; guarda A y banderas mientras llama a cursor_en
	ld bc,0170ch		;981d   ; linea 23, columna 12
	call cursor_en		;9820   ; la direccion de la linea B y la columna C
	pop af			;9823   ; A y banderas otra vez, como en 0x981C
	srl a		;9824   ; entre 8: A y banderas otra vez, como
	srl a		;9826   ; entre 8: A y banderas otra vez, como
	srl a		;9828   ; entre 8: A y banderas otra vez, como
	jr z,pinta_energia_1_3		;982a   ; si: adelante, a 0x9843
	ld b,a			;982c
pinta_energia_1_2:
	push bc			;982d   ; guarda BC mientras llama a un_dibujo_de_8
	ld hl,05281h		;982e   ; el dibujo: 0x5281
	call un_dibujo_de_8		;9831   ; el caracter HL
	ld hl,(00304h)		;9834   ; donde se escribe en la VRAM
	ld de,00080h		;9837   ; 128: para restarlo
	and a			;983a   ; quita el acarreo antes de restar
	sbc hl,de		;983b   ; donde se escribe en la VRAM - 128: para restarlo
	ld (00304h),hl		;983d   ; guarda donde se escribe en la VRAM
	pop bc			;9840   ; BC otra vez, como en 0x982D
	djnz pinta_energia_1_2		;9841   ; repite desde 0x982D, B vueltas: el caracter HL
pinta_energia_1_3:
	pop de			;9843   ; DE otra vez, como en 0x981B
	ret			;9844   ; fin de pinta_energia_1
suelto_pico_1:		; Lo mismo, de la otra barra; nadie lo llama
	ld a,e			;9845
	and 007h		;9846   ; A: solo los bits de 7
	ret z			;9848   ; sale de suelto_pico_1 si es cero
	ld e,0ffh		;9849
	ld b,a			;984b
suelto_pico_1_1:
	sla e		;984c   ; E: x 2
	djnz suelto_pico_1_1		;984e   ; repite desde 0x984C, B vueltas: donde se escribe en la VRAM
	ld hl,(00304h)		;9850   ; donde se escribe en la VRAM
	call lee_de_vram		;9853   ; la direccion HL, para leer
	in a,(098h)		;9856   ; a la VRAM
	nop			;9858
	nop			;9859
	nop			;985a
	nop			;985b
	in a,(098h)		;985c   ; a la VRAM
	and e			;985e
	ld hl,(00304h)		;985f   ; donde se escribe en la VRAM
	call escribe_en_vram		;9862   ; la direccion HL, para escribir
	ld e,a			;9865
	xor a			;9866   ; A a cero, y sin acarreo
	out (098h),a		;9867   ; a la VRAM
	ld a,e			;9869
	out (098h),a		;986a   ; a la VRAM
	out (098h),a		;986c   ; a la VRAM
	out (098h),a		;986e   ; a la VRAM
	out (098h),a		;9870   ; a la VRAM
	out (098h),a		;9872   ; a la VRAM
	out (098h),a		;9874   ; a la VRAM
	ret			;9876   ; fin de suelto_pico_1
ventana_a_la_pantalla:		; De la memoria a la VRAM, 32 por 17 caracteres
	ld hl,00000h		;9877   ; direccion de la VRAM: 0
	call escribe_en_vram		;987a   ; la direccion HL, para escribir
	ld hl,03f19h		;987d   ; donde se monta la escena
	ld c,020h		;9880
ventana_a_la_pantalla_1:
	ld b,008h		;9882   ; 8 vueltas
ventana_a_la_pantalla_2:
	ld de,00020h		;9884   ; 32: una fila del mapa mas abajo
	ld a,(hl)			;9887   ; lee donde se monta la escena
	out (098h),a		;9888   ; a la VRAM
	add hl,de			;988a   ; donde se monta la escena + 32: una fila del mapa mas abajo
	ld a,(hl)			;988b   ; lee donde se monta la escena
	out (098h),a		;988c   ; a la VRAM
	add hl,de			;988e   ; donde se monta la escena + 32: una fila del mapa mas abajo
	ld a,(hl)			;988f   ; lee donde se monta la escena
	out (098h),a		;9890   ; a la VRAM
	add hl,de			;9892   ; donde se monta la escena + 32: una fila del mapa mas abajo
	ld a,(hl)			;9893   ; lee donde se monta la escena
	out (098h),a		;9894   ; a la VRAM
	add hl,de			;9896   ; donde se monta la escena + 32: una fila del mapa mas abajo
	ld a,(hl)			;9897   ; lee donde se monta la escena
	out (098h),a		;9898   ; a la VRAM
	add hl,de			;989a   ; donde se monta la escena + 32: una fila del mapa mas abajo
	ld a,(hl)			;989b   ; lee donde se monta la escena
	out (098h),a		;989c   ; a la VRAM
	add hl,de			;989e   ; donde se monta la escena + 32: una fila del mapa mas abajo
	ld a,(hl)			;989f   ; lee donde se monta la escena
	out (098h),a		;98a0   ; a la VRAM
	add hl,de			;98a2   ; donde se monta la escena + 32: una fila del mapa mas abajo
	ld a,(hl)			;98a3   ; lee donde se monta la escena
	out (098h),a		;98a4   ; a la VRAM
	add hl,de			;98a6   ; donde se monta la escena + 32: una fila del mapa mas abajo
	djnz ventana_a_la_pantalla_2		;98a7   ; repite desde 0x9884, 8 vueltas: a la VRAM
	ld de,0f801h		;98a9   ; 2047 menos, al sumarlo
	add hl,de			;98ac   ; donde se monta la escena + 2047 menos, al sumarlo
	dec c			;98ad
	jr nz,ventana_a_la_pantalla_1		;98ae   ; no: atras, a 0x9882: 8 vueltas
	ld hl,04719h		;98b0   ; 0x4719: a lo que se suma
	ld c,020h		;98b3
ventana_segundo_tercio:		; Los ocho siguientes
	ld b,008h		;98b5   ; 8 vueltas
ventana_segundo_tercio_1:
	ld de,00020h		;98b7   ; 32: una fila del mapa mas abajo
	ld a,(hl)			;98ba   ; lee el byte que toca: a la VRAM
	out (098h),a		;98bb   ; a la VRAM
	add hl,de			;98bd   ; HL + 32: una fila del mapa mas abajo
	ld a,(hl)			;98be   ; lee el byte que toca: a la VRAM
	out (098h),a		;98bf   ; a la VRAM
	add hl,de			;98c1   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	ld a,(hl)			;98c2   ; lee el byte que toca: a la VRAM
	out (098h),a		;98c3   ; a la VRAM
	add hl,de			;98c5   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	ld a,(hl)			;98c6   ; lee el byte que toca: a la VRAM
	out (098h),a		;98c7   ; a la VRAM
	add hl,de			;98c9   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	ld a,(hl)			;98ca   ; lee el byte que toca: a la VRAM
	out (098h),a		;98cb   ; a la VRAM
	add hl,de			;98cd   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	ld a,(hl)			;98ce   ; lee el byte que toca: a la VRAM
	out (098h),a		;98cf   ; a la VRAM
	add hl,de			;98d1   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	ld a,(hl)			;98d2   ; lee el byte que toca: a la VRAM
	out (098h),a		;98d3   ; a la VRAM
	add hl,de			;98d5   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	ld a,(hl)			;98d6   ; lee el byte que toca: a la VRAM
	out (098h),a		;98d7   ; a la VRAM
	add hl,de			;98d9   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	djnz ventana_segundo_tercio_1		;98da   ; repite desde 0x98B7, 8 vueltas: a la VRAM
	ld de,0f801h		;98dc   ; 2047 menos, al sumarlo
	add hl,de			;98df   ; 32: una fila del mapa mas abajo + 2047 menos, al sumarlo
	dec c			;98e0
	jr nz,ventana_segundo_tercio		;98e1   ; no: los ocho siguientes
	ld de,04f19h		;98e3
	ld hl,01000h		;98e6   ; direccion de la VRAM: 0x1000
vuelca_una_fila:		; Una linea de 32 caracteres
	ld b,020h		;98e9   ; 32 vueltas
vuelca_una_fila_1:
	call escribe_en_vram		;98eb   ; la direccion HL, para escribir
	push de			;98ee   ; guarda DE: hace falta para otra cosa (a la VRAM)
	push hl			;98ef   ; guarda HL: hace falta para otra cosa (a la VRAM)
	ex de,hl			;98f0   ; HL pasa a DE, y al reves
	ld de,00020h		;98f1   ; 32: una fila del mapa mas abajo
	ld a,(hl)			;98f4   ; lee el byte que toca: a la VRAM
	out (098h),a		;98f5   ; a la VRAM
	add hl,de			;98f7   ; HL + 32: una fila del mapa mas abajo
	ld a,(hl)			;98f8   ; lee el byte que toca: a la VRAM
	out (098h),a		;98f9   ; a la VRAM
	add hl,de			;98fb   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	ld a,(hl)			;98fc   ; lee el byte que toca: a la VRAM
	out (098h),a		;98fd   ; a la VRAM
	add hl,de			;98ff   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	ld a,(hl)			;9900   ; lee el byte que toca: a la VRAM
	out (098h),a		;9901   ; a la VRAM
	add hl,de			;9903   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	ld a,(hl)			;9904   ; lee el byte que toca: a la VRAM
	out (098h),a		;9905   ; a la VRAM
	add hl,de			;9907   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	ld a,(hl)			;9908   ; lee el byte que toca: a la VRAM
	out (098h),a		;9909   ; a la VRAM
	add hl,de			;990b   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	ld a,(hl)			;990c   ; lee el byte que toca: a la VRAM
	out (098h),a		;990d   ; a la VRAM
	add hl,de			;990f   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	ld a,(hl)			;9910   ; lee el byte que toca: a la VRAM
	out (098h),a		;9911   ; a la VRAM
	add hl,de			;9913   ; 32: una fila del mapa mas abajo + 32: una fila del mapa mas abajo
	pop hl			;9914   ; HL otra vez, como en 0x98EF
	ld de,00040h		;9915   ; 64: para sumarlo
	add hl,de			;9918   ; HL + 64: para sumarlo
	pop de			;9919   ; DE otra vez, como en 0x98EE
	inc de			;991a   ; DE al byte siguiente, para la proxima
	djnz vuelca_una_fila_1		;991b   ; repite desde 0x98EB, 32 vueltas: la direccion HL, para escribir
	ret			;991d   ; fin de vuelca_una_fila
teclas_al_segundo:		; Donde se guardan las que se eligen
	ld hl,05dcfh		;991e   ; lo mismo
	jr desmarca_las_teclas		;9921   ; ninguna repetida
teclas_al_primero:		; Donde se guardan las que se eligen
	ld hl,05dc3h		;9923   ; PAUSA, FUEGO, ARRIBA, ABAJO, IZQUIERDA, DERECHA
desmarca_las_teclas:		; Ninguna repetida
	ld (05dfbh),hl		;9926   ; guarda donde se apunta la tecla
	ld hl,09978h		;9929   ; la de cada tecla, fila a fila
	ld b,048h		;992c   ; 72 vueltas
desmarca_las_teclas_1:
	res 7,(hl)		;992e   ; quita el bit 7 de la de cada tecla, fila a fila
	inc hl			;9930   ; HL al byte siguiente de la de cada tecla, fila a fila
	djnz desmarca_las_teclas_1		;9931   ; repite desde 0x992E, 72 vueltas
	ret			;9933   ; fin de desmarca_las_teclas
lee_una_tecla:		; La que se pulse, si no estaba ya
	ld hl,(05dfbh)		;9934   ; donde se apunta la tecla
	call espera_que_suelten		;9937   ; todas
lee_una_tecla_1:
	ld de,00000h		;993a
busca_en_el_teclado:		; Fila a fila
	ld a,d			;993d
	out (0aah),a		;993e
	in a,(0a9h)		;9940
	ld b,008h		;9942   ; 8 vueltas
busca_en_el_teclado_1:
	rrca			;9944   ; A: gira a la derecha
	jr nc,busca_en_el_teclado_2		;9945   ; no: adelante, a 0x9952
	inc e			;9947
	djnz busca_en_el_teclado_1		;9948   ; repite desde 0x9944, 8 vueltas
	inc d			;994a
	ld a,009h		;994b
	cp d			;994d
	jr nz,busca_en_el_teclado		;994e   ; no: fila a fila
	jr lee_una_tecla_1		;9950   ; atras, a 0x993A: 8 vueltas
busca_en_el_teclado_2:
	ld a,080h		;9952
	djnz busca_en_el_teclado_3		;9954   ; repite desde 0x9858, B vueltas: a la VRAM
	jr apunta_la_tecla		;9956   ; su fila, su bit y su letra
busca_en_el_teclado_3:
	rrca			;9958   ; A: gira a la derecha
	djnz busca_en_el_teclado_3		;9959   ; repite desde 0x9958, B vueltas
apunta_la_tecla:		; Su fila, su bit y su letra
	ld (hl),d			;995b
	inc hl			;995c   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;995d   ; lo guarda donde apunta HL
	inc hl			;995e   ; HL al byte siguiente, para la proxima
	push hl			;995f   ; guarda HL: hace falta para otra cosa (la de cada tecla, fila a fila)
	ld d,000h		;9960   ; D a cero: solo cuenta E
	ld hl,09978h		;9962   ; la de cada tecla, fila a fila
	add hl,de			;9965   ; la de cada tecla, fila a fila + DE
	ld a,(hl)			;9966   ; lee la de cada tecla, fila a fila
	bit 7,a		;9967   ; bit 7 de la de cada tecla, fila a fila?
	jr z,apunta_la_tecla_1		;9969   ; no: adelante, a 0x996E: la letra de la tecla
	pop hl			;996b   ; HL otra vez, como en 0x995F
	jr lee_una_tecla		;996c   ; la que se pulse, si no estaba ya
apunta_la_tecla_1:
	ld (05dfdh),a		;996e   ; guarda la letra de la tecla
	set 7,(hl)		;9971   ; pone el bit 7 de la de cada tecla, fila a fila
	pop hl			;9973   ; saca HL, que se guardo antes de llegar aqui
	ld (05dfbh),hl		;9974   ; guarda donde se apunta la tecla
	ret			;9977   ; fin de apunta_la_tecla

; ----------------------------------------------------------------------
; DATOS letras_del_teclado: La de cada tecla, fila a fila
;   0x9978..0x99c0  (72 bytes)
DATA_letras_del_teclado:
	defb 030h,031h,032h,033h,034h,035h,036h,037h,038h,039h,02dh,03dh,05ch,07bh,07dh,03bh	; 9978  0123456789-=\{};
	defb 03ah,020h,02ch,02eh,02fh,05eh,041h,042h,043h,044h,045h,046h,047h,048h,049h,04ah	; 9988  : ,./^ABCDEFGHIJ
	defb 04bh,04ch,04dh,04eh,04fh,050h,051h,052h,053h,054h,055h,056h,057h,058h,059h,05ah	; 9998  KLMNOPQRSTUVWXYZ
	defb 001h,002h,003h,004h,005h,006h,007h,008h,009h,00ah,00bh,00ch,00dh,00eh,00fh,010h	; 99a8  ................
	defb 011h,012h,013h,014h,015h,016h,017h,018h	; 99b8  ........

; ======================================================================
; CODIGO 0x99c0..0x9aa3  (227 bytes)
; ======================================================================


redefine:		; Las seis teclas, una a una
	call escribe_las_teclas		;99c0   ; PAUSA, FUEGO, ARRIBA
	ld a,(0a403h)		;99c3   ; de que jugador es el menu
	cp 001h		;99c6   ; de que jugador es el menu: 1?
	jr z,redefine_1		;99c8   ; si: adelante, a 0x99CF: donde se guardan las que se eligen
	call teclas_al_segundo		;99ca   ; donde se guardan las que se eligen
	jr redefine_2		;99cd   ; adelante, a 0x99D2: 6 vueltas
redefine_1:
	call teclas_al_primero		;99cf   ; donde se guardan las que se eligen
redefine_2:
	ld b,006h		;99d2   ; 6 vueltas
	ld de,06160h		;99d4   ; lineas de color
redefine_3:
	push bc			;99d7   ; guarda BC mientras llama a escribe y lee_una_tecla
	call escribe		;99d8   ; el texto DE
	inc de			;99db   ; DE al byte siguiente, para la proxima
	push de			;99dc   ; guarda DE mientras llama a lee_una_tecla y una_letra
	call lee_una_tecla		;99dd   ; la que se pulse, si no estaba ya
	ld a,(05dfdh)		;99e0   ; la letra de la tecla
	call una_letra		;99e3   ; la letra A, con su color
	pop de			;99e6   ; DE otra vez: A vueltas de copiar la memoria sobre si
	pop bc			;99e7   ; BC otra vez: A vueltas de copiar la memoria sobre si
	djnz redefine_3		;99e8   ; repite desde 0x99D7, 6 vueltas: el texto DE
	ld a,014h		;99ea   ; cuantas vueltas: 0x14
	call pausa_larga		;99ec   ; A vueltas de copiar la memoria sobre si misma
	jp pinta_el_tablero		;99ef   ; A la altura que lleve
suelto_direccion:		; La de un caracter en la tabla de nombres; nadie lo llama
	ld a,b			;99f2
	and 018h		;99f3   ; A: solo los bits de 0x18
	ld h,a			;99f5
	set 6,h		;99f6   ; pone el bit 6 de H
	ld a,b			;99f8
	rrca			;99f9   ; A: gira a la derecha
	rrca			;99fa   ; A: gira a la derecha
	rrca			;99fb   ; A: gira a la derecha
	and 0e0h		;99fc   ; A: solo los bits de 0xE0
	add a,c			;99fe
	ld l,a			;99ff
	ret			;9a00   ; fin de suelto_direccion
una_letra:		; La letra A, con su color
	ld hl,(00304h)		;9a01   ; donde se escribe en la VRAM
	push hl			;9a04   ; guarda HL: hace falta para otra cosa
	ld l,a			;9a05
	ld h,000h		;9a06   ; H a cero, para multiplicar solo L
	add hl,hl			;9a08   ; x 8: donde se escribe en la VRAM
	add hl,hl			;9a09   ; x 8: donde se escribe en la VRAM
	add hl,hl			;9a0a   ; x 8: donde se escribe en la VRAM
	ld de,(00307h)		;9a0b   ; donde estan las letras
	add hl,de			;9a0f   ; HL + donde estan las letras
pinta_caracter:		; Ocho lineas y su color
	ex de,hl			;9a10   ; HL pasa a DE, y al reves
	pop hl			;9a11   ; HL otra vez: la direccion HL, para escribir
	call escribe_en_vram		;9a12   ; la direccion HL, para escribir
	ld bc,00898h		;9a15
pinta_caracter_1:
	ld a,(de)			;9a18   ; lee el byte que toca
	out (c),a		;9a19
	and a			;9a1b   ; mira si A es cero
	nop			;9a1c
	inc de			;9a1d   ; DE al byte siguiente, para la proxima
	djnz pinta_caracter_1		;9a1e   ; repite desde 0x9A18, B vueltas
	ld hl,(00304h)		;9a20   ; donde se escribe en la VRAM
	set 5,h		;9a23   ; pone el bit 5 de donde se escribe en la VRAM, byte alto
	call escribe_en_vram		;9a25   ; la direccion HL, para escribir
	ld a,(00306h)		;9a28   ; el color de lo que se escribe
	call traduce_color		;9a2b   ; los del Spectrum, a los del MSX
	ld b,008h		;9a2e   ; 8 vueltas
pinta_caracter_2:
	out (098h),a		;9a30   ; a la VRAM
	djnz pinta_caracter_2		;9a32   ; repite desde 0x9A30, 8 vueltas: a la VRAM
	ld hl,(00304h)		;9a34   ; donde se escribe en la VRAM
	ld bc,00040h		;9a37   ; 64: para sumarlo
	add hl,bc			;9a3a   ; donde se escribe en la VRAM + 64: para sumarlo
	ld (00304h),hl		;9a3b   ; guarda donde se escribe en la VRAM
	ret			;9a3e   ; fin de pinta_caracter
un_dibujo_de_8:		; El caracter HL
	ld de,(00304h)		;9a3f   ; donde se escribe en la VRAM
	push de			;9a43   ; guarda DE: se saca mas adelante, en otra parte
	jp pinta_caracter		;9a44   ; ocho lineas y su color
hay_tecla:		; NZ si se pulsa cualquiera
	ld c,000h		;9a47
hay_tecla_1:
	ld a,c			;9a49
	out (0aah),a		;9a4a
	in a,(0a9h)		;9a4c
	cp 0ffh		;9a4e   ; es 0xFF?
	ret nz			;9a50   ; sale de hay_tecla si no es igual
	inc c			;9a51
	ld a,009h		;9a52
	cp c			;9a54
	ret z			;9a55   ; sale de hay_tecla si es igual
	jr hay_tecla_1		;9a56   ; atras, a 0x9A49
espera_que_pulsen:		; Una tecla
	call hay_tecla		;9a58   ; NZ si se pulsa cualquiera
	ret nz			;9a5b   ; sale de espera_que_pulsen si hay_tecla vuelve con NZ
	jr espera_que_pulsen		;9a5c   ; una tecla
espera_que_suelten:		; Todas
	call hay_tecla		;9a5e   ; NZ si se pulsa cualquiera
	ret z			;9a61   ; sale de espera_que_suelten si hay_tecla vuelve con Z
	jr espera_que_suelten		;9a62   ; todas
pantalla_en_grafico:		; La prepara
	jp prepara_la_vram		;9a64   ; SCREEN 2, todo a cero
suelto_limpia_cuadro:		; Borraria 0x5800, como en un Spectrum; nadie lo llama
	ld (00300h),sp		;9a67   ; guarda la pila, guardada
	ld de,00000h		;9a6b
	ld sp,05800h		;9a6e
	ld b,0c0h		;9a71   ; 192 vueltas
suelto_limpia_cuadro_1:
	push de			;9a73   ; guarda DE: se saca mas adelante, en otra parte
	push de			;9a74   ; guarda DE: se saca mas adelante, en otra parte
	push de			;9a75   ; guarda DE: se saca mas adelante, en otra parte
	push de			;9a76   ; guarda DE: se saca mas adelante, en otra parte
	push de			;9a77   ; guarda DE: se saca mas adelante, en otra parte
	push de			;9a78   ; guarda DE: se saca mas adelante, en otra parte
	push de			;9a79   ; guarda DE: se saca mas adelante, en otra parte
	push de			;9a7a   ; guarda DE: se saca mas adelante, en otra parte
	push de			;9a7b   ; guarda DE: se saca mas adelante, en otra parte
	push de			;9a7c   ; guarda DE: se saca mas adelante, en otra parte
	push de			;9a7d   ; guarda DE: se saca mas adelante, en otra parte
	push de			;9a7e   ; guarda DE: se saca mas adelante, en otra parte
	push de			;9a7f   ; guarda DE: se saca mas adelante, en otra parte
	push de			;9a80   ; guarda DE: se saca mas adelante, en otra parte
	push de			;9a81   ; guarda DE: se saca mas adelante, en otra parte
	push de			;9a82   ; guarda DE: se saca mas adelante, en otra parte
	djnz suelto_limpia_cuadro_1		;9a83   ; repite desde 0x9A73, 192 vueltas
	ld d,a			;9a85
	ld e,a			;9a86
	ld sp,05b00h		;9a87
	ld b,018h		;9a8a   ; 24 vueltas
suelto_limpia_cuadro_2:
	push de			;9a8c   ; guarda DE: se saca mas adelante, en otra parte
	push de			;9a8d   ; guarda DE: se saca mas adelante, en otra parte
	push de			;9a8e   ; guarda DE: se saca mas adelante, en otra parte
	push de			;9a8f   ; guarda DE: se saca mas adelante, en otra parte
	push de			;9a90   ; guarda DE: se saca mas adelante, en otra parte
	push de			;9a91   ; guarda DE: se saca mas adelante, en otra parte
	push de			;9a92   ; guarda DE: se saca mas adelante, en otra parte
	push de			;9a93   ; guarda DE: se saca mas adelante, en otra parte
	push de			;9a94   ; guarda DE: se saca mas adelante, en otra parte
	push de			;9a95   ; guarda DE: se saca mas adelante, en otra parte
	push de			;9a96   ; guarda DE: se saca mas adelante, en otra parte
	push de			;9a97   ; guarda DE: se saca mas adelante, en otra parte
	push de			;9a98   ; guarda DE: se saca mas adelante, en otra parte
	push de			;9a99   ; guarda DE: se saca mas adelante, en otra parte
	push de			;9a9a   ; guarda DE: se saca mas adelante, en otra parte
	push de			;9a9b   ; guarda DE: se saca mas adelante, en otra parte
	djnz suelto_limpia_cuadro_2		;9a9c   ; repite desde 0x9A8C, 24 vueltas
	ld sp,(00300h)		;9a9e   ; la pila, guardada
	ret			;9aa2   ; fin de suelto_limpia_cuadro

; ----------------------------------------------------------------------
; DATOS suelto_9AA3: Restos
;   0x9aa3..0x9aaa  (7 bytes)
DATA_suelto_9AA3:
	defb 0edh,073h,000h,003h,0c3h,085h,09ah	; 9aa3

; ======================================================================
; CODIGO 0x9aaa..0x9af1  (71 bytes)
; ======================================================================


hueco_1:		; Un RET
	ret			;9aaa   ; un RET: aqui hubo una rutina
suelto_copia_colores:		; Copiaria los atributos de un Spectrum; nadie lo llama
	ld hl,05800h		;9aab
	ld de,0a03fh		;9aae   ; la rutina: los tres letreros
	ld bc,00300h		;9ab1   ; la pila, guardada
	ldir		;9ab4   ; copia BC bytes de HL a DE en: los tres letreros
	ret			;9ab6   ; fin de suelto_copia_colores
colores_otra_vez:		; Los de la ventana
	jp colores_del_cuadro		;9ab7   ; los de la ventana, de las tres zonas de la pantalla
menu:		; Las teclas del 1 al 5, y la musica mientras
	ld a,000h		;9aba
	out (0aah),a		;9abc
	in a,(0a9h)		;9abe
	bit 0,a		;9ac0   ; bit 0 de A?
	ret z			;9ac2   ; sale de menu si es cero
	bit 1,a		;9ac3   ; bit 1 de A?
	jp z,menu_cambia_rival		;9ac5   ; no: calla la musica y cambia
	bit 2,a		;9ac8   ; bit 2 de A?
	jp z,elige_los_controles		;9aca   ; no: teclado, redefinir o joystick
	bit 3,a		;9acd   ; bit 3 de A?
	jp z,cambia_los_nombres		;9acf   ; no: cinco letras cada uno
	bit 4,a		;9ad2   ; bit 4 de A?
	jp z,elige_la_duracion		;9ad4   ; no: los segundos del asalto, y cuantos
	ld hl,(09af1h)		;9ad7   ; cuenta entre pasos de la musica del menu
	inc hl			;9ada   ; HL al byte siguiente de cuenta entre pasos de la musica del menu
	ld (09af1h),hl		;9adb   ; guarda cuenta entre pasos de la musica del menu
	ld de,00140h		;9ade   ; 320: para restarlo
	or a			;9ae1   ; sin acarreo, para restar bien
	sbc hl,de		;9ae2   ; cuenta entre pasos de la musica del menu - 320: para restarlo
	jr c,menu		;9ae4   ; si: las teclas del 1 al 5, y la musica mientras
	ld hl,00000h		;9ae6
	ld (09af1h),hl		;9ae9   ; guarda cuenta entre pasos de la musica del menu
	call toca		;9aec   ; un paso de los tres canales
	jr menu		;9aef   ; las teclas del 1 al 5, y la musica mientras

; ----------------------------------------------------------------------
; DATOS cuenta_del_menu: Cuando toca un paso de musica
;   0x9af1..0x9af3  (2 bytes)
DATA_cuenta_del_menu:
	defb 000h,000h	; 9af1

; ======================================================================
; CODIGO 0x9af3..0x9ce8  (501 bytes)
; ======================================================================


elige_la_duracion:		; Los segundos del asalto, y cuantos
	call silencio		;9af3   ; las tres voces, a nada
	call pinta_el_tablero		;9af6   ; A la altura que lleve
	ld de,06515h		;9af9   ; 1
	call escribe		;9afc   ; el texto DE
	call espera_una_tecla		;9aff   ; que se suelten todas y se pulse una
menu_de_minutos:		; Del 1 al 4
	ld a,000h		;9b02
	out (0aah),a		;9b04
	in a,(0a9h)		;9b06
	bit 1,a		;9b08   ; bit 1 de A?
	jp z,menu_de_minutos_1		;9b0a   ; no: adelante, a 0x9B1E: lo que dura un asalto
	bit 2,a		;9b0d   ; bit 2 de A?
	jp z,duracion_elegida_3		;9b0f   ; no: adelante, a 0x9B58
	bit 3,a		;9b12   ; bit 3 de A?
	jp z,duracion_elegida_4		;9b14   ; no: adelante, a 0x9B5D
	bit 4,a		;9b17   ; bit 4 de A?
	jp z,duracion_elegida_5		;9b19   ; no: adelante, a 0x9B62
	jr menu_de_minutos		;9b1c   ; del 1 al 4
menu_de_minutos_1:
	ld hl,03000h		;9b1e
elige_los_asaltos:		; Del 1 al 3
	ld (0030ch),hl		;9b21   ; guarda lo que dura un asalto
	call pinta_el_tablero		;9b24   ; A la altura que lleve
	ld de,06571h		;9b27   ; 1
	call escribe		;9b2a   ; el texto DE
	call espera_una_tecla		;9b2d   ; que se suelten todas y se pulse una
elige_los_asaltos_1:
	ld a,000h		;9b30
	out (0aah),a		;9b32
	in a,(0a9h)		;9b34
	bit 1,a		;9b36   ; bit 1 de A?
	jp z,duracion_elegida_2		;9b38   ; no: adelante, a 0x9B54
	bit 2,a		;9b3b   ; bit 2 de A?
	jp z,duracion_elegida_1		;9b3d   ; no: adelante, a 0x9B50
	bit 3,a		;9b40   ; bit 3 de A?
	jp z,elige_los_asaltos_2		;9b42   ; no: adelante, a 0x9B47: cuantos asaltos son
	jr elige_los_asaltos_1		;9b45   ; atras, a 0x9B30
elige_los_asaltos_2:
	ld a,012h		;9b47   ; 0x12, para cuantos asaltos son
duracion_elegida:		; Y vuelve al menu
	ld (090d1h),a		;9b49   ; guarda cuantos asaltos son
	pop bc			;9b4c   ; saca BC, que se guardo antes de llegar aqui
	jp menu_otra_vez		;9b4d   ; quien es el rival, y el cartel
duracion_elegida_1:
	ld a,006h		;9b50
	jr duracion_elegida		;9b52   ; Y vuelve al menu
duracion_elegida_2:
	ld a,003h		;9b54
	jr duracion_elegida		;9b56   ; Y vuelve al menu
duracion_elegida_3:
	ld hl,06000h		;9b58
	jr elige_los_asaltos		;9b5b   ; del 1 al 3
duracion_elegida_4:
	ld hl,06001h		;9b5d
	jr elige_los_asaltos		;9b60   ; del 1 al 3
duracion_elegida_5:
	ld hl,06002h		;9b62
	jr elige_los_asaltos		;9b65   ; del 1 al 3
de_que_jugador:		; El primero o el segundo
	call pinta_el_tablero		;9b67   ; A la altura que lleve
	ld de,063d0h		;9b6a   ; 1
	call escribe		;9b6d   ; el texto DE
	call espera_que_suelten		;9b70   ; todas
de_que_jugador_1:
	ld a,000h		;9b73
	out (0aah),a		;9b75
	in a,(0a9h)		;9b77
	bit 1,a		;9b79   ; bit 1 de A?
	jp z,de_que_jugador_2		;9b7b   ; no: adelante, a 0x9B86: de que jugador es el menu
	bit 2,a		;9b7e   ; bit 2 de A?
	jp z,jugador_elegido_2		;9b80   ; no: adelante, a 0x9BA1
	jp de_que_jugador_1		;9b83   ; atras, a 0x9B73
de_que_jugador_2:
	ld a,001h		;9b86   ; 1, para de que jugador es el menu
jugador_elegido:		; Su letrero
	ld (0a403h),a		;9b88   ; guarda de que jugador es el menu
	call pinta_el_tablero		;9b8b   ; A la altura que lleve
	ld a,(0a403h)		;9b8e   ; de que jugador es el menu
	cp 001h		;9b91   ; de que jugador es el menu: 1?
	jr nz,jugador_elegido_1		;9b93   ; no: adelante, a 0x9B9B: SEGUNDO JUGADOR
	ld de,06380h		;9b95   ; PRIMER JUGADOR
	jp escribe		;9b98   ; el texto DE
jugador_elegido_1:
	ld de,06395h		;9b9b   ; SEGUNDO JUGADOR
	jp escribe		;9b9e   ; el texto DE
jugador_elegido_2:
	ld a,002h		;9ba1
	jr jugador_elegido		;9ba3   ; su letrero
elige_los_controles:		; Teclado, redefinir o joystick
	call silencio		;9ba5   ; las tres voces, a nada
	call de_que_jugador		;9ba8   ; el primero o el segundo
	ld hl,06437h		;9bab
	ld (hl),033h		;9bae
	inc hl			;9bb0   ; HL al byte siguiente, para la proxima
	inc hl			;9bb1   ; HL al byte siguiente, para la proxima
	inc hl			;9bb2   ; HL al byte siguiente, que es el que toca
	ld (hl),02eh		;9bb3
	inc hl			;9bb5   ; HL al byte siguiente, que es el que toca
	ld (hl),02dh		;9bb6
	xor a			;9bb8   ; A a cero, para 1 si el joystick ya lo lleva el otro
	ld (0a414h),a		;9bb9   ; guarda 1 si el joystick ya lo lleva el otro
	ld a,(0a403h)		;9bbc   ; de que jugador es el menu
	cp 001h		;9bbf   ; de que jugador es el menu: 1?
	jr nz,elige_los_controles_1		;9bc1   ; no: adelante, a 0x9BC8
	ld a,(00018h)		;9bc3
	jr elige_los_controles_2		;9bc6   ; adelante, a 0x9BCB
elige_los_controles_1:
	ld a,(0000ch)		;9bc8
elige_los_controles_2:
	cp 002h		;9bcb   ; 2?
	jr nz,elige_los_controles_3		;9bcd   ; no: adelante, a 0x9BE1: 1
	ld hl,06437h		;9bcf
	ld (hl),020h		;9bd2
	inc hl			;9bd4   ; HL al byte siguiente, para la proxima
	inc hl			;9bd5   ; HL al byte siguiente, para la proxima
	inc hl			;9bd6   ; HL al byte siguiente, que es el que toca
	ld (hl),020h		;9bd7
	inc hl			;9bd9   ; HL al byte siguiente, que es el que toca
	ld (hl),020h		;9bda
	ld a,001h		;9bdc   ; 1, para 1 si el joystick ya lo lleva el otro
	ld (0a414h),a		;9bde   ; guarda 1 si el joystick ya lo lleva el otro
elige_los_controles_3:
	ld de,06408h		;9be1   ; 1
	call escribe		;9be4   ; el texto DE
	call espera_que_suelten		;9be7   ; todas
menu_de_controles:		; Del 1 al 3
	ld a,000h		;9bea
	out (0aah),a		;9bec
	in a,(0a9h)		;9bee
	bit 1,a		;9bf0   ; bit 1 de A?
	jr z,controles_teclado		;9bf2   ; no: sus teclas
	bit 2,a		;9bf4   ; bit 2 de A?
	jr z,controles_redefinir		;9bf6   ; no: pide las seis
	bit 3,a		;9bf8   ; bit 3 de A?
	jr z,controles_joystick		;9bfa   ; no: solo para uno de los dos
	jp menu_de_controles		;9bfc   ; del 1 al 3
controles_redefinir:		; Pide las seis
	call pinta_el_tablero		;9bff   ; A la altura que lleve
	call redefine		;9c02   ; las seis teclas, una a una
controles_teclado:		; Sus teclas
	ld a,(0a403h)		;9c05   ; de que jugador es el menu
	cp 001h		;9c08   ; de que jugador es el menu: 1?
	jr nz,controles_teclado_1		;9c0a   ; no: adelante, a 0x9C1A: lo mismo
	ld hl,05dc3h		;9c0c   ; PAUSA, FUEGO, ARRIBA, ABAJO, IZQUIERDA, DERECHA
	ld (07811h),hl		;9c0f   ; lo escribe dentro de la instruccion de 0x7810
	ld hl,09ceah		;9c12   ; la rutina: E
	ld (07817h),hl		;9c15   ; lo escribe dentro de la instruccion de 0x7816
	jr controles_teclado_2		;9c18   ; adelante, a 0x9C26: A la altura que lleve
controles_teclado_1:
	ld hl,05dcfh		;9c1a   ; lo mismo
	ld (077edh),hl		;9c1d   ; lo escribe dentro de la instruccion de 0x77EC
	ld hl,09ceah		;9c20   ; la rutina: E
	ld (077f3h),hl		;9c23   ; lo escribe dentro de la instruccion de 0x77F2
controles_teclado_2:
	pop bc			;9c26   ; saca BC, que se guardo antes de llegar aqui
	call pinta_el_tablero		;9c27   ; A la altura que lleve
	ld a,(0a403h)		;9c2a   ; de que jugador es el menu
	cp 001h		;9c2d   ; de que jugador es el menu: 1?
	jr nz,controles_teclado_3		;9c2f   ; no: adelante, a 0x9C39
	ld a,001h		;9c31
	ld (0000ch),a		;9c33
	jp menu_otra_vez		;9c36   ; quien es el rival, y el cartel
controles_teclado_3:
	ld a,001h		;9c39
	ld (00018h),a		;9c3b
	jp menu_otra_vez		;9c3e   ; quien es el rival, y el cartel
controles_joystick:		; Solo para uno de los dos
	ld a,(0a414h)		;9c41   ; 1 si el joystick ya lo lleva el otro
	and a			;9c44   ; es cero? (1 si el joystick ya lo lleva el otro)
	jp nz,menu_de_controles		;9c45   ; no: del 1 al 3
	ld a,(0a403h)		;9c48   ; de que jugador es el menu
	cp 001h		;9c4b   ; de que jugador es el menu: 1?
	jr nz,controles_joystick_1		;9c4d   ; no: adelante, a 0x9C57: la rutina: lo mismo, del primer mando
	ld hl,09d0bh		;9c4f   ; la rutina: lo mismo, del primer mando
	ld (07817h),hl		;9c52   ; lo escribe dentro de la instruccion de 0x7816
	jr controles_joystick_2		;9c55   ; adelante, a 0x9C5D: A la altura que lleve
controles_joystick_1:
	ld hl,09d0bh		;9c57   ; la rutina: lo mismo, del primer mando
	ld (077f3h),hl		;9c5a   ; lo escribe dentro de la instruccion de 0x77F2
controles_joystick_2:
	pop bc			;9c5d   ; saca BC, que se guardo antes de llegar aqui
	call pinta_el_tablero		;9c5e   ; A la altura que lleve
	ld a,(0a403h)		;9c61   ; de que jugador es el menu
	cp 001h		;9c64   ; de que jugador es el menu: 1?
	jr nz,controles_joystick_3		;9c66   ; no: adelante, a 0x9C70
	ld a,002h		;9c68
	ld (0000ch),a		;9c6a
	jp menu_otra_vez		;9c6d   ; quien es el rival, y el cartel
controles_joystick_3:
	ld a,002h		;9c70
	ld (00018h),a		;9c72
	jp menu_otra_vez		;9c75   ; quien es el rival, y el cartel
cambia_los_nombres:		; Cinco letras cada uno
	call silencio		;9c78   ; las tres voces, a nada
	call de_que_jugador		;9c7b   ; el primero o el segundo
	ld de,06aaah		;9c7e   ; PLAYER1
	call escribe		;9c81   ; el texto DE
	ld de,06ac5h		;9c84   ; SPARR
	ld hl,0617fh		;9c87   ; el nombre del primero
	ld a,(0a403h)		;9c8a   ; de que jugador es el menu
	cp 001h		;9c8d   ; de que jugador es el menu: 1?
	jr z,cambia_los_nombres_1		;9c8f   ; si: adelante, a 0x9C97: el texto DE
	ld de,06ad3h		;9c91   ; POLI
	ld hl,0618ah		;9c94   ; el nombre del segundo
cambia_los_nombres_1:
	push hl			;9c97   ; guarda HL mientras llama a escribe
	call escribe		;9c98   ; el texto DE
	pop hl			;9c9b   ; HL otra vez: 5 vueltas
	ld b,005h		;9c9c   ; 5 vueltas
cambia_los_nombres_2:
	push bc			;9c9e   ; guarda BC mientras llama a desmarca_las_teclas y lee_una_tecla
	push hl			;9c9f   ; guarda HL mientras llama a desmarca_las_teclas y lee_una_tecla
	ld hl,00000h		;9ca0
	call desmarca_las_teclas		;9ca3   ; ninguna repetida
	call lee_una_tecla		;9ca6   ; la que se pulse, si no estaba ya
	ld a,(05dfdh)		;9ca9   ; la letra de la tecla
	cp 024h		;9cac   ; la letra de la tecla: 0x24?
	jr nz,cambia_los_nombres_3		;9cae   ; no: adelante, a 0x9CB2: la letra A, con su color
	ld a,020h		;9cb0   ; la letra: 0x20
cambia_los_nombres_3:
	pop hl			;9cb2   ; HL otra vez: la letra A, con su color
	ld (hl),a			;9cb3   ; lo guarda donde apunta HL
	inc hl			;9cb4   ; HL al byte siguiente, para la proxima
	push hl			;9cb5   ; guarda HL mientras llama a una_letra
	call una_letra		;9cb6   ; la letra A, con su color
	pop hl			;9cb9   ; HL otra vez: el nombre del primero
	pop bc			;9cba   ; BC otra vez: el nombre del primero
	djnz cambia_los_nombres_2		;9cbb   ; repite desde 0x9C9E, 5 vueltas: ninguna repetida
	ld hl,0617fh		;9cbd   ; el nombre del primero
	ld de,06ad8h		;9cc0
	ld bc,00005h		;9cc3   ; 5 bytes
	ldir		;9cc6   ; copia el nombre del primero
	ld hl,0618ah		;9cc8   ; el nombre del segundo
	ld de,06acah		;9ccb
	ld bc,00005h		;9cce   ; 5 bytes
	ldir		;9cd1   ; copia el nombre del segundo
	ld de,0617ah		;9cd3   ; POLI
	call escribe		;9cd6   ; el texto DE
	ld de,06185h		;9cd9   ; SPARR
	call escribe		;9cdc   ; el texto DE
	call espera_una_tecla		;9cdf   ; que se suelten todas y se pulse una
	call pinta_el_tablero		;9ce2   ; A la altura que lleve
	jp menu_otra_vez		;9ce5   ; quien es el rival, y el cartel

; ----------------------------------------------------------------------
; DATOS que_teclas: La lista que se mira
;   0x9ce8..0x9cea  (2 bytes)
DATA_que_teclas:
	defb 0c3h,05dh	; 9ce8

; ======================================================================
; CODIGO 0x9cea..0x9f43  (601 bytes)
; ======================================================================


lee_teclas:		; E: PAUSA, FUEGO, ARRIBA, ABAJO, IZQUIERDA, DERECHA
	push ix		;9cea   ; guarda IX: el bucle lo gasta
	ld ix,(09ce8h)		;9cec   ; las teclas que se miran
	ld b,006h		;9cf0   ; 6 vueltas
lee_teclas_1:
	ld a,(ix+000h)		;9cf2   ; la fila del teclado
	out (0aah),a		;9cf5
	in a,(0a9h)		;9cf7
	and (ix+001h)		;9cf9   ; el bit de la tecla
	jr nz,lee_teclas_2		;9cfc   ; no: adelante, a 0x9CFF
	scf			;9cfe   ; acarreo: lee_teclas dice que no
lee_teclas_2:
	rl c		;9cff   ; C: a la izquierda, con el acarreo
	inc ix		;9d01   ; IX al byte siguiente
	inc ix		;9d03   ; IX al byte siguiente
	djnz lee_teclas_1		;9d05   ; repite desde 0x9CF2, 6 vueltas: la fila del teclado
	ld e,c			;9d07
	pop ix		;9d08   ; IX otra vez, como en 0x9CEA
	ret			;9d0a   ; fin de lee_teclas
lee_joystick:		; Lo mismo, del primer mando
	ld a,007h		;9d0b
	out (0a0h),a		;9d0d   ; elige el registro del PSG
	in a,(0a2h)		;9d0f
	or 0c0h		;9d11   ; A, con los bits de 0xC0 puestos
	push af			;9d13   ; guarda A y banderas: hace falta para otra cosa (elige el registro del PSG)
	ld a,007h		;9d14
	out (0a0h),a		;9d16   ; elige el registro del PSG
	pop af			;9d18   ; A y banderas otra vez: su valor
	out (0a1h),a		;9d19   ; su valor
	ld a,00eh		;9d1b
	out (0a0h),a		;9d1d   ; elige el registro del PSG
	in a,(0a2h)		;9d1f
	ld e,000h		;9d21
	rra			;9d23   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,lee_joystick_1		;9d24   ; si: adelante, a 0x9D28
	set 3,e		;9d26   ; pone el bit 3 de E
lee_joystick_1:
	rra			;9d28   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,lee_joystick_2		;9d29   ; si: adelante, a 0x9D2D
	set 2,e		;9d2b   ; pone el bit 2 de E
lee_joystick_2:
	rra			;9d2d   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,lee_joystick_3		;9d2e   ; si: adelante, a 0x9D32
	set 1,e		;9d30   ; pone el bit 1 de E
lee_joystick_3:
	rra			;9d32   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,lee_joystick_4		;9d33   ; si: adelante, a 0x9D37
	set 0,e		;9d35   ; pone el bit 0 de E
lee_joystick_4:
	rra			;9d37   ; A: a la derecha: el bit 0 sale al acarreo
	ret c			;9d38   ; sale de lee_joystick si hay acarreo
	set 4,e		;9d39   ; pone el bit 4 de E
	ret			;9d3b   ; fin de lee_joystick
azar:		; Con el registro R y lo que haya en la memoria
	ld a,r		;9d3c
	and 07fh		;9d3e   ; A: solo los bits de 0x7F
	ld h,a			;9d40
	ld a,r		;9d41
	ld l,a			;9d43
	ld a,r		;9d44
	xor (hl)			;9d46
	ret			;9d47   ; fin de azar
tablero_entero:		; Cuando ya esta abajo del todo
	ld (00300h),sp		;9d48   ; guarda la pila, guardada
	ld a,013h		;9d4c   ; 0x13, para 0 si la imagen es de un solo color
	ld (09496h),a		;9d4e   ; 0 si la imagen es de un solo color
	ld de,05019h		;9d51   ; uno por caracter, a la manera del Spectrum
	ld hl,00000h		;9d54   ; direccion de la VRAM: 0
	ld bc,02008h		;9d57   ; columnas 32, lineas 8
	call pinta_colores		;9d5a   ; los de un rectangulo de caracteres
	ld hl,00000h		;9d5d   ; direccion de la VRAM: 0
	ld de,03f19h		;9d60   ; donde se monta la escena
	call vuelca_una_fila		;9d63   ; una linea de 32 caracteres
	ld sp,(00300h)		;9d66   ; la pila, guardada
	ld bc,00104h		;9d6a   ; linea 1, columna 4
	call cursor_en		;9d6d   ; la direccion de la linea B y la columna C
	ld hl,05249h		;9d70   ; el dibujo: 0x5249
	call un_dibujo_de_8		;9d73   ; el caracter HL
	ld b,017h		;9d76   ; 23 vueltas
tablero_entero_1:
	ld hl,05251h		;9d78   ; el dibujo: 0x5251
	inc de			;9d7b   ; DE al byte siguiente, para la proxima
	push de			;9d7c   ; guarda DE mientras llama a un_dibujo_de_8
	push bc			;9d7d   ; guarda BC mientras llama a un_dibujo_de_8
	call un_dibujo_de_8		;9d7e   ; el caracter HL
	pop bc			;9d81   ; BC otra vez: el caracter HL
	pop de			;9d82   ; DE otra vez: el caracter HL
	djnz tablero_entero_1		;9d83   ; repite desde 0x9D78, 23 vueltas: el caracter HL
	ld hl,05259h		;9d85   ; el dibujo: 0x5259
	call un_dibujo_de_8		;9d88   ; el caracter HL
	ld bc,00008h		;9d8b   ; linea 0, columna 8
	call cursor_en		;9d8e   ; la direccion de la linea B y la columna C
	ld hl,05239h		;9d91   ; once dibujos de 8 por 8
	call un_dibujo_de_8		;9d94   ; el caracter HL
	ld bc,00017h		;9d97   ; linea 0, columna 23
	call cursor_en		;9d9a   ; la direccion de la linea B y la columna C
	ld hl,05239h		;9d9d   ; once dibujos de 8 por 8
	call un_dibujo_de_8		;9da0   ; el caracter HL
	ld bc,00108h		;9da3   ; linea 1, columna 8
	call cursor_en		;9da6   ; la direccion de la linea B y la columna C
	ld hl,05241h		;9da9   ; el dibujo: 0x5241
	call un_dibujo_de_8		;9dac   ; el caracter HL
	ld bc,00117h		;9daf   ; linea 1, columna 23
	call cursor_en		;9db2   ; la direccion de la linea B y la columna C
	ld hl,05241h		;9db5   ; el dibujo: 0x5241
	jp un_dibujo_de_8		;9db8   ; el caracter HL
raya_de_abajo:		; El borde del tablero
	ld hl,05279h		;9dbb   ; el dibujo: 0x5279
	push de			;9dbe   ; guarda DE mientras llama a un_dibujo_de_8
	call un_dibujo_de_8		;9dbf   ; el caracter HL
	pop de			;9dc2   ; DE otra vez: 23 vueltas
	ld b,017h		;9dc3   ; 23 vueltas
raya_de_abajo_1:
	ld hl,05281h		;9dc5   ; el dibujo: 0x5281
	inc de			;9dc8   ; DE al byte siguiente, para la proxima
	push de			;9dc9   ; guarda DE mientras llama a un_dibujo_de_8
	push bc			;9dca   ; guarda BC mientras llama a un_dibujo_de_8
	call un_dibujo_de_8		;9dcb   ; el caracter HL
	pop bc			;9dce   ; BC otra vez, como en 0x9DCA
	pop de			;9dcf   ; DE otra vez, como en 0x9DC9
	djnz raya_de_abajo_1		;9dd0   ; repite desde 0x9DC5, 23 vueltas: el caracter HL
	ld hl,05261h		;9dd2   ; el dibujo: 0x5261
	jp un_dibujo_de_8		;9dd5   ; el caracter HL
pinta_el_tablero:		; A la altura que lleve
	ld a,045h		;9dd8   ; 0x45, para el color de lo que se escribe
	ld (00306h),a		;9dda   ; guarda el color de lo que se escribe
	ld a,(0a409h)		;9ddd   ; hasta donde ha bajado el tablero
	ld b,a			;9de0   ; hasta donde ha bajado el tablero, a B
	ld c,004h		;9de1   ; columna: 4
	call cursor_en		;9de3   ; la direccion de la linea B y la columna C
	call raya_del_tablero		;9de6   ; una linea de 24 dibujos
	ld a,(0a409h)		;9de9   ; hasta donde ha bajado el tablero
	cp 000h		;9dec   ; hasta donde ha bajado el tablero: 0?
	ret z			;9dee   ; sale de pinta_el_tablero si es igual (hasta donde ha bajado el tablero)
	dec a			;9def   ; hasta donde ha bajado el tablero - 1
	jr z,pinta_el_tablero_2		;9df0   ; si: adelante, a 0x9E07: la direccion de la linea B y la columna C
	ld b,a			;9df2   ; hasta donde ha bajado el tablero, a B
pinta_el_tablero_1:
	push bc			;9df3   ; guarda BC mientras llama a cursor_en y raya_de_abajo
	ld c,004h		;9df4   ; columna: 4
	call cursor_en		;9df6   ; la direccion de la linea B y la columna C
	call raya_de_abajo		;9df9   ; el borde del tablero
	pop bc			;9dfc   ; BC otra vez: hasta donde ha bajado el tablero
	djnz pinta_el_tablero_1		;9dfd   ; repite desde 0x9DF3, B vueltas: la direccion de la linea B y la columna
	ld a,(0a409h)		;9dff   ; hasta donde ha bajado el tablero
	cp 00fh		;9e02   ; hasta donde ha bajado el tablero: 0x0F?
	jp z,tablero_entero		;9e04   ; si: cuando ya esta abajo del todo
pinta_el_tablero_2:
	ld bc,00004h		;9e07   ; linea 0, columna 4
	call cursor_en		;9e0a   ; la direccion de la linea B y la columna C
	jp raya_de_abajo		;9e0d   ; el borde del tablero
deja_ver_una_linea:		; Lo que habia detras del tablero
	ld a,(0a409h)		;9e10   ; hasta donde ha bajado el tablero
	cp 00fh		;9e13   ; hasta donde ha bajado el tablero: 0x0F?
	ret z			;9e15   ; sale de deja_ver_una_linea si es igual (hasta donde ha bajado el tablero)
	ld a,(0a409h)		;9e16   ; hasta donde ha bajado el tablero
	inc a			;9e19   ; hasta donde ha bajado el tablero + 1
	ld b,a			;9e1a   ; hasta donde ha bajado el tablero, a B
	ld c,000h		;9e1b   ; columna: 0
	call cursor_en		;9e1d   ; la direccion de la linea B y la columna C
	ld a,(0a409h)		;9e20   ; hasta donde ha bajado el tablero
	inc a			;9e23   ; hasta donde ha bajado el tablero + 1
	ld h,a			;9e24   ; hasta donde ha bajado el tablero, a H
	ld l,000h		;9e25
	ld de,03f19h		;9e27   ; donde se monta la escena
	add hl,de			;9e2a   ; HL + donde se monta la escena
	ex de,hl			;9e2b   ; HL pasa a DE: donde se monta la escena
	ld hl,(00304h)		;9e2c   ; donde se escribe en la VRAM
	call vuelca_una_fila		;9e2f   ; una linea de 32 caracteres
	ld a,00dh		;9e32   ; 0x0D, para 0 si la imagen es de un solo color
	ld (09496h),a		;9e34   ; 0 si la imagen es de un solo color
	ld a,(0a409h)		;9e37   ; hasta donde ha bajado el tablero
	inc a			;9e3a   ; hasta donde ha bajado el tablero + 1
por_32:		; HL = A x 32
	ld h,000h		;9e3b   ; H a cero, para multiplicar solo L
	ld l,a			;9e3d   ; hasta donde ha bajado el tablero, a L
	add hl,hl			;9e3e   ; x 32: hasta donde ha bajado el tablero
	add hl,hl			;9e3f   ; x 32: hasta donde ha bajado el tablero
	add hl,hl			;9e40   ; x 32: hasta donde ha bajado el tablero
	add hl,hl			;9e41   ; HL x 2, y quedan 1
	add hl,hl			;9e42   ; HL x 2, y ya esta
	ld de,05019h		;9e43   ; uno por caracter, a la manera del Spectrum
	add hl,de			;9e46   ; HL + uno por caracter
	ex de,hl			;9e47   ; HL pasa a DE: uno por caracter, a la manera del Spectrum
	ld bc,02008h		;9e48   ; columnas 32, lineas 8
	ld hl,(00304h)		;9e4b   ; donde se escribe en la VRAM
	jp pinta_colores		;9e4e   ; los de un rectangulo de caracteres
pinta_poste:		; Una pieza sin correr, en la ventana
	ld (00300h),sp		;9e51   ; guarda la pila, guardada
	ld sp,hl			;9e55
	ex de,hl			;9e56   ; HL pasa a DE: donde se escribe en la VRAM
	pop bc			;9e57   ; saca BC, que se guardo antes de llegar aqui
	ld a,b			;9e58
	ld (09e65h),a		;9e59   ; lo escribe dentro de la instruccion de 0x9E64
pinta_poste_1:
	pop de			;9e5c   ; saca DE, que se guardo antes de llegar aqui
	ld a,(hl)			;9e5d   ; lee el byte que toca
	and e			;9e5e
	or d			;9e5f
	ld (hl),a			;9e60   ; lo guarda donde apunta HL
	inc hl			;9e61   ; HL al byte siguiente, para la proxima
	djnz pinta_poste_1		;9e62   ; repite desde 0x9E5C, B vueltas
	ld b,000h		;9e64   ; el numero se escribe aqui desde 0x9E59
	ld a,020h		;9e66   ; 0x20 menos el numero se escribe aqui desde 0x9E59
	sub b			;9e68   ; 0x20 menos el numero se escribe aqui - el numero se escribe aqui desde 0x9E59
	ld d,000h		;9e69   ; D a cero: solo cuenta E
	ld e,a			;9e6b   ; 0x20 menos el numero se - el numero se escribe, a E
	add hl,de			;9e6c   ; HL + DE
	dec c			;9e6d
	jr nz,pinta_poste_1		;9e6e   ; no: atras, a 0x9E5C
	ld sp,(00300h)		;9e70   ; la pila, guardada
	ret			;9e74   ; fin de pinta_poste
pinta_poste_reves:		; La misma, dada la vuelta
	ld (00300h),sp		;9e75   ; guarda la pila, guardada
	ld sp,hl			;9e79
	ex de,hl			;9e7a   ; HL pasa a DE: la pila, guardada
	pop bc			;9e7b   ; saca BC, que se guardo antes de llegar aqui
	ld a,b			;9e7c
	ld (09e95h),a		;9e7d   ; lo escribe dentro de la instruccion de 0x9E94
	exx			;9e80   ; cambia al otro juego de registros
	ld h,002h		;9e81
	exx			;9e83   ; vuelve a los de antes
pinta_poste_reves_1:
	pop de			;9e84   ; saca DE, que se guardo antes de llegar aqui
	ld a,(hl)			;9e85   ; lee el byte que toca
	exx			;9e86   ; cambia al otro juego de registros
	ld l,a			;9e87
	ld a,(hl)			;9e88   ; lee el byte que toca
	exx			;9e89   ; vuelve a los de antes
	and e			;9e8a
	or d			;9e8b
	exx			;9e8c   ; cambia al otro juego de registros
	ld l,a			;9e8d
	ld a,(hl)			;9e8e   ; lee el byte que toca
	exx			;9e8f   ; vuelve a los de antes
	ld (hl),a			;9e90   ; lo guarda donde apunta HL
	dec hl			;9e91   ; HL, al byte de antes
	djnz pinta_poste_reves_1		;9e92   ; repite desde 0x9E84, B vueltas
	ld b,000h		;9e94   ; el numero se escribe aqui desde 0x9E7D
	ld a,020h		;9e96
	add a,b			;9e98   ; A + el numero se escribe aqui desde 0x9E7D
	ld d,000h		;9e99   ; D a cero: solo cuenta E
	ld e,a			;9e9b
	add hl,de			;9e9c   ; HL + DE
	dec c			;9e9d
	jr nz,pinta_poste_reves_1		;9e9e   ; no: atras, a 0x9E84
	ld sp,(00300h)		;9ea0   ; la pila, guardada
	ret			;9ea4   ; fin de pinta_poste_reves
pinta_grada:		; Una imagen, en la ventana
	ld a,(hl)			;9ea5   ; lee el byte que toca
	and 03fh		;9ea6   ; A: solo los bits de 0x3F
	srl a		;9ea8   ; A: entre 2
	ld b,a			;9eaa
	inc hl			;9eab   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;9eac   ; lee el byte que toca
	and 07fh		;9ead   ; A: solo los bits de 0x7F
	ld c,a			;9eaf
	inc hl			;9eb0   ; HL al byte siguiente, para la proxima
	inc hl			;9eb1   ; HL al byte siguiente, para la proxima
	inc hl			;9eb2   ; HL al byte siguiente, para la proxima
	ex de,hl			;9eb3   ; HL pasa a DE, y al reves
	ld a,b			;9eb4
	ld (09ebfh),a		;9eb5   ; lo escribe dentro de la instruccion de 0x9EBE
pinta_grada_1:
	ld a,(de)			;9eb8   ; lee el byte que toca
	ld (hl),a			;9eb9   ; lo guarda donde apunta HL
	inc hl			;9eba   ; HL al byte siguiente, para la proxima
	inc de			;9ebb   ; DE al byte siguiente, para la proxima
	djnz pinta_grada_1		;9ebc   ; repite desde 0x9EB8, B vueltas
	ld b,000h		;9ebe   ; el numero se escribe aqui desde 0x9EB5
	ld a,020h		;9ec0   ; 0x20 menos el numero se escribe aqui desde 0x9EB5
	sub b			;9ec2   ; 0x20 menos el numero se escribe aqui - el numero se escribe aqui desde 0x9EB5
	push de			;9ec3   ; guarda DE: hace falta para otra cosa
	ld d,000h		;9ec4   ; D a cero: solo cuenta E
	ld e,a			;9ec6   ; 0x20 menos el numero se - el numero se escribe, a E
	add hl,de			;9ec7   ; HL + DE
	pop de			;9ec8   ; DE otra vez, como en 0x9EC3
	dec c			;9ec9
	jr nz,pinta_grada_1		;9eca   ; no: atras, a 0x9EB8
	ret			;9ecc   ; fin de pinta_grada
pinta_grada_reves:		; La misma, dada la vuelta
	ld a,(hl)			;9ecd   ; lee el byte que toca
	and 03fh		;9ece   ; A: solo los bits de 0x3F
	srl a		;9ed0   ; A: entre 2
	ld b,a			;9ed2
	inc hl			;9ed3   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;9ed4   ; lee el byte que toca
	and 07fh		;9ed5   ; A: solo los bits de 0x7F
	ld c,a			;9ed7
	inc hl			;9ed8   ; HL al byte siguiente, para la proxima
	inc hl			;9ed9   ; HL al byte siguiente, para la proxima
	inc hl			;9eda   ; HL al byte siguiente, para la proxima
	ex de,hl			;9edb   ; HL pasa a DE, y al reves
	ld a,b			;9edc
	ld (09eefh),a		;9edd   ; lo escribe dentro de la instruccion de 0x9EEE
	exx			;9ee0   ; cambia al otro juego de registros
	ld h,002h		;9ee1
	exx			;9ee3   ; vuelve a los de antes
pinta_grada_reves_1:
	ld a,(de)			;9ee4   ; lee el byte que toca
	exx			;9ee5   ; cambia al otro juego de registros
	ld l,a			;9ee6
	ld a,(hl)			;9ee7   ; lee el byte que toca
	exx			;9ee8   ; vuelve a los de antes
	ld (hl),a			;9ee9   ; lo guarda donde apunta HL
	dec hl			;9eea   ; HL, al byte de antes
	inc de			;9eeb   ; DE al byte siguiente, para la proxima
	djnz pinta_grada_reves_1		;9eec   ; repite desde 0x9EE4, B vueltas
	ld b,000h		;9eee   ; el numero se escribe aqui desde 0x9EDD
	ld a,020h		;9ef0
	add a,b			;9ef2   ; A + el numero se escribe aqui desde 0x9EDD
	push de			;9ef3   ; guarda DE: hace falta para otra cosa
	ld d,000h		;9ef4   ; D a cero: solo cuenta E
	ld e,a			;9ef6
	add hl,de			;9ef7   ; HL + DE
	pop de			;9ef8   ; DE otra vez, como en 0x9EF3
	dec c			;9ef9
	jr nz,pinta_grada_reves_1		;9efa   ; no: atras, a 0x9EE4
	ret			;9efc   ; fin de pinta_grada_reves
pinta_las_cuerdas:		; Las de delante, a los dos lados
	ld b,005h		;9efd   ; 5 vueltas
	ld de,0461dh		;9eff   ; donde: 0x461D
pinta_las_cuerdas_1:
	push bc			;9f02   ; guarda BC mientras llama a pinta_poste
	push de			;9f03   ; guarda DE, que saldra en HL
	ld hl,03861h		;9f04   ; 16 por 40 puntos
	call pinta_poste		;9f07   ; una pieza sin correr, en la ventana
	pop hl			;9f0a   ; HL, con lo que habia en DE
	ld de,00102h		;9f0b   ; donde: 0x0102
	add hl,de			;9f0e   ; HL + donde: 0x0102
	ex de,hl			;9f0f   ; HL pasa a DE, y al reves
	pop bc			;9f10   ; BC otra vez: 32 por 40 puntos
	djnz pinta_las_cuerdas_1		;9f11   ; repite desde 0x9F02, 5 vueltas: 16 por 40 puntos
	ld hl,03903h		;9f13   ; 32 por 40 puntos
	call pinta_poste		;9f16   ; una pieza sin correr, en la ventana
	ld b,005h		;9f19   ; 5 vueltas
	ld de,04634h		;9f1b   ; donde: 0x4634
pinta_las_cuerdas_2:
	push bc			;9f1e   ; guarda BC mientras llama a pinta_poste_reves
	push de			;9f1f   ; guarda DE, que saldra en HL
	ld hl,03861h		;9f20   ; 16 por 40 puntos
	call pinta_poste_reves		;9f23   ; la misma, dada la vuelta
	pop hl			;9f26   ; HL, con lo que habia en DE
	ld de,000feh		;9f27   ; 254: para sumarlo
	add hl,de			;9f2a   ; HL + 254: para sumarlo
	ex de,hl			;9f2b   ; HL pasa a DE, y al reves
	pop bc			;9f2c   ; BC otra vez, como en 0x9F1E
	djnz pinta_las_cuerdas_2		;9f2d   ; repite desde 0x9F1E, 5 vueltas: 16 por 40 puntos
	ret			;9f2f   ; fin de pinta_las_cuerdas
hueco_2:		; Un RET
	ret			;9f30   ; un RET: aqui hubo una rutina
colores_del_marcador:		; Los 22 caracteres de las energias
	ld a,013h		;9f31   ; 0x13, para 0 si la imagen es de un solo color
	ld (09496h),a		;9f33   ; 0 si la imagen es de un solo color
	ld de,05f1eh		;9f36   ; los 22 caracteres de las dos barras
	ld hl,01178h		;9f39   ; direccion de la VRAM: 0x1178
	ld bc,01608h		;9f3c   ; columnas 22, lineas 8
	call pinta_colores		;9f3f   ; los de un rectangulo de caracteres
	ret			;9f42   ; fin de colores_del_marcador

; ----------------------------------------------------------------------
; DATOS color_encendido: El de quien esta en el suelo
;   0x9f43..0x9f44  (1 bytes)
DATA_color_encendido:
	defb 040h	; 9f43

; ----------------------------------------------------------------------
; DATOS color_apagado: El otro
;   0x9f44..0x9f45  (1 bytes)
DATA_color_apagado:
	defb 042h	; 9f44

; ======================================================================
; CODIGO 0x9f45..0x9fcd  (136 bytes)
; ======================================================================


icono_del_que_cuenta:		; Encendido uno y apagado el otro
	ld hl,012a8h		;9f45   ; direccion de la VRAM: 0x12A8
	ld de,012b0h		;9f48
	and a			;9f4b   ; mira si A es cero
	jr nz,icono_del_que_cuenta_1		;9f4c   ; no: adelante, a 0x9F4F: el de quien esta en el suelo
	ex de,hl			;9f4e   ; HL pasa a DE, y al reves
icono_del_que_cuenta_1:
	push de			;9f4f   ; guarda DE, que saldra en HL
	ld de,09f43h		;9f50   ; el de quien esta en el suelo
	ld bc,00408h		;9f53   ; columnas 4, lineas 8
	xor a			;9f56   ; A a cero, para 0 si la imagen es de un solo color
	ld (09496h),a		;9f57   ; 0 si la imagen es de un solo color
	call pinta_colores		;9f5a   ; los de un rectangulo de caracteres
	pop hl			;9f5d   ; HL, con lo que habia en DE
	ld de,09f44h		;9f5e   ; el otro
	ld bc,00408h		;9f61   ; columnas 4, lineas 8
	jp pinta_colores		;9f64   ; los de un rectangulo de caracteres
luz_del_golpe:		; En la foto del que recibe, donde apunta el golpe
	ld hl,06150h		;9f67   ; donde se enciende, en la foto del que recibe
luz_del_golpe_1:
	srl c		;9f6a   ; C: entre 2
	jr c,luz_del_golpe_2		;9f6c   ; si: adelante, a 0x9F72
	inc hl			;9f6e   ; HL al byte siguiente de donde se enciende, en la foto del que recibe
	inc hl			;9f6f   ; HL al byte siguiente de donde se enciende, en la foto del que recibe
	jr luz_del_golpe_1		;9f70   ; atras, a 0x9F6A
luz_del_golpe_2:
	ld e,(hl)			;9f72   ; E, byte bajo de donde se enciende, en la foto del que recibe
	inc hl			;9f73   ; HL al byte siguiente de donde se enciende, en la foto del que recibe
	ld d,(hl)			;9f74   ; D, byte alto de donde se enciende, en la foto del que recibe
	ex de,hl			;9f75   ; HL pasa a DE: donde se enciende, en la foto del que recibe
	and a			;9f76   ; mira si A es cero
	jr nz,luz_del_golpe_3		;9f77   ; no: adelante, a 0x9F7D: la direccion HL, para escribir
	ld de,006c0h		;9f79   ; 1728: para sumarlo
	add hl,de			;9f7c   ; HL + 1728: para sumarlo
luz_del_golpe_3:
	set 5,h		;9f7d   ; pone el bit 5 de 1728: para sumarlo, byte alto
	call escribe_en_vram		;9f7f   ; la direccion HL, para escribir
	ld a,b			;9f82   ; color del Spectrum para traduce_color
	call traduce_color		;9f83   ; los del Spectrum, a los del MSX
	ld b,008h		;9f86   ; 8 vueltas
luz_del_golpe_4:
	out (098h),a		;9f88   ; a la VRAM
	djnz luz_del_golpe_4		;9f8a   ; repite desde 0x9F88, 8 vueltas: a la VRAM
	ret			;9f8c   ; fin de luz_del_golpe
escribe_en_vram:		; La direccion HL, para escribir
	push af			;9f8d   ; guarda A y banderas: hace falta para otra cosa (al VDP)
	in a,(099h)		;9f8e   ; al VDP
	ld a,l			;9f90
	out (099h),a		;9f91   ; al VDP
	ld a,h			;9f93
	and 07fh		;9f94   ; A: solo los bits de 0x7F
	or 040h		;9f96   ; bit 6: es para escribir
	out (099h),a		;9f98   ; al VDP
	pop af			;9f9a   ; A y banderas otra vez, como en 0x9F8D
	ret			;9f9b   ; fin de escribe_en_vram
lee_de_vram:		; La direccion HL, para leer
	push af			;9f9c   ; guarda A y banderas: hace falta para otra cosa (al VDP)
	in a,(099h)		;9f9d   ; al VDP
	ld a,l			;9f9f
	out (099h),a		;9fa0   ; al VDP
	ld a,h			;9fa2
	and 03fh		;9fa3   ; solo 14 bits de direccion
	out (099h),a		;9fa5   ; al VDP
	pop af			;9fa7   ; A y banderas otra vez, como en 0x9F9C
	ret			;9fa8   ; fin de lee_de_vram
prepara_la_vram:		; SCREEN 2, todo a cero
	call registros_del_vdp		;9fa9   ; los ocho
	call borra_los_puntos		;9fac   ; 0x0000, 0x1800 bytes y algo mas
	call nombres_por_columnas		;9faf   ; 0, 8, 16
	ld b,021h		;9fb2   ; el color: 0x21
	call colores_a		;9fb4   ; B, en los 6
	jp enciende_la_pantalla		;9fb7   ; el registro 1
registros_del_vdp:		; Los ocho
	ld c,099h		;9fba
	ld hl,09fcdh		;9fbc   ; del 7 al 0
	ld b,008h		;9fbf
registros_del_vdp_1:
	outi		;9fc1
	ld a,b			;9fc3
	or 080h		;9fc4   ; A, con los bits de 0x80 puestos
	out (c),a		;9fc6
	and 07fh		;9fc8   ; A: solo los bits de 0x7F
	jr nz,registros_del_vdp_1		;9fca   ; no: atras, a 0x9FC1
	ret			;9fcc   ; fin de registros_del_vdp

; ----------------------------------------------------------------------
; DATOS registros_vdp: Del 7 al 0
;   0x9fcd..0x9fd5  (8 bytes)
DATA_registros_vdp:
	defb 001h,007h,036h,003h,0ffh,006h,080h,002h	; 9fcd  ..6.....

; ======================================================================
; CODIGO 0x9fd5..0xa098  (195 bytes)
; ======================================================================


borra_los_puntos:		; 0x0000, 0x1800 bytes y algo mas
	ld hl,00000h		;9fd5
	ld de,04000h		;9fd8
	ld b,000h		;9fdb   ; 0 vueltas
	jr colores_a_1		;9fdd   ; adelante, a 0x9FE5: la direccion HL, para escribir
colores_a:		; B, en los 6.144
	ld hl,02000h		;9fdf   ; direccion de la VRAM: 0x2000
	ld de,01800h		;9fe2
colores_a_1:
	call escribe_en_vram		;9fe5   ; la direccion HL, para escribir
	ld c,098h		;9fe8
llena_la_vram:		; DE veces B
	out (c),b		;9fea
	dec de			;9fec   ; DE, una vuelta menos
	ld a,d			;9fed   ; queda algo en DE?
	or e			;9fee   ; cero si los dos bytes de DE lo son
	jr nz,llena_la_vram		;9fef   ; no: DE veces B
	ret			;9ff1   ; fin de llena_la_vram
nombres_por_columnas:		; 0, 8, 16... los caracteres van de arriba abajo
	ld hl,01800h		;9ff2   ; direccion de la VRAM: 0x1800
	call escribe_en_vram		;9ff5   ; la direccion HL, para escribir
	ld a,098h		;9ff8
	ld b,003h		;9ffa   ; 3 vueltas
nombres_por_columnas_1:
	xor a			;9ffc   ; A a cero, y sin acarreo
nombres_por_columnas_2:
	out (c),a		;9ffd
	add a,008h		;9fff   ; A + 8
	jr nc,nombres_por_columnas_2		;a001   ; no: atras, a 0x9FFD
	inc a			;a003
	cp 008h		;a004   ; 8?
	jr nz,nombres_por_columnas_2		;a006   ; no: atras, a 0x9FFD
	djnz nombres_por_columnas_1		;a008   ; repite desde 0x9FFC, 3 vueltas
	ret			;a00a   ; fin de nombres_por_columnas
enciende_la_pantalla:		; El registro 1
	ld c,099h		;a00b
	ld b,0e2h		;a00d
	out (c),b		;a00f
	ld b,081h		;a011
	out (c),b		;a013
	ret			;a015   ; fin de enciende_la_pantalla
cursor_en:		; La direccion de la linea B y la columna C
	ld a,b			;a016
	add a,a			;a017   ; la linea, por 8: en puntos
	add a,a			;a018   ; la linea, por 4
	add a,a			;a019   ; la linea, en puntos
	ld b,a			;a01a
	ld l,000h		;a01b
	ld a,c			;a01d
	rra			;a01e   ; A: a la derecha: el bit 0 sale al acarreo
	rr l		;a01f   ; L: a la derecha, con el acarreo
	rra			;a021   ; A: a la derecha: el bit 0 sale al acarreo
	rr l		;a022   ; L: a la derecha, con el acarreo
	and 007h		;a024   ; A: solo los bits de 7
	ld h,a			;a026
	ld a,b			;a027
	and 03fh		;a028   ; A: solo los bits de 0x3F
	or l			;a02a
	ld l,a			;a02b
	ld a,b			;a02c
	rra			;a02d   ; A: a la derecha: el bit 0 sale al acarreo
	rra			;a02e   ; A: a la derecha: el bit 0 sale al acarreo
	rra			;a02f   ; A: a la derecha: el bit 0 sale al acarreo
	and 018h		;a030   ; A: solo los bits de 0x18
	or h			;a032
	ld h,a			;a033
	push hl			;a034   ; guarda HL: hace falta para otra cosa (donde se escribe en la VRAM)
	ld de,02000h		;a035   ; 8192: para sumarlo
	add hl,de			;a038   ; HL + 8192: para sumarlo
	ex de,hl			;a039   ; HL pasa a DE, y al reves
	pop hl			;a03a   ; HL otra vez: donde se escribe en la VRAM
	ld (00304h),hl		;a03b   ; guarda donde se escribe en la VRAM
	ret			;a03e   ; fin de cursor_en
escribe_la_clave:		; Los tres letreros
	ld a,(iy+000h)		;a03f   ; la letra, o 0xFF
	or a			;a042   ; la letra, o 0xFF: es cero?
	ret z			;a043   ; sale de escribe_la_clave si es cero: la letra,
	cp 0ffh		;a044   ; es 0xFF?
	jp nz,escribe_la_clave_1		;a046   ; no: adelante, a 0xA04E: donde se escribe la letra
	call escribe_ahi		;a049   ; la orden de poner el cursor
	jr escribe_la_clave		;a04c   ; los tres letreros
escribe_la_clave_1:
	ld de,(0a5a0h)		;a04e   ; donde se escribe la letra
	call letra_de_la_clave		;a052   ; una letra
	ld de,(0a5a0h)		;a055   ; donde se escribe la letra
	push hl			;a059   ; guarda HL: hace falta para otra cosa (donde se escribe la letra)
	ld hl,00040h		;a05a   ; 0x0040: a lo que se suma
	add hl,de			;a05d   ; 0x0040: a lo que se suma + donde se escribe la letra
	ex de,hl			;a05e   ; HL pasa a DE, y al reves
	pop hl			;a05f   ; HL otra vez: donde se escribe la letra
	ld (0a5a0h),de		;a060   ; guarda donde se escribe la letra
	inc iy		;a064   ; IY al byte siguiente
	jr escribe_la_clave		;a066   ; los tres letreros
escribe_ahi:		; La orden de poner el cursor
	ld b,(iy+001h)		;a068   ; la linea
	ld c,(iy+002h)		;a06b   ; la columna
	ld de,00003h		;a06e   ; 3: para sumarlo
	add iy,de		;a071   ; IY, 3 mas: a lo que sigue
	call a_caracteres		;a073   ; de puntos a caracteres
	ld (0a5a0h),de		;a076   ; guarda donde se escribe la letra
	ret			;a07a   ; fin de escribe_ahi
letra_de_la_clave:		; Una letra
	ld (00304h),de		;a07b   ; guarda donde se escribe en la VRAM
	ld hl,05e34h		;a07f   ; los dibujos de antes del espacio
	ld (00307h),hl		;a082   ; guarda donde estan las letras
	jp una_letra		;a085   ; la letra A, con su color
a_caracteres:		; De puntos a caracteres
	srl c		;a088   ; C: entre 2
	srl b		;a08a   ; B: entre 2
	srl b		;a08c   ; B: entre 2
	srl b		;a08e   ; B: entre 2
	call cursor_en		;a090   ; la direccion de la linea B y la columna C
	ld hl,(00304h)		;a093   ; donde se escribe en la VRAM
	ex de,hl			;a096   ; HL pasa a DE: donde se escribe en la VRAM
	ret			;a097   ; fin de a_caracteres

; ----------------------------------------------------------------------
; DATOS teclas_de_la_clave: H, RETURN y los cursores
;   0xa098..0xa0a4  (12 bytes)
DATA_teclas_de_la_clave:
	defb 003h,020h,007h,080h,008h,020h,008h,040h,008h,010h,008h,080h	; a098  . ... .@....

; ======================================================================
; CODIGO 0xa0a4..0xa2f1  (589 bytes)
; ======================================================================


pide_la_clave:		; Hasta que se acierta
	di			;a0a4   ; sin interrupciones mientras: SCREEN 2, todo a cero
	ld sp,0b000h		;a0a5
	call prepara_la_vram		;a0a8   ; SCREEN 2, todo a cero
	ld a,046h		;a0ab
	call pantalla_en_grafico		;a0ad   ; la prepara
	call pregunta_de_la_clave		;a0b0   ; fila y columna al azar, y los cuatro simbolos que tocan
otro_intento:		; Vuelve a empezar, con la misma pregunta
	call pinta_los_simbolos		;a0b3   ; los diez, y los letreros
	xor a			;a0b6   ; A a cero, para donde esta el cursor
	ld (0a5a2h),a		;a0b7   ; guarda donde esta el cursor
	ld (0a5a3h),a		;a0ba   ; guarda cuantos simbolos van
	call pinta_el_cursor		;a0bd   ; en el simbolo
mira_los_cursores:		; Los cuatro, y RETURN
	ld hl,0a098h		;a0c0   ; H, RETURN y los cursores
	ld (09ce8h),hl		;a0c3   ; guarda las teclas que se miran
	call lee_teclas		;a0c6   ; E
	ld a,e			;a0c9   ; las teclas, a A
	ld (0a59fh),a		;a0ca   ; guarda las teclas pulsadas
	bit 0,a		;a0cd   ; bit 0 de las teclas?
	jr z,mira_los_cursores_1		;a0cf   ; no: adelante, a 0xA0D4: las teclas pulsadas
	call cursor_derecha		;a0d1   ; un simbolo mas
mira_los_cursores_1:
	ld a,(0a59fh)		;a0d4   ; las teclas pulsadas
	bit 1,a		;a0d7   ; bit 1 de las teclas pulsadas?
	jr z,mira_los_cursores_2		;a0d9   ; no: adelante, a 0xA0DE: las teclas pulsadas
	call cursor_izquierda		;a0db   ; un simbolo menos
mira_los_cursores_2:
	ld a,(0a59fh)		;a0de   ; las teclas pulsadas
	bit 3,a		;a0e1   ; bit 3 de las teclas pulsadas?
	jr z,mira_los_cursores_3		;a0e3   ; no: adelante, a 0xA0E8: las teclas pulsadas
	call cursor_arriba		;a0e5   ; cinco menos
mira_los_cursores_3:
	ld a,(0a59fh)		;a0e8   ; las teclas pulsadas
	bit 2,a		;a0eb   ; bit 2 de las teclas pulsadas?
	jr z,mira_los_cursores_4		;a0ed   ; no: adelante, a 0xA0F2: las teclas pulsadas
	call cursor_abajo		;a0ef   ; cinco mas
mira_los_cursores_4:
	ld a,(0a59fh)		;a0f2   ; las teclas pulsadas
	bit 4,a		;a0f5   ; bit 4 de las teclas pulsadas?
	jr z,mira_los_cursores		;a0f7   ; no: los cuatro, y RETURN
	call marca_un_simbolo		;a0f9   ; lo pone en la respuesta
	ld a,(0a5a3h)		;a0fc   ; cuantos simbolos van
	cp 004h		;a0ff   ; cuantos simbolos van: 4?
	jr nz,mira_los_cursores		;a101   ; no: los cuatro, y RETURN
	call mira_la_respuesta		;a103   ; Z si son los cuatro
	jr nz,otro_intento		;a106   ; no: vuelve a empezar, con la misma pregunta
	ld a,07eh		;a108   ; 0x7E, para 0x7E si se ha acertado la clave
	ld (00316h),a		;a10a   ; guarda 0x7E si se ha acertado la clave
	jp a_jugar		;a10d   ; con la clave acertada
pregunta_de_la_clave:		; Fila y columna al azar, y los cuatro simbolos que tocan
	ld a,r		;a110
	ld e,a			;a112
	ld d,000h		;a113
	ld a,01ah		;a115   ; entre cuanto: 0x1A
	call resto		;a117   ; C, lo que sobra de dividir
	ld a,c			;a11a   ; el resto, a A
	ld (0a333h),a		;a11b   ; guarda la fila
	add a,041h		;a11e   ; el resto + 0x41
	ld (0a36dh),a		;a120   ; guarda la letra de la fila, en el texto
	ld a,r		;a123
	ld e,a			;a125   ; el resto, a E
	ld a,009h		;a126   ; entre cuanto: 9
	ld d,000h		;a128
	call resto		;a12a   ; C, lo que sobra de dividir
	ld a,c			;a12d   ; el resto, a A
	ld (0a335h),a		;a12e   ; guarda la columna
	add a,031h		;a131   ; el resto + 0x31
	ld (0a37bh),a		;a133   ; guarda la cifra de la columna, en el texto
	ld iy,0a337h		;a136   ; la clave
	ld a,000h		;a13a
	ld hl,(0a333h)		;a13c   ; la fila
	ld de,(0a335h)		;a13f   ; la columna
	add hl,hl			;a143   ; x 16: la columna
	add hl,hl			;a144   ; x 16: la columna
	add hl,hl			;a145   ; x 16: la columna
	add hl,hl			;a146   ; x 16: la columna
	ex de,hl			;a147   ; HL pasa a DE: la fila
	add hl,hl			;a148   ; x 32: la columna
	add hl,hl			;a149   ; la columna x 2, y quedan 3
	add hl,hl			;a14a   ; la columna x 2, y quedan 2
	add hl,hl			;a14b   ; la columna x 2, y quedan 1
	add hl,hl			;a14c   ; la columna x 2, y ya esta
	ld a,(0a331h)		;a14d   ; que tarjeta es: siempre la 2
	add a,a			;a150   ; x 8: que tarjeta es: siempre la 2
	add a,a			;a151   ; x 8: que tarjeta es: siempre la 2
	add a,a			;a152   ; x 8: que tarjeta es: siempre la 2
	ld c,a			;a153   ; que tarjeta es + que tarjeta + que tarjeta es +, a C
	ld b,000h		;a154   ; B a cero: solo cuenta C
	add hl,bc			;a156   ; la columna + BC
	add hl,de			;a157   ; la columna + la fila
	call un_simbolo		;a158   ; el resto de dividir por diez
	inc iy		;a15b   ; IY al byte siguiente
	ld hl,(0a333h)		;a15d   ; la fila
	ld de,(0a335h)		;a160   ; la columna
	inc hl			;a164   ; HL al byte siguiente de la fila
	add hl,hl			;a165   ; x 16: la columna
	add hl,hl			;a166   ; x 16: la columna
	add hl,hl			;a167   ; x 16: la columna
	add hl,hl			;a168   ; x 16: la columna
	add hl,de			;a169   ; la fila + la columna
	ld bc,00008h		;a16a   ; 8: para sumarlo
	add hl,bc			;a16d   ; la fila + 8: para sumarlo
	ld de,(0a331h)		;a16e   ; que tarjeta es: siempre la 2
	add hl,de			;a172   ; la fila + que tarjeta es: siempre la 2
	call un_simbolo		;a173   ; el resto de dividir por diez
	inc iy		;a176   ; IY al byte siguiente
	ld bc,00004h		;a178   ; 4: para sumarlo
	ld hl,(0a333h)		;a17b   ; la fila
	ld de,(0a335h)		;a17e   ; la columna
	add hl,hl			;a182   ; x 2: la columna
	ex de,hl			;a183   ; HL pasa a DE: la fila
	add hl,hl			;a184   ; x 2: la columna
	add hl,bc			;a185   ; la columna + 4: para sumarlo
	add hl,de			;a186   ; la columna + la fila
	ex de,hl			;a187   ; HL pasa a DE, y al reves
	ld hl,(0a331h)		;a188   ; que tarjeta es: siempre la 2
	add hl,hl			;a18b   ; x 4: que tarjeta es: siempre la 2
	add hl,hl			;a18c   ; x 4: que tarjeta es: siempre la 2
	add hl,de			;a18d   ; que tarjeta es: siempre la 2 + la columna
	add hl,hl			;a18e   ; x 16: que tarjeta es: siempre la 2
	add hl,hl			;a18f   ; x 16: que tarjeta es: siempre la 2
	add hl,hl			;a190   ; x 16: que tarjeta es: siempre la 2
	add hl,hl			;a191   ; que tarjeta es: siempre la 2 x 2, y ya esta
	call un_simbolo		;a192   ; el resto de dividir por diez
	inc iy		;a195   ; IY al byte siguiente
	ld hl,(0a335h)		;a197   ; la columna
	add hl,hl			;a19a   ; x 2: la columna
	ld de,00003h		;a19b   ; el numero: 3
	add hl,de			;a19e   ; la columna + el numero: 3
	ex de,hl			;a19f   ; HL pasa a DE: la columna
	ld hl,(0a333h)		;a1a0   ; la fila
	ld b,000h		;a1a3   ; B a cero: solo cuenta C
	add hl,bc			;a1a5   ; la fila + BC
	add hl,de			;a1a6   ; la fila + la columna
un_simbolo:		; El resto de dividir por diez
	ex de,hl			;a1a7   ; HL pasa a DE: la fila
	ld a,00ah		;a1a8   ; entre cuanto: 0x0A
	call resto		;a1aa   ; C, lo que sobra de dividir
	ld (iy+000h),c		;a1ad   ; guarda el simbolo que toca
	ret			;a1b0   ; fin de un_simbolo
cursor_derecha:		; Un simbolo mas
	ld a,(0a5a2h)		;a1b1   ; donde esta el cursor
	cp 009h		;a1b4   ; donde esta el cursor: 9?
	jr nz,cursor_derecha_1		;a1b6   ; no: adelante, a 0xA1B9: el hueco
	ret			;a1b8   ; fin de cursor_derecha
cursor_derecha_1:
	call borra_el_cursor		;a1b9   ; el hueco
	ld a,(0a5a2h)		;a1bc   ; donde esta el cursor
	inc a			;a1bf   ; donde esta el cursor + 1
	ld (0a5a2h),a		;a1c0   ; guarda donde esta el cursor
	jp cursor_nuevo		;a1c3   ; lo pinta y espera
cursor_izquierda:		; Un simbolo menos
	ld a,(0a5a2h)		;a1c6   ; donde esta el cursor
	cp 000h		;a1c9   ; donde esta el cursor: 0?
	jr nz,cursor_izquierda_1		;a1cb   ; no: adelante, a 0xA1CE: el hueco
	ret			;a1cd   ; fin de cursor_izquierda
cursor_izquierda_1:
	call borra_el_cursor		;a1ce   ; el hueco
	ld a,(0a5a2h)		;a1d1   ; donde esta el cursor
	dec a			;a1d4   ; donde esta el cursor - 1
	ld (0a5a2h),a		;a1d5   ; guarda donde esta el cursor
	jp cursor_nuevo		;a1d8   ; lo pinta y espera
cursor_arriba:		; Cinco menos
	ld a,(0a5a2h)		;a1db   ; donde esta el cursor
	cp 005h		;a1de   ; donde esta el cursor: 5?
	jr nc,cursor_arriba_1		;a1e0   ; no: adelante, a 0xA1E3: el hueco
	ret			;a1e2   ; fin de cursor_arriba
cursor_arriba_1:
	call borra_el_cursor		;a1e3   ; el hueco
	ld a,(0a5a2h)		;a1e6   ; donde esta el cursor
	sub 005h		;a1e9   ; donde esta el cursor - 5
	ld (0a5a2h),a		;a1eb   ; guarda donde esta el cursor
	jp cursor_nuevo		;a1ee   ; lo pinta y espera
cursor_abajo:		; Cinco mas
	ld a,(0a5a2h)		;a1f1   ; donde esta el cursor
	cp 005h		;a1f4   ; donde esta el cursor: 5?
	jr c,cursor_abajo_1		;a1f6   ; si: adelante, a 0xA1F9: el hueco
	ret			;a1f8   ; fin de cursor_abajo
cursor_abajo_1:
	call borra_el_cursor		;a1f9   ; el hueco
	ld a,(0a5a2h)		;a1fc   ; donde esta el cursor
	add a,005h		;a1ff   ; donde esta el cursor + 5
	ld (0a5a2h),a		;a201   ; guarda donde esta el cursor
cursor_nuevo:		; Lo pinta y espera
	call pinta_el_cursor		;a204   ; en el simbolo
	jp espera_que_suelten		;a207   ; todas
marca_un_simbolo:		; Lo pone en la respuesta
	ld hl,(0a5a2h)		;a20a   ; donde esta el cursor
	ld h,000h		;a20d   ; H a cero, para multiplicar solo L
	add hl,hl			;a20f   ; x 2: donde esta el cursor
	ld de,0a2f5h		;a210   ; los diez
	add hl,de			;a213   ; HL + los diez
	ld e,(hl)			;a214   ; E, byte bajo: cuantos simbolos van
	inc hl			;a215   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;a216   ; D, byte alto: cuantos simbolos van
	ld bc,00013h		;a217
	ld a,(0a5a3h)		;a21a   ; cuantos simbolos van
	add a,a			;a21d   ; x 2: cuantos simbolos van
	ld l,a			;a21e   ; cuantos simbolos van + cuantos simbolos van, a L
	add a,a			;a21f   ; x 2: cuantos simbolos van
	add a,l			;a220   ; cuantos simbolos van + + cuantos + cuantos simbolos van + cuantos simbolos
	ld l,a			;a221   ; cuantos simbolos van + + + cuantos simbolos van +, a L
	ld h,000h		;a222
	add hl,bc			;a224   ; HL + BC
	push hl			;a225   ; HL pasa a BC
	pop bc			;a226   ; y ya esta en BC
	ex de,hl			;a227   ; HL pasa a DE, y al reves
	ld de,00092h		;a228
	call un_dibujo_de_16		;a22b   ; HL, en B y C
	ld iy,0a33bh		;a22e   ; lo que se ha contestado
	ld de,(0a5a3h)		;a232   ; cuantos simbolos van
	ld d,000h		;a236   ; D a cero: solo cuenta E
	add iy,de		;a238   ; IY, 146 mas: a lo que sigue
	ld a,(0a5a2h)		;a23a   ; donde esta el cursor
	ld (iy+000h),a		;a23d   ; guarda el simbolo marcado
	ld a,(0a5a3h)		;a240   ; cuantos simbolos van
	inc a			;a243   ; cuantos simbolos van + 1
	ld (0a5a3h),a		;a244   ; guarda cuantos simbolos van
	jp espera_que_suelten		;a247   ; todas
mira_la_respuesta:		; Z si son los cuatro
	ld ix,0a337h		;a24a   ; la clave
	ld iy,0a33bh		;a24e   ; lo que se ha contestado
	ld a,(ix+000h)		;a252   ; el primero bueno
	cp (iy+000h)		;a255   ; el primero marcado
	jr nz,mira_la_respuesta_1		;a258   ; no: adelante, a 0xA270: del cursor
	ld a,(ix+001h)		;a25a   ; el segundo bueno
	cp (iy+001h)		;a25d   ; el segundo marcado
	jr nz,mira_la_respuesta_1		;a260   ; no: adelante, a 0xA270: del cursor
	ld a,(ix+002h)		;a262   ; el tercero bueno
	cp (iy+002h)		;a265   ; el tercero marcado
	jr nz,mira_la_respuesta_1		;a268   ; no: adelante, a 0xA270: del cursor
	ld a,(ix+003h)		;a26a   ; el cuarto bueno
	cp (iy+003h)		;a26d   ; el cuarto marcado
mira_la_respuesta_1:
	ret			;a270   ; fin de mira_la_respuesta
pinta_el_cursor:		; En el simbolo
	call sitio_del_simbolo		;a271   ; del cursor
	ld hl,(0a2f1h)		;a274   ; el cursor y su hueco
un_dibujo_de_16:		; HL, en B y C
	ld b,e			;a277
	push hl			;a278   ; guarda HL mientras llama a a_caracteres
	call a_caracteres		;a279   ; de puntos a caracteres
	pop hl			;a27c   ; HL otra vez, como en 0xA278
	inc hl			;a27d   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;a27e   ; lee el byte que toca
	inc hl			;a27f   ; HL al byte siguiente, para la proxima
	and a			;a280   ; mira si A es cero
	jp z,vuelca_un_simbolo		;a281   ; si: un dibujo de 16 por 16
	jp vuelca_16x16		;a284   ; un dibujo de 16 por 16, a la pantalla
borra_el_cursor:		; El hueco
	call sitio_del_simbolo		;a287   ; del cursor
	ld hl,(0a2f3h)		;a28a
	jp un_dibujo_de_16		;a28d   ; HL, en B y C
sitio_del_simbolo:		; Del cursor
	ld hl,(0a5a2h)		;a290   ; donde esta el cursor
	ld h,000h		;a293   ; H a cero, para multiplicar solo L
	add hl,hl			;a295   ; x 4: donde esta el cursor
	add hl,hl			;a296   ; x 4: donde esta el cursor
	ld iy,0a309h		;a297   ; Y y X de cada uno
	ex de,hl			;a29b   ; HL pasa a DE: Y y X de cada uno
	add iy,de		;a29c   ; IY + DE
	ld c,(iy+000h)		;a29e   ; X del simbolo
	ld b,(iy+001h)		;a2a1   ; Y del simbolo
	ld e,(iy+002h)		;a2a4   ; X, byte alto
	ld d,(iy+003h)		;a2a7   ; Y, byte alto
	ret			;a2aa   ; fin de sitio_del_simbolo
pinta_los_simbolos:		; Los diez, y los letreros
	ld a,046h		;a2ab
	call pantalla_en_grafico		;a2ad   ; la prepara
	ld iy,0a309h		;a2b0   ; Y y X de cada uno
	ld ix,0a2f5h		;a2b4   ; los diez
	ld b,00ah		;a2b8   ; 10 vueltas
pinta_los_simbolos_1:
	push iy		;a2ba   ; guarda IY mientras llama a un_dibujo_de_16
	push ix		;a2bc   ; guarda IX mientras llama a un_dibujo_de_16
	push bc			;a2be   ; guarda BC mientras llama a un_dibujo_de_16
	ld c,(iy+000h)		;a2bf   ; X del simbolo
	ld b,(iy+001h)		;a2c2   ; Y del simbolo
	ld l,(iy+002h)		;a2c5   ; X, byte alto
	ld h,(iy+003h)		;a2c8   ; Y, byte alto
	ld de,0ffeeh		;a2cb   ; 18 menos, al sumarlo
	add hl,de			;a2ce   ; HL + 18 menos, al sumarlo
	ex de,hl			;a2cf   ; HL pasa a DE, y al reves
	ld l,(ix+000h)		;a2d0   ; su dibujo
	ld h,(ix+001h)		;a2d3   ; su dibujo, byte alto
	call un_dibujo_de_16		;a2d6   ; HL, en B y C
	pop bc			;a2d9   ; BC otra vez, como en 0xA2BE
	pop ix		;a2da   ; IX otra vez, como en 0xA2BC
	pop iy		;a2dc   ; IY otra vez, como en 0xA2BA
	ld de,00002h		;a2de   ; 2: para sumarlo
	add ix,de		;a2e1   ; IX, 2 mas: a lo que sigue
	ld de,00004h		;a2e3   ; 4: para sumarlo
	add iy,de		;a2e6   ; IY, 4 mas: a lo que sigue
	djnz pinta_los_simbolos_1		;a2e8   ; repite desde 0xA2BA, 10 vueltas: X del simbolo
	ld iy,0a33fh		;a2ea   ; INTRODUZCA LA CLAVE DE ACCESO, FILA y COLUMNA
	jp escribe_la_clave		;a2ee   ; los tres letreros

; ----------------------------------------------------------------------
; DATOS cursores: El cursor y su hueco
;   0xa2f1..0xa2f5  (4 bytes)
DATA_cursores:
	defb 05bh,0a5h,07dh,0a5h	; a2f1

; ----------------------------------------------------------------------
; DATOS simbolos: Los diez
;   0xa2f5..0xa309  (20 bytes)
DATA_simbolos:
	defb 007h,0a4h,029h,0a4h,04bh,0a4h,06dh,0a4h,08fh,0a4h,0b1h,0a4h,0d3h,0a4h,0f5h,0a4h	; a2f5  ..).K.m.........
	defb 017h,0a5h,039h,0a5h	; a305

; ----------------------------------------------------------------------
; DATOS sitios_de_los_simbolos: Y y X de cada uno
;   0xa309..0xa331  (40 bytes)
DATA_sitios_de_los_simbolos:
	defb 010h,000h,02dh,000h,016h,000h,02dh,000h,01ch,000h,02dh,000h,022h,000h,02dh,000h	; a309  ..-...-...-.".-.
	defb 028h,000h,02dh,000h,010h,000h,046h,000h,016h,000h,046h,000h,01ch,000h,046h,000h	; a319  (.-...F...F...F.
	defb 022h,000h,046h,000h,028h,000h,046h,000h	; a329  ".F.(.F.

; ----------------------------------------------------------------------
; DATOS pregunta: La tarjeta, la fila y la columna
;   0xa331..0xa337  (6 bytes)
DATA_pregunta:
	defb 002h,000h,000h,000h,000h,000h	; a331

; ----------------------------------------------------------------------
; DATOS clave: Los cuatro simbolos buenos
;   0xa337..0xa33b  (4 bytes)
DATA_clave:
	defb 001h,000h,002h,000h	; a337

; ----------------------------------------------------------------------
; DATOS respuesta: Los cuatro marcados
;   0xa33b..0xa33f  (4 bytes)
DATA_respuesta:
	defb 003h,000h,004h,000h	; a33b

; ----------------------------------------------------------------------
; DATOS textos_de_la_clave: INTRODUZCA LA CLAVE DE ACCESO, FILA y COLUMNA
;   0xa33f..0xa39a  (91 bytes)
DATA_textos_de_la_clave:
	defb 0ffh,008h,002h,049h,04eh,054h,052h,04fh,044h,055h,05ah,043h,041h,020h,04ch,041h	; a33f  ...INTRODUZCA LA
	defb 020h,043h,04ch,041h,056h,045h,020h,044h,045h,020h,041h,043h,043h,045h,053h,04fh	; a34f   CLAVE DE ACCESO
	defb 02eh,0ffh,060h,012h,046h,049h,04ch,041h,020h,020h,020h,020h,03ah,020h,041h,0ffh	; a35f  ..`.FILA    : A.
	defb 068h,012h,043h,04fh,04ch,055h,04dh,04eh,041h,020h,03ah,020h,038h,0ffh,0b8h,004h	; a36f  h.COLUMNA : 8...
	defb 055h,053h,045h,020h,04ch,041h,053h,020h,054h,045h,043h,04ch,041h,053h,020h,044h	; a37f  USE LAS TECLAS D
	defb 045h,04ch,020h,043h,055h,052h,053h,04fh,052h,02eh,000h	; a38f  EL CURSOR..

; ======================================================================
; CODIGO 0xa39a..0xa407  (109 bytes)
; ======================================================================


resto:		; C, lo que sobra de dividir
	push hl			;a39a   ; guarda HL: el bucle lo gasta
	ld b,010h		;a39b   ; 16 vueltas
	ld c,000h		;a39d
	ld l,a			;a39f
resto_1:
	rl e		;a3a0   ; E: a la izquierda, con el acarreo
	rl d		;a3a2   ; D: a la izquierda, con el acarreo
	rl c		;a3a4   ; C: a la izquierda, con el acarreo
	ld a,c			;a3a6
	sub l			;a3a7
	jr c,resto_2		;a3a8   ; si: adelante, a 0xA3AB
	ld c,a			;a3aa
resto_2:
	djnz resto_1		;a3ab   ; repite desde 0xA3A0, 16 vueltas
	pop hl			;a3ad   ; HL otra vez, como en 0xA39A
	ret			;a3ae   ; fin de resto
vuelca_un_simbolo:		; Un dibujo de 16 por 16
	ex de,hl			;a3af   ; HL pasa a DE, y al reves
	call escribe_en_vram		;a3b0   ; la direccion HL, para escribir
	push de			;a3b3   ; guarda DE, que saldra en HL
	push hl			;a3b4   ; guarda HL: hace falta para otra cosa (a la VRAM)
	ex de,hl			;a3b5   ; HL pasa a DE, y al reves
	ld de,00002h		;a3b6   ; 2: para sumarlo
	ld a,(hl)			;a3b9   ; lee el byte que toca: a la VRAM
	out (098h),a		;a3ba   ; a la VRAM
	add hl,de			;a3bc   ; HL + 2: para sumarlo
	ld a,(hl)			;a3bd   ; lee el byte que toca: a la VRAM
	out (098h),a		;a3be   ; a la VRAM
	add hl,de			;a3c0   ; 2: para sumarlo + 2: para sumarlo
	ld a,(hl)			;a3c1   ; lee el byte que toca: a la VRAM
	out (098h),a		;a3c2   ; a la VRAM
	add hl,de			;a3c4   ; 2: para sumarlo + 2: para sumarlo
	ld a,(hl)			;a3c5   ; lee el byte que toca: a la VRAM
	out (098h),a		;a3c6   ; a la VRAM
	add hl,de			;a3c8   ; 2: para sumarlo + 2: para sumarlo
	ld a,(hl)			;a3c9   ; lee el byte que toca: a la VRAM
	out (098h),a		;a3ca   ; a la VRAM
	add hl,de			;a3cc   ; 2: para sumarlo + 2: para sumarlo
	ld a,(hl)			;a3cd   ; lee el byte que toca: a la VRAM
	out (098h),a		;a3ce   ; a la VRAM
	add hl,de			;a3d0   ; 2: para sumarlo + 2: para sumarlo
	ld a,(hl)			;a3d1   ; lee el byte que toca: a la VRAM
	out (098h),a		;a3d2   ; a la VRAM
	add hl,de			;a3d4   ; 2: para sumarlo + 2: para sumarlo
	ld a,(hl)			;a3d5   ; lee el byte que toca: a la VRAM
	out (098h),a		;a3d6   ; a la VRAM
	add hl,de			;a3d8   ; 2: para sumarlo + 2: para sumarlo
	pop hl			;a3d9   ; HL otra vez: la direccion HL, para escribir
	ld de,00040h		;a3da   ; 64: para sumarlo
	add hl,de			;a3dd   ; HL + 64: para sumarlo
	call escribe_en_vram		;a3de   ; la direccion HL, para escribir
	pop hl			;a3e1   ; HL, con lo que habia en DE
	inc hl			;a3e2   ; HL al byte siguiente, que es el que toca
	ld de,00002h		;a3e3   ; 2: para sumarlo
	ld a,(hl)			;a3e6   ; lee el byte que toca: a la VRAM
	out (098h),a		;a3e7   ; a la VRAM
	add hl,de			;a3e9   ; HL + 2: para sumarlo
	ld a,(hl)			;a3ea   ; lee el byte que toca: a la VRAM
	out (098h),a		;a3eb   ; a la VRAM
	add hl,de			;a3ed   ; 2: para sumarlo + 2: para sumarlo
	ld a,(hl)			;a3ee   ; lee el byte que toca: a la VRAM
	out (098h),a		;a3ef   ; a la VRAM
	add hl,de			;a3f1   ; 2: para sumarlo + 2: para sumarlo
	ld a,(hl)			;a3f2   ; lee el byte que toca: a la VRAM
	out (098h),a		;a3f3   ; a la VRAM
	add hl,de			;a3f5   ; 2: para sumarlo + 2: para sumarlo
	ld a,(hl)			;a3f6   ; lee el byte que toca: a la VRAM
	out (098h),a		;a3f7   ; a la VRAM
	add hl,de			;a3f9   ; 2: para sumarlo + 2: para sumarlo
	ld a,(hl)			;a3fa   ; lee el byte que toca: a la VRAM
	out (098h),a		;a3fb   ; a la VRAM
	add hl,de			;a3fd   ; 2: para sumarlo + 2: para sumarlo
	ld a,(hl)			;a3fe   ; lee el byte que toca: a la VRAM
	out (098h),a		;a3ff   ; a la VRAM
	add hl,de			;a401   ; 2: para sumarlo + 2: para sumarlo
	ld a,(hl)			;a402   ; lee el byte que toca: a la VRAM
	out (098h),a		;a403   ; a la VRAM
	add hl,de			;a405   ; 2: para sumarlo + 2: para sumarlo
	ret			;a406   ; fin de vuelca_un_simbolo

; ----------------------------------------------------------------------
; DATOS dibujos_de_los_simbolos: Diez, de 16 por 16. Despues se pisan con las
;   variables
;   0xa407..0xa55b  (340 bytes)
DATA_dibujos_de_los_simbolos:
	defb 002h,010h,000h,000h,007h,008h,018h,0d4h,027h,022h,048h,084h,090h,044h,090h,048h	; a407  ........'"H..D.H
	defb 090h,048h,090h,048h,090h,048h,090h,04ah,048h,085h,027h,021h,018h,0d2h,007h,00ch	; a417  .H.H.H.JH.'!....
	defb 000h,000h,002h,010h,001h,0e0h,006h,010h,009h,0c8h,012h,024h,012h,024h,012h,0c8h	; a427  ...........$.$..
	defb 013h,010h,012h,0c8h,012h,024h,012h,024h,012h,024h,012h,024h,011h,0c8h,012h,010h	; a437  .....$.$.$.$....
	defb 013h,0e0h,01eh,000h,002h,010h,000h,000h,020h,00fh,050h,011h,088h,022h,0b4h,044h	; a447  ........ .P..".D
	defb 04ah,088h,005h,010h,002h,020h,004h,040h,008h,0a0h,011h,052h,022h,02dh,044h,011h	; a457  J.... .@...R"-D.
	defb 088h,00ah,0f0h,004h,000h,000h,002h,010h,003h,0e0h,004h,018h,009h,0c4h,009h,032h	; a467  ...............2
	defb 004h,0cch,007h,030h,008h,0c8h,013h,024h,024h,012h,024h,012h,024h,012h,024h,012h	; a477  ...0...$$.$.$.$.
	defb 012h,024h,009h,0c8h,006h,030h,001h,0c0h,002h,010h,001h,0c0h,006h,030h,009h,0c8h	; a487  .$...0.......0..
	defb 012h,024h,024h,024h,024h,03ch,027h,080h,010h,080h,027h,080h,024h,03ch,024h,024h	; a497  .$$$$<'...'.$<$$
	defb 012h,024h,009h,0c8h,006h,030h,001h,0c0h,000h,000h,002h,010h,001h,0c0h,001h,040h	; a4a7  .$...0.........@
	defb 007h,070h,009h,048h,013h,064h,025h,052h,025h,052h,025h,052h,025h,052h,025h,052h	; a4b7  .p.H.d%R%R%R%R%R
	defb 025h,052h,013h,064h,009h,048h,007h,070h,001h,040h,001h,0c0h,002h,010h,018h,008h	; a4c7  %R.d.H.p.@......
	defb 024h,014h,054h,022h,032h,022h,00ah,044h,009h,044h,005h,088h,004h,090h,002h,020h	; a4d7  $.T"2".D.D..... 
	defb 002h,020h,002h,040h,004h,040h,004h,040h,002h,080h,001h,000h,000h,000h,002h,010h	; a4e7  . .@.@.@........
	defb 021h,0c0h,056h,030h,089h,0c8h,0a2h,024h,064h,012h,024h,012h,024h,012h,024h,012h	; a4f7  !.V0...$d.$.$.$.
	defb 024h,012h,024h,012h,024h,012h,024h,012h,024h,012h,03ch,011h,000h,00ah,000h,004h	; a507  $.$.$.$.$.<.....
	defb 002h,010h,000h,000h,006h,000h,009h,000h,010h,080h,021h,000h,019h,000h,009h,000h	; a517  ..........!.....
	defb 009h,000h,009h,000h,009h,000h,009h,010h,009h,028h,008h,0c8h,004h,010h,003h,0e0h	; a527  .........(......
	defb 000h,000h,002h,010h,000h,000h,006h,070h,009h,088h,013h,024h,025h,052h,025h,052h	; a537  .......p...$%R%R
	defb 025h,052h,025h,052h,025h,052h,025h,052h,013h,064h,009h,048h,007h,070h,001h,040h	; a547  %R%R%R%R.d.H.p.@
	defb 002h,020h,001h,0c0h	; a557

; ----------------------------------------------------------------------
; DATOS dibujo_del_cursor: El recuadro
;   0xa55b..0xa57d  (34 bytes)
DATA_dibujo_del_cursor:
	defb 002h,000h,0ffh,0ffh,080h,001h,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h	; a55b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a56b  ................
	defb 000h,000h	; a57b

; ----------------------------------------------------------------------
; DATOS dibujo_del_hueco: Para borrarlo
;   0xa57d..0xa59f  (34 bytes)
DATA_dibujo_del_hueco:
	defb 002h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a57d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a58d  ................
	defb 000h,000h	; a59d

; ----------------------------------------------------------------------
; DATOS variables_de_la_clave: Las teclas, el sitio y el cursor
;   0xa59f..0xa5a4  (5 bytes)
DATA_variables_de_la_clave:
	defb 04fh,0cbh,07fh,028h,001h	; a59f

; ----------------------------------------------------------------------
; DATOS suelto_del_disco: Restos del ordenador donde se hizo: nombres de
;   ficheros y trozos de programa
;   0xa5a4..0xb000  (2652 bytes)
DATA_suelto_del_disco:
	defb 0afh,0ddh,077h,014h,0c9h,0ddh,06eh,010h,0ddh,066h,011h,07eh,0feh,060h,038h,01dh	; a5a4  ..w...n..f.~.`8.
	defb 0d6h,060h,087h,0e5h,05fh,016h,000h,021h,073h,0a3h,019h,05eh,023h,056h,0ebh,0e9h	; a5b4  .`.._..!s..^#V..
	defb 0e1h,023h,04eh,00dh,0ddh,071h,003h,011h,000h,000h,0e5h,018h,029h,023h,04eh,00dh	; a5c4  .#N..q......)#N.
	defb 0ddh,071h,003h,0e5h,021h,05ah,0a7h,006h,0ffh,0beh,038h,004h,004h,023h,018h,0f9h	; a5d4  .q..!Z....8..#..
	defb 02bh,096h,06fh,026h,000h,029h,011h,0d2h,0a7h,019h,05eh,023h,056h,004h,018h,004h	; a5e4  +.o&.)....^#V...
	defb 0cbh,03ah,0cbh,01bh,010h,0fah,0ddh,036h,000h,081h,0ddh,073h,001h,0ddh,072h,002h	; a5f4  .:.....6...s..r.
	defb 0ddh,07eh,015h,0cbh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a604  .~..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a614  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a624  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a634  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a644  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a654  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a664  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,018h,03ch,07eh,0ffh,018h,018h,018h,018h	; a674  .........<~.....
	defb 018h,018h,018h,018h,0ffh,07eh,03ch,018h,010h,030h,070h,0ffh,0ffh,070h,030h,010h	; a684  .....~<..0p..p0.
	defb 008h,00ch,00eh,0ffh,0ffh,00eh,00ch,008h,000h,000h,018h,03ch,07eh,0ffh,0ffh,000h	; a694  ...........<~...
	defb 000h,000h,0ffh,0ffh,07eh,03ch,018h,000h,080h,0e0h,0f8h,0feh,0f8h,0e0h,080h,000h	; a6a4  ....~<..........
	defb 002h,00eh,03eh,0feh,03eh,00eh,002h,000h,038h,038h,092h,07ch,010h,028h,028h,028h	; a6b4  ..>.>...88.|.(((
	defb 038h,038h,010h,0feh,010h,028h,044h,082h,038h,038h,012h,07ch,090h,028h,024h,022h	; a6c4  88...(D.88.|.($"
	defb 038h,038h,090h,07ch,012h,028h,048h,088h,000h,03ch,018h,03ch,03ch,03ch,018h,000h	; a6d4  88.|.(H..<.<<<..
	defb 03ch,0ffh,0ffh,018h,00ch,018h,030h,018h,018h,03ch,07eh,018h,018h,07eh,03ch,018h	; a6e4  <.....0..<~..~<.
	defb 000h,024h,066h,0ffh,066h,024h,000h,000h,000h,000h,007h,000h,000h,000h,000h,010h	; a6f4  .$f.f$..........
	defb 0a9h,0ffh,0f4h,0bfh,0ffh,000h,045h,04dh,055h,04ch,041h,020h,020h,020h,042h,049h	; a704  ......EMULA   BI
	defb 04eh,000h,000h,000h,007h,045h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a714  N....E..........
	defb 000h,000h,000h,000h,000h,007h,000h,000h,0ffh,000h,044h,047h,041h,040h,043h,020h	; a724  ..........DGA@C 
	defb 020h,000h,004h,000h,0f4h,0f6h,0d0h,0f6h,0d4h,052h,0d0h,050h,000h,000h,000h,000h	; a734   ........R.P....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,000h,030h,000h	; a744  ..............0.
	defb 030h,000h,045h,04dh,055h,04ch,041h,020h,020h,020h,042h,049h,04eh,000h,000h,000h	; a754  0.EMULA   BIN...
	defb 000h,000h,000h,002h,000h,000h,000h,040h,000h,000h,003h,000h,040h,000h,000h,000h	; a764  .......@....@...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a774  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a784  ................
	defb 000h,000h,003h,000h,035h,003h,002h,000h,040h,000h,040h,000h,044h,047h,041h,044h	; a794  ....5...@.@.DGAD
	defb 043h,020h,020h,020h,042h,049h,04eh,000h,000h,000h,008h,008h,000h,002h,000h,000h	; a7a4  C   BIN.........
	defb 000h,040h,001h,000h,0d2h,0d0h,0d0h,0d0h,0d0h,0d0h,0d0h,0d0h,001h,005h,001h,000h	; a7b4  .@..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,008h,008h,000h,000h,001h,000h	; a7c4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,000h,0e3h,0d2h	; a7d4  ................
	defb 000h,045h,04dh,055h,04ch,041h,020h,020h,020h,042h,049h,04eh,000h,000h,000h,000h	; a7e4  .EMULA   BIN....
	defb 000h,000h,002h,000h,000h,000h,040h,000h,000h,003h,000h,040h,000h,000h,000h,000h	; a7f4  ......@....@....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a804  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a814  ................
	defb 000h,003h,000h,035h,003h,000h,000h,045h,04dh,055h,04ch,041h,020h,020h,020h,024h	; a824  ...5...EMULA   $
	defb 024h,024h,0ffh,000h,0ffh,03eh,0f3h,032h,088h,0b1h,0c3h,099h,0b0h,01ah,002h,000h	; a834  $$...>.2........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a844  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a854  ................
	defb 0cfh,0e5h,0a4h,0cfh,050h,0a5h,0cfh,057h,0a5h,0cfh,0a0h,0a5h,0cfh,018h,0a6h,0cfh	; a864  ....P..W........
	defb 007h,0a6h,0cfh,003h,0a6h,0cfh,0feh,0a4h,0cfh,07fh,0a5h,0cfh,099h,0a5h,0cfh,0c6h	; a874  ................
	defb 0a5h,0cfh,053h,0a6h,0cfh,092h,0a6h,030h,0cdh,007h,09eh,0d0h,024h,000h,003h,007h	; a884  ..S....0....$...
	defb 000h,0b3h,000h,03fh,000h,0c0h,000h,010h,000h,000h,000h,0c1h,009h,02ah,052h,0e5h	; a894  ...?.........*R.
	defb 002h,004h,00fh,0ffh,000h,0b1h,0adh,07fh,07ch,0cdh,005h,067h,0cah,0c1h,061h,0a8h	; a8a4  ........|..g..a.
	defb 080h,080h,080h,080h,080h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8b4  ................
	defb 0ffh,0ffh,0feh,080h,000h,000h,000h,000h,000h,000h,000h,000h,024h,000h,003h,007h	; a8c4  ............$...
	defb 000h,0aah,000h,03fh,000h,0c0h,000h,010h,000h,002h,000h,041h,009h,02ah,052h,0e5h	; a8d4  ...?.......A.*R.
	defb 002h,004h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0f6h,0f6h,0f7h,0f7h	; a8e4  ................
	defb 0ffh,0ffh,0fdh,0d5h,040h,040h,00fh,023h,009h,001h,000h,000h,090h,081h,0c0h,000h	; a8f4  ....@@.#........
	defb 089h,011h,071h,0b5h,0edh,053h,013h,0a9h,05eh,023h,0d6h,0f2h,000h,000h,02bh,000h	; a904  ..q..S..^#....+.
	defb 0b4h,0e0h,0d0h,0c0h,030h,0a9h,090h,0a8h,0a9h,0a8h,0b9h,0a8h,000h,000h,050h,000h	; a914  ....0.........P.
	defb 058h,0c4h,008h,040h,030h,0a9h,0d0h,0a8h,0e9h,0a8h,0f9h,0a8h,0e5h,0e5h,0e5h,0e5h	; a924  X..@0...........
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; a934  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; a944  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; a954  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; a964  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; a974  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; a984  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h	; a994  ................
	defb 0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e5h,0e1h,0d9h,0c1h,0d1h	; a9a4  ................
	defb 0e1h,0edh,07bh,0dch,0bdh,0f3h,0ffh,0ffh,0ffh,0ffh,0c3h,075h,0bch,0c5h,001h,0edh	; a9b4  ..{........u....
	defb 0fbh,0edh,078h,0aah,00fh,038h,0fah,00dh,0edh,058h,00ch,07ah,0edh,079h,0eeh,081h	; a9c4  ..x..8...X.z.y..
	defb 057h,0c1h,0c9h,0c5h,001h,0ech,0fbh,0edh,079h,00ch,07ah,0edh,079h,0eeh,081h,057h	; a9d4  W.......y.z.y..W
	defb 0edh,078h,0aah,00fh,030h,0fah,0c1h,0c9h,000h,000h,000h,000h,000h,000h,000h,000h	; a9e4  .x..0...........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9f4  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,0d5h,0ddh,021h,019h,0beh,05fh	; aa04  ............!.._
	defb 016h,000h,0ddh,019h,0fdh,021h,023h,0beh,0fdh,019h,0fdh,019h,0d1h,0cdh,091h,0bdh	; aa14  .....!#.........
	defb 063h,0cdh,091h,0bdh,06bh,07eh,0ddh,077h,000h,03eh,0c7h,077h,0fdh,075h,000h,0fdh	; aa24  c...k~.w.>.w.u..
	defb 074h,001h,0c3h,09ah,0bch,0cdh,091h,0bdh,01dh,03eh,0fbh,028h,002h,03eh,0f3h,032h	; aa34  t........>.(.>.2
	defb 089h,0bdh,0c3h,09ah,0bch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa44  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa54  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa64  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa74  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa84  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa94  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aaa4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aab4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aac4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aad4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aae4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aaf4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab04  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ab14  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,099h,021h,0c4h,0bdh	; ab24  .............!..
	defb 001h,01ah,000h,018h,018h,021h,0c4h,0bdh,001h,01ah,000h,018h,0dah,0cdh,091h,0bdh	; ab34  .....!..........
	defb 063h,0cdh,091h,0bdh,06bh,0cdh,091h,0bdh,043h,0cdh,091h,0bdh,04bh,0c5h,001h,0edh	; ab44  c...k...C...K...
	defb 0fbh,0edh,078h,0aah,00fh,038h,0fah,00ch,03eh,0ffh,0edh,079h,03ch,0edh,079h,07ah	; ab54  ..x..8..>..y<.yz
	defb 0eeh,041h,057h,0c1h,07eh,0cdh,0a7h,0bdh,023h,00bh,078h,0b1h,020h,0f6h,03dh,001h	; ab64  .AW.~...#.x. .=.
	defb 0eeh,0fbh,0edh,079h,0edh,079h,00dh,07ah,0eeh,040h,0edh,079h,0eeh,080h,057h,0c3h	; ab74  ...y.y.z.@.y..W.
	defb 09ah,0bch,0cdh,091h,0bdh,06bh,0cdh,091h,0bdh,063h,022h,08ah,0bdh,0cdh,091h,0bdh	; ab84  .....k...c".....
	defb 06bh,0cdh,091h,0bdh,063h,022h,08ch,0bdh,07ah,032h,099h,0bch,0f1h,008h,0e1h,07ch	; ab94  k...c"..z2.....|
	defb 0edh,047h,07dh,0edh,04fh,0f1h,0fdh,0e1h,0ddh,0e1h,0c1h,0d1h,0d9h,0c9h,0c1h,0d1h	; aba4  .G}.O...........
	defb 0ddh,0cdh,0d1h,0d9h,0d0h,0dah,0d2h,0d0h,0d0h,0c0h,0d0h,0d0h,011h,011h,001h,051h	; abb4  ...............Q
	defb 080h,021h,00ch,013h,022h,079h,088h,021h,025h,01dh,022h,069h,080h,03ah,041h,081h	; abc4  .!.."y.!%."i.:A.
	defb 001h,050h,088h,096h,030h,027h,03eh,01dh,032h,068h,088h,0afh,033h,071h,0f5h,0f7h	; abd4  .P..0'>.2h..3q..
	defb 0c1h,04fh,0cbh,0edh,0c2h,080h,000h,000h,000h,008h,000h,008h,0f5h,0f5h,0f5h,0f7h	; abe4  .O..............
	defb 0a9h,0cdh,0f7h,0f7h,080h,000h,096h,004h,0c0h,080h,0c0h,040h,000h,000h,0d1h,0d0h	; abf4  ...........@....
	defb 058h,088h,000h,000h,001h,084h,001h,0ffh,092h,0b2h,0f8h,088h,081h,0d0h,00ah,002h	; ac04  X...............
	defb 0cdh,0cah,0ach,018h,0d1h,0c5h,000h,000h,018h,09dh,0cdh,014h,000h,008h,026h,0c9h	; ac14  ..............&.
	defb 0fdh,010h,011h,0f3h,080h,090h,035h,010h,000h,008h,026h,0c9h,0fdh,087h,03ah,034h	; ac24  ......5...&...:4
	defb 010h,0feh,001h,008h,000h,008h,026h,0c9h,0fdh,0f0h,088h,080h,091h,091h,036h,042h	; ac34  ......&.......6B
	defb 032h,04eh,010h,011h,0f4h,08fh,000h,002h,026h,0c9h,0fdh,080h,011h,025h,095h,0cdh	; ac44  2N......&....%..
	defb 09dh,089h,0c9h,0c1h,081h,081h,081h,080h,000h,004h,026h,0c9h,0fdh,033h,0d0h,081h	; ac54  ..........&..3..
	defb 091h,0f9h,090h,090h,000h,080h,000h,000h,000h,000h,000h,008h,026h,0c9h,0fdh,0a7h	; ac64  ............&...
	defb 07dh,089h,001h,005h,000h,080h,029h,089h,009h,001h,008h,000h,000h,010h,026h,0c9h	; ac74  }.....).......&.
	defb 0fdh,015h,015h,032h,0d0h,091h,052h,055h,04eh,022h,065h,06dh,075h,06ch,061h,000h	; ac84  ...2..RUN"emula.
	defb 043h,022h,02ch,062h,02ch,026h,034h,030h,030h,030h,02ch,026h,032h,030h,030h,000h	; ac94  C",b,&4000,&200.
	defb 040h,010h,0cdh,0c4h,0e0h,0d2h,0b2h,0b2h,03eh,015h,072h,079h,0f7h,0f7h,032h,060h	; aca4  @.......>.ry..2`
	defb 088h,021h,01ch,011h,000h,000h,000h,000h,002h,012h,002h,0c8h,0c7h,0c5h,050h,0d1h	; acb4  .!............P.
	defb 0c5h,031h,0b9h,0c3h,04ch,0f9h,0f2h,0d1h,001h,0c0h,0c2h,0c0h,067h,075h,0f7h,0f7h	; acc4  .1..L.......gu..
	defb 0ffh,0ffh,04bh,059h,041h,041h,040h,001h,040h,001h,040h,041h,065h,075h,0f7h,0f5h	; acd4  ..KYAA@.@.@Aeu..
	defb 061h,0f1h,040h,050h,000h,000h,000h,000h,000h,000h,000h,000h,0f6h,0ffh,0f7h,0f7h	; ace4  a.@P............
	defb 0ffh,0ffh,07fh,07dh,040h,040h,043h,039h,001h,009h,008h,000h,000h,010h,000h,010h	; acf4  ...}@@C9........
	defb 089h,085h,0c9h,0cdh,023h,0b7h,03ah,060h,088h,0c6h,09eh,0feh,040h,030h,002h,036h	; ad04  ....#.:`....@0.6
	defb 040h,032h,0c0h,088h,000h,080h,087h,0b7h,03bh,070h,089h,0c6h,01ch,0d8h,040h,018h	; ad14  @2......;p....@.
	defb 000h,018h,000h,010h,0c0h,090h,0d2h,0d2h,090h,092h,0b0h,0b0h,010h,080h,0c8h,018h	; ad24  ................
	defb 059h,088h,0c1h,050h,0c0h,0c0h,090h,090h,090h,090h,090h,090h,080h,040h,084h,0c8h	; ad34  Y..P.........@..
	defb 0b9h,0adh,0ddh,07eh,004h,0feh,001h,028h,02eh,0ddh,076h,000h,0d5h,0b6h,005h,000h	; ad44  ...~...(..v.....
	defb 005h,018h,004h,03dh,035h,010h,002h,034h,03ch,0ddh,077h,000h,018h,047h,0d5h,0f7h	; ad54  ...=5..4<.w..G..
	defb 001h,0ddh,074h,001h,080h,090h,000h,000h,000h,000h,000h,000h,035h,011h,007h,035h	; ad64  ..t.........5..5
	defb 03ch,0ddh,077h,001h,000h,000h,081h,090h,000h,000h,000h,080h,001h,001h,001h,019h	; ad74  <.w.............
	defb 005h,015h,03dh,018h,002h,03dh,03ch,0ddh,000h,000h,0d0h,051h,000h,000h,000h,000h	; ad84  ..=..=<....Q....
	defb 08fh,001h,000h,000h,000h,020h,00dh,039h,004h,03dh,03dh,019h,000h,011h,019h,059h	; ad94  ..... .9.==....Y
	defb 041h,001h,009h,009h,0c0h,0c0h,072h,042h,010h,0d3h,000h,0d0h,05ch,019h,0d5h,015h	; ada4  A.....rB....\...
	defb 05ch,09dh,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; adb4  \.@.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; adc4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; add4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,005h	; ade4  ................
	defb 005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h	; adf4  ................
	defb 005h,005h,005h,005h,005h,005h,005h,005h,005h,0f2h,0dah,098h,000h,000h,000h,000h	; ae04  ................
	defb 0feh,003h,028h,06fh,001h,070h,0aeh,092h,001h,091h,001h,000h,001h,000h,003h,0d5h	; ae14  ..(o.p..........
	defb 016h,000h,000h,040h,0d0h,002h,000h,003h,000h,090h,050h,032h,067h,0c1h,03eh,001h	; ae24  ...@......P2g.>.
	defb 0ddh,077h,004h,018h,000h,000h,000h,000h,016h,032h,018h,000h,0d1h,091h,043h,002h	; ae34  .w.......2....C.
	defb 0feh,015h,0d0h,0ddh,076h,043h,020h,032h,032h,035h,010h,000h,041h,001h,055h,0e7h	; ae44  ....vC 225..A.U.
	defb 0dfh,000h,040h,0ffh,098h,001h,0feh,0bfh,00dh,000h,0ffh,03fh,0fbh,0a6h,040h,000h	; ae54  ..@........?..@.
	defb 06fh,001h,09bh,001h,09bh,001h,09bh,001h,09bh,001h,000h,000h,0f7h,0b0h,06fh,095h	; ae64  o.............o.
	defb 0dfh,0a1h,051h,081h,040h,000h,0ddh,01fh,001h,009h,000h,000h,0c0h,0c0h,09dh,0ddh	; ae74  ..Q.@...........
	defb 001h,0d5h,096h,000h,092h,091h,0feh,00ah,0b0h,0d6h,0fbh,0ffh,080h,081h,001h,032h	; ae84  ...............2
	defb 079h,088h,03dh,032h,075h,084h,018h,089h,03ah,079h,088h,03ch,034h,03ah,071h,080h	; ae94  y.=2u...:y.<4:q.
	defb 010h,001h,0ddh,07eh,090h,0f8h,096h,001h,030h,008h,0fdh,0ffh,0f7h,0f7h,096h,001h	; aea4  ...~....0.......
	defb 01eh,002h,0fch,008h,000h,080h,000h,090h,030h,090h,00ah,058h,0a5h,09dh,032h,072h	; aeb4  ........0..X..2r
	defb 080h,0c1h,03ah,07ah,0c8h,07ch,0f0h,0d7h,07ah,088h,08ah,0d2h,0bdh,0ffh,0f7h,0f5h	; aec4  ..:z.|..z.......
	defb 0ffh,0ffh,079h,0d9h,0e9h,0c9h,080h,091h,000h,081h,080h,0d5h,0f5h,0f5h,0b1h,0f7h	; aed4  ..y.............
	defb 071h,0f0h,0b8h,0d0h,000h,080h,000h,000h,000h,000h,008h,000h,0f6h,0f7h,0f7h,0f7h	; aee4  q...............
	defb 0ffh,0ffh,0fdh,0fdh,008h,0d8h,03dh,0b5h,001h,019h,000h,000h,002h,011h,0c1h,050h	; aef4  ......=........P
	defb 094h,001h,000h,016h,011h,000h,0d6h,0cdh,075h,0b4h,0d2h,0dch,016h,010h,000h,0d6h	; af04  ........u.......
	defb 0cdh,074h,094h,080h,012h,012h,011h,032h,0d7h,0cdh,075h,0b4h,001h,010h,016h,010h	; af14  .t.....2..u.....
	defb 044h,0d0h,0cdh,050h,0d2h,0d0h,0d2h,0d2h,092h,090h,0d2h,090h,055h,090h,001h,008h	; af24  D..P........U...
	defb 017h,010h,015h,0d0h,0d2h,0d0h,0d2h,0d0h,0d2h,0d0h,0d2h,0d0h,0d2h,0c0h,055h,090h	; af34  ..............U.
	defb 011h,080h,091h,0cdh,0a3h,0afh,011h,04ch,087h,0cdh,0a3h,0a7h,011h,057h,087h,0c0h	; af44  .......L.....W..
	defb 083h,080h,0c9h,0f5h,011h,0d6h,012h,001h,01bh,013h,0cdh,075h,0b4h,0f1h,041h,093h	; af54  ...........u..A.
	defb 011h,087h,027h,000h,042h,010h,000h,000h,000h,000h,000h,000h,0c3h,075h,0f5h,001h	; af64  ..'.B........u..
	defb 006h,013h,0e7h,021h,000h,000h,050h,015h,010h,000h,040h,000h,001h,011h,0d9h,019h	; af74  ...!..P...@.....
	defb 0c1h,075h,0b4h,07bh,019h,0bfh,019h,0a7h,028h,003h,091h,0d9h,011h,0c3h,075h,0b4h	; af84  .u.{....(.....u.
	defb 020h,000h,008h,091h,018h,018h,001h,001h,040h,0edh,0b1h,03dh,020h,0d1h,089h,019h	; af94   .......@..= ...
	defb 0b1h,0d5h,0c9h,0ddh,0f2h,0f0h,090h,0d2h,092h,090h,03ch,090h,019h,0d9h,0a1h,0b5h	; afa4  ..........<.....
	defb 0fdh,0fdh,028h,09dh,09ah,0dah,092h,0d0h,090h,0d0h,090h,0d0h,001h,015h,010h,0c1h	; afb4  ..(.............
	defb 0a3h,0a7h,0feh,0fch,020h,00fh,013h,01ah,047h,013h,01ah,047h,01bh,0ddh,0c1h,0d5h	; afc4  .... ...G..G....
	defb 0b8h,0d1h,0c3h,0a3h,0a7h,0d5h,0cdh,008h,0b9h,0d1h,013h,0c3h,0a3h,0afh,0f7h,0f7h	; afd4  ................
	defb 0b5h,0b7h,03dh,095h,082h,002h,000h,000h,000h,000h,008h,010h,0f5h,0ffh,0f7h,0f7h	; afe4  ..=.............
	defb 0cdh,0a7h,0ffh,0fdh,000h,080h,000h,057h,080h,000h,000h,040h	; aff4  .......W...@
