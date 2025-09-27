.data
prompt: .asciiz "Introduza um número: "
newline: .asciiz "\n"

.text
.globl main

main:
    # Imprimir prompt
    li $v0, 4
    la $a0, prompt
    syscall
    
    # Ler inteiro (a)
    li $v0, 5
    syscall
    move $t1, $v0       
    
    # Inicializar contador (i = 0)
    li $t0, 0          
    
loop:
    bge $t0, $t1, end_loop   
    
    
    li $v0, 11        
    li $a0, '-'          
    syscall
    
    # Incrementar contador
    addi $t0, $t0, 1
    j loop

end_loop:

    li $v0, 4
    la $a0, newline
    syscall
    
    # Terminar programa
    li $v0, 10
    syscall