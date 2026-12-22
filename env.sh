# Tool locations. Everything defaults to the name found in PATH; override as needed.
export PDK_ROOT=${PDK_ROOT:-$HOME/IHP-Open-PDK}     # clone at commit e73adb4045731ddec21634146d536380057f6a26
export PY=${PY:-python3}                            # needs: klayout (pip), numpy, docopt, matplotlib
export OPENROAD=${OPENROAD:-openroad} MAGIC=${MAGIC:-magic} NETGEN=${NETGEN:-netgen} YOSYS=${YOSYS:-yosys}
export KLAYOUT_GUI=${KLAYOUT_GUI:-klayout}          # full KLayout >= 0.30.5 (Python + Ruby); also used by run_drc.py/run_lvs.py through PATH
export NGSPICE=${NGSPICE:-ngspice}                  # built with OSDI; compile the models with the PDK's openvaf-compile-va.sh
export LC_ALL=C.UTF-8
