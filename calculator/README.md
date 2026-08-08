# 🧮 HDL Codes — VHDL Calculator

A compact **16-bit combinational calculator** written in VHDL. The selected operation is evaluated immediately—there is no clock, reset, or stored state. ⚡

## ✨ Features

- ➕ Unsigned addition
- ➖ Unsigned subtraction
- ✖️ Unsigned multiplication
- 🔗 Bitwise AND
- 📦 32-bit result bus for arithmetic results
- 🛠️ Xilinx ISE project file included

## 🔌 Interface

| Signal | Width | Direction | Description |
| --- | ---: | --- | --- |
| `A` | 16 bits | Input | First unsigned operand |
| `B` | 16 bits | Input | Second unsigned operand |
| `SEL` | 2 bits | Input | Operation selector |
| `RESULT` | 32 bits | Output | Calculated result |

## 🎛️ Operations

| `SEL` | Operation | Result |
| --- | --- | --- |
| `00` | Addition | `A + B` |
| `01` | Subtraction | `A - B` |
| `10` | Multiplication | `A × B` |
| `11` | Bitwise AND | `A AND B` (zero-extended to 32 bits) |

## 🚀 Open in Xilinx ISE

1. Open `calculator.xise` in Xilinx ISE.
2. Ensure `calculator.vhd` is selected as the top-level module.
3. Run **Check Syntax**, **Synthesize**, then **Implement Design** as needed.

## 📁 Repository contents

- `calculator.vhd` — calculator entity and behavioral architecture
- `calculator.xise` — Xilinx ISE project
- `calculator.prj` — source-file project list

> [!NOTE]
> Arithmetic is unsigned. When `B` is greater than `A`, subtraction wraps around according to the 32-bit unsigned representation.
