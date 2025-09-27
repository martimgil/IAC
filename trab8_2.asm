.data
prompt: .asciiz "String: "
input: .space 256  # Buffer para armazenar a string de entrada

.text
main:
    # Imprimir prompt
    li $v0, 4
    la $a0, prompt
    syscall

    # Ler string do usuário
    li $v0, 8
    la $a0, input
    li $a1, 256       # Tamanho máximo do buffer
    syscall
    
    jal strlen


    # Imprimir resultado (opcional)
    move $a0, $v0
    li $v0, 1
    syscall

    # Terminar programa
    li $v0, 10
    syscall
    	
strlen:
    # Inicialização de variáveis
    li $v0, 0          # $v0 = n = 0 (contador de caracteres)
    li $t0, 0          # $t0 = i = 0 (índice)


strlen_loop:
	add $t1, $a0, $t0
	lb $t2, 0($t1)
	
	beq $t2, $zero, strlen_end
	addi $v0, $v0, 1    # n++
	addi $t0, $t0, 1    # i++
    
    	j strlen_loop  
	
strlen_end:
	jr $ra