# 24-bit Pipelined CPU

A custom-designed **24-bit pipelined RISC-style CPU** implemented in Verilog.

This processor was built as an evolution of a previous multi-cycle CPU architecture with the goal of learning:

- Processor architecture
- Instruction pipelining
- Hazard detection
- Data forwarding
- Branch handling
- RTL design in Verilog
- CPU verification and benchmarking

The current design implements a complete 5-stage pipeline, hazard controller, forwarding network, status register, branching support, and memory operations.

---

# Demo

![demo.gif](Media/demo.gif)

---

# Architecture Overview

![architechture.png](/Media/Architecture.png)

## Pipeline Stages

| Stage | Description        |
| ----- | ------------------ |
| IF    | Instruction Fetch  |
| ID    | Instruction Decode |
| EX    | Execute            |
| MEM   | Memory Access      |
| WB    | Write Back         |

---

## Key Features

### Pipelined Architecture

- 5-stage pipeline
- 24-bit instruction format
- Separate program and data memories
- 32-register register file

### Hazard Handling

- ALU result forwarding
- LOAD result forwarding
- Store-data forwarding
- Flag forwarding
- Pipeline flush support
- Automatic NOP insertion (Not needed due to forwarding data paths)

### Branching Support

- JMP
- BEQ
- BNE
- BLT
- BLE
- BGT
- BGE

### Memory Operations

- LOAD
- STORE
- Signed offsets

### Status Register

Stores comparison results used by branch instructions.

---

# CPU Specifications

| Parameter         | Value       |
| ----------------- | ----------- |
| Instruction Width | 24 bits     |
| Data Width        | 16 bits     |
| Address Width     | 16 bits     |
| Registers         | 32          |
| Pipeline Stages   | 5           |
| ISA Style         | Custom RISC |
| RTL Language      | Verilog     |

---

# Instruction Set

## Arithmetic

| Instruction | Description            |
| ----------- | ---------------------- |
| ADD         | Addition               |
| SUB         | Subtraction            |
| ADDI        | Add (signed) Immediate |
| MUL         | Multiply               |
| MULI        | Multiply Immediate     |

---

## Logical

| Instruction | Description |
| ----------- | ----------- |
| AND         | Bitwise AND |
| OR          | Bitwise OR  |
| XOR         | Bitwise XOR |
| NOT         | Bitwise NOT |
| SH          | Shift       |

- In SH instr signed shift value is used to perform both left and right shift operations

---

## Comparison

| Instruction | Description |
| ----------- | ----------- |
| CMP         | Compare     |

---

## Memory Operations

| Instruction | Description  |
| ----------- | ------------ |
| LOAD        | Memory Read  |
| STORE       | Memory Write |

---

## Flow Control

| Instruction | Description                  |
| ----------- | ---------------------------- |
| JMP         | Jump                         |
| BEQ         | Branch Equal                 |
| BNE         | Branch Not Equal             |
| BLT         | Branch Less Than             |
| BLE         | Branch Less Than or Equal    |
| BGT         | Branch Greater Than          |
| BGE         | Branch Greater Than or Equal |

---

## Bubble Instruction

| Instruction | Description  |
| ----------- | ------------ |
| NOP         | No Operation |

---

# ISA Quick Reference

## Arithmetic

```asm
ADD   Rd, Rs1, Rs2
SUB   Rd, Rs1, Rs2

ADDI  Rd, Rs1, Imm
MUL   Rd, Rs1, Rs2
MULI  Rd, Rs1, Imm
```

Examples:

```asm
ADD   R3, R1, R2
SUB   R4, R3, R1
ADDI  R1, R0, 10
MUL   R5, R2, R3
MULI  R6, R5, 4
```

---

## Logical

```asm
AND   Rd, Rs1, Rs2
OR    Rd, Rs1, Rs2
XOR   Rd, Rs1, Rs2
NOT   Rd, Rs1
```

Examples:

```asm
AND   R3, R1, R2
OR    R4, R1, R2
XOR   R5, R1, R2
NOT   R6, R1
```

