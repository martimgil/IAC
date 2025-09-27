.data
lista:      .space 24       # 6 inteiros * 4 bytes cada
prompt:     .asciiz "Insira 6 numeros: "
output_msg: .asciiz "\nNumeros inseridos: "
space:      .asciiz " "

.text
.globl main

main:
    # Imprimir prompt
    li $v0, 4
    la $a0, prompt
    syscall

    # Inicializar contador e endereço base
    li $t0, 0               # i = 0
    la $t1, lista           # Carrega endereço base de lista

loop_read:
    # Verificar se i < 6
    li $t2, 6
    bge $t0, $t2, end_read

    # Ler inteiro
    li $v0, 5
    syscall

    # Armazenar no array
    sll $t3, $t0, 2         # i * 4 (deslocamento)
    addu $t4, $t1, $t3      # Calcula endereço lista[i]
    sw $v0, 0($t4)          # Armazena valor lido

    # Incrementar contador
    addi $t0, $t0, 1
    j loop_read

end_read:
    # Imprimir mensagem de saída
    li $v0, 4
    la $a0, output_msg
    syscall

    # Reiniciar contador para impressão
    li $t0, 0

loop_print:
    # Verificar se i < 6
    li $t2, 6
    bge $t0, $t2, end_print

    # Carregar valor do array
    sll $t3, $t0, 2         # i * 4 (deslocamento)
    addu $t4, $t1, $t3      # Calcula endereço lista[i]
    lw $a0, 0($t4)          # Carrega valor para impressão

    # Imprimir inteiro
    li $v0, 1
    syscall

    # Imprimir espaço (exceto após último número)
    li $t2, 5
    beq $t0, $t2, skip_space
    li $v0, 4
    la $a0, space
    syscall

skip_space:
    # Incrementar contador
    addi $t0, $t0, 1
    j loop_print

end_print:
    # Terminar programa
    li $v0, 10
    syscall