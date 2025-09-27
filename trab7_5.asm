.data
	lista: .space 24
	prompt: .asciiz "Insira 6 números: "
	space: .asciiz " - "	
	
.text
.globl main

main:
	li $v0, 4
	la $a0, prompt
	syscall
	
	li $t0, 0
	la $t1, lista
	
loop_read:
	#ver se i menor que 6
	li $t2, 6
	bge $t0, $t2, end_read
	
	#ler inteiro
	li $v0, 5
	syscall
	
	
	#Armaxenar no array
	sll $t3, $t0, 2
	add $t4, $t1, $t3
	sw $v0, 0($t4)
	
	#incrementar contador
	addi $t0, $t0, 1
	j loop_read

end_read:
	li $v0, 10
	syscall
	