 .data
 @DirCancionActual es el puntero de la canción que toca reproducir, comenzará por 0x00000040 en nuestro ejemplo.
DirCancionActual: .word 0
@ Hay 5 canciones en la lista.
@Cada canción está representada por dos direcciones consecutivas de memoria en hexadecimal
@ la primera dirección indica la dir. de memoria de inicio de la canción, por ejemplo, 0x00000040, y la siguiente dirección indica la dirección de memoria fin de esa canción
ListaReproduccion: .word 0x00000040,0x00000080,0x00000100,0x00000200,0x00000240,0x00000280,0x00000300,0x00000400,0x00000440,0x00000480

.text
.global main

main:ldr r4, = ListaReproduccion @Inicializamos un registro con la dirección base de la lista
		mov R7, #5
loop:   cmp R7, #0
		ble fin
ldr r5, [r4], #8  @Leemos la dirección de memoria donde se encuentra el inicio de la canción que se va a reproducir
		cmp r5, #0x00000100
		ldr r6, = DirCancionActual @Dirección de la canción que se va a reproducir
		str r5, [r6] @Guardamos la dirección de inicio de la canción que se va a reproducir
	    @Aquí habría un código que leería las direcciones de memoria asociados a la canción, pero lo vamos a omitir en esta práctica.
		addeq r4, r4, #8
                             subeq R7, R7, #1
		sub R7, R7, #1
		b loop

fin: bx lr   @Termina el programa
