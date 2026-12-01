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

// 1. Declare signals to drive the inputs (reg) and monitor the outputs (wire)
    // In a testbench, we declare inputs as 'reg' because we assign them inside procedural blocks
 reg a; 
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




// -------------------------------------------------------------------------
// SELF-WRITING EXERCISE
// -------------------------------------------------------------------------

// Behavioral 2-input AND gate 
module my_and (
   input A, B,
   output reg Y
);
   
   always@(*)begin
      Y = A & B;
   end
endmodule


module top_system;
   reg in_a;
   reg in_b;
   wire out_y;

   my_and u_and_gate(
   .A(in_a), 
   .B(in_b), 
   .Y(out_y)
   );

//Simulation stimulus block
initial begin
   //Create a wave change dump database file 
   $dumpfile ("and_gate.vcd");
   $dumpvars(0, top_system);

   // $time is a built-in function that returns the current simulation time
   $monitor ("Time = %0t | Inputs: A = %b , B = %b | Output: Y = %b", $time, in_a, in_b, out_y);

   //Testing all combinations for AND 2-bit input
   in_a = 0; in_b = 0; 
   #10; //Wait 10 units

   in_a = 0; in_b = 1; 
   #10;

   in_a = 1; in_b = 0; 
   #10;

   in_a = 1; in_b = 1; 
   #10;

   $finish;

end 
endmodule

/* Run the following in terminal
      Set-Location "D:\iverilog\VS Projects Verilog"
      iverilog -o and_sim.vvp "L1_gate_system.v" -> Bundle output (-o) as.vvp from input .v
      vvp "and_sim.vvp" -> Runs .vvp simulation
      gtkwave "and_gate.vcd" -> Runs waveform
*/


