#!/usr/bin/env python3
"""
Verifica della distinta e delle liste d'acquisto.

    python3 test/verifica-distinta.py

Nasce da un difetto che si e' ripetuto quattro volte in dieci giorni: i
numeri vivono in quattro file (`bom.csv`, `ordine.md`, `acquisti.md`,
`lista-acquisti.html`) e si aggiornano a mano uno alla volta, quindi
divergono. Una volta c'erano **quattro totali diversi** per lo stesso
ordine. Un altro pezzo, l'altoparlante sottile, era citato nel testo ma
non aveva una riga: rischiava di non essere ordinato.

Controlla:

 1. `bom.csv` si legge: sigle uniche, prezzi nella forma "min-max".
 2. **Ogni pezzo nominato nel pinout ha una riga in distinta.** E' il
    controllo che conta: il pinout e' il progetto elettrico, e un
    componente che sta li' e non in distinta semplicemente non arriva.
 3. Le sigle citate in `ordine.md` esistono in distinta, e viceversa:
    niente voci fantasma, niente pezzi dimenticati.
 4. **I totali dei documenti coincidono con la somma vera** delle righe.
 5. Le righe superate (quantita' 0) lo dicono nelle note, cosi' chi
    legge sa che non e' una dimenticanza.
 6. **Ogni riga della distinta e' citata nel manuale di assemblaggio.**
    Il manuale e' la controprova dell'ordine: un pezzo che nessun passo
    nomina e' un pezzo di cui nessuno sa cosa fare, e uno che il manuale
    nomina senza avere una riga non arriva.

Esce con codice 1 se qualcosa non va.
"""
import csv
import re
import sys
from pathlib import Path

RADICE = Path(__file__).resolve().parent.parent
HW = RADICE / "hardware"
DISTINTA = HW / "bom.csv"

errori = []
avvisi = []


def leggi(p):
    return p.read_text(encoding="utf-8")


def carica_distinta():
    righe = []
    with DISTINTA.open(encoding="utf-8") as f:
        for r in csv.DictReader(f):
            righe.append(r)
    sigle = [r["rif"] for r in righe]
    for s in set(sigle):
        if sigle.count(s) > 1:
            errori.append(f"bom.csv: la sigla {s} compare {sigle.count(s)} volte")
    return righe


def prezzo(r):
    """Ritorna (min, max) in euro, o None se la riga non ha prezzo."""
    p = (r["prezzo_indicativo_eur"] or "").strip()
    if not p or p == "0":
        return None
    m = re.fullmatch(r"(\d+)(?:-(\d+))?", p)
    if not m:
        errori.append(f"bom.csv [{r['rif']}]: prezzo «{p}» non si legge (serve «12» o «12-20»)")
        return None
    return int(m.group(1)), int(m.group(2) or m.group(1))


def controlla_tipi(righe):
    validi = {"box", "riserva", "fuori"}
    for r in righe:
        if r.get("tipo") not in validi:
            errori.append(f"bom.csv [{r['rif']}]: tipo «{r.get('tipo')}» sconosciuto (box / riserva / fuori)")
        if r.get("tipo") == "box" and (r["qta_per_box"] or "").strip() in ("0", ""):
            errori.append(f"bom.csv [{r['rif']}]: e' di tipo «box» ma non ne va nessuno nel box")
        if r.get("tipo") == "riserva" and (r["qta_per_box"] or "").strip() not in ("0", ""):
            errori.append(f"bom.csv [{r['rif']}]: e' una riserva, quindi nel box non ci va")


def controlla_superate(righe):
    """Solo le righe «fuori»: le riserve hanno gia' il loro tipo a spiegarle."""
    for r in righe:
        if r.get("tipo") == "fuori":
            nota = (r["note"] or "").lower()
            if not re.search(r"non serve|eliminat|superat|opzional|non e' un acquisto", nota):
                errori.append(
                    f"bom.csv [{r['rif']}]: quantita' zero ma la nota non dice perche'. "
                    "Chi legge non sa se e' una scelta o una dimenticanza"
                )


def controlla_pinout(righe):
    """Il pinout e' il progetto elettrico: cio' che c'e' li' va comprato."""
    pinout = HW / "pinout.md"
    if not pinout.is_file():
        errori.append("manca hardware/pinout.md")
        return
    testo = leggi(pinout).lower()
    distinta = " ".join((r["componente"] + " " + r["modello_consigliato"]).lower() for r in righe)
    # nome nel pinout -> parola da cercare in distinta
    attesi = {
        "max98357a": "max98357",
        "pn5180": "pn5180",
        "ws2812": "ws2812",
        "microsd": "microsd",
        "ds3231": "ds3231",
        "manopola volume": "ec11",
        "tasto play/pausa": "microinterruttori",
        "tasto genitori": "micropulsante",
    }
    for nel_pinout, in_distinta in attesi.items():
        if nel_pinout in testo and in_distinta not in distinta:
            errori.append(
                f"«{nel_pinout}» e' nel pinout ma in distinta non c'e' niente che contenga "
                f"«{in_distinta}»: quel pezzo non verrebbe ordinato"
            )


