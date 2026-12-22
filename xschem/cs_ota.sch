v {xschem version=3.4.4 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
T {CapSense IHP SG13G2 - ota} 0 -360 0 0 0.8 0.8 {}
C {devices/iopin.sym} 0 -300 0 0 {name=p0 lab=BIAS}
C {devices/iopin.sym} 0 -280 0 0 {name=p1 lab=OUTN}
C {devices/iopin.sym} 0 -260 0 0 {name=p2 lab=OUTP}
C {devices/iopin.sym} 0 -240 0 0 {name=p3 lab=SUMN}
C {devices/iopin.sym} 0 -220 0 0 {name=p4 lab=SUMP}
C {devices/iopin.sym} 0 -200 0 0 {name=p5 lab=VBN}
C {devices/iopin.sym} 0 -180 0 0 {name=p6 lab=VBP}
C {devices/iopin.sym} 0 -160 0 0 {name=p7 lab=VDD}
C {devices/iopin.sym} 0 -140 0 0 {name=p8 lab=VREF}
C {devices/iopin.sym} 0 -120 0 0 {name=p9 lab=VSS}
C {sg13g2_pr/sg13_hv_nmos.sym} 0 0 0 0 {name=MMBIAS
l=1.6u
w=10u
ng=2
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 20 -30 0 1 {name=l0 sig_type=std_logic lab=BIAS}
C {devices/lab_pin.sym} -20 0 0 0 {name=l1 sig_type=std_logic lab=BIAS}
C {devices/lab_pin.sym} 20 30 0 1 {name=l2 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 20 0 0 1 {name=l3 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_nmos.sym} 220 0 0 0 {name=MMTAIL
l=1.6u
w=40u
ng=8
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 240 -30 0 1 {name=l4 sig_type=std_logic lab=TAIL}
C {devices/lab_pin.sym} 200 0 0 0 {name=l5 sig_type=std_logic lab=BIAS}
C {devices/lab_pin.sym} 240 30 0 1 {name=l6 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 240 0 0 1 {name=l7 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_nmos.sym} 440 0 0 0 {name=MMINPa
l=1.2u
w=5u
ng=1
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 460 -30 0 1 {name=l8 sig_type=std_logic lab=XP}
C {devices/lab_pin.sym} 420 0 0 0 {name=l9 sig_type=std_logic lab=SUMP}
C {devices/lab_pin.sym} 460 30 0 1 {name=l10 sig_type=std_logic lab=TAIL}
C {devices/lab_pin.sym} 460 0 0 1 {name=l11 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_nmos.sym} 660 0 0 0 {name=MMNCPa
l=1.2u
w=10u
ng=2
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 680 -30 0 1 {name=l12 sig_type=std_logic lab=OUTP}
C {devices/lab_pin.sym} 640 0 0 0 {name=l13 sig_type=std_logic lab=VBN}
C {devices/lab_pin.sym} 680 30 0 1 {name=l14 sig_type=std_logic lab=XP}
C {devices/lab_pin.sym} 680 0 0 1 {name=l15 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_pmos.sym} 880 0 0 0 {name=MMPLPa
l=1.6u
w=10u
ng=2
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 900 -30 0 1 {name=l16 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 860 0 0 0 {name=l17 sig_type=std_logic lab=PC}
C {devices/lab_pin.sym} 900 30 0 1 {name=l18 sig_type=std_logic lab=YP}
C {devices/lab_pin.sym} 900 0 0 1 {name=l19 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_pmos.sym} 1100 0 0 0 {name=MMPCPa
l=1.2u
w=15u
ng=3
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1120 -30 0 1 {name=l20 sig_type=std_logic lab=YP}
C {devices/lab_pin.sym} 1080 0 0 0 {name=l21 sig_type=std_logic lab=VBP}
C {devices/lab_pin.sym} 1120 30 0 1 {name=l22 sig_type=std_logic lab=OUTP}
C {devices/lab_pin.sym} 1120 0 0 1 {name=l23 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_nmos.sym} 1320 0 0 0 {name=MMINPb
l=1.2u
w=5u
ng=1
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1340 -30 0 1 {name=l24 sig_type=std_logic lab=XP}
C {devices/lab_pin.sym} 1300 0 0 0 {name=l25 sig_type=std_logic lab=SUMP}
C {devices/lab_pin.sym} 1340 30 0 1 {name=l26 sig_type=std_logic lab=TAIL}
C {devices/lab_pin.sym} 1340 0 0 1 {name=l27 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_nmos.sym} 1540 0 0 0 {name=MMNCPb
l=1.2u
w=10u
ng=2
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1560 -30 0 1 {name=l28 sig_type=std_logic lab=OUTP}
C {devices/lab_pin.sym} 1520 0 0 0 {name=l29 sig_type=std_logic lab=VBN}
C {devices/lab_pin.sym} 1560 30 0 1 {name=l30 sig_type=std_logic lab=XP}
C {devices/lab_pin.sym} 1560 0 0 1 {name=l31 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_pmos.sym} 1760 0 0 0 {name=MMPLPb
l=1.6u
w=10u
ng=2
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1780 -30 0 1 {name=l32 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 1740 0 0 0 {name=l33 sig_type=std_logic lab=PC}
C {devices/lab_pin.sym} 1780 30 0 1 {name=l34 sig_type=std_logic lab=YP}
C {devices/lab_pin.sym} 1780 0 0 1 {name=l35 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_pmos.sym} 1980 0 0 0 {name=MMPCPb
l=1.2u
w=15u
ng=3
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 2000 -30 0 1 {name=l36 sig_type=std_logic lab=YP}
C {devices/lab_pin.sym} 1960 0 0 0 {name=l37 sig_type=std_logic lab=VBP}
C {devices/lab_pin.sym} 2000 30 0 1 {name=l38 sig_type=std_logic lab=OUTP}
C {devices/lab_pin.sym} 2000 0 0 1 {name=l39 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_nmos.sym} 0 160 0 0 {name=MMSFP
l=0.8u
w=20u
ng=4
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 20 130 0 1 {name=l40 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} -20 160 0 0 {name=l41 sig_type=std_logic lab=OUTP}
C {devices/lab_pin.sym} 20 190 0 1 {name=l42 sig_type=std_logic lab=FP}
C {devices/lab_pin.sym} 20 160 0 1 {name=l43 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_nmos.sym} 220 160 0 0 {name=MMSSP
l=1.6u
w=10u
ng=2
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 240 130 0 1 {name=l44 sig_type=std_logic lab=FP}
C {devices/lab_pin.sym} 200 160 0 0 {name=l45 sig_type=std_logic lab=BIAS}
C {devices/lab_pin.sym} 240 190 0 1 {name=l46 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 240 160 0 1 {name=l47 sig_type=std_logic lab=VSS}
C {sg13g2_pr/rhigh.sym} 440 160 0 0 {name=RSNP_0
w=1e-6
l=36.76e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 440 130 0 1 {name=l48 sig_type=std_logic lab=FP}
C {devices/lab_pin.sym} 440 190 0 1 {name=l49 sig_type=std_logic lab=RSNP_1}
C {sg13g2_pr/rhigh.sym} 660 160 0 0 {name=RSNP_1
w=1e-6
l=36.76e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 660 130 0 1 {name=l50 sig_type=std_logic lab=RSNP_1}
C {devices/lab_pin.sym} 660 190 0 1 {name=l51 sig_type=std_logic lab=RSNP_2}
C {sg13g2_pr/rhigh.sym} 880 160 0 0 {name=RSNP_2
w=1e-6
l=36.76e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 880 130 0 1 {name=l52 sig_type=std_logic lab=RSNP_2}
C {devices/lab_pin.sym} 880 190 0 1 {name=l53 sig_type=std_logic lab=SENSE}
C {sg13g2_pr/cap_cmim.sym} 1100 160 0 0 {name=CCP
model=cap_cmim
w=27.39e-6
l=27.39e-6
m=4
mm_ok=0
spiceprefix=X}
C {devices/lab_pin.sym} 1100 130 0 1 {name=l54 sig_type=std_logic lab=OUTP}
C {devices/lab_pin.sym} 1100 190 0 1 {name=l55 sig_type=std_logic lab=PC}
C {sg13g2_pr/sg13_hv_nmos.sym} 1320 160 0 0 {name=MMINNa
l=1.2u
w=5u
ng=1
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1340 130 0 1 {name=l56 sig_type=std_logic lab=XN}
C {devices/lab_pin.sym} 1300 160 0 0 {name=l57 sig_type=std_logic lab=SUMN}
C {devices/lab_pin.sym} 1340 190 0 1 {name=l58 sig_type=std_logic lab=TAIL}
C {devices/lab_pin.sym} 1340 160 0 1 {name=l59 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_nmos.sym} 1540 160 0 0 {name=MMNCNa
l=1.2u
w=10u
ng=2
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1560 130 0 1 {name=l60 sig_type=std_logic lab=OUTN}
C {devices/lab_pin.sym} 1520 160 0 0 {name=l61 sig_type=std_logic lab=VBN}
C {devices/lab_pin.sym} 1560 190 0 1 {name=l62 sig_type=std_logic lab=XN}
C {devices/lab_pin.sym} 1560 160 0 1 {name=l63 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_pmos.sym} 1760 160 0 0 {name=MMPLNa
l=1.6u
w=10u
ng=2
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1780 130 0 1 {name=l64 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 1740 160 0 0 {name=l65 sig_type=std_logic lab=PC}
C {devices/lab_pin.sym} 1780 190 0 1 {name=l66 sig_type=std_logic lab=YN}
C {devices/lab_pin.sym} 1780 160 0 1 {name=l67 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_pmos.sym} 1980 160 0 0 {name=MMPCNa
l=1.2u
w=15u
ng=3
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 2000 130 0 1 {name=l68 sig_type=std_logic lab=YN}
C {devices/lab_pin.sym} 1960 160 0 0 {name=l69 sig_type=std_logic lab=VBP}
C {devices/lab_pin.sym} 2000 190 0 1 {name=l70 sig_type=std_logic lab=OUTN}
C {devices/lab_pin.sym} 2000 160 0 1 {name=l71 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_nmos.sym} 0 320 0 0 {name=MMINNb
l=1.2u
w=5u
ng=1
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 20 290 0 1 {name=l72 sig_type=std_logic lab=XN}
C {devices/lab_pin.sym} -20 320 0 0 {name=l73 sig_type=std_logic lab=SUMN}
C {devices/lab_pin.sym} 20 350 0 1 {name=l74 sig_type=std_logic lab=TAIL}
C {devices/lab_pin.sym} 20 320 0 1 {name=l75 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_nmos.sym} 220 320 0 0 {name=MMNCNb
l=1.2u
w=10u
ng=2
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 240 290 0 1 {name=l76 sig_type=std_logic lab=OUTN}
C {devices/lab_pin.sym} 200 320 0 0 {name=l77 sig_type=std_logic lab=VBN}
C {devices/lab_pin.sym} 240 350 0 1 {name=l78 sig_type=std_logic lab=XN}
C {devices/lab_pin.sym} 240 320 0 1 {name=l79 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_pmos.sym} 440 320 0 0 {name=MMPLNb
l=1.6u
w=10u
ng=2
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 460 290 0 1 {name=l80 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 420 320 0 0 {name=l81 sig_type=std_logic lab=PC}
C {devices/lab_pin.sym} 460 350 0 1 {name=l82 sig_type=std_logic lab=YN}
C {devices/lab_pin.sym} 460 320 0 1 {name=l83 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_pmos.sym} 660 320 0 0 {name=MMPCNb
l=1.2u
w=15u
ng=3
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 680 290 0 1 {name=l84 sig_type=std_logic lab=YN}
C {devices/lab_pin.sym} 640 320 0 0 {name=l85 sig_type=std_logic lab=VBP}
C {devices/lab_pin.sym} 680 350 0 1 {name=l86 sig_type=std_logic lab=OUTN}
C {devices/lab_pin.sym} 680 320 0 1 {name=l87 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_nmos.sym} 880 320 0 0 {name=MMSFN
l=0.8u
w=20u
ng=4
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 900 290 0 1 {name=l88 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 860 320 0 0 {name=l89 sig_type=std_logic lab=OUTN}
C {devices/lab_pin.sym} 900 350 0 1 {name=l90 sig_type=std_logic lab=FN}
C {devices/lab_pin.sym} 900 320 0 1 {name=l91 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_nmos.sym} 1100 320 0 0 {name=MMSSN
l=1.6u
w=10u
ng=2
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1120 290 0 1 {name=l92 sig_type=std_logic lab=FN}
C {devices/lab_pin.sym} 1080 320 0 0 {name=l93 sig_type=std_logic lab=BIAS}
C {devices/lab_pin.sym} 1120 350 0 1 {name=l94 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 1120 320 0 1 {name=l95 sig_type=std_logic lab=VSS}
C {sg13g2_pr/rhigh.sym} 1320 320 0 0 {name=RSNN_0
w=1e-6
l=36.76e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 1320 290 0 1 {name=l96 sig_type=std_logic lab=FN}
C {devices/lab_pin.sym} 1320 350 0 1 {name=l97 sig_type=std_logic lab=RSNN_1}
C {sg13g2_pr/rhigh.sym} 1540 320 0 0 {name=RSNN_1
w=1e-6
l=36.76e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 1540 290 0 1 {name=l98 sig_type=std_logic lab=RSNN_1}
C {devices/lab_pin.sym} 1540 350 0 1 {name=l99 sig_type=std_logic lab=RSNN_2}
C {sg13g2_pr/rhigh.sym} 1760 320 0 0 {name=RSNN_2
w=1e-6
l=36.76e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 1760 290 0 1 {name=l100 sig_type=std_logic lab=RSNN_2}
C {devices/lab_pin.sym} 1760 350 0 1 {name=l101 sig_type=std_logic lab=SENSE}
C {sg13g2_pr/cap_cmim.sym} 1980 320 0 0 {name=CCN
model=cap_cmim
w=27.39e-6
l=27.39e-6
m=4
mm_ok=0
spiceprefix=X}
C {devices/lab_pin.sym} 1980 290 0 1 {name=l102 sig_type=std_logic lab=OUTN}
C {devices/lab_pin.sym} 1980 350 0 1 {name=l103 sig_type=std_logic lab=PC}
C {sg13g2_pr/sg13_hv_nmos.sym} 0 480 0 0 {name=MMSFR
l=0.8u
w=20u
ng=4
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 20 450 0 1 {name=l104 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} -20 480 0 0 {name=l105 sig_type=std_logic lab=VREF}
C {devices/lab_pin.sym} 20 510 0 1 {name=l106 sig_type=std_logic lab=FR}
C {devices/lab_pin.sym} 20 480 0 1 {name=l107 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_nmos.sym} 220 480 0 0 {name=MMSSR
l=1.6u
w=10u
ng=2
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 240 450 0 1 {name=l108 sig_type=std_logic lab=FR}
C {devices/lab_pin.sym} 200 480 0 0 {name=l109 sig_type=std_logic lab=BIAS}
C {devices/lab_pin.sym} 240 510 0 1 {name=l110 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 240 480 0 1 {name=l111 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_nmos.sym} 440 480 0 0 {name=MMB1
l=1.6u
w=5u
ng=1
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 460 450 0 1 {name=l112 sig_type=std_logic lab=PB}
C {devices/lab_pin.sym} 420 480 0 0 {name=l113 sig_type=std_logic lab=BIAS}
C {devices/lab_pin.sym} 460 510 0 1 {name=l114 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 460 480 0 1 {name=l115 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_pmos.sym} 660 480 0 0 {name=MMB2
l=1.6u
w=10u
ng=2
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 680 450 0 1 {name=l116 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 640 480 0 0 {name=l117 sig_type=std_logic lab=PB}
C {devices/lab_pin.sym} 680 510 0 1 {name=l118 sig_type=std_logic lab=PB}
C {devices/lab_pin.sym} 680 480 0 1 {name=l119 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_pmos.sym} 880 480 0 0 {name=MMET
l=1.6u
w=5u
ng=1
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 900 450 0 1 {name=l120 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 860 480 0 0 {name=l121 sig_type=std_logic lab=PB}
C {devices/lab_pin.sym} 900 510 0 1 {name=l122 sig_type=std_logic lab=ETAIL}
C {devices/lab_pin.sym} 900 480 0 1 {name=l123 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_pmos.sym} 1100 480 0 0 {name=MME1
l=1.2u
w=2.5u
ng=1
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1120 450 0 1 {name=l124 sig_type=std_logic lab=ETAIL}
C {devices/lab_pin.sym} 1080 480 0 0 {name=l125 sig_type=std_logic lab=SENSE}
C {devices/lab_pin.sym} 1120 510 0 1 {name=l126 sig_type=std_logic lab=D1}
C {devices/lab_pin.sym} 1120 480 0 1 {name=l127 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_pmos.sym} 1320 480 0 0 {name=MME2
l=1.2u
w=2.5u
ng=1
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1340 450 0 1 {name=l128 sig_type=std_logic lab=ETAIL}
C {devices/lab_pin.sym} 1300 480 0 0 {name=l129 sig_type=std_logic lab=FR}
C {devices/lab_pin.sym} 1340 510 0 1 {name=l130 sig_type=std_logic lab=D2}
C {devices/lab_pin.sym} 1340 480 0 1 {name=l131 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_nmos.sym} 1540 480 0 0 {name=MMD1
l=1.6u
w=5u
ng=1
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1560 450 0 1 {name=l132 sig_type=std_logic lab=D1}
C {devices/lab_pin.sym} 1520 480 0 0 {name=l133 sig_type=std_logic lab=D1}
C {devices/lab_pin.sym} 1560 510 0 1 {name=l134 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 1560 480 0 1 {name=l135 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_nmos.sym} 1760 480 0 0 {name=MMD2
l=1.6u
w=5u
ng=1
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1780 450 0 1 {name=l136 sig_type=std_logic lab=PC}
C {devices/lab_pin.sym} 1740 480 0 0 {name=l137 sig_type=std_logic lab=D1}
C {devices/lab_pin.sym} 1780 510 0 1 {name=l138 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 1780 480 0 1 {name=l139 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_nmos.sym} 1980 480 0 0 {name=MMD3
l=1.6u
w=5u
ng=1
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 2000 450 0 1 {name=l140 sig_type=std_logic lab=D2}
C {devices/lab_pin.sym} 1960 480 0 0 {name=l141 sig_type=std_logic lab=D2}
C {devices/lab_pin.sym} 2000 510 0 1 {name=l142 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 2000 480 0 1 {name=l143 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_nmos.sym} 0 640 0 0 {name=MMD4
l=1.6u
w=5u
ng=1
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 20 610 0 1 {name=l144 sig_type=std_logic lab=D3}
C {devices/lab_pin.sym} -20 640 0 0 {name=l145 sig_type=std_logic lab=D2}
C {devices/lab_pin.sym} 20 670 0 1 {name=l146 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 20 640 0 1 {name=l147 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_pmos.sym} 220 640 0 0 {name=MMD5
l=1.6u
w=5u
ng=1
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 240 610 0 1 {name=l148 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 200 640 0 0 {name=l149 sig_type=std_logic lab=D3}
C {devices/lab_pin.sym} 240 670 0 1 {name=l150 sig_type=std_logic lab=D3}
C {devices/lab_pin.sym} 240 640 0 1 {name=l151 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_pmos.sym} 440 640 0 0 {name=MMD6
l=1.6u
w=5u
ng=1
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 460 610 0 1 {name=l152 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 420 640 0 0 {name=l153 sig_type=std_logic lab=D3}
C {devices/lab_pin.sym} 460 670 0 1 {name=l154 sig_type=std_logic lab=PC}
C {devices/lab_pin.sym} 460 640 0 1 {name=l155 sig_type=std_logic lab=VDD}
