# Manuale di assemblaggio — box audio 1.0

Scritto il 31 ottobre 2026 come **controprova dell'ordine**: ogni pezzo è
chiamato col suo riferimento di distinta (`A1`, `B18`, …), gli stessi di
[`hardware/acquisti.md`](../hardware/acquisti.md) e
[`hardware/bom.csv`](../hardware/bom.csv).

**Come si usa:** leggilo prima di ordinare, con la lista d'acquisto accanto. Se
arrivi a un passo e il pezzo che nomina non è nel carrello, l'ordine è
incompleto. Alla fine, al passo 8, c'è l'elenco di quello che questo manuale ha
scoperto di aver bisogno **e che in distinta non c'è**.

I GPIO non si ripetono qui: l'unica fonte di verità è
[`hardware/pinout.md`](../hardware/pinout.md), e i collegamenti filo per filo
stanno in [`hardware/cablaggio.md`](../hardware/cablaggio.md). Se questo
manuale e quei due non coincidono, valgono quelli.

---

## 0 · Distinta di arrivo — spunta i pacchi

Un box, un pezzo per riga. Le quantità sono «quanti ne monti», non quanti ne
compri: le confezioni multiple sono inevitabili.

| Rif | Componente | Ne monti | Dove si compra | Si usa al passo |
| --- | --- | --- | --- | --- |
| `A1` | ESP32-S3-DevKitC-1 N16R8 | 1 | Amazon | 3.2 |
| `A2` | PN5180 con antenna | 1 | Amazon | 3.5 |
| `A3` | Cella 18650 Samsung 35E / 30Q | 1 | nkon.nl o Amazon | 3.1 |
| `A4` | MicroSD 32 GB classe 10 | 1 | Amazon | 3.3 e 7 |
| `A6` | MAX98357A I2S | 1 | Amazon | 3.4 |
| `A7` | LDO 3,3 V ME6211 / AP2112K | 1 | Amazon | 3.1 |
| `A8` | Portabatteria 18650 a molle | 1 | Amazon | 3.1 e 4 |
| `A9` | WS2812B su breakout | 1 | Amazon | 3.7 |
| `B1` | Carte PVC CR80 NTAG213 | 8 | AliExpress | 3.5 e 7 |
| `B3` | TP4056 USB-C 6 pin con DW01 | 1 | AliExpress | 3.1 |
| `B4` | Encoder EC11 **con detent** | 1 | AliExpress | 3.7 |
| `B5` | Microinterruttori 12 × 12 | 3 | AliExpress | 3.7 |
| `B6` | Modulo microSD **3,3 V nativo** | 1 | AliExpress | 3.3 |
| `B7` | Interruttore a slitta SS12D00 | 1 | AliExpress | 3.1 |
| `B8` | Foglio di ferrite 60 × 60 | 1 | AliExpress | 4.3 |
| `B9` | Micropulsante 6 × 6 | 1 | AliExpress | 3.7 |
| `B10` | Passivi: 100k, 10k, 100 nF, 10 µF, 220 µF | 1 set | AliExpress | 3.1 e 3.3 |
| `B11` | Millefori 50 × 70 e 30 × 70 | 2 | AliExpress | 3.1 |
| `B12` | Inserti a caldo M2,5, viti M2,5, grani M3 | 1 set | AliExpress | 4.1 e 5 |
| `B13` | Cavetto siliconico 26 AWG, connettori JST-XH | 1 set | AliExpress | tutti |
| `B14` | Rete anti-polvere, biadesivo 3M VHB | 1 set | AliExpress | 4.2 e 4.3 |
| `B15` | Viti Torx pin o triwing M2,5 × 8 | 4 | AliExpress | 5 |
| `B16` | Modulo RTC DS3231 | 1 | AliExpress | 3.6 |
| `B18` | Altoparlante Ø40 **ultrasottile 5–6 mm** | 1 | AliExpress | 3.4 e 4.2 |
| `C1` | PETG bianco | ~190 g | già in casa | 2 |
| `C3` | PLA | ~30 g | già in casa | 2 |
| `C4` | Portatessere | stampato | — | 2 |

