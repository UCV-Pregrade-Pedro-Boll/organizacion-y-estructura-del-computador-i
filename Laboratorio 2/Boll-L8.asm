#	Jueves 11-1 
#	Profesor Teoria: Esther Rosario
#	Preparador Lab: Jose Herrera
#	Integrante: Pedro Luis Boll Lugo CI: 20173376
#	Descripcion: 
#		Hacer un programa que lea dos arreglos A y B de operandos, c/u compuesto de 
#		n (2<=n<=10) numeros entero base 10, y produsca como resultado un arreglo C
#		con la operacion logica AND de estos, esto es, C[i]=A[i]&B[i]

	.data
		
		A: .space 40 	#	Reservo el espacio de memoria del arreglo A
		B: .space 40	#       De la misma manera con el arreglo B
		C: .space 40 	#	Idem para el arreglo C
		espacio: .asciiz " " 		# 	Creo un string para imprimir un espacio entre numeros	
		mensaje1: .asciiz "Por favor ingresa el tamaño del arreglo:\n" #	mensaje para enviar al usuario
		mensaje2: .asciiz "Ingrese los numeros del primer arreglo:\n"  #	mensaje para enviar al usuario
		mensaje3: .asciiz "Ingrese los numeros del segundo arreglo:\n" #	mensaje para enviar al usuario
		mensaje4: .asciiz "El resultado es:\n"  #	mensaje para enviar al usuario
	.text 
		.globl main
		main:
			la $a0 mensaje1		#	Cargo la direccion del mensaje1 de usuario
			li $v0 4		#	Realizo la carga del llamado al sistema
			syscall			#	Hago el llamado a sistema
			li $t0,2		#	Creo un registro para comparacion y validacion de n (limite inf)
			li $t1,10		#	Creo un registro para comparaccion y validacion de n (limite tope)
			li $v0,5		#	Llamada para leer enteros 
			syscall			#	Llamada al sistema
			move $t4, $v0		#	Muevo de registro para no perder su valor
			blt $t4, $t0, main	#	Cambio de regustro para no perder el valor ingresado
			bgt $t4, $t1, main	#	Cambio de regustro para no perder el valor ingresado
		finmain:
		li $t0,0		#	Redefino para usar como indice
		li $t1,0		#	Redefino para usar al momento de mover el arreglo
		li $t2,4		#	Redefino para usar al desplazamiento 
			
		#	Primer ciclo para leer el arreglo A
		la $a0 mensaje2		#	Cargo la direccion del mensaje1 de usuario
		li $v0 4		#	Realizo la carga del llamado al sistema
		syscall			#	Hago el llamado a sistema
		for:
			beq $t0, $t4, finfor #	Verifico si son iguales para saltar al finfor, sino 
					     #  se ejecutan lass instrucciones siguientes
			li $v0,5	#	Llamada para leer enteros
			syscall		#	Llamada al sistema
			sw $v0, A($t1)	#	Guardo lo que tiene el registro en la direccion
			addi $t0,$t0,1	#	Incremento el contador de movimiento
			mul $t1,$t0,$t2 #	Incremento en 4 bytes por vez para guardar en el 
					#	siguiente registro	
			j for		#	Retorno con el salto a la etiqueta for
		finfor:		
			li $t0,0	#	Revaloriso el registro para reutilizarlo
			li $t1,0	#	Reutilizo
		
		#	Segundo ciclo para leer el arreglo B
		
		la $a0 mensaje3		#	Cargo la direccion del mensaje1 de usuario
		li $v0 4		#	Realizo la carga del llamado al sistema
		syscall			#	Hago el llamado a sistema
		for2:	
			beq $t0,$t4, finfor2 #	Verifico si son iguales para saltar al finfor2, sino
					     #	se ejecutan las las intrucciones que siguen
			li $v0,5	#	Llamada para leer enteros
			syscall		#	Llamada al sistema
			sw $v0, B($t1)	#	Guardo lo que se leyo en la direccion 
			addi $t0,$t0,1	#	Incremento el contador de movimiento
			mul $t1,$t0,$t2 #	Incremento en 4 bytes por vez para guardar en el 
					#	siguiente registro
			j for2		#	Retorno con el salto a la etiqueta for2
		finfor2:
		li $t0,0	#	Revaloriso el registro para reutilizarlo
		li $t1,0	#	Reutilizo
		
		#	Tercer ciclo para realizar la operacion AND
		operacion:
			beq $t0,$t4,finoperacion # Verifico si son iguales para saltar al finoperacion, 
	                       			 # sino se ejecutan las las intrucciones que siguen 
			lw $s1,A($t1)	#	Cargamos la direccion del primer arreglo en la posicion
			lw $s2,B($t1)	#	Cargamos la direccion del segundo arreglo en la misma posicion
			and $t3,$s1,$s2 #	Realizamos la operacion logica AND de los dos operandos de los
					#	los arreglos A y B
			sw $t3,C($t1)	#	Guardamos el resultado en el arreglo C
			addi $t0,$t0,1	#	Incremento el contador de movimiento
			mul $t1,$t0,$t2 #	Incremento en 4 bytes por vez para guardar en el 
					#	siguiente registro 
			j operacion	#	Retorno con el salto a la etiqueta operacion	
		finoperacion:

		li $t0,0	#	Revaloriso el registro para reutilizarlo
		li $t1,0	#	Reutilizo

		la $a0,mensaje4	#	Cargo el mensaje4 para imprimirlo
		li $v0,4	#	Indico llamado a un string
		syscall		#	Realizo el llamado al sistema
			
		#	Cuarto Ciclo para imprimir el arreglo resultante
		imprimir:
			beq  $t0, $t4,final #	 Verifico si son iguales para saltar al final, 
                        		    #	 sino se ejecutan las las intrucciones que siguen 
			lw $a0,C($t1)	#	Cargamos la direcion del arreglo de resultado en la posicion
			li $v0,1	#	Realizo el llamado para imprimir entero por pantalla.
			syscall		#	Hago el llamado al sistema
			li $v0,4 	#	Hago llamado para imprimir el espacio por pantalla.
			la $a0,espacio	#	Cargo la direccion del espacio 
			syscall		#	Hago el llamdo al sistema
			addi $t0,$t0,1 	#	Incrementa en 1 al indice que se va moviendo en el arreglo.
      			mul $t1,$t0,$t2	#	Incrementa a los siguietes 4 bytes para almacenar el otro entero del registro.
	                j imprimir 	#	Retorno con el salto a la etiqueta imprimir.
		final:
