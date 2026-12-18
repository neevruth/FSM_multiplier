`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/18/2026 10:13:00 PM
// Design Name: 
// Module Name: pipo2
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


module pipo2(Y,Z,Ldp,clrp,clk);
input [15:0] Z;
input clk,Ldp,clrp;
output reg[15:0]Y;
 always @(posedge clk)begin 
 if(clrp) 
 Y<=0;
 else if(Ldp) begin
 Y<=Z ;
 end
 end
endmodule

//module pipo2(out, data_in, load_data, clr, clk);

//input load_data, clr, clk;
//input [15:0] data_in;
//output reg [15:0]out;

//always @(posedge clk) begin
//    if (clr) out <= 0;
//    else if (load_data) out <= data_in; 
//end

//endmodule
