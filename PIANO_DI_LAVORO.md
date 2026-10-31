# Piano di lavoro — consegna venerdì 20 novembre 2026

Partenza: sabato 17 ottobre 2026. Aggiornato **sabato 25 ottobre**: mancano
**26 giorni**. L'ordine, previsto per martedì 20, **non è ancora partito**.

## Cosa significa "pronto" il 20 novembre

Un box completo e funzionante (milestone M1–M5 in versione essenziale):

- case in PETG chiuso, elettronica su millefori, batteria 18650 con ricarica USB-C;
- almeno **5 tessere** con storie registrate e **3 tessere** con canzoni;
- firmware: tessere, play/pausa, manopola del volume, tasti, deep sleep, web UI in italiano con pagina casa, controllo genitori;
- test d'uso con un bambino superato; repository pubblico con README e STL.

**Fuori dal 20 novembre** (dopo la 1.0): PCB custom, M6 kit per altre famiglie, esportazione "personaggio" in TAR se il tempo stringe.

**Non si fa:** nessuna pull request verso ESPuino o altri progetti altrui. Correzioni e traduzione restano nel fork.

## Dove siamo, in due righe

Il software è ancora **avanti di due settimane** sul piano; l'hardware è fermo
dov'era il 18 ottobre, perché l'ordine non è stato fatto. Tutto il rischio
della consegna sta in un punto solo: **la data in cui arrivano i pezzi**.

La settimana 1 non ha prodotto il firmware che era in programma: ha prodotto un
**ridisegno completo dell'oggetto fisico** (25 ottobre), nato dal guardarlo a
grandezza naturale sullo schermo. Non è tempo perso — è il genere di scoperta
che a case stampato costa dieci volte tanto — ma va contato per quello che è:
il firmware della settimana 1 è slittato.

### Deciso il 25 ottobre

- **Forma**: box **verticale 100 × 40 × 140**, angoli morbidi, al posto sia del
  cubo sia della console. Dettagli in [`docs/forma-del-box.md`](docs/forma-del-box.md).
  Volume giù del 37 %.
- **La tessera non resta dentro**: si appoggia nello scanso sul fronte, la
  riproduzione la governa un tasto **play/pausa**. Le tessere stanno in un
  portatessere esterno.
- **Manopola a scatti** al posto del cursore a slitta: ESPuino legge
  nativamente un encoder, la slitta no. Sparisce un pezzo di task 1, si
  liberano due GPIO e 330 µA sempre accesi.
- **Tasti con cappucci stampati** su microinterruttori 12 × 12 invece che
  arcade: la flangia degli arcade era ciò che impediva di scendere a 100 mm.
- **Via il TPU**: −15 € sull'ordine. La ferrite invece resta: dietro l'antenna
  passa la culla della batteria, ed è un motivo nuovo, non quello vecchio.
- **Aggiornamento via OTA** dal browser: già configurato, due partizioni da
  6,25 MiB. Nessun secondo foro per la USB dell'ESP32.

### Fatto nel fine settimana (17–18 ottobre)

