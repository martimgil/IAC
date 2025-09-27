.data
	lista: .word 4, 3, -2, 1, 27, 45
	msg: .asciiz "O conteudo do array é: \n"
	separador: .asciiz " - "
	
	
.text
.globl main


main:
	li $v0, 4
	la $a0, msg
	syscall
	
	li $t0, 0
	
loop:
	li $t1, 6
	bge $t0, $t1, end
	
	la $t2, lista
	mul $t3, $t0, 4
	add $t2, $t2, $t3
	lw $a0, 0($t2)
	li $v0 ,1 
	syscall
	
	li $v0, 4
	la $a0, separador
	syscall
	
	addi $t0, $t0, 1
	
	j loop
	
end:
	li $v0, 10
	syscall


	