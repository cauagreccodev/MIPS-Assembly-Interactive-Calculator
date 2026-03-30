.data
    msgMenu:      .asciiz "\n[1] Add [2] Subtract [3] Multiply [4] Divide [5] Exit\n"
    msgOpt:       .asciiz "Enter your option: "
    msgN1:        .asciiz "Enter N1: "
    msgN2:        .asciiz "Enter N2: "
    msgAdd:       .asciiz " + "
    msgSub:       .asciiz " - "
    msgMul:       .asciiz " x "
    msgDiv:       .asciiz " : "
    msgEqual:     .asciiz " = "
    msgError:     .asciiz "ERROR!!! Division by zero is not allowed!\n"
    msgExit:      .asciiz "EXITING...\n"
    newLine:      .asciiz "\n"

.text
    .globl main
main:
    # --- Constants for Menu Options ---
    li $t1, 1 # Addition
    li $t2, 2 # Subtraction
    li $t3, 3 # Multiplication
    li $t4, 4 # Division
    li $t5, 5 # Exit option
	
loop: 
    # --- Display Menu ---
    li $v0, 4
    la $a0, msgMenu
    syscall
	
    # --- Get User Option ---
    li $v0, 4
    la $a0, msgOpt
    syscall 
    li $v0, 5           # Read integer (menu choice)
    syscall
    move $t0, $v0       # Save chosen option in $t0
	
    # Check if user wants to exit
    beq $t0, $t5, end_loop 
	
    # --- Read First Number (N1) ---
    li $v0, 4
    la $a0, msgN1
    syscall
    li $v0, 6           # Syscall 6 = read float (allows decimal inputs)
    syscall
    mov.s $f2, $f0      # Save N1 safely in $f2
	
    # --- Read Second Number (N2) ---
    li $v0, 4
    la $a0, msgN2
    syscall
    li $v0, 6
    syscall
    mov.s $f4, $f0      # Save N2 safely in $f4
	
    # --- Operations Switchboard ---
    beq $t0, $t1, op_add
    beq $t0, $t2, op_sub 
    beq $t0, $t3, op_mul
    beq $t0, $t4, op_div
	
# ==========================================
op_add: 
    add.s $f6, $f2, $f4 # Result = N1 + N2
	
    li $v0, 2           # Syscall 2 = print float
    mov.s $f12, $f2     # Print N1
    syscall
	
    li $v0, 4
    la $a0, msgAdd      # Print " + "
    syscall
	
    li $v0, 2
    mov.s $f12, $f4     # Print N2
    syscall
	
    li $v0, 4 
    la $a0, msgEqual    # Print " = "
    syscall
	
    li $v0, 2
    mov.s $f12, $f6     # Print Result
    syscall 
	
    li $v0, 4
    la $a0, newLine
    syscall  
	
    j loop              # Return to main menu

# ==========================================
op_sub: 
    sub.s $f6, $f2, $f4 # Result = N1 - N2
	
    li $v0, 2 
    mov.s $f12, $f2     # Print N1
    syscall
	
    li $v0, 4
    la $a0, msgSub      # Print " - "
    syscall
	
    li $v0, 2
    mov.s $f12, $f4     # Print N2
    syscall
	
    li $v0, 4 
    la $a0, msgEqual    # Print " = "
    syscall
	
    li $v0, 2
    mov.s $f12, $f6     # Print Result
    syscall 
	
    li $v0, 4
    la $a0, newLine
    syscall  
	
    j loop              # Return to main menu

# ==========================================
op_mul: 
    mul.s $f6, $f2, $f4 # Result = N1 * N2
	
    li $v0, 2 
    mov.s $f12, $f2     # Print N1
    syscall
	
    li $v0, 4
    la $a0, msgMul      # Print " x "
    syscall
	
    li $v0, 2
    mov.s $f12, $f4     # Print N2
    syscall
	
    li $v0, 4 
    la $a0, msgEqual    # Print " = "
    syscall
	
    li $v0, 2
    mov.s $f12, $f6     # Print Result
    syscall 
	
    li $v0, 4
    la $a0, newLine
    syscall  
	
    j loop              # Return to main menu
	
# ==========================================
op_div: 
    # Division by Zero Exception Handling
    mfc1 $t1, $f4                  # Copy N2 bits to integer register to allow checking
    beq $t1, $zero, error_div_zero # If N2 == 0, jump to error handler
	   
    div.s $f6, $f2, $f4            # Result = N1 / N2
	
    li $v0, 2 
    mov.s $f12, $f2                # Print N1
    syscall
	
    li $v0, 4
    la $a0, msgDiv                 # Print " : "
    syscall
	
    li $v0, 2
    mov.s $f12, $f4                # Print N2
    syscall
	
    li $v0, 4 
    la $a0, msgEqual               # Print " = "
    syscall
	
    li $v0, 2
    mov.s $f12, $f6                # Print Result
    syscall 
	
    li $v0, 4
    la $a0, newLine 
    syscall  
	
    j loop                         # Return to main menu
	
# ==========================================
error_div_zero:
    li $v0, 4
    la $a0, msgError               # Print error message
    syscall
    j loop                         # Return to main menu safely
	
# ==========================================
end_loop:
    li $v0, 4
    la $a0, msgExit                # Print exit message
    syscall
	
    li $v0, 10                     # Syscall 10 = Terminate program execution
    syscall