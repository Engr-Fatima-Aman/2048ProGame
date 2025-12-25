.data
    # =========================================================
    # --- DATA SECTION ---
    # =========================================================

    displayAddress: .word 0x10040000
    screenWidth:    .word 64            # 64x64 Unit Display

    # --- Game Variables ---
    lineBuf:    .word 0, 0, 0, 0, 0, 0
    gridSize:   .word 0
    maxCells:   .word 0
    grid:       .space 128

    # --- SCORING ---
    currScore:     .word 0
    highScore4:    .word 0              
    highScore5:    .word 0              

    # --- UNDO ---
    undoAllowance: .word 3              
    undoCount:     .word 0              
    undoGrid1:     .space 128            
    undoGrid2:     .space 128            
    undoGrid3:     .space 128            

    # --- AUDIO ---
    frameMergeCount: .word 0             
    bgMusicNotes: .word 48, 60, 51, 63, 55, 67, 58, 70, 60, 72, 58, 55
    bgMusicLen:   .word 12
    bgMusicIdx:   .word 0
     
    # --- Colors ---
    bgColor:        .word 0xBBADA0    
    menuBgColor:    .word 0x1e272e    
    borderOuter:    .word 0x808e9b    
    borderInner:    .word 0xd2dae2    
    lblColor:       .word 0x00d2d3    
    optColor:       .word 0xfefefe    
    scoreLabelColor: .word 0x776E65   
    scoreNumColor:   .word 0xfefefe   

    rainbowColors: .word 0xFF4757, 0xFFA502, 0x2ED573, 0x1E90FF, 0x3742FA, 0xA4B0BE, 0xFF6B81
    rainbowLen:    .word 7
    currColorIdx:  .word 0

    # Tile Colors
    emptyColor:     .word 0xCDC1B4
    textColor:      .word 0x776E65
    color2:         .word 0xEEE4DA
    color4:         .word 0xEDE0C8
    color8:         .word 0xF2B179
    color16:        .word 0xF59563
    color32:        .word 0xF67C5F
    color64:        .word 0xF65E3B
    color128:       .word 0xEDCF72
    color256:       .word 0xEDCC61
    color512:       .word 0xEDC850
    color1024:      .word 0xEDC53F
    color2048:      .word 0xEDC22E

    # --- STANDARD FONT (3x5) ---
    digit0: .byte 7,5,5,5,7
    digit1: .byte 2,2,2,2,2
    digit2: .byte 7,1,7,4,7
    digit3: .byte 7,1,7,1,7
    digit4: .byte 5,5,7,1,1
    digit5: .byte 7,4,7,1,7
    digit6: .byte 7,4,7,5,7
    digit7: .byte 7,1,2,4,4
    digit8: .byte 7,5,7,5,7
    digit9: .byte 7,5,7,1,7

    # --- MINI FONT (2x5) for 1000+ ---
    md0: .byte 3, 2, 2, 2, 3
    md1: .byte 2, 2, 2, 2, 2
    md2: .byte 3, 1, 3, 2, 3
    md3: .byte 3, 1, 3, 1, 3
    md4: .byte 2, 2, 3, 1, 1
    md5: .byte 3, 2, 3, 1, 3
    md6: .byte 2, 2, 3, 3, 3
    md7: .byte 3, 1, 1, 1, 1
    md8: .byte 3, 3, 3, 3, 3 # Solid Block for 8
    md9: .byte 3, 3, 3, 1, 1

    # Letters
    letS: .byte 3,4,2,1,6
    letC: .byte 3,4,4,4,3
    letH: .byte 5,5,7,5,5
    letI: .byte 7,2,2,2,7
    letA: .byte 2,5,7,5,5
    letD: .byte 6,5,5,5,6
    letE: .byte 7,4,6,4,7
    letL: .byte 4,4,4,4,7
    letM: .byte 5,7,5,5,5
    letO: .byte 3,5,5,5,3
    letP: .byte 7,5,7,4,4
    letR: .byte 6,5,6,5,5
    letT: .byte 7,2,2,2,2
    symBrL: .byte 3,2,2,2,3 
    symBrR: .byte 6,2,2,2,6 
    symX:   .byte 0,0,5,2,5 

    digitTable: .word digit0, digit1, digit2, digit3, digit4, digit5, digit6, digit7, digit8, digit9
    miniDigitTable: .word md0, md1, md2, md3, md4, md5, md6, md7, md8, md9
    # UPDATED CONTROLS TEXT:
    controls: .asciiz "Controls: WASD/Arrows to Move, 'u' to Undo, 'q' to Quit\n"

.text
.globl main

main:
    j displayMenu