def controlla_ordine(righe):
    ordine = HW / "ordine.md"
    if not ordine.is_file():
        errori.append("manca hardware/ordine.md")
        return None
    t = leggi(ordine)
    sigle_distinta = {r["rif"] for r in righe}
    # sigle citate nelle tabelle di ordine.md, es. "| A1 |" o "| ~~B2~~ |"
    citate = set(re.findall(r"\|\s*~{0,2}([ABC]\d{1,2}[a-z]?)~{0,2}\s*\|", t))
    # le voci del filamento stanno in prosa, non in tabella: "**C1 — PETG...**"
    citate |= set(re.findall(r"\*\*([ABC]\d{1,2}[a-z]?)\s*[—-]", t))
    for s in sorted(citate):
        if s not in sigle_distinta:
            errori.append(f"ordine.md cita {s}, che in bom.csv non esiste")
    for r in righe:
        if r["rif"] not in citate and r.get("tipo") in ("box", "riserva"):
            errori.append(f"bom.csv ha {r['rif']} ({r['componente']}) ma ordine.md non lo elenca")
    return t


def controlla_manuale(righe):
    """Il manuale e' la controprova dell'ordine: deve nominare ogni pezzo.

    Serve nei due versi. Una riga che nessun passo nomina e' un pezzo
    comprato senza sapere dove va; un riferimento nel manuale che in
    distinta non esiste e' un pezzo che al montaggio non ci sara'.
    """
    manuale = RADICE / "docs" / "manuale-assemblaggio.md"
    if not manuale.is_file():
        errori.append("manca docs/manuale-assemblaggio.md")
        return
    t = leggi(manuale)
    sigle_distinta = {r["rif"] for r in righe}
    citate = set(re.findall(r"`([ABC]\d{1,2}[a-z]?)`", t))
    for s in sorted(citate - sigle_distinta):
        errori.append(f"il manuale cita {s}, che in bom.csv non esiste")
    for r in righe:
        if r["rif"] not in citate and r.get("tipo") in ("box", "riserva"):
            errori.append(
                f"bom.csv ha {r['rif']} ({r['componente']}) ma nessun passo "
                f"del manuale di assemblaggio lo nomina"
            )


def somma(righe, tipi):
    lo = hi = 0
    for r in righe:
        if r.get("tipo") not in tipi:
            continue
        p = prezzo(r)
        if p:
            lo += p[0]
            hi += p[1]
    return lo, hi


def controlla_totali(righe, testo_ordine):
    necessario = somma(righe, {"box"})
    tutto = somma(righe, {"box", "riserva"})
    print(f"Un solo dispositivo: {necessario[0]}–{necessario[1]} €")
    print(f"Con le riserve:      {tutto[0]}–{tutto[1]} €")
    if testo_ordine is None:
        return

    # Sono leciti sia i due totali generali sia quelli di una singola parte
    # (A, B, C), con o senza riserve: un documento che dice "Totale A" non sta
    # sbagliando il totale generale.
    attesi = {f"{necessario[0]}–{necessario[1]}", f"{tutto[0]}–{tutto[1]}"}
    for sezione in ("A", "B", "C"):
        dentro = [r for r in righe if r["rif"].startswith(sezione)]
        for tipi in ({"box"}, {"box", "riserva"}):
            s = somma(dentro, tipi)
            if s != (0, 0):
                attesi.add(f"{s[0]}–{s[1]}")
    for nome in ("ordine.md", "acquisti.md", "lista-acquisti.html"):
        f = HW / nome
        if not f.is_file():
            continue
        t = leggi(f)
        # ogni intervallo in euro che il documento dichiara come totale
        dichiarati = set()
        for m in re.finditer(r"[Tt]otale[^|\n]{0,40}?(\d{2,3})\s*[-–]\s*(\d{2,3})\s*€", t):
            dichiarati.add(f"{m.group(1)}–{m.group(2)}")
        if not dichiarati:
            errori.append(f"{nome}: non dichiara nessun totale, quindi nessuno si accorge se sbaglia")
            continue
        sbagliati = dichiarati - attesi
        if sbagliati:
            errori.append(
                f"{nome}: dichiara i totali {sorted(sbagliati)} che non corrispondono a "
                f"nessuno dei due veri ({sorted(attesi)})"
            )


def main():
    if not DISTINTA.is_file():
        print("Manca hardware/bom.csv")
        return 1
    print("Distinta e liste d'acquisto\n")
    righe = carica_distinta()
    controlla_tipi(righe)
    controlla_superate(righe)
    controlla_pinout(righe)
    testo_ordine = controlla_ordine(righe)
    controlla_manuale(righe)
    controlla_totali(righe, testo_ordine)

    for a in avvisi:
        print(f"  nota: {a}")
    if errori:
        print(f"\n{len(errori)} problemi:\n")
        for e in errori:
            print(f"  - {e}")
        return 1
    print("\nDistinta: tutte le verifiche passate.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
