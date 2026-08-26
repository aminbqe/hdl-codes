# HDL Codes

VHDL implementations of small arithmetic units, written for Xilinx ISE projects. The repository deliberately keeps synthesizable source and project files while ignoring generated implementation artifacts.

## Projects

| Folder | Timing model | Operations | Result behavior |
| --- | --- | --- | --- |
| `calculator` | Combinational | add, subtract, multiply, AND | `RESULT` reacts directly to `A`, `B`, and `SEL`; no clock or reset. |
| `sync-calculator` | Registered | add, subtract, multiply, AND, OR, XOR, left shift, right shift | ALU result is captured at the rising edge of `CLK`; `RESET` clears it asynchronously and `ZERO` reflects the registered result. |
| `divider` | Multi-cycle FSM | unsigned integer division | Repeatedly subtracts the divisor; exposes quotient, remainder, `done`, and divide-by-zero `error`. |

## Numeric conventions

- Operands are interpreted with `IEEE.NUMERIC_STD` as **unsigned** values.
- Addition and multiplication are widened to 32-bit outputs where applicable.
- Subtraction uses unsigned arithmetic, so a negative mathematical result wraps in the output representation.
- Logical operations occupy the low 16 bits and explicitly clear the high 16 bits.

## Tooling

Each project includes an `.xise` file and a `.prj` source list for Xilinx ISE. Open the project file, set the listed entity as top-level, then run syntax checking and synthesis.

See the README inside each project folder for port-level interfaces, control timing, selector mappings, and operation flow.
