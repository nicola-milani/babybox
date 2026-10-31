# Specifiche di progetto

Copia di lavoro del documento *Box racconta storie open source — Progetto*. Pin in `../hardware/pinout.md`, componenti in `../hardware/bom.csv`, task firmware in `../tasks/`.

## Panoramica

Box audio per bambini, open source e a batteria: si appoggia — o si fa scorrere da sotto — una **tessera** (PVC, formato carta di credito, con il tag NFC già dentro) nello **scanso sul fronte**, e il box riproduce dalla microSD. La tessera non resta dentro: la riproduzione la governa il tasto play/pausa, e la tessera può tornare nel portatessere.

Forma e misure: [`forma-del-box.md`](forma-del-box.md) — box verticale 100 × 40 × 140, deciso il 25 ottobre 2026.

Le tessere stanno in un **portatessere esterno** stampato: la collezione resta in vista e il bambino sceglie guardando.

Principi:
- **Componenti comuni ed economici** (Amazon, AliExpress, negozi di elettronica). Il principio diceva «sotto 60 € per box»: **il conto vero al 31 ottobre è 65–105 €** per box, col filamento regalato: il principio non è ancora rispettato, ma per una ventina di euro.
- **Batteria 18650 sostituibile con ricarica USB-C**, livello di carica visibile, almeno 10 ore di ascolto.
- **Gestione via WiFi** da browser: caricamento audio e associazione tag, senza app.
- **Case, cappucci dei tasti e portatessere stampati in 3D**, adatti dai 2 anni: nessuna parte piccola staccabile, comandi grandi, volume massimo limitato da firmware.
- **Carte delle storie comprate già fatte** (18 ottobre): una carta stampata costava due ore di stampa e una pausa a metà per infilare il tag; una carta CR80 con NTAG213 dentro costa 0,40 € e si disegna con un adesivo.
- **Firmware** basato su un fork di ESPuino (PlatformIO): aggiungiamo solo controllo genitori, italiano e una pagina semplice per i genitori.
- **Storie e musica:** storie registrate in casa, canzoncine caricate dai genitori. **Tutto sta su tessere** (25 ottobre): i dischi stampati sono stati eliminati, una tessera della musica è una tessera con un cerchio disegnato sopra. Si perde il principio «la forma dice il tipo» — restava il solo modo non scritto di distinguerli a due anni — quindi il disegno deve essere **nettamente diverso**, non una sfumatura: a quell'età le immagini si riconoscono, le differenze sottili no.
- **Controllo genitori via WiFi:** fasce orarie e modalità nanna dal telefono.

## Architettura hardware

L'ESP32-S3 è il centro: ogni periferica ha un bus dedicato (I2S audio, SPI per PN5180, SD_MMC 1 bit, I2C per DS3231). L'interruttore stacca tutto, compreso l'amplificatore, alimentato direttamente dalla batteria.

Autonomia stimata: 150–250 mA in riproduzione a volume medio → 12–15 ore con 3000 mAh; deep sleep sotto 1 mA.

## Funzioni: cosa c'è già in ESPuino e cosa facciamo noi

| Funzione | Già in ESPuino | Nostro lavoro |
| --- | --- | --- |
| Lettura delle tessere | Sì: RC522 e PN5180 | Configurare PN5180 e risveglio all'appoggio (LPCD) |
| Pausa togliendo la tessera | Sì, opzione | **Disabilitarla** (25 ottobre): la tessera non resta dentro |
| Riproduzione MP3 da SD | Sì, audiolibro con salvataggio posizione | Configurare, volume massimo |
| Musica | Sì: singolo, ripetizione, casuale | Tipo di tag "musica" e caricamento in un passo (task 8) |
| Associazione tag | Sì, web UI con backup | Nessuno |
| Manopola volume e tasti | Sì, tutti e due nativi | Niente: il cursore a slitta è stato abbandonato il 25 ottobre proprio perché ESPuino legge l'encoder e la slitta no |
| Batteria e deep sleep | Sì | Tarare il partitore |
| Web UI e caricamento file | Sì, DE/EN | Traduzione italiana (task 3) |
| Come si sa cosa fa | Anello LED | **Niente schermo** (18 ottobre): lo stato si legge dalla web UI, al bambino lo dice la tessera nello scanso, che resta in vista, e la batteria scarica il box la annuncia a voce. In più **un LED RGB** dietro una finestrella sul fronte, che ESPuino sa già pilotare: livello di batteria al risveglio, WiFi, modalità configurazione, conferma del tag |
| Suoni di sistema | Sì | Registrarli in italiano (task 4) |
| Controllo genitori | In parte: sleep timer, blocco comandi | Fasce orarie, nanna, messaggio vocale (task 6) |