# ================================================================
# MENU PAGE
# ================================================================
displayMenu:
    sw $zero, bgMusicIdx
    jal drawPrettyBox

    # Draw SELECT MODE
    lw $a3, lblColor
    li $a2, 22          
    li $a1, 14
    la $a0, letS
    jal drawCustomChar
    addi $a1, $a1, 4
    la $a0, letE
    jal drawCustomChar
    addi $a1, $a1, 4
    la $a0, letL
    jal drawCustomChar
    addi $a1, $a1, 4
    la $a0, letE
    jal drawCustomChar
    addi $a1, $a1, 4
    la $a0, letC
    jal drawCustomChar
    addi $a1, $a1, 4
    la $a0, letT
    jal drawCustomChar
    li $a1, 40
    la $a0, letM
    jal drawCustomChar
    addi $a1, $a1, 4
    la $a0, letO
    jal drawCustomChar
    addi $a1, $a1, 4
    la $a0, letD
    jal drawCustomChar
    addi $a1, $a1, 4
    la $a0, letE
    jal drawCustomChar

    # Options
    lw $a3, optColor
    li $a2, 35
    li $a1, 14
    la $a0, symBrL
    jal drawCustomChar
    addi $a1, $a1, 4
    li $a0, 1
    li $s5, 0
    jal drawDigitHelperMenu
    addi $a1, $a1, 4
    la $a0, symBrR
    jal drawCustomChar
    addi $a1, $a1, 6
    li $a0, 4
    li $s5, 0
    jal drawDigitHelperMenu
    addi $a1, $a1, 5
    la $a0, symX
    jal drawCustomChar
    addi $a1, $a1, 5
    li $a0, 4
    li $s5, 0
    jal drawDigitHelperMenu
     
    li $a2, 45
    li $a1, 14
    la $a0, symBrL
    jal drawCustomChar
    addi $a1, $a1, 4
    li $a0, 2
    li $s5, 0
    jal drawDigitHelperMenu
    addi $a1, $a1, 4
    la $a0, symBrR
    jal drawCustomChar
    addi $a1, $a1, 6
    li $a0, 5
    li $s5, 0
    jal drawDigitHelperMenu
    addi $a1, $a1, 5
    la $a0, symX
    jal drawCustomChar
    addi $a1, $a1, 5
    li $a0, 5
    li $s5, 0
    jal drawDigitHelperMenu

menuLoop:
    lw $t0, bgMusicIdx
    lw $t1, bgMusicLen
    la $t2, bgMusicNotes
    sll $t3, $t0, 2
    add $t3, $t3, $t2
    lw $a0, 0($t3)      
    li $v0, 31
    li $a1, 120         
    li $a2, 12          
    li $a3, 80          
    syscall
    li $v0, 32
    li $a0, 120         
    syscall
    addi $t0, $t0, 1
    div $t0, $t1
    mfhi $t0
    sw $t0, bgMusicIdx  

    lw $t0, currColorIdx
    la $t1, rainbowColors
    lw $t2, rainbowLen
    sll $t3, $t0, 2
    add $t3, $t3, $t1
    lw $a3, 0($t3)      
    li $a2, 10
    li $a1, 12
    li $a0, 2
    li $s5, 0
    jal drawDigitHelperMenu
    li $a1, 18
    li $a0, 0
    li $s5, 0
    jal drawDigitHelperMenu
    li $a1, 24
    li $a0, 4
    li $s5, 0
    jal drawDigitHelperMenu
    li $a1, 30
    li $a0, 8
    li $s5, 0
    jal drawDigitHelperMenu
    li $a1, 38
    la $a0, letP
    jal drawCustomChar
    li $a1, 43
    la $a0, letR
    jal drawCustomChar
    li $a1, 48
    la $a0, letO
    jal drawCustomChar
    lw $t0, currColorIdx
    addi $t0, $t0, 1
    lw $t2, rainbowLen
    div $t0, $t2
    mfhi $t0
    sw $t0, currColorIdx

    li $t0, 0xffff0000
    lw $t1, 0($t0)
    andi $t1, $t1, 1
    beqz $t1, menuLoop  
    lw $t1, 4($t0)      
    beq $t1, '1', sel1
    beq $t1, '2', sel2
    beq $t1, 'q', selQuit
    j menuLoop

sel1:
    jal playSelectSound
    j mode4x4
sel2:
    jal playSelectSound
    j mode5x5
selQuit:
    j exitGame

drawPrettyBox:
    addi $sp, $sp, -4
    sw $ra, 0($sp)
    lw $t0, displayAddress
    lw $s0, menuBgColor
    lw $s1, borderOuter
    lw $s2, borderInner
    li $t1, 0
dpb_y:
    beq $t1, 64, dpb_end
    li $t2, 0
dpb_x:
    beq $t2, 64, dpb_next_y
    move $t3, $s0
    beq $t1, 4, set_outer
    beq $t1, 59, set_outer
    beq $t2, 4, set_outer
    beq $t2, 59, set_outer
    beq $t1, 6, set_inner
    beq $t1, 57, set_inner
    beq $t2, 6, set_inner
    beq $t2, 57, set_inner
    j plot_dpb
set_outer:
    move $t3, $s1
    j plot_dpb
set_inner:
    move $t3, $s2
plot_dpb:
    mul $t4, $t1, 64   
    add $t4, $t4, $t2  
    sll $t4, $t4, 2    
    add $t4, $t4, $t0  
    sw $t3, 0($t4)
    addi $t2, $t2, 1
    j dpb_x
dpb_next_y:
    addi $t1, $t1, 1
    j dpb_y
dpb_end:
    lw $ra, 0($sp)
    addi $sp, $sp, 4
    jr $ra

# ================================================================
# GAME INIT (FIXED)
# ================================================================

# --- NEW HELPER: RESET VARIABLES ---
# This forces the Undo count and Score to reset every time a game starts
resetGameVariables:
    sw $zero, currScore      # Reset Score to 0
    sw $zero, undoCount      # Reset Undo Stack Depth to 0
    li $t0, 3                
    sw $t0, undoAllowance    # <--- CRITICAL: Reset Undo Chances to 3
    jr $ra

