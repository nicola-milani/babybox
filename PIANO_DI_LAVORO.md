# Piano di lavoro — la v0 a dicembre, poi la 1.0

## Versione 0 — stato al 12 dicembre 2026, sera

La v0 è il box su ESP32 con ESPuino, RC522 e tasti, nel cubo stampato
(TonUINO scartato il 7 dicembre). Tutto in [`docs/v0-tonuino.md`](docs/v0-tonuino.md).
Il piano della 1.0, più sotto, riparte dopo la v0 e ha ancora le date vecchie.

**Quadro d'insieme della v0**, fase per fase: [`docs/percorso-v0.html`](docs/percorso-v0.html)
(https://claude.ai/artifact/9DZCrJhvTyHcYQMkpaeSjv). Procedure al banco:
[taratura dell'MT3608](hardware/taratura-mt3608.html),
[letture](hardware/letture-banco.html) (https://claude.ai/artifact/UnEBAaE3hK2LHUBKFqbVnU),
[microSD e pin del MAX98357](hardware/banco-fase-2.html) (https://claude.ai/artifact/PcuQkV1qjAghjEkXBgU2JE),
[collegamenti della v0](hardware/collegamenti-v0.html) (https://claude.ai/artifact/DG6PKmotDddH8NNWtws4zu).

**Dove siamo:**

- **Pezzi:** ordine Amazon partito l'11 dicembre, quasi tutto in casa.
  PCM5102A, millefori e RC522 (col portachiavi) in casa il 13; cavetti
  Dupont femmina-femmina il 14, tessere il 15.
  Da Omega cella, portabatteria, interruttore, condensatore, resistenze.
- **Da comprare** (Omega o Amazon):
  - **LED di stato: per ora no** (14 dicembre, da Omega non c'era). La v0
    va senza: il firmware sul 13 non trova niente e non se ne accorge, la
    tasca sotto il coperchio resta vuota. Se si vuole dopo: un WS2812B da
    5 V (o SK6812, o un LED da una striscia WS2812B), alimentato dal 3V3.
  - ✅ **Jack PJ-392** preso da Omega il 14 dicembre: corpo 14 × 11,5 × 6,
    filetto da 6 lungo 3, dado da 1, cinque piedini da 3.
  - ✅ Ordinati il 14 dicembre: **orologio DS3231** (modulo con AT24C32,
    WINGONEER) e una pila **LIR2032** ricaricabile. Senza, a box spento
    con l'interruttore l'ora si perde e senza WiFi il controllo genitori
    applica la regola più severa. Quando arriva: SDA 41, SCL 42, VCC al
    3V3, GND; accenderlo nel firmware della v0 (ora l'I2C è vuoto) e
    dargli un posto nel modello. Il LED «POWER» del modulo resta.
  - **Strip femmina passo 2,54 mm 1×40** (2-3 pezzi) per la Freenove sulla
    millefori, che cosi' si toglie; e uno **strip maschio 1×40** per il
    connettore del lettore. Mancavano dalla lista (14 dicembre): lo schema
    della millefori li dava per scontati. Senza, la millefori aspetta; il
    primo suono si fa coi Dupont.
  - **Bobina di PLA da 1 kg**, prima della scocca.
- **Modelli 3D:** misure prese col calibro su tasti, altoparlante,
  portabatteria, TP4056, interruttore e Freenove. Fondo a incastro, senza
  viti. **Scocca pronta**: il foro del jack c'è dal 14 dicembre.
- **Stampa:** **il fondo è in stampa** sulla Kobra 2 Neo, in **PLA opaco
  bianco** (2 h 10 min, 42,5 g). Il primo tentativo è stato fermato: il
  gcode era da PETG (piano a 80 °C) e il PLA si è staccato. Il gcode si
  rifà con `./modelli-3d/slicer/slica.sh <stl> pla`.
- **Filamento:** la bobina di PLA è da 250 g e fondo più scocca ne chiedono
  circa 230 (scocca 186 g, 9 h 20 min). **Prima della scocca**: c'è PETG in
  casa? Altrimenti pesare la bobina o comprarne una da 1 kg.
- **Firmware: fase 2 chiusa il 14 dicembre.** Sulla Freenove c'è
  `boxstorie-v0-banco` (senza lettore, LED della scheda): parte, legge la
  microSD, è sulla rete di casa SAVANA-IoT (192.168.2.187, nome
  `boxstorie`, boxstorie.local). Pagina casa su `/`, impostazioni su
  `/avanzate`. Si carica dalla USB UART, i messaggi escono dalla OTG.
  Corretti nel fork: il riavvio continuo (LED e RC522 sullo stesso bus SPI),
  il nome del box che la pagina del primo avvio non salvava, l'occhietto
  sulle password. Soglie della batteria per la cella al litio. PlatformIO
  del Mac riportato alla 6.1.19.
- ✅ **Pagina casa per la v0** (14 dicembre): il box dice il suo modello e
  la pagina disegna il cubo, con tessera e LED sul coperchio e i cinque
  tasti coi loro colori e simboli; volume − e + premibili dal telefono.
  Provata sul telefono dopo due correzioni (i disegni dei due modelli si
  vedevano entrambi, poi nessuno). Da `/avanzate` restano da salvare le
  soglie nuove della batteria.
  Col lettore collegato si torna a `boxstorie-v0`.

### Dove siamo (notte fra il 14 e il 15 dicembre)

Fatto il 14: interruttore nel circuito, 5 V con la cella, RC522 letto,
primo suono e **prima tessera che fa partire una canzone**, anche **a
batteria** (volume 16 su 21, nessuna interruzione). Tutto coi Dupont, senza
millefori. Sulla Freenove c'è `boxstorie-v0`; la tessera 183201076119 è
associata a `/prova`.

**Domani, 15 dicembre:**
1. Caricare il firmware con la pagina **«Le tessere»** (elenco, cambia,
   dimentica; provata sul server di prova, non ancora sul box). Prima:
   interruttore spento, Y rossa tolta, cavetto VIN–5V rimesso, USB UART.
2. Arrivano le **tessere**: associarle alle prime storie.
3. **Tasti** sul fronte, coi Dupont, e prova del dado.
4. Ordinare il **kit di strip** (femmina e maschio) e la **bobina**.

Il partitore aspetta la millefori: fino ad allora la carica si legge col
tester sulla cella (4,1–4,2 V carica, sotto 3,4 V da ricaricare). A box
fermo: interruttore spento e cella fuori.

### Prossimi passi, in ordine (14 dicembre, sera)

| | Cosa | Fatto quando |
| --- | --- | --- |
| 1 | ✅ (14 dicembre: rosso dal TP4056 al centrale con una giunta, esterno diretto sul VIN+) **Interruttore nel circuito**: tagliare il filo rosso fra OUT+ del TP4056 e VIN+ dell'MT3608, unire i due pezzi ai due rossi dell'interruttore con giunte saldate, guaina infilata prima | Col tester su VOUT: 0 V spento |
| 2 | ✅ (14 dicembre: 0 V spento, 5 V acceso) **5 V e vitina**: a interruttore acceso, con la cella, VOUT ancora a 5,00 V (± 0,05; se no, ritaratura). Poi una goccia di smalto per unghie sulla vitina del trimmer: si toglie con l'acetone se serve ritarare | 5,00 V letti e vitina bloccata |
| 3 | ✅ (14 dicembre: firmware `boxstorie-v0`, portachiavi blu letto, codice 057234206091) **Blocco NFC**: fila di pin dritta sull'RC522 (plastica sul lato del chip, saldature dal retro), cavetti Dupont su SDA 11, SCK 8, MOSI 9, MISO 10, RST 12, 3V3 (mai 5 V) e GND; firmware `boxstorie-v0` dalla USB UART | Il portachiavi blu viene letto; dal 15 le tessere bianche |
| 4 | (14 dicembre, sera: **primo suono e prima tessera**: l'altoparlante suona dal MAX98357, la tessera 183201076119 associata a `/prova` fa partire la canzone; **anche a batteria** (cella, interruttore, MT3608, Y rossa), volume fino a 16 su 21 senza interruzioni né riavvii. Prova coi Dupont, senza millefori. Y nera del GND e Y rossa del 5V saldate sull'MT3608; MAX98357 su 5, 4, 6, 5V, GND, SD staccato finché il 16 è libero; altoparlante saldato sul morsetto del MAX. Schema in `collegamenti-v0.html`, «Al banco, coi Dupont». Millefori quando arrivano gli strip) **Blocco audio**: sulla millefori linee comuni di GND, 3,3 V e 5 V e il partitore della batteria; MAX98357 (BCLK 4, LRC 5, DIN 6, SD 18) e altoparlante; PCM5102A e jack (L, R, massa, contatto «cuffie» sul 16) | L'altoparlante suona un MP3; con le cuffie dentro suonano solo le cuffie |
| 5 | **Tasti**: i cinque tasti sui pin 17, 21, 47, 14, 15, ognuno verso il GND comune; **prova del dado** su un ritaglio da 2,4 mm | Ogni tasto fa la sua cosa; il dado prende due giri |
| 6 | **Misure prima di stampare**: millefori (lati, fori d'angolo e distanza dal bordo), MT3608, RC522, PCM5102A, MAX98357. Claude aggiorna il modello e rifà il controllo delle collisioni | Misure nel modello, nessuna collisione |
| 7 | **Stampa del resto**, con la **bobina nuova da 1 kg** (da comprare: nella vecchia restano ~160 g): fondo ristampato (colonnine della millefori e angolari dell'MT3608), piatto NFC, camera dell'altoparlante, scocca (~9 h 20, di notte) | Pezzi stampati e provati a secco |
| 8 | **Montaggio**: fissaggio sul fondo nuovo (interruttore, MT3608, TP4056: non sul fondo attuale, che si ristampa), tre fili fino alla millefori, tasti nel fronte, RC522 sotto il piatto, altoparlante nella camera, jack col dado | Il box chiuso suona a batteria e si ricarica dalla USB-C |
| 9 | **Contenuti e taratura**: MP3 sulla microSD, tessere associate, annuncio `/sistema/modalita-configurazione.mp3`, volume massimo deciso nella stanza del bambino, carica mostrata confrontata col tester | Il bambino usa il box da solo |

Quando arriva il **DS3231** (ordinato il 14): SDA 41, SCL 42, 3V3, GND,
acceso nel firmware e un posto nel modello, prima della stampa del fondo se
arriva in tempo.

### Mentre stampa il fondo — le prossime due ore

Due binari in parallelo: al banco i lavori a mano che non aspettano niente,
al computer la configurazione della v0. Si ritrovano alla fine col primo
avvio della Freenove.

**Al banco** (in quest'ordine, circa 1 ora e mezza):

| | Cosa | ~ | Fatto quando |
| --- | --- | --- | --- |
| 1 | ✅ **Staccare la fotocamera** dalla Freenove (fatto il 12 dicembre) | 2 min | Connettore vuoto, levetta abbassata |
| 2 | ✅ **Tarare l'MT3608** (fatto il 13 dicembre): uscita a **5,00 V** con la cella a 3,55 V. Al minimo l'uscita stava a 3,42 V e per molti giri non si muove: è normale | 20 min | 5,0 V ± 0,05 sull'uscita |
| 3 | ✅ **Letture** (fatte il 13 dicembre): ~~sigla della cella~~ (Samsung INR18650-29E, 3,55 V il 13 dicembre), ~~corrente scritta sul fianco dell'interruttore~~ (nessuna scritta: le due metà in parallelo), ~~le due 100 kΩ~~ (98,3 e 100,6 kΩ), ~~sigla del condensatore~~ (100n K: 100 nF) | 10 min | Quattro valori scritti |
| 4 | ✅ **Saldare i pin a un MAX98357** Hailege (fatto il 13 dicembre, millefori come dima) | 10 min | Pin dritti, saldature lucide |
| 5 | **Prova del dado del tasto** su un ritaglio spesso 2,4 mm, con la rondella | 5 min | Il dado prende almeno due giri pieni (se no: via la rondella, colla sul dado) |
| 6 | **Cavo di rete:** un metro, via la guaina, otto fili separati | 5 min | Fili pronti |
| 7 | **Jack PJ-392**, se c'è: diametro del filetto, e su che lato del cubo | 5 min | Misura e lato decisi |
| 8 | **MicroSD da 1 GB:** formattata FAT32, con una cartella e due o tre MP3 di prova | 10 min | File sulla scheda |

**Al computer** (Claude):

| | Cosa | Fatto quando |
| --- | --- | --- |
| A | **Pinout della v0** in `hardware/pinout.md`: RC522 sul bus SPI 8/9/10/11 col RST lontano dal 48, volume − e + come tasti dove la 1.0 ha la manopola (14, 15), jack sul 16 | Tabella scritta, nessun pin fra quelli da evitare |
| B | **Configurazione della v0** in `firmware/config/` (RC522 = tipo 1, tasti del volume, rilevamento del jack) e **compilazione** con PlatformIO | Il firmware compila |
| C | **Foro del jack nella scocca**, appena c'è la misura del punto 7, e gcode della scocca | `scocca-v0-kobra2neo.gcode` nei Download |

**Insieme, quando A e B sono fatti** (20 min): Freenove sulla USB-C marcata
per la programmazione, caricamento del firmware, prima accensione. Si
controlla che parta, che la rete del box compaia, che la web UI risponda e che
legga la microSD. Se c'è tempo: MAX98357 (BCLK 4, LRC 5, DIN 6) e
altoparlante coi fili del cavo di rete, e il primo suono.

### A stampa finita

- ✅ Prova a secco sul fondo (13 dicembre): portabatteria fra le sponde,
  TP4056 sulla torretta, interruttore nel suo alloggio.
- **Interruttore nel circuito:** tagliare il filo rosso fra OUT+ del TP4056
  e VIN+ dell'MT3608 e unire i due pezzi ai due rossi dell'interruttore,
  con giunte saldate e guaina termorestringente (è il + della cella). Prova:
  su VOUT 0 V spento, 5,00 V acceso.
- **Fissaggio:** interruttore a testa in giù, alette sui rialzi, colla a
  caldo sulle alette e mai nella fessura (la levetta deve scorrere con
  l'unghia); MT3608 col biadesivo, trimmer libero; TP4056 con colla a caldo
  sui bordi al posto del nastro.
- *Facoltativo, da decidere al montaggio:* tasto reset da 12 mm fra EN e
  GND, libero dentro il box. Serve solo se, con la Freenove montata, il suo
  tasto RST non si raggiunge; per riavviare a box chiuso basta l'interruttore.
- Se torna e il foro del jack è nel modello: **scocca stanotte** (10–14 h).

### Modello con gli alloggi (14 dicembre)

Ogni componente ha il suo posto, visibile coi fili nel
[visore 3D](https://claude.ai/artifact/BtqCUFsxNHZerLbu2XwmAS). Componenti e
fili stanno in `componenti-v0.scad` e `cavi-v0.scad` (non si stampano);
nessuno tocca un altro né i pezzi stampati.

- **Fondo da ristampare**: colonnine della millefori (24 mm, sopra il
  TP4056) e angolari dell'MT3608 accanto all'interruttore.
- **Orologio DS3231** (15 dicembre): sede sul fondo a destra, davanti al
  portabatteria e all'aggancio di destra, su quattro piedini da 7 mm (la
  pila LIR2032 sotto resta libera). Misure tipiche del modulo ZS-042,
  38 × 22: **da verificare all'arrivo, prima di ristampare il fondo**.
- **MT3608 in verticale** (15 dicembre), come sul fondo vero: subito
  dietro l'interruttore, VIN verso l'interruttore e VOUT verso il retro.
  Angolari della sede girati di conseguenza.
- **Millefori misurata** (15 dicembre): 51,5 × 70,5, 18 × 24 fori; il
  primo foro davanti a sinistra (R01) a 3,5 e 6 mm dai bordi; fori d'angolo
  Ø 3. Sulla basetta le lettere sono stampate da **R a sinistra ad A a
  destra**, righe da 01 davanti a 24: lo schema della millefori ora usa
  quelle. Si monta col lato delle scritte sopra. Prima piastrina di prova:
  i perni di destra andavano spostati di 0,5–1 mm verso il bordo, spostati
  di 0,75. **Seconda piastrina di prova** da stampare
  (`modelli-3d/v0/stl/prova-millefori-v0.stl`, 8 minuti, 2 g). Perni
  delle colonnine da 2,4 mm.
- Nel modello anche partitore e connettore del lettore, e i moduli della
  millefori ai posti dello schema foro per foro. 247 coppie, nessuna
  collisione.
- **Scocca** (non ancora stampata): foro e tasca del jack, retro a destra,
  con le misure vere (14 dicembre). Il filetto è lungo solo 3 mm: dietro
  il jack la parete scende a 1,6 mm con un incasso dall'interno, così
  parete e dado ci stanno. Corpo da sotto, piedini in giù.
- **Piatto della tessera**: angolari per l'RC522, spostato di 10 mm perché
  l'antenna stia sotto la tessera.
- **Camera dell'altoparlante**: scanalatura d'uscita per i fili, che prima
  restavano schiacciati contro il tubo.
- **Da misurare prima di stampare**: millefori (lati, fori d'angolo e
  distanza dal bordo), MT3608, RC522, PCM5102A, MAX98357; il jack PJ-392
  quando c'è.

### I giorni dopo

- **Domenica 13**: millefori e PCM5102A. ✅ Pin saldati a MAX98357 e
  PCM5102A, ✅ ponticelli del PCM5102A (1 L, 2 L, 3 H, 4 L, provati col
  cicalino). Restano le linee comuni di GND, 3V3 e 5V e il partitore della
  batteria sul 7.
- **Lunedì 14**: parte NFC. RC522 saldato e collegato, prima tessera: **il
  box suona**.
- **Poi**: montaggio nella scocca, camera dell'altoparlante incollata,
  volume massimo provato nella stanza del bambino.

Partenza: sabato 17 ottobre 2026. Aggiornato **sabato 31 ottobre**: mancano
**20 giorni**. L'ordine, previsto per martedì 20 ottobre, **non è ancora
partito**: undici giorni di ritardo.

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

La settimana 1b (26 ott–1 nov) quel firmware l'ha recuperato, e ha preso anche
quello di dopo. In due serate — 26 e 29 ottobre — sono chiusi **task 9**
(pagina casa, sfoltimento, prima accensione, fuso orario in memoria),
**task 8** (tessere della musica), **task 7** (export/import), **task 5**
(allineamento) e la **dissolvenza**: cioè il firmware che era in calendario
per le settimane 3 e 4. Il 31 ottobre la **distinta** è stata rifatta per un
solo dispositivo, con una verifica che ricalcola i totali da `bom.csv`.

Due cose però non sono state fatte, e vanno dette: **l'ordine** — sempre lui —
e il **simulatore del box**, che era il lavoro firmware previsto per la 1b.
Del simulatore esiste solo la specifica; al suo posto è stato scritto il
firmware vero. Se serve ancora è una decisione aperta, più sotto.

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
| Modelli 3D | 18 STL erano pronti il 18 ottobre. Il 25 la forma è cambiata: **di quelli restano buoni solo provino NFC e calibro** — il disco è uscito coi dischi stampati; scocca, fondo, raccoglitori e console sono da rimodellare, e al 31 ottobre nessuno di loro è stato ancora rifatto |
| Console v2 | **Completa e alla pari col cubo** (18 ott, sera): sostegni interni, sede della ferrite, paracolpi in TPU, interruttore e tasto genitori sul retro, porticina USB sua, carta che entra tutta con la tacca di estrazione. `verifica-ingombri.py` confronta 21 volumi e dà zero collisioni |
| Progetto elettrico | Lista d'ordine, schema di cablaggio, pinout chiuso |
| Banco di prova | Verifiche che girano sul Mac in un secondo; web UI navigabile senza hardware |
| Mockup | Pagina "casa" per i genitori, provabile dal telefono |
| Display | **Tolto** (18 ott): −12/18 € per box, −1 settimana di lavoro, +6 GPIO liberi, fronte del case chiuso |
| Carte | **Statuine → carte CR80 comprate** (18 ott): niente stampa, niente pausa M600, niente tag da incollare. ~~Vassoio del coperchio rettangolare 88 × 62~~: superato il 25 ottobre, col coperchio e col disco |
| Retro | microSD **dentro** il case; fuori resta la USB-C dietro una **porticina scorrevole** che non si sfila |
| ~~Raccoglitori~~ | Superati il 25 ottobre: le tessere stanno in un **portatessere esterno**, staccato dal box e non agganciato al retro (ci finirebbe sopra l'antenna) |
| LED di stato | **Un WS2812** dietro una finestrella da 0,8 mm: batteria, WiFi, modo. ESPuino lo pilota già; alimentato da GPIO per non rovinare il deep sleep |
| Fuori casa | **Modalità configurazione** con pressione lunga sul tasto genitori: apre la rete del box e lo dice a voce |

### Non fatto, e blocca tutto

- [ ] **Ordinare i componenti — in ritardo di undici giorni** (`hardware/ordine.md`). Lista per **un pezzo solo**, divisa per conseguenza del guasto: nove voci su Amazon (percorso critico della settimana 2, più batteria e microSD dove il rischio è sicurezza e dati), il resto su AliExpress filtrando i venditori con magazzino in Europa. **93–157 € in tutto** per il primo box, confezioni comprese; 112–185 € con le tre riserve. Il filamento non si paga: è stato regalato. La lista non dipende dalla scelta fra cubo e console: ferrite e TPU sono gli unici pezzi della sola console
- [ ] Stampare provino NFC e calibro parti piccole
- [ ] Confermare l'elenco delle 5 storie e 3 canzoni
- [ ] Installare l'estensione PlatformIO in VS Code (per compilare senza riga di comando)

## Il rischio principale: l'ordine non è ancora partito

Era il rischio numero uno del piano e **si è avverato**. Oggi, 31 ottobre, è in
ritardo di undici giorni sulla data prevista, e ogni giorno in più si somma
direttamente alla fine. Alla consegna mancano venti giorni.

- **Amazon** (parte A: scheda, lettore, batteria, microSD, altoparlante, amplificatore, regolatore, portabatteria, LED): ordinando **lunedì 2 novembre** arrivano **mercoledì 4 o giovedì 5**. Con questi soli si fanno tutte le prove della settimana 2, M2 compresa. Oltre quella data la settimana 2 comincia senza pezzi e M2 scivola nella 3, dove c'è già il blocco nanna.
- **AliExpress** (parte B: tessere, TP4056, manopola, tasti, altoparlante sottile, minuteria, ferrite): 3–7 giorni dai venditori con magazzino in Europa, 10–30 dalla Cina. Serve dalla **settimana 3**, lunedì 9. Ordinando il 2 novembre, dall'Europa arriva in tempo; **dalla Cina no**, e questo il ritardo l'ha deciso al posto nostro: scegliere adesso un venditore cinese vuol dire rinunciare al pezzo. Se tarda comunque, si monta lo stesso: i tasti si simulano con un filo, la cella si carica a parte, le viti di sicurezza si rimpiazzano con le M2,5 del kit. L'unica voce senza rimpiazzo sono le carte — se si vuole un paracadute, quelle si prendono su Amazon per 8–14 € invece che per 4–7.

**Il margine è già stato speso.** L'ordine ha slittato di una settimana e
mezza, e la settimana 5 — che era il cuscino del piano — non esiste più. Se
slitta di un'altra settimana resta la 1.0, ma senza test di autonomia e senza
il secondo giro di stampa del case.

## Settimana per settimana (riscritto)

> **Il calendario è slittato di una settimana.** La vecchia settimana 2 era
> datata 26 ott–1 nov come la 1b: ora la 1b tiene quelle date e tutto il
> resto scala. La settimana 5 non esiste più — il margine che avevamo se l'è
> preso il ritardo dell'ordine, e il freeze del 18 novembre resta dov'era.

| Settimana | Firmware (io) | Hardware / 3D (tu) | Contenuti (tu) | Uscita (gate) |
| --- | --- | --- | --- | --- |
| ~~0 · 17–18 ott~~ | ~~fork, compilazione~~ **+ task 3 e 6** | ordine **da fare** | elenco **da fare** | ✅ firmware compila |
| ~~1 · 19–25 ott~~ | ~~pagina casa, web UI, fuso orario, DS3231~~ **slittate** | **ordine non fatto**; al suo posto il **ridisegno della forma** (25 ott) | elenco **da fare** | ❌ M1 non tentabile senza pezzi |
| ~~1b · 26 ott–1 nov~~ | ~~simulatore del box~~ **non fatto**; al suo posto **task 9, 8, 7, 5 e dissolvenza** (26 e 29 ott) e la distinta rifatta (31 ott) | **ordine non fatto**; case non rimodellato; provino NFC non stampato | elenco **da fare** | ⚠️ firmware avanti di due settimane, **M1 ancora non tentabile** |
| **2 · 2–8 nov** | Task 1: manopola, tasti, deep sleep, taratura batteria. Prova dell'LPCD e della modalità configurazione. DS3231 | **L'ordine, lunedì.** Case v1 e portatessere da modellare e stampare; alimentazione su breadboard | **Elenco definitivo**, in ritardo di due settimane; le prime 2 storie | **M1 appena arrivano i pezzi**, poi **M2:** sleep < 1 mA **col LED alimentato da GPIO**, batteria ±3 punti. **Avviare il test di autonomia** |
| **3 · 9–15 nov** | Prova sul banco del task 6; annuncio vocale della batteria; colori del LED per la nanna. ~~Task 8~~ e ~~dissolvenza~~ già fatti | Correzioni → case v2; adesivi sulle carte (il cerchio della musica ben diverso) | Storie 3, 4 e 5; 3 canzoni; messaggi della nanna — **è qui che i contenuti si giocano la 1.0** | Blocco nanna vero sul box |
| **4 · 16–20 nov** | OTA sul box. ~~Task 7~~ e ~~task 5~~ già fatti | Montaggio su millefori dentro il case; verifiche del prototipo | Normalizzazione a −16 LUFS | **M3 + M4:** carta associata dal telefono in 30 s; verifiche superate |
| **5** | *scomparsa*: lo slittamento dell'ordine se l'è mangiata. **Freeze mercoledì 18**, correzioni e test con un bambino entro il 20 | | | **M5:** release venerdì 20 |

M3 (firmware) e M4 (case) vanno in parallelo dalla settimana 2. I dischi
stampati non compaiono più in nessuna settimana: sono stati eliminati il 25
ottobre, la musica sta su tessere.

### Il simulatore: serve ancora?

Era il lavoro firmware della 1b e non è stato fatto. Esiste la specifica
([`docs/superpowers/specs/2026-10-25-simulatore-box-design.md`](docs/superpowers/specs/2026-10-25-simulatore-box-design.md))
e nient'altro. Doveva far provare la UX prima di spendere sull'hardware; nel
frattempo il firmware vero delle settimane 3 e 4 è stato scritto, e il banco
locale (`test/webui-locale/server.py`) già fa provare la pagina casa dal
telefono.

Di quello che il simulatore doveva coprire resta scoperto poco: la **latenza
del risveglio** dal deep sleep e il gesto di appoggiare la tessera. Sono le due
cose che i pezzi, quando arrivano, dicono meglio di qualunque finzione sullo
schermo. **Decisione da prendere:** costruirlo adesso ruba giorni all'ordine e
al case; non costruirlo vuol dire che il primo giudizio sulla UX arriva col
prototipo in mano.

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

Delle dieci voci del 25 ottobre ne restano **cinque**, e quattro su cinque
vogliono i pezzi in mano: da qui in avanti il firmware non può più correre
avanti da solo.

| | Cosa | Serve hardware? | Quando |
| --- | --- | --- | --- |
| 1 | **Task 1**: manopola, tre tasti, deep sleep, taratura della batteria (la lettura del cursore non si scrive più) | sì | sett. 2 |
| 2 | **Modulo DS3231**: ESPuino non lo supporta, usa l'RTC interno via NTP | si scrive senza, si prova con | sett. 2 |
| 3 | **Prova sul banco del task 6** (controllo genitori): il software è finito dal 18 ottobre, sul box non ha mai girato | sì | sett. 3 |
| 4 | **Colori del LED per la nanna**: ESPuino non ha questo stato, va aggiunto | no | sett. 3 |
| 5 | **OTA**: aggiornamento dal browser | sì | sett. 4 |

### Fatto, e non torna in lista

| Quando | Cosa |
| --- | --- |
| 17–18 ott | Fork che compila; **task 3** (italiano, 0 etichette non tradotte su 2426); **task 6** (software del controllo genitori, 47 verifiche) |
| 26 ott | Verifiche di accettazione della pagina casa, scritte prima del codice; banco locale allineato |
| 29 ott | **Task 9**: pagina casa, sfoltimento della web UI, prima accensione vestita in italiano, **fuso orario spostato in NVS** (era un `constexpr` compilato: un box in un altro fuso aveva la nanna sfasata di ore) · **task 8** tessere della musica · **task 7** export/import · **task 5** allineamento, che non aveva niente da fare · **dissolvenza** negli ultimi 30 s · suono di conferma della tessera |
| 31 ott | Distinta per un solo dispositivo e `test/verifica-distinta.py`, che ricalcola i totali da `bom.csv` e li confronta coi documenti |
| annullati | ~~Task 2: display e-paper~~ (18 ott) · ~~lettura del cursore a slitta~~ (25 ott) |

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
- Se i contenuti sono in ritardo: la 1.0 può uscire con 3 storie invece di 5. **Al 31 ottobre questo è il secondo rischio vivo**: non è stata registrata nessuna storia e l'elenco non è chiuso, quindi le cinque storie vanno tutte nelle settimane 2 e 3. È l'unico taglio che non tocca il firmware né il case.
