`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.12.2025 15:48:48
// Design Name: 
// Module Name: mem_sim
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


module mem_sim;
    
    reg clk, reset;
    wire [15:0] zero_counter;
    
    initial
    begin
        clk = 0;
        reset = 1;
        #20 reset = 0;
    end
    
    always #5 clk = ~clk;
    
    day1_input dut(.clk(clk), .zero_counter(zero_counter), .reset(reset));
endmodule
