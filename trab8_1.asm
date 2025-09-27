.data
prompt: .asciiz "Introduza um número: "
result: .asciiz "O fatorial é: "

.text
.globl main

main:

    li $v0, 4
    la $a0, prompt
    syscall


    li $v0, 5
    syscall
    move $a0, $v0  


    jal factorial


    li $v0, 4
    la $a0, result
    syscall

    li $v0, 1
    move $a0, $v0
    syscall

    li $v0, 10
    syscall



factorial:
    addi $sp, $sp, -8        
    sw $ra, 4($sp)           
    sw $s0, 0($sp)           

    li $v0, 1                
    move $s0, $a0          

loop:
    blez $s0, end            # se i <= 0, sai do loop
    mul $v0, $v0, $s0        # res *= i
    addi $s0, $s0, -1        # i--
    j loop

end:
    lw $s0, 0($sp)           # restaurar $s0
    lw $ra, 4($sp)           # restaurar $ra
    addi $sp, $sp, 8         # liberar stack
    jr $ra                   # retornar
    