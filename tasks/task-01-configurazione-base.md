# Task 1 · Configurazione di base (M1 e M2)

Portare ESPuino sull'ESP32-S3 N16R8 con i pin di `hardware/pinout.md` e le opzioni di `firmware/config/impostazioni-box.md`.

**Già fatto (17 ottobre):** i tre file di configurazione esistono in `firmware/config/` e si applicano con `./firmware/applica-config.sh`. In ESPuino 3.1 LPCD, pausa togliendo il tag e salvataggio della posizione sono impostazioni della web UI, non `#define`: quello che resta da fare qui è la prima compilazione, la taratura della batteria e il punto aperto su GPIO48 (i pin microSD sono risolti dal 18 ottobre).

**Accorciato il 25 ottobre:** il cursore a slitta è diventato una manopola a scatti, e ESPuino **legge nativamente un encoder**. La lettura del cursore — codice ADC, media, isteresi — non si scrive più.

## Gesti del bambino (solo pressione breve)
- Manopola = volume, uno scatto un passo.
- Tasto play/pausa (il più grande, colore diverso) = ferma e riparte.
- Tasti «da capo» e «il prossimo» = muovono la storia.
- Appoggiare la tessera = parte la storia. **Non** resta dentro: la pausa la fa il tasto.
- Nessuna pressione lunga o combinazione di tasti.

## Volume
- Encoder EC11 con scatti su GPIO14/15, letto nativamente da ESPuino.
- Il volume della web UI resta un **limite**: la manopola non lo supera mai.
- La posizione non è visibile come lo era quella del cursore: il volume vive in NVS e si ritrova all'accensione.

## Gesti del genitore
- Tasto incassato sul fondo = attiva/disattiva modalità setup. Tutto il resto dalla web UI.

## Accettazione
- [ ] La carta avvia la storia in meno di 1 s
- [ ] Il tasto play/pausa ferma e fa ripartire dal punto salvato
- [ ] Appoggiandola a box addormentato il box si sveglia
- [ ] Un bambino di 2 anni usa manopola e tasti senza aiuto
- [ ] La corsa dei microinterruttori 12 × 12 si sente: preme e capisce di aver premuto
- [ ] La percentuale di batteria non oscilla più di 3 punti
- [ ] Deep sleep sotto 1 mA (misurato col multimetro)
