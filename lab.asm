# =========================================================
# LABORATORIO 2 - MIPS32 - MARS
# Bubble Sort Ascendente ASCII
#
# Archivo entrada:
#   lista.txt
#
# Ejemplo:
#   d,a,c,b,Z,A
#
# Salida consola:
#   A,Z,a,b,c,d
#
# =========================================================

.data
archivoEntrada: .asciiz "lista.txt"

buffer:         .space 512
arreglo:        .space 512
salida:         .space 512

inputSeparador: .space 2

separador:      .byte 0
nuevoSeparador: .byte 0
cantidad:       .word 0

msgSeparador:
    .asciiz "\nIngrese separador de salida: "

msgResultado:
    .asciiz "\nResultado ordenado:\n"

.text
.globl main

# =========================================================
# MAIN
# =========================================================
main:

    jal leerArchivo
    # imprimir buffer leido

	li $v0, 4
	la $a0, buffer
	syscall

	# salto linea
	li $v0, 11
	li $a0, 10
	syscall

    jal detectarSeparador

    jal extraerCaracteres

    jal bubbleSort

    # ---------------------------------------------
    # Pedir separador nuevo
    # ---------------------------------------------
    li $v0, 4
    la $a0, msgSeparador
    syscall

    li $v0, 8
    la $a0, inputSeparador
    li $a1, 2
    syscall

    lb $t0, inputSeparador
    sb $t0, nuevoSeparador

    jal generarSalida

    # ---------------------------------------------
    # Imprimir resultado
    # ---------------------------------------------
    li $v0, 4
    la $a0, msgResultado
    syscall

    li $v0, 4
    la $a0, salida
    syscall

    # salto linea
    li $v0, 11
    li $a0, 10
    syscall

    # salir
    li $v0, 10
    syscall


# =========================================================
# leerArchivo
# =========================================================
leerArchivo:

    addi $sp, $sp, -4
    sw $ra, 0($sp)

    # abrir archivo
    li $v0, 13
    la $a0, archivoEntrada
    li $a1, 0
    li $a2, 0
    syscall

    move $s0, $v0

    # leer archivo
    li $v0, 14
    move $a0, $s0
    la $a1, buffer
    li $a2, 512
    syscall

    # cerrar archivo
    li $v0, 16
    move $a0, $s0
    syscall

    lw $ra, 0($sp)
    addi $sp, $sp, 4

    jr $ra


# =========================================================
# detectarSeparador
# =========================================================
detectarSeparador:

    addi $sp, $sp, -4
    sw $ra, 0($sp)

    la $t0, buffer

    lb $t1, 1($t0)

    sb $t1, separador

    lw $ra, 0($sp)
    addi $sp, $sp, 4

    jr $ra


# =========================================================
# extraerCaracteres
# =========================================================
extraerCaracteres:

    addi $sp, $sp, -4
    sw $ra, 0($sp)

    la $t0, buffer
    la $t1, arreglo

    lb $t2, separador

    li $t3, 0

loopExtraer:

    lb $t4, 0($t0)

    beq $t4, $zero, finExtraer

    beq $t4, 10, finExtraer

    beq $t4, $t2, siguienteCaracter

    sb $t4, 0($t1)

    addi $t1, $t1, 1

    addi $t3, $t3, 1

siguienteCaracter:

    addi $t0, $t0, 1

    j loopExtraer

finExtraer:

    sw $t3, cantidad

    lw $ra, 0($sp)
    addi $sp, $sp, 4

    jr $ra


# =========================================================
# bubbleSort
# =========================================================
bubbleSort:

    addi $sp, $sp, -4
    sw $ra, 0($sp)

    lw $s1, cantidad

    li $t0, 0

loopExterior:

    bge $t0, $s1, finBubble

    li $t1, 0

loopInterior:

    sub $t2, $s1, $t0
    addi $t2, $t2, -1

    bge $t1, $t2, siguientePasada

    la $t3, arreglo

    add $t4, $t3, $t1

    lb $t5, 0($t4)
    lb $t6, 1($t4)

    # si izquierda <= derecha
    ble $t5, $t6, noSwap

    # swap
    sb $t6, 0($t4)
    sb $t5, 1($t4)

noSwap:

    addi $t1, $t1, 1

    j loopInterior

siguientePasada:

    addi $t0, $t0, 1

    j loopExterior

finBubble:

    lw $ra, 0($sp)
    addi $sp, $sp, 4

    jr $ra


# =========================================================
# generarSalida
# =========================================================
generarSalida:

    addi $sp, $sp, -4
    sw $ra, 0($sp)

    la $t0, arreglo
    la $t1, salida

    lw $t2, cantidad

    li $t3, 0

    lb $t7, nuevoSeparador

loopSalida:

    bge $t3, $t2, finSalida

    lb $t4, 0($t0)

    sb $t4, 0($t1)

    addi $t1, $t1, 1

    addi $t3, $t3, 1

    beq $t3, $t2, ultimoElemento

    sb $t7, 0($t1)

    addi $t1, $t1, 1

ultimoElemento:

    addi $t0, $t0, 1

    j loopSalida

finSalida:

    sb $zero, 0($t1)

    lw $ra, 0($sp)
    addi $sp, $sp, 4

    jr $ra