**Riserve** — si comprano adesso proprio perché servono quando non c'è tempo
di ordinarle:

| Rif | Cosa | Quando la usi |
| --- | --- | --- |
| `A2b` | RC522 (MFRC522) | Se `A2` è morto o non legge: passo 3.5, con la rinuncia al risveglio all'appoggio |
| `A10` | Altoparlante Ø40 qualsiasi | Se `B18` tarda: fa suono sul banco al passo 3.4, **non** va nel case |
| `B17` | Secondo PN5180 | Ricambio; arriva tardi, è facoltativo |

**Buchi nella numerazione, perché non li cerchi:** A5 non esiste (era il
vecchio altoparlante, diventato `A10` il 31 ottobre). `B2` (tag adesivi) e `C2`
(TPU) sono stati eliminati il 25–26 ottobre e restano in distinta a quantità
zero perché non si pensi che manchino.

### Attrezzi e consumabili

| Cosa | Nota |
| --- | --- |
| Saldatore a temperatura regolabile, punta fine | Per `B12` serve la punta per inserti a caldo, o la punta vecchia a 220 °C |
| Multimetro **con misura in µA** | Senza la portata µA, M2 (deep sleep < 1 mA) non si misura |
| Calibro | Passo 1: è lui che decide se il case si stampa |
| Pinzette, tronchesino | |
| Stampante 3D | Kobra S2 / S3 Max, ugello 0,4 |
| Alimentatore da banco con limite di corrente | Facoltativo ma consigliato al passo 3.1 |

---

## 1 · Prima di stampare: cinque misure col calibro

Questo passo viene **prima** della stampa, e non si salta. Il case è
parametrico: le quote dei componenti sono dichiarate in
`modelli-3d/sorgenti/parametri.scad` e diciotto di esse sono marcate
`[VERIFICARE]`, cioè sono stime prese dai cataloghi.

| Componente | Misura | Parametro |
| --- | --- | --- |
| `B18` altoparlante | diametro e **altezza totale col magnete** | `ALT_D`, `ALT_ALT` |
| `B4` encoder | corpo, lunghezza e Ø albero, profondità dietro il pannello | `ENCODER_*` |
| `B5` tasti | lato, altezza del fungo, **corsa e forza** | `MICRO_*` |
| `A2` PN5180 | ingombro del modulo con l'antenna | `PN_X`, `PN_Y`, `PN_ALT` |
| `A8` portabatteria | larghezza × lunghezza × altezza | `BATT_HOLDER_*` |

Due di queste misure possono far ridisegnare il box, non solo rigenerarlo:

- **`B18` sopra 10 mm**: la camera chiusa dietro il cono si svuota e il suono
  peggiora. Il limite non è l'ingombro — la cella sta *sotto* la cassa, non
  dietro — è il volume d'aria.
- **`B5` con corsa troppo corta o forza troppo alta**: i cappucci Ø20 e Ø26 e
  la loro sede vanno rifatti. È la verifica da fare **con una mano piccola**,
  non con la tua.

Per `A3` c'è una scelta da dichiarare: `BATT_TIPO` vale `"portabatteria"`
(cella nuda in `A8`) oppure `"cella"` (pacco precablato fermato con fascette).
Cambi la riga, rigeneri, e la culla si rifà da sola.

---

## 2 · Stampare

> ⚠️ **Questo passo è bloccato al 31 ottobre.** Gli STL della forma decisa il
> 25 ottobre **non esistono**: in `modelli-3d/case/` c'è il cubo 130 × 130 ×
> 100, in `modelli-3d/v2-console/` la console 180 × 110, e `parametri.scad`
> dichiara da sé che quei pezzi **non vanno stampati**. La scocca verticale
> 100 × 40 × 140 va modellata, e con lei la sede di `B6`, `B16` e `A9` (vedi
> passo 8).

