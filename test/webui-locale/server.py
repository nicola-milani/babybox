#!/usr/bin/env python3
"""
Banco di prova della web UI, senza hardware.

    python3 test/webui-locale/server.py
    poi apri http://localhost:8081 (anche dal telefono, con l'IP del Mac)

Serve le pagine vere di ESPuino (firmware/ESPuino/html) e finge il box:
risponde alle chiamate REST con dati plausibili, così l'interfaccia si
carica, cambia lingua e si naviga come se il box ci fosse.

A cosa serve davvero:
 - verificare la traduzione italiana pagina per pagina (task 3);
 - disegnare e cronometrare le pagine nuove, "Controllo genitori" (task 6)
   e "Backup" (task 7), senza aspettare i componenti;
 - misurare il criterio di accettazione "una statuina nuova si associa dal
   telefono in meno di 30 secondi".

Quello che NON fa: niente audio, niente lettore NFC, niente SD vera.
Le risposte sono finte e stanno qui sotto, in STATO.
"""
import os
import json
import re
from http.server import SimpleHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path

RADICE = Path(__file__).resolve().parent.parent.parent
HTML = RADICE / "firmware" / "ESPuino" / "html"
PORTA = 8081

# Quello che la pagina "casa" chiede a /stato sul box vero (task 9b).
# Attenzione al nome: STATO, senza suffisso, e' gia' lo stato finto delle
# impostazioni qui sotto.
STATO_CASA = {
    "nome": "babybox-cucina",
    # "v0" disegna il cubo della v0 (tessera sul coperchio, cinque tasti),
    # "1.0" il fronte verticale con la manopola. Lo manda il firmware.
    "modello": os.environ.get("MODELLO", "v0"),
    "suona": {
        "attivo": True,
        "inPausa": False,
        "titolo": "La volpe e il bosco",
        "traccia": 2,
        "tracce": 5,
        "volume": 6,
        "volumeMassimo": 14,
    },
    "batteria": 74,
    "batteriaBassa": False,
    "rete": {"ssid": "WiFi casa", "rssi": -58},
    "ora": {"testo": "14:32", "affidabile": True},
    "riposoBloccato": False,
    # Quale tessera e' stata appoggiata per ultima. Sul banco si "appoggia"
    # una tessera chiamando /finta-tessera?id=...
    "ultimaTessera": "",
    "ultimaTesseraNota": False,
}

# Le cartelle finte della microSD, per la scelta nell'associazione.
ASSEGNATE = {}

CARTELLE = ["Cappuccetto Rosso", "I tre porcellini", "Il brutto anatroccolo", "Ninne nanne"]

# Stato finto del box: basta a far vivere l'interfaccia.
STATO = {
    "settings": {
        "general": {
            "initVolume": 6, "maxVolumeSpeaker": 14, "maxVolumeHeadphone": 10,
            "minVolume": 2, "sleepInactivity": 10, "language": 4,
        },
        "wifi": {"hostname": "babybox-cucina", "scanWiFiOnStart": True},
        "led": {"initBrightness": 16, "nightBrightness": 2, "numLeds": 0},
        "battery": {
            "warningLowVoltage": 3.4, "voltageIndicatorLow": 3.0,
            "voltageIndicatorHigh": 4.2, "batteryCheckInterval": 10,
        },
        "rfid": {"readerType": 3, "pn5180Lpcd": True, "pn5180Debounce": 500},
        "playback": {
            "pauseWhenRfidRemoved": True, "savePlayPosShutdown": True,
            "savePlayPosRfidChange": True,
        },
    },
    "info": {
        "software": "boxstorie 1.0-dev", "git": "0b316c4", "branch": "main",
        "ipv4": "192.168.1.42", "rssi": -58, "freeHeap": 142000,
        "freePSRam": 7900000, "hwmodel": "ESP32-S3", "hwrevision": 0,
        "hwfreq": 240,
    },
    "status": {
        "volume": 6, "playstate": "pause", "currentTrack": "La volpe e il bosco",
        "trackNumber": 2, "trackCount": 5, "batteryVoltage": 3.92,
        "batterySoc": 74.0,
    },
    # due statuine e un vinile gia' associati, per avere qualcosa in elenco
    "rfid": [
        {"id": "044213706D5E80", "fileOrUrl": "/storie/La volpe e il bosco",
         "playMode": 3, "lastPlayPos": 0, "trackLastPlayed": 0},
        {"id": "04A1B2C3D4E5F6", "fileOrUrl": "/storie/Il drago gentile",
         "playMode": 3, "lastPlayPos": 0, "trackLastPlayed": 0},
        {"id": "04FFEEDDCCBBAA", "fileOrUrl": "/musica/Ninna nanna",
         "playMode": 1, "lastPlayPos": 0, "trackLastPlayed": 0},
    ],
}