mode4x4:
    jal resetGameVariables   # Call the reset logic first!
    li $s6, 4
    sw $s6, gridSize
    li $s5, 16
    sw $s5, maxCells
    jal initGrid
    jal spawnNewTile
    jal spawnNewTile
    j runGameLoop

mode5x5:
    jal resetGameVariables   # Call the reset logic first!
    li $s6, 5
    sw $s6, gridSize
    li $s5, 25
    sw $s5, maxCells
    jal initGrid
    jal spawnNewTile
    jal spawnNewTile
    j runGameLoop

exitGame:
    li $v0, 10
    syscall

# ================================================================
# GAME LOOP
# ================================================================
initGrid:
    la $t0, grid
    li $t1, 0
    lw $t3, maxCells
clearLoop:
    beq $t1, $t3, clearDone
    sw $zero, 0($t0)
    addi $t0, $t0, 4
    addi $t1, $t1, 1
    j clearLoop
clearDone:
    jr $ra

runGameLoop:
    li $v0, 4
    la $a0, controls
    syscall

gameLoopStart:
    jal fillBackground
    jal drawGridBitmap
    jal drawHud
     
inputWait:
    li $t0, 0xffff0000
    lw $t1, 0($t0)
    andi $t1, $t1, 1
    beqz $t1, inputWait    # Loop until key pressed
    lw $s0, 4($t0)         # Load the Key Value

    # Global Controls
    beq $s0, 'q', quitToMenu
    beq $s0, 'u', doUndo

    # --- CHECK LEFT ('a' or Arrow Left 226) ---
    beq $s0, 'a', doLeft
    li $t1, 226
    beq $s0, $t1, doLeft

    # --- CHECK RIGHT ('d' or Arrow Right 227) ---
    beq $s0, 'd', doRight
    li $t1, 227
    beq $s0, $t1, doRight

    # --- CHECK UP ('w' or Arrow Up 224) ---
    beq $s0, 'w', doUp
    li $t1, 224
    beq $s0, $t1, doUp

    # --- CHECK DOWN ('s' or Arrow Down 225) ---
    beq $s0, 's', doDown
    li $t1, 225
    beq $s0, $t1, doDown

    # If key wasn't valid, wait again
    j inputWait

quitToMenu:
    jal playSelectSound
    j displayMenu

doUndo:
    jal playUndoSound
    jal applyUndo
    j gameLoopStart

doLeft:
    sw $zero, frameMergeCount
    jal playMoveSound
    jal saveUndoState
    jal moveLeft
    jal spawnNewTile
    j gameLoopStart
doRight:
    sw $zero, frameMergeCount
    jal playMoveSound
    jal saveUndoState
    jal moveRight
    jal spawnNewTile
    j gameLoopStart
doUp:
    sw $zero, frameMergeCount
    jal playMoveSound
    jal saveUndoState
    jal moveUp
    jal spawnNewTile
    j gameLoopStart
doDown:
    sw $zero, frameMergeCount
    jal playMoveSound
    jal saveUndoState
    jal moveDown
    jal spawnNewTile
    j gameLoopStart

# ================================================================
# UNDO
# ================================================================
saveUndoState:
    addi $sp, $sp, -4
    sw $ra, 0($sp)
    la $a0, undoGrid2
    la $a1, undoGrid3
    li $a2, 128
    jal copyMemBlock
    la $a0, undoGrid1
    la $a1, undoGrid2
    li $a2, 128
    jal copyMemBlock
    la $a0, grid
    la $a1, undoGrid1
    li $a2, 128
    jal copyMemBlock
    lw $t0, undoCount
    li $t1, 3
    bge $t0, $t1, saveDone
    addi $t0, $t0, 1
    sw $t0, undoCount
saveDone:
    lw $ra, 0($sp)
    addi $sp, $sp, 4
    jr $ra

applyUndo:
    addi $sp, $sp, -4
    sw $ra, 0($sp)
    lw $t0, undoAllowance
    blez $t0, undoDone
    lw $t1, undoCount
    blez $t1, undoDone
    la $a0, undoGrid1
    la $a1, grid
    li $a2, 128
    jal copyMemBlock
    la $a0, undoGrid2
    la $a1, undoGrid1
    li $a2, 128
    jal copyMemBlock
    la $a0, undoGrid3
    la $a1, undoGrid2
    li $a2, 128
    jal copyMemBlock
    lw $t1, undoCount
    subi $t1, $t1, 1
    sw $t1, undoCount
    lw $t0, undoAllowance
    subi $t0, $t0, 1
    sw $t0, undoAllowance
undoDone:
    lw $ra, 0($sp)
    addi $sp, $sp, 4
    jr $ra

copyMemBlock:
    li $t0, 0
cpLoop:
    beq $t0, $a2, cpEnd
    add $t1, $a0, $t0
    lw $t2, 0($t1)
    add $t3, $a1, $t0
    sw $t2, 0($t3)
    addi $t0, $t0, 4
    j cpLoop
cpEnd:
    jr $ra

# ================================================================
# MOVEMENT
# ================================================================
moveLeft:
    addi $sp, $sp, -4
    sw $ra, 0($sp)
    li $t9, 0
loopL:
    beq $t9, $s6, doneMove
    li $t8, 0
    la $t7, lineBuf
    la $t6, grid
    mul $t5, $t9, $s6
    sll $t5, $t5, 2
    add $t6, $t6, $t5
