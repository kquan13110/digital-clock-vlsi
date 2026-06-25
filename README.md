# Digital Clock VLSI Design

## Project Overview

This repository contains a synthesizable Verilog RTL implementation of a digital clock for Digital IC / VLSI design portfolio use. The design counts time in BCD format, supports a selectable seven-segment display view, and includes calendar counters for day, month, and two-digit year.

The top-level module is `top_module`, which drives six seven-segment outputs. The `sw` input selects between:

- `sw = 0`: hour / minute / second display
- `sw = 1`: day / month / year display

## Key Features

- BCD second, minute, and hour counters
- Day, month, and two-digit year calendar counters
- Leap-year handling for years divisible by four
- Seven-segment decoder for all displayed BCD digits
- Display mux between time and calendar views
- Verilog testbenches for top-level and hour-counter simulation
- Verilator lint-clean RTL top-level

## Architecture / Module Description

| Module | Description |
| --- | --- |
| `top_module` | Integrates time counters, calendar counters, seven-segment display encoders, and display selection mux. |
| `dem_giay` | BCD seconds counter, rolling over from 59 to 00. |
| `dem_phut` | BCD minutes counter, incremented by second rollover. |
| `dem_gio` | BCD hours counter, rolling over from 23 to 00. |
| `dem_ngay` | BCD day counter with month-length and leap-year awareness. |
| `dem_thang` | BCD month counter with end-of-month rollover logic. |
| `dem_nam` | Two-digit BCD year counter, rolling over from 99 to 00. |
| `DivisibleByFour` | Combinational helper used for leap-year detection. |
| `bcd_plus1`, `bcd_minus1` | BCD increment/decrement helper blocks. |
| `giaima7thanh` | BCD-to-seven-segment decoder. |
| `hienthigiophutgiay` | Maps hour/minute/second digits to seven-segment outputs. |
| `hienthingaythangnam` | Maps day/month/year digits to seven-segment outputs. |
| `top_giay`, `top_phut`, `top_gio` | Smaller integration tops for counter-level testing. |

## Calendar / Leap Year Functionality

The calendar path counts days according to month length:

- February has 28 days by default.
- February has 29 days when the two-digit BCD year is divisible by four.
- April, June, September, and November have 30 days.
- January, March, May, July, August, October, and December have 31 days.
- Month rolls over from December to January.
- Year rolls over from `99` to `00`.

This is a simplified two-digit calendar model and does not implement century-year Gregorian exceptions.

## Verification Strategy

The repository includes directed Verilog testbenches:

- `tb/top_module_tb.v`: exercises reset and switches between time and calendar display modes.
- `tb/tb_top_gio.v`: checks the integrated hour/minute/second counter path.
- `tb/tb.v`: contains commented exploratory testbench snippets for lower-level BCD and counter modules.

RTL lint was checked with:

```sh
verilator --lint-only --top-module top_module rtl/*.v
```

## Folder Structure

```text
.
├── rtl/       # Synthesizable Verilog RTL
├── tb/        # Verilog testbenches
├── sim/       # Simulation scripts
├── docs/      # Public documentation assets
└── reports/   # Public synthesis/timing/power/layout reports
```

## Tools Used

- Verilog HDL
- Verilator for RTL lint
- Icarus Verilog for batch simulation script
- ModelSim/Questa compatible testbench style
- Cadence Genus/Innovus compatible project hygiene via `.gitignore`

## How to Run Simulation

Install Icarus Verilog, then run:

```sh
chmod +x sim/run_icarus.sh
./sim/run_icarus.sh
```

The script compiles `rtl/*.v` with `tb/top_module_tb.v` and runs the generated simulation image under `sim/build/`.

## Synthesis / Physical Design Results

No public synthesis, timing, power, or physical design reports are currently included. The `reports/` directory is reserved for public implementation results when available.

## Notes

During cleanup, the source tree was flattened from the original nested archive layout into a portfolio-friendly RTL project structure. The original ZIP archive and local PDF report are ignored and are not intended for the public repository.
