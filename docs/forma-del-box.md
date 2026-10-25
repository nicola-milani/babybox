# La forma del box — decisa il 25 ottobre 2026

Questo documento è la **fonte di verità sulla geometria**. Sostituisce sia il
cubo sia la console da viaggio: `docs/varianti/v3-console-da-viaggio.md` resta
solo come traccia di una strada esplorata.

## Com'è

Un box **verticale** da tenere in mano o appoggiare su un mobile.

| | |
| --- | --- |
| Misure esterne | **100 × 40 × 140 mm** (largo × profondo × alto) |
| Volume | 560 cm³ — era 891 nella console orizzontale del 18 ottobre |
| Angoli | ampiamente raccordati, r ≈ 14 mm (riferimento dichiarato: Yoto Player) |
| Materiale | PETG bianco. **Niente TPU**: i raccordi fanno il lavoro dei paracolpi |

### Il fronte

Coordinate in millimetri dall'angolo in alto a sinistra.

| Elemento | Posizione | Misura |
| --- | --- | --- |
| Altoparlante | x 6–46, y 10–50 | Ø40, spessore ≤ 10 (meglio 6) |
| Manopola del volume | centro (72, 24) | cappuccio Ø20 stampato su encoder EC11 |
| LED di stato | centro (92, 14) | WS2812B singolo dietro finestrella 0,8 mm |
| Tasto «da capo» | centro (18, 66) | cappuccio Ø20 stampato |
| Tasto «il prossimo» | centro (42, 66) | cappuccio Ø20 stampato |
| Tasto play/pausa | centro (76, 66) | cappuccio Ø26 stampato, **colore diverso** |
| Scanso della tessera | x 5–95, y 84–140 | 90 × 56, aperto in basso |

Luci minime fra gli elementi: 6 mm fra i cappucci, 5 mm fra i tasti e lo
scanso, 6 mm dai bordi. Nessuna misura al pelo.

### Lo scanso, e perché la larghezza non scende sotto 100

La tessera CR80 è **85,6 × 54**. Lo scanso è chiuso sopra e ai lati e
**aperto sotto**: la si appoggia, oppure la si fa scorrere da sotto. Due
bozzette da 0,5 mm sulle pareti laterali la trattengono per attrito; se cade,
cade in mano, e intanto la riproduzione non si ferma perché la governa il
tasto.

Con due pareti da 5 mm, 85,6 + 10 = **95,6 mm è il minimo fisico**. I 100
lasciano 2,2 mm di gioco per lato: il giusto per infilarla senza mirare.
Scendere a 98 assottiglierebbe a 4 mm proprio il bordo che il bambino tocca
ogni volta.

L'antenna del **PN5180 sta subito dietro quella parete**, cioè su un bordo
esterno: è la posizione migliore per la portata.

### Il retro e il fondo

- **Tasto genitori** in un pozzetto da 6 mm: ci arriva il polpastrello di un
  adulto, non il dito di un bambino. Pressione lunga = modalità configurazione.
- **Interruttore da viaggio** (SS12D00), cablato su **OUT+ del TP4056**: il box
  si carica anche spento.
- **USB-C del TP4056** dietro una porticina scorrevole che non si sfila.
  È la USB del caricabatterie, **non quella dell'ESP32**: il firmware si
  aggiorna via OTA dal browser, e se un giorno l'OTA fallisce si aprono le
  quattro viti Torx. Nessun secondo foro.
- **MicroSD e batteria** restano dentro, dietro le viti.

### Dentro

| Pezzo | Dove | Profondità |
| --- | --- | --- |
| Altoparlante | in alto a sinistra | 10 |
| 18650 + culla | **sotto l'altoparlante**, non dietro | 24 |
| PN5180 | dietro lo scanso | 8 |
| DevKitC-1 | in piedi, colonna destra | 13 |
| TP4056, MAX98357A, LDO | in basso a destra | — |

La mossa che fa quadrare i 40 mm di profondità è aver spostato
**l'altoparlante a sinistra**: la batteria scende sotto di lui invece di
stargli dietro, e i 24 mm della culla non competono più con i suoi 10.

## I comandi

Tre oggetti, tre significati, nessuna pressione lunga e nessuna combinazione:

- un tondo **più grande e di colore diverso** — play/pausa;
- due tondi più piccoli e affiancati — da capo, il prossimo;
- una **manopola a scatti** — il volume, fino al tetto messo dai genitori.

**I tasti non sono arcade.** Sono microinterruttori **12 × 12** con cappucci
stampati da noi, guidati da una gonna poco più larga del foro. La flangia di un
arcade (28–35 mm di bordo per un tasto da 24–30) era precisamente ciò che
impediva di scendere a 100 mm di larghezza; un cappuccio stampato vuole un foro
pari al suo diametro più mezzo millimetro.

Da verificare col pezzo in mano: un 6 × 6 ha **0,25 mm di corsa**, i 12 × 12 il
doppio. È l'unico punto del box dove un bambino potrebbe premere e non
accorgersi di averlo fatto.

## Come si usa

La tessera **non resta dentro**: la si appoggia o la si fa scorrere, la storia
parte, e la tessera può tornare nel **portatessere esterno**. La riproduzione la
governa play/pausa.

È un cambio vero rispetto al 18 ottobre, quando la pausa si faceva sfilando la
tessera: quello era l'unico gesto che un bambino di due anni capisce senza
spiegazioni, ed è stato scambiato con un tasto. In compenso la tessera, stando
nello scanso **sul fronte**, resta visibile e continua a fare da «schermo» del
box: guardi e sai cosa sta suonando.

Il bambino non accende e non spegne niente: il box si sveglia con la tessera o
col tasto play/pausa (GPIO21, pin RTC) e si riaddormenta da solo.

## Jack cuffie — opzionale, dopo la 1.0

Chiesto il 25 ottobre, tenuto fuori dalla 1.0.

Lato firmware c'è già tutto: ESPuino ha `HEADPHONE_ADJUST_ENABLE`, un pin
`HP_DETECT` che sente lo spinotto e un **tetto di volume separato per le
cuffie** — che su un bambino conta più di quello dell'altoparlante.

Lato hardware non è «solo un jack»: il MAX98357A è un amplificatore in ponte
per altoparlanti e le cuffie non si attaccano alla sua uscita. Servono un
piccolo DAC per cuffie sullo stesso bus I2S, il jack e un pin di rilevamento
(6–10 €, e uno fra GPIO 2, 16 e 42). Le cuffie **Bluetooth non sono
un'alternativa**: l'ESP32-S3 non ha il Bluetooth Classic e la libreria A2DP è
già esclusa dalla build.

Se si farà, il foro del jack va previsto nel guscio **prima** di stamparlo.

## Il portatessere

Pezzo stampato **separato**, non attaccato al box. Vincolo: **non va agganciato
al retro**, dove finirebbe sopra l'antenna del lettore.

## Cosa resta da fare

- [ ] **Rimodellare il case in OpenSCAD** su queste misure. I sorgenti
      parametrici restano validi come impianto, ma cubo, console v2 e
      raccoglitori laterali sono superati: vanno rifatti scocca, fondo,
      cappucci dei tasti, cappuccio della manopola e portatessere.
- [ ] Rifare `verifica-ingombri.py` con i volumi nuovi.
- [ ] Provare la corsa dei 12 × 12 con una mano piccola.
- [ ] Verificare che il PN5180 legga la tessera attraverso la parete dello
      scanso (provino NFC).
- [ ] Decidere se il cappuccio della manopola è esagonale o tondo.
