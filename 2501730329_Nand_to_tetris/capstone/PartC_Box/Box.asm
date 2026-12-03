
// Box.asm
// Student: Utkarsh Yadav
// Roll No: 2501730329
// Assignment K = 29
//
// Starting Row = 10
// Starting Column = 9
// Height = 59 rows
// Width = 79 pixels
// Starting Address = 16704
// Words per row = 6
// Actual row gap = 26

(MAIN)
    @KBD
    D=M
    @PRESSED
    D;JNE

    @color
    M=0
    @DRAW
    0;JMP

(PRESSED)
    @color
    M=-1

(DRAW)
    // Starting address = SCREEN + 320
    @SCREEN
    D=A
    @320
    D=D+A
    @addr
    M=D

    // Height = 59 rows
    @59
    D=A
    @rows
    M=D

(ROW)
    // WORD 1: 7 pixels (columns 9 to 15)
    @color
    D=M
    @W1BLACK
    D;JLT

    // White: clear bits 9 to 15
    @511
    D=A
    @addr
    A=M
    M=D&M
    @W1DONE
    0;JMP

(W1BLACK)
    // Black: set bits 9 to 15
    @511
    D=A
    D=!D
    @addr
    A=M
    M=D|M

(W1DONE)
    @addr
    M=M+1

    // WORD 2: 16 pixels
    @color
    D=M
    @addr
    A=M
    M=D
    @addr
    M=M+1

    // WORD 3: 16 pixels
    @color
    D=M
    @addr
    A=M
    M=D
    @addr
    M=M+1

    // WORD 4: 16 pixels
    @color
    D=M
    @addr
    A=M
    M=D
    @addr
    M=M+1

    // WORD 5: 16 pixels
    @color
    D=M
    @addr
    A=M
    M=D
    @addr
    M=M+1

    // WORD 6: 8 pixels
    @color
    D=M
    @W6BLACK
    D;JLT

    // White: clear first 8 pixels
    @255
    D=A
    D=!D
    @addr
    A=M
    M=D&M
    @W6DONE
    0;JMP

(W6BLACK)
    // Black: set first 8 pixels
    @255
    D=A
    @addr
    A=M
    M=D|M

(W6DONE)
    @addr
    M=M+1

    // Move to next screen row
    // 32 - 6 = 26
    @26
    D=A
    @addr
    M=D+M

    // Decrease row counter
    @rows
    M=M-1
    D=M
    @ROW
    D;JGT

    @MAIN
    0;JMP
