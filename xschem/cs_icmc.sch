v {xschem version=3.4.4 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
T {CapSense IHP SG13G2 - icmc} 0 -360 0 0 0.8 0.8 {}
C {devices/iopin.sym} 0 -300 0 0 {name=p0 lab=CMS}
C {devices/iopin.sym} 0 -280 0 0 {name=p1 lab=CMSB}
C {devices/iopin.sym} 0 -260 0 0 {name=p2 lab=PHI1}
C {devices/iopin.sym} 0 -240 0 0 {name=p3 lab=PHI1B}
C {devices/iopin.sym} 0 -220 0 0 {name=p4 lab=PHI2}
C {devices/iopin.sym} 0 -200 0 0 {name=p5 lab=SUMN}
C {devices/iopin.sym} 0 -180 0 0 {name=p6 lab=SUMP}
C {devices/iopin.sym} 0 -160 0 0 {name=p7 lab=VDD}
C {devices/iopin.sym} 0 -140 0 0 {name=p8 lab=VREF}
C {devices/iopin.sym} 0 -120 0 0 {name=p9 lab=VSS}
C {sg13g2_pr/rhigh.sym} 0 0 0 0 {name=RNB_0
w=1e-6
l=36.76e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 0 -30 0 1 {name=l0 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 0 30 0 1 {name=l1 sig_type=std_logic lab=RNB_1}
C {sg13g2_pr/rhigh.sym} 220 0 0 0 {name=RNB_1
w=1e-6
l=36.76e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 220 -30 0 1 {name=l2 sig_type=std_logic lab=RNB_1}
C {devices/lab_pin.sym} 220 30 0 1 {name=l3 sig_type=std_logic lab=RNB_2}
C {sg13g2_pr/rhigh.sym} 440 0 0 0 {name=RNB_2
w=1e-6
l=36.76e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 440 -30 0 1 {name=l4 sig_type=std_logic lab=RNB_2}
C {devices/lab_pin.sym} 440 30 0 1 {name=l5 sig_type=std_logic lab=INB}
C {sg13g2_pr/sg13_hv_nmos.sym} 660 0 0 0 {name=MMNB
l=1.2u
w=10u
ng=2
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 680 -30 0 1 {name=l6 sig_type=std_logic lab=INB}
C {devices/lab_pin.sym} 640 0 0 0 {name=l7 sig_type=std_logic lab=INB}
C {devices/lab_pin.sym} 680 30 0 1 {name=l8 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 680 0 0 1 {name=l9 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_nmos.sym} 880 0 0 0 {name=MMEAP
l=1.2u
w=6u
ng=2
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 900 -30 0 1 {name=l10 sig_type=std_logic lab=IMP}
C {devices/lab_pin.sym} 860 0 0 0 {name=l11 sig_type=std_logic lab=VREF}
C {devices/lab_pin.sym} 900 30 0 1 {name=l12 sig_type=std_logic lab=ITP}
C {devices/lab_pin.sym} 900 0 0 1 {name=l13 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_nmos.sym} 1100 0 0 0 {name=MMEBP
l=1.2u
w=6u
ng=2
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1120 -30 0 1 {name=l14 sig_type=std_logic lab=ICUR}
C {devices/lab_pin.sym} 1080 0 0 0 {name=l15 sig_type=std_logic lab=SUMP}
C {devices/lab_pin.sym} 1120 30 0 1 {name=l16 sig_type=std_logic lab=ITP}
C {devices/lab_pin.sym} 1120 0 0 1 {name=l17 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_nmos.sym} 1320 0 0 0 {name=MMESP
l=0.45u
w=4u
ng=1
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1340 -30 0 1 {name=l18 sig_type=std_logic lab=ITP}
C {devices/lab_pin.sym} 1300 0 0 0 {name=l19 sig_type=std_logic lab=CMS}
C {devices/lab_pin.sym} 1340 30 0 1 {name=l20 sig_type=std_logic lab=ISP}
C {devices/lab_pin.sym} 1340 0 0 1 {name=l21 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_nmos.sym} 1540 0 0 0 {name=MMEIP
l=4u
w=1.5u
ng=1
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1560 -30 0 1 {name=l22 sig_type=std_logic lab=ISP}
C {devices/lab_pin.sym} 1520 0 0 0 {name=l23 sig_type=std_logic lab=INB}
C {devices/lab_pin.sym} 1560 30 0 1 {name=l24 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 1560 0 0 1 {name=l25 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_pmos.sym} 1760 0 0 0 {name=MMEMP
l=2u
w=6u
ng=2
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1780 -30 0 1 {name=l26 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 1740 0 0 0 {name=l27 sig_type=std_logic lab=IMP}
C {devices/lab_pin.sym} 1780 30 0 1 {name=l28 sig_type=std_logic lab=IMP}
C {devices/lab_pin.sym} 1780 0 0 1 {name=l29 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_pmos.sym} 1980 0 0 0 {name=MMEOP
l=2u
w=6u
ng=2
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 2000 -30 0 1 {name=l30 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 1960 0 0 0 {name=l31 sig_type=std_logic lab=IMP}
C {devices/lab_pin.sym} 2000 30 0 1 {name=l32 sig_type=std_logic lab=ICUR}
C {devices/lab_pin.sym} 2000 0 0 1 {name=l33 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_nmos.sym} 0 160 0 0 {name=MMEAN
l=1.2u
w=6u
ng=2
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 20 130 0 1 {name=l34 sig_type=std_logic lab=IMN}
C {devices/lab_pin.sym} -20 160 0 0 {name=l35 sig_type=std_logic lab=VREF}
C {devices/lab_pin.sym} 20 190 0 1 {name=l36 sig_type=std_logic lab=ITN}
C {devices/lab_pin.sym} 20 160 0 1 {name=l37 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_nmos.sym} 220 160 0 0 {name=MMEBN
l=1.2u
w=6u
ng=2
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 240 130 0 1 {name=l38 sig_type=std_logic lab=ICUR}
C {devices/lab_pin.sym} 200 160 0 0 {name=l39 sig_type=std_logic lab=SUMN}
C {devices/lab_pin.sym} 240 190 0 1 {name=l40 sig_type=std_logic lab=ITN}
C {devices/lab_pin.sym} 240 160 0 1 {name=l41 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_nmos.sym} 440 160 0 0 {name=MMESN
l=0.45u
w=4u
ng=1
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 460 130 0 1 {name=l42 sig_type=std_logic lab=ITN}
C {devices/lab_pin.sym} 420 160 0 0 {name=l43 sig_type=std_logic lab=CMS}
C {devices/lab_pin.sym} 460 190 0 1 {name=l44 sig_type=std_logic lab=ISN}
C {devices/lab_pin.sym} 460 160 0 1 {name=l45 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_nmos.sym} 660 160 0 0 {name=MMEIN
l=4u
w=1.5u
ng=1
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 680 130 0 1 {name=l46 sig_type=std_logic lab=ISN}
C {devices/lab_pin.sym} 640 160 0 0 {name=l47 sig_type=std_logic lab=INB}
C {devices/lab_pin.sym} 680 190 0 1 {name=l48 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 680 160 0 1 {name=l49 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_pmos.sym} 880 160 0 0 {name=MMEMN
l=2u
w=6u
ng=2
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 900 130 0 1 {name=l50 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 860 160 0 0 {name=l51 sig_type=std_logic lab=IMN}
C {devices/lab_pin.sym} 900 190 0 1 {name=l52 sig_type=std_logic lab=IMN}
C {devices/lab_pin.sym} 900 160 0 1 {name=l53 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_pmos.sym} 1100 160 0 0 {name=MMEON
l=2u
w=6u
ng=2
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1120 130 0 1 {name=l54 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 1080 160 0 0 {name=l55 sig_type=std_logic lab=IMN}
C {devices/lab_pin.sym} 1120 190 0 1 {name=l56 sig_type=std_logic lab=ICUR}
C {devices/lab_pin.sym} 1120 160 0 1 {name=l57 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_nmos.sym} 1320 160 0 0 {name=MSACn
l=0.45u
w=2u
ng=1
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1340 130 0 1 {name=l58 sig_type=std_logic lab=ICUR}
C {devices/lab_pin.sym} 1300 160 0 0 {name=l59 sig_type=std_logic lab=CMS}
C {devices/lab_pin.sym} 1340 190 0 1 {name=l60 sig_type=std_logic lab=ACC}
C {devices/lab_pin.sym} 1340 160 0 1 {name=l61 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_pmos.sym} 1540 160 0 0 {name=MSACp
l=0.4u
w=4u
ng=1
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1560 130 0 1 {name=l62 sig_type=std_logic lab=ACC}
C {devices/lab_pin.sym} 1520 160 0 0 {name=l63 sig_type=std_logic lab=CMSB}
C {devices/lab_pin.sym} 1560 190 0 1 {name=l64 sig_type=std_logic lab=ICUR}
C {devices/lab_pin.sym} 1560 160 0 1 {name=l65 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_nmos.sym} 1760 160 0 0 {name=MSDPn
l=0.45u
w=2u
ng=1
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1780 130 0 1 {name=l66 sig_type=std_logic lab=IDRV}
C {devices/lab_pin.sym} 1740 160 0 0 {name=l67 sig_type=std_logic lab=CMSB}
C {devices/lab_pin.sym} 1780 190 0 1 {name=l68 sig_type=std_logic lab=ICUR}
C {devices/lab_pin.sym} 1780 160 0 1 {name=l69 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_pmos.sym} 1980 160 0 0 {name=MSDPp
l=0.4u
w=4u
ng=1
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 2000 130 0 1 {name=l70 sig_type=std_logic lab=ICUR}
C {devices/lab_pin.sym} 1960 160 0 0 {name=l71 sig_type=std_logic lab=CMS}
C {devices/lab_pin.sym} 2000 190 0 1 {name=l72 sig_type=std_logic lab=IDRV}
C {devices/lab_pin.sym} 2000 160 0 1 {name=l73 sig_type=std_logic lab=VDD}
C {sg13g2_pr/cap_cmim.sym} 0 320 0 0 {name=CACC
model=cap_cmim
w=29.81e-6
l=29.81e-6
m=27
mm_ok=0
spiceprefix=X}
C {devices/lab_pin.sym} 0 290 0 1 {name=l74 sig_type=std_logic lab=ACC}
C {devices/lab_pin.sym} 0 350 0 1 {name=l75 sig_type=std_logic lab=VDD}
C {sg13g2_pr/cap_cmim.sym} 220 320 0 0 {name=CHLD
model=cap_cmim
w=29.81e-6
l=29.81e-6
m=3
mm_ok=0
spiceprefix=X}
C {devices/lab_pin.sym} 220 290 0 1 {name=l76 sig_type=std_logic lab=HOLD}
C {devices/lab_pin.sym} 220 350 0 1 {name=l77 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_nmos.sym} 440 320 0 0 {name=MMCLN
l=2u
w=1.25u
ng=1
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 460 290 0 1 {name=l78 sig_type=std_logic lab=VREF}
C {devices/lab_pin.sym} 420 320 0 0 {name=l79 sig_type=std_logic lab=VREF}
C {devices/lab_pin.sym} 460 350 0 1 {name=l80 sig_type=std_logic lab=ACC}
C {devices/lab_pin.sym} 460 320 0 1 {name=l81 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_pmos.sym} 660 320 0 0 {name=MMCLP
l=2u
w=1.25u
ng=1
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 680 290 0 1 {name=l82 sig_type=std_logic lab=VREF}
C {devices/lab_pin.sym} 640 320 0 0 {name=l83 sig_type=std_logic lab=VREF}
C {devices/lab_pin.sym} 680 350 0 1 {name=l84 sig_type=std_logic lab=ACC}
C {devices/lab_pin.sym} 680 320 0 1 {name=l85 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_nmos.sym} 880 320 0 0 {name=MSHDn
l=0.45u
w=2u
ng=1
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 900 290 0 1 {name=l86 sig_type=std_logic lab=ACC}
C {devices/lab_pin.sym} 860 320 0 0 {name=l87 sig_type=std_logic lab=PHI1}
C {devices/lab_pin.sym} 900 350 0 1 {name=l88 sig_type=std_logic lab=HOLD}
C {devices/lab_pin.sym} 900 320 0 1 {name=l89 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_pmos.sym} 1100 320 0 0 {name=MSHDp
l=0.4u
w=4u
ng=1
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1120 290 0 1 {name=l90 sig_type=std_logic lab=HOLD}
C {devices/lab_pin.sym} 1080 320 0 0 {name=l91 sig_type=std_logic lab=PHI1B}
C {devices/lab_pin.sym} 1120 350 0 1 {name=l92 sig_type=std_logic lab=ACC}
C {devices/lab_pin.sym} 1120 320 0 1 {name=l93 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_nmos.sym} 1320 320 0 0 {name=MMBL
l=1.2u
w=10u
ng=2
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1340 290 0 1 {name=l94 sig_type=std_logic lab=BL}
C {devices/lab_pin.sym} 1300 320 0 0 {name=l95 sig_type=std_logic lab=IDRV}
C {devices/lab_pin.sym} 1340 350 0 1 {name=l96 sig_type=std_logic lab=BT}
C {devices/lab_pin.sym} 1340 320 0 1 {name=l97 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_nmos.sym} 1540 320 0 0 {name=MMBR
l=1.2u
w=10u
ng=2
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1560 290 0 1 {name=l98 sig_type=std_logic lab=BG}
C {devices/lab_pin.sym} 1520 320 0 0 {name=l99 sig_type=std_logic lab=HOLD}
C {devices/lab_pin.sym} 1560 350 0 1 {name=l100 sig_type=std_logic lab=BT}
C {devices/lab_pin.sym} 1560 320 0 1 {name=l101 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_nmos.sym} 1760 320 0 0 {name=MMBT
l=2.4u
w=4u
ng=1
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1780 290 0 1 {name=l102 sig_type=std_logic lab=BT}
C {devices/lab_pin.sym} 1740 320 0 0 {name=l103 sig_type=std_logic lab=INB}
C {devices/lab_pin.sym} 1780 350 0 1 {name=l104 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 1780 320 0 1 {name=l105 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_pmos.sym} 1980 320 0 0 {name=MMBP1
l=1.6u
w=5u
ng=1
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 2000 290 0 1 {name=l106 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 1960 320 0 0 {name=l107 sig_type=std_logic lab=BL}
C {devices/lab_pin.sym} 2000 350 0 1 {name=l108 sig_type=std_logic lab=BL}
C {devices/lab_pin.sym} 2000 320 0 1 {name=l109 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_pmos.sym} 0 480 0 0 {name=MMBP2
l=1.6u
w=5u
ng=1
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 20 450 0 1 {name=l110 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} -20 480 0 0 {name=l111 sig_type=std_logic lab=BL}
C {devices/lab_pin.sym} 20 510 0 1 {name=l112 sig_type=std_logic lab=BG}
C {devices/lab_pin.sym} 20 480 0 1 {name=l113 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_pmos.sym} 220 480 0 0 {name=MMBO
l=0.8u
w=50u
ng=10
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 240 450 0 1 {name=l114 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 200 480 0 0 {name=l115 sig_type=std_logic lab=BG}
C {devices/lab_pin.sym} 240 510 0 1 {name=l116 sig_type=std_logic lab=IDRV}
C {devices/lab_pin.sym} 240 480 0 1 {name=l117 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_nmos.sym} 440 480 0 0 {name=MMBS
l=2.4u
w=6u
ng=2
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 460 450 0 1 {name=l118 sig_type=std_logic lab=IDRV}
C {devices/lab_pin.sym} 420 480 0 0 {name=l119 sig_type=std_logic lab=INB}
C {devices/lab_pin.sym} 460 510 0 1 {name=l120 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 460 480 0 1 {name=l121 sig_type=std_logic lab=VSS}
C {sg13g2_pr/cap_cmim.sym} 660 480 0 0 {name=CBF
model=cap_cmim
w=23.09e-6
l=23.09e-6
m=2
mm_ok=0
spiceprefix=X}
C {devices/lab_pin.sym} 660 450 0 1 {name=l122 sig_type=std_logic lab=IDRV}
C {devices/lab_pin.sym} 660 510 0 1 {name=l123 sig_type=std_logic lab=BG}
C {sg13g2_pr/sg13_hv_pmos.sym} 880 480 0 0 {name=MITBp
l=0.4u
w=3u
ng=1
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 900 450 0 1 {name=l124 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 860 480 0 0 {name=l125 sig_type=std_logic lab=PHI2}
C {devices/lab_pin.sym} 900 510 0 1 {name=l126 sig_type=std_logic lab=TXBB}
C {devices/lab_pin.sym} 900 480 0 1 {name=l127 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_nmos.sym} 1100 480 0 0 {name=MITBn
l=0.45u
w=1.5u
ng=1
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1120 450 0 1 {name=l128 sig_type=std_logic lab=TXBB}
C {devices/lab_pin.sym} 1080 480 0 0 {name=l129 sig_type=std_logic lab=PHI2}
C {devices/lab_pin.sym} 1120 510 0 1 {name=l130 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 1120 480 0 1 {name=l131 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_pmos.sym} 1320 480 0 0 {name=MITAp
l=0.4u
w=12u
ng=3
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1340 450 0 1 {name=l132 sig_type=std_logic lab=VDD}
C {devices/lab_pin.sym} 1300 480 0 0 {name=l133 sig_type=std_logic lab=TXBB}
C {devices/lab_pin.sym} 1340 510 0 1 {name=l134 sig_type=std_logic lab=TXAA}
C {devices/lab_pin.sym} 1340 480 0 1 {name=l135 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_nmos.sym} 1540 480 0 0 {name=MITAn
l=0.45u
w=6u
ng=2
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1560 450 0 1 {name=l136 sig_type=std_logic lab=TXAA}
C {devices/lab_pin.sym} 1520 480 0 0 {name=l137 sig_type=std_logic lab=TXBB}
C {devices/lab_pin.sym} 1560 510 0 1 {name=l138 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 1560 480 0 1 {name=l139 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_nmos.sym} 1760 480 0 0 {name=MST1n
l=0.45u
w=6u
ng=2
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 1780 450 0 1 {name=l140 sig_type=std_logic lab=IDRV}
C {devices/lab_pin.sym} 1740 480 0 0 {name=l141 sig_type=std_logic lab=TXAA}
C {devices/lab_pin.sym} 1780 510 0 1 {name=l142 sig_type=std_logic lab=EDT}
C {devices/lab_pin.sym} 1780 480 0 1 {name=l143 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_pmos.sym} 1980 480 0 0 {name=MST1p
l=0.4u
w=12u
ng=3
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 2000 450 0 1 {name=l144 sig_type=std_logic lab=EDT}
C {devices/lab_pin.sym} 1960 480 0 0 {name=l145 sig_type=std_logic lab=TXBB}
C {devices/lab_pin.sym} 2000 510 0 1 {name=l146 sig_type=std_logic lab=IDRV}
C {devices/lab_pin.sym} 2000 480 0 1 {name=l147 sig_type=std_logic lab=VDD}
C {sg13g2_pr/sg13_hv_nmos.sym} 0 640 0 0 {name=MST0n
l=0.45u
w=6u
ng=2
m=1
mm_ok=0
model=sg13_hv_nmos
spiceprefix=X
}
C {devices/lab_pin.sym} 20 610 0 1 {name=l148 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} -20 640 0 0 {name=l149 sig_type=std_logic lab=TXBB}
C {devices/lab_pin.sym} 20 670 0 1 {name=l150 sig_type=std_logic lab=EDT}
C {devices/lab_pin.sym} 20 640 0 1 {name=l151 sig_type=std_logic lab=VSS}
C {sg13g2_pr/sg13_hv_pmos.sym} 220 640 0 0 {name=MST0p
l=0.4u
w=12u
ng=3
m=1
mm_ok=0
model=sg13_hv_pmos
spiceprefix=X
}
C {devices/lab_pin.sym} 240 610 0 1 {name=l152 sig_type=std_logic lab=EDT}
C {devices/lab_pin.sym} 200 640 0 0 {name=l153 sig_type=std_logic lab=TXAA}
C {devices/lab_pin.sym} 240 670 0 1 {name=l154 sig_type=std_logic lab=VSS}
C {devices/lab_pin.sym} 240 640 0 1 {name=l155 sig_type=std_logic lab=VDD}
C {sg13g2_pr/rhigh.sym} 440 640 0 0 {name=RET
w=1e-6
l=2.06e-6
model=rhigh
body=VSS
spiceprefix=X
b=0
m=1
mm_ok=0
}
C {devices/lab_pin.sym} 440 610 0 1 {name=l156 sig_type=std_logic lab=EDT}
C {devices/lab_pin.sym} 440 670 0 1 {name=l157 sig_type=std_logic lab=CMX}
C {sg13g2_pr/cap_cmim.sym} 660 640 0 0 {name=CMP
model=cap_cmim
w=28.54e-6
l=28.54e-6
m=9
mm_ok=0
spiceprefix=X}
C {devices/lab_pin.sym} 660 610 0 1 {name=l158 sig_type=std_logic lab=SUMP}
C {devices/lab_pin.sym} 660 670 0 1 {name=l159 sig_type=std_logic lab=CMX}
C {sg13g2_pr/cap_cmim.sym} 880 640 0 0 {name=CMN
model=cap_cmim
w=28.54e-6
l=28.54e-6
m=9
mm_ok=0
spiceprefix=X}
C {devices/lab_pin.sym} 880 610 0 1 {name=l160 sig_type=std_logic lab=SUMN}
C {devices/lab_pin.sym} 880 670 0 1 {name=l161 sig_type=std_logic lab=CMX}
