#	Jueves 11-1 
#	Profesor Teoria: Esther Rosario
#	Preparador Lab: Jose Herrera
#	Integrante: Pedro Luis Boll Lugo CI: 20173376
#	Descripcion: 
#		Programa que indica por consola el estado final de la memoria en MIPS
#		indicando direcciones en y sus contenidos con los datos dde
#		<APELLIDO><C.I.><MES><AÑO><SEXO> almacenados en formato hexadecinal
#		en orden "big endian" y "little endian" y aliniados en frontera de palabra


	.data
		APELLIDO: .space 12
		CEDULA: .space 4
		MES:	.space 4
		YEAR:	.space 4
		SEXO:	.space 4
		mensaje1: .asciiz "Por favor ingrese el apellido: \n"
		mensaje2: .asciiz "Por favor ingrese la cedula: \n"
		mensaje3: .asciiz "Por favor ingrese el mes: \n"
		mensaje4: .asciiz "Por favor ingrese el año: \n"
		mensaje5: .asciiz "por favor ingrese el sexo: \n"
		M:	.asciiz "M"
		F:	.asciiz "F"
		mensaje6: .asciiz "	"
		mensaje7: .asciiz "\n"
		mensaje8: .asciiz "Dir. de Memoria	Memoria B.E.	Memoria L.E.	Dato\n"
	.text
		.globl main  
		main:
			li $t0, 1			#	Cargo el inmediato para comparar con el mes
			li $t1, 12			#	Cargo el inmediato para comparar con el mes
			li $t2, 1900			#	Cargo el inmediato para comparar con el año 
			li $t3, 2025			#	Cargo el inmediato para comparar con el año
			la $t5, M			#	Cargo la variable M en el registro
			la $t6,	F			#	Cargo la variable F en el registro
			
			#	Pedimos que se suministre el apellido

			li $v0,4			#	Preparo el llamado para imprimir
			la $a0, mensaje1		#	Cargo el mensaje a enviar al usuario
			syscall				#	Realizo el llamado al sistema
			li $v0, 8			#	Preparo el llamado para pedir un string
			la $a1, 12			#	Coloco el parametro de maxima entrada a 35
			la $a0, APELLIDO
			syscall				#	Hago el llamado al sistema
#			sw $v0, APELLIDO			#	Guardamos la apellido
			
			#	Pedimos que se suministre la cedula

			li $v0,4			#	Preparo el llamado para imprimir
			la $a0, mensaje2		#	Cargo el mensaje a enviar al usuario
			syscall				#	Realizo el llamado al sistema
			li $v0, 5			#	Preparo el llamado parar pedir un entero
			syscall 			#	Hago el llamado al sistema 
			sw $v0, CEDULA			#	guardamos la cedula

			#	Pedimos que se suministre el mes
			
			mes:					
				li $v0, 4			#	Preparo el llamado para imprimir
				la $a0, mensaje3		#	Cargo el mensaje a enviar al usuario
				syscall				#	Realizo el llamado al sistema
				li $v0, 5			#	Preparo el llamado parar pedir un entero
				syscall 			#	Hago el llamado al sistema
				blt $v0, $t0, mes		#	Comparo si el mes es menor que 0
				bgt $v0, $t1, mes		#	Comparo si el mes es mayor que 12
				sw $v0, MES			#	Guardamos el mes en memoria

			#	Pedimos que se suministre el año
			year:
				li $v0,4			#	Preparo el llamado para imprimir
				la $a0, mensaje4		#	Cargo el mensaje a enviar al usuario
				syscall				#	Realizo el llamado al sistema
				li $v0, 5			#	Preparo el llamado para pedir un entero
				syscall				#	Hago el llamado al sistema
				blt $v0, $t2, year		#	Comparo si el año es menor que 1900
				bgt $v0, $t3, year		#	Comparo si el año es mayor que 2025
				sw $v0, YEAR			#	Guardamos el mes en memoria
				
			#	Pedimos que se suministre el sexo
			sexo:
				li $v0,4			#	Preparo el llamado para imprimir
				la $a0, mensaje5		#	Cargo el mensaje a enviar al usuario
				syscall				#	Realizo el llamado al sistema
				li $v0, 8 			#	Peparo el llamado al sistema para pedir un string
				la $a1,	1			#	Preparo la cantidad de caracteres del string
				syscall				#	Hago el llamado al sistema
				beq $v0, $t5, if		#	Si el sexo no es M
				if:			
					beq $v0, $t6, sexo		#	Si el sexo no es F 
				sw $v0, SEXO			#	Guardamos el mes en memoria
				li $v0, 4
				la $a0, mensaje7
				syscall 
			# Preparamos para imprimir los datos

			li $v0, 4				#	Preparo el llamado para imprimir string	
			la $a0, mensaje7		#	Cargo el mensaje 
			syscall  				# 	Hago el llamado al sistema
			li $v0, 4				#	Preparo el llamado para imprimir string
			la $a0, mensaje8		#	Cargo el mensaje 
			syscall  				#	Hago el llamado al sistema

			#	Realizamos el algoritmo para organizar de modo big endian y little endian
			#	Realizo la imp