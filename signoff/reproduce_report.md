# make reproduce: 21 of 21 checks passed

2026-12-22 18:08, 24 min so far

| Check | Claim | Result | |
|---|---|---|---|
| Tools found | all | all | PASS |
| PDK commit | e73adb404573 | e73adb404573 | PASS |
| RTL simulation | 0 errors | 0 | PASS |
| Digital place and route, violations | 0 | 0 | PASS |
| Routed gates against RTL (Yosys, induction) | proven | proven | PASS |
| Gate-level simulation | 0 errors | 0 errors | PASS |
| Core and chip routing, violations | 0 and 0 | 0 and 0 | PASS |
| Core LVS (Netgen on the Magic extraction) | match | match | PASS |
| Core DRC (Magic) | 0 | 0 | PASS |
| Core LVS (KLayout, IHP deck) | match | PASS | PASS |
| Core DRC (KLayout, IHP deck) | 0 | 0 | PASS |
| Rebuilt chip GDS against the shipped GDS | 0 differences | 0 | PASS |
| Chip LVS on the final GDS (KLayout, IHP deck) | match | PASS | PASS |
| Chip DRC, density + antenna (KLayout, IHP deck) | 0 | 0 | PASS |
| Post-layout output at 30 kPa | -578 ± 1 mV | -578.1 mV | PASS |
| Post-layout output at 95 kPa | 55.5 ± 1 mV | 55.45 mV | PASS |
| Post-layout output at 105 kPa | 178.7 ± 1 mV | 178.7 mV | PASS |
| Post-layout output at 120 kPa | 382 ± 1 mV | 382 mV | PASS |
| Post-layout slope, 95 to 105 kPa | 12.32 ± 0.06 mV/kPa | 12.32 mV/kPa | PASS |
| Peak on the drive plate TXP, settled | 3.36 ± 0.05 V | 3.359 V | PASS |
| Peak on TXP in the first frames (open item 1) | 4.31 ± 0.1 V | 4.311 V | PASS |
