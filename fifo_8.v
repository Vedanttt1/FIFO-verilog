`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////

module fifo_8(
    input clk,
    input rst,
    input [7:0]data_in,
    input wr_en,
    input rd_en,
    output reg [7:0] data_out,
    output full,
    output empty
    );
    
    
   reg [1:0] wr_ptr;
   reg [1:0] rd_ptr;
   reg [2:0]count;
   reg [7:0]mem[0:3];
   
 assign full=(count==3'd4);
 assign empty=(count==3'd0);
   
 always @(posedge clk or posedge rst)
    begin
      if(rst)
       begin
        wr_ptr<=2'd0;
        rd_ptr<=2'd0;
        count<=3'd0;
        data_out<=8'd0;
       end
     else
       if(wr_en && !rd_en && !full)
        begin
         mem[wr_ptr]<=data_in;
         wr_ptr<=wr_ptr+1;
         count<=count+1;
        end
       else if(rd_en && !wr_en && !empty)
        begin 
         data_out<=mem[rd_ptr];
         rd_ptr<=rd_ptr+1;
         count<=count-1;
        end
       else if(rd_en && wr_en)
        begin 
         mem[wr_ptr]<=data_in;
         data_out<=mem[rd_ptr];
         
         wr_ptr<=wr_ptr+1;
         rd_ptr<=rd_ptr+1;
        end
       else 
        begin
        end 
     end
     
   
endmodule
