.data
prompt:     .asciiz "Introduza um número\n"
spar:       .asciiz "O número é par\n"
simpar:     .asciiz "O número é ímpar\n"
	
.text
.globl main

main: 
	# imprime o prompt
	la $a0, prompt 
	li $v0, 4
	syscall
	
	# lê o inteiro
	li $v0, 5
	syscall
	move $t0, $v0        # guarda o número em $t0
	
	# calcula a paridade
	andi $t1, $t0, 1     # $t1 = 0 se par, 1 se ímpar
	
	# decide se imprime par ou ímpar
	beq $t1, 1, else     # se $t1 == 1 (ímpar), salta para else
	
then: 	
	la $a0, spar
	li $v0, 4
	syscall
	j endif

else: 	
	la $a0, simpar
	li $v0, 4
	syscall

endif: 	
	li $v0, 10
	syscall
