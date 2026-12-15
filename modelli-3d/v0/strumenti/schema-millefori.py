# Genera la sezione "millefori foro per foro" per hardware/collegamenti-v0.html
import sys
P = 22                      # px per passo da 2,54 mm
MM = P / 2.54
NC, NR = 18, 24
X0, Y0 = 70, 70
COLS = "ABCDEFGHIJKLMNOPQR"          # interne, da sinistra
STAMPATE = dict(zip(COLS, "RQPONMLKJIHGFEDCBA"))   # come sulla basetta
def x(c): return X0 + (COLS.index(c)) * P
def y(r): return Y0 + (NR - r) * P
def h(s): return (s[0], int(s[1:]))
def xy(s): c, r = h(s); return x(c), y(r)

J = ["3V3","EN","4","5","6","7","15","16","17","18","8","3","46","9","10","11","12","13","14","5V"]
A = ["TX","RX","1","2","42","41","40","39","38","37","36","35","0","45","48","47","21","20","19","GND"]
USATI = {"3V3","4","5","6","7","15","16","17","18","8","9","10","11","12","14","5V","0","47","21","GND"}

o = []
W = X0 + (NC - 1) * P + 150
H = Y0 + (NR - 1) * P + 70
o.append(f'<svg viewBox="0 0 {W} {H}" role="img" aria-label="Millefori 18 per 24 fori vista da sopra, retro in alto, lettere come stampate sulla basetta (R a sinistra, A a destra): Freenove sui connettori femmina nelle colonne R e I, righe 2-21; MAX98357 coi pin in riga 2 colonne G-A; PCM5102A coi pin in riga 12 colonne F-A; connettore del lettore in riga 10; linea GND in riga 23, linea 5 V in riga 22; partitore sotto la Freenove in colonna N.">')
o.append('<g font-family="var(--mono)" fill="currentColor">')
# lettere e numeri
for c in COLS:
    o.append(f'<text x="{x(c)}" y="{Y0-28}" font-size="11" text-anchor="middle" font-weight="700">{STAMPATE[c]}</text>')
for r in range(1, NR + 1):
    o.append(f'<text x="{X0-26}" y="{y(r)+4}" font-size="10" text-anchor="end">{r}</text>')
o.append(f'<text x="{X0-50}" y="{Y0-8}" font-size="10" fill="var(--tenue)" transform="rotate(-90 {X0-50} {Y0-8})" text-anchor="end">retro ↑</text>')
# basetta
o.append(f'<rect x="{X0-P*0.85}" y="{Y0-P*0.85}" width="{(NC-1)*P+P*1.7}" height="{(NR-1)*P+P*1.7}" rx="6" fill="none" stroke="var(--rame)" stroke-width="1.5"/>')
for c in COLS:
    for r in range(1, NR + 1):
        o.append(f'<circle cx="{x(c)}" cy="{y(r)}" r="3.2" fill="none" stroke="var(--linea)" stroke-width="1.4"/>')
# Freenove
xl = x("A") - 2.57*MM; xr = x("J") + 2.57*MM
yf = y(2) + 1.37*MM; yb = y(21) - 1.37*MM - 6*MM
o.append(f'<rect x="{xl:.1f}" y="{yb:.1f}" width="{xr-xl:.1f}" height="{yf-yb:.1f}" rx="4" fill="#d0342c" fill-opacity="0.07" stroke="#d0342c" stroke-width="1.6" stroke-dasharray="6 4"/>')
o.append(f'<text x="{x("F")}" y="{y(5)+4}" font-size="11" text-anchor="middle" fill="#d0342c" font-weight="700">Freenove</text>')
o.append(f'<text x="{x("F")}" y="{y(4)+4}" font-size="9" text-anchor="middle" fill="#d0342c">USB verso il retro</text>')
for i, n in enumerate(J):
    r = i + 2; col = "#d0342c"
    o.append(f'<rect x="{x("J")-5}" y="{y(r)-5}" width="10" height="10" fill="{col}" fill-opacity="{0.85 if n in USATI else 0.25}"/>')
    o.append(f'<text x="{x("I")+2}" y="{y(r)+3.5}" font-size="9" text-anchor="middle" fill="{"currentColor" if n in USATI else "var(--tenue)"}" font-weight="{700 if n in USATI else 400}">{n}</text>')
