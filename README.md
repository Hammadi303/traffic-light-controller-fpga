# FPGA Traffic Light Controller

A VHDL-based FPGA traffic light controller project developed using **Quartus II** and **ModelSim**. The project started with a single-road traffic light controller (V1) and was later upgraded to a two-road intersection controller (V2), using Finite State Machines (FSMs).

## Project Evolution

This repository contains two versions of the project, documenting its development from a basic traffic light controller to a more advanced intersection controller.

### Version 1 — Single-Road Traffic Light Controller

The initial version implements a single traffic light with three operating states:

| State | Duration |
|---|---:|
| RED | 5 seconds |
| GREEN | 5 seconds |
| YELLOW | 2 seconds |

Sequence:

**RED → GREEN → YELLOW → RED**

### Version 2 — Two-Road Traffic Light Controller (NS–EW)

The upgraded version controls two perpendicular roads:

- **North–South (NS)**
- **East–West (EW)**

It uses a six-state FSM to coordinate both traffic lights and prevent conflicting green signals.

| Phase | North–South | East–West | Duration |
|---|---|---|---:|
| 1 | GREEN | RED | 10 s |
| 2 | YELLOW | RED | 3 s |
| 3 | RED | RED | 1 s |
| 4 | RED | GREEN | 10 s |
| 5 | RED | YELLOW | 3 s |
| 6 | RED | RED | 1 s |

**Total cycle duration: 28 seconds**

The controller uses fixed timing parameters, with a one-second timing pulse generated from the 50 MHz FPGA clock.

## Hardware Platform

- FPGA board: Terasic DE2-115
- FPGA device: Altera Cyclone IV E (EP4CE115F29C7)
- Input clock: 50 MHz

## Tools and Technologies

- Quartus II 13.0 SP1
- ModelSim-Altera Starter Edition 10.1d
- VHDL (VHDL-93)
- Finite State Machines (FSM)
- RTL Design and Simulation

## Architecture

Both versions use a modular architecture consisting of:

1. **Clock Divider (`clock_divider.vhd`)**  
   Generates a one-second timing pulse from the 50 MHz input clock.

2. **Traffic FSM (`traffic_fsm.vhd`)**  
   Implements the traffic light control sequence using a finite state machine and an elapsed-time counter.

3. **Top-Level Module (`traffic_top.vhd`)**  
   Connects the clock divider, FSM, and FPGA LED outputs.

## Simulation and Verification

Each version includes a VHDL testbench developed for ModelSim.

Reduced clock-divider parameters are used during simulation to accelerate the traffic light sequence without changing the intended state durations.

Both versions have been compiled and functionally simulated.

## Project Status

- [x] V1 — Single-road controller development
- [x] V1 — Quartus Analysis & Synthesis
- [x] V1 — ModelSim functional simulation
- [x] V2 — Two-road NS–EW controller development
- [x] V2 — Quartus Analysis & Synthesis
- [x] V2 — ModelSim functional simulation
- [x] RTL schematic documentation
- [ ] FPGA pin assignment verification
- [ ] Physical FPGA programming and hardware validation

## Repository Structure

```text
Traffic_Light_Controller/
│
├── src/                              # V1 source files
├── sim/                              # V1 simulation files
├── screenshots/                      # V1 screenshots
│
├── Traffic_Light_Controller_NS_EW/   # V2 upgraded project
│   ├── src/
│   ├── sim/
│   ├── screenshots/
│   ├── Traffic_Light_Controller_NS_EW.qpf
│   └── Traffic_Light_Controller_NS_EW.qsf
│
├── README.md
├── .gitignore
├── Traffic_Light_Controller.qpf
└── Traffic_Light_Controller.qsf
```

## Future Improvements

- Physical FPGA implementation and hardware validation
- Pedestrian crossing control
- Sensor-based traffic management
- Adaptive traffic light timing
- Extension to multiple intersections

---

**Project development:** V1 — Single Road → V2 — Two Roads (NS–EW)