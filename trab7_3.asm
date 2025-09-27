.data
	prompt: 	.asciiz "Introduza uma string:\n"
	result: 	.asciiz "O número de caracteres numéricos: "
	str: 		.space 40 
	
.text
.globl main

main:
	li $v0, 4
	la $a0, prompt
	syscall
	
	li $v0, 8
	la $a0, str
	li $a1, 40
	syscall
	
	li $t0, 0
	li $t1, 0
	
loop:
	la $t2, str
	add $t2, $t2, $t0
	lb $t3, 0($t2)
	
	beq $t3, 0, done
	
	li $t4, 48
	li $t5, 57
	blt $t3, $t4, skip
	bgt $t3, $t5, skip
	
	addi $t1, $t1, 1
	
skip:
	addi $t0, $t0, 1
	j loop
	
done:
	li $v0, 4
	la $a0, result
	syscall
	
	li $v0, 1
	move $a0, $t1
	syscall
	
	li $v0, 10
	syscall
	