loadL:
    beq $t8, $s6, procL
    lw $t4, 0($t6)
    sw $t4, 0($t7)
    addi $t6, $t6, 4
    addi $t7, $t7, 4
    addi $t8, $t8, 1
    j loadL
procL:
    jal processLine
    li $t8, 0
    la $t7, lineBuf
    la $t6, grid
    mul $t5, $t9, $s6
    sll $t5, $t5, 2
    add $t6, $t6, $t5
writeL:
    beq $t8, $s6, nextL
    lw $t4, 0($t7)
    sw $t4, 0($t6)
    addi $t6, $t6, 4
    addi $t7, $t7, 4
    addi $t8, $t8, 1
    j writeL
nextL:
    addi $t9, $t9, 1
    j loopL

moveRight:
    addi $sp, $sp, -4
    sw $ra, 0($sp)
    li $t9, 0
loopR:
    beq $t9, $s6, doneMove
    li $t8, 0
    la $t7, lineBuf
    la $t6, grid
    mul $t5, $t9, $s6
    sll $t5, $t5, 2
    add $t6, $t6, $t5
    sub $t4, $s6, 1
    sll $t4, $t4, 2
    add $t6, $t6, $t4
loadR:
    beq $t8, $s6, procR
    lw $t4, 0($t6)
    sw $t4, 0($t7)
    addi $t6, $t6, -4
    addi $t7, $t7, 4
    addi $t8, $t8, 1
    j loadR
procR:
    jal processLine
    li $t8, 0
    la $t7, lineBuf
    la $t6, grid
    mul $t5, $t9, $s6
    sll $t5, $t5, 2
    add $t6, $t6, $t5
    sub $t4, $s6, 1
    sll $t4, $t4, 2
    add $t6, $t6, $t4
writeR:
    beq $t8, $s6, nextR
    lw $t4, 0($t7)
    sw $t4, 0($t6)
    addi $t6, $t6, -4
    addi $t7, $t7, 4
    addi $t8, $t8, 1
    j writeR
nextR:
    addi $t9, $t9, 1
    j loopR

moveUp:
    addi $sp, $sp, -4
    sw $ra, 0($sp)
    li $t9, 0
loopU:
    beq $t9, $s6, doneMove
    li $t8, 0
    la $t7, lineBuf
    la $t6, grid
    sll $t5, $t9, 2
    add $t6, $t6, $t5
loadU:
    beq $t8, $s6, procU
    lw $t4, 0($t6)
    sw $t4, 0($t7)
    sll $t3, $s6, 2
    add $t6, $t6, $t3
    addi $t7, $t7, 4
    addi $t8, $t8, 1
    j loadU
procU:
    jal processLine
    li $t8, 0
    la $t7, lineBuf
    la $t6, grid
    sll $t5, $t9, 2
    add $t6, $t6, $t5
writeU:
    beq $t8, $s6, nextU
    lw $t4, 0($t7)
    sw $t4, 0($t6)
    sll $t3, $s6, 2
    add $t6, $t6, $t3
    addi $t7, $t7, 4
    addi $t8, $t8, 1
    j writeU
nextU:
    addi $t9, $t9, 1
    j loopU

moveDown:
    addi $sp, $sp, -4
    sw $ra, 0($sp)
    li $t9, 0
loopD:
    beq $t9, $s6, doneMove
    li $t8, 0
    la $t7, lineBuf
    la $t6, grid
    sub $t4, $s6, 1
    mul $t4, $t4, $s6
    add $t4, $t4, $t9
    sll $t4, $t4, 2
    add $t6, $t6, $t4
loadD:
    beq $t8, $s6, procD
    lw $t4, 0($t6)
    sw $t4, 0($t7)
    sll $t3, $s6, 2
    sub $t6, $t6, $t3
    addi $t7, $t7, 4
    addi $t8, $t8, 1
    j loadD
procD:
    jal processLine
    li $t8, 0
    la $t7, lineBuf
    la $t6, grid
    sub $t4, $s6, 1
    mul $t4, $t4, $s6
    add $t4, $t4, $t9
    sll $t4, $t4, 2
    add $t6, $t6, $t4
writeD:
    beq $t8, $s6, nextD
    lw $t4, 0($t7)
    sw $t4, 0($t6)
    sll $t3, $s6, 2
    sub $t6, $t6, $t3
    addi $t7, $t7, 4
    addi $t8, $t8, 1
    j writeD
nextD:
    addi $t9, $t9, 1
    j loopD

doneMove:
    lw $ra, 0($sp)
    addi $sp, $sp, 4
    jr $ra

processLine:
    li $t0, 0
    li $t1, 0
    la $s1, lineBuf
compact1:
    beq $t1, $s6, fill1
    sll $t2, $t1, 2
    add $t2, $t2, $s1
    lw $t3, 0($t2)
    beq $t3, 0, sk1
    sll $t4, $t0, 2
    add $t4, $t4, $s1
    sw $t3, 0($t4)
    addi $t0, $t0, 1
sk1:
    addi $t1, $t1, 1
    j compact1
fill1:
    beq $t0, $s6, merge
    sll $t4, $t0, 2
    add $t4, $t4, $s1
    sw $zero, 0($t4)
    addi $t0, $t0, 1
    j fill1
merge:
    li $t0, 0
    sub $t1, $s6, 1
