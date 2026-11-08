`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/28/2026 09:39:28 PM
// Design Name: 
// Module Name: Bit_counter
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


module Bit_counter(
 input tick, //Pulses high when one UART bit period has passed 
 input clk,
 input reset,
 input enable,
 output reg [2:0] bit_count //This keeps track of the bit we've counted to so far 0-7 
    );

always @(posedge clk)

begin 

if (reset == 1) begin // force Reset bit_count to 0 
    bit_count <= 0;
end

else if (enable == 1 && tick == 1) begin // when tick = 1 we check these two cases
    if (bit_count == 7) begin // if bit_count = 7 restart 
        bit_count <= 0;
    end
    
    else begin // Otherwise if bit_count is less than 7 increment 
        bit_count <= bit_count + 1;
    end
end

end

endmodule
