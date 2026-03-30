# MIPS Interactive Calculator

An interactive console-based calculator developed entirely in **MIPS Assembly**. 

This project was built to deepen knowledge in Computer Architecture, direct memory manipulation, and data transition between the main processor and the Floating-Point Unit (FPU).

## Features

* **Interactive Menu:** Console interface for fluid navigation between operations.
* **Mathematical Operations:** Addition, Subtraction, Multiplication, and Division.
* **Floating-Point Support:** The calculator accepts inputs and generates outputs with decimal places (Single Precision).
* **Exception Handling:** Automatic block and alert for division by zero attempts, preventing program crashes.

## What I Learned

Low-level development requires strict hardware control. During this project, I consolidated advanced Assembly concepts, including:

* **Register Management:** Strategic use of general-purpose registers (`$s0-$s7`, `$t0-$t9`) for control flow and menu handling.
* **Coprocessor 1 (FPU):** Transitioning from integer to decimal logic using `$f` registers.
* **Dynamic Syscalls:** Manipulating system calls (I/O) by varying control panel codes (`$v0`) to read and print floats (`syscall 6` and `syscall 2`).
* **Processor Communication:** Using instructions like `mfc1` (Move From Coprocessor 1) to mirror float bits into integer registers, enabling the use of conditional branches (`beq`) to validate mathematical rules (such as division by zero).

## How to Run

To run this code, you will need a MIPS simulator. The recommended simulator (used during development) is **MARS 4.5**.

1. Download [MARS (MIPS Assembler and Runtime Simulator)](http://courses.missouristate.edu/KenVollmar/mars/).
2. Clone this repository:
   ```bash
   git clone [https://github.com/YOUR_USERNAME/MIPS-Interactive-Calculator.git](https://github.com/YOUR_USERNAME/MIPS-Interactive-Calculator.git)
3. Open the mips1.asm file in MARS.

4. Click Run > Assemble (or press F3).

5. Click Run > Go (or press F5) to start the calculator in the "Run I/O" tab.

> **Note:** Due to MARS simulator limitations, non-numeric or empty inputs are not caught by standard exceptions and will cause a runtime halt.

Author

Cauã Grecco
Information Systems Student at PUC Campinas. Passionate about programming and problem-solving, always seeking to understand how technology works "under the hood", from high-level languages down to hardware bit manipulation.
