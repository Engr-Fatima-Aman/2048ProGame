# 2048 Pro - MIPS Assembly Implementation

## Abstract
This project presents the design and implementation of "2048 Pro," an enhanced version of the classic 2048 puzzle game developed entirely in MIPS Assembly Language. The primary goal is to bridge the gap between high-level game mechanics and low-level system programming by managing memory, registers, and instruction-level logic without the aid of high-level libraries.

## Features
The application includes several advanced features that extend the functionality of the standard game:

* **Dynamic Grid Sizes:** The game supports a modular architecture that allows players to select between a standard 4x4 grid or a more complex 5x5 grid configuration.
* **Undo Functionality:** A three-level undo stack is implemented for state management, allowing players to revert moves if they make a mistake.
* **Real-Time Graphics:** The game features a visual output rendered on the MARS Bitmap Display, rather than a simple text console.
* **Sound Effects:** Audio feedback is integrated into the game, providing sound effects for interactions.
* **Score Tracking:** The system includes a mechanism for tracking the current score and detecting win (2048 tile) or loss conditions.
* **Keyboard Interaction:** User input is handled via keyboard interrupts, supporting standard WASD controls.

## Technical Implementation
The software follows a modular design approach where major functions are implemented as separate MIPS procedures to ensure clarity and maintainability.

### Memory Management
* **Grid Representation:** The game grid (variable 4x4 or 5x5) is dynamically defined and stored in contiguous memory.
* **State Saving:** Before every valid move, the current grid state is saved to memory to support the undo feature. This involves efficient memory manipulation and copying to maintain data consistency.

### Game Logic
* **Tile Movement:** The movement logic handles shifting tiles in four directions (Up, Down, Left, Right) while enforcing boundary conditions.
* **Merging Algorithm:** Adjacent tiles with identical values are merged according to standard 2048 rules, and the score is updated accordingly.
* **Random Generation:** After every valid move, the system generates a new tile (value 2) in a random empty cell.

## Controls
The game uses the Keyboard and Display MMIO Simulator for input.
* **W:** Move Up
* **S:** Move Down
* **A:** Move Left
* **D:** Move Right
* **Q:** Quit to Menu
* **U:** Undo Move

## System Requirements
* **Simulator:** MARS (MIPS Assembler and Runtime Simulator).
* **Tools Required:**
    * Bitmap Display (connected to MIPS).
    * Keyboard and Display MMIO Simulator.

## Conclusion
This project demonstrates the feasibility of building interactive applications at the assembly level. It highlights key concepts of processor architecture, including memory management, control flow, and low-level I/O handling.