mLoop:
    bge $t0, $t1, compact2
    sll $t2, $t0, 2
    add $t2, $t2, $s1
    lw $t3, 0($t2)
    lw $t4, 4($t2)
    beq $t3, 0, nextIter
    bne $t3, $t4, nextIter
    sll $t3, $t3, 1
    sw $t3, 0($t2)
    sw $zero, 4($t2)
    addi $sp, $sp, -8
    sw $k0, 0($sp)
    sw $k1, 4($sp)
    lw $k0, currScore
    add $k0, $k0, $t3
    sw $k0, currScore
    lw $k1, gridSize
    beq $k1, 5, check5
    lw $k1, highScore4
    ble $k0, $k1, skipHS
    sw $k0, highScore4
    j skipHS
check5:
    lw $k1, highScore5
    ble $k0, $k1, skipHS
    sw $k0, highScore5
skipHS:
    lw $k0, 0($sp)
    lw $k1, 4($sp)
    addi $sp, $sp, 8
    addi $sp, $sp, -28
    sw $ra, 0($sp)
    sw $t0, 4($sp)
    sw $t1, 8($sp)
    sw $t2, 12($sp)
    sw $t3, 16($sp)
    sw $t4, 20($sp)
    sw $t5, 24($sp) 
    lw $t5, frameMergeCount
    addi $t5, $t5, 1
    sw $t5, frameMergeCount
    li $t0, 1
    bgt $t5, $t0, doMulti
    jal playMergeSound
    j soundEnd
doMulti:
    jal playMultiMergeSound
soundEnd:
    lw $ra, 0($sp)
    lw $t0, 4($sp)
    lw $t1, 8($sp)
    lw $t2, 12($sp)
    lw $t3, 16($sp)
    lw $t4, 20($sp)
    lw $t5, 24($sp)
    addi $sp, $sp, 28
    addi $t0, $t0, 1
nextIter:
    addi $t0, $t0, 1
    j mLoop
compact2:
    li $t0, 0
    li $t1, 0
compactLoop:
    beq $t1, $s6, fillLoop
    sll $t2, $t1, 2
    add $t2, $t2, $s1
    lw $t3, 0($t2)
    beq $t3, 0, skipEmpty
    sll $t4, $t0, 2
    add $t4, $t4, $s1
    sw $t3, 0($t4)
    addi $t0, $t0, 1
skipEmpty:
    addi $t1, $t1, 1
    j compactLoop
fillLoop:
    beq $t0, $s6, doneLine
    sll $t4, $t0, 2
    add $t4, $t4, $s1
    sw $zero, 0($t4)
    addi $t0, $t0, 1
    j fillLoop
doneLine:
    jr $ra

spawnNewTile:
    addi $sp, $sp, -16      
    sw $ra, 0($sp)
    sw $s0, 4($sp)
    sw $s1, 8($sp)
    sw $s2, 12($sp)
    li $t0, 0                
    li $t1, 0                
    la $t2, grid
    lw $t3, maxCells
cntLp:
    beq $t0, $t3, chkF
    sll $t4, $t0, 2
    add $t4, $t4, $t2
    lw $t5, 0($t4)
    bne $t5, 0, nxtC
    addi $t1, $t1, 1    
nxtC: 
    addi $t0, $t0, 1
    j cntLp
chkF:
    beq $t1, 0, spwEx 
    li $v0, 42
    li $a0, 0
    move $a1, $t1
    syscall
    move $t6, $a0        
    li $t0, 0
    la $t2, grid
fndLp:
    lw $t3, maxCells
    beq $t0, $t3, spwEx 
    sll $t4, $t0, 2
    add $t4, $t4, $t2
    lw $t5, 0($t4)
    bne $t5, 0, skpF
    beq $t6, 0, fillS
    addi $t6, $t6, -1
skpF: 
    addi $t0, $t0, 1
    j fndLp
fillS:
    li $t7, 2
    sw $t7, 0($t4)
spwEx:
    lw $ra, 0($sp)
    lw $s0, 4($sp)
    lw $s1, 8($sp)
    lw $s2, 12($sp)
    addi $sp, $sp, 16
    jr $ra

# ================================================================
# GRAPHICS
# ================================================================
fillBackground:
    lw $t0, displayAddress
    lw $t1, bgColor
    li $t2, 16384
    li $t3, 0
fl:
    beq $t3, $t2, fd
    sw $t1, 0($t0)
    addi $t0, $t0, 4
    addi $t3, $t3, 4
    j fl
fd: jr $ra

drawGridBitmap:
    addi $sp, $sp, -4
    sw $ra, 0($sp)
    la $t0, grid
    li $t1, 0             
    li $t2, 0             
     
    # 11x11 TILES, 12 STRIDE (11+1)
    beq $s6, 5, setOff5x5
    beq $s6, 4, setOff4x4
    li $s3, 0
    li $s4, 0
    j bmpLoop

setOff5x5:
    li $s3, 2            # X Offset (Centered)
    li $s4, 5            # Y Offset (After Header)
    j bmpLoop
setOff4x4:
    li $s3, 8            # X Offset
    li $s4, 5            # Y Offset 
    j bmpLoop

