# Configurable Memory Core: Design and Verilog Verification

This repository features the design of a parameterized synchronous single-port memory core and a complete behavioral Verilog testbench environment. The testbench implements modular tasks and runtime command-line arguments to comprehensively verify the memory under various address boundaries and operational modes.

---

## 🛠️ Hardware Design Architecture

The core hardware logic (`memory.v`) implements a synchronous, single-port memory array configured with a clean control handshake protocol.

### Key Features:
* **Parametric Configurations:** Fully adjustable data width (`w`) and depth (`d`) with automatic address width calculation via `$clog2(d)`.
* **Handshake Control Protocol:** Utilizes `valid` and `ready` signals to synchronize data transfers. Operations execute only when the design flags `ready` and the testbench asserts `valid`.
* **Synchronous Active-High Reset:** Zeroes out the internal memory array slots and resets control outputs on the positive edge of the clock.

---

## 🚀 Repository Directory Structure

```text
├── memory.v               # Core Parametric Memory RTL Design
├── mem_tb.v               # Linear Testbench using Tasks & Plusargs
├── run.do                 # Mentor/Siemens Questa Simulation Script
└── README.md              # Documentation