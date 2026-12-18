`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/18/2026 10:13:22 PM
// Design Name: 
// Module Name: cntr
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


module cntr(bout,bus,ldb,decb,clk);
input [15:0]bus;
input decb,clk,ldb;
output reg[15:0]bout;
always @(posedge clk) begin 
if(ldb)
bout <= bus;
else if(decb) 
bout <= bout - 1;
end
endmodule

//module cntr(out, load_data, dec_b, data_in, clk);
//    input load_data, dec_b, clk;
//    input [15:0] data_in;
//    output reg [15:0]out;
//    always @(posedge clk) begin
//        if (load_data) out <= data_in; 
//        else if (dec_b) out <= out - 1;
//    end
//endmodule
