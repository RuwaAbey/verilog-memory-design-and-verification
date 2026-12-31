`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/31/2026 09:50:58 AM
// Design Name: 
// Module Name: module_a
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

module module_a(
    input [7:0] data_in,
    input clk, rst,
    output reg [7:0] data_out,
    output reg wr_enb
);

    always @(posedge clk)
    begin
        if (rst)
        begin
            data_out <= 0;
            wr_enb <= 0;
        end
        else
        begin
            data_out <= data_in;
            wr_enb <= 1;
        end
    end

endmodule