# Risposta finta di /genitori: due fasce al giorno, nanna 13:00-15:30 e
# notte 20:30-07:00, una storia concessa, volume dimezzato.
GENITORI = {
    "ora": {"testo": "18/10/2026 14:32", "affidabile": True},
    "riposoBloccato": True,
    "volumeMassimoNormale": 14,
    "dissolvenzaSecondi": 30,
    "storieConcesseNanna": 0,
    "volumeMassimoNanna": 5,
    "oraDelMattino": 7 * 60,
    "giorni": [
        [
            {"attiva": True, "inizio": 13 * 60, "fine": 15 * 60 + 30, "storie": 1, "volume": 7},
            {"attiva": True, "inizio": 20 * 60 + 30, "fine": 7 * 60, "storie": 1, "volume": 7},
            {"attiva": False, "inizio": 0, "fine": 0, "storie": 1, "volume": 0},
        ]
        for _ in range(7)
    ],
}

ALBERO_SD = {
    "/": [
        {"name": "storie", "dir": True},
        {"name": "musica", "dir": True},
        {"name": "sistema", "dir": True},
        {"name": "nanna", "dir": True},
    ],
    "/storie": [
        {"name": "La volpe e il bosco", "dir": True},
        {"name": "Il drago gentile", "dir": True},
    ],
    "/storie/La volpe e il bosco": [
        {"name": "01 - inizio.mp3", "dir": False, "size": 2411520},
        {"name": "02 - il bosco.mp3", "dir": False, "size": 3014656},
    ],
    "/musica": [{"name": "Ninna nanna", "dir": True}],
    "/sistema": [{"name": "avvio.mp3", "dir": False, "size": 51200}],
    "/nanna": [{"name": "nanna-01.mp3", "dir": False, "size": 61440}],
}


# ESPuino costruisce il percorso dei dizionari come "http://<host>/locales/..."
# senza la porta, perche' sul box vero la web UI sta sulla 80. Qui gira sulla
# 8081, quindi la richiesta fallirebbe e le pagine resterebbero con le chiavi
# grezze al posto del testo. Serviamo la pagina con quel percorso reso
# relativo: e' una correzione del banco di prova, il fork non si tocca.
PATCH = [
    ('"http://" + host + "/locales/{{lng}}.json"', '"/locales/{{lng}}.json"'),
]