---

## Shift

```asm
SH    Rd, Rs1, +N
SH    Rd, Rs1, 256 + N (For -N)
```

Examples:

```asm
SH    R3, R1, +2
SH    R4, R1, 256 + 3 (-3)
```

---

## Comparison

```asm
CMP Rs1, Rs2
```

Sets:

```text
EQ
LT
GT
```

flags.

---

## Load

```asm
LOAD Rd, [Rs2]
LOAD Rd, [Rs2 + Imm]
LOAD Rd, [Rs2 - Imm]
```

Examples:

```asm
LOAD R1, [R2]
LOAD R3, [R4 + 5]
LOAD R5, [R6 - 2]
```

---

## Store

```asm
STORE Rs1, [Rs2]
STORE Rs1, [Rs2 + Imm]
STORE Rs1, [Rs2 - Imm]
```

Where:

```text
Rs1 = Data
Rs2 = Address
```

Examples:

```asm
STORE R1, [R2]
STORE R3, [R4 + 1]
STORE R5, [R6 - 3]
```

---

## Jump

```asm
JMP Label
JMP Address
```

Examples:

```asm
JMP LOOP
JMP 100
```

---

## Conditional Branches

```asm
BEQ Label
BNE Label

BLT Label
BLE Label

BGT Label
BGE Label
```

Example:

```asm
CMP R1, R2
BEQ EQUAL
```

---

## Register File

```text
R0  R1  R2  R3
R4  R5  R6  R7
R8  R9  R10 R11
R12 R13 R14 R15
R16 R17 R18 R19
R20 R21 R22 R23
R24 R25 R26 R27
R28 R29 R30 R31
```

---

## Common Programming Patterns

### Load Constant

```asm
ADDI R1, R0, 25
```

### Increment

```asm
ADDI R1, R1, 1
```

### Decrement

```asm
ADDI R1, R1, -1
```

### Loop

```asm
ADDI R1, R0, 0
ADDI R2, R0, 10

LOOP:
CMP  R1, R2
BGE  DONE

ADDI R1, R1, 1
JMP  LOOP

DONE:
```

### Dot Product

```asm
ADDI R7, R0, 0

LOAD R4, R1, 0
LOAD R5, R2, 0

MUL  R6, R4, R5
ADD  R7, R7, R6
```

---

# Instruction Encoding

![ISA.png](/Media/ISA.png)

## Register Format

```text
23-19 : Opcode
18-14 : RD
13-9  : RS1
8-4   : RS2
3-0   : Unused
```

---

## Immediate Format

```text
23-19 : Opcode
18-14 : RD
13-9  : RS1
8-0   : Signed Immediate
```

---

## LOAD Format

```text
23-19 : Opcode
18-14 : RD
13-9  : RS2
8-0   : Signed Immediate
```

Operation:

```text
RD = MEM[RS2 + IMM]
```

---

## STORE Format

```text
23-19 : Opcode
18-14 : RS1
13-9  : RS2
8-0   : Signed Immediate
```

Operation:

```text
MEM[RS2 + IMM] = RS1
```

---

## Branch Format

```text
23-19 : Opcode
18-16 : Unused
15-0  : Label
```

---

# Pipeline Registers

![Pipeline_regs.png](/Media/Pipeline_regs.png)

## IF/ID Register

```text
PC          16 bits
Instruction 24 bits
```

Total = 40 bits

---

## ID/EX Register

Contains:

- Opcode
- PC
- ALU Control
- RD
- RS1
- RS2
- RS1 Value
- RS2 Value
- Immediate / Label

Control Signals:

- RegWrite
- ALUSrc
- MemRead
- MemToReg
- MemWrite
- Branch
- Jump
- PSR Flag Write Enable

Total = 96 bits

---

## EX/MEM Register

Contains:

- Opcode
- RD
- ALU Output
- RS1 Value
- RS1 Register Number

Control Signals:

- RegWrite
- MemRead
- MemToReg
- MemWrite

Total = 40 bits

---