Il risveglio appoggiando la carta (LPCD) funziona solo con tag ISO 14443: gli NTAG213 vanno bene.

## Web UI

Web UI di ESPuino tradotta in italiano, su `nomebox.local`.
- **Già disponibile:** esplora file SD, associazione carta → cartella con modalità, volume/sleep/WiFi, backup associazioni.
- **Da configurare:** password al primo avvio, nome del box (es. `babybox-cucina`), volume massimo, WiFi sempre attivo in risparmio energetico mentre il box è acceso.
- **Caricamenti grandi:** oltre 50 MB meglio copiare la microSD dal PC: la microSD è dentro il case, si svita il fondo. Fuori resta solo la USB-C, protetta da una porticina scorrevole.
- **Pagina "Controllo genitori"** (task 6), **pagina "Backup"** (task 7), **associazione con tipo** storia/musica e flusso "Nuovo disco" (task 8).
- **Accettazione:** associare una nuova carta da telefono richiede meno di 30 s.

## Stampa 3D

Geometria del box in [`forma-del-box.md`](forma-del-box.md); come si stampa in `../modelli-3d/README.md`.

**Da rifare (25 ottobre):** scocca, fondo, cappucci dei tasti, cappuccio della manopola, portatessere. Restano buoni provino NFC e calibro. **I dischi non si stampano più**: la musica sta su tessere.

## Decisioni prese

- **Firmware:** fork di ESPuino; aggiungiamo controllo genitori e italiano.
- **Niente display** (18 ottobre): la web UI dice tutto ai genitori, la tessera dice tutto al bambino. Risparmiati 12–18 € e una settimana di lavoro.
- **Forma e comandi** (25 ottobre): box verticale 100 × 40 × 140 al posto di cubo e console; tessera nello scanso sul fronte che non resta dentro; tre tasti con cappucci stampati su microinterruttori 12 × 12 al posto degli arcade; manopola a scatti al posto del cursore a slitta; portatessere esterno. Cade il TPU: −15 €, e un pezzo di task 1 in meno. La ferrite resta, con un motivo nuovo: dietro l'antenna passa la culla della batteria.
- **Suono di conferma della tessera** (25 ottobre): un tocco breve e morbido quando la lettura riesce, più un secondo suono diverso per la tessera sconosciuta. Serve a riempire il silenzio fra l'appoggio e l'inizio della storia, che a box addormentato dura due o tre secondi. Registrazione in task 4 (6 dB sotto le storie); lato firmware serve un aggancio sul riconoscimento del tag, che ESPuino non ha.
- **Aggiornamento del firmware** (25 ottobre): via OTA dal browser, già configurato (due partizioni da 6,25 MiB). La USB-C esterna è quella del caricabatterie; se l'OTA fallisce si aprono le quattro viti Torx. Niente secondo foro.
- **Batteria:** 18650 sostituibile, ricarica USB-C.
- **Contenuti:** storie registrate da noi (task 4), canzoni caricate dai genitori (task 8).
- **Quantità:** un box su millefori, schema in KiCad. Kit per altre famiglie solo dopo (M6). Vendere box finiti richiede marcatura CE (sicurezza giocattoli): da verificare prima.
- **Età:** dai 2 anni.
- **Più box in casa:** uno per casa, nessuna sincronizzazione; export/import (task 7).
- **Licenza:** GPL come ESPuino; modelli 3D CC BY-SA 4.0.
- **Ricarica notturna:** sì, WiFi sempre attivo non è un problema.
- **Messaggio nanna:** registrato dai genitori, caricato da web UI.
- **Musica nelle fasce di riposo:** una canzone conta come una storia.
