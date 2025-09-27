.data
maius:  .asciiz "TEXTO EM MAIUSCULAS"   # string original em maiúsculas
minus:  .space 100                      # buffer para string convertida

.text
.globl main

main:
    la $t0, maius     # $t0 aponta para string de entrada (maius)
    la $t1, minus     # $t1 aponta para string destino (minus)

loop:
    lb $t2, 0($t0)         # carrega caractere atual
    beq $t2, $zero, fim    # fim da string? então sair do loop

    # verificar se é letra maiúscula: 'A' (65) até 'Z' (90)
    li $t3, 'A'
    li $t4, 'Z'
    blt $t2, $t3, copiar_sem_converter  # se < 'A', não é maiúscula
    bgt $t2, $t4, copiar_sem_converter  # se > 'Z', não é maiúscula

    # é maiúscula: converter para minúscula
    addi $t2, $t2, 32        # soma 32 → minúscula

copiar_sem_converter:
    sb $t2, 0($t1)           # armazena caractere (convertido ou não)
    addi $t0, $t0, 1         # próximo caractere em maius
    addi $t1, $t1, 1         # próximo caractere em minus
    j loop

fim:
    li $v0, 4                # syscall print_string
    la $a0, minus
    syscall

    li $v0, 10               # syscall exit
    syscall
