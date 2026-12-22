"""Single source of truth for the CapSense analog core in IHP SG13G2.

Every device of the core is created here once.  The simulation netlist, the LVS
reference netlist and the layout generator all read the same list, so they can
not drift apart.  Comments give the device number in the SCL netlist
(Fully_Integrated_Design/OS0223/v3/core.spice).

Units: um.  MOS w is the TOTAL width, ng the number of fingers.
"""
from collections import namedtuple
Mos = namedtuple("Mos", "name kind d g s b w l ng blk")
Cap = namedtuple("Cap", "name p n w l m blk")
Res = namedtuple("Res", "name a b w l blk")
Dio = namedtuple("Dio", "name a k w l blk")        # antenna diode, a = substrate

LN, LP = 0.45, 0.40          # logic / switch channel lengths (HV minimum)
RSQ = 1360.0                 # rhigh nominal sheet resistance
CAREA = 1.5e-3               # cap_cmim pF/um^2

P = dict(                    # everything that was tuned for the 3.3 V port
    rnb_icm=150e3, rnb_bias=375e3, rfb1=75e3, rfb2=375e3, rset=375e3, rvbp=260e3,
    rlp=466e3, rsense=150e3, mei=1.5, rdel=125e3, cdel=0.3, redge_r=4.1e3, redge_t=2.8e3, rxref=1,
    cs=10.0, cfb=3.5, ccm=11.0, cload=5.3, ccmfb=4.5, s1=(2.5, 5.0), s3=(5.0, 3.0), s4=(5.0, 5.0),
    cacc=36.0, chold=4.0, cbuf=1.6, cref=4.2,
    cdiv=13.4, cmid=21.3, cq=10.7, craw=26.6, cpole=16.0, cctl=28.0,
)