bmpLoop:
    beq $t1, $s6, bmpDone
    lw $a0, 0($t0)        
     
    addi $sp, $sp, -16
    sw $t0, 0($sp)
    sw $t1, 4($sp)
    sw $t2, 8($sp)
    sw $s3, 12($sp)
     
    jal getColor          
    move $a3, $v1          
     
    lw $t0, 0($sp)
    lw $t1, 4($sp)
    lw $t2, 8($sp)
    lw $s3, 12($sp)
    addi $sp, $sp, 16
     
    mul $t3, $t2, 12
    add $a1, $t3, $s3    
    mul $t4, $t1, 12
    add $a2, $t4, $s4    
     
    addi $sp, $sp, -28
    sw $t0, 0($sp)
    sw $t1, 4($sp)
    sw $t2, 8($sp)
    sw $s3, 12($sp)
    sw $a0, 16($sp)
    sw $a1, 20($sp)
    sw $a2, 24($sp)
     
    jal drawTileRect
     
    lw $a0, 16($sp)
    lw $a1, 20($sp)
    lw $a2, 24($sp)
     
    jal drawNumber
     
    lw $t0, 0($sp)
    lw $t1, 4($sp)
    lw $t2, 8($sp)
    lw $s3, 12($sp)
    addi $sp, $sp, 28
     
    addi $t0, $t0, 4
    addi $t2, $t2, 1
    beq $t2, $s6, bmpRow
    j bmpLoop
bmpRow:
    li $t2, 0
    addi $t1, $t1, 1
    j bmpLoop
bmpDone:
    lw $ra, 0($sp)
    addi $sp, $sp, 4
    jr $ra

drawTileRect:
    lw $t8, displayAddress
    lw $t9, screenWidth
    li $t6, 0             
ry:
    beq $t6, 11, rd       # 11px Height
    li $t7, 0             
rx:
    beq $t7, 11, nxt_x    # 11px Width
    add $t5, $a2, $t6     
    mul $t5, $t5, $t9
    add $t5, $t5, $a1     
    add $t5, $t5, $t7
    sll $t5, $t5, 2
    add $t5, $t5, $t8
    sw $a3, 0($t5)
    addi $t7, $t7, 1
    j rx
nxt_x:
    addi $t6, $t6, 1
    j ry
rd: jr $ra

drawHud:
    addi $sp, $sp, -4
    sw $ra, 0($sp)
    lw $a3, scoreLabelColor
    li $a2, 0  # Moved to Top
    li $a1, 2  
    la $a0, letS
    jal drawCustomChar
    addi $a1, $a1, 4
    la $a0, letC
    jal drawCustomChar
    lw $a3, scoreNumColor
    li $a1, 12 
    lw $a0, currScore
    jal drawInt
    lw $a3, scoreLabelColor
    li $a2, 0 
    li $a1, 35 
    la $a0, letH
    jal drawCustomChar
    addi $a1, $a1, 4
    la $a0, letI
    jal drawCustomChar
    lw $a3, scoreNumColor
    li $a1, 45 
    lw $t0, gridSize
    beq $t0, 5, loadHi5
    lw $a0, highScore4
    j drawHi
loadHi5:
    lw $a0, highScore5
drawHi:
    jal drawInt
    lw $ra, 0($sp)
    addi $sp, $sp, 4
    jr $ra

drawInt:
    addi $sp, $sp, -4
    sw $ra, 0($sp)
    move $s0, $a0
    bnez $s0, dIntCheck
    li $a0, 0
    li $s5, 0
    jal drawDigitHelperMenu
    j dIntExit
dIntCheck:
    li $t0, 10
    blt $s0, $t0, dI1
    li $t0, 100
    blt $s0, $t0, dI2
    li $t0, 1000
    blt $s0, $t0, dI3
    li $t0, 1000
    div $s0, $t0
    mflo $a0
    mfhi $s0
    li $s5, 0
    jal drawDigitHelperMenu
    li $t0, 100
    div $s0, $t0
    mflo $a0
    mfhi $s0
    li $s5, 4
    jal drawDigitHelperMenu
    li $t0, 10
    div $s0, $t0
    mflo $a0
    mfhi $s0
    li $s5, 8
    jal drawDigitHelperMenu
    move $a0, $s0
    li $s5, 12
    jal drawDigitHelperMenu
    j dIntExit
dI3:
    li $t0, 100
    div $s0, $t0
    mflo $a0
    mfhi $s0
    li $s5, 0
    jal drawDigitHelperMenu
    li $t0, 10
    div $s0, $t0
    mflo $a0
    mfhi $s0
    li $s5, 4
    jal drawDigitHelperMenu
    move $a0, $s0
    li $s5, 8
    jal drawDigitHelperMenu
    j dIntExit
dI2:
    li $t0, 10
    div $s0, $t0
    mflo $a0
    mfhi $s0
    li $s5, 0
    jal drawDigitHelperMenu
    move $a0, $s0
    li $s5, 4
    jal drawDigitHelperMenu
    j dIntExit
dI1:
    move $a0, $s0
    li $s5, 0
    jal drawDigitHelperMenu
dIntExit:
    lw $ra, 0($sp)
    addi $sp, $sp, 4
    jr $ra

# --- PERFECT DRAW NUMBER LOGIC (11px Tile) ---
drawNumber:
    addi $sp, $sp, -4
    sw $ra, 0($sp)
    beq $a0, 0, dn_exit        
    lw $a3, textColor          
    li $t0, 10
    blt $a0, $t0, draw1
    li $t0, 100
    blt $a0, $t0, draw2
    li $t0, 1000
    blt $a0, $t0, draw3_std

