# UART Communication System with SystemVerilog-Based Verification

## 1. Project Overview

This project implements a UART (Universal Asynchronous Receiver Transmitter) communication system using Verilog HDL and verifies its functionality using a SystemVerilog-based testbench.

The UART system consists of a transmitter, receiver, and baud-rate generator. A loopback connection is used to transfer transmitted serial data directly to the receiver.

A modular SystemVerilog verification environment was developed using Generator, Driver, Monitor, Mailboxes, and Scoreboard to verify UART data transmission and reception.

## 2. UART Architecture

The UART communication system consists of three main RTL modules:

- **Baud Generator:** Generates the baud-rate timing signal.
- **UART Transmitter:** Converts parallel data into serial data.
- **UART Receiver:** Converts received serial data back into parallel data.

![UART Architecture](images/uart_architecture.png)

## 3. UART Frame Format

The UART communication uses an 8-bit data frame with a start bit and a stop bit.

- Start Bit: Indicates the beginning of transmission.
- Data Bits: 8-bit data, transmitted LSB first.
- Stop Bit: Indicates the end of the frame.

![UART Frame Format](images/uart_frame_format.png)

## 4. RTL Design

The RTL design is implemented using Verilog HDL.

| Module | Description |
|---|---|
| baud_gen.v | Generates baud-rate timing pulses |
| uart_tx.v | Performs parallel-to-serial conversion |
| uart_rx.v | Performs serial-to-parallel conversion |

## 5. SystemVerilog Verification Environment

A modular SystemVerilog testbench was developed to verify UART communication.

### Verification Components

| Component | Responsibility |
|---|---|
| Interface | Connects testbench signals |
| Transaction | Stores randomized 8-bit data |
| Generator | Generates random transactions |
| Driver | Drives data to the UART transmitter |
| Monitor | Observes received data |
| Scoreboard | Compares expected and actual data |
| Top Module | Instantiates and connects all components |

### Verification Flow

1. Generator creates randomized 8-bit transactions.
2. Driver applies the data to the UART transmitter.
3. UART transmitter sends serial data.
4. Loopback connection transfers TX output to RX input.
5. Monitor captures received data.
6. Scoreboard compares expected and actual data.
7. PASS or FAIL is reported for each transaction.

## 6. Simulation and Verification

**Simulation Tool:** QuestaSim 10.4e

**Simulation Configuration:**
- Clock period: 20 ns
- CLKS_PER_BIT: 10 (simulation configuration)
- Number of randomized transactions: 10

### Simulation Commands

Navigate to the `sv_tb` directory in QuestaSim and execute:

```tcl
vlog -sv -mfcu -f filelist.f
vsim work.uart_tb_top
add wave -r sim:/uart_tb_top/*
run -all
```

### Verification Results

The SystemVerilog testbench successfully verified 10 randomized UART transactions.

| Result | Count |
|---|---:|
| Total Transactions | 10 |
| PASS | 10 |
| FAIL | 0 |
| Pass Rate | 100% |

### QuestaSim Waveform

![UART SystemVerilog Verification Waveform](waveforms/SV_Verification/UART_SV_Verification_Waveform.png)

## 7. Tools and Technologies

- Verilog HDL
- SystemVerilog
- QuestaSim 10.4e
- Mailboxes
- Object-Oriented Programming concepts
- Randomization
- Scoreboard-based checking

## 8. Project Structure

```text
UART-SystemVerilog-Verification/
│
├── rtl/
│   ├── baud_gen.v
│   ├── uart_tx.v
│   └── uart_rx.v
│
├── sv_tb/
│   ├── uart_interface.sv
│   ├── uart_transaction.sv
│   ├── uart_generator.sv
│   ├── uart_driver.sv
│   ├── uart_monitor.sv
│   ├── uart_scoreboard.sv
│   ├── uart_tb_top.sv
│   └── filelist.f
│
├── images/
│   ├── original_verilog/
│   ├── uart_architecture.png
│   └── uart_frame_format.png
│
├── waveforms/
│   └── SV_Verification/
│       └── UART_SV_Verification_Waveform.png
│.gitignore
└── README.md
```