for i, n in enumerate(A):
    r = i + 2; col = "#d0342c"
    o.append(f'<rect x="{x("A")-5}" y="{y(r)-5}" width="10" height="10" fill="{col}" fill-opacity="{0.85 if n in USATI else 0.25}"/>')
    o.append(f'<text x="{x("B")-2}" y="{y(r)+3.5}" font-size="9" text-anchor="middle" fill="{"currentColor" if n in USATI else "var(--tenue)"}" font-weight="{700 if n in USATI else 400}">{n}</text>')
# MAX98357: pin riga 2, L..R; basetta verso il retro
cx = x("O"); o.append(f'<rect x="{cx-8.9*MM:.1f}" y="{y(2)-18*MM:.1f}" width="{17.8*MM:.1f}" height="{19.3*MM:.1f}" rx="3" fill="#6a3fa0" fill-opacity="0.08" stroke="#6a3fa0" stroke-width="1.6"/>')
o.append(f'<text x="{cx}" y="{y(6)}" font-size="11" text-anchor="middle" fill="#6a3fa0" font-weight="700">MAX98357</text>')
o.append(f'<text x="{cx}" y="{y(7)+2}" font-size="9" text-anchor="middle" fill="var(--tenue)">altoparlante: + e − qui</text>')
for c, n in zip("LMNOPQR", ["LRC","BCLK","DIN","GAIN","SD","GND","VIN"]):
    o.append(f'<rect x="{x(c)-4.5}" y="{y(2)-4.5}" width="9" height="9" fill="#6a3fa0"/>')
    o.append(f'<text x="{x(c)}" y="{y(3)+3}" font-size="7.5" text-anchor="middle" font-weight="700">{n}</text>')
# PCM5102A: pin riga 12, M..R; basetta verso il retro
cx = (x("M") + x("R")) / 2
o.append(f'<rect x="{cx-9.25*MM:.1f}" y="{y(12)-30.5*MM:.1f}" width="{18.5*MM:.1f}" height="{32*MM:.1f}" rx="3" fill="#2b5fb8" fill-opacity="0.07" stroke="#2b5fb8" stroke-width="1.6"/>')
o.append(f'<text x="{cx}" y="{y(17)}" font-size="11" text-anchor="middle" fill="#2b5fb8" font-weight="700">PCM5102A</text>')
o.append(f'<text x="{cx}" y="{y(16)}" font-size="9" text-anchor="middle" fill="var(--tenue)">fase 4</text>')
o.append(f'<text x="{cx}" y="{y(20)}" font-size="9" text-anchor="middle" fill="var(--tenue)">jack piccolo (non usato)</text>')
for c in "MNOPQR":
    o.append(f'<rect x="{x(c)-4.5}" y="{y(12)-4.5}" width="9" height="9" fill="#2b5fb8"/>')
o.append(f'<text x="{cx}" y="{y(13)+3}" font-size="7.5" text-anchor="middle">6 pin, ordine della serigrafia</text>')
# connettore del lettore, riga 10
for c, n in zip("LMNOPQR", ["SDA","SCK","MOSI","MISO","GND","RST","3V3"]):
    o.append(f'<rect x="{x(c)-4.5}" y="{y(10)-4.5}" width="9" height="9" fill="var(--ok)"/>')
    o.append(f'<text x="{x(c)}" y="{y(10)+15}" font-size="7.5" text-anchor="middle" font-weight="700">{n}</text>')
o.append(f'<text x="{x("R")+14}" y="{y(10)+4}" font-size="9" fill="var(--ok)" font-weight="700">lettore</text>')
# linee comuni
def linea(a, b, col, w=4):
    (x1, y1), (x2, y2) = xy(a), xy(b)
    o.append(f'<line x1="{x1}" y1="{y1}" x2="{x2}" y2="{y2}" stroke="{col}" stroke-width="{w}" stroke-linecap="round"/>')
