# Lista d'ordine — **un box solo**, due carrelli

Aggiornata al 19 ottobre 2026. Prezzi indicativi, IVA inclusa.

Si costruisce **un pezzo**. Le quantità sono quelle che servono a quel pezzo:
dove c'è scritto «conf. da N» è perché quel componente sfuso non si compra,
non perché ne servano N.

## Il criterio: cosa non può né mancare né fallire

Su AliExpress gli stessi componenti costano circa la metà, ma arrivano fra
dieci e trenta giorni e, se uno è morto, non c'è un secondo giro: alla
consegna mancano 31 giorni dall'ordine. Quindi la lista è divisa per
**conseguenza del guasto**, non per prezzo.

- **Parte A, Amazon:** i pezzi che stanno sul percorso critico delle
  settimane 1 e 2, più i due dove il rischio non è il ritardo ma la
  sicurezza e i dati. Arrivano in 48 ore e si possono rimandare indietro.
- **Parte B, AliExpress:** tutto il resto. Serve dalla settimana 3, quando
  si monta davvero. **Filtrare i venditori con magazzino in Europa**: molti
  consegnano in 3–7 giorni allo stesso prezzo.

Con la sola parte A si fanno **tutte le prove delle settimane 1 e 2**:
risveglio LPCD, audio, microSD, deep sleep col LED alimentato, taratura
della batteria, test di autonomia. Se la parte B arriva il 10 novembre, il
piano non si muove.

**La forma è stata decisa il 25 ottobre**: box verticale 100 × 40 × 140, che
sostituisce sia il cubo sia la console. Cadono con lei il TPU dei paracolpi
(angoli raccordati in PETG) e l'obbligo della ferrite (le tessere stanno in un
portatessere esterno): una ventina di euro in meno.

> **Lista operativa coi link:** `hardware/acquisti.md`, oppure la versione da
> telefono con le caselle da spuntare in `hardware/lista-acquisti.html`.
> Qui restano il criterio e il perché; lì ci sono i link.

## A · Amazon, martedì 20

| # | Cosa cercare | Q.tà | € | Perché qui |
| --- | --- | --- | --- | --- |
| A1 | `ESP32-S3-DevKitC-1 N16R8` (16 MB flash, 8 MB PSRAM **octal**) | 1 | 12–20 | È il cervello: se è morto o è la sigla sbagliata, non parte niente. Verificare **N16R8**, non N8R2/N8R8 |
| A2 | `PN5180 NFC modulo ISO15693 SPI` con antenna sul PCB | 1 | 9–14 | Il pezzo più incerto del progetto: va provato in settimana 1 perché il piano B si decide in settimana 2. Il case è disegnato su **58 × 47 × 8** |
| A2b | `RC522 RFID 13.56 MHz` (MFRC522) — **riserva** | 1 | 8–10 | **Il piano B, da comprare subito.** Legge le stesse carte e si sceglie dalla web UI, ma non ha l'LPCD: col solo RC522 il box non si sveglia all'appoggio della carta, il bambino deve prima premere un tasto. Se il PN5180 su Amazon non si trova, prenderne uno anche su AliExpress (B17) e decidere in settimana 2 |
| A3 | `18650 Samsung 35E` o `30Q` 3000–3500 mAh, nuova | 1 | 6–14 | **Non si compra in Cina**: le celle sfuse verso l'UE spesso non partono, e il mercato è pieno di celle riciclate rimarchiate. Sta dentro un oggetto che un bambino tiene in braccio |
| A4 | `MicroSD 32 GB classe 10` | 1 | 6–9 | Le contraffatte dichiarano 32 GB e ne hanno 8: te ne accorgi quando le storie si corrompono |
| A10 | `Altoparlante 4 Ω 3 W Ø40 mm` — **solo come riserva** | 1 | 6–10 | Il pezzo **buono** è B18, ultrasottile, su AliExpress: i Ø40 di Amazon sono alti 18–20 mm. Questo è solo l'assicurazione da 48 ore sul pezzo del percorso critico |
| A6 | `MAX98357A modulo I2S amplificatore` | 1 | 6–10 | Senza, in settimana 1 non si sente niente e metà delle prove si ferma |
| A7 | `ME6211C33` o `AP2112K-3.3` modulo LDO (500–600 mA) | conf. da 5 | 5–8 | **Serve a M2**: il deep sleep sotto 1 mA non si misura sulla DevKit alimentata da USB, perché il convertitore seriale e il suo regolatore assorbono molto di più. Evitare AMS1117 (caduta 1,1 V) e HT7333 (250 mA) |
| A8 | `Portabatteria 18650` contatti a molla | conf. da 2–5 | 5–7 | Serve al **test di autonomia** della settimana 2, e alla cella non si salda mai direttamente. **Misurare**: le culle sono disegnate su 24 × 78 × 20 |
| A9 | `WS2812B` singolo su breakout, o striscia corta da tagliare | 1 | 6–8 | M2 chiede il deep sleep **col LED alimentato**: senza, la misura non vale |

