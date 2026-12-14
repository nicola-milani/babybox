# Assegnazione dei pin

Due schede, due tabelle: la **1.0** (ESP32-S3 DevKitC-1 N16R8, PN5180,
manopola) e, più sotto, la **[v0](#versione-0--freenove-esp32-s3-wroom-cam)**
(Freenove ESP32-S3 WROOM CAM, RC522, volume su due tasti, cuffie). Il
firmware le tiene insieme in `firmware/config/settings-custom.h`, con
`-DBOX_V0` per la v0 (ambiente `boxstorie-v0`). `./firmware/prove.sh`
controlla tutte e due: nessun GPIO doppio, nessuno fra quelli da evitare.

## Versione 1.0 — ESP32-S3 DevKitC-1 N16R8

Da confermare sulla breadboard.

**Pin da evitare su questa scheda:** 33–37 (con la PSRAM **octal** della N16R8
il chip li usa tutti e cinque, non solo 35–37 come si legge in giro), 3, 45, 46
(strapping), 19–20 (USB nativa). GPIO0 è strapping ma è il tasto BOOT, e lo
usiamo apposta come tasto genitori.

**Margine:** togliendo il display erano tornati liberi sei GPIO (12–17); due
sono andati al LED di stato. Il 25 ottobre il cursore a slitta è diventato una
manopola a scatti, che ha preso 14 e 15 e ha restituito 2 e 42. Restano quindi
**2, 16 e 42**: uno dei tre diventa `HP_DETECT` se un domani arriva il jack
cuffie, gli altri due sono margine.

| Periferica | Segnale | GPIO | Note |
| --- | --- | --- | --- |
| MAX98357A | BCLK | 4 | |
| MAX98357A | LRC | 5 | |
| MAX98357A | DIN | 6 | |
| MAX98357A | SD (shutdown) | 18 | Basso = amplificatore spento |
| PN5180 | SCK | 8 | Bus SPI dedicato al lettore |
| PN5180 | MOSI | 9 | |
| PN5180 | MISO | 10 | |
| PN5180 | NSS | 11 | |
| PN5180 | BUSY | 41 | |
| PN5180 | RST | 48 | Su alcune DevKitC-1 è il LED RGB: verificare |
| PN5180 | IRQ | 1 | **Serve all'LPCD**: è il pin che sveglia il box quando appoggi la statuina. Deve essere un GPIO RTC (0–21) |
| LED di stato | Dati (WS2812) | 12 | Dietro la finestrella sul fronte |
| LED di stato | Alimentazione | 13 | Alto solo da svegli: un WS2812 assorbe ~1 mA anche spento |
| Liberi | — | 2, 16, 42 | 2 e 42 erano del cursore a slitta, tolto il 25 ottobre; 16 era del display |
| microSD | CLK | 39 | SD_MMC 1 bit, impostati con `setPins()` (vedi nota) |
| microSD | CMD | 38 | |
| microSD | D0 | 40 | |
| DS3231 | SDA | 43 | Pin UART0: i log passano dalla USB nativa |
| DS3231 | SCL | 44 | |
| Manopola volume | A (CLK) | 14 | Encoder EC11 **con scatti**; ESPuino lo legge nativamente |
| Manopola volume | B (DT) | 15 | La pressione dell'encoder **non si collega**: play/pausa ha un tasto suo |
| Tasto play/pausa | — | 21 | Pin RTC: è **il tasto che risveglia il box**; pull-up interno |
| Tasto «il prossimo» | — | 47 | Pull-up interno; non è un pin RTC, non sveglia (va bene) |
| Tasto «da capo» | — | 17 | Pull-up interno |
| Tasto genitori | — | 0 | In parallelo al tasto BOOT |
| Batteria | ADC | 7 | Partitore 100 kΩ / 100 kΩ + 100 nF |


## I pin della microSD: risolto il 18 ottobre

Non erano provvisori per scelta, ma per un problema vero: ESPuino chiama
`SD_MMC.begin()` senza `setPins()`, e sull'ESP32-S3 i pin di SD_MMC passano
dalla matrice GPIO — il core Arduino, per la variante `esp32s3`, **non ne
assegna nessuno**. Non c'erano default da adottare: senza `setPins()` la
scheda non si monta, qualunque GPIO si scelga.

Risolto con tre righe nel fork (`SdCard.cpp`, marcate `[BOX]`) che leggono
`BOX_SD_CLK/CMD/D0` dal file dei pin. 38/39/40 sono quindi definitivi, e si
cambiano da `firmware/config/settings-custom.h` come tutti gli altri.

## Verifiche sulla breadboard (spuntare quando confermato)

- [ ] GPIO48 libero (nessun LED RGB collegato) oppure spostare RST del PN5180 su GPIO16
- [ ] **Verificare anche GPIO38**: su alcune revisioni della DevKitC-1 il LED RGB sta lì, e 38 è il CMD della microSD
- [ ] SD_MMC su 38/39/40 funziona con la PSRAM octal (i pin ora sono dichiarati nel firmware)
- [ ] Log su USB nativa con UART0 occupata dal DS3231
- [ ] Partitore batteria: lettura tarata con multimetro
- [ ] Modulo microSD a 3,3 V nativo (quelli con AMS1117 + 74LVC125 non vanno)
- [ ] Regolatore 3,3 V da almeno 500 mA e bassa caduta (ME6211 / AP2112K)
- [ ] Manopola: verso di rotazione e numero di scatti coerenti col volume
- [ ] Cappucci stampati sui 12 × 12: corsa e forza provate con una mano piccola

Collegamento per collegamento e insidie note: [`cablaggio.md`](cablaggio.md).

## Versione 0 — Freenove ESP32-S3 WROOM CAM

Scritta il 13 dicembre 2026. Stesso chip e stessa memoria della DevKitC-1
(modulo WROOM-1 N16R8), quindi **stessi pin da evitare**: 33–37, 19–20, 3,
45, 46. In più, sulla Freenove:

- **38, 39, 40** sono la sua microSD: già cablati, niente fili.
- **48** è il suo LED WS2812: non lo usiamo, dentro il box non si vede. **2** è il LED blu.
- **4–18** erano della fotocamera, staccata il 12 dicembre: ora sono liberi.
- **43, 44** sono la seriale del convertitore USB della scheda: non si usano.
- Sul pettine c'è un solo pin per 5V, GND e 3V3: le linee comuni stanno sulla
  millefori.

Prima di saldare, confrontare ogni numero con la serigrafia della scheda.

| Periferica | Segnale | GPIO | Note |
| --- | --- | --- | --- |
| MAX98357 + PCM5102A | BCLK / BCK | 4 | Lo stesso filo va a tutti e due i moduli |
| MAX98357 + PCM5102A | LRC / LCK | 5 | |
| MAX98357 + PCM5102A | DIN | 6 | |
| MAX98357 | SD | 18 | Basso = altoparlante spento: ESPuino lo abbassa quando ci sono le cuffie |
| Batteria | partitore | 7 | + della cella dopo l'interruttore → 98,3 kΩ → **7** → 100,6 kΩ → GND, e 100 nF fra 7 e GND |
| RC522 | SCK | 8 | Bus SPI dedicato al lettore, come il PN5180 della 1.0 |
| RC522 | MOSI | 9 | |
| RC522 | MISO | 10 | |
| RC522 | SDA (SS) | 11 | |
| RC522 | RST | 12 | |
| RC522 | IRQ | — | Non collegato: l'RC522 non fa LPCD |
| Tasto volume − | — | 14 | Pin della manopola nella 1.0 |
| Tasto volume + | — | 15 | |
| Jack PJ-392 | contatto «cuffie» | 16 | Il contatto che si apre con la spina dentro: pin alto = cuffie |
| Tasto «da capo» | — | 17 | Riporta all'inizio della storia, come nella 1.0 |
| Tasto play/pausa | — | 21 | Pin RTC: sveglia il box |
| Tasto avanti | — | 47 | |
| Tasto genitori | — | 0 | Il tasto BOOT della Freenove; il pozzetto sul fondo si collega dopo |
| Tasto reset | EN | — | Tasto da 12 mm libero dentro il box, fra EN e GND: si preme aprendo il box. Con il tasto genitori premuto, entra in modalità caricamento firmware |
| LED di stato | dati | 13 | WS2812 singolo sotto il coperchio, alimentato dal 3V3. Quello della scheda (48) resta spento: dentro il box non si vedrebbe |
| microSD | CMD / CLK / D0 | 38 / 39 / 40 | Della scheda |
| I2C (non usato) | SDA / SCL | 41 / 42 | ESPuino apre il bus anche senza niente collegato |

Ogni tasto va fra il suo pin e GND: pull-up interno, nessuna resistenza.

**Alimentazione:** uscita dell'MT3608 (5,0 V) sul pin **5V** della Freenove e
sulla linea 5 V della millefori; MAX98357 e PCM5102A prendono i 5 V da lì.
L'RC522 va sul **3V3**, mai sul 5 V. Mai l'MT3608 e la USB del Mac insieme.

**PCM5102A, sul retro:** ponticelli 1 (FLT) basso, 2 (DEMP) basso, 3 (XSMT)
alto, 4 (FMT) basso; il pin SCK a GND. Le uscite L, R e la massa vanno al
PJ-392.

**Dalla web UI, al primo avvio:** lettore RC522 (tipo 1, già di default in
questo firmware), **riproduzione mono** sull'altoparlante, volume massimo
per altoparlante e cuffie separati.

