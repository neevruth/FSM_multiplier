`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/18/2026 10:13:43 PM
// Design Name: 
// Module Name: EQZ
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


module EQZ(eqz,bout);
input [15:0]bout;
output eqz;
assign eqz = (bout == 0);
endmodule

//module EQZ(eqz, data);
//    input [15:0]data;
//    output eqz;

//    assign eqz = (data == 0);
//endmodule


