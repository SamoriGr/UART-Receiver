`timescale 1ns / 1ps

module Top_tb;

    // Inputs to our UART receiver
    reg clk;
    reg rx;
    reg reset;

    // Outputs from our UART receiver
    wire [7:0] received_data;
    wire data_valid;


    // One UART bit at 9600 baud is about 104.17 us
    // Since our timescale is in ns:
    // 104.17 us = approximately 104170 ns
    localparam BIT_PERIOD = 104170;


    // Instantiate the entire UART receiver
    Top_Uart uut (
        .clk(clk),
        .rx(rx),
        .reset(reset),
        .received_data(received_data),
        .data_valid(data_valid)
    );


    // ------------------------------------------------
    // Generate the Basys 3 100 MHz clock
    //
    // 100 MHz = 10 ns period
    // Toggle every 5 ns:
    //
    // 0 --5ns--> 1 --5ns--> 0
    // ------------------------------------------------
    always #5 clk = ~clk;


    // ------------------------------------------------
    // UART transmit task
    //
    // This pretends to be a real UART transmitter.
    // It sends:
    //
    // 1 start bit
    // 8 data bits (LSB first)
    // 1 stop bit
    // ------------------------------------------------
    task send_uart_byte;

        input [7:0] data;
        integer i;

        begin

            // UART normally sits HIGH while idle
            rx = 1;

            // -------------------------
            // START BIT
            // -------------------------
            rx = 0;
            #(BIT_PERIOD);


            // -------------------------
            // 8 DATA BITS
            //
            // UART sends LSB first:
            // data[0], data[1], ...
            // -------------------------
            for (i = 0; i < 8; i = i + 1) begin

                rx = data[i];

                #(BIT_PERIOD);

            end


            // -------------------------
            // STOP BIT
            // -------------------------
            rx = 1;

            #(BIT_PERIOD);


            // Return to idle
            rx = 1;

        end

    endtask


    // ------------------------------------------------
    // Main simulation
    // ------------------------------------------------
    initial begin

        // Initial values
        clk = 0;

        // UART idles HIGH
        rx = 1;

        // Start with reset active
        reset = 1;


        // Hold reset for a few FPGA clock cycles
        #50;

        reset = 0;


        // Give the receiver some idle time
        #100;


        // --------------------------------------------
        // Send ASCII 'A'
        //
        // A = 0x41
        // A = 0100 0001 binary
        //
        // UART sends:
        // 1 0 0 0 0 0 1 0
        // LSB first
        // --------------------------------------------
        send_uart_byte(8'h41);


        // Give the receiver time to finish
        #(BIT_PERIOD * 2);


        // --------------------------------------------
        // Check the result
        // --------------------------------------------
        if (received_data == 8'h41)
            $display("PASS: Received 0x%h correctly", received_data);

        else
            $display("FAIL: Expected 0x41, received 0x%h",
                     received_data);


        #100;

        $finish;

    end

endmodule