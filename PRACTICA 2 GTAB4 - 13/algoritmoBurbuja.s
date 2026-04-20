.data
len: .word 10
vect: .word 40,10,-3,4,-7,10,2,3,-20,0
mensaje: .asciz " %d\n"

.text
.global main
@J->R4, aux -> R5

	PUSH {R6,R7,R8,LR}
	LDR R6,=len
	LDR R7,=vect
	LDR R8,[R6]
	LSL R8, R8, #2
	MOV R0, R7
	MOV R1, R8
	BL burbuja
	LDR R0,=mensaje
	MOV R6, #0 @ i = 0
loop: 	
	CMP R6,R8
	BGE fin
	LDR R1,[R7],#4
	bl printf
	ADD R6, R6, #4
	b loop
	
fin: 
	POP {R6,R7,R8,LR}
	bx lr

burbuja:	
	PUSH {R4,R5,R6,LR}
	MOV R4, R0
	MOV R5, R1
	MOV R6, #1 @i = 1
	LSL R6, R6, #2
loopb:	CMP R6, R5
	BGE finb
	MOV R0, R4 @v
	MOV R1, R5 @len
	MOV R2, R6 @i
	BL recorre
	ADD R6, R6, #4
	B loopb
finb:	
	POP {R4,R5,R6,LR}
	bx lr



recorre:	
	PUSH {R4,R5,R6,R7,R9,LR}
	@R0 = v
	@R1 = len
	@R2 = i
	MOV R7, #0 @j = 0
loopr:	
	SUB R9, R1, R2 @len - i
	CMP R7, R9
	BGE finr
	LDR R4,[R0,R7] @v[j]
	ADD R6, R7, #4 @j+1
	LDR R5,[R0,R6] @v[j+1]
	CMP R4, R5
	BLE salto
	STR R4,[R0,R6]
	STR R5,[R0,R7]
salto: 	
	ADD R7, R7, #4	
	B loopr
finr:	
	POP {R4,R5,R6,R7,R9,LR}
	bx lr