class Finto(SimpleHTTPRequestHandler):
    def __init__(self, *a, **kw):
        super().__init__(*a, directory=str(HTML), **kw)

    def _servi_file(self, percorso, tipo="text/html; charset=utf-8"):
        corpo = percorso.read_bytes()
        self.send_response(200)
        self.send_header("Content-Type", tipo)
        self.send_header("Content-Length", str(len(corpo)))
        self.end_headers()
        self.wfile.write(corpo)

    def _servi_html(self, nome):
        testo = (HTML / nome).read_text(encoding="utf-8")
        for prima, dopo in PATCH:
            testo = testo.replace(prima, dopo)
        corpo = testo.encode("utf-8")
        self.send_response(200)
        self.send_header("Content-Type", "text/html; charset=utf-8")
        self.send_header("Content-Length", str(len(corpo)))
        self.end_headers()
        self.wfile.write(corpo)

    def log_message(self, formato, *args):
        if "/locales/" in self.path or self.path.endswith((".js", ".css")):
            return
        super().log_message(formato, *args)

    # ---------- risposte finte ----------
    def _json(self, payload, codice=200):
        corpo = json.dumps(payload).encode("utf-8")
        self.send_response(codice)
        self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(corpo)))
        self.send_header("Access-Control-Allow-Origin", "*")
        self.end_headers()
        self.wfile.write(corpo)

    def do_GET(self):
        percorso = self.path.split("?")[0]
        if percorso == "/":
            # Come sul box vero dal task 9b: la radice e' la pagina "casa",
            # le impostazioni di ESPuino stanno su /avanzate.
            self.send_response(302)
            self.send_header("Location", "/casa.html")
            self.end_headers()
            return
        if percorso == "/avanzate":
            return self._servi_html("management.html")
        if percorso == "/esporta":
            return self._json({
                "formato": 1, "box": "babybox-cucina",
                "fuso": "CET-1CEST,M3.5.0,M10.5.0/3",
                "esportato": "29/10/2026 23:30",
                "tessere": [{"id": k, "valore": "#/%s#0#%d#0" % (v[0], v[1])}
                            for k, v in ASSEGNATE.items()],
                "genitori": {"volumeMassimoNormale": 14, "giorni": [[] for _ in range(7)]},
            })
        if percorso == "/explorer":
            return self._json([{"name": c, "dir": True} for c in CARTELLE])
        if percorso == "/finta-tessera":
            # Solo sul banco: fa finta che un bambino abbia appoggiato una
            # tessera, cosi' il flusso di associazione si prova senza lettore.
            query = self.path.split("?")[1] if "?" in self.path else ""
            ident = query.split("id=")[-1] if "id=" in query else "04A219B7"
            STATO_CASA["ultimaTessera"] = ident
            STATO_CASA["ultimaTesseraNota"] = ident in ASSEGNATE
            return self._json({"ok": True, "tessera": ident})
        if percorso.startswith("/api/") or percorso in ("/settings", "/info", "/genitori", "/stato", "/rfid"):
            return self._api_get(percorso)
        # La pagina "casa" ora vive nel fork (task 9b): si serve da li', cosi'
        # qui si prova la pagina vera. Il mockup resta raggiungibile per
        # confronto, ma non e' piu' lui la pagina del box.
        if percorso in ("/casa", "/casa.html"):
            return self._servi_html("casa.html")
        if percorso == "/mockup-casa.html":
            return self._servi_file(Path(__file__).parent / "mockup-casa.html")
        if percorso.startswith("/font/"):
            carattere = Path(__file__).parent / percorso.lstrip("/")
            if carattere.is_file():
                return self._servi_file(carattere, "font/woff2")
        if percorso.endswith(".html") and (HTML / percorso.lstrip("/")).is_file():
            return self._servi_html(percorso.lstrip("/"))
        return super().do_GET()

    def _api_get(self, percorso):
        if percorso == "/stato":
            return self._json(STATO_CASA)
        if "genitori" in percorso:
            return self._json(GENITORI)
        if "settings" in percorso:
            return self._json(STATO["settings"])
        if "info" in percorso:
            return self._json(STATO["info"])
        if "status" in percorso or "track" in percorso:
            return self._json(STATO["status"])
        if "rfid" in percorso or "nvs" in percorso:
            return self._json(STATO["rfid"])
        if "explorer" in percorso or "files" in percorso:
            cartella = re.sub(r".*path=", "", self.path) if "path=" in self.path else "/"
            cartella = cartella.replace("%2F", "/") or "/"
            return self._json(ALBERO_SD.get(cartella.rstrip("/") or "/", []))
        return self._json({"ok": True})

    def do_POST(self):
        lunghezza = int(self.headers.get("Content-Length", 0) or 0)
        corpo = self.rfile.read(lunghezza) if lunghezza else b""
        percorso = self.path.split("?")[0]
        query = self.path.split("?")[1] if "?" in self.path else ""
        print(f"  POST {self.path}: {corpo[:160].decode('utf-8', 'replace')}")

        # I tre tasti disegnati sulla pagina "casa": si fa finta che il box
        # obbedisca, cosi' premendoli sul Mac si vede muovere qualcosa.
        if percorso == "/comando":
            s = STATO_CASA["suona"]
            if "c=playpausa" in query:
                s["inPausa"] = not s["inPausa"]
            elif "c=prossimo" in query:
                s["traccia"] = s["traccia"] % max(1, s["tracce"]) + 1
            elif "c=dacapo" in query:
                s["traccia"] = 1
            self.send_response(204)
            self.end_headers()
            return

        # "Dimentica questa tessera": DELETE /rfid?id=...
        if self.command == "DELETE" and percorso == "/rfid":
            via = re.sub(r".*id=", "", query) if "id=" in query else ""
            STATO["rfid"] = [t for t in STATO["rfid"] if t["id"] != via]
            print(f"  tessera {via} dimenticata")
            self._json({"ok": True})
            return

        if percorso == "/importa":
            try:
                d = json.loads(corpo)
            except ValueError:
                d = {}
            self._json({"tessere": len(d.get("tessere", []))})
            return

        # L'associazione di una tessera.
        if percorso == "/rfid" and corpo:
            try:
                d = json.loads(corpo)
            except ValueError:
                d = {}
            ASSEGNATE[d.get("id", "")] = (d.get("fileOrUrl"), d.get("playMode"))
            # anche nell'elenco, cosi' la pagina "Le tessere" la vede subito
            STATO["rfid"] = [t for t in STATO["rfid"] if t["id"] != d.get("id")] + [
                {"id": d.get("id", ""), "fileOrUrl": d.get("fileOrUrl"), "playMode": d.get("playMode"),
                 "lastPlayPos": 0, "trackLastPlayed": 0}]
            print(f"  tessera {d.get('id')} -> {d.get('fileOrUrl')} (modo {d.get('playMode')})")
            self._json({"ok": True})
            return

        # "Nanna adesso" e "togli il blocco" passano da /genitori.
        if percorso == "/genitori" and corpo:
            try:
                d = json.loads(corpo)
            except ValueError:
                d = {}
            if d.get("annullaNanna"):
                STATO_CASA["riposoBloccato"] = False
            elif "nannaMinuti" in d:
                STATO_CASA["riposoBloccato"] = True

        self._json({"ok": True})

    do_PUT = do_POST
    do_DELETE = do_POST


def main():
    if not HTML.is_dir():
        raise SystemExit(f"Manca {HTML}: lancia prima ./firmware/setup-fork.sh")
    print(f"Web UI di prova su http://localhost:{PORTA}  (Ctrl+C per fermare)")
    print(f"Dal telefono: http://<ip-del-mac>:{PORTA}\n")
    ThreadingHTTPServer(("0.0.0.0", PORTA), Finto).serve_forever()


if __name__ == "__main__":
    main()