def build(p=P):
    D, blk = [], [""]
    def n(name, d, g, s, w, l=LN, ng=None, b="VSS"):
        D.append(Mos(name, "n", d, g, s, b, w, l, ng or max(1, int(-(-w // 5.0))), blk[0]))
    def pm(name, d, g, s, w, l=LP, ng=None, b="VDD"):
        D.append(Mos(name, "p", d, g, s, b, w, l, ng or max(1, int(-(-w // 5.0))), blk[0]))
    def cap(name, a, b, pf, wmax=30.0):
        """MIM bank of identical square units.  a = top plate (low parasitic):
        always the charge-sensitive node; b = bottom plate."""
        area = pf / CAREA
        m = max(1, int(-(-area // (wmax * wmax))))
        side = round((area / m) ** 0.5 / 0.01) * 0.01
        D.append(Cap(name, a, b, round(side, 2), round(side, 2), m, blk[0]))
    def res(name, a, b, r, w=1.0, lmax=48.0):
        ltot = r / RSQ * w
        k = max(1, int(-(-ltot // lmax)))
        l = round(ltot / k / 0.01) * 0.01
        nets = [a] + [f"{name}_{i}" for i in range(1, k)] + [b]
        for i in range(k):
            D.append(Res(f"{name}_{i}" if k > 1 else name, nets[i], nets[i+1], w, round(l, 2), blk[0]))
    def inv(name, a, y, wn, wp, ln=LN, lp=LP):
        pm(name + "p", y, a, "VDD", wp, lp); n(name + "n", y, a, "VSS", wn, ln)
    def tg(name, a, b, on, onb, wn=5.0, wp=10.0):
        n(name + "n", a, on, b, wn); pm(name + "p", a, onb, b, wp)

    # ------------------------------------------------ switched-capacitor front end
    blk[0] = "frontend"
    for x in "PN":
        SENS, TX, RX, SUM, OUT = (f"{k}{x}" for k in ("SENS", "TX", "RX", "SUM", "OUT"))
        tg(f"S1{x}", SENS, TX, "PHI2", "PHI2B", *p["s1"])   # M56/57, slower edge
        tg(f"S2{x}", SENS, "VSS", "PHI1", "PHI1B")    # M58/59
        tg(f"S3{x}", TX, "VDD", "PHI1", "PHI1B", *p["s3"])  # M60/61, small P: less injection
        # M62/63 reset RX to VSS in the SCL chip.  At 3.3 V that threw TX to
        # ~4.3 V when PHIT closed (RX jumps to the common mode while TX floats).
        # Resetting RX to VREF removes the jump at its source.
        tg(f"S4{x}", RX, "VREF" if p.get("rxref", 1) else "VSS", "PHI1", "PHI1B", *p["s4"])
        tg(f"S5{x}", RX, SUM, "PHIT", "PHITB")        # M64/65
        tg(f"S6{x}", SUM, OUT, "PHI1", "PHI1B")       # M66/67
        cap(f"CS{x}", RX, TX, p["cs"])                # M293/294
        cap(f"CFB{x}", SUM, OUT, p["cfb"])            # M418/419 (series MOS pair)
        cap(f"CLD{x}", OUT, "VSS", p["cload"])        # M297/298

    # ------------------------------------------------ telescopic OTA + CMFB
    blk[0] = "ota"
    n("MBIAS", "BIAS", "BIAS", "VSS", 10, 1.6, 2)     # M41
    n("MTAIL", "TAIL", "BIAS", "VSS", 40, 1.6, 8)     # M28
    for x, y in (("P", "N"), ("N", "P")):
        # each half device is split in two so that the pair is placed A B B A
        for h in "ab":
            n(f"MIN{x}{h}", f"X{x}", f"SUM{x}", "TAIL", 5.0, 1.2, 1)     # M6/47
            n(f"MNC{x}{h}", f"OUT{x}", "VBN", f"X{x}", 10, 1.2, 2)       # M14/25
            pm(f"MPL{x}{h}", f"Y{x}", "PC", "VDD", 10, 1.6, 2)           # M7/34
            pm(f"MPC{x}{h}", f"OUT{x}", "VBP", f"Y{x}", 15, 1.2, 3)      # M30/31
        n(f"MSF{x}", "VDD", f"OUT{x}", f"F{x}", 20, 0.8, 4)              # M0/52,15/53
        n(f"MSS{x}", f"F{x}", "BIAS", "VSS", 10, 1.6, 2)                 # M21/26
        res(f"RSN{x}", f"F{x}", "SENSE", p["rsense"])                    # M54/55
        cap(f"CC{x}", f"OUT{x}", "PC", p["ccmfb"])                       # 24 MOS units
    n("MSFR", "VDD", "VREF", "FR", 20, 0.8, 4)        # M19/27
    n("MSSR", "FR", "BIAS", "VSS", 10, 1.6, 2)        # M29
    n("MB1", "PB", "BIAS", "VSS", 5, 1.6, 1)          # M3
    pm("MB2", "PB", "PB", "VDD", 10, 1.6, 2)          # M32
    pm("MET", "ETAIL", "PB", "VDD", 5, 1.6, 1)        # M33
    pm("ME1", "D1", "SENSE", "ETAIL", 2.5, 1.2, 1)    # M23
    pm("ME2", "D2", "FR", "ETAIL", 2.5, 1.2, 1)       # M50
    n("MD1", "D1", "D1", "VSS", 5, 1.6, 1)            # M5
    n("MD2", "PC", "D1", "VSS", 5, 1.6, 1)            # M22
    n("MD3", "D2", "D2", "VSS", 5, 1.6, 1)            # M13
    n("MD4", "D3", "D2", "VSS", 5, 1.6, 1)            # M24
    pm("MD5", "D3", "D3", "VDD", 5, 1.6, 1)           # M16
    pm("MD6", "PC", "D3", "VDD", 5, 1.6, 1)           # M51

    # ------------------------------------------------ input common-mode control
    blk[0] = "icmc"
    res("RNB", "VDD", "INB", p["rnb_icm"])            # XR105
    n("MNB", "INB", "INB", "VSS", 10, 1.2, 2)         # M106
    for x in "PN":
        n(f"MEA{x}", f"IM{x}", "VREF", f"IT{x}", 6, 1.2, 2)       # M107/113
        n(f"MEB{x}", "ICUR", f"SUM{x}", f"IT{x}", 6, 1.2, 2)      # M108/114
        n(f"MES{x}", f"IT{x}", "CMS", f"IS{x}", 4, LN, 1)         # M109/115
        n(f"MEI{x}", f"IS{x}", "INB", "VSS", p["mei"], 4.0, 1)   # M110/116
        pm(f"MEM{x}", f"IM{x}", f"IM{x}", "VDD", 6, 2.0, 2)       # M111/117
        pm(f"MEO{x}", "ICUR", f"IM{x}", "VDD", 6, 2.0, 2)         # M112/118
    tg("SAC", "ICUR", "ACC", "CMS", "CMSB", 2, 4)     # M119/120
    tg("SDP", "IDRV", "ICUR", "CMSB", "CMS", 2, 4)    # M121/122
    cap("CACC", "ACC", "VDD", p["cacc"])              # M123
    cap("CHLD", "HOLD", "VDD", p["chold"])            # M124
    n("MCLN", "VREF", "VREF", "ACC", 1.25, 2.0, 1)    # M125
    pm("MCLP", "ACC", "VREF", "VREF", 1.25, 2.0, 1)   # M126
    tg("SHD", "ACC", "HOLD", "PHI1", "PHI1B", 2, 4)   # M127/128
    n("MBL", "BL", "IDRV", "BT", 10, 1.2, 2)          # M129
    n("MBR", "BG", "HOLD", "BT", 10, 1.2, 2)          # M130
    n("MBT", "BT", "INB", "VSS", 4, 2.4, 1)           # M131
    pm("MBP1", "BL", "BL", "VDD", 5, 1.6, 1)          # M132
    pm("MBP2", "BG", "BL", "VDD", 5, 1.6, 1)          # M133
    pm("MBO", "IDRV", "BG", "VDD", 50, 0.8, 10)       # M134
    n("MBS", "IDRV", "INB", "VSS", 6, 2.4, 2)         # M135
    cap("CBF", "IDRV", "BG", p["cbuf"])               # M136
    inv("ITB", "PHI2", "TXBB", 1.5, 3)                # M137/138
    inv("ITA", "TXBB", "TXAA", 6, 12)                 # M139/140
    if not p.get("rxref", 1):                         # only needed to cancel the RX jump
        tg("SR1", "IDRV", "EDR", "PHIT", "PHITB", 6, 12)  # M141/142
        tg("SR0", "VSS", "EDR", "PHITB", "PHIT", 6, 12)   # M143/144
        res("RER", "EDR", "CMX", p["redge_r"])            # XR149
    tg("ST1", "IDRV", "EDT", "TXAA", "TXBB", 6, 12)   # M145/146
    tg("ST0", "VSS", "EDT", "TXBB", "TXAA", 6, 12)    # M147/148
    res("RET", "EDT", "CMX", p["redge_t"])            # XR150
    cap("CMP", "SUMP", "CMX", p["ccm"])               # M151
    cap("CMN", "SUMN", "CMX", p["ccm"])               # M152

    # ------------------------------------------------ mid-rail reference
    blk[0] = "reference"
    inv("RCB", "CLKA", "RCKB", 1.25, 2.5)             # M153/154
    # M155/156: the 16 um long delay inverter (load M157).  In thick-oxide 130 nm its gate
    # charge kicks the output far outside the rails, so the delay is an RC instead.
    inv("RDL", "CLKA", "RDLA", 1.25, 2.5)
    res("RDR", "RDLA", "RDLB", p["rdel"], 0.5)
    cap("CDL", "RDLB", "VSS", p["cdel"])
    inv("RD1", "RDLB", "RDLY", 1.25, 2.5)
    inv("RD2", "RDLY", "RDLI", 1.25, 2.5)
    pm("RNAp", "LOB", "RCKB", "VDD", 2.5); pm("RNBp", "LOB", "RDLI", "VDD", 2.5)
    n("RNAn", "LOB", "RCKB", "RST0", 2.5); n("RNBn", "RST0", "RDLI", "VSS", 2.5)
    pm("RHAp", "HIB", "CLKA", "VDD", 2.5); pm("RHBp", "HIB", "RDLY", "VDD", 2.5)
    n("RHAn", "HIB", "CLKA", "RST1", 2.5); n("RHBn", "RST1", "RDLY", "VSS", 2.5)
    inv("RLO", "LOB", "LO", 1.25, 2.5)
    inv("RHI", "HIB", "HI", 1.25, 2.5)
    tg("RV1", "CT", "MID", "LO", "LOB", 1.25, 2.5)    # M174/175
    tg("RV2", "CB", "VSS", "LO", "LOB", 1.25, 2.5)
    tg("RV3", "CT", "VDD", "HI", "HIB", 1.25, 2.5)
    tg("RV4", "CB", "MID", "HI", "HIB", 1.25, 2.5)
    cap("CDV", "CT", "CB", p["cdiv"])                 # M182
    cap("CMD", "MID", "VSS", p["cmid"])               # M183
    pm("MVN1", "RNB", "RNB", "VDD", 1.25, 9.0, 1)     # M184
    n("MVN2", "RNB", "RNB", "VSS", 10, 1.2, 2)        # M185
    n("MVL", "VL", "VREF", "VT", 10, 1.2, 2)          # M186
    n("MVR", "VG", "MID", "VT", 10, 1.2, 2)           # M187
    n("MVT", "VT", "RNB", "VSS", 4, 2.4, 1)           # M188
    pm("MVP1", "VL", "VL", "VDD", 5, 1.6, 1)
    pm("MVP2", "VG", "VL", "VDD", 5, 1.6, 1)
    pm("MVO", "VREF", "VG", "VDD", 50, 0.8, 10)       # M191
    n("MVS", "VREF", "RNB", "VSS", 30, 2.4, 6)        # M192
    cap("CVF", "VREF", "VG", p["cbuf"])               # M193
    cap("CVR", "VREF", "VDD", p["cref"])              # M194

    # ------------------------------------------------ switched-capacitor IREF + trim
    blk[0] = "iref"
    tg("QA1", "QA", "VDD", "HI", "HIB", 1.25, 2.5); tg("QA2", "QA", "RAW", "LO", "LOB", 1.25, 2.5)
    tg("QB1", "QB", "VDD", "LO", "LOB", 1.25, 2.5); tg("QB2", "QB", "RAW", "HI", "HIB", 1.25, 2.5)
    cap("CQA", "QA", "VSS", p["cq"]); cap("CQB", "QB", "VSS", p["cq"])   # M203/204
    n("MRW", "RAW", "RAW", "VSS", 1.25, 4.0, 1)       # M205
    cap("CRW", "RAW", "VSS", p["craw"])               # M206
    res("RL1", "RAW", "POLE", 3 * p["rlp"], 0.5)      # M207-209
    res("RL2", "POLE", "CTL", 3 * p["rlp"], 0.5)      # M210-212
    cap("CPL", "POLE", "VSS", p["cpole"])             # M213
    cap("CCT", "CTL", "VSS", p["cctl"])               # M214
    n("MIV", "MG", "CTL", "VSS", 8.75, 4.0, 7)        # M215 (7 units)
    # CTL has only MIM plates, a poly resistor and gates on it: without a junction the
    # TopMetal area violates the antenna rule, so it gets a minimum diode (new device).
    D.append(Dio("DCTL", "VSS", "CTL", 0.78, 0.78, blk[0]))
    # PMOS mirror: 1 unit = W/L 1/4, was 2.5/16. One 4 um finger = 4 units.
    # split into 16-finger tiles that the layout interleaves for matching
    for h in "abcd": pm("MMR" + h, "MG", "MG", "VDD", 64, 4.0, 16)      # M216 (256 units)
    for h in "ab": pm("MMF" + h, "BIAS", "MG", "VDD", 64, 4.0, 16)      # M217 (128 units)
    for i in range(8):
        T, TB, SG = f"TRIM{i}", f"TRIMB{i}", f"SG{i}"
        u = 1 << i
        tg(f"TS{i}", "MG", SG, T, TB, 1.25, 2.5)                          # M220/221
        pm(f"TO{i}", SG, T, "VDD", 2.5)                                   # M222
        for h in ("ab" if i == 7 else [""]):                              # M223...
            w = u / (2 if i == 7 else 1)
            pm(f"TM{i}{h}", "BIAS", SG, "VDD", w, 4.0, max(1, int(w) // 4))

    # ------------------------------------------------ OTA cascode bias
    blk[0] = "bias"
    res("RBN", "VDD", "BNB", p["rnb_bias"])           # XR266
    n("MBN", "BNB", "BNB", "VSS", 10, 1.2, 2)         # M267
    for k, fb, out in (("U", "BFB", "VBN"), ("W", "BSE", "BGT")):         # M268-275, M278-285
        n(f"B{k}T", f"B{k}t", "BNB", "VSS", 3.75, 1.2, 1)
        n(f"B{k}L", f"B{k}l", fb, f"B{k}t", 7.5, 1.2, 2)
        n(f"B{k}R", f"B{k}g", "VREF", f"B{k}t", 7.5, 1.2, 2)
        pm(f"B{k}P1", f"B{k}l", f"B{k}l", "VDD", 3.75, 1.2, 1)
        pm(f"B{k}P2", f"B{k}g", f"B{k}l", "VDD", 3.75, 1.2, 1)
        pm(f"B{k}O", out, f"B{k}g", "VDD", 5, 1.2, 1)
        n(f"B{k}S", out, "BNB", "VSS", 7.5, 1.2, 2)
        cap(f"CB{k}", out, f"B{k}g", 2.2)
    res("RF1", "VBN", "BFB", p["rfb1"])               # XR276
    res("RF2", "BFB", "VSS", p["rfb2"])               # XR277
    n("MSET", "BPR", "BGT", "BSE", 12, 2.0, 3)        # M286
    res("RST", "BSE", "VSS", p["rset"])               # XR287
    pm("MP1", "BPR", "BPR", "VDD", 9, 6.0, 2)         # M288
    pm("MP2", "BNP", "BPR", "VDD", 9, 6.0, 2)         # M289
    n("MN1", "BNP", "BNP", "VSS", 7.5, 7.0, 2)        # M290
    n("MN2", "VBP", "BNP", "VSS", 7.5, 7.0, 2)        # M291
    res("RBP", "VDD", "VBP", p["rvbp"])               # XR292

    # ------------------------------------------------ 1.2 V -> 3.3 V shifters, drivers
    blk[0] = "clock"
    def ls(name, a, ab, q, qb):
        n(name + "n1", qb, a, "VSS", 5, LN, 1); n(name + "n2", q, ab, "VSS", 5, LN, 1)
        pm(name + "p1", qb, q, "VDD", 0.8, LP, 1); pm(name + "p2", q, qb, "VDD", 0.8, LP, 1)
    for ph in ("PHI1", "PHIT", "PHI2"):
        lo = ph.lower()
        ls(f"L_{ph}", f"{lo}", f"{lo}b", f"H_{ph}", f"H_{ph}B")
        for q, o in ((f"H_{ph}", ph), (f"H_{ph}B", ph + "B")):
            inv(f"D1_{o}", q, f"N_{o}", 5, 10)
            inv(f"D2_{o}", f"N_{o}", o, 20, 40)
    ls("L_CMS", "cm_sample", "cm_sampleb", "H_CMS", "H_CMSB")
    inv("D1_CMS", "H_CMSB", "CMS", 5, 10); inv("D1_CMSB", "H_CMS", "CMSB", 5, 10)
    inv("DCK1", "H_PHI1", "N_CLKA", 2.5, 5); inv("DCK2", "N_CLKA", "CLKA", 5, 10)
    for i in range(8):
        ls(f"L_T{i}", f"trim{i}", f"trimb{i}", f"TRIM{i}", f"TRIMB{i}")
    return D

PORTS = ["VDD", "VSS", "SENSP", "SENSN", "OUTP", "OUTN", "VREF"] + \
        ["phi1", "phi1b", "phit", "phitb", "phi2", "phi2b", "cm_sample", "cm_sampleb"] + \
        [f"trim{i}" for i in range(8)] + [f"trimb{i}" for i in range(8)]

def spice(D, name="capsense_analog", ports=PORTS, sim=True):
    """sim=True: ngspice subckt calls; sim=False: CDL for KLayout LVS."""
    # ngspice is case insensitive: low-voltage nets get an lv_ prefix
    f = lambda x: ("lv_" + x) if x[0].islower() else x
    out = [f".subckt {name} " + " ".join(map(f, ports))]
    pre = "X" if sim else ""
    for d in D:
        if isinstance(d, Mos):
            out.append(f"{pre or 'M'}{'M' if sim else ''}{d.name} {f(d.d)} {f(d.g)} {f(d.s)} {d.b} "
                       f"sg13_hv_{'nmos' if d.kind=='n' else 'pmos'} w={d.w:g}u l={d.l:g}u ng={d.ng} m=1")
        elif isinstance(d, Dio):
            out.append(f"{'X' if sim else 'D'}{d.name} {f(d.a)} {f(d.k)} dantenna w={d.w:g}u l={d.l:g}u")
        elif isinstance(d, Cap):
            if sim:
                out.append(f"X{d.name} {f(d.p)} {f(d.n)} cap_cmim w={d.w:g}u l={d.l:g}u m={d.m}")
            else:
                out.append(f"C{d.name} {f(d.p)} {f(d.n)} cap_cmim w={d.w:g}u l={d.l:g}u m={d.m}")
        else:
            out.append(f"{'X' if sim else 'R'}{d.name} {f(d.a)} {f(d.b)} VSS rhigh w={d.w:g}u l={d.l:g}u m=1 b=0")
    out.append(f".ends {name}")
    return "\n".join(out) + "\n"

if __name__ == "__main__":
    D = build()
    print(len([d for d in D if isinstance(d, Mos)]), "MOS,",
          len([d for d in D if isinstance(d, Cap)]), "MIM banks,",
          len([d for d in D if isinstance(d, Res)]), "resistor segments")
    print("MIM pF", sum(d.w*d.l*d.m for d in D if isinstance(d, Cap))*CAREA)
    nets = {}
    for d in D:
        for x in (d[2:6] if isinstance(d, Mos) else d[1:3]): nets[x] = nets.get(x, 0) + 1
    names=[d.name for d in D]; assert len(set(names))==len(names)
    low=[n.lower() for n in names]; print("case-dup names", {x for x in low if low.count(x)>1})
    ln={}; [ln.setdefault(n.lower(),[]).append(n) for n in nets]; print("case-dup nets",[v for v in ln.values() if len(v)>1 and not any(q in PORTS for q in v)])
    print("single-pin nets", [k for k, v in nets.items() if v == 1 and k not in PORTS])
