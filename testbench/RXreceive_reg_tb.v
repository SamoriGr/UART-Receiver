`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/18/2026 12:12:02 AM
// Design Name: 
// Module Name: RXreceive_reg_tb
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

module RXreceive_reg_tb;

    reg clk;
    reg reset;
    reg tick;
    reg rx;
    reg [2:0] bit_count;

    wire [7:0] received_data;

    RXreceive_reg uut (
        .clk(clk),
        .reset(reset),
        .tick(tick),
        .rx(rx),
        .bit_count(bit_count),
        .received_data(received_data)
    );

    // 100 MHz clock
    always #5 clk = ~clk;

    initial begin

        clk = 0;
        reset = 1;
        tick = 0;
        rx = 0;
        bit_count = 0;

        #20;
        reset = 0;

        // Bit 0 = 1
        bit_count = 0;
        rx = 1;
        #10;
        tick = 1;
        #10;
        tick = 0;

        // Bit 1 = 0
        bit_count = 1;
        rx = 0;
        #10;
        tick = 1;
        #10;
        tick = 0;

        // Bit 2 = 0
        bit_count = 2;
        rx = 0;
        #10;
        tick = 1;
        #10;
        tick = 0;

        // Bit 3 = 0
        bit_count = 3;
        rx = 0;
        #10;
        tick = 1;
        #10;
        tick = 0;

        // Bit 4 = 0
        bit_count = 4;
        rx = 0;
        #10;
        tick = 1;
        #10;
        tick = 0;

        // Bit 5 = 0
        bit_count = 5;
        rx = 0;
        #10;
        tick = 1;
        #10;
        tick = 0;

        // Bit 6 = 1
        bit_count = 6;
        rx = 1;
        #10;
        tick = 1;
        #10;
        tick = 0;

        // Bit 7 = 0
        bit_count = 7;
        rx = 0;
        #10;
        tick = 1;
        #10;
        tick = 0;

        #30;

        $finish;

    end

endmodule
