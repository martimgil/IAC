.data

prompt1: .asciiz "Introduza um número: "
result: .asciiz "\n O numero em hexadecimal é : "


.text
.globl main

main:
	li $v0, 4
	la $a0, prompt1
	syscall
	
	li $v0, 5
	syscall
	move $t0, $a0
	
	li $v0, 4
	la $a0, result
	syscall
	
	li  $t1, 0

for:
	beq $t1, 8, end_for
	
	li $t2, 0xF0000000
	and $t3, $t0, $t2
	srl $t3, $t3, 28
	
	
	li $v0, 1
	move $a0, $t2
	syscall
	
	sll $t0, $t0, 4
	
	addi $t1, $t1, 1
	
	j for
	
end_for:
	li $v0, 10
	syscall
	