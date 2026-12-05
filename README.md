# FPGA Traffic Light Controller

A digital traffic light controller designed using **VHDL** and implemented as a Finite State Machine (FSM) using Quartus II and ModelSim.

## Project Overview

This project implements a single traffic light with three operating states:

| State | Duration |
|---|---:|
| RED | 5 seconds |
| GREEN | 5 seconds |
| YELLOW | 2 seconds |

The controller follows the sequence:

**RED → GREEN → YELLOW → RED**

## Hardware Platform

- FPGA board: Terasic DE2-115
- FPGA device: Altera Cyclone IV E (EP4CE115F29C7)
- Input clock: 50 MHz

## Tools Used

- Quartus II 13.0 SP1
- ModelSim-Altera Starter Edition 10.1d
- VHDL (VHDL-93)

## Architecture

The design consists of three main modules:

1. **Clock Divider (`clock_divider.vhd`)**  
   Generates a one-second timing pulse from the 50 MHz input clock.

2. **Traffic FSM (`traffic_fsm.vhd`)**  
   Controls the traffic light sequence using a finite state machine and an elapsed-time counter.

3. **Top-Level Module (`traffic_top.vhd`)**  
   Connects the clock divider, FSM, and LED outputs.

## Simulation

A VHDL testbench (`traffic_tb.vhd`) was developed to verify the controller using ModelSim.

For simulation, reduced timing parameters are used to accelerate the traffic light sequence.

## Project Status

- [x] VHDL module development
- [x] Quartus Analysis & Synthesis
- [x] ModelSim testbench development
- [x] Functional simulation
- [ ] RTL schematic documentation
- [ ] FPGA pin assignments
- [ ] FPGA programming and hardware validation

## Repository Structure

```text
Traffic_Light_Controller/
├── src/
├── sim/
├── screenshots/
├── README.md
├── .gitignore
├── Traffic_Light_Controller.qpf
└── Traffic_Light_Controller.qsf
```

## Future Improvements

- Physical FPGA implementation and validation
- Multiple traffic light intersections
- Pedestrian crossing control
- Adjustable timing parameters