`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/18/2026 11:42:29 PM
// Design Name: 
// Module Name: controller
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


module controller(Lda,Ldb,Ldp,clrp,decb,done,clk,eqz,start);
input eqz,start,clk;
output reg Lda,Ldb,Ldp,decb,clrp,done;
reg [2:0]state;
parameter s0 = 3'b000, s1 = 3'b001,s2 = 3'b010 , s3= 3'b011,s4 = 3'b100;
always @(posedge clk)begin
case (state)
s0 : if(start) state <= s1;
s1 : state <= s2;
s2 : state <= s3;
s3 : #2 if(eqz) state <=s4;
 s4 : state <=s4;
default : state <= s0;
endcase 
end

always @(state)begin 
case(state)
s0 : begin #1 done =1'b0; Lda =1'b0; Ldb =1'b0;Ldp =1'b0; clrp=1'b0 ; decb = 1'b0; end
s1 : begin #1 Lda = 1'b1; end
s2 : begin #1 Lda = 1'b0; Ldb = 1'b1; clrp = 1'b1; end
s3 : begin #1 Ldb = 1'b0 ; Ldp = 1'b1; clrp = 1'b0; decb = 1'b1; end
s4 : begin #1 done = 1;Ldp=1'b0;Ldb=1'b0;decb = 1'b0; end
default : begin #1 Lda =1'b0; Ldb =1'b0;Ldp =1'b0; clrp=1'b0 ; decb = 1'b0; end
endcase
end 
endmodule

//module controller(lda, ldb, dec_b, ldp, clrp, done, start, eqz, clk);
//    input start, eqz, clk;
//    output reg lda, clrp, ldp, ldb, dec_b, done;

//    reg[2:0] state;

//    parameter s0 = 3'b000;
//    parameter s1 = 3'b001;
//    parameter s2 = 3'b010;
//    parameter s3 = 3'b011;
//    parameter s4 = 3'b100;

//    always @(posedge clk) begin
//        case (state)
//            s0 : state <= s1;
//            s1 : state <= s2;
//            s2 : state <= s3;
//            s3 : #2 if (eqz) state <= s4;
//            s4 : state <= s4;
//            default: state <= s0; 
//        endcase
//    end 

//    always @(state) begin
//        case (state)
//            s0: begin #1 lda = 1'b0; ldb = 1'b0; ldp = 1'b0; clrp = 1'b0; dec_b =1'b0; end
//            s1: begin #1 lda = 1'b1; end
//            s2: begin #1 lda = 1'b0; ldb = 1'b1; clrp = 1'b1; end 
//            s3: begin #1 ldb = 1'b0; clrp = 1'b0; ldp = 1'b1; dec_b = 1'b1; end
//            s4: begin #1 done = 1; ldb = 0; ldp = 0; dec_b = 1'b0; end 
//            default: begin #1 lda = 1'b0; ldb = 1'b0; ldp = 1'b0; clrp = 1'b0; dec_b =1'b0; end
//        endcase
//    end 
//endmodule
