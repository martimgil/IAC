.data
prompt: .asciiz "Introduza dois números: "
result: .asciiz "A soma dos números é: "

.text
.globl main

main:
	li $v0, 4 #imprmir prompt
	la $a0, prompt
	syscall
	
	
	li $v0, 5 #receber um input
	syscall
	move $t0, $v0
	
	li $v0, 5 #receber o segundo input
	syscall
	move $t1, $v0
	
	add $t3, $t1, $t0  #fazer a soma dos 2 numeros
	
	
	li $v0, 4 #imprmir prompt
	la $a0, result
	syscall
	
	li $v0, 4
	la $a0, result
	syscall
	
	li $v0, 1
	move $a0, $t3
	syscall
	
	

	
	
	