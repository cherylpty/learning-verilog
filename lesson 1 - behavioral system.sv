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
// .A(a): Connects the input pin 'a' to the sub-module's input port 'A'.


// -------------------------------------------------------------------------
// PART 1: Sub-module Definition (The standalone "Silicon Chip")
// -------------------------------------------------------------------------
// 'module' defines the physical boundary of our logic block.
// 'my_inv' is the unique name of this chip design.

 module my inv (