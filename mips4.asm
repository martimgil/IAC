.data
space: .asciz " "
newline: .asciiz "\n"


.text 
.globl main

main:
	# Exemplo: carregar valor 0x1234ABCD no $t1
    li $t1, 0x1234ABCD
    
    
        # Máscaras para cada dígito e print com shift
    # Dígito 1 (mais significativo)
    andi $t2, $t1, 0xF0000000
    srl  $t2, $t2, 28
    li $v0, 34           # print_int16 (hexadecimal)
    move $a0, $t2
    syscall
    li $v0, 4
    la $a0, space
    syscall
    
    
        # Dígito 2
    andi $t2, $t1, 0x0F000000
    srl  $t2, $t2, 24
    li $v0, 34
    move $a0, $t2
    syscall
    li $v0, 4
    la $a0, space
    syscall

    # Dígito 3
    andi $t2, $t1, 0x00F00000
    srl  $t2, $t2, 20
    li $v0, 34
    move $a0, $t2
    syscall
    li $v0, 4
    la $a0, space
    syscall

    # Dígito 4
    andi $t2, $t1, 0x000F0000
    srl  $t2, $t2, 16
    li $v0, 34
    move $a0, $t2
    syscall
    li $v0, 4
    la $a0, space
    syscall

    # Dígito 5
    andi $t2, $t1, 0x0000F000
    srl  $t2, $t2, 12
    li $v0, 34
    move $a0, $t2
    syscall
    li $v0, 4
    la $a0, space
    syscall

    # Dígito 6
    andi $t2, $t1, 0x00000F00
    srl  $t2, $t2, 8
    li $v0, 34
    move $a0, $t2
    syscall
    li $v0, 4
    la $a0, space
    syscall

    # Dígito 7
    andi $t2, $t1, 0x000000F0
    srl  $t2, $t2, 4
    li $v0, 34
    move $a0, $t2
    syscall
    li $v0, 4
    la $a0, space
    syscall

    # Dígito 8 (menos significativo)
    andi $t2, $t1, 0x0000000F
    li $v0, 34
    move $a0, $t2
    syscall

    # Nova linha no fim
    li $v0, 4
    la $a0, newline
    syscall