Quando esisteranno, con `C1` (PETG bianco): scocca, fondo, quattro cappucci
(tre tasti `B5` + manopola `B4`), portatessere `C4`. Con `C3` (PLA): provino
NFC e calibro parti piccole — questi due **si possono stampare oggi**, sono gli
unici STL ancora validi.

Il provino NFC si stampa prima di tutto il resto: serve al passo 3.5 per
misurare a quanti millimetri di PETG il lettore smette di leggere.

---

## 3 · Montaggio sul banco

La regola di tutto il passo 3: **si accende e si verifica a ogni sotto-passo.**
Se qualcosa fuma, sai cos'è. Nessun pezzo va nel case prima che il banco
funzioni per intero.

### 3.0 · Prima di dare tensione, la prima volta

- [ ] Continuità fra VBAT e GND: deve essere **aperto**
- [ ] Polarità di `A8`: + al `B3` **B+**, − a **B−**
- [ ] Il carico parte da **OUT+/OUT−** di `B3`, non dai poli della cella
- [ ] Nessun modulo da 5 V sulla linea 3,3 V
- [ ] `B7` in posizione **off**
- [ ] Prima accensione **senza** `A3`, da alimentatore da banco a 3,7 V con
      limite 300 mA

### 3.1 · Alimentazione — e solo alimentazione

Su una delle due basette `B11` (la 50 × 70), con cavetto `B13`:

1. `B3` (TP4056 USB-C a 6 pin): `B+`/`B−` verso `A8`, `OUT+`/`OUT−` verso il
   carico. **Il carico esce da OUT, mai dai poli della cella**: il DW01 sta fra
   `B−` e `OUT−`, e prendendo tensione dalla cella lo salti — una cella
   dimenticata accesa scenderebbe sotto 2,5 V, si rovina, e ricaricarla dopo è
   pericoloso.
2. `B7` (SS12D00) in serie su `OUT+`. Così il box **si carica anche spento**:
   l'interruttore stacca il carico, `B3` vede solo la cella e chiude bene la
   carica.
3. `A7` (ME6211 o AP2112K) da VBAT a 3V3. **Niente AMS1117**: con la cella a
   3,4 V ha 1,1 V di caduta e non ce la fa.
4. Da `B10`: 220 µF elettrolitico + 10 µF ceramico + 100 nF sul 3V3. I picchi
   del WiFi arrivano a 400 mA per pochi ms; senza serbatoio il box si riavvia
   da solo.
5. Da `B10`: partitore 100 kΩ / 100 kΩ fra VBAT (dopo `B7`) e GND, presa
   centrale verso l'ADC con 100 nF a massa. A 4,2 V l'ADC deve leggere 2,10 V.

**Verifica:** accendi senza nient'altro collegato e **misura 3,3 V**. Solo
dopo monta `A3`.

**Masse:** una sola stella sul negativo della cella. Il ritorno
dell'altoparlante arriva alla stella **da solo** — in comune con le masse dei
comandi, il volume «frigge» sui bassi.

### 3.2 · La scheda

`A1` va su **strip femmina**, non saldata: deve poter uscire. Prima accensione,
log sulla USB nativa (`ARDUINO_USB_CDC_ON_BOOT=1`).

**Quando colleghi la USB di `A1` per programmare, il box deve essere spento**
(`B7` su off): altrimenti due alimentatori spingono sulla stessa 3V3.

**Da verificare su questo esemplare, prima di saldare qualunque altra cosa:**
dov'è il LED RGB di bordo. Sta su GPIO48 o su GPIO38 secondo la revisione, e
noi usiamo **48 per l'RST di `A2`** e **38 per il CMD di `B6`**. Qualunque
revisione arrivi, una delle due collide. Le vie d'uscita: RST su GPIO16
(libero), oppure i pin della microSD si cambiano da
`firmware/config/settings-custom.h`.

### 3.3 · microSD

`B6` sulla 3V3, con i due pull-up da 10 kΩ di `B10` su CMD e DAT0.

