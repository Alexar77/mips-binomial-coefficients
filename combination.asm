.text
main:
    li $t0, 5          # Load 5 into register $t0
    jal factorial     # Jump and link to the factorial function
    move $t2, $v0     # Move the result of factorial to register $t2

    li $t0, 2          # Load 2 into register $t0
    jal factorial     # Jump and link to the factorial function
    move $t3, $v0     # Move the result of factorial to register $t3

    li $t0, 3          # Load 3 into register $t0
    jal factorial     # Jump and link to the factorial function
    move $t4, $v0     # Move the result of factorial to register $t4

    mul $t3, $t3, $t4  # Multiply $t3 and $t4, store result in $t3
    div $a0, $t2, $t3  # Divide $t2 by $t3, store result in $a0

    li $v0, 1          # Set $v0 to 1 (print integer)
    syscall            # Print the value in $a0

    li $v0, 10         # Set $v0 to 10 (exit program)
    syscall            # Terminate the program

factorial:
    addi $sp, $sp, -4  # Allocate 4 bytes on the stack
    sw $ra, 0($sp)     # Save the return address ($ra) on the stack

    li $v0, 1          # Set $v0 to 1 (initialize factorial to 1)

loop:
    beqz $t0, end     # If $t0 is zero, branch to the end
    mul $v0, $v0, $t0  # Multiply $v0 by $t0, store result in $v0
    sub $t0, $t0, 1    # Decrement $t0 by 1
    j loop             # Jump back to the beginning of the loop

end:
    lw $ra, 0($sp)     # Load the return address from the stack to $ra
    addi $sp, $sp, 4   # Deallocate 4 bytes from the stack
    jr $ra             # Jump back to the return address