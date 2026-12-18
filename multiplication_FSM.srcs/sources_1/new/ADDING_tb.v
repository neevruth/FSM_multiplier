`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/18/2026 11:43:10 PM
// Design Name: 
// Module Name: ADDING_tb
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


module ADDING_tb();
reg clk,start;
reg [15:0]data_in;
wire Lda, Ldb, Ldp, clrp, decb, eqz;
wire done;


 ADDING AD( Lda,Ldb,Ldp,clrp,decb,clk,data_in,eqz);
controller CN(Lda,Ldb,Ldp,clrp,decb,done,clk,eqz,start);

initial
 begin 
clk = 1'b0;
start =1'b0;
#3 start = 1'b1;
#500 $finish;
end

always #5 clk = ~clk;

initial 
begin 
#17 data_in = 17;
#10 data_in = 5;
end 
initial
 begin 
$monitor("Time=%0t State=%b A=%d B=%d P=%d eqz=%b done=%b",
         $time, CN.state, AD.X, AD.bout, AD.Y, eqz, done);
$dumpfile ("ADDING.vcd");
$dumpvars (0,ADDING_tb);
end
endmodule

//module ADDING_tb;

//    reg [15:0] data_in;
//    reg clk, start;
//    wire done;

    
//    ADDING DP(
//    .lda(LdA),
//    .clrp(clrP),
//    .ldp(LdP),
//    .decb(decB),
//    .ldb(LdB),
//    .clk(clk),
//    .bus(data_in),
//    .eqz(eqz)
//);
//controller CON(
//    .lda(LdA),
//    .ldb(LdB),
//    .dec_b(decB),
//    .ldp(LdP),
//    .clrp(clrP),
//    .done(done),
//    .start(start),
//    .eqz(eqz),
//    .clk(clk)
//);


//    // Clock generation
//    always #5 clk = ~clk;

//    initial begin
//        clk = 1'b0;
//        #3 start = 1'b1;
//        #500 $finish;
//    end

//    initial begin
//        #17 data_in = 17;
//        #10 data_in = 5;
//    end

//    initial begin
//        $monitor($time, " Done: %b", done);

//        $dumpfile("ADDING.vcd");
//        $dumpvars(0, ADDING_tb);
//    end

//endmodule