**Insidia:** i moduli «microSD per Arduino» più diffusi hanno un AMS1117 e un
traslatore 74LVC125 pensati per i 5 V, e a 3,3 V non funzionano. Serve un
**3,3 V nativo**, o si cabla direttamente il portacard nudo.

**Verifica:** `A4` formattata FAT32, leggi un file dal log.

### 3.4 · Audio

`A6` (MAX98357A) alimentato da **VBAT, non dal 3V3**: così i picchi dell'audio
non abbassano la tensione al microcontrollore. `GAIN` lasciato libero (9 dB).
Il pin `SD` va pilotato: basso = ampli spento, ed è quello che evita il «toc»
all'accensione.

L'altoparlante è `B18`, con coppia intrecciata di `B13` tenuta lontana dai
fili della manopola. Se `B18` non è ancora arrivato, qui va `A10` — solo per
sentire un suono, e **sapendo che la taratura del volume fatta su `A10` non
vale** se le due impedenze non sono uguali.

**Verifica:** un MP3 da `A4`.

### 3.5 · Lettore NFC

`A2` su bus SPI dedicato, cavi **sotto i 10 cm** e lontani dall'altoparlante.
Se il modulo ha un pin 5V/VIN, prova prima a 3V3; se la portata non basta,
alimentalo da VBAT lasciando i segnali a 3,3 V.

**L'IRQ non è opzionale:** è il filo che sveglia il box quando il bambino
appoggia la tessera (LPCD), e deve stare su un GPIO RTC.

**Verifica, in tre prove:**

1. UID di una carta `B1` letto a contatto;
2. UID letto **attraverso il provino NFC** stampato al passo 2: ti dice a
   quanti millimetri di PETG smette di leggere. La parete fra il fondo dello
   scanso e l'antenna è **1,2 mm** — se non legge a 1,2, lo scanso va
   ridisegnato;
3. **gli UID di tutte e otto le carte `B1`, uno per uno, e verifica che siano
   diversi.** I lotti economici a volte arrivano con UID duplicati: due storie
   finirebbero sulla stessa carta, e te ne accorgeresti dopo averle registrate.

Se `A2` non legge o è morto: `A2b`, che si sceglie dalla web UI senza
ricompilare. Si perde il risveglio all'appoggio — il bambino deve premere
play/pausa prima di appoggiare la carta.

### 3.6 · Orologio

`B16` (DS3231) su I²C, sui pin di UART0 — per questo i log vanno sulla USB
nativa.

**Modifica obbligatoria prima di montarlo:** questi moduli caricano la pila
attraverso una resistenza da 200 Ω. Con una CR2032, che **non** è ricaricabile,
la resistenza va **dissaldata**; l'alternativa è montare una LIR2032
ricaricabile. Senza una delle due, la pila perde o scoppia.

### 3.7 · Comandi e LED

| Pezzo | Collegamento |
| --- | --- |
| `B4` encoder | A e B con 100 nF verso GND vicino al pin, contro i rimbalzi; comune a GND. **La pressione dell'encoder non si collega**: play/pausa ha un tasto suo |
| `B5` ×3 | un capo al GPIO, l'altro a GND, pull-up interno |
| `B9` tasto genitori | un capo al GPIO, l'altro a GND, in parallelo al BOOT |
| `A9` WS2812 | DIN ai dati, **VDD a un GPIO e non al 3V3 fisso** |

`A9` va alimentato da GPIO perché un WS2812 assorbe ~1 mA anche con il LED
spento: lasciandolo sul 3V3 il box non scenderebbe mai sotto il milliampere
che M2 richiede. Con un solo LED i ~10 mA di picco li regge il GPIO.

**Verifica:** ogni scatto di `B4` un passo di volume, verso giusto; i tre `B5`
fanno la cosa che dicono; `B9` tenuto premuto apre la modalità configurazione;
`A9` cambia colore.