**Totale A, solo il necessario: 55–90 €.** Con le due riserve (A2b, A10): **69–110 €**.

## B · AliExpress, stesso giorno — magazzino Europa dove possibile

| # | Cosa cercare | Q.tà | € |
| --- | --- | --- | --- |
| B1 | `Carte NFC NTAG213 PVC CR80` (85,6 × 54) — **storie e musica** | 10 | 4–7 |
| ~~B2~~ | ~~`NTAG213 adesivi 25 mm`~~ — **non serve più**: niente dischi stampati | — | 0 |
| B3 | `TP4056 USB-C con protezione DW01` (6 pin) | conf. da 5 | 2–4 |
| B4 | `Encoder rotativo EC11 **con scatti**` albero 6 mm a D | conf. da 5 | 2–4 |
| B5 | `Microinterruttori tattili 12 × 12 mm` a bassa forza | conf. da 20 | 2–4 |
| B6 | `Modulo microSD per Arduino` (SPI/SD_MMC) | conf. da 5 | 2–3 |
| B7 | `Interruttore a slitta da pannello SS12D00` | conf. da 10 | 1–3 |
| B8 | `Foglio ferrite NFC schermante adesivo` 60 × 60, sp. 0,3–0,5 | 1 | 2–4 |
| B9 | `Micropulsante 6 × 6 mm` | conf. da 20 | 1–2 |
| B10 | `Kit resistenze 1%` + `condensatori` (100 nF, 10 µF, 220 µF) | kit | 3–5 |
| B11 | `Basette millefori` doppia faccia **50 × 70 e 30 × 70** | conf. da 5 | 2–4 |
| B12 | `Inserti a caldo M2,5` + `viti M2,5` + **grani M3** | kit | 4–6 |
| B13 | `Cavetti siliconici 26 AWG` + `connettori JST-XH 2/3 vie` | kit | 3–5 |
| B14 | `Rete anti-polvere` + `biadesivo 3M VHB` | 1 | 2–3 |
| B15 | `Viti di sicurezza` (Torx pin / triwing) M2,5 × 8 | conf. da 20 | 3–5 |
| B16 | `DS3231 modulo RTC` (con pila CR2032) | 1 | 2 |
| B17 | `PN5180 NFC module ISO15693` con antenna — **riserva** | 1 | 5–8 |
| B18 | `40mm ultra thin speaker 4ohm 3W` (spessore 5–6 mm) | 1 | 3–6 |

**Totale B, solo il necessario: 38–67 €.** Con la riserva B17: **43–75 €**.

Note di scelta:
- **B18:** è **questo** l'altoparlante buono, non A5: su Amazon i Ø40 sono
  alti 18–20 mm. A5 resta come riserva che arriva in 48 ore. Fino al 25
  ottobre questa voce era citata nel testo ma non aveva una riga in lista:
  rischiava di non essere ordinata.
- **B1:** NTAG213 (ISO 14443A). **Non** NTAG215/216 «amiibo», non Mifare Classic.
- **B2 è uscito il 25 ottobre** insieme ai dischi stampati: una tessera della
  musica è una tessera con un cerchio disegnato sopra, e il tag ce l'ha già
  dentro. −4/6 €, e una cosa in meno da incollare.
- **B3:** USB-C a 6 pin, non micro-USB: la versione a 6 pin ha la protezione.
- **B4:** **con i detent**, non liscio: ogni scatto un passo di volume, così il
  bambino sente cosa sta facendo. Il cappuccio lo stampiamo noi, quindi
  dell'albero conta solo che sia da 6 mm con la fresatura a D.
- **B5:** niente arcade. La flangia di un arcade (28–35 mm di bordo per un
  tasto da 24–30) era proprio ciò che impediva di scendere a 100 mm di
  larghezza. Con un cappuccio stampato il foro è il diametro del cappuccio più
  mezzo millimetro. **I 12 × 12 e non i 6 × 6**: hanno il doppio della corsa, e
  0,25 mm sono troppo pochi perché un bambino senta di aver premuto.
- **B6:** **non** i moduli con AMS1117 + 74LVC125, che sono per 5 V.
- **B8: serve, e il motivo è cambiato.** Fino al 18 ottobre serviva a non far
  leggere le tessere riposte nel vano; quelle ora stanno fuori, e per mezza
  giornata l'avevamo segnata come opzionale. Ma nella disposizione nuova la
  **culla della 18650 passa dietro l'antenna** (sovrapposizione di circa 9 mm),
  e il barattolo metallico della cella assorbe il campo e detuna la spira. Va
  fra il PN5180 e l'interno, ritagliata 5–10 mm più grande della spira per
  lato. Cercare «ferrite sheet NFC anti-metal».
- **B11:** l'interno del box verticale (100 × 40 × 140) ospita comodamente una
  basetta da 70 × 90.
