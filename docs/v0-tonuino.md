# Versione 0 — un box su ESP32 con ESPuino, coi pezzi che arrivano subito

**7 dicembre 2026: niente TonUINO, solo ESP32.** Il 30 novembre la v0 era
nata sul kit TonUINO (Nano + DFPlayer), con un ESP32 in parallelo per
provare ESPuino. Prima che partisse l'ordine si è scelto un solo
percorso: l'ESP32, perché è l'hardware che arriva alla 1.0 aggiornando il
software. Il rischio è accettato: ESPuino non l'abbiamo ancora fatto
girare, e se si blocca a Natale il box potrebbe non essere pronto.

Le sezioni su collegamenti, firmware, menu genitori e microSD più sotto
sono ancora quelle di TonUINO: si riscrivono quando la Freenove è sul banco.

## Cosa resta e cosa no

| | v0 (ESP32, RC522) | 1.0 |
| --- | --- | --- |
| Tessere NFC | **sì** — il cuore del box | sì |
| Play/pausa, avanti, indietro | tre tasti, pressione breve | tre tasti |
| Volume | due tasti, pressione breve | manopola a scatti |
| Volume massimo dei genitori | sì, dalla web UI | sì, dalla web UI |
| Batteria e ricarica | 18650 + TP4056 USB-C + elevatore a 5 V | 18650 + TP4056 |
| Stato della batteria | partitore sul GPIO 7, web UI; LED rosso/verde del TP4056 in carica | LED, voce, web UI |
| Accensione | interruttore a slitta | il bambino, appoggiando la tessera (LPCD, serve il PN5180) |
| Web UI, OTA | **sì**, sono di ESPuino | sì |
| Controllo genitori a orari | solo con l'ora dalla rete WiFi | sì, anche senza WiFi (DS3231) |
| Cuffie | **sì**: jack da 3,5 mm, PCM5102A sugli stessi pin I2S (4, 5, 6), rilevamento del jack sul GPIO 16, volume massimo separato | come la v0 |
| Forma | il cubo del 18 ottobre (130 × 130 × 100), stampato, col fronte rifatto | box verticale 100 × 40 × 140 stampato |

Per arrivare alla 1.0 si **aggiunge** hardware, senza buttare niente:
PN5180 al posto dell'RC522, DS3231, manopola del volume, tasto genitori.
Il jack delle cuffie entra nella v0, se i pezzi arrivano in tempo. Le cuffie USB-C
sono state scartate: ESPuino non sa fare da host audio USB, e il box avrebbe
due prese USB-C da confondere. Il Bluetooth non c'è: l'ESP32-S3 ha solo il BLE.

## I pezzi — Amazon e Omega

**Su Amazon i moduli**, che in negozio non ci sono, **da Omega a Verona i
pezzi minuti**. Stato all'11 dicembre 2026: **ordine Amazon partito**, pezzi di Omega sul
tavolo. Da qui l'hardware della v0 è fissato: davanti a un attrito si
adatta il firmware, non i pezzi.

### Amazon — ordine dell'11 dicembre

