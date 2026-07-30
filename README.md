# AMBA APB Protocol Verification using SystemVerilog

## Overview

This project verifies an AMBA APB (Advanced Peripheral Bus) Slave using a SystemVerilog-based self-checking verification environment. The testbench validates APB protocol functionality for different transaction types, including read, write, reset, slave error, wait-state, and zero wait-state scenarios.

The environment is built using reusable verification components such as Generator, Driver, Monitor, Predictor, and Scoreboard. SystemVerilog Assertions (SVA), Functional Coverage, Python regression, and Makefile automation are used to improve verification efficiency.

## Features

- SystemVerilog self-checking testbench
- Generator, Driver, Monitor, Predictor, and Scoreboard
- Mailbox-based communication
- SystemVerilog Assertions (SVA)
- Functional Coverage
- Python-based Regression
- Makefile automation
- Wait-state and Zero Wait-State verification

## Verification Architecture

```
                 +-------------+
                 | Generator   |
                 +------+------+
                        |
                        v
                 +-------------+
                 | Driver      |
                 +------+------+
                        |
                        v
                 +-------------+
                 | APB Slave   |
                 +------+------+
                        |
             +----------+----------+
             |                     |
             v                     v
      +-------------+      +---------------+
      | Monitor     |      | Predictor     |
      +------+------+      +-------+-------+
             |                     |
             +----------+----------+
                        |
                        v
                 +-------------+
                 | Scoreboard  |
                 +-------------+
```

## Project Structure

```
apb-systemverilog-verification
│
├── env
│   ├── apb_transaction.sv
│   ├── apb_interface.sv
│   ├── apb_generator.sv
│   ├── apb_driver.sv
│   ├── apb_monitor.sv
│   ├── apb_predictor.sv
│   ├── apb_scoreboard.sv
│   └── apb_environment.sv
│
├── rtl
│   └── apb_slave_design.sv
│
├── sim
│   ├── Makefile
│   └── regression.py
│
├── test
│   ├── apb_package.sv
│   ├── apb_test.sv
│   ├── apb_reset_test.sv
│   ├── apb_write_test.sv
│   ├── apb_read_test.sv
│   ├── apb_write_read_test.sv
│   ├── apb_slverr_test.sv
│   ├── apb_reset_zw_test.sv
│   ├── apb_write_zw_test.sv
│   ├── apb_read_zw_test.sv
│   ├── apb_write_read_zw_test.sv
│   └── apb_slverr_zw_test.sv
│
└── top
    └── apb_top.sv
```

## Verification Components

### Generator
Creates APB transactions and sends them to the driver.

### Driver
Drives APB interface signals and performs read/write operations on the DUT.

### Monitor
Observes APB bus activity and forwards transactions to the predictor and scoreboard.

### Predictor
Generates the expected output for each monitored transaction.

### Scoreboard
Compares the expected data from the predictor with the actual DUT output and reports mismatches.

## Assertions

SystemVerilog Assertions are implemented to verify protocol behavior, including:

- Setup and Enable phase sequencing
- PREADY handshake
- PSLVERR response
- Signal stability during transfers

## Functional Coverage

Coverage is collected for:

- Read transactions
- Write transactions
- Read-Write transactions
- Reset
- Slave Error
- Wait-state transfers
- Zero Wait-State transfers

## Testcases

| Testcase | Description |
|----------|-------------|
| Reset Test | Verifies DUT reset functionality |
| Write Test | Verifies APB write operation |
| Read Test | Verifies APB read operation |
| Read-Write Test | Verifies consecutive read and write operations |
| Slave Error Test | Verifies PSLVERR response |
| Zero Wait Reset Test | Verifies reset with zero wait state |
| Zero Wait Write Test | Verifies write transaction with immediate response |
| Zero Wait Read Test | Verifies read transaction with immediate response |
| Zero Wait Read-Write Test | Verifies consecutive read/write operations |
| Zero Wait Slave Error Test | Verifies PSLVERR generation without wait states |

## Regression

A Python regression script is used to automate the execution of all testcases and generate a consolidated pass/fail summary.

## Makefile

The Makefile automates common simulation tasks.

Example commands:

```bash
make compile
make run TEST=apb_write_test
make regression
make clean
```

## Results

- Successfully verified APB read, write, reset, read-write, and slave error transactions.
- Verified both wait-state and zero wait-state operations.
- Implemented SystemVerilog Assertions for protocol checking.
- Functional coverage collected for supported transaction types.
- Automated regression using Python and Makefile.

## Tools Used

- SystemVerilog
- Synopsys VCS
- Python
- Makefile

## Future Improvements

- Migrate the verification environment to UVM.
- Add constrained-random stimulus.
- Extend regression with additional corner-case testcases.

## Author

**Sneha Gavade**

Electronics and Communication Engineering

Aspiring Design Verification Engineer
