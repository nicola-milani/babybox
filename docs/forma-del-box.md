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
| Angoli | **r = 5 mm sul profilo del fronte** (i quattro angoli visti di faccia) e raccordo generoso, r ≈ 8 mm, sugli spigoli orizzontali in alto e in basso. Morbido in mano, ma senza mangiare il fronte |
| Pareti | 2,4 mm, come il resto del progetto (`parametri.scad`) |
| Materiale | PETG bianco. **Niente TPU**: i raccordi fanno il lavoro dei paracolpi |

### Il fronte

Coordinate in millimetri dall'angolo in alto a sinistra.

| Elemento | Posizione | Misura |
| --- | --- | --- |
| Altoparlante | x 6–46, y 10–50 | Ø40, spessore ≤ 10 (meglio 6) |
| Manopola del volume | centro (72, 24) | cappuccio Ø20 stampato su encoder EC11 |
| LED di stato | centro (92, 14) | WS2812B singolo dietro finestrella 0,8 mm |
| Tasto «da capo» | centro (18, 66) | cappuccio Ø20 stampato |
| Tasto «il prossimo» | centro (44, 66) | cappuccio Ø20 stampato |
| Tasto play/pausa | centro (76, 66) | cappuccio Ø26 stampato, **colore diverso** |
| Scanso della tessera | x 5–95, y 84–140 | 90 × 56, aperto in basso |

Luci minime fra gli elementi: **6 mm fra i due cappucci piccoli** (centri a 18
e 44: erano 4 con il «il prossimo» a 42, corretto il 25 ottobre dopo la
revisione), 5 mm fra i tasti e lo scanso, 6 mm dall'altoparlante, 8 mm dal
bordo sinistro.

**Perché il raccordo del fronte è piccolo.** Con r = 14 sull'angolo in basso a
sinistra, a y = 138 il bordo esterno sarebbe già a x = 6,8: la parete da 5 mm
dello scanso sparirebbe proprio dove sta l'angolo della tessera. Con r = 5 il
bordo a y = 138 è a x = 0,5 e la parete resta intera. La morbidezza alla Yoto
la danno i raccordi sugli spigoli orizzontali, che non tolgono niente al
fronte.

### Lo scanso, e perché la larghezza non scende sotto 100

Lo scanso è **profondo 2 mm** e la parete fra il fondo dello scanso e
l'antenna del PN5180 è **1,2 mm**: è la quota che decide la prova NFC. La
tessera CR80 è **85,6 × 54**. Lo scanso è chiuso sopra e ai lati e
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

**Con la ferrite dietro.** La culla della 18650 passa alle spalle dell'antenna
per una striscia di circa 9 mm, e il barattolo metallico della cella assorbe
il campo. Il foglio di ferrite va fra il PN5180 e l'interno del box,
ritagliato 5–10 mm più grande della spira per lato. Era stato dato per
opzionale la mattina del 25 ottobre, sulla base del vecchio motivo (le tessere
riposte dentro): è un errore, corretto lo stesso giorno.

### Il retro e il fondo

- **Tasto genitori** in un pozzetto da 6 mm: ci arriva il polpastrello di un
  adulto, non il dito di un bambino. Pressione lunga = modalità configurazione.
- **Interruttore da viaggio** (SS12D00), cablato su **OUT+ del TP4056**: il box
  si carica anche spento.
- **USB-C del TP4056 a vista**, sul fondo, senza porticina (deciso il 25
  ottobre). È la USB del caricabatterie, **non quella dell'ESP32**: il
  firmware si aggiorna via OTA dal browser, e se un giorno l'OTA fallisce si
  aprono le quattro viti Torx. Nessun secondo foro.
- **MicroSD: nessuno sportello.** La scheda resta dentro, dietro le viti. Una
  microSD è una parte piccola che un bambino di due anni si mette in bocca:
  non esiste uno sportello comodo per te che non sia comodo anche per lui.
  **Conseguenza da ricordare: la microSD va riempita al PC prima di chiudere
  il case la prima volta**; dopo, storie e canzoni passano dalla web UI.
- **Batteria** dentro, dietro le viti.

### Dentro

| Pezzo | Dove | Profondità |
| --- | --- | --- |
| Altoparlante | in alto a sinistra | 10 |
| 18650 + culla | **in piedi** nella colonna sinistra, sotto l'altoparlante (x 6–30, y 55–133) | 20 |
| PN5180 | dietro lo scanso | 8 |
| DevKitC-1 | in piedi, colonna destra | 13 |
| TP4056, MAX98357A, LDO | in basso a destra | — |

La mossa che fa quadrare i 40 mm di profondità è aver spostato
**l'altoparlante a sinistra**: la batteria scende sotto di lui invece di
stargli dietro.

La culla è **24 × 78 × 20**: montata in piedi, con i 78 lungo l'altezza del
box, la sua profondità è **20, non 24**. Dietro i due cappucci piccoli, che
sono proprio lì, lo stack viene 2,4 di parete + ~10 di microinterruttore con
cappuccio + 20 di culla = **32,4 su 40**, con 7,6 mm di margine. (Il conto
fatto a voce il 25 ottobre dava 38,8 perché orientava la culla sul lato
sbagliato.)

**Niente basetta millefori da 70 × 90**: nel box nuovo non entra in nessun
orientamento. La costruzione è DevKit su strip femmina più due basette
piccole, da dimensionare in fase di modellazione.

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

Misure di partenza: vano interno **90 × 58 × 14**, che tiene sei tessere di PVC
in piedi; pareti 2,4; una tacca sul davanti per sfilarle con un dito. Da
confermare in modellazione.

## Come si tengono cappucci e manopola

Non è un dettaglio estetico: un cappuccio Ø20 che si stacca **è una parte
piccola** e cade sotto `EN 71-1 §8.4.2.1` (trazione 90 N). Il criterio non è
«non passa dal cilindro» — ci passa per forza — ma **non si stacca**.

- **Cappucci dei tasti:** gonna di guida nel foro, più una piastrina interna a
  scatto che impedisce l'estrazione. La gonna guida, la piastrina trattiene:
  sono due funzioni, non una.
- **Manopola:** albero da 6 mm con fresatura a D, accoppiamento a interferenza
  **più** una vite M3 di fermo sul fianco del cappuccio.
- Da provare sul pezzo stampato prima di dichiararlo chiuso.

## Cosa resta da fare

- [ ] **Rimodellare il case in OpenSCAD** su queste misure. I sorgenti
      parametrici restano validi come impianto, ma cubo, console v2 e
      raccoglitori laterali sono superati: vanno rifatti scocca, fondo,
      cappucci dei tasti, cappuccio della manopola e portatessere.
- [ ] Rifare `verifica-ingombri.py` con i volumi nuovi. Oggi vive in
      `modelli-3d/v2-console/`, cioè dentro la variante morta: va spostato
      in `modelli-3d/` e riscritto sui pezzi del box verticale.
- [ ] Provare la corsa dei 12 × 12 con una mano piccola.
- [ ] Verificare che il PN5180 legga la tessera attraverso la parete dello
      scanso (provino NFC).
- [ ] Decidere se il cappuccio della manopola è esagonale o tondo.
- [ ] Dimensionare le due basette piccole al posto della 70 × 90.
- [ ] Provare la ritenzione dei cappucci (90 N) sul pezzo stampato.