> **Nota su `cablaggio.md`:** il passo 6 della sua sequenza di montaggio dice
> ancora «E-paper → schermata di prova». Il display è uscito dal progetto il 18
> ottobre: quel passo non esiste.

---

## 4 · Montaggio nel case

> ⚠️ **Bloccato finché il passo 2 non è fatto.** La disposizione qui sotto
> viene dalla tabella «Dentro» di [`forma-del-box.md`](forma-del-box.md).

### 4.1 Preparare la scocca

Inserti a caldo M2,5 di `B12` nei quattro pilastrini, col saldatore a 220 °C.
Si fanno **prima** di montare qualunque elettronica: se un inserto va storto si
rifà il pezzo, e non vuoi rifarlo con dentro la cella.

### 4.2 Fronte

| Dove | Cosa |
| --- | --- |
| x 6–46, y 10–50 | `B18`, con la rete anti-polvere di `B14` dietro la griglia |
| centro (72, 24) | `B4`, cappuccio Ø20 stampato fermato sull'albero col **grano M3** di `B12` — senza il grano il cappuccio resta in mano |
| centro (92, 14) | `A9` dietro la finestrella da 0,8 mm |
| centri (18, 66) e (44, 66) | i due `B5` piccoli, cappucci Ø20 |
| centro (76, 66) | il `B5` di play/pausa, cappuccio Ø26 **di colore diverso** |
| x 5–95, y 84–140 | lo scanso della tessera, vuoto: dietro ci va `A2` |

### 4.3 Dietro lo scanso

1. Foglio di ferrite `B8`, ritagliato **5–10 mm più grande della spira per
   lato**, incollato col biadesivo VHB di `B14` fra `A2` e l'interno del box.
   Serve perché la culla di `A3` passa alle spalle dell'antenna per circa 9 mm
   e il barattolo metallico della cella assorbe il campo.
2. `A2` appoggiato alla parete dello scanso: l'antenna va **sul bordo esterno**,
   è la posizione migliore per la portata.

### 4.4 Dentro

| Colonna | Pezzi |
| --- | --- |
| Sinistra, in alto | `B18` |
| Sinistra, sotto l'altoparlante | `A8` con `A3`, **in piedi** (24 × 78 × 20: montata così la profondità è 20, non 24) |
| Destra, in piedi | `A1` sulle strip femmina |
| Basso a destra | `B3`, `A6`, `A7` sulle basette `B11` |
| Retro / fondo | `B9` nel pozzetto da 6 mm, `B7` a vista, USB-C di `B3` sul fondo **senza porticina** |

Lo stack critico di profondità, dietro i due cappucci piccoli: 2,4 di parete +
~10 di `B5` col cappuccio + 20 di culla `A8` = **32,4 su 40**, con 7,6 mm di
margine.

---

## 5 · Chiusura

1. **Riempi `A4` al computer adesso.** Dopo questo passo la microSD non si
   raggiunge più senza riaprire: non c'è nessuno sportello, perché una microSD
   è una parte piccola che un bambino di due anni si mette in bocca, e non
   esiste uno sportello comodo per te che non sia comodo anche per lui.
2. Fondo avvitato con le quattro `B15` (Torx pin o triwing) nei quattro
   inserti `B12`. Un bambino non le apre — e sono anche la via d'ingresso se
   l'OTA fallisce, quindi **la chiave va tenuta col cavo di ricarica**.

---

## 6 · Prima accensione

1. `B7` su on. Il box non conosce nessuna rete, quindi apre la sua e lo dice.
2. Dal telefono, sulla rete del box: scegli il WiFi di casa, il nome del box,
   la lingua e il **fuso orario** (dal 29 ottobre sta in NVS, non più compilato
   nel firmware: un box regalato in un altro fuso avrebbe le fasce della nanna
   sfasate di ore).
3. Associa la prima carta `B1`: è il gesto da cronometrare, M3 chiede **meno di
   30 secondi dal telefono**.
4. Imposta il tetto del volume e le fasce di riposo, e registra il messaggio
   della nanna.

