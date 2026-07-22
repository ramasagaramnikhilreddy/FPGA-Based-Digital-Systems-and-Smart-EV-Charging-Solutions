# FPGA-Based Digital Systems and Smart EV Charging Solutions

## Overview

This repository contains a collection of FPGA-based digital design projects developed using **VHDL**, targeting implementation and simulation with **Intel Quartus Prime** and **ModelSim**. The repository demonstrates practical digital hardware design, finite state machine (FSM) development, combinational and sequential logic implementation, simulation, timing verification, and a conceptual Smart Solar-Powered EV Charging Controller.

The objective of this repository is to showcase FPGA design methodologies, digital hardware verification, and renewable energy–based charging control concepts through modular VHDL implementations.

---

# Objectives

- Design FPGA-based digital hardware using VHDL
- Implement combinational and sequential digital circuits
- Develop finite state machine (FSM) architectures
- Verify functionality through simulation
- Perform logic synthesis and timing analysis
- Demonstrate modular digital hardware design
- Simulate smart EV charging control logic
- Model renewable energy integration concepts

---

# Technologies

- VHDL
- Intel Quartus Prime
- ModelSim
- FPGA Design
- Digital Logic Design
- Finite State Machines
- RTL Design
- Logic Synthesis
- Timing Analysis
- Functional Verification

---

# Repository Structure

```
FPGA-Based-Digital-Systems-and-Smart-EV-Charging-Solutions/

│── README.md

│── elevator_controller.vhd
│── traffic_light_controller.vhd
│── fsm_controller.vhd
│── alu_8bit.vhd
│── comparator_8bit.vhd
│── multiplexer_8to1.vhd
│── seven_segment_display.vhd

│── smart_ev_charging_controller.vhd
│── solar_power_manager.vhd
│── charging_scheduler.vhd

│── testbench.vhd

│── pin_assignment.qsf
```

---

# Implemented Modules

## Elevator Controller

- Multi-floor elevator control
- Request scheduling
- Door control
- Direction management
- Floor indication
- Idle state handling

---

## Traffic Light Controller

- Finite State Machine implementation
- Red
- Yellow
- Green sequencing
- Configurable timing
- Safe transition logic

---

## Generic FSM Controller

- State transition logic
- Moore-style implementation
- Configurable outputs
- Synchronous state updates

---

## 8-bit Arithmetic Logic Unit

Operations include:

- Addition
- Subtraction
- AND
- OR
- XOR
- NOT
- Increment
- Decrement

---

## Comparator

Supports

- Greater Than
- Less Than
- Equal

---

## Multiplexer

- 8-to-1 Multiplexer
- Combinational implementation
- Generic data routing

---

## Seven Segment Display

- Binary to Seven Segment conversion
- Common cathode implementation
- Decimal digit display

---

## Smart EV Charging Controller

The charging controller models the operational flow of a smart charging station using an FSM.

Charging States

- Idle
- Vehicle Detection
- Authentication
- Charging
- Charging Complete
- Fault Detection

---

## Solar Power Manager

Conceptual controller responsible for

- Solar availability monitoring
- Grid power selection
- Battery backup monitoring
- Renewable energy prioritization

---

## Charging Scheduler

Implements charging priority logic.

Features

- Queue management
- Load balancing
- Priority scheduling
- Charging allocation

---

# Simulation Workflow

1. Write RTL in VHDL
2. Compile in Quartus Prime
3. Resolve synthesis errors
4. Perform timing analysis
5. Simulate using ModelSim
6. Verify waveform outputs
7. Validate FSM transitions
8. Optimize resource utilization

---

# Verification

Each module is verified for

- Functional correctness
- RTL simulation
- State transitions
- Timing behavior
- Output stability

---

# Future Improvements

- PWM charging controller
- CAN communication interface
- UART diagnostics
- LCD controller
- Smart meter integration
- Battery Management System interface
- IoT connectivity
- Real FPGA board deployment

---

# License

This repository is intended for educational purposes and demonstrates FPGA-based digital system design, hardware verification, and smart EV charging control concepts using VHDL.