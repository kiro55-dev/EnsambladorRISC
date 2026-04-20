.data
tam:	.word 10
datos_int:	.word 1, 2, 4, -3, 7, 9, 6, 8, -2, -40
caracteres: .asciz "abcdefghij"
res:	.word 0

.text
.global main
main:		ldr r5, =tam                                @cargamos la direccion de memoria del dato tam en r5                
		  	ldr r6, [r5]                        @cargamos el dato tam en r6 (la direccion está dada por r5)
				ldr r2, =datos_int          @cargamos la de direccion de memoria del dato datos_int en r2
				mov r3, #0                  @carga el valor 0 en r3
loop_int:	cmp r6, #0                                  @Compara r6 con 0 y actualiza el flag de condición
				beq salir1                  @Si el flag Z = 0 (r6 = 0) entonces salta a la etiqueta salir1
				ldr r4, [r2]                @carga en r4 el contenido de la direccion de memoria indicada por r2 (en este casi es 1, el primer elemento del "array")
				add r4, r4, #15             @Al elemento cargado anteriormente le suma 15
				str r4, [r2], #4            @Almacena en memoria en la misma dirección en la que estaba el dato original el elemento al cual se le ha sumado 15 y actualiza R2 para la proxima iteraccion
				sub r6, r6, #1	            @disminuimos el contador en 1
				b loop_int	            @Salto del bucle (Lo que estamos haciendo en general es sumarle a todos los elemento del array 15)
								
salir1:	ldr r5, =tam				            @Volvemos a cargar la cargar la direccion de memoria del tam en R5
				ldr r6, [r5]	            @Cargamos el contenido de la direccion contenida en R5 en R6
				ldr r5, =caracteres	    @Cargamos en R5 la dirección de memoria de caracteres
loop_char:	cmp r6, #0			            @Comparamos R6 y 0 para actualizar los flags de condicion y saber cuando acabar el bucle
				beq salir2		    @Si R6 y 0 son iguales salimos del bucle
				ldrb r7, [r5]	            @Cargamos un unico Byte en R7 del contenido almacenado en la direccion de memoria que contiene R5
				sub r7, r7,#32		    @Restamos 32 al valor cargado anteriormente
				strb r7, [r5], #1	    @Gardarmos en memoria el valor modificado en la misma direccón donde estaba (modificas valor original)
				sub r6, r6, #1		    @Restas 1 al contador (R6)
				b loop_char		    @Salto del bucle (Lo que estamos haciendo es pasar de minuscula a mayuscula)
salir2:
		bx lr		   			    @Finaliza el programa
