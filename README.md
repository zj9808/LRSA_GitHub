# LRSA: Low-Latency Reconfigurable Systolic Array

A 4×4 reconfigurable systolic array written in Verilog. The same hardware can be switched between three array shapes and three dataflows.

| `array_width` | Shape (rows × columns) | PEs used |
|---|---|---|
| `00` | 4×4 | 16 |
| `01` | 2×8 | 16 |
| `10` | 1×13 | 13 |

| `dataflow_controller` | Dataflow | Held in the PEs | Moving input enters from | Results leave from |
|---|---|---|---|---|
| `00` | OS | Partial sums | Left and top | Bottom |
| `01` | WS/IS, short side | Weights or inputs | Top | End of each row |
| `10` | WS/IS, long side | Weights or inputs | Left | Bottom |

"Short side" and "long side" follow the names used in the top-level RTL.

## Architecture

[`modified_main`](rtl/top/modified_main.v) connects 22 local buffers to a single physical 4×4 grid of processing elements (PEs). The array changes shape by routing data between different neighbors. The PE positions and buffer connections stay fixed.

```mermaid
flowchart TD
    CFG["Registered array_width and dataflow_controller"] --> C["modified_controller"]
    CFG --> BC["6 buffer controllers"]
    CFG --> SC["4 array sub-controllers"]
    C -->|os_complete and store_complete| SC
    C -->|phase signals and enable| PE["16 processing elements"]
    C -->|phase signals and system_complete| BC
    C -->|system_complete| R["Output register"] --> DONE["out_system_complete"]
    BC -->|address, read/write, clock gating| B["22 buffers"]
    SC -->|routing controls| PE
    B -->|operands| PE
    PE -->|results| B
    B -.->|dummy outputs| C
```

### Physical PE layout

Each cell shows the instance name and PE type in [`modified_array`](rtl/array/modified_pe_array.v). The row and column numbers refer to physical positions in all three configurations.

| Row | Column 0 | Column 1 | Column 2 | Column 3 |
|---|---|---|---|---|
| 0 | PE00 (I) | PE01 (I) | PE02 (II) | PE03 (II) |
| 1 | PE10 (I) | PE11 (II) | PE12 (II) | PE13 (I) |
| 2 | PE20 (II) | PE21 (II) | PE22 (I) | PE23 (I) |
| 3 | PE30 (II) | PE31 (I) | PE32 (I) | PE33 (I) |

All 16 PEs can multiply and accumulate signed data. The nine [Type-I PEs](rtl/array/modified_pe0.v) have a lower-right diagonal path. The seven [Type-II PEs](rtl/array/modified_pe1.v) also have an upper-right diagonal path. The sub-controllers select routes through the grid to form four rows of four PEs, two rows of eight, or one row of thirteen.

### Buffer organization

Each [buffer](rtl/buffer/buffer.v) stores 63 signed 16-bit words. Buffers in a group share a 6-bit address. Each buffer has its own read/write and clock-gating signals.

| Controller | Shared address | Buffers |
|---|---|---|
| `BUFFER_controller0` | `address0` | a0–a3 |
| `BUFFER_controller1` | `address1` | a4–a7 |
| `BUFFER_controller2` | `address2` | b0–b3 |
| `BUFFER_controller3` | `address3` | b4–b7 |
| `BUFFER_controller4` | `address4` | b9, b10 |
| `BUFFER_controller5` | `address5` | b12–b15 |

### Example run in 4×4 output-stationary mode

1. During reset, set both control inputs to `00`. After reset, the testbench loads matrix A into `a0`–`a3` and matrix B into `b0`–`b3`.
2. A moves right and B moves down. The testbench staggers the operands in memory so matching values reach each PE on the same cycle. Each PE accumulates one output element locally.
3. The array shifts the results down into `b12`–`b15`, one buffer per column. After `out_system_complete` rises, the testbench waits two falling clock edges and checks the stored results.

The [main controller](rtl/top/modified_controller.v) ORs its cycle-count flag with all 22 buffer dummy outputs and registers the result as `system_complete`. Each dummy output samples bit 0 of word 61. If any dummy output goes high, completion can occur early. The top module registers `system_complete` for one more cycle before exposing it as `out_system_complete`.

