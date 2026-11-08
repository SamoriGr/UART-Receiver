`timescale 1ns / 1ps

module TimingBaud_counter_tb;

    reg clk;
    reg enable;
    wire tick;

    TimingBaud_counter uut (
        .clk(clk),
        .enable(enable),
        .tick(tick)
    );

    // 100 MHz clock
    // One full period = 10 ns
    always #5 clk = ~clk;

    initial begin
        clk = 0;
        enable = 0;

        // Keep counter disabled briefly
        #20;

        // Start counting
        enable = 1;

        // Wait long enough to see at least one tick
        #120000;

        // Disable counter again
        enable = 0;

        #100;

        $finish;
    end

endmodule