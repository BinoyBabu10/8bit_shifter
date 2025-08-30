`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.08.2025 17:42:41
// Design Name: 
// Module Name: shifter_8bit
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


module shifter_8bit(clk,rst,data_in,shift_amount,direction,data_out);
    input clk,rst,direction;
    input [7:0] data_in;
    input [2:0]shift_amount;
    output reg [7:0] data_out;
    always @(posedge clk)
    begin
        if(rst==1)
            data_out<=0;
         else
            if(direction==0)
                data_out<=data_in<<shift_amount; // if direction=0 left shift
            else
                data_out<=data_in>>shift_amount; //if direction =1 right shift  
    end                 
endmodule
