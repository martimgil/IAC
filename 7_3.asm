.data

minus: .asciiz "texto em minusculas"
maius: .space 20

.text
.globl main
main:
	la $a0, minus
	la $a1, maius
	li $t0, 0 #i=0
	li $t3, 32 #a - A
loop:
 	add $t4, $a0, $t0
 	lb $t1, 0($t4)
 	beq $t1, $zero, end
 	
 	add  $t2, $t1, $t3   # minus[i] = maius[i] + 32

 	add  $t5, $a1, $t0   # $t5 = endereço de minus[i]
    	sb   $t2, 0($t5)     # salva o caractere convertido

    	addi $t0, $t0, 1     # i++
    	j    loop
    	
end: 
	# final da string '\0'
    	add  $t5, $a1, $t0
    	sb   $zero, 0($t5)

    	# fim do programa
    	li $v0, 10
    	syscall