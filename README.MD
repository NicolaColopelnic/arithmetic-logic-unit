# Arithmetic Logic Unit

A VHDL implementation of a 32-bit ALU designed and deployed on FPGA using Vivado.
The system supports arithmetic, logical, multiplication, and division operations,  executed on 32-bit operands represented in two's complement format. The design uses an accumulator register to store the first operand and the result of each operation.

## Supported operations

Arithmetic: Addition, Subtraction, Increment, Decrement, Negation.

Logical: AND, OR, NOT, Bitwise Left Rotation, Bitwise Right Rotation.

Advanced Operations: Multiplication, Division.


Multiplication and division are implemented as multi-cycle circuits controlled by a Finite State Machine.

## Architecture
The ALU is composed of:
- Instruction Memory
- Program Counter
- Control Unit (FSM-based)
- Execution Unit:
	- Arithmetic Unit
	- Logic Unit
	- Multiplication Circuit (Shift-and-Add algorithm)
	- Division Circuit (Restoring Division algorithm)
- Accumulator Register
- Second Operand Register
- Flag Register (Zero, Negative, Carry, Overflow, Division by Zero)

Block diagram:
<p align="center">
  <img src="assets/alu-block-diagram.png" width="600">
</p>

The design follows a hierarchical structural VHDL architecture, where each unit is implemented as an independent component and instantiated at top level.

## Control logic
A Finite State Machine is used to:
- Decode opcodes from instruction memory
- Sequence multi-cycle operations
- Manage register loading
- Signal operation completion

## Testing and validation
The design was verified using:
- Simulation waveforms in Vivado
- On-board FPGA testing 
- Instruction Memory-based test program

Example test case:
<p align="center">
  <img src="assets/example-test.png" width="600">
</p>

The full test table and waveform analysis are available in the detailed documentation.

## Documentation
The full detailed technical documentation:
[ALU 32-bit VHDL FPGA Documentation](docs/ALU-documentation.pdf)