- **B16:** opzionale. ESPuino usa l'RTC interno via NTP, e il controllo
  genitori senza ora attendibile applica la regola più restrittiva.

**Se la parte B tarda oltre il 10 novembre:** si monta lo stesso. I tasti si
simulano con un filo, il TP4056 si rimpiazza caricando la cella a parte, le
viti di sicurezza con le M2,5 del kit. L'unica cosa che non si rimpiazza
sono le carte (B1): se si vuole un paracadute, quelle si prendono su Amazon
per 8–14 € invece che per 4–7.

## C · Filamento e consumabili — negozio o Amazon

Il filamento dalla Cina non conviene: pesa, e il risparmio se lo mangia la
spedizione.

**Il filamento non si compra: ce l'hanno passato** (31 ottobre). Resta in
distinta perché il box è fatto anche di quello, ma a costo zero.

- **C1 — PETG bianco.** Un box ne usa circa **190 g**: scocca, fondo, i quattro
  cappucci e il portatessere. Un chilo fa cinque box.
- **C3 — PLA** per provino NFC e calibro, ~30 g.

Restano da comprare solo stagno, flussante e termorestringente, se non ci sono.
- ~~**C2 — TPU 95A**~~ **non serve più** (25 ottobre): gli angoli del box
  verticale sono ampiamente raccordati in PETG e fanno il lavoro dei
  paracolpi. **−15 €.**
- **PLA** per provino NFC e calibro: va bene qualsiasi avanzo. I dischi non si
  stampano più.
- Stagno, flussante, termorestringente.

## Quanto viene

| | |
| --- | --- |
| A · Amazon, il necessario | 55–90 € |
| B · AliExpress, il necessario | 38–67 € |
| C · filamento | **0 €** — passato da un amico |
| **Totale per un solo dispositivo** | **93–157 €** |
| Con le tre riserve (A2b, A10, B17) | 112–185 € |

**Due numeri diversi, e vanno tenuti separati.** I 93–157 € sono quanto
**spendi** per costruire il primo box, confezioni comprese: i venti
microinterruttori, le dieci tessere, i cinque TP4056, i cinque LDO. Quello che
finisce **dentro** un box vale circa **65–105 €**, ed è il numero che conta se
un giorno se ne fa un secondo — per quello servirebbero solo i pezzi singoli.

Col filamento regalato il principio «sotto 60 € per box» è **vicino ma non
raggiunto**: mancano una ventina di euro, e i pezzi più cari sono quelli su cui
non si risparmia — la scheda, il lettore NFC e la cella.

Numeri ricalcolati voce per voce da `bom.csv` il 25 ottobre: erano in giro
quattro totali diversi in tre documenti. **Questa tabella è l'unica buona**,
gli altri file la citano. Il massimo della forbice suppone di comprare anche
il PLA (C3), che probabilmente hai già, e l'opzione più cara ovunque.

**Quanto costa un box**, cioè i soli pezzi che ci finiscono dentro, confezioni
spalmate: **70–110 €**. Il principio scritto a inizio progetto diceva «sotto
60 € per box» e **non è rispettato** — va rivisto il principio o tolto
qualcosa.

Comprando tutto su Amazon erano 190–245 €: si risparmiano **45–55 €** senza
mettere la data in mano alla dogana.

## Attrezzi che servono davvero

Saldatore a temperatura regolabile con punta fine (per gli inserti a caldo
serve una punta apposita, o la punta vecchia a 220 °C), multimetro con
misura di corrente in µA (per il deep sleep < 1 mA), pinzette, tronchesino.

## Appena arrivano i pezzi: misurare questi cinque

Il case è parametrico ma va rigenerato se qualcosa non torna. Col calibro:

| Componente | Misura da prendere | Parametro in `modelli-3d/sorgenti/parametri.scad` |
| --- | --- | --- |
| Altoparlante | diametro e altezza totale | `ALT_D`, `ALT_ALT` |
| Manopola (EC11) | corpo, lunghezza e diametro dell'albero, profondità dietro al pannello | `ENCODER_*` |
| Microinterruttori 12 × 12 | lato, altezza del fungo, **corsa e forza** | `MICRO_*` |
| PN5180 | ingombro del modulo con l'antenna | `PN_X`, `PN_Y`, `PN_ALT` |
| Portabatteria | larghezza × lunghezza × altezza | `BATT_HOLDER_*` |

Poi `./modelli-3d/genera-stl.sh` e si stampa.

## Cosa NON ordinare adesso

- **Scorte di qualunque cosa.** Si fa un pezzo solo; le uniche quantità in
  più sono le confezioni multiple, che non si evitano.
- **PCB custom:** è la milestone M6, dopo il 20 novembre. Per la 1.0 si va di
  millefori.
- **Niente**, sul fronte lettore: l'RC522 è passato in parte A proprio
  perché il piano B non va comprato quando serve, va comprato prima.
- **Una seconda 18650:** l'autonomia si misura prima di decidere se serve.