## MEM/WB Register

Contains:

- RD
- MEM Output
- ALU Output

Control Signals:

- RegWrite
- MemToReg

Total = 39 bits

---

# Hazard Controller

The Hazard Controller is responsible for:

## Data Forwarding

- EX → EX forwarding
- WB → EX forwarding
- LOAD result forwarding
- STORE data forwarding

## Flag Forwarding

- ALU → Branch logic
- Status Register → Branch logic

## Pipeline Management

- Hazard detection
- NOP insertion
- Pipeline flushing

---

# Hazard Cases Verified

![Hazard_handling.png](/Media/Hazards_&_solutions.png)

## ALU Dependency

```asm
ADD R1,R2,R3
ADD R4,R1,R5
```

Resolved using forwarding.

---

## Load Dependency

```asm
LOAD R1,[R2]
ADD  R3,R1,R4
```

Resolved using load forwarding.

---

## Store Dependency

```asm
ADD   R1,R2,R3
STORE R1,[R4]
```

Resolved using store forwarding.

---

## Compare + Branch

```asm
CMP R1,R2
BEQ LABEL
```

Resolved using status register forwarding.

---

# Benchmark Results

## Bubble Sort

Clock Period:

```text
10 ns
```

### Previous Multi-Cycle CPU

```text
Execution Time = 13800 ns
```

### Current Pipelined CPU

```text
Execution Time = 4800 ns
```

### Speedup

```text
13800 / 4800 = 2.875x
```

Measured speedup: **2.85× Faster**

---

# Project Structure

```text
24-bit-Pipelined-CPU/
│
├── README.md
│
├── Media/
│   ├── Architecture.png
│   ├── Pipeline_regs.png
│   ├── ISA.png
│   ├── Hazards_&_solutions.png
│   ├── Intention_behind_pipelining.png
│   ├── demo.gif
│   ├── demo.mp4
│   └── palette.png
│
├── RTL_codes/
│   │
│   ├── Design_codes/
│   │   ├── top.v
│   │   ├── prog_counter.v
│   │   ├── prog_mem.v
│   │   ├── if_id_reg.v
│   │   ├── decoder.v
│   │   ├── reg_file.v
│   │   ├── ID_EX_reg.v
│   │   ├── alu.v
│   │   ├── EX_MEM_reg.v
│   │   ├── data_mem.v
│   │   ├── WB_reg.v
│   │   ├── status_reg.v
│   │   ├── store_val_reg.v
│   │   └── hazard_controller.v
│   │
│   └── TB_codes/
│       ├── tb.v
│       ├── Bubble_sort.v
│       ├── dot_product.v
│       └── 2_2_matrix_multiplier.v
│
└── Documentation
    ├── ISA Description
    ├── Pipeline Architecture
    ├── Hazard Handling
    └── Benchmark Results
```

---

# Verification

The CPU has successfully executed:

- Bubble Sort
- Linear Search
- Dot Product
- 2×2 Matrix Multiplication
- Multiplier
- Accumulator

These programs were used to verify:

- Arithmetic operations
- Branching
- Memory accesses
- Hazard handling
- Data forwarding
- Pipeline correctness

---

# Future Work

## Planned Features

### Interrupt System

- Interrupt Vector Table (IVT)
- HALT Instruction
- RETI Instruction
- Interrupt Enable (IE)
- Interrupt Disable (ID)

### GPIO

- Memory-Mapped GPIO Peripheral

### Stack Support

- Dedicated Stack Pointer
- PUSH
- POP
- Function Calls
- Nested Calls

### Branch Prediction

- Predictive branching
- Reduced branch penalties

### Additional Peripherals

- Timers
- Performance Counters
- UART

---

# Current Instruction Count

```text
Arithmetic : 5
Logical    : 5
Comparison : 1
Memory     : 2
Jump       : 1
Branches   : 6
```

Total: **20 Instructions**

---

# Author

**Mandar Sewalkar**

Electronics & Telecommunication Engineering

Verilog RTL • CPU Design • Embedded Systems
