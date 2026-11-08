# FPGA UART Receiver

A modular **9600-baud UART receiver implemented in Verilog** and verified through RTL simulation in Xilinx Vivado.

The design receives 8-bit UART data, validates the start and stop bits, reconstructs the transmitted byte, and asserts a "data_valid" signal when a complete frame has been received.

## Project Status

- ✅ 9600-baud timing verified
- ✅ Start-bit verification
- ✅ 8-bit LSB-first reception
- ✅ Stop-bit validation
- ✅ FSM state transitions verified
- ✅ "data_valid" pulse verified
- ✅ Successfully received "0x41" ("A")
- ⏳ Hardware validation on Basys 3 planned

---

## Architecture

The receiver is divided into four main blocks:

### `Top_Uart`
Finite state machine responsible for coordinating the complete receive process.


IDLE → START → DATA → STOP → DONE → IDLE


### `TimingBaud_counter`
Counts FPGA clock cycles and generates the timing required to sample incoming UART data.

### `Bit_counter`
Tracks the current data-bit position from:


0 → 1 → 2 → 3 → 4 → 5 → 6 → 7


### `RXreceive_reg`
Stores each sampled RX bit in the corresponding location of the 8-bit receive register.

verilog
received_data[bit_count] <= rx;


---

## UART Timing

The design uses the **100 MHz clock** available on the Basys 3 FPGA.

FPGA clock period:


1 / 100 MHz = 10 ns


UART bit period at 9600 baud:


1 / 9600 ≈ 104.17 µs


This results in approximately:


10,417 FPGA clock cycles per UART bit
5,208 FPGA clock cycles per half bit


The half-bit delay is used to verify the start bit near its center before receiving data.

---

## UART Frame

The receiver expects a standard 8-bit UART frame:


Idle | Start | D0 D1 D2 D3 D4 D5 D6 D7 | Stop
 HIGH    LOW                LSB first       HIGH


For example, ASCII `A` is:


Hex:     0x41
Binary:  01000001


UART transmits the byte LSB first:

1 0 0 0 0 0 1 0


---

## FSM Operation

**IDLE**  
Waits for "rx" to transition LOW.

**START**  
Waits approximately half a bit period and verifies that "rx" is still LOW.

**DATA**  
Samples eight incoming data bits at one-bit-period intervals.

**STOP**  
Checks that the UART line has returned HIGH.

**DONE**  
Asserts "data_valid" for one FPGA clock cycle before returning to IDLE.

---

## Simulation Results

The design was tested using individual module testbenches and a complete top-level UART testbench.

The top-level simulation transmitted:

0x41


and the receiver successfully reconstructed:

received_data = 0x41


The expected state sequence was also verified:


IDLE → START → DATA → STOP → DONE → IDLE


### Vivado Waveform



---

## Repository Structure


UART-Receiver/
├── README.md
├── src/
│   ├── Top_Uart.v
│   ├── TimingBaud_counter.v
│   ├── Bit_counter.v
│   └── RXreceive_reg.v
├── testbench/
│   ├── Top_tb.v
│   ├── TimingBaud_counter_tb.v
│   ├── Bit_counter_tb.v
│   └── RXreceive_reg_tb.v
├── docs/
└── images/


---

## Tools & Technologies

- Verilog
- Xilinx Vivado
- RTL Simulation
- Basys 3 FPGA
- Xilinx Artix-7

---

## Skills Demonstrated

- UART serial communication
- RTL design
- Finite state machines
- Baud-rate timing
- Counters and registers
- Sequential and combinational logic
- Modular Verilog design
- Testbench development
- Waveform analysis
- FPGA verification

---

## Future Improvements

- Hardware validation using a USB-to-UART interface
- Configurable baud rates
- Dedicated framing-error output
- Parity support
- UART transmitter implementation
- FIFO buffering
