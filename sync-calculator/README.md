# ⏱️ Synchronous 16-bit VHDL Calculator

A registered 16-bit ALU written in VHDL. Inputs are evaluated combinationally, then the selected result is captured on the rising edge of `CLK`. ⚡

## ✨ Features

- 🧮 16-bit unsigned operands (`A`, `B`)
- 🕒 Registered 32-bit output
- 🔄 Asynchronous active-high reset
- 🚩 `ZERO` flag for a zero-valued registered result
- 🛠️ Eight arithmetic, logic, and shift operations

## 🔌 Interface

| Signal | Width | Direction | Description |
| --- | ---: | --- | --- |
| `CLK` | 1 bit | Input | Captures the ALU result on its rising edge |
| `RESET` | 1 bit | Input | Active-high asynchronous reset |
| `A` / `B` | 16 bits | Input | Unsigned operands |
| `SEL` | 3 bits | Input | Operation selector |
| `RESULT` | 32 bits | Output | Registered result |
| `ZERO` | 1 bit | Output | High when `RESULT` is zero |

## 🎛️ Operations

| `SEL` | Operation |
| --- | --- |
| `000` | `A + B` |
| `001` | `A - B` |
| `010` | `A × B` |
| `011` | `A AND B` |
| `100` | `A OR B` |
| `101` | `A XOR B` |
| `110` | `A << 1` |
| `111` | `A >> 1` |

## 🚀 Usage

1. Apply `A`, `B`, and `SEL`.
2. Keep `RESET` low.
3. Pulse `CLK`; the selected result appears on `RESULT` after the rising edge.
4. Set `RESET` high at any time to clear `RESULT` and assert `ZERO`.

## 📁 Files

- `sync_calculator.vhd` — `alu16_reg` entity and behavioral architecture.

> [!NOTE]
> All arithmetic uses the `unsigned` type from `IEEE.NUMERIC_STD`; subtraction underflows wrap in the 32-bit unsigned representation.
