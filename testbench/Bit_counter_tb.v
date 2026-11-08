`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/17/2026 11:44:01 PM
// Design Name: 
// Module Name: Bit_counter_tb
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


`timescale 1ns / 1ps

module Bit_counter_tb;

    reg clk;
    reg tick;
    reg reset;

    wire [2:0] bit_count;

    Bit_counter uut (
        .tick(tick),
        .clk(clk),
        .reset(reset),
        .bit_count(bit_count)
    );

    // 100 MHz clock
    // 10 ns period
    always #5 clk = ~clk;

    initial begin
        clk = 0;
        tick = 0;
        reset = 1;

        // Keep reset high briefly
        #20;
        reset = 0;

        // Pulse tick 9 times
        // Each pulse should increment bit_count
        repeat (9) begin
            #20;
            tick = 1;

            #10;
            tick = 0;
        end

        #50;
        $finish;
    end

endmodule