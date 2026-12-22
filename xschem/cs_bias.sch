v {xschem version=3.4.4 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
T {CapSense IHP SG13G2 - bias} 0 -360 0 0 0.8 0.8 {}
C {devices/iopin.sym} 0 -300 0 0 {name=p0 lab=VBN}
C {devices/iopin.sym} 0 -280 0 0 {name=p1 lab=VBP}
C {devices/iopin.sym} 0 -260 0 0 {name=p2 lab=VDD}
C {devices/iopin.sym} 0 -240 0 0 {name=p3 lab=VREF}
C {devices/iopin.sym} 0 -220 0 0 {name=p4 lab=VSS}
C {sg13g2_pr/rhigh.sym} 0 0 0 0 {name=RBN_0
w=1e-6
l=45.96e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 0 -30 0 1 {name=l0 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 0 30 0 1 {name=l1 sig_type=std_logic lab=RBN_1}
C {sg13g2_pr/rhigh.sym} 220 0 0 0 {name=RBN_1
w=1e-6
l=45.96e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 220 -30 0 1 {name=l2 sig_type=std_logic lab=RBN_1}
C {devices/lab_pin.sym} 220 30 0 1 {name=l3 sig_type=std_logic lab=RBN_2}
C {sg13g2_pr/rhigh.sym} 440 0 0 0 {name=RBN_2
w=1e-6
l=45.96e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 440 -30 0 1 {name=l4 sig_type=std_logic lab=RBN_2}
C {devices/lab_pin.sym} 440 30 0 1 {name=l5 sig_type=std_logic lab=RBN_3}
C {sg13g2_pr/rhigh.sym} 660 0 0 0 {name=RBN_3
w=1e-6
l=45.96e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 660 -30 0 1 {name=l6 sig_type=std_logic lab=RBN_3}
C {devices/lab_pin.sym} 660 30 0 1 {name=l7 sig_type=std_logic lab=RBN_4}
C {sg13g2_pr/rhigh.sym} 880 0 0 0 {name=RBN_4
w=1e-6
l=45.96e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 880 -30 0 1 {name=l8 sig_type=std_logic lab=RBN_4}
C {devices/lab_pin.sym} 880 30 0 1 {name=l9 sig_type=std_logic lab=RBN_5}
C {sg13g2_pr/rhigh.sym} 1100 0 0 0 {name=RBN_5
w=1e-6
l=45.96e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 1100 -30 0 1 {name=l10 sig_type=std_logic lab=RBN_5}
C {devices/lab_pin.sym} 1100 30 0 1 {name=l11 sig_type=std_logic lab=BNB}
C {sg13g2_pr/sg13_hv_nmos.sym} 1320 0 0 0 {name=MMBN
l=1.2u
w=10u
ng=2
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1340 -30 0 1 {name=l12 sig_type=std_logic lab=BNB}
C {devices/lab_pin.sym} 1300 0 0 0 {name=l13 sig_type=std_logic lab=BNB}
C {devices/lab_pin.sym} 1340 30 0 1 {name=l14 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 1340 0 0 1 {name=l15 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_nmos.sym} 1540 0 0 0 {name=MBUT
l=1.2u
w=3.75u
ng=1
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1560 -30 0 1 {name=l16 sig_type=std_logic lab=BUt}
C {devices/lab_pin.sym} 1520 0 0 0 {name=l17 sig_type=std_logic lab=BNB}
C {devices/lab_pin.sym} 1560 30 0 1 {name=l18 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 1560 0 0 1 {name=l19 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_nmos.sym} 1760 0 0 0 {name=MBUL
l=1.2u
w=7.5u
ng=2
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1780 -30 0 1 {name=l20 sig_type=std_logic lab=BUl}
C {devices/lab_pin.sym} 1740 0 0 0 {name=l21 sig_type=std_logic lab=BFB}
C {devices/lab_pin.sym} 1780 30 0 1 {name=l22 sig_type=std_logic lab=BUt}
C {devices/lab_pin.sym} 1780 0 0 1 {name=l23 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_nmos.sym} 1980 0 0 0 {name=MBUR
l=1.2u
w=7.5u
ng=2
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 2000 -30 0 1 {name=l24 sig_type=std_logic lab=BUg}
C {devices/lab_pin.sym} 1960 0 0 0 {name=l25 sig_type=std_logic lab=VREF}
C {devices/lab_pin.sym} 2000 30 0 1 {name=l26 sig_type=std_logic lab=BUt}
C {devices/lab_pin.sym} 2000 0 0 1 {name=l27 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_pmos.sym} 0 160 0 0 {name=MBUP1
l=1.2u
w=3.75u
ng=1
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 20 130 0 1 {name=l28 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} -20 160 0 0 {name=l29 sig_type=std_logic lab=BUl}
C {devices/lab_pin.sym} 20 190 0 1 {name=l30 sig_type=std_logic lab=BUl}
C {devices/lab_pin.sym} 20 160 0 1 {name=l31 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_pmos.sym} 220 160 0 0 {name=MBUP2
l=1.2u
w=3.75u
ng=1
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 240 130 0 1 {name=l32 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 200 160 0 0 {name=l33 sig_type=std_logic lab=BUl}
C {devices/lab_pin.sym} 240 190 0 1 {name=l34 sig_type=std_logic lab=BUg}
C {devices/lab_pin.sym} 240 160 0 1 {name=l35 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_pmos.sym} 440 160 0 0 {name=MBUO
l=1.2u
w=5u
ng=1
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 460 130 0 1 {name=l36 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 420 160 0 0 {name=l37 sig_type=std_logic lab=BUg}
C {devices/lab_pin.sym} 460 190 0 1 {name=l38 sig_type=std_logic lab=VBN}
C {devices/lab_pin.sym} 460 160 0 1 {name=l39 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_nmos.sym} 660 160 0 0 {name=MBUS
l=1.2u
w=7.5u
ng=2
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 680 130 0 1 {name=l40 sig_type=std_logic lab=VBN}
C {devices/lab_pin.sym} 640 160 0 0 {name=l41 sig_type=std_logic lab=BNB}
C {devices/lab_pin.sym} 680 190 0 1 {name=l42 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 680 160 0 1 {name=l43 sig_type=std_logic lab=VSS}
C {sg13g2_pr/cap_cmim.sym} 880 160 0 0 {name=CBU
model=cap_cmim
w=27.08e-6
l=27.08e-6
m=2
mm_ok=0
spiceprefix=X}
C {devices/lab_pin.sym} 880 130 0 1 {name=l44 sig_type=std_logic lab=VBN}
C {devices/lab_pin.sym} 880 190 0 1 {name=l45 sig_type=std_logic lab=BUg}
C {sg13g2_pr/sg13_hv_nmos.sym} 1100 160 0 0 {name=MBWT
l=1.2u
w=3.75u
ng=1
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1120 130 0 1 {name=l46 sig_type=std_logic lab=BWt}
C {devices/lab_pin.sym} 1080 160 0 0 {name=l47 sig_type=std_logic lab=BNB}
C {devices/lab_pin.sym} 1120 190 0 1 {name=l48 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 1120 160 0 1 {name=l49 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_nmos.sym} 1320 160 0 0 {name=MBWL
l=1.2u
w=7.5u
ng=2
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1340 130 0 1 {name=l50 sig_type=std_logic lab=BWl}
C {devices/lab_pin.sym} 1300 160 0 0 {name=l51 sig_type=std_logic lab=BSE}
C {devices/lab_pin.sym} 1340 190 0 1 {name=l52 sig_type=std_logic lab=BWt}
C {devices/lab_pin.sym} 1340 160 0 1 {name=l53 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_nmos.sym} 1540 160 0 0 {name=MBWR
l=1.2u
w=7.5u
ng=2
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1560 130 0 1 {name=l54 sig_type=std_logic lab=BWg}
C {devices/lab_pin.sym} 1520 160 0 0 {name=l55 sig_type=std_logic lab=VREF}
C {devices/lab_pin.sym} 1560 190 0 1 {name=l56 sig_type=std_logic lab=BWt}
C {devices/lab_pin.sym} 1560 160 0 1 {name=l57 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_pmos.sym} 1760 160 0 0 {name=MBWP1
l=1.2u
w=3.75u
ng=1
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1780 130 0 1 {name=l58 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 1740 160 0 0 {name=l59 sig_type=std_logic lab=BWl}
C {devices/lab_pin.sym} 1780 190 0 1 {name=l60 sig_type=std_logic lab=BWl}
C {devices/lab_pin.sym} 1780 160 0 1 {name=l61 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_pmos.sym} 1980 160 0 0 {name=MBWP2
l=1.2u
w=3.75u
ng=1
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 2000 130 0 1 {name=l62 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 1960 160 0 0 {name=l63 sig_type=std_logic lab=BWl}
C {devices/lab_pin.sym} 2000 190 0 1 {name=l64 sig_type=std_logic lab=BWg}
C {devices/lab_pin.sym} 2000 160 0 1 {name=l65 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_pmos.sym} 0 320 0 0 {name=MBWO
l=1.2u
w=5u
ng=1
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 20 290 0 1 {name=l66 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} -20 320 0 0 {name=l67 sig_type=std_logic lab=BWg}
C {devices/lab_pin.sym} 20 350 0 1 {name=l68 sig_type=std_logic lab=BGT}
C {devices/lab_pin.sym} 20 320 0 1 {name=l69 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_nmos.sym} 220 320 0 0 {name=MBWS
l=1.2u
w=7.5u
ng=2
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 240 290 0 1 {name=l70 sig_type=std_logic lab=BGT}
C {devices/lab_pin.sym} 200 320 0 0 {name=l71 sig_type=std_logic lab=BNB}
C {devices/lab_pin.sym} 240 350 0 1 {name=l72 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 240 320 0 1 {name=l73 sig_type=std_logic lab=VSS}
C {sg13g2_pr/cap_cmim.sym} 440 320 0 0 {name=CBW
model=cap_cmim
w=27.08e-6
l=27.08e-6
m=2
mm_ok=0
spiceprefix=X}
C {devices/lab_pin.sym} 440 290 0 1 {name=l74 sig_type=std_logic lab=BGT}
C {devices/lab_pin.sym} 440 350 0 1 {name=l75 sig_type=std_logic lab=BWg}
C {sg13g2_pr/rhigh.sym} 660 320 0 0 {name=RF1_0
w=1e-6
l=27.57e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 660 290 0 1 {name=l76 sig_type=std_logic lab=VBN}
C {devices/lab_pin.sym} 660 350 0 1 {name=l77 sig_type=std_logic lab=RF1_1}
C {sg13g2_pr/rhigh.sym} 880 320 0 0 {name=RF1_1
w=1e-6
l=27.57e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 880 290 0 1 {name=l78 sig_type=std_logic lab=RF1_1}
C {devices/lab_pin.sym} 880 350 0 1 {name=l79 sig_type=std_logic lab=BFB}
C {sg13g2_pr/rhigh.sym} 1100 320 0 0 {name=RF2_0
w=1e-6
l=45.96e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 1100 290 0 1 {name=l80 sig_type=std_logic lab=BFB}
C {devices/lab_pin.sym} 1100 350 0 1 {name=l81 sig_type=std_logic lab=RF2_1}
C {sg13g2_pr/rhigh.sym} 1320 320 0 0 {name=RF2_1
w=1e-6
l=45.96e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 1320 290 0 1 {name=l82 sig_type=std_logic lab=RF2_1}
C {devices/lab_pin.sym} 1320 350 0 1 {name=l83 sig_type=std_logic lab=RF2_2}
C {sg13g2_pr/rhigh.sym} 1540 320 0 0 {name=RF2_2
w=1e-6
l=45.96e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 1540 290 0 1 {name=l84 sig_type=std_logic lab=RF2_2}
C {devices/lab_pin.sym} 1540 350 0 1 {name=l85 sig_type=std_logic lab=RF2_3}
C {sg13g2_pr/rhigh.sym} 1760 320 0 0 {name=RF2_3
w=1e-6
l=45.96e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 1760 290 0 1 {name=l86 sig_type=std_logic lab=RF2_3}
C {devices/lab_pin.sym} 1760 350 0 1 {name=l87 sig_type=std_logic lab=RF2_4}
C {sg13g2_pr/rhigh.sym} 1980 320 0 0 {name=RF2_4
w=1e-6
l=45.96e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 1980 290 0 1 {name=l88 sig_type=std_logic lab=RF2_4}
C {devices/lab_pin.sym} 1980 350 0 1 {name=l89 sig_type=std_logic lab=RF2_5}
C {sg13g2_pr/rhigh.sym} 0 480 0 0 {name=RF2_5
w=1e-6
l=45.96e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 0 450 0 1 {name=l90 sig_type=std_logic lab=RF2_5}
C {devices/lab_pin.sym} 0 510 0 1 {name=l91 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_nmos.sym} 220 480 0 0 {name=MMSET
l=2u
w=12u
ng=3
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 240 450 0 1 {name=l92 sig_type=std_logic lab=BPR}
C {devices/lab_pin.sym} 200 480 0 0 {name=l93 sig_type=std_logic lab=BGT}
C {devices/lab_pin.sym} 240 510 0 1 {name=l94 sig_type=std_logic lab=BSE}
C {devices/lab_pin.sym} 240 480 0 1 {name=l95 sig_type=std_logic lab=VSS}
C {sg13g2_pr/rhigh.sym} 440 480 0 0 {name=RST_0
w=1e-6
l=45.96e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 440 450 0 1 {name=l96 sig_type=std_logic lab=BSE}
C {devices/lab_pin.sym} 440 510 0 1 {name=l97 sig_type=std_logic lab=RST_1}
C {sg13g2_pr/rhigh.sym} 660 480 0 0 {name=RST_1
w=1e-6
l=45.96e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 660 450 0 1 {name=l98 sig_type=std_logic lab=RST_1}
C {devices/lab_pin.sym} 660 510 0 1 {name=l99 sig_type=std_logic lab=RST_2}
C {sg13g2_pr/rhigh.sym} 880 480 0 0 {name=RST_2
w=1e-6
l=45.96e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 880 450 0 1 {name=l100 sig_type=std_logic lab=RST_2}
C {devices/lab_pin.sym} 880 510 0 1 {name=l101 sig_type=std_logic lab=RST_3}
C {sg13g2_pr/rhigh.sym} 1100 480 0 0 {name=RST_3
w=1e-6
l=45.96e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 1100 450 0 1 {name=l102 sig_type=std_logic lab=RST_3}
C {devices/lab_pin.sym} 1100 510 0 1 {name=l103 sig_type=std_logic lab=RST_4}
C {sg13g2_pr/rhigh.sym} 1320 480 0 0 {name=RST_4
w=1e-6
l=45.96e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 1320 450 0 1 {name=l104 sig_type=std_logic lab=RST_4}
C {devices/lab_pin.sym} 1320 510 0 1 {name=l105 sig_type=std_logic lab=RST_5}
C {sg13g2_pr/rhigh.sym} 1540 480 0 0 {name=RST_5
w=1e-6
l=45.96e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 1540 450 0 1 {name=l106 sig_type=std_logic lab=RST_5}
C {devices/lab_pin.sym} 1540 510 0 1 {name=l107 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_pmos.sym} 1760 480 0 0 {name=MMP1
l=6u
w=9u
ng=2
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1780 450 0 1 {name=l108 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 1740 480 0 0 {name=l109 sig_type=std_logic lab=BPR}
C {devices/lab_pin.sym} 1780 510 0 1 {name=l110 sig_type=std_logic lab=BPR}
C {devices/lab_pin.sym} 1780 480 0 1 {name=l111 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_pmos.sym} 1980 480 0 0 {name=MMP2
l=6u
w=9u
ng=2
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 2000 450 0 1 {name=l112 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 1960 480 0 0 {name=l113 sig_type=std_logic lab=BPR}
C {devices/lab_pin.sym} 2000 510 0 1 {name=l114 sig_type=std_logic lab=BNP}
C {devices/lab_pin.sym} 2000 480 0 1 {name=l115 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_nmos.sym} 0 640 0 0 {name=MMN1
l=7u
w=7.5u
ng=2
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 20 610 0 1 {name=l116 sig_type=std_logic lab=BNP}
C {devices/lab_pin.sym} -20 640 0 0 {name=l117 sig_type=std_logic lab=BNP}
C {devices/lab_pin.sym} 20 670 0 1 {name=l118 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 20 640 0 1 {name=l119 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_nmos.sym} 220 640 0 0 {name=MMN2
l=7u
w=7.5u
ng=2
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 240 610 0 1 {name=l120 sig_type=std_logic lab=VBP}
C {devices/lab_pin.sym} 200 640 0 0 {name=l121 sig_type=std_logic lab=BNP}
C {devices/lab_pin.sym} 240 670 0 1 {name=l122 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 240 640 0 1 {name=l123 sig_type=std_logic lab=VSS}
C {sg13g2_pr/rhigh.sym} 440 640 0 0 {name=RBP_0
w=1e-6
l=47.79e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 440 610 0 1 {name=l124 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 440 670 0 1 {name=l125 sig_type=std_logic lab=RBP_1}
C {sg13g2_pr/rhigh.sym} 660 640 0 0 {name=RBP_1
w=1e-6
l=47.79e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 660 610 0 1 {name=l126 sig_type=std_logic lab=RBP_1}
C {devices/lab_pin.sym} 660 670 0 1 {name=l127 sig_type=std_logic lab=RBP_2}
C {sg13g2_pr/rhigh.sym} 880 640 0 0 {name=RBP_2
w=1e-6
l=47.79e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 880 610 0 1 {name=l128 sig_type=std_logic lab=RBP_2}
C {devices/lab_pin.sym} 880 670 0 1 {name=l129 sig_type=std_logic lab=RBP_3}
C {sg13g2_pr/rhigh.sym} 1100 640 0 0 {name=RBP_3
w=1e-6
l=47.79e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 1100 610 0 1 {name=l130 sig_type=std_logic lab=RBP_3}
C {devices/lab_pin.sym} 1100 670 0 1 {name=l131 sig_type=std_logic lab=VBP}
