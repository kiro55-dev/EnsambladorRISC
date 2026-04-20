.data
A:  .word 13	@ Primer dato a operar
B:  .word 26	@ Segundo dato a operar
cubo:    .word 0 @ Variable para almacenar el cubo
suma:    .word 0 @ Variable para almacenar la suma




.text
.global main			@ declaramos la etiqueta "main" como global para que pueda ser llamda desde fuera de este program (SO)
main:		ldr r0, =A	@ cargamos la direccion del primer dato en r0
		ldr r1, [r0]	@ cargamos el primer dato en r1 (direccion indicada por r0)
		ldr r0, =B	@ cargamos la direccion del segundo dato en r0
		ldr r2, [r0]	@ cargamos el segundo dato en r2 (direccion indicada por r0)
		mul r0, r1, r2	@ Multiplicamos los registros y el resultado va a r0
		mul r4, r0, r1	@ Multiplicamos los registros y el resultado va a r0
		ldr r3, =cubo	@ cargamos la direccion del resultado en r3
		str r4, [r3]	@ almacenamos el resultado (r0) en cubo(direccion indicada por r3)

		add r0, r1, r2	@ sumamos los registros y el resultado va r0

		ldr r3, =suma	@ cargamos la direccion del resultado en r3
		str r0, [r3]	@ almacenamos el resultado (r0) en suma (direccion indicada por r3)

fin:	bx lr			@ terminamos el programa (saltamos de vuelta al codigo que invoco "main")