| | |
| --- | --- |
| Repository | Progetto e fork di ESPuino, pubblici, con licenze (GPL-3.0 e CC BY-SA 4.0). 19 + 9 commit |
| Firmware | **Compila** per ESP32-S3 N16R8: RAM 15,4 %, flash 46,7 %, zero avvisi |
| Task 3 · italiano | **Finito** (era previsto per la settimana 1): 0 etichette non tradotte su 2426 |
| Task 6 · controllo genitori | **Software finito** (era previsto per la settimana 3): logica con 47 verifiche, innesto nel firmware, pagina web. Manca la prova sul box |
| Modelli 3D | 18 STL erano pronti il 18 ottobre. Il 25 la forma è cambiata: **di quelli restano buoni solo disco, provino NFC e calibro**; scocca, fondo, raccoglitori e console sono da rimodellare |
| Console v2 | **Completa e alla pari col cubo** (18 ott, sera): sostegni interni, sede della ferrite, paracolpi in TPU, interruttore e tasto genitori sul retro, porticina USB sua, carta che entra tutta con la tacca di estrazione. `verifica-ingombri.py` confronta 21 volumi e dà zero collisioni |
| Progetto elettrico | Lista d'ordine, schema di cablaggio, pinout chiuso |
| Banco di prova | Verifiche che girano sul Mac in un secondo; web UI navigabile senza hardware |
| Mockup | Pagina "casa" per i genitori, provabile dal telefono |
| Display | **Tolto** (18 ott): −12/18 € per box, −1 settimana di lavoro, +6 GPIO liberi, fronte del case chiuso |
| Carte | **Statuine → carte CR80 comprate** (18 ott): niente stampa, niente pausa M600, niente tag da incollare. Vassoio del coperchio rifatto rettangolare, 88 × 62, accetta carta e disco |
| Retro | microSD **dentro** il case; fuori resta la USB-C dietro una **porticina scorrevole** che non si sfila |
| ~~Raccoglitori~~ | Superati il 25 ottobre: le tessere stanno in un **portatessere esterno**, staccato dal box e non agganciato al retro (ci finirebbe sopra l'antenna) |
| LED di stato | **Un WS2812** dietro una finestrella da 0,8 mm: batteria, WiFi, modo. ESPuino lo pilota già; alimentato da GPIO per non rovinare il deep sleep |
| Fuori casa | **Modalità configurazione** con pressione lunga sul tasto genitori: apre la rete del box e lo dice a voce |

### Non fatto, e blocca tutto

- [ ] **Ordinare i componenti — in ritardo di cinque giorni** (`hardware/ordine.md`). Lista per **un pezzo solo**, divisa per conseguenza del guasto: nove voci su Amazon (percorso critico delle settimane 1–2, più batteria e microSD dove il rischio è sicurezza e dati), il resto su AliExpress filtrando i venditori con magazzino in Europa. **93–157 € in tutto** per il primo box, confezioni comprese; 112–185 € con le tre riserve. Il filamento non si paga: è stato regalato. La lista non dipende dalla scelta fra cubo e console: ferrite e TPU sono gli unici pezzi della sola console
- [ ] Stampare provino NFC e calibro parti piccole
- [ ] Confermare l'elenco delle 5 storie e 3 canzoni
- [ ] Installare l'estensione PlatformIO in VS Code (per compilare senza riga di comando)

## Il rischio principale: l'ordine non è ancora partito

Era il rischio numero uno del piano e **si è avverato**. Oggi, 25 ottobre, è in
ritardo di cinque giorni sulla data prevista, e ogni giorno in più si somma
direttamente alla fine.

- **Amazon** (parte A: scheda, lettore, batteria, microSD, altoparlante, amplificatore, regolatore, portabatteria, LED): ordinando lunedì 19 arrivano **mercoledì 21 o giovedì 22**. Con questi soli si fanno tutte le prove delle settimane 1 e 2, M2 compresa.
- **AliExpress** (parte B: tessere, tag, TP4056, manopola, tasti, altoparlante sottile, minuteria, ferrite): 3–7 giorni dai venditori con magazzino in Europa, 10–30 dalla Cina. Serve dalla **settimana 3**, quando si monta davvero. Se tarda oltre il 10 novembre si monta lo stesso: i tasti si simulano con un filo, la cella si carica a parte, le viti di sicurezza si rimpiazzano con le M2,5 del kit. L'unica voce senza rimpiazzo sono le carte — se si vuole un paracadute, quelle si prendono su Amazon per 8–14 € invece che per 4–7.

**Se l'ordine slitta di una settimana**, M1 slitta con lui e il piano perde il
suo margine: resta la 1.0, ma senza test di autonomia e senza il secondo giro
di stampa del case.

## Settimana per settimana (riscritto)

> **Il calendario è slittato di una settimana.** La vecchia settimana 2 era
> datata 26 ott–1 nov come la 1b: ora la 1b tiene quelle date e tutto il
> resto scala. La settimana 5 non esiste più — il margine che avevamo se l'è
> preso il ritardo dell'ordine, e il freeze del 18 novembre resta dov'era.

| Settimana | Firmware (io) | Hardware / 3D (tu) | Contenuti (tu) | Uscita (gate) |
| --- | --- | --- | --- | --- |
| ~~0 · 17–18 ott~~ | ~~fork, compilazione~~ **+ task 3 e 6** | ordine **da fare** | elenco **da fare** | ✅ firmware compila |
| ~~1 · 19–25 ott~~ | ~~pagina casa, web UI, fuso orario, DS3231~~ **slittate** | **ordine non fatto**; al suo posto il **ridisegno della forma** (25 ott) | elenco **da fare** | ❌ M1 non tentabile senza pezzi |
| **1b · 26 ott–1 nov** | **Simulatore del box** (`docs/superpowers/specs/2026-10-25-simulatore-box-design.md`); pagina "casa"; fuso orario in memoria | **Ordine, appena possibile.** Rimodellare il case sulla forma nuova; stampa provino NFC e calibro | Elenco definitivo; registrare 2 storie | Simulatore provabile; **M1 appena arrivano i pezzi** |
| **2 · 2–8 nov** | Task 1: manopola, tasti, deep sleep, taratura batteria. Prova dell'LPCD e della modalità configurazione | Alimentazione su breadboard; stampa del case v1 e del portatessere | Altre 2 storie; suoni di sistema, compresa «modalità configurazione» | **M2:** sleep < 1 mA **col LED alimentato da GPIO**, batteria ±3 punti. **Avviare il test di autonomia** |
| **3 · 9–15 nov** | Task 8 (tessere della musica); prova sul banco del task 6 + dissolvenza; annuncio vocale della batteria; colori del LED | Correzioni → case v2; dischi col tag (pausa M600); adesivi sulle carte | 5ª storia; 3 canzoni; messaggi della nanna | Blocco nanna vero sul box |
| **4 · 16–20 nov** | Task 7 (export/import); task 5 (allineamento ESPuino); OTA | Montaggio su millefori dentro il case; verifiche del prototipo | Normalizzazione a −16 LUFS | **M3 + M4:** carta associata dal telefono in 30 s; verifiche superate |
| **5** | *scomparsa*: lo slittamento di una settimana se l'è mangiata. **Freeze mercoledì 18**, correzioni e test con un bambino entro il 20 | | | **M5:** release venerdì 20 |

M3 (firmware) e M4 (case) vanno in parallelo dalla settimana 2.

## Cosa dice lo stato del box, adesso che non c'è lo schermo

| Chi | Come |
| --- | --- |
| Il genitore | Web UI: cosa suona, traccia, batteria, se è in fascia di riposo |
| Il bambino | La carta che ha in mano: non sa leggere, l'adesivo gli dice più di un titolo |
| Batteria scarica | **Annuncio vocale**, funzione già presente in ESPuino: va accesa dalla web UI e serve il file in `/sistema` (task 4) |
| Riposo bloccato | Il messaggio della nanna registrato dai genitori (task 6) |
| Primo avvio e indirizzo | Pagina del primo avvio (task 9), e il comando «annuncia l'indirizzo IP» |
| Batteria, WiFi, modo | **Il LED RGB sul fronte**: ESPuino mostra già il livello di batteria al risveglio e lo stato del WiFi |
| Rete del box aperta | Suono «modalità configurazione» più il LED, quando si tiene premuto il tasto genitori |

## Lavoro firmware rimasto, in ordine di priorità

| | Cosa | Serve hardware? | Quando |
| --- | --- | --- | --- |
| 1 | **Task 1**: manopola, tre tasti, deep sleep, taratura della batteria (la lettura del cursore non si scrive più) | sì | sett. 2 |
| — | ~~Pagina casa, sfoltimento, primo avvio (task 9)~~ · ~~musica (task 8)~~ · ~~export/import (task 7)~~ · ~~dissolvenza~~ · ~~suono di conferma~~ | **fatti il 26–29 ottobre** | — |
| 2 | **Pagina "casa"** dal mockup, e sfoltire la web UI di ESPuino | no | sett. 1 |
| 2b | **Colori del LED per la nanna**: ESPuino non ha questo stato, va aggiunto | no | sett. 3 |
| 3 | **Fuso orario in memoria** (oggi è compilato nel firmware) e primo avvio | no | sett. 1 |
| 4 | **Modulo DS3231**: ESPuino non lo supporta, usa l'RTC interno via NTP | si scrive senza, si prova con | sett. 1–2 |
| 5 | ~~Task 2: display e-paper~~ **annullato il 18 ottobre** | — | — |
| 6 | **Task 8**: tipo del tag e flusso "nuova tessera musica" | no (era "in parte": serviva il disco stampato) | sett. 3 |
| 7 | **Dissolvenza** negli ultimi 30 s: il controllo genitori la chiede già, il player non la fa | sì | sett. 3 |
| 8 | **Task 7**: esporta e importa la configurazione in JSON | no | sett. 4 |
| 9 | **Task 5**: primo allineamento col master di ESPuino | no | sett. 4 |
| 10 | **OTA**: aggiornamento dal browser | sì | sett. 4 |

## Una forma sola, decisa il 25 ottobre

Il 18 ottobre le forme in gara erano due, cubo e console, tenute alla pari. Il
25 ottobre sono state **sostituite tutte e due** da un box verticale
100 × 40 × 140: misure, posizioni e motivi in
[`docs/forma-del-box.md`](docs/forma-del-box.md).

La decisione è nata da un disegno a grandezza naturale con un righello
calibrato sullo schermo del Mac: 180 × 110 × 45 visti a misura vera erano
troppo. Da lì, in sequenza: tessera sul fronte invece che infilata, tasto
play/pausa al posto della pausa togliendo la tessera, manopola al posto del
cursore, cappucci stampati al posto degli arcade.

**Costo della decisione:** gli STL di cubo, console e raccoglitori sono da
rifare. Nessuno era stato stampato e nessun pezzo comprato.

**Resta da chiudere col lettore in mano:** che il PN5180 legga la tessera
attraverso la parete dello scanso, e che la corsa dei microinterruttori
12 × 12 si senta sotto un dito piccolo.

## Margini e piano B

- Se il PN5180 non arriva o l'LPCD non sveglia il box: RC522 per il prototipo, senza risveglio all'appoggio. Si decide in settimana 2.
- ~~Se l'e-paper slitta~~: non serve più un piano B, il display è stato tolto dal progetto (vedi `tasks/task-02-display-epaper.md`).
- Se il DS3231 non arriva in tempo: si resta sull'RTC interno con NTP. Il controllo genitori funziona lo stesso, ma un box riacceso lontano dal WiFi parte con la regola più restrittiva.
- Se il test di autonomia (10 h) non è chiuso: va comunque avviato in settimana 2, perché richiede una giornata intera.
- Se i contenuti sono in ritardo: la 1.0 può uscire con 3 storie invece di 5. È l'unico taglio che non tocca il firmware né il case.
