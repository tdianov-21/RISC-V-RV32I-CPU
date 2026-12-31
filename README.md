# RISC-V-RV32I-CPU

RV32I RISC-V CPU written in SystemVerilog, targeting the Basys 3 (Artix-7). Single-cycle core first, then a 5-stage pipeline.

## Status
| Module | File | Status |
|---|---|---|
| Program counter | `rtl/pc.sv` | Verified (6 tests) |
| Register file | `rtl/regfile.sv` | Verified (7 tests + 2 mutation tests) |
| ALU | `rtl/alu.sv` | Verified (14 tests incl. signed/unsigned and shift edge cases) |
| Immediate generator | `rtl/immgen.sv` | Verified (I/S/B formats, real encoded instructions) |
| Instruction memory | `rtl/imem.sv` | Verified |
| Data memory | `rtl/dmem.sv` | Verified (5 tests + byte-indexing check) |
| Control unit | `rtl/control.sv` | Verified (all opcodes + unsupported-opcode default) |
| ALU control | `rtl/alu_control.sv` | In progress |
| Single-cycle top | `rtl/cpu.sv` | Not started |
| CPU testbench | `tb/cpu_tb.sv` | Not started |
| 5-stage pipeline | | Planned |

## Supported instructions (first milestone)
`add sub and or xor slt addi lw sw beq`

Next: `jal jalr lui auipc`, remaining branches and ALU-immediate ops.

## Datapath
Classic single-cycle Harvard datapath: PC → instruction memory → register file / immediate generator → ALU → data memory → writeback.

Muxes and their control signals:
- **ALUSrc:** ALU operand B = rs2 or immediate
- **MemtoReg:** writeback = ALU result or data memory
- **PCSrc = Branch & zero:** next PC = PC + 4 or PC + immediate

## Design notes
- **Register file:** 32x32, x0 hardwired to 0 (writes to x0 blocked), asynchronous read, synchronous write, synchronous reset.
- **ALU:** purely combinational, 10 operations, zero flag for branches. `alu_ctrl = {instr[30], funct3}`.
- **Immediate generator:** combinational, sign-extends I/S/B immediates; `imm_src` is 3 bits so U/J formats can be added without port changes.
- **Memories:** 256 x 32-bit words each, byte-addressed (`addr[9:2]` selects the word), asynchronous read. Instruction memory is loaded from a hex file with `$readmemh`.
- **Control:** main decoder on `opcode`; the ALU operation is split into a 2-bit `ALUOp` decoded by a separate ALU-control block. I-type ALU instructions ignore `instr[30]` (it is an immediate bit), except for `srai`.

| alu_ctrl | Op |
|---|---|
| 0000 | ADD |
| 1000 | SUB |
| 0001 | SLL |
| 0010 | SLT |
| 0011 | SLTU |
| 0100 | XOR |
| 0101 | SRL |
| 1101 | SRA |
| 0110 | OR |
| 0111 | AND |

### Control truth table
| Type | Opcode | RegWrite | ALUSrc | MemWrite | MemtoReg | Branch | imm_src | ALUOp |
|---|---|---|---|---|---|---|---|---|
| R-type | 0110011 | 1 | 0 | 0 | 0 | 0 | 000 | 10 |
| I-ALU | 0010011 | 1 | 1 | 0 | 0 | 0 | 000 | 11 |
| Load | 0000011 | 1 | 1 | 0 | 1 | 0 | 000 | 00 |
| Store | 0100011 | 0 | 1 | 1 | 0 | 0 | 001 | 00 |
| Branch | 1100011 | 0 | 0 | 0 | 0 | 1 | 010 | 01 |
| Default | other | 0 | 0 | 0 | 0 | 0 | 000 | 00 |

## Verification
Every module has its own self-checking testbench in `tb/`, and each one is verified before it is integrated.
1. **Test plan first:** list behaviors from the spec, including edge cases and negative tests (e.g. `we = 0` must not write, writes to x0 are ignored, signed vs unsigned compare on `0xFFFFFFFF`).
2. **Expected values worked out by hand** and kept independent of the design (never loaded from the same source as the DUT).
3. **Table-driven or task-based testbenches** that compare with `!==`, so X values are caught, and print a pass/fail summary.
4. **Mutation testing:** after a testbench passes, a bug is deliberately planted in the DUT to confirm that the expected test, and only that test, fails.

## Repo layout
- `rtl/` design sources
- `tb/` self-checking testbenches
- `programs/` test programs (assembly + hex)
- `docs/` diagrams and simulation screenshots

## Tools
Vivado (behavioral simulation and synthesis). Target board: Basys 3.

## Roadmap
1. Finish the single-cycle core and run test programs end-to-end.
2. 5-stage pipeline with forwarding and hazard detection, verified against the single-cycle core as a reference model.
3. Simple SoC with memory-mapped I/O on the Basys 3.
4. Stretch: security-focused review (PMP, privilege modes).