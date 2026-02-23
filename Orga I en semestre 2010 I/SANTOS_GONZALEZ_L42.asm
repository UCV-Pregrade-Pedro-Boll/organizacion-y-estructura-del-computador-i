#31/05/10 15:00 L4.
#Livia Bernal y Johan Perdomo.
#Jhonatan Gonzalez 20.026.641 y Fatima Santos 20.173.478.

.data

ci: .space 4
ape: .space 12
gene: .space 4
ano: .space 4
mes: .space 4

entrada1:
	.asciiz"\Introduzca los ultimos dos digitos de su CI:\n"
entrada2:
	.asciiz"\Introduzca su apellido:\n"
entrada3:
	.asciiz"\Introduzca su sexo:\n"
entrada4:
	.asciiz"\Introduzca los ultimos dos digitos de su año nacimiento:\n"
entrada5:
	.asciiz"\Introduzca el mes de su nacimiento:\n"
endl:
	.asciiz"\n"
espa:
	.asciiz"  |    "
espa2:
	.asciiz"              |    "
espa3:
	.asciiz"         |   "
mensaje:
	.ascii"\Direccion   |    Memoria Little Endian   |  Memoria Big Endian   |   Dato \n"

.text
.globl main
main:
# Pido los datos
	li $v0,4
	la $a0, entrada1
	syscall
	li $v0,5
	syscall
	sw $v0, ci

	li $v0,4
	la $a0, entrada2
	syscall
	li $v0,8
	la $a0,ape
	la $a1,13
	syscall

	li $v0,4
	la $a0, entrada3
	syscall
	li $v0,12
	syscall
	sw $v0,gene

	li $v0,4
	la $a0, entrada4
	syscall
	li $v0,5
	syscall
	sw $v0,ano

	li $v0,4
	la $a0, entrada5
	syscall
	li $v0,5
	syscall
	sw $v0,mes

#mostrar

	li $v0,4
	la $a0, mensaje
	syscall

#cedula

	la $a0, ci
	li $v0,34
	syscall
	li $v0,4
	la $a0, espa
	syscall	
	lb $s0,ci #ultimo del big
	sll $s0, $s0, 24
	srl $a0,$s0,24
	li $v0, 34
	syscall
	li $v0,4
	la $a0, espa2
	syscall
	lb $s0,ci #ultimo del big
	sll $a0, $s0, 24
	li $v0, 34
	syscall
	li $v0,4
	la $a0, espa3
	syscall
	lw $a0, ci
	li $v0, 1
	syscall
	li $v0,4
	la $a0, endl
	syscall

#apellido

	la $a0, ape
	li $v0,34
	syscall
	li $v0,4
	la $a0, espa
	syscall	
	lw $a0, ape
	li $v0,34
	syscall
	li $v0,4
	la $a0, espa2
	syscall
	lw $a0, ape
	li $v0,34
	syscall
	li $v0,4
	la $a0, espa3
	syscall
	la $a0, ape
	li $v0, 4
	syscall

#genero

	la $a0, gene
	li $v0,34
	syscall
	li $v0,4
	la $a0, espa
	syscall	
	lw $a0, gene
	li $v0,34
	syscall
	li $v0,4
	la $a0, espa2
	syscall
	lw $a0, gene
	li $v0,34
	syscall
	li $v0,4
	la $a0, espa3
	syscall
	lw $a0, gene
	li $v0, 11
	syscall
	li $v0,4
	la $a0, endl
	syscall

#año

	la $a0, ano
	li $v0,34
	syscall
	li $v0,4
	la $a0, espa
	syscall	
	lw $a0, ano
	li $v0,34
	syscall
	li $v0,4
	la $a0, espa2
	syscall
	lb $s0,ano #ultimo del big
	sll $s0, $s0, 24
	lh $s1,ano #penultimo del big
	srl $s1,$s1,8
	sll $s1,$s1,24
	srl $s1,$s1,8
	li $v0, 4
	add $a0, $s1,$s0
	li $v0, 34
	syscall
	li $v0,4
	la $a0, espa3
	syscall
	lw $a0, ano
	li $v0, 1
	syscall
	li $v0,4
	la $a0, endl
	syscall

#mes

	la $a0, mes
	li $v0,34
	syscall
	li $v0,4
	la $a0, espa
	syscall	
	lw $a0, mes
	li $v0,34
	syscall
	li $v0,4
	la $a0, espa2
	syscall
	lb $s0,mes #ultimo del big
	sll $a0, $s0, 24
	li $v0, 34
	syscall
	li $v0,4
	la $a0, espa3
	syscall
	lw $a0, mes
	li $v0, 1
	syscall
	li $v0,4
	la $a0, endl
	syscall

fmain:
