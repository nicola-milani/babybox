#!/usr/bin/env python3
"""
Verifica di accettazione del task 9b (pagina "casa" per i genitori).

    python3 test/verifica-pagina-casa.py

Le quattro righe di accettazione del task 9 non sono tutte automatiche:
«un genitore che non ha mai visto il box arriva in fondo al primo avvio
senza chiedere aiuto» si misura con un genitore, non con uno script.
Quello che si puo' controllare da qui e' tutto cio' che, se sbagliato,
rende impossibili quelle prove:

 1. La pagina esiste nel fork ed e' in italiano.
 2. **Niente arriva da internet.** E' il vincolo che non si negozia: al
    primo avvio il telefono e' collegato alla rete del box, che internet
    non ce l'ha. Un solo https:// in un href e la pagina si apre monca
    proprio nel momento in cui serve.
 3. I caratteri stanno sul box, esistono, e sono **ritagliati**: un woff2
    intero pesa centinaia di KB e finisce nella flash del firmware.
 4. I bersagli da toccare non scendono sotto 3,5 rem: si usa con una mano
    sola, spesso con un bambino nell'altra.
 5. Le quattro azioni del task ci sono tutte, e c'e' la via d'uscita
    verso le impostazioni avanzate.
 6. La pagina e' **davvero nel firmware**: dichiarata in processHtml.py e
    servita da Web.cpp. Senza questi due, la pagina esiste solo sul Mac.

Esce con codice 1 se qualcosa non va, cosi' si puo' mettere in CI.
"""
import re
import sys
from pathlib import Path

RADICE = Path(__file__).resolve().parent.parent
FORK = RADICE / "firmware" / "ESPuino"
HTML = FORK / "html"
PAGINA = HTML / "casa.html"

# Limiti: il mockup sta in 36 KB di caratteri in tutto. Se li superiamo,
# li stiamo ritagliando male.
FONT_MAX_SINGOLO = 30 * 1024
FONT_MAX_TOTALE = 48 * 1024
GLIFI_MAX = 400  # un font intero ne ha migliaia
BERSAGLIO_MIN_REM = 3.5

errori = []
avvisi = []


def leggi(p):
    return p.read_text(encoding="utf-8")


def controlla_pagina():
    if not PAGINA.is_file():
        errori.append(f"manca {PAGINA.relative_to(RADICE)}: la pagina casa non esiste nel fork")
        return None
    t = leggi(PAGINA)
    if 'lang="it"' not in t:
        errori.append('casa.html: manca lang="it" sull\'elemento <html>')
    return t


def controlla_niente_internet(t):
    """Il vincolo che non si negozia."""
    if t is None:
        return
    # Si guardano solo gli attributi che fanno scaricare qualcosa, piu' url()
    # dei CSS. Un https:// dentro un commento non e' una richiesta di rete.
    senza_commenti = re.sub(r"<!--.*?-->", "", t, flags=re.S)
    senza_commenti = re.sub(r"/\*.*?\*/", "", senza_commenti, flags=re.S)
    schemi = re.findall(
        r"""(?:src|href|action)\s*=\s*["']\s*(https?:)?//[^"']+["']|url\(\s*["']?\s*(?:https?:)?//[^)]+\)""",
        senza_commenti,
        re.I,
    )
    for s in schemi:
        errori.append(f"casa.html: risorsa dalla rete — {s if isinstance(s, str) else ''}".rstrip(" —"))
    for parola in ("cdn.", "googleapis", "jsdelivr", "unpkg", "cloudflare"):
        if parola in senza_commenti.lower():
            errori.append(f"casa.html: compare «{parola}», che sa di CDN")


def controlla_font(t):
    if t is None:
        return
    riferiti = re.findall(r"""url\(\s*["']?([^"')]+\.woff2?)["']?\s*\)""", t, re.I)
    if not riferiti:
        errori.append("casa.html: nessun @font-face con un woff2 locale")
        return
    totale = 0
    for rel in sorted(set(riferiti)):
        f = (HTML / rel.lstrip("/")).resolve()
        if not f.is_file():
            errori.append(f"casa.html riferisce {rel}, che non esiste in html/")
            continue
        dim = f.stat().st_size
        totale += dim
        if dim > FONT_MAX_SINGOLO:
            errori.append(f"{rel}: {dim // 1024} KB, oltre il limite di {FONT_MAX_SINGOLO // 1024} KB — va ritagliato")
        n = glifi(f)
        if n is None:
            avvisi.append(f"{rel}: fontTools non disponibile, glifi non contati")
        elif n > GLIFI_MAX:
            errori.append(f"{rel}: {n} glifi, oltre {GLIFI_MAX} — non e' ritagliato all'italiano")
    if totale > FONT_MAX_TOTALE:
        errori.append(f"caratteri: {totale // 1024} KB in tutto, oltre {FONT_MAX_TOTALE // 1024} KB")


def glifi(percorso):
    try:
        from fontTools.ttLib import TTFont
    except ImportError:
        return None
    try:
        with TTFont(str(percorso), lazy=True) as f:
            return len(f.getGlyphOrder())
    except Exception as e:  # font illeggibile: e' un problema, non un avviso
        errori.append(f"{percorso.name}: non si riesce a leggerlo ({e})")
        return None


def controlla_bersagli(t):
    if t is None:
        return
    blocco = re.search(r"\.azione\s*\{([^}]*)\}", t, re.S)
    if not blocco:
        errori.append("casa.html: non trovo la regola .azione, non posso misurare i bersagli")
        return
    m = re.search(r"min-height\s*:\s*([^;}]+)", blocco.group(1))
    if not m:
        errori.append("casa.html: .azione non dichiara min-height")
        return
    valore = risolvi_rem(m.group(1).strip(), t)
    if valore is None:
        errori.append(f"casa.html: min-height di .azione non e' in rem né risolvibile ({m.group(1).strip()})")
        return
    if valore < BERSAGLIO_MIN_REM:
        errori.append(f"casa.html: bersagli da {valore}rem, sotto il minimo di {BERSAGLIO_MIN_REM}rem")


def risolvi_rem(valore, t):
    """Segue una variabile CSS fino al numero: min-height: var(--tocco)."""
    m = re.fullmatch(r"([\d.]+)rem", valore)
    if m:
        return float(m.group(1))
    m = re.fullmatch(r"var\(\s*(--[\w-]+)\s*\)", valore)
    if not m:
        return None
    d = re.search(rf"{re.escape(m.group(1))}\s*:\s*([\d.]+)rem", t)
    return float(d.group(1)) if d else None


def controlla_contenuti(t):
    if t is None:
        return
    azioni = {
        "storia": "nuova tessera storia",
        "musica": "nuova tessera musica",
        "nanna": "nanna",
        "carica": "carica storie",
    }
    for chiave, nome in azioni.items():
        if f'data-apre="{chiave}"' not in t:
            errori.append(f'casa.html: manca l\'azione «{nome}» (data-apre="{chiave}")')
    if "statuina" in t or "vinile" in t:
        errori.append("casa.html: parla ancora di statuine o vinili, che non esistono piu'")
    if not re.search(r"avanzate|impostazioni", t, re.I):
        errori.append("casa.html: manca la via d'uscita verso le impostazioni avanzate")


def controlla_associazione(t):
    """Le due azioni "nuova tessera" devono associare davvero."""
    if t is None:
        return
    if re.search(r"finta lettura|è un mockup|e' un mockup", t, re.I):
        errori.append("casa.html: i fogli delle tessere contengono ancora i finti del mockup")
    for chiamata, perche in (
        ("/explorer", "serve a scegliere la cartella sulla microSD"),
        ("/rfid", "serve a salvare l'associazione"),
    ):
        if chiamata not in t:
            errori.append(f"casa.html: non chiama {chiamata}, che {perche}")
    # I due modi di riproduzione non sono intercambiabili: una storia riprende
    # da dove era, una canzone riparte dall'inizio.
    if "playMode" not in t:
        errori.append("casa.html: non manda playMode, quindi storie e musica si comporterebbero uguale")
    web = FORK / "src" / "Web.cpp"
    if web.is_file() and "ultimaTessera" not in leggi(web):
        errori.append("Web.cpp: /stato non dice quale tessera e' stata appoggiata")


def controlla_caricamento(t):
    """«Carica storie» deve caricare davvero."""
    if t is None:
        return
    if not re.search(r'type="file"', t):
        errori.append("casa.html: «carica storie» non ha un campo per scegliere i file")
    if "audio/" not in t:
        avvisi.append("casa.html: il campo file non filtra sui file audio")
    if "application/octet-stream" not in t:
        errori.append(
            "casa.html: il caricamento non usa il corpo grezzo (application/octet-stream), "
            "che e' come ESPuino vuole i file"
        )
    if "/explorer?path=" not in t:
        errori.append("casa.html: il caricamento non manda il percorso di destinazione a /explorer")
    if "multiple" in t and not re.search(r"uploadNext|unoAllaVolta|caricaProssimo", t):
        errori.append(
            "casa.html: piu' file selezionabili ma nessuna coda: ESPuino ne regge "
            "uno alla volta, caricarli in parallelo li corrompe"
        )
    if not re.search(r"progress|avanzamento", t, re.I):
        errori.append("casa.html: nessun avanzamento durante il caricamento (un MP3 da 20 MB non e' istantaneo)")


def controlla_tipo_tessera(t):
    """Task 8: storia e musica devono distinguersi anche nella web UI."""
    if t is None:
        return
    web = FORK / "src" / "Web.cpp"
    if web.is_file() and '"tipo"' not in leggi(web):
        errori.append("Web.cpp: /stato non dice se sta suonando una storia o una canzone")
    if "musica" not in t:
        errori.append("casa.html: non distingue una canzone da una storia")


def controlla_dissolvenza():
    """La dissolvenza è promessa nella web UI dal task 6: dev'essere vera."""
    g = FORK / "src" / "ControlloGenitoriBox.cpp"
    if not g.is_file():
        errori.append("manca ControlloGenitoriBox.cpp")
        return
    t = leggi(g)
    if "dissolvenzaFinale" not in t:
        errori.append(
            "ControlloGenitoriBox.cpp: non legge mai dissolvenzaFinale — la logica la "
            "calcola, la web UI la offre, e il box non la fa"
        )
    if "ControlloGenitoriBox_Cyclic" not in t:
        errori.append("ControlloGenitoriBox.cpp: senza un Cyclic la dissolvenza non può sfumare niente")
    m = FORK / "src" / "main.cpp"
    if m.is_file() and "ControlloGenitoriBox_Cyclic();" not in leggi(m):
        errori.append("main.cpp: ControlloGenitoriBox_Cyclic non è chiamato nel loop")


def controlla_backup():
    """Task 7: esportazione e importazione della configurazione."""
    web = FORK / "src" / "Web.cpp"
    if web.is_file():
        w = leggi(web)
        for rotta in ('"/esporta"', '"/importa"'):
            if rotta not in w:
                errori.append(f"Web.cpp: manca la rotta {rotta}")
        if "BOX_FORMATO_ESPORTAZIONE" not in w:
            errori.append("Web.cpp: il backup non porta un numero di formato")
    m = HTML / "management.html"
    if m.is_file():
        h = leggi(m)
        if "/esporta" not in h or "/importa" not in h:
            errori.append("management.html: non c'e' modo di esportare o importare dalla web UI")
        if "boxAnteprima" not in h:
            errori.append("management.html: l'importazione non mostra cosa cambierebbe prima di applicare")


def controlla_primo_avvio():
    """9b, seconda metà: la pagina del primo avvio."""
    ap = HTML / "accesspoint.html"
    if not ap.is_file():
        errori.append("manca accesspoint.html nel fork")
        return
    t = leggi(ap)
    if 'lang="it"' not in t:
        errori.append('accesspoint.html: non è in italiano (manca lang="it")')
    if "/wifiscan" not in t or "/wificonfig" not in t:
        errori.append("accesspoint.html: non usa più le chiamate WiFi di ESPuino")
    if "fuso" not in t.lower():
        errori.append("accesspoint.html: il primo avvio non chiede il fuso orario")
    senza_commenti = re.sub(r"<!--.*?-->", "", t, flags=re.S)
    senza_commenti = re.sub(r"/\*.*?\*/", "", senza_commenti, flags=re.S)
    if re.search(r"""(?:src|href)\s*=\s*["']\s*(https?:)?//""", senza_commenti, re.I):
        errori.append("accesspoint.html: carica qualcosa dalla rete, e qui la rete non c'è per definizione")
    # Il portale captive e' un browser ristretto con poca pazienza: la pagina
    # deve restare leggera.
    if len(t) > 60 * 1024:
        errori.append(f"accesspoint.html: {len(t) // 1024} KB — troppo per un portale captive")

    # Il fuso orario dev'essere modificabile davvero, non un menu finto.
    web = FORK / "src" / "Web.cpp"
    if web.is_file() and not re.search(r'wServer\.on\(\s*"/fuso"', leggi(web)):
        errori.append('Web.cpp: manca la rotta "/fuso": il menu del fuso orario non salverebbe niente')
    wlan = FORK / "src" / "Wlan.cpp"
    if wlan.is_file() and "configTzTime(timeZone" in leggi(wlan):
        errori.append("Wlan.cpp: il fuso orario è ancora quello compilato, non quello salvato")


def controlla_firmware():
    ph = FORK / "processHtml.py"
    if not ph.is_file():
        errori.append("manca processHtml.py nel fork")
    else:
        t = leggi(ph)
        if 'Path("casa.html")' not in t:
            errori.append("processHtml.py: casa.html non e' fra i BINARY_FILES, quindi non finisce nel firmware")
        for f in ("HankenGrotesk.woff2", "Baloo2-600.woff2"):
            if f not in t:
                errori.append(f"processHtml.py: {f} non e' fra i BINARY_FILES")
    web = FORK / "src" / "Web.cpp"
    if not web.is_file():
        errori.append("manca src/Web.cpp nel fork")
        return
    t = leggi(web)
    if "casa_html_BIN" not in t:
        errori.append("Web.cpp: casa_html_BIN non compare, la pagina non e' servita da nessuna rotta")
    if not re.search(r'wServer\.on\(\s*"/avanzate"', t):
        errori.append('Web.cpp: manca la rotta "/avanzate" per le impostazioni di ESPuino')


def controlla_sfoltimento():
    """9a: la web UI di ESPuino e' fatta per chi costruisce il box."""
    m = HTML / "management.html"
    if not m.is_file():
        errori.append("manca management.html nel fork")
        return
    t = leggi(m)
    righe = re.findall(r'<a class="nav-item nav-link main-tab-item[^>]*id="(nav-[\w-]+-tab)"[^>]*>', t)
    if not righe:
        # l'attributo id puo' precedere la classe: si riprova piu' larghi
        righe = re.findall(r'id="(nav-[\w-]+-tab)"', t)
    nascoste = set(re.findall(r'id="(nav-[\w-]+-tab)"[^>]*data-visible="false"', t))
    nascoste |= set(re.findall(r'data-visible="false"[^>]*id="(nav-[\w-]+-tab)"', t))
    visibili = [r for r in dict.fromkeys(righe) if r not in nascoste]
    if len(visibili) > 6:
        errori.append(
            f"management.html: {len(visibili)} linguette visibili, il task 9a ne chiede sei — "
            + ", ".join(visibili)
        )
    for attesa in ("nav-control-tab", "nav-mediahub-tab", "nav-help-tab"):
        if attesa not in nascoste:
            errori.append(f"management.html: {attesa} dovrebbe avere data-visible=\"false\"")

    it = HTML / "locales" / "it.json"
    if it.is_file():
        import json
        d = json.loads(leggi(it))
        voce = d.get("nav", {}).get("rfid", "")
        if "statuin" in voce.lower():
            errori.append(f'it.json: nav.rfid dice ancora «{voce}», e le statuine non esistono piu\'')


def controlla_telecomando(t):
    """I tre tasti disegnati devono comandare il box davvero."""
    if t is None:
        return
    for id_tasto in ("tastoPlay", "tastoDaCapo", "tastoProssimo"):
        if f'id="{id_tasto}"' not in t:
            errori.append(f"casa.html: manca il tasto disegnato {id_tasto}")
    if "/comando" not in t:
        errori.append("casa.html: i tasti disegnati non chiamano /comando")
    web = FORK / "src" / "Web.cpp"
    if web.is_file():
        w = leggi(web)
        if not re.search(r'wServer\.on\(\s*"/comando"', w):
            errori.append('Web.cpp: manca la rotta "/comando"')
        elif "CMD_PLAYPAUSE" not in w:
            errori.append("Web.cpp: /comando non conosce CMD_PLAYPAUSE")


def main():
    if not FORK.is_dir():
        print("Manca il fork: ./firmware/setup-fork.sh")
        return 1
    print("Pagina casa (task 9b)\n")
    t = controlla_pagina()
    controlla_niente_internet(t)
    controlla_font(t)
    controlla_bersagli(t)
    controlla_contenuti(t)
    controlla_telecomando(t)
    controlla_associazione(t)
    controlla_caricamento(t)
    controlla_tipo_tessera(t)
    controlla_primo_avvio()
    controlla_backup()
    controlla_dissolvenza()
    controlla_firmware()
    controlla_sfoltimento()

    for a in avvisi:
        print(f"  nota: {a}")
    if errori:
        print(f"\n{len(errori)} problemi:\n")
        for e in errori:
            print(f"  - {e}")
        return 1
    print("\nPagina casa: tutte le verifiche passate.")
    print("Restano da provare con le mani: associare una tessera in meno di 30 s,")
    print("una canzone in meno di 60, e il primo avvio con un genitore che non")
    print("ha mai visto il box.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
