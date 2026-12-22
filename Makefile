# CapSense on IHP SG13G2.  First: tools/setup.sh && source ~/capsense-tools/env.sh
SHELL := /bin/bash
PY ?= python3
.PHONY: help tools quick check reproduce characterize clean
help:            ## show this list
	@grep -hE '^[a-z]+:.*##' $(MAKEFILE_LIST) | sed -E 's/:.*## /\t/' | expand -t 16
tools:           ## install the pinned tools and the PDK in ~/capsense-tools (Ubuntu 24.04)
	tools/setup.sh
quick:           ## a few minutes: versions, RTL simulation, one post-layout simulation
	$(PY) scripts/reproduce.py quick
check:           ## DRC, LVS and post-layout simulation of the shipped files, no rebuild
	$(PY) scripts/reproduce.py check
reproduce:       ## rebuild RTL and sizing to GDS, compare with the shipped GDS, then run every check
	$(PY) scripts/reproduce.py reproduce
characterize:    ## hours: full pressure range, 45 PVT corners, mismatch, noise (JSON lines in build/characterization)
	mkdir -p build/characterization; cd sim; for k in range pvt mismatch noise sens; do $(PY) run_characterization.py $$k > ../build/characterization/$$k.jsonl || exit 1; done
clean:
	rm -rf build
