v {xschem version=3.4.4 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
T {CapSense IHP SG13G2 - frontend} 0 -360 0 0 0.8 0.8 {}
C {devices/iopin.sym} 0 -300 0 0 {name=p0 lab=OUTN}
C {devices/iopin.sym} 0 -280 0 0 {name=p1 lab=OUTP}
C {devices/iopin.sym} 0 -260 0 0 {name=p2 lab=PHI1}
C {devices/iopin.sym} 0 -240 0 0 {name=p3 lab=PHI1B}
C {devices/iopin.sym} 0 -220 0 0 {name=p4 lab=PHI2}
C {devices/iopin.sym} 0 -200 0 0 {name=p5 lab=PHI2B}
C {devices/iopin.sym} 0 -180 0 0 {name=p6 lab=PHIT}
C {devices/iopin.sym} 0 -160 0 0 {name=p7 lab=PHITB}
C {devices/iopin.sym} 0 -140 0 0 {name=p8 lab=SENSN}
C {devices/iopin.sym} 0 -120 0 0 {name=p9 lab=SENSP}
C {devices/iopin.sym} 0 -100 0 0 {name=p10 lab=SUMN}
C {devices/iopin.sym} 0 -80 0 0 {name=p11 lab=SUMP}
C {devices/iopin.sym} 220 -300 0 0 {name=p12 lab=VDD}
C {devices/iopin.sym} 220 -280 0 0 {name=p13 lab=VREF}
C {devices/iopin.sym} 220 -260 0 0 {name=p14 lab=VSS}
C {sg13g2_pr/sg13_hv_nmos.sym} 0 0 0 0 {name=MS1Pn
l=0.45u
w=2.5u
ng=1
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 20 -30 0 1 {name=l0 sig_type=std_logic lab=SENSP}
C {devices/lab_pin.sym} -20 0 0 0 {name=l1 sig_type=std_logic lab=PHI2}
C {devices/lab_pin.sym} 20 30 0 1 {name=l2 sig_type=std_logic lab=TXP}
C {devices/lab_pin.sym} 20 0 0 1 {name=l3 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_pmos.sym} 220 0 0 0 {name=MS1Pp
l=0.4u
w=5u
ng=1
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 240 -30 0 1 {name=l4 sig_type=std_logic lab=TXP}
C {devices/lab_pin.sym} 200 0 0 0 {name=l5 sig_type=std_logic lab=PHI2B}
C {devices/lab_pin.sym} 240 30 0 1 {name=l6 sig_type=std_logic lab=SENSP}
C {devices/lab_pin.sym} 240 0 0 1 {name=l7 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_nmos.sym} 440 0 0 0 {name=MS2Pn
l=0.45u
w=5u
ng=1
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 460 -30 0 1 {name=l8 sig_type=std_logic lab=SENSP}
C {devices/lab_pin.sym} 420 0 0 0 {name=l9 sig_type=std_logic lab=PHI1}
C {devices/lab_pin.sym} 460 30 0 1 {name=l10 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 460 0 0 1 {name=l11 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_pmos.sym} 660 0 0 0 {name=MS2Pp
l=0.4u
w=10u
ng=2
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 680 -30 0 1 {name=l12 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 640 0 0 0 {name=l13 sig_type=std_logic lab=PHI1B}
C {devices/lab_pin.sym} 680 30 0 1 {name=l14 sig_type=std_logic lab=SENSP}
C {devices/lab_pin.sym} 680 0 0 1 {name=l15 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_nmos.sym} 880 0 0 0 {name=MS3Pn
l=0.45u
w=5u
ng=1
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 900 -30 0 1 {name=l16 sig_type=std_logic lab=TXP}
C {devices/lab_pin.sym} 860 0 0 0 {name=l17 sig_type=std_logic lab=PHI1}
C {devices/lab_pin.sym} 900 30 0 1 {name=l18 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 900 0 0 1 {name=l19 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_pmos.sym} 1100 0 0 0 {name=MS3Pp
l=0.4u
w=3u
ng=1
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1120 -30 0 1 {name=l20 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 1080 0 0 0 {name=l21 sig_type=std_logic lab=PHI1B}
C {devices/lab_pin.sym} 1120 30 0 1 {name=l22 sig_type=std_logic lab=TXP}
C {devices/lab_pin.sym} 1120 0 0 1 {name=l23 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_nmos.sym} 1320 0 0 0 {name=MS4Pn
l=0.45u
w=5u
ng=1
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1340 -30 0 1 {name=l24 sig_type=std_logic lab=RXP}
C {devices/lab_pin.sym} 1300 0 0 0 {name=l25 sig_type=std_logic lab=PHI1}
C {devices/lab_pin.sym} 1340 30 0 1 {name=l26 sig_type=std_logic lab=VREF}
C {devices/lab_pin.sym} 1340 0 0 1 {name=l27 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_pmos.sym} 1540 0 0 0 {name=MS4Pp
l=0.4u
w=5u
ng=1
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1560 -30 0 1 {name=l28 sig_type=std_logic lab=VREF}
C {devices/lab_pin.sym} 1520 0 0 0 {name=l29 sig_type=std_logic lab=PHI1B}
C {devices/lab_pin.sym} 1560 30 0 1 {name=l30 sig_type=std_logic lab=RXP}
C {devices/lab_pin.sym} 1560 0 0 1 {name=l31 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_nmos.sym} 1760 0 0 0 {name=MS5Pn
l=0.45u
w=5u
ng=1
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1780 -30 0 1 {name=l32 sig_type=std_logic lab=RXP}
C {devices/lab_pin.sym} 1740 0 0 0 {name=l33 sig_type=std_logic lab=PHIT}
C {devices/lab_pin.sym} 1780 30 0 1 {name=l34 sig_type=std_logic lab=SUMP}
C {devices/lab_pin.sym} 1780 0 0 1 {name=l35 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_pmos.sym} 1980 0 0 0 {name=MS5Pp
l=0.4u
w=10u
ng=2
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 2000 -30 0 1 {name=l36 sig_type=std_logic lab=SUMP}
C {devices/lab_pin.sym} 1960 0 0 0 {name=l37 sig_type=std_logic lab=PHITB}
C {devices/lab_pin.sym} 2000 30 0 1 {name=l38 sig_type=std_logic lab=RXP}
C {devices/lab_pin.sym} 2000 0 0 1 {name=l39 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_nmos.sym} 0 160 0 0 {name=MS6Pn
l=0.45u
w=5u
ng=1
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 20 130 0 1 {name=l40 sig_type=std_logic lab=SUMP}
C {devices/lab_pin.sym} -20 160 0 0 {name=l41 sig_type=std_logic lab=PHI1}
C {devices/lab_pin.sym} 20 190 0 1 {name=l42 sig_type=std_logic lab=OUTP}
C {devices/lab_pin.sym} 20 160 0 1 {name=l43 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_pmos.sym} 220 160 0 0 {name=MS6Pp
l=0.4u
w=10u
ng=2
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 240 130 0 1 {name=l44 sig_type=std_logic lab=OUTP}
C {devices/lab_pin.sym} 200 160 0 0 {name=l45 sig_type=std_logic lab=PHI1B}
C {devices/lab_pin.sym} 240 190 0 1 {name=l46 sig_type=std_logic lab=SUMP}
C {devices/lab_pin.sym} 240 160 0 1 {name=l47 sig_type=std_logic lab=VDD}
C {sg13g2_pr/cap_cmim.sym} 440 160 0 0 {name=CSP
model=cap_cmim
w=28.87e-6
l=28.87e-6
m=8
mm_ok=0
spiceprefix=X}
C {devices/lab_pin.sym} 440 130 0 1 {name=l48 sig_type=std_logic lab=RXP}
C {devices/lab_pin.sym} 440 190 0 1 {name=l49 sig_type=std_logic lab=TXP}
C {sg13g2_pr/cap_cmim.sym} 660 160 0 0 {name=CFBP
model=cap_cmim
w=27.89e-6
l=27.89e-6
m=3
mm_ok=0
spiceprefix=X}
C {devices/lab_pin.sym} 660 130 0 1 {name=l50 sig_type=std_logic lab=SUMP}
C {devices/lab_pin.sym} 660 190 0 1 {name=l51 sig_type=std_logic lab=OUTP}
C {sg13g2_pr/cap_cmim.sym} 880 160 0 0 {name=CLDP
model=cap_cmim
w=29.72e-6
l=29.72e-6
m=4
mm_ok=0
spiceprefix=X}
C {devices/lab_pin.sym} 880 130 0 1 {name=l52 sig_type=std_logic lab=OUTP}
C {devices/lab_pin.sym} 880 190 0 1 {name=l53 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_nmos.sym} 1100 160 0 0 {name=MS1Nn
l=0.45u
w=2.5u
ng=1
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1120 130 0 1 {name=l54 sig_type=std_logic lab=SENSN}
C {devices/lab_pin.sym} 1080 160 0 0 {name=l55 sig_type=std_logic lab=PHI2}
C {devices/lab_pin.sym} 1120 190 0 1 {name=l56 sig_type=std_logic lab=TXN}
C {devices/lab_pin.sym} 1120 160 0 1 {name=l57 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_pmos.sym} 1320 160 0 0 {name=MS1Np
l=0.4u
w=5u
ng=1
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1340 130 0 1 {name=l58 sig_type=std_logic lab=TXN}
C {devices/lab_pin.sym} 1300 160 0 0 {name=l59 sig_type=std_logic lab=PHI2B}
C {devices/lab_pin.sym} 1340 190 0 1 {name=l60 sig_type=std_logic lab=SENSN}
C {devices/lab_pin.sym} 1340 160 0 1 {name=l61 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_nmos.sym} 1540 160 0 0 {name=MS2Nn
l=0.45u
w=5u
ng=1
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1560 130 0 1 {name=l62 sig_type=std_logic lab=SENSN}
C {devices/lab_pin.sym} 1520 160 0 0 {name=l63 sig_type=std_logic lab=PHI1}
C {devices/lab_pin.sym} 1560 190 0 1 {name=l64 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 1560 160 0 1 {name=l65 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_pmos.sym} 1760 160 0 0 {name=MS2Np
l=0.4u
w=10u
ng=2
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1780 130 0 1 {name=l66 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 1740 160 0 0 {name=l67 sig_type=std_logic lab=PHI1B}
C {devices/lab_pin.sym} 1780 190 0 1 {name=l68 sig_type=std_logic lab=SENSN}
C {devices/lab_pin.sym} 1780 160 0 1 {name=l69 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_nmos.sym} 1980 160 0 0 {name=MS3Nn
l=0.45u
w=5u
ng=1
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 2000 130 0 1 {name=l70 sig_type=std_logic lab=TXN}
C {devices/lab_pin.sym} 1960 160 0 0 {name=l71 sig_type=std_logic lab=PHI1}
C {devices/lab_pin.sym} 2000 190 0 1 {name=l72 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 2000 160 0 1 {name=l73 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_pmos.sym} 0 320 0 0 {name=MS3Np
l=0.4u
w=3u
ng=1
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 20 290 0 1 {name=l74 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} -20 320 0 0 {name=l75 sig_type=std_logic lab=PHI1B}
C {devices/lab_pin.sym} 20 350 0 1 {name=l76 sig_type=std_logic lab=TXN}
C {devices/lab_pin.sym} 20 320 0 1 {name=l77 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_nmos.sym} 220 320 0 0 {name=MS4Nn
l=0.45u
w=5u
ng=1
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 240 290 0 1 {name=l78 sig_type=std_logic lab=RXN}
C {devices/lab_pin.sym} 200 320 0 0 {name=l79 sig_type=std_logic lab=PHI1}
C {devices/lab_pin.sym} 240 350 0 1 {name=l80 sig_type=std_logic lab=VREF}
C {devices/lab_pin.sym} 240 320 0 1 {name=l81 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_pmos.sym} 440 320 0 0 {name=MS4Np
l=0.4u
w=5u
ng=1
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 460 290 0 1 {name=l82 sig_type=std_logic lab=VREF}
C {devices/lab_pin.sym} 420 320 0 0 {name=l83 sig_type=std_logic lab=PHI1B}
C {devices/lab_pin.sym} 460 350 0 1 {name=l84 sig_type=std_logic lab=RXN}
C {devices/lab_pin.sym} 460 320 0 1 {name=l85 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_nmos.sym} 660 320 0 0 {name=MS5Nn
l=0.45u
w=5u
ng=1
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 680 290 0 1 {name=l86 sig_type=std_logic lab=RXN}
C {devices/lab_pin.sym} 640 320 0 0 {name=l87 sig_type=std_logic lab=PHIT}
C {devices/lab_pin.sym} 680 350 0 1 {name=l88 sig_type=std_logic lab=SUMN}
C {devices/lab_pin.sym} 680 320 0 1 {name=l89 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_pmos.sym} 880 320 0 0 {name=MS5Np
l=0.4u
w=10u
ng=2
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 900 290 0 1 {name=l90 sig_type=std_logic lab=SUMN}
C {devices/lab_pin.sym} 860 320 0 0 {name=l91 sig_type=std_logic lab=PHITB}
C {devices/lab_pin.sym} 900 350 0 1 {name=l92 sig_type=std_logic lab=RXN}
C {devices/lab_pin.sym} 900 320 0 1 {name=l93 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_nmos.sym} 1100 320 0 0 {name=MS6Nn
l=0.45u
w=5u
ng=1
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1120 290 0 1 {name=l94 sig_type=std_logic lab=SUMN}
C {devices/lab_pin.sym} 1080 320 0 0 {name=l95 sig_type=std_logic lab=PHI1}
C {devices/lab_pin.sym} 1120 350 0 1 {name=l96 sig_type=std_logic lab=OUTN}
C {devices/lab_pin.sym} 1120 320 0 1 {name=l97 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_pmos.sym} 1320 320 0 0 {name=MS6Np
l=0.4u
w=10u
ng=2
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1340 290 0 1 {name=l98 sig_type=std_logic lab=OUTN}
C {devices/lab_pin.sym} 1300 320 0 0 {name=l99 sig_type=std_logic lab=PHI1B}
C {devices/lab_pin.sym} 1340 350 0 1 {name=l100 sig_type=std_logic lab=SUMN}
C {devices/lab_pin.sym} 1340 320 0 1 {name=l101 sig_type=std_logic lab=VDD}
C {sg13g2_pr/cap_cmim.sym} 1540 320 0 0 {name=CSN
model=cap_cmim
w=28.87e-6
l=28.87e-6
m=8
mm_ok=0
spiceprefix=X}
C {devices/lab_pin.sym} 1540 290 0 1 {name=l102 sig_type=std_logic lab=RXN}
C {devices/lab_pin.sym} 1540 350 0 1 {name=l103 sig_type=std_logic lab=TXN}
C {sg13g2_pr/cap_cmim.sym} 1760 320 0 0 {name=CFBN
model=cap_cmim
w=27.89e-6
l=27.89e-6
m=3
mm_ok=0
spiceprefix=X}
C {devices/lab_pin.sym} 1760 290 0 1 {name=l104 sig_type=std_logic lab=SUMN}
C {devices/lab_pin.sym} 1760 350 0 1 {name=l105 sig_type=std_logic lab=OUTN}
C {sg13g2_pr/cap_cmim.sym} 1980 320 0 0 {name=CLDN
model=cap_cmim
w=29.72e-6
l=29.72e-6
m=4
mm_ok=0
spiceprefix=X}
C {devices/lab_pin.sym} 1980 290 0 1 {name=l106 sig_type=std_logic lab=OUTN}
C {devices/lab_pin.sym} 1980 350 0 1 {name=l107 sig_type=std_logic lab=VSS}
