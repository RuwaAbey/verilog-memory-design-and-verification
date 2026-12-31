`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/31/2026 07:22:38 AM
// Design Name: 
// Module Name: fifo_8_8_tb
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


module fifo_8_8_tb;

    reg clk, rst;
    reg [7:0] data_in;
    wire [7:0] data_out;

    top_fifo dut(clk, rst, data_in, data_out);

    always #5 clk = ~clk;

    initial
    begin
        {clk, rst, data_in} = 0;

        rst = 1;
        #10;

        rst = 0;
        data_in = 5;
        #10;

        data_in = 10;
        #10;

        data_in = 50;
        #200;

        $finish;
    end

endmodule