**In una casa senza WiFi** il box resta sulla propria rete, e lì la pagina
«casa» non compare: `/` in modalità access point serve la pagina leggera del
portale captive. La UI completa risponde comunque su `/avanzate`, ma va
digitata a mano (vedi passo 8).

---

## 7 · Taratura, e cosa va misurato

| Cosa | Come | Dove sta scritto |
| --- | --- | --- |
| Partitore batteria | multimetro contro la lettura dell'ADC, ±3 punti | task 1 |
| Tetto del volume | fonometro o orecchio, **sull'altoparlante `B18` definitivo**, non su `A10` | vincolo non negoziabile |
| Deep sleep | multimetro in µA: **sotto 1 mA**, con `A9` alimentato | M2 |
| Autonomia | riproduzione a volume medio fino a scarica, una giornata | sett. 2 |

Sul deep sleep, una cosa da aspettarsi: il LED RGB **di bordo** di `A1` è
alimentato dal 3V3 in permanenza e assorbe circa 1 mA da solo — è il motivo per
cui il *nostro* `A9` sta su un GPIO. Se il milliampere non si raggiunge, il
sospetto numero uno è quello, e si risolve tagliandone l'alimentazione.

---

## 8 · Quello che questo manuale ha scoperto che manca

Scritto il manuale, quattro pezzi che servono per montare **non hanno una riga
in distinta**, e due hanno una riga ma non un posto.

### Manca la riga in distinta

| Cosa | Serve al passo | Perché non si può saltare |
| --- | --- | --- |
| **Strip femmina 2,54 mm** per `A1` | 3.2 | `cablaggio.md` e `forma-del-box.md` dicono entrambi «DevKit su strip femmina», ma `B11` sono le millefori e `B13` è cavo e JST-XH. Le strip non sono in nessuna delle due |
| **Lettore di schede microSD** per il PC | 5 | È il passo irreversibile: se la scheda non si riempie prima di chiudere, si riapre il case. Se il Mac non ha lo slot, senza l'adattatore il passo 5 non si fa |
| **Punta o chiave Torx pin / triwing** M2,5 | 5 | `B15` sono le viti. L'inserto per girarle non è né in distinta né negli attrezzi — e `B15` dice «la chiave va tenuta col cavo di ricarica», quindi una chiave era data per esistente |
| **Stagno, e un cavo USB-C** | tutti, e 6 | Consumabili probabilmente già in casa: da confermare, non da ordinare al buio |

Facoltativo, dipende da una scelta al passo 3.6: una **LIR2032** se preferisci
non dissaldare la resistenza da 200 Ω di `B16`.

### Ha la riga, non ha il posto

La tabella «Dentro» di `forma-del-box.md` assegna un volume a cinque cose:
altoparlante, cella, `A2`, `A1`, e il gruppo `B3`/`A6`/`A7`. Non a `B6`
(lettore microSD), non a `B16` (orologio), non a `A9` (LED).

Per `B6` pesa più che per gli altri due, perché ha un vincolo suo: **deve
stare dove una mano ci arriva a case aperto**, orientato in modo che la scheda
si spinga e si estragga con le dita, non sepolto sotto `A1` in piedi. E
«modulo» o «portacard nudo» cambiano molto l'ingombro: è una scelta da fare
quando si modella, non dopo.

Nessun controllo automatico lo prende: `verifica-ingombri.py` confronta 21
volumi, ma è scritto sulla console v2. **Per la forma verticale non esiste
ancora un controllo delle collisioni.**

### Due incoerenze nei documenti, trovate scrivendo

- `PIANO_DI_LAVORO.md` dice ancora che fuori resta «la USB-C dietro una
  porticina scorrevole». Il 25 ottobre la porticina è stata eliminata: la USB-C
  di `B3` è a vista sul fondo.
- `cablaggio.md`, sequenza di montaggio, passo 6: «E-paper → schermata di
  prova». Il display è uscito il 18 ottobre.
