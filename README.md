# SPI Protocol Verification

A SystemVerilog UVM-based functional verification project for the SPI (Serial Peripheral Interface) protocol. The testbench follows the standard UVM methodology with layered architecture.

---

## Project Structure

```
SPI_Protocol_verification/
└── SPI_VERIFICATION/
    ├── agent_top/
    │   ├── spi_transaction.sv  # UVM sequence item with randomized din field
    │   ├── spi_sequence.sv     # Base sequence class
    │   ├── spi_seq.sv          # Sequence: 1 random transaction
    │   ├── spi_seq1.sv         # Sequence: 10 transactions, din in [0x000:0x320]
    │   ├── spi_seq2.sv         # Sequence: 5 transactions, din = 0x000 (min boundary)
    │   ├── spi_seq3.sv         # Sequence: 5 transactions, din = 0xFFF (max boundary)
    │   ├── spi_seq4.sv         # Sequence: 100 transactions with weighted distribution
    │   ├── spi_seq5.sv         # Sequence: 5 transactions with soft constraint din=0x100
    │   ├── spi_monitor.sv      # UVM monitor: samples done, din, dout signals
    │   ├── spi_driver.sv       # UVM driver: drives din and newd to DUT
    │   └── spi_agent.sv        # UVM agent: instantiates driver, monitor, sequencer
    ├── rtl/
    │   ├── spi_rtl.sv          # RTL: spi_master, spi_slave, top modules
    │   └── spi_if.sv           # Interface with driver and monitor clocking blocks
    ├── env/
    │   ├── spi_scb.sv          # UVM scoreboard: compares din vs dout
    │   └── spi_env.sv          # UVM environment: connects agent and scoreboard
    ├── test/
    │   ├── spi_pkg_file.sv     # Package: includes all TB components
    │   ├── tb_top.sv           # Top-level testbench module
    │   ├── spi_base_test.sv    # Base test: builds env, prints topology
    │   ├── spi_test.sv         # Test using spi_seq (1 transaction)
    │   ├── spi_test1.sv        # Test using spi_seq1 (range constraint)
    │   ├── spi_test2.sv        # Test using spi_seq2 (min boundary)
    │   ├── spi_test3.sv        # Test using spi_seq3 (max boundary)
    │   ├── spi_test4.sv        # Test using spi_seq4 (weighted distribution)
    │   └── spi_test5.sv        # Test using spi_seq5 (soft constraint)
    └── sim/
        └── Makefile            # Questa simulation Makefile with regression support
```

---

## Component Descriptions

| Component | File | Description |
|---|---|---|
| **SPI Master** | `spi_rtl.sv` | Generates SCLK, drives CS and MOSI, serializes 12-bit data LSB first |
| **SPI Slave** | `spi_rtl.sv` | Detects start, receives serial data, asserts done |
| **DUT Top** | `spi_rtl.sv` | Connects master and slave via SCLK, CS, MOSI wires |
| **Interface** | `spi_if.sv` | Defines all DUT signals with driver/monitor clocking blocks |
| **Transaction** | `spi_transaction.sv` | 12-bit `din` (rand) and `dout` (output) fields |
| **Driver** | `spi_driver.sv` | Applies reset, drives `din` and `newd`, waits for `done` |
| **Monitor** | `spi_monitor.sv` | Waits for `done`, captures `din` and `dout`, writes to analysis port |
| **Agent** | `spi_agent.sv` | Instantiates driver, monitor, and UVM sequencer |
| **Scoreboard** | `spi_scb.sv` | Checks `din == dout`, reports pass/mismatch count per transaction |
| **Environment** | `spi_env.sv` | Builds agent and scoreboard, connects monitor analysis port to scoreboard |
| **Base Test** | `spi_base_test.sv` | Creates environment, prints UVM topology |
| **Package** | `spi_pkg_file.sv` | Imports UVM and includes all TB source files |
| **TB Top** | `tb_top.sv` | Drives clock, sets config DB, instantiates DUT and interface |

---

## Test Scenarios

| Test | Sequence | Description |
|---|---|---|
| `spi_test` | `spi_seq` | 1 fully random transaction |
| `spi_test1` | `spi_seq1` | 10 transactions, `din` in range [0x000 : 0x320] |
| `spi_test2` | `spi_seq2` | 5 transactions, `din = 0x000` (minimum boundary) |
| `spi_test3` | `spi_seq3` | 5 transactions, `din = 0xFFF` (maximum boundary) |
| `spi_test4` | `spi_seq4` | 100 transactions with weighted distribution across ranges |
| `spi_test5` | `spi_seq5` | 5 transactions with soft constraint `din = 0x100` |

---

## How to Run

Navigate to the `sim/` directory and use the Makefile:

```bash
cd SPI_VERIFICATION/sim
```

### Compile

```bash
make sv_cmp
```

### Run Individual Tests (Batch Mode)

```bash
make run_spi_test      # Run spi_test
make run_spi_test1     # Run spi_test1
make run_spi_test2     # Run spi_test2
make run_spi_test3     # Run spi_test3
make run_spi_test4     # Run spi_test4
make run_spi_test5     # Run spi_test5
```

### Run Individual Tests (GUI Mode)

```bash
make gui_spi_test
make gui_spi_test1
# ... and so on
```

### Run Full Regression

```bash
make regress
```

Runs all 6 tests and merges coverage into a single report.

### Clean

```bash
make clean
```

---

## Testbench Architecture (UVM)

```
uvm_test (spi_base_test / spi_test / ...)
    └── spi_env
          ├── spi_agent
          │     ├── uvm_sequencer
          │     ├── spi_driver  ──────► DUT (top)
          │     └── spi_monitor ◄────── DUT (top)
          │           └── analysis_port
          └── spi_scb ◄──── analysis_port (from monitor)
```

---

## Tools Required

- Questa Sim / ModelSim (with UVM support)
- SystemVerilog IEEE 1800
- UVM 1.2 library
