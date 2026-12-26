.text
# I will calculate 5!/k!(5-k)! ,0<=k<=5
main:
    li $s1, 5 # Set $s1 to 5

# Calculate 5! 
    move $t0, $s1# Move value from $s1 to $t0
    jal factorial # Find the factorial of 5
    move $s2, $v0 # Move the factorial of 5 to $s2

    li $s3, 0 # s3 will be k
    li $s4, 5 # loop until k <= 5
loop:
    bgt $s3, $s4, end_loop # break if k > 5

#Calculate k!
    move $t0, $s3 # Move k from $s3 to $t0
    jal factorial # Find the factorial of k
    move $t5, $v0 # k! is now stored in $t5

# Calculate (5-k)!
    sub $t0, $s1, $s3  # Subtract k from 5 and store the result in $t0
    jal factorial # Find the factorial of (5-k)!
    move $t6, $v0 # (5-k)! is now stored in $t6

# Calculate 5! / (k! * (5-k)!)
    mul $t7, $t5, $t6 # $t7 = k! * (5-k)!
    div $a0, $s2, $t7 # $a0 = 5! / (k! * (5-k)!)

# Print the result
    li $v0, 1 # Load the print string syscall value
    syscall # Perform the print syscall
    beq $s3, $s4, next # No comma after the last number
    li $v0,11 
    li $a0,44 # Print a comma after the number
    syscall

next:
    addi $s3, $s3, 1 # k + = 1
    j loop # repeat
end_loop:

    # Exit
    li $v0, 10 # Load exit syscall value
    syscall

factorial:
    addi $sp, $sp, -4 # Adjust stack pointer for 1 item
    sw $ra, 0($sp) # Save the return address
    li $v0, 1 # Initialize factorial value to 1
    beqz $t0, end # If $t0 == 0, jump to end

    loop_fact:
        mul $v0, $v0, $t0 # Multiply factorial by n
        sub $t0, $t0, 1 # Decrement n, n-=1
        beqz $t0, end # If n == 0, exit loop
        j loop_fact
    end:
        lw $ra, 0($sp) # Restore return address
        addi $sp, $sp, 4 # Adjust stack pointer
        jr $ra # Jump to the return address
