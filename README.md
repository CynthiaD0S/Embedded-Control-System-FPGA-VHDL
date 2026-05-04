# Embedded-Control-System-FPGA-VHDL
Projet SEA 4A -  Conception de composants programmables et langage  HDL 

## Project Overview
This project implements a complete embedded system on an Intel Cyclone V FPGA. It enables real-time interaction between a PC (via UART) and hardware peripherals including a Servomotor and an Ultrasonic Rangefinder (HC-SR04).
The system is designed with a modular architecture, featuring custom IP cores developed from scratch in VHDL.

## System Architecture
The design is centered around a top_level entity that interconnects four main modules:

- UART IP Core: Custom RS-232 controller (115200 baud, N81) with a robust FSM for TX/RX.
- Servo Controller IP: PWM signal generator with precise angle control (20ms period, 1-2ms pulse).
- Ultrasonic Telemetre IP: Driver for HC-SR04 sensor, managing trigger pulses and echo timing to calculate distance.
- Control Logic: A state machine managing 4 operating modes (Idle, UART-Servo, UART-Rangefinder, Integrated Auto-Loop).

## Key Features
Hardware/Software Interaction: Real-time control via serial terminal (Putty).
Critical Timing: Precise frequency division for baudrate generation and PWM.
Robust Design: Finite State Machines (FSM) used for all sequential processes.
Hardware Validation: Fully tested on Terasic DE1-SoC board using GPIOs.

## Project Structure
/src: VHDL source files (synthesizable code).

/simu: Simulation scripts and ModelSim environment.

/test: Testbenches for unit testing each IP core.

/output_files: Compilation results (Bitstream.sof).

## Demo
https://www.youtube.com/watch?v=gOwADq8zKbk

## How to Run
Open ProjetSEA.qpf in Quartus Prime.

Run Analysis & Synthesis.

Check Pin Planner assignments (Target: Cyclone V 5CSEMA5F31C6).

Compile and load the .sof file to the DE1-SoC board.

Connect your PC via serial (Baudrate: 115200).

## Simulation & Verification
Verification was a primary focus. Each IP was validated using:

ModelSim behavioral simulations.

Functional testbenches located in the /test folder.

Signal integrity check via waveforms for UART and PWM signals.

Author: Cynthia DOSSA - ESIEA Student (dossa@et.esiea.fr)

Keywords: FPGA, VHDL, RTL, UART, PWM, Embedded Systems, Cyclone V.
