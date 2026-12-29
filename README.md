# Round-Robin Arbitration RTL

## Assignment
Design a 4-request round-robin arbiter in Verilog. It grants one requester at a time and rotates priority after each clocked grant.

## Signals
- `clk`: clock input.
- `reset`: resets priority to requester 0.
- `req[3:0]`: four request inputs.
- `grant[3:0]`: one-hot grant output (only one bit is HIGH at a time).

## Priority rotation
After granting requester 0, requester 1 gets first priority. Then priority moves to requester 2, requester 3, and wraps back to requester 0.

## Project files
- `round_robin_arbiter.v`: RTL design.
- `round_robin_arbiter_tb.v`: testbench; keeps all four requests HIGH and generates a VCD waveform.
- `expected_sequence.md`: expected grant sequence and waveform notes.

## Run with Icarus Verilog
In a terminal opened in this folder:

```bash
iverilog -o round_robin_sim round_robin_arbiter.v round_robin_arbiter_tb.v
vvp round_robin_sim
```

The testbench creates `round_robin_waveform.vcd`. If GTKWave is installed, open it using:

```bash
gtkwave round_robin_waveform.vcd
```

Expected grant sequence with `req=1111`:

`0001 -> 0010 -> 0100 -> 1000 -> 0001 -> ...`
