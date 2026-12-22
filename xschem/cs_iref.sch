v {xschem version=3.4.4 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
T {CapSense IHP SG13G2 - iref} 0 -360 0 0 0.8 0.8 {}
C {devices/iopin.sym} 0 -300 0 0 {name=p0 lab=BIAS}
C {devices/iopin.sym} 0 -280 0 0 {name=p1 lab=HI}
C {devices/iopin.sym} 0 -260 0 0 {name=p2 lab=HIB}
C {devices/iopin.sym} 0 -240 0 0 {name=p3 lab=LO}
C {devices/iopin.sym} 0 -220 0 0 {name=p4 lab=LOB}
C {devices/iopin.sym} 0 -200 0 0 {name=p5 lab=TRIM0}
C {devices/iopin.sym} 0 -180 0 0 {name=p6 lab=TRIM1}
C {devices/iopin.sym} 0 -160 0 0 {name=p7 lab=TRIM2}
C {devices/iopin.sym} 0 -140 0 0 {name=p8 lab=TRIM3}
C {devices/iopin.sym} 0 -120 0 0 {name=p9 lab=TRIM4}
C {devices/iopin.sym} 0 -100 0 0 {name=p10 lab=TRIM5}
C {devices/iopin.sym} 0 -80 0 0 {name=p11 lab=TRIM6}
C {devices/iopin.sym} 220 -300 0 0 {name=p12 lab=TRIM7}
C {devices/iopin.sym} 220 -280 0 0 {name=p13 lab=TRIMB0}
C {devices/iopin.sym} 220 -260 0 0 {name=p14 lab=TRIMB1}
C {devices/iopin.sym} 220 -240 0 0 {name=p15 lab=TRIMB2}
C {devices/iopin.sym} 220 -220 0 0 {name=p16 lab=TRIMB3}
C {devices/iopin.sym} 220 -200 0 0 {name=p17 lab=TRIMB4}
C {devices/iopin.sym} 220 -180 0 0 {name=p18 lab=TRIMB5}
C {devices/iopin.sym} 220 -160 0 0 {name=p19 lab=TRIMB6}
C {devices/iopin.sym} 220 -140 0 0 {name=p20 lab=TRIMB7}
C {devices/iopin.sym} 220 -120 0 0 {name=p21 lab=VDD}
C {devices/iopin.sym} 220 -100 0 0 {name=p22 lab=VSS}
C {sg13g2_pr/sg13_hv_nmos.sym} 0 0 0 0 {name=MQA1n
l=0.45u
w=1.25u
ng=1
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 20 -30 0 1 {name=l0 sig_type=std_logic lab=QA}
C {devices/lab_pin.sym} -20 0 0 0 {name=l1 sig_type=std_logic lab=HI}
C {devices/lab_pin.sym} 20 30 0 1 {name=l2 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 20 0 0 1 {name=l3 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_pmos.sym} 220 0 0 0 {name=MQA1p
l=0.4u
w=2.5u
ng=1
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 240 -30 0 1 {name=l4 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 200 0 0 0 {name=l5 sig_type=std_logic lab=HIB}
C {devices/lab_pin.sym} 240 30 0 1 {name=l6 sig_type=std_logic lab=QA}
C {devices/lab_pin.sym} 240 0 0 1 {name=l7 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_nmos.sym} 440 0 0 0 {name=MQA2n
l=0.45u
w=1.25u
ng=1
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 460 -30 0 1 {name=l8 sig_type=std_logic lab=QA}
C {devices/lab_pin.sym} 420 0 0 0 {name=l9 sig_type=std_logic lab=LO}
C {devices/lab_pin.sym} 460 30 0 1 {name=l10 sig_type=std_logic lab=RAW}
C {devices/lab_pin.sym} 460 0 0 1 {name=l11 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_pmos.sym} 660 0 0 0 {name=MQA2p
l=0.4u
w=2.5u
ng=1
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 680 -30 0 1 {name=l12 sig_type=std_logic lab=RAW}
C {devices/lab_pin.sym} 640 0 0 0 {name=l13 sig_type=std_logic lab=LOB}
C {devices/lab_pin.sym} 680 30 0 1 {name=l14 sig_type=std_logic lab=QA}
C {devices/lab_pin.sym} 680 0 0 1 {name=l15 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_nmos.sym} 880 0 0 0 {name=MQB1n
l=0.45u
w=1.25u
ng=1
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 900 -30 0 1 {name=l16 sig_type=std_logic lab=QB}
C {devices/lab_pin.sym} 860 0 0 0 {name=l17 sig_type=std_logic lab=LO}
C {devices/lab_pin.sym} 900 30 0 1 {name=l18 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 900 0 0 1 {name=l19 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_pmos.sym} 1100 0 0 0 {name=MQB1p
l=0.4u
w=2.5u
ng=1
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1120 -30 0 1 {name=l20 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 1080 0 0 0 {name=l21 sig_type=std_logic lab=LOB}
C {devices/lab_pin.sym} 1120 30 0 1 {name=l22 sig_type=std_logic lab=QB}
C {devices/lab_pin.sym} 1120 0 0 1 {name=l23 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_nmos.sym} 1320 0 0 0 {name=MQB2n
l=0.45u
w=1.25u
ng=1
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1340 -30 0 1 {name=l24 sig_type=std_logic lab=QB}
C {devices/lab_pin.sym} 1300 0 0 0 {name=l25 sig_type=std_logic lab=HI}
C {devices/lab_pin.sym} 1340 30 0 1 {name=l26 sig_type=std_logic lab=RAW}
C {devices/lab_pin.sym} 1340 0 0 1 {name=l27 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_pmos.sym} 1540 0 0 0 {name=MQB2p
l=0.4u
w=2.5u
ng=1
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1560 -30 0 1 {name=l28 sig_type=std_logic lab=RAW}
C {devices/lab_pin.sym} 1520 0 0 0 {name=l29 sig_type=std_logic lab=HIB}
C {devices/lab_pin.sym} 1560 30 0 1 {name=l30 sig_type=std_logic lab=QB}
C {devices/lab_pin.sym} 1560 0 0 1 {name=l31 sig_type=std_logic lab=VDD}
C {sg13g2_pr/cap_cmim.sym} 1760 0 0 0 {name=CQA
model=cap_cmim
w=29.86e-6
l=29.86e-6
m=8
mm_ok=0
spiceprefix=X}
C {devices/lab_pin.sym} 1760 -30 0 1 {name=l32 sig_type=std_logic lab=QA}
C {devices/lab_pin.sym} 1760 30 0 1 {name=l33 sig_type=std_logic lab=VSS}
C {sg13g2_pr/cap_cmim.sym} 1980 0 0 0 {name=CQB
model=cap_cmim
w=29.86e-6
l=29.86e-6
m=8
mm_ok=0
spiceprefix=X}
C {devices/lab_pin.sym} 1980 -30 0 1 {name=l34 sig_type=std_logic lab=QB}
C {devices/lab_pin.sym} 1980 30 0 1 {name=l35 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_nmos.sym} 0 160 0 0 {name=MMRW
l=4u
w=1.25u
ng=1
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 20 130 0 1 {name=l36 sig_type=std_logic lab=RAW}
C {devices/lab_pin.sym} -20 160 0 0 {name=l37 sig_type=std_logic lab=RAW}
C {devices/lab_pin.sym} 20 190 0 1 {name=l38 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 20 160 0 1 {name=l39 sig_type=std_logic lab=VSS}
C {sg13g2_pr/cap_cmim.sym} 220 160 0 0 {name=CRW
model=cap_cmim
w=29.78e-6
l=29.78e-6
m=20
mm_ok=0
spiceprefix=X}
C {devices/lab_pin.sym} 220 130 0 1 {name=l40 sig_type=std_logic lab=RAW}
C {devices/lab_pin.sym} 220 190 0 1 {name=l41 sig_type=std_logic lab=VSS}
C {sg13g2_pr/rhigh.sym} 440 160 0 0 {name=RL1_0
w=0.5e-6
l=46.72e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 440 130 0 1 {name=l42 sig_type=std_logic lab=RAW}
C {devices/lab_pin.sym} 440 190 0 1 {name=l43 sig_type=std_logic lab=RL1_1}
C {sg13g2_pr/rhigh.sym} 660 160 0 0 {name=RL1_1
w=0.5e-6
l=46.72e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 660 130 0 1 {name=l44 sig_type=std_logic lab=RL1_1}
C {devices/lab_pin.sym} 660 190 0 1 {name=l45 sig_type=std_logic lab=RL1_2}
C {sg13g2_pr/rhigh.sym} 880 160 0 0 {name=RL1_2
w=0.5e-6
l=46.72e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 880 130 0 1 {name=l46 sig_type=std_logic lab=RL1_2}
C {devices/lab_pin.sym} 880 190 0 1 {name=l47 sig_type=std_logic lab=RL1_3}
C {sg13g2_pr/rhigh.sym} 1100 160 0 0 {name=RL1_3
w=0.5e-6
l=46.72e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 1100 130 0 1 {name=l48 sig_type=std_logic lab=RL1_3}
C {devices/lab_pin.sym} 1100 190 0 1 {name=l49 sig_type=std_logic lab=RL1_4}
C {sg13g2_pr/rhigh.sym} 1320 160 0 0 {name=RL1_4
w=0.5e-6
l=46.72e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 1320 130 0 1 {name=l50 sig_type=std_logic lab=RL1_4}
C {devices/lab_pin.sym} 1320 190 0 1 {name=l51 sig_type=std_logic lab=RL1_5}
C {sg13g2_pr/rhigh.sym} 1540 160 0 0 {name=RL1_5
w=0.5e-6
l=46.72e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 1540 130 0 1 {name=l52 sig_type=std_logic lab=RL1_5}
C {devices/lab_pin.sym} 1540 190 0 1 {name=l53 sig_type=std_logic lab=RL1_6}
C {sg13g2_pr/rhigh.sym} 1760 160 0 0 {name=RL1_6
w=0.5e-6
l=46.72e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 1760 130 0 1 {name=l54 sig_type=std_logic lab=RL1_6}
C {devices/lab_pin.sym} 1760 190 0 1 {name=l55 sig_type=std_logic lab=RL1_7}
C {sg13g2_pr/rhigh.sym} 1980 160 0 0 {name=RL1_7
w=0.5e-6
l=46.72e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 1980 130 0 1 {name=l56 sig_type=std_logic lab=RL1_7}
C {devices/lab_pin.sym} 1980 190 0 1 {name=l57 sig_type=std_logic lab=RL1_8}
C {sg13g2_pr/rhigh.sym} 0 320 0 0 {name=RL1_8
w=0.5e-6
l=46.72e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 0 290 0 1 {name=l58 sig_type=std_logic lab=RL1_8}
C {devices/lab_pin.sym} 0 350 0 1 {name=l59 sig_type=std_logic lab=RL1_9}
C {sg13g2_pr/rhigh.sym} 220 320 0 0 {name=RL1_9
w=0.5e-6
l=46.72e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 220 290 0 1 {name=l60 sig_type=std_logic lab=RL1_9}
C {devices/lab_pin.sym} 220 350 0 1 {name=l61 sig_type=std_logic lab=RL1_10}
C {sg13g2_pr/rhigh.sym} 440 320 0 0 {name=RL1_10
w=0.5e-6
l=46.72e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 440 290 0 1 {name=l62 sig_type=std_logic lab=RL1_10}
C {devices/lab_pin.sym} 440 350 0 1 {name=l63 sig_type=std_logic lab=POLE}
C {sg13g2_pr/rhigh.sym} 660 320 0 0 {name=RL2_0
w=0.5e-6
l=46.72e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 660 290 0 1 {name=l64 sig_type=std_logic lab=POLE}
C {devices/lab_pin.sym} 660 350 0 1 {name=l65 sig_type=std_logic lab=RL2_1}
C {sg13g2_pr/rhigh.sym} 880 320 0 0 {name=RL2_1
w=0.5e-6
l=46.72e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 880 290 0 1 {name=l66 sig_type=std_logic lab=RL2_1}
C {devices/lab_pin.sym} 880 350 0 1 {name=l67 sig_type=std_logic lab=RL2_2}
C {sg13g2_pr/rhigh.sym} 1100 320 0 0 {name=RL2_2
w=0.5e-6
l=46.72e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 1100 290 0 1 {name=l68 sig_type=std_logic lab=RL2_2}
C {devices/lab_pin.sym} 1100 350 0 1 {name=l69 sig_type=std_logic lab=RL2_3}
C {sg13g2_pr/rhigh.sym} 1320 320 0 0 {name=RL2_3
w=0.5e-6
l=46.72e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 1320 290 0 1 {name=l70 sig_type=std_logic lab=RL2_3}
C {devices/lab_pin.sym} 1320 350 0 1 {name=l71 sig_type=std_logic lab=RL2_4}
C {sg13g2_pr/rhigh.sym} 1540 320 0 0 {name=RL2_4
w=0.5e-6
l=46.72e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 1540 290 0 1 {name=l72 sig_type=std_logic lab=RL2_4}
C {devices/lab_pin.sym} 1540 350 0 1 {name=l73 sig_type=std_logic lab=RL2_5}
C {sg13g2_pr/rhigh.sym} 1760 320 0 0 {name=RL2_5
w=0.5e-6
l=46.72e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 1760 290 0 1 {name=l74 sig_type=std_logic lab=RL2_5}
C {devices/lab_pin.sym} 1760 350 0 1 {name=l75 sig_type=std_logic lab=RL2_6}
C {sg13g2_pr/rhigh.sym} 1980 320 0 0 {name=RL2_6
w=0.5e-6
l=46.72e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 1980 290 0 1 {name=l76 sig_type=std_logic lab=RL2_6}
C {devices/lab_pin.sym} 1980 350 0 1 {name=l77 sig_type=std_logic lab=RL2_7}
C {sg13g2_pr/rhigh.sym} 0 480 0 0 {name=RL2_7
w=0.5e-6
l=46.72e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 0 450 0 1 {name=l78 sig_type=std_logic lab=RL2_7}
C {devices/lab_pin.sym} 0 510 0 1 {name=l79 sig_type=std_logic lab=RL2_8}
C {sg13g2_pr/rhigh.sym} 220 480 0 0 {name=RL2_8
w=0.5e-6
l=46.72e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 220 450 0 1 {name=l80 sig_type=std_logic lab=RL2_8}
C {devices/lab_pin.sym} 220 510 0 1 {name=l81 sig_type=std_logic lab=RL2_9}
C {sg13g2_pr/rhigh.sym} 440 480 0 0 {name=RL2_9
w=0.5e-6
l=46.72e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 440 450 0 1 {name=l82 sig_type=std_logic lab=RL2_9}
C {devices/lab_pin.sym} 440 510 0 1 {name=l83 sig_type=std_logic lab=RL2_10}
C {sg13g2_pr/rhigh.sym} 660 480 0 0 {name=RL2_10
w=0.5e-6
l=46.72e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 660 450 0 1 {name=l84 sig_type=std_logic lab=RL2_10}
C {devices/lab_pin.sym} 660 510 0 1 {name=l85 sig_type=std_logic lab=CTL}
C {sg13g2_pr/cap_cmim.sym} 880 480 0 0 {name=CPL
model=cap_cmim
w=29.81e-6
l=29.81e-6
m=12
mm_ok=0
spiceprefix=X}
C {devices/lab_pin.sym} 880 450 0 1 {name=l86 sig_type=std_logic lab=POLE}
C {devices/lab_pin.sym} 880 510 0 1 {name=l87 sig_type=std_logic lab=VSS}
C {sg13g2_pr/cap_cmim.sym} 1100 480 0 0 {name=CCT
model=cap_cmim
w=29.81e-6
l=29.81e-6
m=21
mm_ok=0
spiceprefix=X}
C {devices/lab_pin.sym} 1100 450 0 1 {name=l88 sig_type=std_logic lab=CTL}
C {devices/lab_pin.sym} 1100 510 0 1 {name=l89 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_nmos.sym} 1320 480 0 0 {name=MMIV
l=4u
w=8.75u
ng=7
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1340 450 0 1 {name=l90 sig_type=std_logic lab=MG}
C {devices/lab_pin.sym} 1300 480 0 0 {name=l91 sig_type=std_logic lab=CTL}
C {devices/lab_pin.sym} 1340 510 0 1 {name=l92 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 1340 480 0 1 {name=l93 sig_type=std_logic lab=VSS}
C {sg13g2_pr/dantenna.sym} 1540 480 0 0 {name=DCTL
model=dantenna
l=780n
w=780n
spiceprefix=X
}
C {devices/lab_pin.sym} 1540 510 0 1 {name=l94 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 1540 450 0 1 {name=l95 sig_type=std_logic lab=CTL}
C {sg13g2_pr/sg13_hv_pmos.sym} 1760 480 0 0 {name=MMMRa
l=4u
w=64u
ng=16
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1780 450 0 1 {name=l96 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 1740 480 0 0 {name=l97 sig_type=std_logic lab=MG}
C {devices/lab_pin.sym} 1780 510 0 1 {name=l98 sig_type=std_logic lab=MG}
C {devices/lab_pin.sym} 1780 480 0 1 {name=l99 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_pmos.sym} 1980 480 0 0 {name=MMMRb
l=4u
w=64u
ng=16
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 2000 450 0 1 {name=l100 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 1960 480 0 0 {name=l101 sig_type=std_logic lab=MG}
C {devices/lab_pin.sym} 2000 510 0 1 {name=l102 sig_type=std_logic lab=MG}
C {devices/lab_pin.sym} 2000 480 0 1 {name=l103 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_pmos.sym} 0 640 0 0 {name=MMMRc
l=4u
w=64u
ng=16
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 20 610 0 1 {name=l104 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} -20 640 0 0 {name=l105 sig_type=std_logic lab=MG}
C {devices/lab_pin.sym} 20 670 0 1 {name=l106 sig_type=std_logic lab=MG}
C {devices/lab_pin.sym} 20 640 0 1 {name=l107 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_pmos.sym} 220 640 0 0 {name=MMMRd
l=4u
w=64u
ng=16
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 240 610 0 1 {name=l108 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 200 640 0 0 {name=l109 sig_type=std_logic lab=MG}
C {devices/lab_pin.sym} 240 670 0 1 {name=l110 sig_type=std_logic lab=MG}
C {devices/lab_pin.sym} 240 640 0 1 {name=l111 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_pmos.sym} 440 640 0 0 {name=MMMFa
l=4u
w=64u
ng=16
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 460 610 0 1 {name=l112 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 420 640 0 0 {name=l113 sig_type=std_logic lab=MG}
C {devices/lab_pin.sym} 460 670 0 1 {name=l114 sig_type=std_logic lab=BIAS}
C {devices/lab_pin.sym} 460 640 0 1 {name=l115 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_pmos.sym} 660 640 0 0 {name=MMMFb
l=4u
w=64u
ng=16
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 680 610 0 1 {name=l116 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 640 640 0 0 {name=l117 sig_type=std_logic lab=MG}
C {devices/lab_pin.sym} 680 670 0 1 {name=l118 sig_type=std_logic lab=BIAS}
C {devices/lab_pin.sym} 680 640 0 1 {name=l119 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_nmos.sym} 880 640 0 0 {name=MTS0n
l=0.45u
w=1.25u
ng=1
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 900 610 0 1 {name=l120 sig_type=std_logic lab=MG}
C {devices/lab_pin.sym} 860 640 0 0 {name=l121 sig_type=std_logic lab=TRIM0}
C {devices/lab_pin.sym} 900 670 0 1 {name=l122 sig_type=std_logic lab=SG0}
C {devices/lab_pin.sym} 900 640 0 1 {name=l123 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_pmos.sym} 1100 640 0 0 {name=MTS0p
l=0.4u
w=2.5u
ng=1
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1120 610 0 1 {name=l124 sig_type=std_logic lab=SG0}
C {devices/lab_pin.sym} 1080 640 0 0 {name=l125 sig_type=std_logic lab=TRIMB0}
C {devices/lab_pin.sym} 1120 670 0 1 {name=l126 sig_type=std_logic lab=MG}
C {devices/lab_pin.sym} 1120 640 0 1 {name=l127 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_pmos.sym} 1320 640 0 0 {name=MTO0
l=0.4u
w=2.5u
ng=1
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1340 610 0 1 {name=l128 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 1300 640 0 0 {name=l129 sig_type=std_logic lab=TRIM0}
C {devices/lab_pin.sym} 1340 670 0 1 {name=l130 sig_type=std_logic lab=SG0}
C {devices/lab_pin.sym} 1340 640 0 1 {name=l131 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_pmos.sym} 1540 640 0 0 {name=MTM0
l=4u
w=1u
ng=1
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1560 610 0 1 {name=l132 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 1520 640 0 0 {name=l133 sig_type=std_logic lab=SG0}
C {devices/lab_pin.sym} 1560 670 0 1 {name=l134 sig_type=std_logic lab=BIAS}
C {devices/lab_pin.sym} 1560 640 0 1 {name=l135 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_nmos.sym} 1760 640 0 0 {name=MTS1n
l=0.45u
w=1.25u
ng=1
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1780 610 0 1 {name=l136 sig_type=std_logic lab=MG}
C {devices/lab_pin.sym} 1740 640 0 0 {name=l137 sig_type=std_logic lab=TRIM1}
C {devices/lab_pin.sym} 1780 670 0 1 {name=l138 sig_type=std_logic lab=SG1}
C {devices/lab_pin.sym} 1780 640 0 1 {name=l139 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_pmos.sym} 1980 640 0 0 {name=MTS1p
l=0.4u
w=2.5u
ng=1
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 2000 610 0 1 {name=l140 sig_type=std_logic lab=SG1}
C {devices/lab_pin.sym} 1960 640 0 0 {name=l141 sig_type=std_logic lab=TRIMB1}
C {devices/lab_pin.sym} 2000 670 0 1 {name=l142 sig_type=std_logic lab=MG}
C {devices/lab_pin.sym} 2000 640 0 1 {name=l143 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_pmos.sym} 0 800 0 0 {name=MTO1
l=0.4u
w=2.5u
ng=1
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 20 770 0 1 {name=l144 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} -20 800 0 0 {name=l145 sig_type=std_logic lab=TRIM1}
C {devices/lab_pin.sym} 20 830 0 1 {name=l146 sig_type=std_logic lab=SG1}
C {devices/lab_pin.sym} 20 800 0 1 {name=l147 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_pmos.sym} 220 800 0 0 {name=MTM1
l=4u
w=2u
ng=1
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 240 770 0 1 {name=l148 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 200 800 0 0 {name=l149 sig_type=std_logic lab=SG1}
C {devices/lab_pin.sym} 240 830 0 1 {name=l150 sig_type=std_logic lab=BIAS}
C {devices/lab_pin.sym} 240 800 0 1 {name=l151 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_nmos.sym} 440 800 0 0 {name=MTS2n
l=0.45u
w=1.25u
ng=1
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 460 770 0 1 {name=l152 sig_type=std_logic lab=MG}
C {devices/lab_pin.sym} 420 800 0 0 {name=l153 sig_type=std_logic lab=TRIM2}
C {devices/lab_pin.sym} 460 830 0 1 {name=l154 sig_type=std_logic lab=SG2}
C {devices/lab_pin.sym} 460 800 0 1 {name=l155 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_pmos.sym} 660 800 0 0 {name=MTS2p
l=0.4u
w=2.5u
ng=1
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 680 770 0 1 {name=l156 sig_type=std_logic lab=SG2}
C {devices/lab_pin.sym} 640 800 0 0 {name=l157 sig_type=std_logic lab=TRIMB2}
C {devices/lab_pin.sym} 680 830 0 1 {name=l158 sig_type=std_logic lab=MG}
C {devices/lab_pin.sym} 680 800 0 1 {name=l159 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_pmos.sym} 880 800 0 0 {name=MTO2
l=0.4u
w=2.5u
ng=1
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 900 770 0 1 {name=l160 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 860 800 0 0 {name=l161 sig_type=std_logic lab=TRIM2}
C {devices/lab_pin.sym} 900 830 0 1 {name=l162 sig_type=std_logic lab=SG2}
C {devices/lab_pin.sym} 900 800 0 1 {name=l163 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_pmos.sym} 1100 800 0 0 {name=MTM2
l=4u
w=4u
ng=1
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1120 770 0 1 {name=l164 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 1080 800 0 0 {name=l165 sig_type=std_logic lab=SG2}
C {devices/lab_pin.sym} 1120 830 0 1 {name=l166 sig_type=std_logic lab=BIAS}
C {devices/lab_pin.sym} 1120 800 0 1 {name=l167 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_nmos.sym} 1320 800 0 0 {name=MTS3n
l=0.45u
w=1.25u
ng=1
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1340 770 0 1 {name=l168 sig_type=std_logic lab=MG}
C {devices/lab_pin.sym} 1300 800 0 0 {name=l169 sig_type=std_logic lab=TRIM3}
C {devices/lab_pin.sym} 1340 830 0 1 {name=l170 sig_type=std_logic lab=SG3}
C {devices/lab_pin.sym} 1340 800 0 1 {name=l171 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_pmos.sym} 1540 800 0 0 {name=MTS3p
l=0.4u
w=2.5u
ng=1
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1560 770 0 1 {name=l172 sig_type=std_logic lab=SG3}
C {devices/lab_pin.sym} 1520 800 0 0 {name=l173 sig_type=std_logic lab=TRIMB3}
C {devices/lab_pin.sym} 1560 830 0 1 {name=l174 sig_type=std_logic lab=MG}
C {devices/lab_pin.sym} 1560 800 0 1 {name=l175 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_pmos.sym} 1760 800 0 0 {name=MTO3
l=0.4u
w=2.5u
ng=1
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1780 770 0 1 {name=l176 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 1740 800 0 0 {name=l177 sig_type=std_logic lab=TRIM3}
C {devices/lab_pin.sym} 1780 830 0 1 {name=l178 sig_type=std_logic lab=SG3}
C {devices/lab_pin.sym} 1780 800 0 1 {name=l179 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_pmos.sym} 1980 800 0 0 {name=MTM3
l=4u
w=8u
ng=2
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 2000 770 0 1 {name=l180 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 1960 800 0 0 {name=l181 sig_type=std_logic lab=SG3}
C {devices/lab_pin.sym} 2000 830 0 1 {name=l182 sig_type=std_logic lab=BIAS}
C {devices/lab_pin.sym} 2000 800 0 1 {name=l183 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_nmos.sym} 0 960 0 0 {name=MTS4n
l=0.45u
w=1.25u
ng=1
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 20 930 0 1 {name=l184 sig_type=std_logic lab=MG}
C {devices/lab_pin.sym} -20 960 0 0 {name=l185 sig_type=std_logic lab=TRIM4}
C {devices/lab_pin.sym} 20 990 0 1 {name=l186 sig_type=std_logic lab=SG4}
C {devices/lab_pin.sym} 20 960 0 1 {name=l187 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_pmos.sym} 220 960 0 0 {name=MTS4p
l=0.4u
w=2.5u
ng=1
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 240 930 0 1 {name=l188 sig_type=std_logic lab=SG4}
C {devices/lab_pin.sym} 200 960 0 0 {name=l189 sig_type=std_logic lab=TRIMB4}
C {devices/lab_pin.sym} 240 990 0 1 {name=l190 sig_type=std_logic lab=MG}
C {devices/lab_pin.sym} 240 960 0 1 {name=l191 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_pmos.sym} 440 960 0 0 {name=MTO4
l=0.4u
w=2.5u
ng=1
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 460 930 0 1 {name=l192 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 420 960 0 0 {name=l193 sig_type=std_logic lab=TRIM4}
C {devices/lab_pin.sym} 460 990 0 1 {name=l194 sig_type=std_logic lab=SG4}
C {devices/lab_pin.sym} 460 960 0 1 {name=l195 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_pmos.sym} 660 960 0 0 {name=MTM4
l=4u
w=16u
ng=4
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 680 930 0 1 {name=l196 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 640 960 0 0 {name=l197 sig_type=std_logic lab=SG4}
C {devices/lab_pin.sym} 680 990 0 1 {name=l198 sig_type=std_logic lab=BIAS}
C {devices/lab_pin.sym} 680 960 0 1 {name=l199 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_nmos.sym} 880 960 0 0 {name=MTS5n
l=0.45u
w=1.25u
ng=1
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 900 930 0 1 {name=l200 sig_type=std_logic lab=MG}
C {devices/lab_pin.sym} 860 960 0 0 {name=l201 sig_type=std_logic lab=TRIM5}
C {devices/lab_pin.sym} 900 990 0 1 {name=l202 sig_type=std_logic lab=SG5}
C {devices/lab_pin.sym} 900 960 0 1 {name=l203 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_pmos.sym} 1100 960 0 0 {name=MTS5p
l=0.4u
w=2.5u
ng=1
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1120 930 0 1 {name=l204 sig_type=std_logic lab=SG5}
C {devices/lab_pin.sym} 1080 960 0 0 {name=l205 sig_type=std_logic lab=TRIMB5}
C {devices/lab_pin.sym} 1120 990 0 1 {name=l206 sig_type=std_logic lab=MG}
C {devices/lab_pin.sym} 1120 960 0 1 {name=l207 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_pmos.sym} 1320 960 0 0 {name=MTO5
l=0.4u
w=2.5u
ng=1
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1340 930 0 1 {name=l208 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 1300 960 0 0 {name=l209 sig_type=std_logic lab=TRIM5}
C {devices/lab_pin.sym} 1340 990 0 1 {name=l210 sig_type=std_logic lab=SG5}
C {devices/lab_pin.sym} 1340 960 0 1 {name=l211 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_pmos.sym} 1540 960 0 0 {name=MTM5
l=4u
w=32u
ng=8
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1560 930 0 1 {name=l212 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 1520 960 0 0 {name=l213 sig_type=std_logic lab=SG5}
C {devices/lab_pin.sym} 1560 990 0 1 {name=l214 sig_type=std_logic lab=BIAS}
C {devices/lab_pin.sym} 1560 960 0 1 {name=l215 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_nmos.sym} 1760 960 0 0 {name=MTS6n
l=0.45u
w=1.25u
ng=1
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1780 930 0 1 {name=l216 sig_type=std_logic lab=MG}
C {devices/lab_pin.sym} 1740 960 0 0 {name=l217 sig_type=std_logic lab=TRIM6}
C {devices/lab_pin.sym} 1780 990 0 1 {name=l218 sig_type=std_logic lab=SG6}
C {devices/lab_pin.sym} 1780 960 0 1 {name=l219 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_pmos.sym} 1980 960 0 0 {name=MTS6p
l=0.4u
w=2.5u
ng=1
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 2000 930 0 1 {name=l220 sig_type=std_logic lab=SG6}
C {devices/lab_pin.sym} 1960 960 0 0 {name=l221 sig_type=std_logic lab=TRIMB6}
C {devices/lab_pin.sym} 2000 990 0 1 {name=l222 sig_type=std_logic lab=MG}
C {devices/lab_pin.sym} 2000 960 0 1 {name=l223 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_pmos.sym} 0 1120 0 0 {name=MTO6
l=0.4u
w=2.5u
ng=1
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 20 1090 0 1 {name=l224 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} -20 1120 0 0 {name=l225 sig_type=std_logic lab=TRIM6}
C {devices/lab_pin.sym} 20 1150 0 1 {name=l226 sig_type=std_logic lab=SG6}
C {devices/lab_pin.sym} 20 1120 0 1 {name=l227 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_pmos.sym} 220 1120 0 0 {name=MTM6
l=4u
w=64u
ng=16
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 240 1090 0 1 {name=l228 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 200 1120 0 0 {name=l229 sig_type=std_logic lab=SG6}
C {devices/lab_pin.sym} 240 1150 0 1 {name=l230 sig_type=std_logic lab=BIAS}
C {devices/lab_pin.sym} 240 1120 0 1 {name=l231 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_nmos.sym} 440 1120 0 0 {name=MTS7n
l=0.45u
w=1.25u
ng=1
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 460 1090 0 1 {name=l232 sig_type=std_logic lab=MG}
C {devices/lab_pin.sym} 420 1120 0 0 {name=l233 sig_type=std_logic lab=TRIM7}
C {devices/lab_pin.sym} 460 1150 0 1 {name=l234 sig_type=std_logic lab=SG7}
C {devices/lab_pin.sym} 460 1120 0 1 {name=l235 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_pmos.sym} 660 1120 0 0 {name=MTS7p
l=0.4u
w=2.5u
ng=1
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 680 1090 0 1 {name=l236 sig_type=std_logic lab=SG7}
C {devices/lab_pin.sym} 640 1120 0 0 {name=l237 sig_type=std_logic lab=TRIMB7}
C {devices/lab_pin.sym} 680 1150 0 1 {name=l238 sig_type=std_logic lab=MG}
C {devices/lab_pin.sym} 680 1120 0 1 {name=l239 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_pmos.sym} 880 1120 0 0 {name=MTO7
l=0.4u
w=2.5u
ng=1
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 900 1090 0 1 {name=l240 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 860 1120 0 0 {name=l241 sig_type=std_logic lab=TRIM7}
C {devices/lab_pin.sym} 900 1150 0 1 {name=l242 sig_type=std_logic lab=SG7}
C {devices/lab_pin.sym} 900 1120 0 1 {name=l243 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_pmos.sym} 1100 1120 0 0 {name=MTM7a
l=4u
w=64u
ng=16
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1120 1090 0 1 {name=l244 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 1080 1120 0 0 {name=l245 sig_type=std_logic lab=SG7}
C {devices/lab_pin.sym} 1120 1150 0 1 {name=l246 sig_type=std_logic lab=BIAS}
C {devices/lab_pin.sym} 1120 1120 0 1 {name=l247 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_pmos.sym} 1320 1120 0 0 {name=MTM7b
l=4u
w=64u
ng=16
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1340 1090 0 1 {name=l248 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 1300 1120 0 0 {name=l249 sig_type=std_logic lab=SG7}
C {devices/lab_pin.sym} 1340 1150 0 1 {name=l250 sig_type=std_logic lab=BIAS}
C {devices/lab_pin.sym} 1340 1120 0 1 {name=l251 sig_type=std_logic lab=VDD}
