.data
    prompt1: .asciiz "Introduza uma string\n"
    result:  .asciiz "O número de carateres numéricos: "
    str:     .space  40          # espaço para até 39 caracteres + '\0'
.text
.globl main

main:
    # print_str(prompt1)
    li $v0, 4
    la $a0, prompt1
    syscall

    # read_string(str, 40)
    li $v0, 8         # syscall: read_string
    la $a0, str       # destino
    li $a1, 40
    syscall

    # Remover '\n' se presente
    # Percorrer string até achar '\n', substituir por '\0'
    li $t0, 0              # i = 0

remove_newline:
    lb $t1, str($t0)
    beq $t1, 0, start_count   # fim da string
    li $t2, 10                # ASCII de '\n'
    beq $t1, $t2, found_newline
    addi $t0, $t0, 1
    j remove_newline

found_newline:
    sb $zero, str($t0)        # substituir '\n' por '\0'

start_count:
    # Inicializar i = 0, n = 0
    li $t0, 0         # i = $t0
    li $t1, 0         # n = $t1

loop:
    lb $t2, str($t0)  # carregar str[i]
    beq $t2, 0, fim   # se for '\0', fim do loop
    
    # Verifica se str[i] >= '0' (0x30) e <= '9' (0x39)
    li $t3, 48        # '0'
    li $t4, 57        # '9'
    blt $t2, $t3, next
    bgt $t2, $t4, next

    # Se for dígito, incrementa n
    addi $t1, $t1, 1

next:
    addi $t0, $t0, 1  # i++
    j loop

fim:
    # print_str(result)
    li $v0, 4
    la $a0, result
    syscall

    # print_int(n)
    li $v0, 1
    move $a0, $t1
    syscall

    # exit()
    li $v0, 10
    syscall