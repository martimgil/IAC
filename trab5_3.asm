	.data
	msg1: .asciiz "Introduza dois números:\n"
	msg2: .asciiz "A soma dos números é: "
	
	.text
	.globl main
	
main:
	#print_string("Introduza dois números:")
	li $v0, 4
	la $a0, msg1
	syscall
	
	 #a = read_int();
	 li $v0, 5
	 syscall
	 move $t0, $v0
	 
	 #b  = read_int();
	 li $v0, 5
	 syscall
	 move $t1, $v0
	 
	#print_string("A soma dos números é: ");
	li $v0, 4              # syscall 4: print_string
    	la $a0, msg2
    	syscall
		
	#print_int10(a+b)
	add $a0, $t0, $t1
	li $v0, 1
	syscall
	
	
	#Encerrar o programa
	li $v0, 10	#syscall 10: exit
	syscall






