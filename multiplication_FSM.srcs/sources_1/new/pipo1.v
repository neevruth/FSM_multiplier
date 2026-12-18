`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/18/2026 10:12:20 PM
// Design Name: 
// Module Name: pipo1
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


module pipo1(X,data_in,lda,clk);
input [15:0] data_in;
input clk,lda;
output reg[15:0]X;
 always @(posedge clk)begin 
 if(lda)
 X<=data_in;
 end
endmodule



//module pipo1(out, load_data,  data_in, clk);
//    input load_data, clk;
//    input [15:0] data_in;
//    output reg [15:0]out;
//    always @(posedge clk) begin
//        if (load_data) out <= data_in; 
//    end
//endmodule