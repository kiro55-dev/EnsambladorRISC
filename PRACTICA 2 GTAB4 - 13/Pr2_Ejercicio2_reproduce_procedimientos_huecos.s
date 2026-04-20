.data
@DirCancionActual es el puntero de la canción que toca reproducir, comenzará por 0x00000040 en nuestro ejemplo.
DirCancionActual: .word 0
@ Hay 5 canciones en la lista.
@Cada canción está representada por dos direcciones consecutivas de memoria en hexadecimal
@ la primera dirección indica la dir. de memoria de inicio de la canción, por ejemplo, 0x00000040, y la siguiente dirección indica la dirección de memoria fin de esa canción
ListaReproduccion: .word 0x00000040,0x00000080,0x00000100,0x00000200,0x00000240,0x00000280,0x00000300,0x00000400,0x00000440,0x00000480

DirReproductor: .space 4  @ se reserva una palabra de cuatro bytes para escribir el sonido que se reproduce en ese instante


.text

reproduce:
push {r5,r6,r7,lr}
  mov r6,r2 @DirReproductor = reproduccion de cada sonido de la cancion se activa cuando se escribe la palabra correspondiente de la cancion en esa direccion
sonido: cmp r0,r1
   bgt return
   ldr r5,[r0]
   str r5, [r6] @ se reproduce esa palabra de la cancion con el sonido correspondiente en el dispositivo reproductor
   add r0,#4
   b sonido
return:	cmp r0,r1
   subeq r0,r0,r0
pop {r5,r6,r7,lr}
bx lr

.global main


main:	push {r4,r5,r6,r7,r8,lr}
   ldr r4, = ListaReproduccion @Inicializamos un registro con la dirección base de la lista
   mov r7,#0
lista:	
	ldr r5, [r4]  @Leemos la dirección de memoria donde se encuentra el inicio de la canción que se va a reproducir
    ldr r6, [r4,#4]  @Leemos la dirección de memoria donde se encuentra el final de la canción que se va a reproducir
	
	ldr r2,=DirReproductor
	mov r0, r5
	mov r1, r6
	CMP R7, #2
	bne salto
	bl reproduce
     @REPRODUCIR LA CANCION r7 LLAMANDO A LA RUTINA reproduce

 @Aquí habría un código que leería las direcciones de memoria asociados a la canción, pero lo vamos a omitir en esta práctica.
salto:
	add r4, r4, #8 @Avanzamos a la siguiente canción (incrementamos el puntero en 8 bytes)
	add r7,#1
	cmp r7,#5
	blt lista

	pop {r4,r5,r6,r7,r8,lr}
	fin: bx lr   @Termina el programa
