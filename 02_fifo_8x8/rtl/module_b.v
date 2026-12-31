`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/31/2026 09:51:19 AM
// Design Name: 
// Module Name: module_b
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


module module_b(
    input clk, rst,
    input [7:0] data_in,
    output reg [7:0] data_out,
    output reg rd_enb
);

    parameter idle = 2'b00;
    parameter s1 = 2'b01;
    parameter data_state = 2'b10;

    reg [1:0] ps, ns;

    always @(posedge clk)
    begin
        if (rst)
        begin
            ps <= idle;
            data_out <= 0;
        end
        else
        begin
            ps <= ns;
            data_out <= data_in;
        end
    end

    always @(*)
    begin
        case (ps)
            idle: begin
                ns = s1;
                rd_enb = 0;
            end

            s1: begin
                ns = data_state;
                rd_enb = 0;
            end

            data_state: begin
                ns = idle;
                rd_enb = 1;
            end

            default: begin
                ns = idle;
                rd_enb = 0;
            end
        endcase
    end

endmodule
