# ================================================================
# CIT-217 | Homework 5: MIPS Control Flow Programming Challenge
# Choose ONE: Number Analyzer / Student Grade Tracker / ATM
#
# Student name: Brya Woods_____________________________
# Selected project: Number Analyzer
#
# INSTRUCTIONS:
# 1. Keep the .data and .text sections and main label.
# 2. Replace the small DEMO below with YOUR selected project's logic.
# 3. You must implement decisions (branches) and at least one loop.
# 4. Use comments to explain register roles and control flow.
# 5. Test at least four meaningful inputs/paths.
# 6. Save using a descriptive filename for your GitHub portfolio.
#
# This STARTER intentionally does not implement any project logic.
# ================================================================

# Registers: $s0 = input integer; $t0 = sentinel/divisor;
#            $t1 = remainder after division by 2.
.data
welcomeMsg: .asciiz "CIT-217 Homework 5 - Control Flow\n"
prompt:     .asciiz "Enter an integer (9999 to exit): "
positive:   .asciiz "Sign: positive\n"
negative:   .asciiz "Sign: negative\n"
zero:       .asciiz "Sign: zero\n"
even:       .asciiz "Parity: even\n"
odd:        .asciiz "Parity: odd\n"
goodbye:    .asciiz "Goodbye!\n"

.text
.globl main
main:
    # Display welcome message (syscall 4 = print string).
    li $v0, 4
    la $a0, welcomeMsg
    syscall

input_loop:
    # Repeat input until the sentinel is entered.
    li $v0, 4
    la $a0, prompt
    syscall
    li $v0, 5
    syscall
    move $s0, $v0

    # Check sentinel before any classification.
    li $t0, 9999
    beq $s0, $t0, exit_program
    nop

    # Three-way sign decision: negative, zero, or positive.
    bltz $s0, sign_negative
    nop
    beq $s0, $zero, sign_zero
    nop
    la $a0, positive
    j print_sign
    nop
sign_negative:
    la $a0, negative
    j print_sign
    nop
sign_zero:
    la $a0, zero
print_sign:
    li $v0, 4
    syscall

    # A zero remainder means even, including zero and negatives.
    li $t0, 2
    div $s0, $t0
    mfhi $t1
    beq $t1, $zero, parity_even
    nop
    la $a0, odd
    j print_parity
    nop
parity_even:
    la $a0, even
print_parity:
    li $v0, 4
    syscall
    j input_loop
    nop

exit_program:
    # Say goodbye and terminate intentionally (syscall 10).
    li $v0, 4
    la $a0, goodbye
    syscall
    li $v0, 10
    syscall
