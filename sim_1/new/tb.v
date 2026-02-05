`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02.02.2026 08:10:03
// Design Name: 
// Module Name: tb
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


module TB;
reg clk,rst;
wire red_n,green_n,yellow_n,red_e,green_e,yellow_e;
TLC dut(clk,rst,red_n,green_n,yellow_n,red_e,green_e,yellow_e);
initial begin 
clk=0;
forever #5 clk=~clk;
end
initial begin
$monitor($time,("clk=%0d,rst=%0b,red_n=%0b,green_n=%0b,yellow_n=%0b,red_e=%0b,green_e=%0b,yellow_e=%0b"),clk,rst,red_n,green_n,yellow_n,red_e,green_e,yellow_e);
rst=1;
#4 rst=0;
#200 $finish;
end
endmodule