draw4_mini: 
    # 4 digits: Use Mini Font (2px wide).
    # 4*2 + 3 gaps = 11px. PERFECT FIT.
    # Offsets: 0, 3, 6, 9.
    move $s0, $a0
    li $t0, 1000
    div $s0, $t0
    mflo $a0 
    mfhi $s0
    li $s5, 0 
    jal drawMiniDigitHelper
    li $t0, 100
    div $s0, $t0
    mflo $a0 
    mfhi $s0
    li $s5, 3 
    jal drawMiniDigitHelper
    li $t0, 10
    div $s0, $t0
    mflo $a0 
    mfhi $s0
    li $s5, 6 
    jal drawMiniDigitHelper
    move $a0, $s0 
    li $s5, 9 
    jal drawMiniDigitHelper
    j dn_exit

draw3_std: 
    # 3 digits: Use Standard Font (3px wide).
    # 3*3 + 2 gaps = 11px. PERFECT FIT.
    # Offsets: 0, 4, 8.
    move $s0, $a0
    li $t0, 100
    div $s0, $t0
    mflo $a0 
    mfhi $s0
    li $s5, 0 
    jal drawGameDigitHelper
    li $t0, 10
    div $s0, $t0
    mflo $a0 
    mfhi $s0
    li $s5, 4 
    jal drawGameDigitHelper
    move $a0, $s0 
    li $s5, 8 
    jal drawGameDigitHelper
    j dn_exit

draw2: 
    # 2 digits: Standard Font. Centered.
    # Width 7px. (11-7)/2 = 2. Offsets: 2, 6.
    move $s0, $a0
    li $t0, 10
    div $s0, $t0
    mflo $a0 
    mfhi $s0
    li $s5, 2 
    jal drawGameDigitHelper
    move $a0, $s0 
    li $s5, 6 
    jal drawGameDigitHelper
    j dn_exit

draw1: 
    # 1 digit: Standard Font. Centered.
    # Width 3px. (11-3)/2 = 4. Offset: 4.
    li $s5, 4 
    jal drawGameDigitHelper 

dn_exit:
    lw $ra, 0($sp)
    addi $sp, $sp, 4
    jr $ra

getColor:
    beq $a0, 0, c0
    beq $a0, 2, c2
    beq $a0, 4, c4
    beq $a0, 8, c8
    beq $a0, 16, c16
    beq $a0, 32, c32
    beq $a0, 64, c64
    beq $a0, 128, c128
    beq $a0, 256, c256
    beq $a0, 512, c512
    beq $a0, 1024, c1024
    beq $a0, 2048, c2048
    lw $v1, color2048
    jr $ra
c0: lw $v1, emptyColor 
    jr $ra
c2: lw $v1, color2 
    jr $ra
c4: lw $v1, color4 
    jr $ra
c8: lw $v1, color8 
    jr $ra
c16: lw $v1, color16 
    jr $ra
c32: lw $v1, color32 
    jr $ra
c64: lw $v1, color64 
    jr $ra
c128: lw $v1, color128 
    jr $ra
c256: lw $v1, color256 
    jr $ra
c512: lw $v1, color512 
    jr $ra
c1024: lw $v1, color1024 
    jr $ra
c2048: lw $v1, color2048 
    jr $ra

drawDigitHelperMenu:
    addi $sp, $sp, -32
    sw $ra, 0($sp)
    sw $t0, 4($sp)
    sw $t1, 8($sp)
    sw $t2, 12($sp)
    sw $a0, 16($sp)
    sw $a1, 20($sp)
    sw $a2, 24($sp)
    sw $s0, 28($sp)
    la $t0, digitTable
    sll $t1, $a0, 2
    add $t0, $t0, $t1
    lw $t0, 0($t0)
    li $v0, 0
dd_rowLoopM:
    beq $v0, 5, dd_doneM
    add $t1, $t0, $v0
    lb $t2, 0($t1)
    li $v1, 0
dd_colLoopM:
    beq $v1, 3, dd_nextRowM
    li $t3, 2
    sub $t3, $t3, $v1
    srlv $t4, $t2, $t3
    andi $t4, $t4, 1
    beqz $t4, dd_skipM
    add $t5, $a1, $s5
    add $t5, $t5, $v1
    add $t6, $a2, $v0
    lw $t8, displayAddress
    lw $t9, screenWidth
    mul $t7, $t6, $t9
    add $t7, $t7, $t5
    sll $t7, $t7, 2
    add $t7, $t7, $t8
    sw $a3, 0($t7)
dd_skipM:
    addi $v1, $v1, 1
    j dd_colLoopM
dd_nextRowM:
    addi $v0, $v0, 1
    j dd_rowLoopM
dd_doneM:
    lw $ra, 0($sp)
    lw $t0, 4($sp)
    lw $t1, 8($sp)
    lw $t2, 12($sp)
    lw $a0, 16($sp)
    lw $a1, 20($sp)
    lw $a2, 24($sp)
    lw $s0, 28($sp)
    addi $sp, $sp, 32
    jr $ra

drawGameDigitHelper:
    addi $sp, $sp, -32
    sw $ra, 0($sp)
    sw $t0, 4($sp)
    sw $t1, 8($sp)
    sw $t2, 12($sp)
    sw $a0, 16($sp)
    sw $a1, 20($sp)
    sw $a2, 24($sp)
    sw $s0, 28($sp)
    la $t0, digitTable
    sll $t1, $a0, 2              
    add $t0, $t0, $t1
    lw $t0, 0($t0)               
    li $v0, 0                    