| # | Articolo | € | Arriva | Note |
| --- | --- | --- | --- | --- |
| E1 | ESP32-S3 Freenove WROOM **CAM**, 16 MB (FNK0085B), con microSD da 1 GB — `B0F48DV38M` | 22,95 | 12 dic | Modulo WROOM-1 16 MB flash + 8 MB PSRAM, cioè N16R8 come la DevKitC-1: stessi GPIO da evitare. **Slot microSD sulla scheda, già collegato ai GPIO 38/39/40** del nostro firmware: niente fili né lettore. La fotocamera si stacca dal connettore piatto, perché usa gli stessi GPIO di audio, RC522 e tasti (4–18); il connettore resta vuoto. Il 48 è il LED WS2812, il 2 il LED blu. Sul pettine c'è un solo pin 5V, un solo GND, un solo 3V3: da qui la millefori. Presa l'8 dicembre al posto della Lite (`B0FRRJCDHF`), che lo slot non ce l'ha |
| E2 | Amplificatore MAX98357A I2S, 3 pezzi — Hailege | 10,99 | 12 dic | Stesso chip e stessi pin (LRC, BCLK, DIN, GAIN, SD, GND, VIN) del `B0HJ2RP7YQ`, che era slittato al 17. Pin da saldare; GAIN scollegato = 9 dB |
| E4 | Altoparlante 4 Ω 3 W, 2 pezzi — Tyenaza, `B098TN7115` | 11,49 | 12 dic | |
| E5 | Convertitore PCM5102A I2S «GY-PCM5102» — Youmile, con cavo audio da 3,5 mm | 15,89 | 13 dic | Per le cuffie. Sul retro i quattro ponticelli vanno saldati (1 basso, 2 basso, 3 alto, 4 basso): su molti moduli arrivano aperti. Il jack della scheda non ha l'interruttore: le cuffie vanno sul PJ-392 (V9) |
| V1c | Kit RC522, 2 pezzi — Binghe, `B0D622MFK1` | 7,99 | 14 dic | ESPuino lo legge: `RFID_READER_TYPE_RUNTIME` = 1 (MFRC522 SPI). Niente LPCD. I pin di solito vanno saldati. Nel kit ci sono una tessera bianca e un portachiavi: bastano per le prime prove |
| V1d | Tessere RFID **MIFARE Classic 1K (S50)** bianche, 10 pezzi — BABIQT, `B0GJK6BJ4S` | 14,99 | 15 dic | **Non le NTAG215 «amiibo»**, che escono per prime nella ricerca |
| V4 | Pulsanti tondi da 12 mm, momentanei, 12 pezzi in 6 colori — GTIWUNG | 12,99 | 12 dic | Fili da 12 cm già saldati, si fissano col dado. Presi il 5 dicembre al posto degli arcade EG Starts da 24 mm (`B01N0GYUZ8`), che arrivavano l'11. Durata dichiarata oltre 10.000 pressioni: i 7 di scorta servono a cambiare play e avanti quando cedono |
| V5b | TP4056 USB-C con protezione, 10 pezzi — ARCELI, `B0D46FNYYN` | 7,99 | 12 dic | Carica a 4,2 V e protezione contro sovraccarica, scarica eccessiva e sovracorrente. I due LED dicono «in carica» e «carica» |
| V5c | Elevatore MT3608, 5 pezzi — `B07G4KWV6S` | 12,52 | 12 dic | Porta la cella ai 5 V del pin 5V della Freenove. **Serve**: il regolatore della scheda (SOT-223, probabilmente un AMS1117: sigla da leggere) vuole circa 4,4 V in ingresso, e dalla cella diretta l'ESP32 si riavvierebbe |
| V10 | Basetta millefori 50 × 70 mm — POPESQ | 7,36 | 13 dic | Da Omega non c'era. Linee comuni di GND, 3V3 e 5V |
| — | Kit saldatore 60 W con multimetro e stagno — `B0D6YPJ6LC` | 27,99 | 12 dic | Il multimetro serve a tarare l'elevatore |

**Totale Amazon: 153,15 €**, 125,16 € senza il kit saldatore. Il box può
suonare dal **14 dicembre**, quando arriva l'RC522.

**La microSD (V2) non si compra**: per cominciare basta quella da 1 GB che
arriva con la Freenove, una decina abbondante di ore di MP3.

### Omega, Verona — omegavr.it

Presi l'11 dicembre:

