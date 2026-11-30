/* 
==============================================================
               PCB / TOP MODULE (module top)
==============================================================
|                                                            |
|       logic a;  logic y;  <--- (Copper wires on board)     |
|                                                            |
|       +---------------------------------------------+      |
|       |          Sub-Module Instance (u_inv)        |      |
|       |                                             |      |
|  a -->| .A(a) (Input pin)                           |      |
|       |                                             |      |
|       |                     .Y(y) (Output pin) -----|--> y |
|       |                                             |      |
|       +---------------------------------------------+      |
|                                                            |
==============================================================
 */

// -------------------------------------------------------------------------
// PART 1: Sub-module Definition (The standalone "Silicon Chip" / sub-module)
// -------------------------------------------------------------------------
// 'module' defines the physical boundary of logic block.
// 'my_inv' is the unique name of this chip design.

 // Ports list - input & output 
 module my_inv (
    input A, 
    output reg Y
 );

    // 'always@(*)' for combinational block
    // -> Wildcard: "listen to any changes on any inputs"
    always@(*) begin 
        Y = ~A; 
    end 

 endmodule

// -------------------------------------------------------------------------
// PART 2: Top-level Module (The board with collective chips)
// -------------------------------------------------------------------------
// The top-level module acts as the master container that holds our chips.
// It has no external ports because it represents the outer board boundary.
// Typically for testbenches 

module top; 
 // Carries signals between chips
 // Normally would require input / output (inter-chip connection)
 // but this example only has 1 chip

// Must be declared as 'wire'
 wire a; 
 wire y; 

/*  Hierarchical Instantiation (Placing the chip on our board):
      1. 'my_inv' is the name of the chip design we want to place.
      2. 'u_inv' is the unique instance name of this specific chip.
         (The 'u_' prefix stands for "unit" and is an industry convention).
      3. We use explicit port mapping: .Port_On_Chip(Wire_On_Board)
         .A(a): Connects the input pin 'a' to the sub-module's input port 'A'.
 */

 my_inv u_inv(
    // .Port_On_Chip(Wire_On_Board)
    .A(a), 
    .Y(y)
 );
endmodule 











