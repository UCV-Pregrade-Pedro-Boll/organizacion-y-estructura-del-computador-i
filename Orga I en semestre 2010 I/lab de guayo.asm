.data: 
	M: .asciiz "M"
	F: .asciiz "F" 
	apellido: .double
	pro: .space 60
	NULL: .asciiz "/0"
	coma: .ascii "-"
	separador: .ascii ","
.text: 
main:
	la $s0,pro               #Primer caracter (sexo)
	li $v0,12
	syscall
	sw $v0,0($s0) 
	
	li $v0,5				#Segundo valor (mes)
	syscall
	sw $v0,4($s0)
	
	
	li $v0,5				#Tercer valor (año)
	syscall
	sw $v0,8($s0)


	li $v0,8				#String del apellido 
	li $a1,40
	la $a0, apellido
	syscall
	sd $v0,12($s0)

	li $v0,5
	syscall				# Ultimo valor entero de doble precisión (ci)
	sd $v0,52($s0)

	lb $t0,0($s0)			#valido el que el carcter solo sea F o M
	la $t1, M 
	beq $t1,$t0, fin
	la $t1,F
	beq $t1,$t0, fin	

	lw $t0,4($s0)			#valido que el mes este entre 1 y 12
	li $t1, 12
	bgt $t0,$t1,fin
	blt $t0,$zero,fin
	
	lw $t0,8($s0)			#valido el año este entre 1995 y 2025
	li $t1, 2025
	li $t2, 1995
	bgt $t0,$t1,fin
	blt $t0,$t2,fin
	
	#Esta sección se encarga de la salida del programa	

	lb $t0,0($s0)
	sll $t0,$t0,24
	move $a0,$t0				# Caracter 
	li $v0,34 
	syscall
	
	lb $a0,separador
	li $v0,11
	syscall
	
	la $a0,0($s0)
	li $v0,34
	syscall 
	
	lb $a0,coma
	li $v0,11
	syscall	

	lw $t0,4($s0)				#primer numero
	sll $t0,$t0,24
	move $a0,$t0
	li $v0,34 
	syscall 

	lb $a0,separador
	li $v0,11
	syscall
	
	la $a0,4($s0)
	li $v0,34
	syscall 

	lb $a0,coma
	li $v0,11
	syscall 

	
	lw $t0,8($s0)
	sll $t0,$t0,16				#Segundo numero
	move $a0,$t0
	li $v0,34 
	syscall

	lb $a0,separador
	li $v0,11
	syscall
	
	la $a0,8($s0)
	li $v0,34
	syscall 

	lb $a0,coma
	li $v0,11
	syscall

lw $s2,NULL
li $s3,0
li $s1,0
	ciclo:
	lw $t3,apellido($s1)
	move $a0,$t3
	li $v0,34
	syscall

	lb $a0,separador
	li $v0,11
	syscall

	addi $s1,$s1,4
	bne $t3,$s2,ciclo
	
	li $s1,0
	la $a0,apellido($s1)
	li $v0,34
	syscall 

	
	lb $a0,coma
	li $v0,11
	syscall
	lb $a0,separador
	li $v0,11
	syscall
	
	ld $t0,52($s0)					#Ultimo numero
	sll $t0,$t0,24
	move $a0,$t0
	li $v0,34 
	syscall

	lb $a0,separador
	li $v0,11
	syscall
	
	la $a0,52($s0)
	li $v0,34
	syscall   

fin:
	li $v0,10
	syscall
	
	
	  
