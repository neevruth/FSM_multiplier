`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/18/2026 10:13:32 PM
// Design Name: 
// Module Name: add
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module add(Z,X,Y);
input [15:0] X,Y;
output  [15:0]Z;


assign Z=X+Y;
endmodule

//module add(z, x, y);

//input [15:0] x,y;
//output [15:0]z;

//assign z = x + y;

//endmodule
