#  Vending Machine — Verilog FSM

A **Finite State Machine (FSM)** implementation of a coin-operated vending machine in Verilog.  
Supports two products, coin-based input, and automatic change calculation.

---

##  Project Structure

```
project_1.srcs/
├── sim_1/new/
│   └── testbench.v          # Simulation testbench
└── sources_1/new/
    └── vending_machine.v    # RTL source
```

---

##  Module — `vending_machine`

### Ports

| Port | Direction | Width | Description |
|------|-----------|-------|-------------|
| `clk` | Input | 1-bit | Clock signal |
| `rst` | Input | 1-bit | Active-high synchronous reset |
| `in` | Input | 2-bit | Coin input — `01` = ₹5, `10` = ₹10 |
| `sel` | Input | 1-bit | Product select — `0` = Product A, `1` = Product B |
| `out` | Output | 1-bit | Goes high when item is dispensed |
| `change` | Output | 8-bit | Change returned to the user (in rupees) |

### Parameters

| Parameter | Value | Description |
|-----------|-------|-------------|
| `PROD_A` | `10` | Price of Product A (₹10) |
| `PROD_B` | `15` | Price of Product B (₹15) |

---

##  FSM Design

### States

| State | Encoding | Description |
|-------|----------|-------------|
| `s0` | `2'b00` | **IDLE** — Waiting for the first coin |
| `s1` | `2'b01` | **ACCEPT** — Accumulating balance |
| `s2` | `2'b10` | **DISPENSE** — Output item and return change |

### State Transition Table

| Current State | Condition | Next State |
|---------------|-----------|------------|
| `s0` (IDLE) | `in == 2'b00` | `s0` |
| `s0` (IDLE) | `in != 2'b00` | `s1` |
| `s1` (ACCEPT) | `balance + coin < price` | `s1` |
| `s1` (ACCEPT) | `balance + coin >= price` | `s2` |
| `s2` (DISPENSE) | always | `s0` |

---

##  Coin Encoding

| `in` value | Meaning |
|------------|---------|
| `2'b00` | No coin inserted |
| `2'b01` | ₹5 coin |
| `2'b10` | ₹10 coin |

---

##  Testbench — `vending_machine_tb`

Clock period: **10 ns** (`always #5 clk = ~clk`)

Four test scenarios are covered:

| # | `sel` | Coins Inserted | Product Price | Expected Output |
|---|-------|----------------|---------------|-----------------|
| 1 | `0` (A) | ₹5 + ₹5 | ₹10 | `out = 1`, `change = 0` |
| 2 | `0` (A) | ₹10 + ₹5 | ₹10 | `out = 1`, `change = 5` |
| 3 | `1` (B) | ₹10 + ₹5 | ₹15 | `out = 1`, `change = 0` |
| 4 | `1` (B) | ₹10 + ₹10 | ₹15 | `out = 1`, `change = 5` |

---

##  Running Simulation in Vivado

1. Open the project in **Vivado**
2. Set `vending_machine_tb` as the active simulation source
3. Click **Run Behavioral Simulation**
4. In the waveform viewer, verify:
   - `out` pulses high when sufficient balance is reached
   - `change` holds the correct rupee value on the same cycle

---

##  Known Limitations

- **No refund or timeout** — if the user stops inserting coins mid-transaction, accumulated balance is stuck until reset
- **Single coin per cycle** — coin inputs are assumed stable for at least one full clock cycle
- **Change edge case** — change is computed using the coin presented at the dispense cycle plus stored balance; works for all tested cases but may be unexpected for untested input sequences