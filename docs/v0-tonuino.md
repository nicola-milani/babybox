# Versione 0 — un box con il kit TonUINO, solo pezzi Amazon

Decisa il 30 novembre 2026. La consegna del 20 novembre è passata e l'ordine
dei pezzi della 1.0 non è mai partito per intero. Serve un box che funzioni
**adesso**, con pezzi che arrivano in 48 ore e quasi senza saldare.

La 1.0 su ESPuino non si butta: resta il progetto, e riprende dopo. La v0 è
un ponte, non una deviazione.

## Cosa resta e cosa no

| | v0 (TonUINO) | 1.0 (ESPuino) |
| --- | --- | --- |
| Tessere NFC | **sì** — il cuore del box | sì |
| Play/pausa, avanti, indietro | tre tasti, pressione breve | tre tasti |
| Volume | due tasti, pressione breve | manopola a scatti |
| Volume massimo dei genitori | sì, dal menu genitori | sì, dalla web UI |
| Batteria e ricarica | 18650 + TP4056 USB-C + elevatore a 5 V | 18650 + TP4056 |
| Stato della batteria | «pling» quando è scarica, spegnimento quando è vuota, LED rosso/verde in carica | LED, voce, web UI |
| Accensione | interruttore a slitta | il bambino, appoggiando la tessera (LPCD) |
| Web UI, controllo genitori a orari, OTA | **no** | sì |
| Forma | il cubo del 18 ottobre (130 × 130 × 100), stampato, col fronte rifatto | box verticale 100 × 40 × 140 stampato |

## I pezzi — Amazon e Omega

Due fornitori, divisi così: **su Amazon i moduli**, che in negozio non ci
sono, **da Omega a Verona i pezzi minuti**, che lì si comprano sfusi a pochi
centesimi e si portano a casa subito. Prezzi letti il 30 novembre 2026 (su
Amazon in settimana di Black Friday).

### Amazon

Il TonUINO Set su amazon.it **non c'è**: si prendono i pezzi singoli.

