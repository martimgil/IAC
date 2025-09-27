.data
prompt: .asciiz "Introduza um numero\n"
result: .asciiz "O factorial do numero inserido e: "
newline: .asciiz "\n"

.text
.globl main

main:
    # Imprimir prompt
    li $v0, 4
    la $a0, prompt
    syscall
    
    # Ler inteiro (n)
    li $v0, 5
    syscall
    move $t0, $v0       # $t0 = n
    

    li $t1, 1           # f = 1
    move $t2, $t0       # i = n
    
loop:
    blez $t2, end_loop  
    
    # f = f * i
    mul $t1, $t1, $t2
    
    # i--
    subi $t2, $t2, 1
    
    j loop

end_loop:
    # Imprimir string de resultado
    li $v0, 4
    la $a0, result
    syscall
    
    # Imprimir valor do fatorial
    li $v0, 1
    move $a0, $t1
    syscall
    
    # Imprimir nova linha
    li $v0, 4
    la $a0, newline
    syscall
    
    # Sair do programa
    li $v0, 10
    syscall