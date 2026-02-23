#	Jueves 11-1 
#	Profesor Teoria: Esther Rosario
#	Preparador Lab: Jose Herrera
#	Integrante: Pedro Luis Boll Lugo CI: 20173376
#	Descripcion: 
#		Proyecto final de laboratorio: mediante el desarrollo de un programa, que integrando los 
#		conocimientos y destrezas adquiridos en la materia, se dise�e y simule el computador PROC-I.

###############################################################################################################################
	.data

		#	Seccion de declaracion de mapa de memoria
		.align 2
		RPG: .word  0,0,0,0,0,0,0,0		#	Reservo el espacio de memoria para los registros generales
		.align 2	
		Instrucciones_programa: .space  65536	#	Reservo el espacio de memoria de instrucciones de programa
		.align 2
		Datos_programa: .space  32768		#	Reservo el espacio de memoria de los datos para el programa
		.align 2
		Pila: .space  32768			#	Reservo el espacio de memoria correspondiente a las pila

		#----------------------------------------------------------------------------#

		#	Mensajes de consola
		
		mensaje1: .asciiz "\n"
		mensaje2: .asciiz "Estado del procesador:\n"
		mensaje3: .asciiz "RPG"
		mensaje4: .asciiz " "
		mensaje5: .asciiz "Desensamblaje del programa:\n"
		halt: .asciiz "HALT\n"
		start: .asciiz "\nSTART\n"
		loadi: .asciiz "LOADI"
		load: .asciiz "LOAD"
		store: .asciiz "STORE"
		push: .asciiz "PUSH"
		pop: .asciiz "POP"
		Move: .asciiz "MOVE"
		Mult: .asciiz "MULT"
		DIV: .asciiz "DIV"
		AND: .asciiz "AND"
		OR: .asciiz "OR"
		rpg0: .asciiz "RPG0,"
		rpg1: .asciiz "RPG1,"
		rpg2: .asciiz "RPG2,"
		rpg3: .asciiz "RPG3,"
		rpg4: .asciiz "RPG4,"
		rpg5: .asciiz "RPG5,"
		rpg6: .asciiz "RPG6,"
		rpg7: .asciiz "RPG7,"
		PC: .asciiz "PC "
		IR: .asciiz "IR "
		MAR: .asciiz "MAR "
		MDR: .asciiz "MDR "
		AC: .asciiz "AC " 
		RE: .asciiz "RE "
		TP: .asciiz "TP "
		BP: .asciiz "BP "
		num1: .asciiz "1\n"
		num2: .asciiz "2\n"
		num3: .asciiz "3\n"
		num4: .asciiz "4\n"
		num5: .asciiz "5\n"
		num6: .asciiz "6\n"
		num7: .asciiz "7\n"
		num8: .asciiz "8\n"
		num9: .asciiz "9\n"
		num0: .asciiz "0\n"
		pase: .asciiz "\npor aqui pase\n"
		#----------------------------------------------------------------------------#	

		#	Seccion de instrucciones del programa

		programa: .word 0x88000000,0x90001002,0x90001404,0xc0000e02,0xa0000e02,0xe0000000


