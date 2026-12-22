"""Give the bit-blasted post-route netlist the RTL port list (for simulation and equivalence)."""
import re, pathlib
B = pathlib.Path(__file__).resolve().parent/"out"
g = re.sub(r"module capsense_digital\b", "module capsense_digital_gate", (B/"capsense_digital.nl.v").read_text())
s = "phi1 phi1b phit phitb phi2 phi2b cm_sample cm_sampleb sample_valid".split()
w = "module capsense_digital(input clk_1mhz,rst_n,input [7:0] trim_in,output "+",".join(s)+",output [7:0] trim,trimb);\ncapsense_digital_gate g(.clk_1mhz(clk_1mhz),.rst_n(rst_n)," + ",".join(f".{x}({x})" for x in s) + ",\n" + ",\n".join(f".\\{b}[{i}] ({b}[{i}])" for b in ("trim","trimb","trim_in") for i in range(8)) + ");\nendmodule\n"
(B/"gate_wrapped.v").write_text(g+w)
