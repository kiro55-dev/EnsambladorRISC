.data
tam:	.word 10
A:  .word 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
B:	.word 1, 1, 2, 2, 3, 3, 4, 4, 5, 5
C:  .word 1, 1, 1, 1, 1, 1, 1, 1, 1, 1;

.text
.global main
@R4, R5 y R6 van a almacenar las direcciones de memoria
@R7, R8 almacenan los contenidos
@R8 es el contador

main:	ldr R4, =tam      @Cargamos la direccion de memoria de tam
		ldr R9, [R4]      @almacenamos el tamanio
		ldr R4, =A		  @Cargamos las direcciones de memoria de los tres arrays en registros diferentes
		ldr R5, =B
		ldr R6, =C
loop:	cmp R9, #0		  @Hacemos la comparacion para saber si hemos terminado
		beq salir         
		ldr R7, [R5], #4  @Cogemos el dato correspondiente del array B
		ldr R8, [R6], #4  @Cogemos el dato correspondiente del array C
		add R7, R7, R8    @Sumamos los dos contenidos
		str R7, [R4], #4  @almacenamos en memoria el resultado
		sub R9, R9, #1    @Actualizamos contador
		b loop			  @Salto del bucle
salir:  bx lr
		