###############################################################################################################################

	.text
		li $t1, 0		#	Indice de arreglo que recorre el programa de progroma
		li $t2, 0xe0000000	#	Codigo hexadecimal de la instruccion halt para detener el programa
		li $t3, 4		#	Multiplicador para acceder el programa
		la $a0, mensaje5	#	Muestro el mensaje5 al usuario
		li $v0, 4		#	Cargo para mostrar string
		syscall			#	Realizo el llamado al sistema
		#----------------------------------------------------------------------------#
		ciclo:						#	Ciclo para recorrer el programa dado
			lw $a0, programa($t1) 			#	cargo la instruccion que voy a guardar en memoria
			beq $a0, $t2, fin			#	Si la instruccion tiene el codigo de halt no hago mas nada
			sw $a0, Instrucciones_programa($t1)	# 	Guardo las instrucciones en el area de instrucciones de memoria
			#----------------------------------------------------------------------------#
				#	Fase de busqueda de la instruccion
				move $s2, $t1				#	Muevo el contenido de mi posicion del ciclo para usarla como MAR
				la $s0, Instrucciones_programa($s2)	#	Cargo la direccion de memoria de la instruccion en el PC
				move $s3, $s0				#	Muevo la direccion del PC al MDR
				addi $s0, $s0, 4			#	Me muevo en la siguiente direccion en el PC
				move $s1, $s3 				#	Muevo la direccion del MDR al IR
			#----------------------------------------------------------------------------#
				#	Fase de ejecucion de la instruccion
				lw $t4, Instrucciones_programa($t1) 	#	Cargo de la memoria la instruccion
				move $t5, $t4				#	Copio la instruccion para el codigo de operacion
				move $t6, $t4				#	Copio la instruccion para el primer operando
				move $t7, $t4				#	Copio la instruccion para el modo de direccionamiento	
				move $t8, $t4				#	Copio la instruccion para el segundo operando
			#----------------------------------------------------------------------------#
					srl $t5, $t5, 27		#	Obtengo el Codigo Operacion
					li $t9, 17
					bne $t5, $t9, ldi
					la $a0, start
					b imprimir3
				ldi:	
					li $t9, 18
					bne $t5, $t9, lod
					la $a0, loadi
					b imprimir
				lod:	
					li $t9, 19
					bne $t5, $t9, stor
					la $a0, load
					b imprimir
				stor:	
					li $t9, 20
					bne $t5, $t9, psh
					la $a0, store
					b imprimir
				psh:	
					li $t9, 21
					bne $t5, $t9, pops
					la $a0, push
					b imprimir
				pops:	
					li $t9, 22
					bne $t5, $t9, mover
					la $a0, pop
					b imprimir
				mover:	
					li $t9, 23
					bne $t5, $t9, multiplicar
					la $a0, Move
					b imprimir
				multiplicar:	
					li $t9, 24
					bne $t5, $t9, dividir
					la $a0, Mult
					b imprimir
				dividir:	
					li $t9, 25
					bne $t5, $t9, y
					la $a0, DIV
					b imprimir
				y:	
					li $t9, 26
					bne $t5, $t9, o
					la $a0, AND
					b imprimir
				o:	
					la $a0, OR
					b imprimir
				imprimir:
					li $v0, 4
					syscall
					la $a0, mensaje4
					li $v0, 4
					syscall
			#----------------------------------------------------------------------------#
					sll $t8, $t8, 23		#	Remuevo de la izquierda COP, OP1 y MD
					srl $t8, $t8, 24		#	Relleno con 0 y obtengo el operando 2
					bne $t8, 0, r1
					la $a0, rpg0
					b imprimir2
				r1:	 
					bne $t8, 1, r2
					la $a0, rpg1
					b imprimir2
				r2:
					bne $t8, 2, r3
					la $a0, rpg2
					b imprimir2
				r3: 	
					bne $t8, 3, r4
					la $a0, rpg3
					b imprimir2
				r4:
					bne $t8, 4, r5
					la $a0, rpg4
					b imprimir2
				r5:
					bne $t8, 5, r6
					la $a0, rpg5
					b imprimir2
				r6:	
					bne $t8, 6, r7
					la $a0, rpg6
					b imprimir2
				r7:
					la $a0, rpg7
				imprimir2:
					li $v0, 4
					syscall
					la $a0, mensaje4
					li $v0, 4
					syscall

			#----------------------------------------------------------------------------#	
					sll $t6, $t6, 5			#	Remuevo de la izquierda el COP
					srl $t6, $t6, 15		#	Relleno con 0 el resto de la instruccion para obtener el operando 1
					bne $t6, 0, nume1
					la $a0, num0
					b imprimir3
				nume1:	 
					bne $t6, 1, nume2
					la $a0, num1
					b imprimir3
				nume2:
					bne $t6, 2, nume3
					la $a0, num2
					b imprimir3
				nume3: 	
					bne $t6, 3, nume4
					la $a0, num3
					b imprimir3
				nume4:
					bne $t6, 4, nume5
					la $a0, num4
					b imprimir3
				nume5:
					bne $t6, 5, nume6
					la $a0, num5
					b imprimir3
				nume6:	
					bne $t6, 6, nume7
					la $a0, num6
					b imprimir3
				nume7:
					bne $t6, 6, nume8
					la $a0, num7
					b imprimir3
				nume8:
					bne $t6, 6, nume9
					la $a0, num8
					b imprimir3
				nume9:
					la $a0, num9
				imprimir3:
					li $v0, 4
					syscall
			#----------------------------------------------------------------------------#	
					sll $t7, $t7, 22		#	Remuevo de la izquierda COP y OP1
					srl $t7, $t7, 31		#	Relleno con 0 el resto de la instruccion para obtener el MD
			#----------------------------------------------------------------------------#	
				#	Operaciones de Carga Almancenamiento
				#	Carga Inmediata
				bne $t5, 18, carga
				li $t9, 0
				#----------------------------------------------------------------------------#	
				ciclocarga:
					beq $t9, 7,finciclocarga
					bne $t9, $t5, salto
					sw $t6, RPG($t9)
					li $v0, 4
					la $a0, pase 
					syscall
				salto:
					addi $t9, $t9, 1	
					b ciclocarga
				finciclocarga:
				#----------------------------------------------------------------------------#	
				b fin3
			carga:
				#	Carga a registro
				bne $t5, 19, guardar	
				lw $t9, Datos_programa($t6)
				sw $t9, RPG($t1)
				b fin3
			guardar:
				bne $t5, 20, Push
				lw $t9, RPG($t1)
				sw $t9, Datos_programa($t1)	
				j fin3
			Push:
				#bne $t5,21, Pop
				#j fin3
			#Pop:
				#bne $t5, 22, MoveR
				#j fin3
			#MoveR:
				#bne $t5, 23, Aritmetico
				#j fin3
			aritmetico:
				#	Operaciones Aritmetico-Logicas
				bne $t5, 24, divi
				lw $t9, RPG($t1)
				lw $a0, Datos_programa($t1)
				li $v0, 1
				syscall
				mult $t9, $a3
				sw $t9, RPG($t1)
				j fin3
			divi:
				bne $t5, 25, And
				lw $t9, RPG($t1)
				lw $a3, Datos_programa($t1)
				div $t9, $a3
				j fin3
			And:	
				bne $t5, 26, Or
				lw $t9, RPG($t1)
				lw $a3, Datos_programa($t1)
				and $t9, $t9 ,$a3
				j fin3
			Or:	
				lw $t9, RPG($t1)
				lw $a3, Datos_programa($t1)
				or $t9, $t9, $a3
			fin3:
			#----------------------------------------------------------------------------#	

			addi $t0, $t0,1				#	Aumento en 1 para moverme
			mul $t1, $t0, $t3			#	Recorro el acceso a las siguiente instruccion del programa
			j  ciclo				#	Salto del ciclo 
		fin:						#	Etiqueta que permite el continuar el program
		#----------------------------------------------------------------------------#
		la $a0, halt		#	Muestro la instruccion final
		li $v0, 4		#	La cargo para mostrar string
		syscall			#	Realizo el llamado al sistema
		la $a0, mensaje1	#	Muestro el mensaje1 al usuario
		li $v0, 4		#	Cargo para mostrar string
		syscall			# 	Realizo el llamado al sistema
		li $t0, 0		#	Reseteo el registro para usarlo de nuevo
		li $t1, 0		#	Reseteo el registro para usarlo de nuevo
		li $t4, 8		#	Indice limite del RPG
		#----------------------------------------------------------------------------#	
		# Muestro el estado del procesador
		la $a0, mensaje2		#	Muestro el mensaje2 al usuario
		li $v0, 4			#	Cargo para mostrar string
		syscall				#	Realizo el llamado al sistema
		ciclo2:				#	Etiqueta para recorrer el repertorio de registros
			beq $t0, $t4, fin2	#	Si ya recorri los 8 registros del sistema
			la $a0, mensaje3	#	Muestro el mensaje3 al usuario
			li $v0, 4		#	Cargo para mostrar string
			syscall			#	Realizo el llamado al sistema
			move $a0, $t0		#	Aprovecho para usar dentro del mensaje
			li $v0, 1		#	Cargo para mostrar un entero
			syscall			#	Realizo el llamado al sistema
			la $a0, mensaje4	#	Muestro el mensaje3 al usuario
			li $v0, 4		#	Cargo para mostrar string
			syscall			#	Realizo el llamado al sistema
			lw $a0, RPG($t1)	#	Cargo el contenido de ellos
			li $v0, 1		# 	Cargo para mostrar un entero
			syscall			# 	Realizo el llamado al sistema
			la $a0, mensaje1	#	Muestro el mensaje1 al usuario
			li $v0, 4		#	Cargo para mostrar string
			syscall			# 	Realizo el llamado al sistema
			addi $t0, $t0, 1	#	Aumento el espacio a recorrer
			mul $t1, $t0, $t3	#	Aumento el acceso dentro de los registros
			j ciclo2		#	Realizo el salto del ciclo
		fin2:				#	Etiqueta del fin del sistema
		la $a0, PC		#	Muestro el registro del PC al usuario
		li $v0, 4		#	Cargo para mostrar string
		syscall			#	Realizo el llamado al sistema
		la $a0, mensaje4	#	Muestro el mensaje3 al usuario
		li $v0, 4		#	Cargo para mostrar string
		syscall			#	Realizo el llamado al sistema
		move $a0, $s0		#	Muevo el contenido del registro del PC
		li $v0, 34		#	Cargo para mostrar un entero en hexadecimal
		syscall			#	Realizo el llamado al sistema
		la $a0, mensaje1	#	Muestro el mensaje1 al usuario
		li $v0, 4		#	Cargo para mostrar string
		syscall			# 	Realizo el llamado al sistema
		la $a0, IR		#	Muestro el registro IR  al usuario
		li $v0, 4		#	Cargo para mostrar string
		syscall			#	Realizo el llamado al sistema
		la $a0, mensaje4	#	Muestro el mensaje3 al usuario
		li $v0, 4		#	Cargo para mostrar string
		syscall			#	Realizo el llamado al sistema
		move $a0, $s1		#	Muevo el contenido del registro del IR
		li $v0, 34		#	Cargo para mostrar entero en hexadecimal
		syscall			#	Realizo el llamado al sistema
		la $a0, mensaje1	#	Muestro el mensaje1 al usuario
		li $v0, 4		#	Cargo para mostrar string
		syscall			# 	Realizo el llamado al sistema
		la $a0, MAR		#	Muestro el registro MAR al usuario
		li $v0, 4		#	Cargo para mostrar string
		syscall			#	Realizo el llamado al sistema
		la $a0, mensaje4	#	Muestro el mensaje3 al usuario
		li $v0, 4		#	Cargo para mostrar string
		syscall			#	Realizo el llamado al sistema
		move $a0, $s2		#	Muevo el contenido del registro MAR
		li $v0, 34		#	Cargo para mostrar entero en hexadecimal
		syscall			#	Realizo el llamado al sistema
		la $a0, mensaje1	#	Muestro el mensaje1 al usuario
		li $v0, 4		#	Cargo para mostrar string
		syscall			# 	Realizo el llamado al sistema
		la $a0, MDR		#	Muestro el registro MDR al usuario
		li $v0, 4		#	Cargo para mostrar string
		syscall			#	Realizo el llamado al sistema
		la $a0, mensaje4	#	Muestro el mensaje3 al usuario
		li $v0, 4		#	Cargo para mostrar string
		syscall			#	Realizo el llamado al sistema
		move $a0, $s3		#	Muevo el contenido del registro MDR
		li $v0, 34		#	Cargo para mostrar entero en hexadecimal
		syscall			#	Realizo el llamado al sistema
		la $a0, mensaje1	#	Muestro el mensaje1 al usuario
		li $v0, 4		#	Cargo para mostrar string
		syscall			# 	Realizo el llamado al sistema
		la $a0, AC		#	Muestro el registro AC al usuario
		li $v0, 4		#	Cargo para mostrar string
		syscall			#	Realizo el llamado al sistema
		la $a0, mensaje4	#	Muestro el mensaje3 al usuario
		li $v0, 4		#	Cargo para mostrar string
		syscall			#	Realizo el llamado al sistema
		move $a0, $s4		#	Muevo el contenido del registro AC
		li $v0, 1		#	Cargo para mostrar entero
		syscall			#	Realizo el llamado al sistema
		la $a0, mensaje1	#	Muestro el mensaje1 al usuario
		li $v0, 4		#	Cargo para mostrar string
		syscall			# 	Realizo el llamado al sistema
		la $a0, TP		#	Muestro el registro TP al usuario
		li $v0, 4		#	Cargo para mostrar string
		syscall			#	Realizo el llamado al sistema
		la $a0, mensaje4	#	Muestro el mensaje3 al usuario
		li $v0, 4		#	Cargo para mostrar string
		syscall			#	Realizo el llamado al sistema
		move $a0, $s5		#	Muevo el contenido del registro TP
		li $v0, 34		#	Cargo para mostrar entero en hexadecimal
		syscall			#	Realizo el llamado al sistema
		la $a0, mensaje1	#	Muestro el mensaje1 al usuario
		li $v0, 4		#	Cargo para mostrar string
		syscall			# 	Realizo el llamado al sistema
		la $a0, BP		#	Muestro el el registro BP al usuario
		li $v0, 4		#	Cargo para mostrar string
		syscall			#	Realizo el llamado al sistema
		la $a0, mensaje4	#	Muestro el mensaje3 al usuario
		li $v0, 4		#	Cargo para mostrar string
		syscall			#	Realizo el llamado al sistema
		move $a0, $s6		#	Muevo el contenido del registro BP
		li $v0, 34		#	Cargo para mostrar entero en hexadecimal
		syscall			#	Realizo el llamado al sistema
		la $a0, mensaje1	#	Muestro el mensaje1 al usuario
		li $v0, 4		#	Cargo para mostrar string
		syscall			# 	Realizo el llamado al sistema
		#----------------------------------------------------------------------------#
