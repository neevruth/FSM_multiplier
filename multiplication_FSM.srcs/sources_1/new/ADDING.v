`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/18/2026 09:45:48 PM
// Design Name: 
// Module Name: ADDING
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


module ADDING(
input Lda,Ldb,Ldp,clrp,decb,clk,
input [15:0]data_in,
output eqz
);
  wire [15:0]X,Y,bout,Z,bus;
  assign bus = data_in;
  pipo1 P(X,bus,Lda,clk);
  pipo2 A(Y,Z,Ldp,clrp,clk); 
  add A1(Z,X,Y);
  cntr B(bout,bus,Ldb,decb,clk);
  EQZ Q(eqz,bout); 
endmodule

//  module ADDING (
//    input lda, clrp, ldp, decb, ldb, clk,
//    input [15:0] bus,
//    output eqz
//);
//wire [15:0]  x, y, z, bout;
//p_stuff p(y, z, ldp, clrp, clk);
//a_stuff a(x, lda, bus, clk);
//cntr b(bout, ldb, decb, bus, clk);
//add add(z, x, y);
//EQZ cmp(eqz, bout);
//endmodule