dd_rowLoopG:
    beq $v0, 5, dd_doneG
    add $t1, $t0, $v0
    lb $t2, 0($t1)               
    li $v1, 0                    
dd_colLoopG:
    beq $v1, 3, dd_nextRowG
    li $t3, 2
    sub $t3, $t3, $v1            
    srlv $t4, $t2, $t3
    andi $t4, $t4, 1
    beq $t4, 0, dd_skipG
    add $t5, $a1, $s5            
    add $t5, $t5, $v1            
    addi $t6, $a2, 3      # Centered Vertically
    add $t6, $t6, $v0            
    lw $t8, displayAddress
    lw $t9, screenWidth
    mul $t7, $t6, $t9
    add $t7, $t7, $t5
    sll $t7, $t7, 2
    add $t7, $t7, $t8
    sw $a3, 0($t7)
dd_skipG:
    addi $v1, $v1, 1
    j dd_colLoopG
dd_nextRowG:
    addi $v0, $v0, 1
    j dd_rowLoopG
dd_doneG:
    lw $ra, 0($sp)
    lw $t0, 4($sp)
    lw $t1, 8($sp)
    lw $t2, 12($sp)
    lw $a0, 16($sp)
    lw $a1, 20($sp)
    lw $a2, 24($sp)
    lw $s0, 28($sp)
    addi $sp, $sp, 32
    jr $ra

drawMiniDigitHelper:
    addi $sp, $sp, -32
    sw $ra, 0($sp)
    sw $t0, 4($sp)
    sw $t1, 8($sp)
    sw $t2, 12($sp)
    sw $a0, 16($sp)
    sw $a1, 20($sp)
    sw $a2, 24($sp)
    sw $s0, 28($sp)
    la $t0, miniDigitTable
    sll $t1, $a0, 2              
    add $t0, $t0, $t1
    lw $t0, 0($t0)               
    li $v0, 0                    
dmd_rowLoop:
    beq $v0, 5, dmd_done
    add $t1, $t0, $v0
    lb $t2, 0($t1)               
    li $v1, 0                    
dmd_colLoop:
    beq $v1, 2, dmd_nextRow
    li $t3, 1
    sub $t3, $t3, $v1            
    srlv $t4, $t2, $t3
    andi $t4, $t4, 1
    beq $t4, 0, dmd_skip
    add $t5, $a1, $s5            
    add $t5, $t5, $v1            
    addi $t6, $a2, 3     
    add $t6, $t6, $v0            
    lw $t8, displayAddress
    lw $t9, screenWidth
    mul $t7, $t6, $t9
    add $t7, $t7, $t5
    sll $t7, $t7, 2
    add $t7, $t7, $t8
    sw $a3, 0($t7)
dmd_skip:
    addi $v1, $v1, 1
    j dmd_colLoop
dmd_nextRow:
    addi $v0, $v0, 1
    j dmd_rowLoop
dmd_done:
    lw $ra, 0($sp)
    lw $t0, 4($sp)
    lw $t1, 8($sp)
    lw $t2, 12($sp)
    lw $a0, 16($sp)
    lw $a1, 20($sp)
    lw $a2, 24($sp)
    lw $s0, 28($sp)
    addi $sp, $sp, 32
    jr $ra

drawCustomChar:
    addi $sp, $sp, -4
    sw $ra, 0($sp)
    move $t0, $a0
    li $v0, 0
dccRow:
    beq $v0, 5, dccEnd
    add $t1, $t0, $v0
    lb $t2, 0($t1)
    li $v1, 0
dccCol:
    beq $v1, 3, dccNextRow
    li $t3, 2
    sub $t3, $t3, $v1
    srlv $t4, $t2, $t3
    andi $t4, $t4, 1
    beqz $t4, dccSkip
    add $t5, $a1, $v1
    add $t6, $a2, $v0
    lw $t8, displayAddress
    lw $t9, screenWidth
    mul $t7, $t6, $t9
    add $t7, $t7, $t5
    sll $t7, $t7, 2
    add $t7, $t7, $t8
    sw $a3, 0($t7)
dccSkip:
    addi $v1, $v1, 1
    j dccCol
dccNextRow:
    addi $v0, $v0, 1
    j dccRow
dccEnd:
    lw $ra, 0($sp)
    addi $sp, $sp, 4
    jr $ra

playMoveSound:
    li $v0, 31       
    li $a0, 75       
    li $a1, 100      
    li $a2, 115      
    li $a3, 60       
    syscall
    jr $ra

playMergeSound:
    li $v0, 31       
    li $a0, 84       
    li $a1, 150      
    li $a2, 8        
    li $a3, 100      
    syscall
    jr $ra

playMultiMergeSound:
    li $v0, 31       
    li $a0, 96       
    li $a1, 200      
    li $a2, 13       
    li $a3, 120      
    syscall
    jr $ra

playUndoSound:
    li $v0, 31       
    li $a0, 45       
    li $a1, 300      
    li $a2, 12       
    li $a3, 80       
    syscall
    jr $ra

playSelectSound:
    li $v0, 31
    li $a0, 90       
    li $a1, 50       
    li $a2, 80       
    li $a3, 90
    syscall
    jr $ra