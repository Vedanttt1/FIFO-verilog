`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
//Declaration
module tb_fifo;
reg clk;
reg rst;
reg [7:0]data_in;
reg wr_en;
reg rd_en;

wire [7:0]data_out;
wire full;
wire empty;

//Instantiate DUT
fifo_8 DUT(
.clk(clk),
.rst(rst),
.data_in(data_in),
.wr_en(wr_en),
.rd_en(rd_en),
.data_out(data_out),
.full(full),
.empty(empty)
 );
 
 //Clock Generation
 initial begin 
 clk=0;
 forever #5 clk=~clk;
 end
 
 initial begin
 rst=1;
 wr_en=0;
 rd_en=0;
 data_in=8'd0;
 
 #11;
 rst=0;
 wr_en=1;
 rd_en=0;
 data_in=8'hA3;
 
 #10;
 wr_en=1;
 data_in=8'hA6;
 
 #10;
 wr_en=0;
 rd_en=1;
 
 #1;
 $display("Read Data=%h",data_out);
 #10;
 rd_en=0;
 #50;
 
 
 $finish;
 end 
 
 
endmodule
