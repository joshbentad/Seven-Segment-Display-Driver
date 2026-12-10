# Lab 5 – Seven-Segment Display Driver

## Introduction

The purpose of this lab is to design and implement a complete seven-segment display driver using Verilog. The lab introduces time-multiplexing, which allows multiple digits to be displayed using shared control signals. The complete seven-segment display driver is then used to display the value of an up/down/load counter on the FPGA board.

## Objectives

- Understand how time-multiplexed displays operate.
- Implement a timer-controlled counter.
- Design a complete eight-digit seven-segment display driver.
- Implement an up/down/load counter.
- Verify the functionality of the designs through simulation and FPGA implementation.

---

## Part 1 – Rudimentary Seven-Segment Display Driver

### Design and Implementation

In this part, the rudimentary seven-segment display driver (`first_sseg_driver`) from Lab 3 is revisited and modified to automatically cycle through the seven-segment digits.

Instead of manually changing the input using switches, a 3-bit counter is used to generate values between 0 and 7. The counter operates using the FPGA's 100 MHz system clock. However, a timer is used to control how frequently the counter increments.

The timer generates a `done` signal, which is connected to the enable input of the counter. Whenever the timer reaches its final value, the counter increments to the next value.

By selecting an appropriate timer interval, the display cycles through the digits quickly enough that all eight digits appear to be illuminated simultaneously.

### Modules Used

| Module | Description |
|---|---|
| `first_sseg_driver.v` | Generates seven-segment control signals |
| `first_sseg_driver_test.v` | Top-level application |
| `timer_parameter.v` or `timer_input.v` | Controls the counting frequency |
| `udl_counter.v` | Generates values between 0 and 7 |

### Testbench and Simulation

The expected functionality of the design includes:

- The timer generates a pulse after reaching its final value.
- The counter increments when the timer generates a pulse.
- The counter cycles through values from 0 to 7.
- The seven-segment display activates the corresponding digit.

*Insert Part 1 simulation screenshot here.*

---

## Part 2 – Complete Seven-Segment Display Driver

### Design and Implementation

In this part, a complete seven-segment display driver is designed using the time-multiplexing technique introduced in Part 1.

The driver is implemented in the `sseg_driver.v` module and supports eight independent 6-bit inputs. Each input contains information about the hexadecimal value, decimal point, and whether the corresponding digit is enabled or disabled.

### Input Configuration

Each digit contains a 6-bit input organized as follows:

| Bits | Description |
|---|---|
| I[5] | Enables or disables the digit |
| I[4:1] | 4-bit hexadecimal number |
| I[0] | Decimal point control |

### System Components

The complete seven-segment display driver consists of the following components:

- Timer
- 3-bit up counter
- 8-to-1 multiplexer
- 3-to-8 binary decoder
- Hexadecimal-to-seven-segment decoder

The timer controls the frequency at which the counter increments. The counter output is used as the select input of the multiplexer and the input of the 3-to-8 decoder.

The multiplexer selects the 6-bit input corresponding to the currently active digit. The hexadecimal portion is passed into the hexadecimal-to-seven-segment decoder, while the remaining bits control the decimal point and digit enable.

This process continuously repeats for all eight digits, allowing different numbers to appear on the display simultaneously.

### Output Signals

| Signal | Description |
|---|---|
| `sseg` | Controls the seven individual segments |
| `AN` | Selects the active display digit |
| `DP` | Controls the decimal point |

### Testbench and Simulation

The expected functionality of the complete display driver includes:

- Correct selection of all eight digits.
- Correct display of hexadecimal values from 0 to F.
- Independent control of each digit.
- Correct decimal point operation.
- Correct enabling and disabling of individual digits.
- Continuous switching between display digits.

*Insert Part 2 simulation screenshot here.*

---

## Part 3 – Up/Down/Load Counter Application

### Design and Implementation

In this part, the complete seven-segment display driver is used to display the contents of an up/down/load counter.

The top-level module is implemented in `counter_application.v`. The counter is designed to support values between 0 and 255 using an 8-bit register.

The counter is controlled using the pushbuttons and switches available on the FPGA board. The user can increment, decrement, load, or reset the counter.

The `button.v` module can be used to condition the pushbutton signals and generate a single clock-cycle pulse for each button press. This prevents the counter from incrementing or decrementing multiple times during a single button press.

The `bin2bcd.v` module can be used to convert the binary counter value into binary-coded decimal digits so that the counter value can be displayed in decimal format on the seven-segment display.

### FPGA Connections

| FPGA Component | Function |
|---|---|
| Up pushbutton | Increment counter |
| Down pushbutton | Decrement counter |
| Middle pushbutton | Load value from switches |
| CPU reset pushbutton | Reset counter to zero |
| Switches | Specify the value to be loaded |
| Seven-segment display | Display current counter value |
| 100 MHz clock | System clock |

### Counter Operations

| Operation | Description |
|---|---|
| Count up | Increases the counter value by 1 |
| Count down | Decreases the counter value by 1 |
| Load | Stores the value specified by the switches |
| Reset | Sets the counter value to 0 |
| Hold | Maintains the current counter value |

### Example Operation

| Action | Expected Display |
|---|---:|
| Reset counter | 0 |
| Press up button | 1 |
| Press up button | 2 |
| Press down button | 1 |
| Set switches to 25 and press middle button | 25 |
| Press up button | 26 |
| Press down button | 25 |
| Press reset button | 0 |

### Testbench and Simulation

The expected functionality of the counter application includes:

- Correct incrementing and decrementing.
- Correct loading of values from the switches.
- Correct reset functionality.
- Retention of the counter value when no buttons are pressed.
- Correct conversion of binary values into decimal digits.
- Correct display of counter values between 0 and 255.

*Insert Part 3 simulation screenshot here.*

---

## Conclusion

This lab demonstrates the design and implementation of a complete seven-segment display driver using Verilog. Through the use of timers, counters, multiplexers, and decoders, multiple digits can be displayed simultaneously using time-multiplexing.

The seven-segment display driver is also integrated with an up/down/load counter to demonstrate its practical application. This lab provides experience with synchronous digital circuits, pushbutton conditioning, binary-to-decimal conversion, and FPGA implementation.

The complete seven-segment display driver can also be reused in future labs and FPGA projects that require numerical displays.
