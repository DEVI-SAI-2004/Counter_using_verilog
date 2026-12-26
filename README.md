# 4-bit Counter: RTL, Self-Checking Verification and Synthesis

A 4-bit synchronous counter in Verilog, verified with a self-checking
testbench and synthesized to gates with Yosys. Built with open-source tools
(Icarus Verilog, GTKWave, Yosys).

## Files
- `counter.v` - the design (sync reset, wraps 15 to 0)
- `tb_count.v` - basic testbench that dumps a waveform
- `tb_check.v` - self-checking testbench with a reference model
- `counter_bug.v` - deliberately broken copy (counts by 2) to prove the checker catches bugs
- `results/` - saved outputs of each run
- `counter_netlist.v`, `counter_gates.png` - gate-level result from Yosys

## Results
- Good design: PASS, all checks matched
- Buggy design: FAIL, 29 mismatches detected
- Synthesis: 10 cells (4 flip-flops, 3 XOR, 2 AND, 1 NOT)

## How to run
    iverilog -o sim_check counter.v tb_check.v && vvp sim_check
