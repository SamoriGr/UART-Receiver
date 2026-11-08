`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/17/2026 11:57:52 PM
// Design Name: 
// Module Name: RXreceive_reg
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


module RXreceive_reg(
 input clk, 
 input reset,
 input tick,
 input rx,// Current serial UART bit; sampled from LSB to MSB during DATA stage of FSM
 input [2:0] bit_count, // current bit count 
 input enable, //lets us make sure we start counting when we want to  
 output reg[7:0] received_data // this holds our 8 bit signal 
  
  );

always @(posedge clk)

begin 

if (reset == 1) begin
received_data <= 0;
end

else if (tick == 1 && enable == 1) begin
 received_data[bit_count] <= rx;   
end

end   

endmodule
