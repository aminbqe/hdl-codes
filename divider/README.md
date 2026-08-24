# ➗ Sequential VHDL Divider

A parameterized unsigned divider implemented in VHDL with **repeated subtraction**. The operation progresses over multiple clock cycles and reports when the result is ready. ⏱️

## ✨ Features

- 📐 Configurable operand width (`WIDTH`, default: 8 bits)
- 🕒 Clocked finite-state machine
- ➖ Quotient calculation through repeated subtraction
- 🧩 Separate quotient and remainder outputs
- ✅ `done` handshake output
- ⚠️ Division-by-zero detection through `error`

## 🔌 Interface

| Signal | Width | Direction | Description |
| --- | ---: | --- | --- |
| `clk` | 1 bit | Input | System clock |
| `reset` | 1 bit | Input | Active-high asynchronous reset |
| `start` | 1 bit | Input | Starts a division request |
| `dividend` | `WIDTH` | Input | Unsigned dividend |
| `divisor` | `WIDTH` | Input | Unsigned divisor |
| `quotient` | `WIDTH` | Output | Integer quotient |
| `remainder` | `WIDTH` | Output | Division remainder |
| `done` | 1 bit | Output | High when outputs are valid |
| `error` | 1 bit | Output | High when the divisor is zero |

## 🔄 Operation flow

1. Assert `start` with the dividend and divisor inputs.
2. The divider registers both operands and checks for division by zero.
3. Each clock cycle, it subtracts the divisor from the remaining dividend while possible and increments the quotient.
4. When subtraction can no longer continue, it writes the quotient and remainder outputs and raises `done`.
5. Deassert `start` to return the controller to the idle state.

## 📁 Files

- `divider.vhd` — `Divider_Subtraction` entity and state-machine implementation
- `divider.xise` — Xilinx ISE project
- `divider.prj` — ISE source list

> [!NOTE]
> This architecture favors clarity over speed: for a quotient of `Q`, it requires approximately `Q` subtraction cycles. It is suitable for small operands and instructional FPGA designs.