| # | Articolo | Note |
| --- | --- | --- |
| V5a | Cella 18650 blu e portabatteria singolo coi fili | Cella **Samsung INR18650-29E** (2900 mAh), arrivata a 3,55 V. Provare col multimetro che il + della cella tocchi la lamella del portabatteria: su alcune celle a testa piatta il bordo di plastica lo impedisce. Le celle di Omega sono senza circuito: la protezione la fa il TP4056 |
| V6 | Interruttore a slitta da pannello, doppio (6 piedini), con due alette a vite | Sul corpo **non c'è nessuna scritta** (letto il 13 dicembre): si usano **le due metà in parallelo**, ponticellando i due piedini centrali e i due esterni dal lato «acceso», così regge il doppio. Sta prima dell'elevatore, porta la corrente della cella, fino a 1 A col volume alto: a montaggio fatto, controllare che non scaldi col volume al massimo. Va su OUT+ del TP4056: il box si carica anche spento. Viti non ce ne sono: si incolla sul fondo con la colla a caldo, i fori delle alette restano vuoti |
| V8b | Resistenze, 5 pezzi | Per il partitore servono 2 × 100 kΩ: misurate il 13 dicembre **98,3 kΩ** e **100,6 kΩ**, buone tutte e due. Il rapporto vero (circa 0,5 con l'1 % di scarto) si mette nel firmware, e la lettura della batteria si confronta col tester |
| V8c | Condensatore a film, scatolino blu | Al posto del ceramico: sul partitore va bene uguale. Sigla **`100n K`**: 100 nF ±10 %, proprio quello previsto (letto il 13 dicembre). Ingombro grande: sulla millefori va in piedi su un bordo |

Da andare a prendere:

| # | Articolo | € | Note |
| --- | --- | --- | --- |
| V9 | Jack stereo 3,5 mm da pannello **con interruttore**, PJ-392 — `ELC-04/03106-00` | 0,33 | Contare i piedini: **5**. Quello da 3 non ha l'interruttore, e senza ESPuino non sa che le cuffie sono inserite |
| — | Nastro isolante | — | Solo se in casa manca |

**Non si comprano:**

- **Filo (V8d):** si usa un vecchio cavo di rete (UTP): dentro ci sono 8 fili
  rigidi da 24 AWG di colori diversi. In mancanza, i fili dei tasti di
  scorta. I ponticelli corti sulla millefori si fanno coi reofori tagliati
  delle resistenze.
- **Guaina termorestringente:** le saldature dei fili della batteria sono
  sulle piazzole del TP4056, non sulla cella. Quelle scoperte si coprono
  con nastro isolante o una goccia di colla a caldo.
- **Viti (V7):** il fondo è a incastro, vedi sotto.

## La scatola — si stampa

Deciso il 1° dicembre: niente scatola comprata, si stampa col PETG che c'è.
Si riusa il **case a cubo del 18 ottobre** (130 × 130 × 100), che era nato
proprio per tasti arcade e tessera appoggiata sopra. Cambia il fronte.

```
   vista dall'alto          vista di fronte
 ┌────────────────┐    ┌────────────────┐
 │  ┌──────────┐  │    │ (⏮)  (▶)  (⏭) │
 │  │ tessera  │  │    │                │
 │  └──────────┘  │    │ (−)  ░░░░  (+) │
 │                │    │      ░░░░      │
 └────────────────┘    └────────────────┘
```

- **Sopra:** la vaschetta della tessera, chiusa dal `piatto-nfc`. Sotto il
  piatto si incolla l'RC522.
- **Fronte:** in alto indietro, play, avanti; in basso volume − e + ai lati
  dell'altoparlante. Fori a goccia troncata, così si stampano senza supporti;
  la punta resta sotto la flangia del tasto.
- **Retro:** la USB-C del TP4056 dietro la porticina scorrevole, un
  forellino per vedere i LED di carica, gli sfiati.
- **Fondo:** interruttore, sponde del portabatteria, una torretta che porta
  il TP4056 alla quota della presa. Niente sportellino: alla cella e alla
  microSD si arriva togliendo il fondo.
- **Fondo a incastro, senza viti** (11 dicembre): quattro alette a scatto,
  una per lato, entrano in una gola dei rinforzi della scocca. Il dente
  tiene con una faccia a 45 gradi: a mano il fondo non si tira, perché
  non c'è niente da afferrare. Si apre infilando un cacciavite piatto
  nella tacca sotto il bordo, accanto a un'aletta, e facendo leva.
  Dentro c'è una cella al litio: un bambino non deve poterlo aprire.
  Misure in `AGG_*` di `parametri-v0.scad`, profilo in `aggancio-v0.scad`.

Sorgenti in `modelli-3d/v0/sorgenti/`, STL in `modelli-3d/v0/stl/`, misure in
`parametri-v0.scad`. Si rigenera con `./modelli-3d/genera-stl.sh`.

| Pezzo | File | Orientamento | Tempo ~ |
| --- | --- | --- | --- |
| Scocca | `v0/stl/scocca-v0.stl` | **capovolta**, coperchio sul piano | 10–14 h |
| Fondo | `v0/stl/fondo-v0.stl` | faccia esterna sul piano | 2 h |
| Piatto della tessera | `case/stl/piatto-nfc.stl` | appoggiato | 15 min |
| Porticina USB | `case/stl/sportello-usb.stl` | appoggiato, bottoncino in alto | 5 min |
| Camera dell'altoparlante | `v0/stl/camera-altoparlante-v0.stl` | fondo chiuso sul piano, innesto in alto | 30 min |

PETG, ugello 0,4, strato 0,2, 3 perimetri, 25 % (come in `modelli-3d/stampa.md`).
Nessun supporto.

**Prima di lanciare la scocca, col calibro sui pezzi arrivati** (i valori
stanno in `parametri-v0.scad`). Le misure del 12 dicembre erano lette dal
bordo del cursore del calibro invece che dallo 0 del nonio, circa 2,3 mm
in meno ciascuna: il primo fondo stampato non accoglieva né il
portabatteria né la levetta. **Rimisurate il 13 dicembre:**

- [x] tasto da 12 mm: filetto 12, testa 17,5, dado 16 ai vertici, 10 mm
      dietro la testa, circa 6,5 mm di filetto. Niente guarnizione: testa,
      parete, rondella spaccata, dado. Prima di stampare, provare che il
      dado prenda un paio di giri pieni su 2,4 mm di spessore; se no, via
      la rondella e una goccia di colla
- [x] altoparlante 4 Ω (`B098TN7115`): 40 mm di diametro, alto 19. Tubo
      lungo 25 mm, camera girata (fondo chiuso dalla parte opposta
      all'altoparlante) e corta 8 mm per non toccare il portabatteria
- [x] portabatteria di Omega: 21 × 75,5, alto 19
- [x] Freenove ESP32-S3 CAM: basetta 28 × 51, 57 con l'antenna del modulo
      che sporge in cima. Due USB-C sul lato corto opposto
- [x] TP4056: basetta 17 × 27, USB-C alta 3,5 che sborda di ~1 mm. Il
      bordo della basetta entra per 1,5 mm in un incasso del retro: così
      la presa sta a ridosso della porticina e la spina entra fino in
      fondo (col retro spesso 5,8 mm non ci arrivava)
- [x] interruttore di Omega: levetta 4 × 5,5 che sporge 6, corsa 3,
      alette a 20 mm. La levetta è il doppio dei 3 mm del fondo:
      l'interruttore sta su due rialzi da 3,3 sotto le alette e la punta
      resta 0,3 mm dentro l'incasso. Si incolla, i fori delle alette fanno
      da presa per la colla (`SW_*` in `parametri-v0.scad`)
- [ ] jack PJ-392: diametro del filetto. **Nella scocca il foro non c'è
      ancora**: va aggiunto prima di stampare la scocca

**12 dicembre, sera: il fondo è in stampa** sulla Kobra 2 Neo, in PLA
opaco bianco (`./modelli-3d/slicer/slica.sh <stl> pla`, 2 h 10 min,
42,5 g). In casa c'era PLA, non PETG: il primo tentativo, con un gcode da
PETG e il piano a 80 °C, ha staccato il primo strato. Il PLA va bene per
la v0 in casa; si deforma sopra i 55–60 °C, quindi niente sole né auto.

Conviene stampare **prima il fondo** (2 ore) e provarci sopra portabatteria,
TP4056 e interruttore: se torna, si lancia la scocca. Le alette si provano
solo con la scocca: se il fondo esce troppo facilmente si alza `AGG_DENTE`,
se non entra o un'aletta si rompe si allunga `AGG_LUNG`.

> **Superato il 7 dicembre.** Da qui in giù (collegamenti, firmware, menu
> genitori, batteria, microSD, vincoli) il testo descrive ancora la v0 su
> TonUINO. Resta come riferimento finché non si riscrive per l'ESP32 con
> ESPuino: i pin veri sono in `hardware/pinout.md`.

## Collegamenti (TonUINO Classic, 5 tasti)

Dalla tabella in testa a `src/constants.hpp` di TonUINO-TNG V3.3.3.

| Da | A | Note |
| --- | --- | --- |
| Nano D2 | DFPlayer TX | |
| Nano D3 | **resistenza 1 kΩ** → DFPlayer RX | Senza resistenza il DFPlayer fa rumore |
| Nano D4 | DFPlayer BUSY | |
| Cella + / − | TP4056 B+ / B− | Dai fili del portabatteria, o dalla spina tagliata della cella cablata. Saldature coperte da termorestringente |
| TP4056 OUT+ | interruttore → MT3608 VIN+ | |
| TP4056 OUT− | MT3608 VIN− | |
| MT3608 VOUT+ / VOUT− | Nano **5V** (non VIN) e DFPlayer VCC / GND | **Prima tarare il trimmer a 5,0 V col multimetro, a Nano scollegato.** Esce regolato anche a 20 V e più: collegato così com'è arriva, brucia tutto |
| Dopo l'interruttore: 100 kΩ → **A5** → 100 kΩ → GND | | Partitore della batteria. Sta dopo l'interruttore, così a box spento non consuma |
| Nano 5V / GND | DFPlayer VCC / GND | |
| DFPlayer SPK1 / SPK2 | altoparlante | Due fili intrecciati, nessuno dei due a massa |
| Nano D13 / D12 / D11 | RC522 SCK / MISO / MOSI | |
| Nano D10 / D9 | RC522 SDA(SS) / RST | |
| Nano **3V3** / GND | RC522 3.3V / GND | **Mai a 5 V**: l'RC522 si brucia |
| Nano A0 | tasto play/pausa | Ogni tasto fra il pin e GND, nessuna resistenza (pull-up interno) |
| Nano A1 / A2 | tasti volume + / volume − | |
| Nano A3 / A4 | tasti avanti / indietro | |
| Nano A7 | niente | Lasciato libero di proposito: serve per il caso |
| Nano A5 | partitore della batteria | Vedi sopra |

Al banco, prima di chiudere: ogni tasto deve fare quello che c'è scritto
sopra, con una **pressione breve**. Se volume e avanti/indietro risultano
scambiati, si inverte dal menu genitori (impostazione «inverti i tasti del
volume»): non si dissalda niente.

## Firmware: TonUINO-TNG V3.3.3

Release del 25 febbraio 2026. Nel changelog si legge anche una 3.4.0 datata
1 novembre, ma una release vera non c'è: si usa la V3.3.3.

- Ambiente PlatformIO **`TonUINO_Classic_5`**, che accende già `TonUINO_Classic` e `FIVEBUTTONS`.
- In `src/constants.hpp` si toglie il commento da **`DISABLE_SHUTDOWN_VIA_BUTTON`**.
  Senza questa riga, tenere premuto play/pausa a box fermo manda il box in
  spegnimento, e un bambino non capisce perché non suona più.
- Sempre lì, **`BAT_VOLTAGE_MEASUREMENT`** (pin A5, partitore 100k/100k già
  previsto per il Classic). Delle due coppie di soglie si tengono quelle
  **Li-PO, 3,40 / 3,20 V**, non le Li-Ion da 2,95 / 2,90: con quelle la
  cella scende troppo prima che il box avvisi. Il commento di TNG dice «non
  consigliato per il Classic»: col Nano alimentato da un 5 V stabile
  dell'elevatore la misura dovrebbe reggere, ma va **confrontata col
  multimetro** al banco.
- **Modello del DFPlayer:** si sceglie in `constants.hpp` dopo aver letto la
  sigla sul chip. Il default (`Mp3ChipIncongruousNoAck`) va bene per i
  cloni più comuni.
- **Una modifica al core, piccola e in un commit a parte:** `Buttons::isReset()`
  in `src/buttons.cpp` deve restituire sempre `false`. Se all'accensione
  play, avanti e indietro sono tenuti premuti, oggi TonUINO **cancella tutte
  le impostazioni**. Il volume massimo torna al default, cioè **25 su 30**:
  un bambino che schiaccia tutto mentre il genitore accende cancella il
  limite del volume. È proprio il caso del vincolo che non si negozia.
  Per azzerare le impostazioni resta la voce del menu genitori, protetta dal PIN.

Il firmware si prende da un nostro fork di TonUINO-TNG, con le stesse regole
del fork di ESPuino: niente pull request verso il progetto originale.

## Il menu genitori

Si apre tenendo premuti **play/pausa + volume + + volume −** per un secondo.
È una combinazione, quindi la si protegge:

1. **PIN a 4 cifre** (impostazione «blocca il menu»).
2. **Mai creare la tessera admin.** Il codice di TNG la fa entrare nel menu
   **senza chiedere il PIN**: chi la trova apre tutto.
3. Dal menu, prima di consegnare il box:
   - **volume massimo** (il default è 25 su 30: va abbassato, si parte da 15 e
     si prova nella stanza del bambino);
   - **volume iniziale**, più basso del massimo;
   - **standby** a 30 minuti.

## La batteria e il suo stato

Cosa sa il box della batteria, nella v0:

- **sta finendo** (sotto 3,40 V): un «pling» che si ripete, anche mentre suona;
- **è vuota** (sotto 3,20 V): il box si spegne da solo;
- **è in carica / carica**: LED rosso e verde del TP4056, visibili da un
  forellino accanto alla presa USB-C.

Una percentuale non c'è: senza schermo né web UI non avrebbe dove apparire.

**L'interruttore lo spegne davvero, lo standby no.** In standby il Nano
dorme ma assorbe sulle decine di milliampere, più quello che consuma
l'elevatore. Con la cella da 2600 mAh fanno **pochi giorni**. Il box quindi si
spegne con l'interruttore, e si carica anche spento perché l'interruttore sta
dopo il TP4056. Se ci si dimentica, la protezione del TP4056 stacca la cella
prima che si rovini.

**Più avanti, se serve:** un interruttore elettronico Pololu (`B01KE16K1C`,
19,45 €) sulla linea dei 5 V, comandato da TonUINO sul pin D7. Il box si
spegnerebbe davvero da solo, ma è un pezzo in più da cablare. Nella v0 non
c'è.

## La microSD

- Cartelle **`01` … `99`**, una per tessera. Dentro, **`001.mp3` … `255.mp3`**,
  senza buchi nella numerazione.
- Le cartelle **`mp3`** e **`advert`** (le voci del menu) vengono dallo zip
  ufficiale della scheda SD di TNG, che corrisponde alla release scelta.
- Formattare in FAT32 e, dal Mac, prima di espellere:
  `dot_clean /Volumes/<nome>`. I file nascosti di macOS confondono il
  DFPlayer.

## I vincoli di `CLAUDE.md`, uno per uno

| Vincolo | Nella v0 |
| --- | --- |
| Volume massimo limitato dal firmware | **Sì**: `spkMaxVolume` dal menu, più la modifica a `isReset()` |
| Il bambino non usa pressioni lunghe | **Sì**: le cinque funzioni sono tutte a pressione breve. Una pressione lunga per sbaglio salta 10 brani, legge il numero del brano o torna al primo: niente di dannoso. Lo spegnimento col tasto è disattivato |
| Il tasto genitori sul fondo | **Deroga**: al suo posto il PIN del menu |
| Controllo genitori in memoria non volatile | Il volume sì (EEPROM). Le regole a orari no: **non ci sono nella v0** |
| Niente internet nella web UI | La web UI nella v0 non c'è |
| GPIO da evitare | Riguardano l'ESP32-S3, non il Nano |

## Da verificare all'arrivo

- [ ] Il set contiene RC522 e tessere; sigla del chip del DFPlayer
- [ ] L'RC522 legge una tessera attraverso la parete della scatola (2–3 mm)
- [ ] Elevatore tarato a 5,0 V **prima** di collegare il Nano
- [ ] Tensione letta da TonUINO (log seriale) uguale a quella del multimetro, ±0,05 V
- [ ] Il TP4056 carica a box spento, e i LED si vedono dal forellino
- [ ] Volume massimo provato nella stanza del bambino
- [ ] Accendendo con tutti i tasti premuti, le impostazioni restano
