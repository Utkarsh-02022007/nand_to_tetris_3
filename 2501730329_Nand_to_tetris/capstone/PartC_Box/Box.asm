// Box.asm
// Student: Utkarsh Yadav
// Roll No: 2501730329
//
// Starting Column = 10
// Starting Row = 1
// Width = 30 pixels
// Height = 20 rows
// Words per row = 3
// Actual row gap = 29
// Starting address = 16416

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
    // Starting address = SCREEN + 32 (row 1, column 0 word)
    @SCREEN
    D=A
    @32
    D=D+A
    @addr
    M=D

    // Height = 20 rows
    @20
    D=A
    @rows
    M=D

(ROW)
    // WORD 1: 6 pixels (columns 10-15 = bits 10-15)
    @color
    D=M
    @W1BLACK
    D;JLT

    // White: clear bits 10-15 (AND with 1023)
    @1023
    D=A
    @addr
    A=M
    M=D&M
    @W1DONE
    0;JMP

(W1BLACK)
    // Black: set bits 10-15 (OR with -1024)
    @1024
    D=-A
    @addr
    A=M
    M=D|M

(W1DONE)
    @addr
    M=M+1

    // WORD 2: 16 pixels (columns 16-31, full word)
    @color
    D=M
    @addr
    A=M
    M=D

    @addr
    M=M+1

    // WORD 3: 8 pixels (columns 32-39 = bits 0-7)
    @color
    D=M
    @W3BLACK
    D;JLT

    // White: clear bits 0-7 (AND with -256)
    @255
    D=A
    D=!D
    @addr
    A=M
    M=D&M
    @W3DONE
    0;JMP

(W3BLACK)
    // Black: set bits 0-7 (OR with 255)
    @255
    D=A
    @addr
    A=M
    M=D|M

(W3DONE)
    @addr
    M=M+1

    // Move to next screen row (3 words used + 29 = 32)
    @29
    D=A
    @addr
    M=D+M

    // Decrease row counter
    @rows
    M=M-1
    D=M
    @ROW
    D;JGT

    // Repeat keyboard checking
    @MAIN
    0;JMP
    