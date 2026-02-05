`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02.02.2026 07:51:32
// Design Name: 
// Module Name: TLC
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


module TLC(input clk,rst,output reg red_n,green_n,yellow_n,red_e,green_e,yellow_e);
reg[2:0] ps;
reg[2:0] count;
 parameter s0=3'd0;
 parameter s1=3'd1;
 parameter s2=3'd2;
 parameter s3=3'd3;
 parameter s4=3'd4;
 parameter s5=3'd5;
always@(posedge clk) begin
  if(rst)begin
   ps<=s0;
   count<=0;
  end
  else begin
  case(ps)
  s0: 
    if(count<4)
     count<=count+1;
    
    else begin
    count<=0;
    ps<=s1;
    end
  s1:  if(count<0)
         count<=count+1;
         else begin
         count<=0;
         ps<=s2;
         end
    s2: if(count<0)
    count<=count+1;
    else begin
    count<=0;
    ps<=s3;
    end
   s3: if(count<4)
   count<=count+1;
   else begin
   count<=0;
   ps<=s4;
   end  
   s4: if (count<0)
   count<=count+1;
   else begin
   count<=0;
   ps<=s5;
   end
   
   s5: if(count<0)
      count<=count+1;
      else begin
      count<=0;
      ps<=s0;
      end
      default : begin ps<=s0;count<=0;
      end
      endcase
      end
      end
      always@(*) begin
      red_n=0;green_n=0;yellow_n=0;red_e=0;green_e=0;yellow_e=0;
    case(ps) 
   // default : begin red_n<=0;green_n<=0;yellow_n<=0;red_e<=0;green_e<=0;yellow_e<=0;
    //nd
       s0: begin
   green_n=1; red_e=1;
      end
   s1: begin
   yellow_n=1; red_e=1;
      end
   s2: begin
   red_n=1;red_e=1;
      end
   s3: begin
    red_n=1;green_e=1;
      end
    s4: begin
    red_n=1;yellow_e=1;
      end    
    s5: begin
    red_n=1;red_e=1;
    end
   // default : begin red_n=0;green_n=0;yellow_n=0;red_e=0;green_e=0;yellow_e=0;
   // end
    endcase
    end  
    
endmodule