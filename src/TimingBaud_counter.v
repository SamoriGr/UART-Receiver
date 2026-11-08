`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/28/2026 08:59:49 PM
// Design Name: 
// Module Name: TimingBaud_counter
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


module TimingBaud_counter(
input clk, 
input enable,
output reg tick,
output reg [13:0] baud_counter
);


always @(posedge clk)

begin

 if(enable == 0) begin 
	baud_counter <= 0;
	tick <= 0;
end

else if (baud_counter == 10416) begin
baud_counter <= 0; 
	tick <= 1;
end

else begin
	baud_counter <= baud_counter + 1;
	tick <= 0;
end

end

endmodule