linea("A23", "R23", "var(--neg)")
linea("J22", "R22", "var(--pos)")
for a, b, col in [("A21","A23","var(--neg)"), ("J21","J22","var(--pos)"), ("J1","J2","#e07b22"), ("J1","K1","#e07b22"),
                  ("E17","E18","var(--ok)"), ("E18","F18","var(--ok)"), ("E22","E23","var(--neg)"), ("F22","F23","var(--neg)")]:
    linea(a, b, col, 3)
o.append(f'<text x="{x("R")+14}" y="{y(23)+4}" font-size="10" font-weight="700">GND</text>')
o.append(f'<text x="{x("R")+14}" y="{y(22)+4}" font-size="10" font-weight="700" fill="var(--pos)">5 V</text>')
o.append(f'<text x="{x("K")+8}" y="{y(1)+4}" font-size="10" font-weight="700" fill="#e07b22">3V3</text>')
# partitore
def comp(a, b, col, txt, w=8, lato=1):
    (x1, y1), (x2, y2) = xy(a), xy(b)
    o.append(f'<line x1="{x1}" y1="{y1}" x2="{x2}" y2="{y2}" stroke="{col}" stroke-width="1.6"/>')
    ym = (y1 + y2) / 2
    o.append(f'<rect x="{x1-w/2}" y="{ym-16}" width="{w}" height="32" rx="2" fill="var(--carta)" stroke="{col}" stroke-width="1.6"/>')
    o.append(f'<text x="{x1+(-8 if lato < 0 else 8)}" y="{ym+4}" font-size="9" font-weight="700" fill="{col}" text-anchor="{'end' if lato < 0 else 'start'}">{txt}</text>')
comp("E13", "E17", "var(--attenzione)", "98,3k", lato=-1)
comp("E18", "E22", "var(--attenzione)", "100,6k", lato=-1)
comp("F18", "F22", "var(--attenzione)", "100n", 6)
# fili sotto
def filo(pts, col, txt=None):
    q = " ".join(f"{xy(p)[0]},{xy(p)[1]}" if isinstance(p, str) else f"{p[0]},{p[1]}" for p in pts)
    o.append(f'<polyline points="{q}" fill="none" stroke="{col}" stroke-width="1.8" stroke-dasharray="5 3" stroke-linejoin="round"/>')
filo(["E17", (x("G"), y(17)), (x("G"), y(7)), "J7"], "var(--ok)")
for g, m in [("J4","M2"), ("J5","L2"), ("J6","N2"), ("J11","P2")]:
    (xa, ya), (xb, yb) = xy(g), xy(m)
    filo([g, (x("K"), ya), (x("K"), y(1)+6 if False else ya), (xb, ya), m], "#6a3fa0")
filo(["Q2", (x("Q")+8, y(2)), (x("Q")+8, y(23)), "Q23"], "var(--neg)")
filo(["R2", (x("R")+8, y(2)), (x("R")+8, y(22)), "R22"], "var(--pos)")
# ingressi dal fondo
for p, t, col in [("R22", "dal fondo", "var(--pos)"), ("E13", "BAT dal fondo", "var(--attenzione)")]:
    xx, yy = xy(p)
    o.append(f'<circle cx="{xx}" cy="{yy}" r="6" fill="none" stroke="{col}" stroke-width="2"/>')
xx, yy = xy("E13"); o.append(f'<text x="{xx-10}" y="{yy+4}" font-size="9" text-anchor="end" font-weight="700" fill="var(--attenzione)">BAT ←</text>')
xx, yy = xy("R23"); o.append(f'<circle cx="{xx}" cy="{yy}" r="6" fill="none" stroke="var(--neg)" stroke-width="2"/>')
o.append(f'<text x="{x("R")+14}" y="{y(24)+4}" font-size="9" fill="var(--tenue)">A22, A23: dal fondo</text>')
o.append(f'<text x="{X0}" y="{H-14}" font-size="10" fill="var(--tenue)">vista da sopra · davanti in basso · tratteggio = filo isolato sotto</text>')
o.append('</g></svg>')
print("\n".join(o))
