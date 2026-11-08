`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10/21/2026 12:28:46 AM
// Design Name: 
// Module Name: Top_Uart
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


module Top_Uart(
    input clk,
    input rx,
    input reset,

    output [7:0] received_data,
    output reg data_valid
    );


wire tick;
wire [2:0] bit_count; //this tells us what bit we're on
wire [13:0] baud_count;//This allows us to access the current count 


reg baud_enable;// This lets us start counting to our baud
reg data_enable; //  This allows us to start sampling bits from RX directly
reg bit_enable; // // Enables bit counter lets us increment during DATA state
reg bit_reset; // General Reset stuff
reg data_reset;
reg [2:0] state;
reg [2:0] next_state;



TimingBaud_counter baud_timer ( //Instantiated baud 
    .clk(clk),
    .enable(baud_enable),
    .tick(tick),
    .baud_counter(baud_count)
);

RXreceive_reg rx_reg_inst (
    .clk(clk),
    .reset(data_reset),
    .tick(tick),
    .rx(rx),
    .enable(data_enable),
    .bit_count(bit_count),
    .received_data(received_data)
);

Bit_counter bit_count_inst ( 
.clk(clk),
.tick(tick),
.reset(bit_reset),
.enable(bit_enable),
.bit_count(bit_count)
);

localparam IDLE  = 3'b000, //state 0   //all our states for the fsm
           START = 3'b001, //state 1
           DATA  = 3'b010, //state 2
           STOP  = 3'b011, //state 3
           DONE  = 3'b100; //state 4


//remeber within a procedure our "wires" become registers 

always @(posedge clk) //anything inside a always block should be a reg
begin
    if (reset == 1)
        state <= IDLE;
    else
        state <= next_state;
end    

always @(*)
begin
    next_state  = state; // if nothing happens in a state auto stay in that state 

    baud_enable = 0;
    bit_enable  = 0;
    data_enable = 0;

    bit_reset   = 0;

    data_valid  = 0;
    
    data_reset  = reset;
    
    case (state)
 IDLE: begin
           bit_reset = 1;
    if (rx == 1 ) // once this goes low we can start grabbing bits
            next_state = IDLE;
                else
        next_state = START;
    end

  START: begin // Now that were in this stage we are gonna do a check to confirm we can grab bits 
        baud_enable = 1; //start our count were gonna make sure the rx bit is low for half a bit
 
 if (baud_count == 5208) begin
          baud_enable = 0;
          
          if (rx == 0 )
                next_state = DATA; //if both are true go to data

            else
                next_state = IDLE;//if rx goes high go back to idle 
   
             end
   end
            
 

 DATA: begin
       baud_enable = 1; // start our count 
       bit_enable  = 1; // lets us start our bit counting
       data_enable = 1; // start sampling bits
             
      if (tick == 1 && bit_count == 7) 
                     next_state = STOP;
end
 
  STOP: begin
        baud_enable = 1; 
        
      if (tick == 1)begin
            if (rx == 1) 
                next_state = DONE;
              else
                 next_state = IDLE;
      end      
end

        DONE: begin
               data_valid = 1;
               next_state = IDLE;
        end
        
        default: begin
            next_state = IDLE;
        end

    endcase
end


endmodule