| # | Articolo | € | Note |
| --- | --- | --- | --- |
| V1a | Nano V3 USB-C, 2 pezzi — Binghe, `B0DKJMJ147` | 13,99 | Il secondo è la scorta. Chip CH340 |
| V1b | DFPlayer Mini con altoparlante tondo 2 W 8 Ω — KeeYees, `B07X2CZZDJ` | 9,44 | 360 recensioni. L'altoparlante incluso basta per la v0 |
| V1c | Kit RC522, 2 pezzi — Binghe, `B0D622MFK1` | 7,99 | Con una tessera e un portachiavi ciascuno. I pin di solito vanno saldati |
| V1d | Tessere RFID **MIFARE Classic 1K (S50)** bianche, 10 pezzi — BABIQT, `B0GJK6BJ4S` | 14,99 | S50, il tipo che TonUINO usa da sempre. **Non le NTAG215 «amiibo»**, che escono per prime nella ricerca. Da 30: `B0GJKB7BFY`, 21,95 € |
| V4 | Pulsanti arcade 24 mm con microinterruttore, 10 pezzi — EG Starts, `B01N0GYUZ8` | 14,00 | Fili saldati sulle linguette, oppure faston (da Omega) |
| V5b | TP4056 USB-C con protezione, 10 pezzi — ARCELI, `B0D46FNYYN` | 7,99 | Carica a 4,2 V e protezione contro sovraccarica, scarica eccessiva e sovracorrente (scritto nell'inserzione). I due LED dicono «in carica» e «carica» |
| V5c | Elevatore MT3608, 5 pezzi — `B07G4KWV6S` | 12,02 | Porta i 3–4,2 V della cella ai 5 V del Nano e del DFPlayer |
| V8 | Cavetti dupont ELEGOO, 120 pezzi (40 F-F, 40 M-F, 40 M-M) — `B01N40EK6M` | 9,49 | Nel catalogo di Omega non ci sono. Si taglia un'estremità e si salda il filo dove serve; la femmina va sui pin |

**Totale Amazon: 89,91 €.** Più 16,99 € se la cella si prende qui (V5a, sotto).

### Omega, Verona — omegavr.it

Lun–ven 8:30–12:30 e 14:00–18:00. Codici letti dal loro catalogo online: al banco conviene ricontrollarli.

| # | Articolo | € | Note |
| --- | --- | --- | --- |
| V2 | Micro SD 32 GB Kingston — `MICROSD32GB` | 10,22 | Contro i 20 € della SanDisk su Amazon. **Non più di 32 GB**: il DFPlayer legge solo FAT32 |
| V5a | Cella 18650 **Samsung**, a testa piatta, + portabatteria (`BH-C-18650-1`, 1,51 €) | da chiedere | La marca che la distinta della 1.0 voleva. Il prezzo online non l'ho visto. In alternativa Alcapower 2600 mAh «polo consumer», cioè senza lamelle (`ALC-202820`, 6,32 €): quella con le lamelle (`ALC-202819`) è da saldare e nel portabatteria non va. Le loro celle sono «senza circuito»: la protezione la fa il TP4056 |
| V6 | Interruttore a slitta piccolo | ~1–2 | Online non trovato «a slitta»: chiederlo al banco. In mancanza, il deviatore a bilanciere `ALP-325-013` (2,11 €) fa lo stesso lavoro. Va su OUT+ del TP4056: il box si carica anche spento |
| V8b | Resistenze 1/4 W: 1 × 1 kΩ, 2 × 100 kΩ, 3 × 10 kΩ | ~0,20 | Sfuse, 0,03 € l'una. 1 kΩ per il DFPlayer, 100 kΩ per il partitore della batteria, 10 kΩ per i pull-up del lettore microSD dell'ESP32 (prova di ESPuino in parallelo) |
| V7 | Viti autofilettanti per plastica 2,5 × 10, testa svasata | ~1 | 4 per il fondo, più un paio di scorta. La scatola si stampa: vedi «La scatola», sotto |
| — | Faston femmina, termorestringente, colla a caldo | — | Solo quello che in casa manca. Lo stagno no: è nel kit saldatore |

**Se la cella non si trova da Omega** si torna alla cella già cablata su
Amazon: `B0CHY872T5`, 2600 mAh con spina XH2.54, 16,99 €. Si taglia la spina
e i due fili vanno sul TP4056.

### Facoltativo

| # | Cosa | Note |
| --- | --- | --- |
| V3 | Altoparlante 4 Ω 3 W, Ø40–57 mm | Solo se quello del DFPlayer suona male. È la A10 della 1.0 |

Attrezzi che servono: **multimetro** (senza non si tara l'elevatore) e
saldatore. Tutti e due sono nel kit saldatore preso su Amazon
(`B0D6YPJ6LC`, 26,59 €), insieme al filo di stagno.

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
  microSD si arriva svitando il fondo (4 viti).

Sorgenti in `modelli-3d/v0/sorgenti/`, STL in `modelli-3d/v0/stl/`, misure in
`parametri-v0.scad`. Si rigenera con `./modelli-3d/genera-stl.sh`.

| Pezzo | File | Orientamento | Tempo ~ |
| --- | --- | --- | --- |
| Scocca | `v0/stl/scocca-v0.stl` | **capovolta**, coperchio sul piano | 10–14 h |
| Fondo | `v0/stl/fondo-v0.stl` | faccia esterna sul piano | 2 h |
| Piatto della tessera | `case/stl/piatto-nfc.stl` | appoggiato | 15 min |
| Porticina USB | `case/stl/sportello-usb.stl` | appoggiato, bottoncino in alto | 5 min |
| Camera dell'altoparlante | `v0/stl/camera-altoparlante-v0.stl` | fondo chiuso sul piano | 35 min |

PETG, ugello 0,4, strato 0,2, 3 perimetri, 25 % (come in `modelli-3d/stampa.md`).
Nessun supporto.

**Prima di lanciare la scocca, col calibro sui pezzi arrivati** (i valori
stanno in `parametri-v0.scad`, marcati `[VERIFICARE]`):

- [ ] tasto arcade: diametro del foro (24 o 24,5), flangia, **spessore di
      pannello che le alette agganciano** (la parete è assottigliata a 2,0)
- [ ] altoparlante del DFPlayer: diametro e altezza
- [ ] portabatteria di Omega: larghezza e lunghezza
- [ ] TP4056: larghezza, lunghezza, altezza della USB-C sopra la basetta
- [ ] interruttore di Omega: foro e interasse delle viti (`SW_*` in
      `sorgenti/parametri.scad`)

Conviene stampare **prima il fondo** (2 ore) e provarci sopra portabatteria,
TP4056 e interruttore: se torna, si lancia la scocca.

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