See [Data layout](#data-layout) for the buffer mappings in other modes.

## Running the simulation

You need [Icarus Verilog](https://steveicarus.github.io/iverilog/). From the project root, run:

```
iverilog -g2012 -o sim.vvp -f filelist.f
vvp sim.vvp
```

The testbench runs all nine combinations with random signed matrices and compares every result in the output buffers with the expected value. If everything is correct, it prints `ALL PASSED` at the end.

### Choosing a mode

`+width` selects the array shape and `+flow` selects the requested operation. For 4×4 short-side operation, the testbench transposes A and drives long-side mode (`10`). See [Data layout](#data-layout).

| Option | Effect |
|---|---|
| `+width=0` / `1` / `2` | Run only 4×4 / 2×8 / 1×13 |
| `+flow=0` / `1` / `2` | Run only OS / short side / long side |
| `+show` | Print the input matrices and the results read from the buffers |
| `+data=FILE` | Use your own matrices (needs both `+width` and `+flow`) |
| `+trials=200` | Number of tests per combination (default 5, or 1 with `+show`; always 1 with `+data`) |
| `+seed=7` | Random seed (default 1) |
| `+vcd` | Write the waveform to `lrsa.vcd`, which GTKWave can open |

Example: `vvp sim.vvp +width=1 +flow=1 +show`

### Using your own matrices

```
vvp sim.vvp +width=0 +flow=0 +show +data=tb/example_os_4x4.txt
```

The file contains only integers, separated by spaces or line breaks. Write matrix A first, then matrix B:

| Dataflow | A | B | Result |
|---|---|---|---|
| OS (`+flow=0`) | rows × 4 | 4 × columns | A × B |
| Short side (`+flow=1`) | rows × columns, held in the PEs | 4 × columns | B × Aᵀ |
| Long side (`+flow=2`) | rows × columns, held in the PEs | 4 × rows | B × A |

"Rows" and "columns" are those of the array shape. For example, 2×8 has 2 rows and 8 columns.

## Control signals (top module `modified_main`)

| Signal | Usage |
|---|---|
| `clk` | Clock |
| `rst` | Set to `1` to reset and hold for at least 4 clock cycles. Computation starts automatically after release. |
| `array_width` | Set during reset and keep stable while running |
| `dataflow_controller` | Same as `array_width` |
| `out_system_complete` | Goes to `1` when the run is finished. Assert `rst` again to start another run. |

The top module has no port for loading data. The testbench writes the input data directly into the buffers after reset.

## Folder structure

```
rtl/top/      Top module (modified_main) and main controller
rtl/array/    PE array, both PE types, sub-controllers, crossbar
rtl/buffer/   Buffer, buffer controllers, clock gating
rtl/common/   Registers
tb/           Self-checking testbench and example data
filelist.f    File list for compilation
```

## Data layout

Buffers `a0`–`a3` are on the left of the array and `a4`–`a7` are on the right. Each `b` buffer connects to one PE. The two PEs without a `b` buffer use `a2` and `a6` instead.

Buffers that feed the columns from the top, in column order:

| Shape | First column → last column |
|---|---|
| 4×4 | b0 b1 b2 b3 |
| 2×8 | b0 b1 a6 b10 b9 a2 b2 b3 |
| 1×13 | b0 b1 b2 b7 b6 b5 b4 b9 b10 b15 b14 b13 b12 |

Buffers that receive the results:

| Shape | OS and long side (in column order) | Short side (in row order) |
|---|---|---|
| 4×4 | b12 b13 b14 b15 | See below |
| 2×8 | b4 b5 b15 b14 b13 b12 b6 b7 | a4 a5 |
| 1×13 | Same buffers as the inputs | a3 |

A 4×4 array is square, so its short and long sides are the same length. For short-side operation, do not use `01`. Transpose the matrix held in the PEs and run it in long-side mode (`10`) instead. The results are written to `b12`–`b15`. The testbench does this automatically for `+width=0 +flow=1`.

For the start address and delay of each row and column, see `run_one` and `skew` in `tb/tb_lrsa.v`.

## Notes

- Partial sums are 16 bits wide. They wrap around on overflow and do not saturate.
- Each buffer holds 63 words, at addresses 0 to 62.
- `out_system_complete` indicates completion without checking the results. See [Architecture](#architecture) for the counter and buffer feedback logic.
- Only functional simulation has been verified. Timing after synthesis has not been checked.
