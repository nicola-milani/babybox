# Come stampare i pezzi

> **Da rivedere, 25 ottobre 2026.** La forma del box è cambiata (box
> verticale 100 × 40 × 140, vedi [`../docs/forma-del-box.md`](../docs/forma-del-box.md)).
> Le righe di scocca, fondo, cursore e raccoglitori qui sotto valgono per i
> pezzi superati: restano come riferimento di parametri di stampa finché i
> pezzi nuovi non sono modellati. Restano buoni provino NFC e calibro; i
> dischi della musica sono stati eliminati il 25 ottobre.

Profilo di partenza: ugello 0,4 — altezza strato 0,2 mm — 3 perimetri.
Stampante: **Anycubic Kobra 2 Neo** (piano 220 × 220, altezza 250: il cubo
della v0 ci sta). Qui prima c'era scritto Kobra S2 / S3 Max: la stampante di
casa, il 12 dicembre, si è rivelata una Kobra 2 Neo.

**Gcode con un comando** (Anycubic Slicer Next installato):

```
./modelli-3d/slicer/slica.sh modelli-3d/v0/stl/fondo-v0.stl pla
```

Finisce in `~/Downloads`. Usa il profilo di sistema della Kobra 2 Neo
(0,20 mm Standard) con 3 perimetri, 25 % e niente supporti. Materiali:

- `pla` (default): 215 °C il primo strato, poi 210; piano 60 °C. Il PLA di
  sistema stava a 190 °C, poco per il PLA opaco che c'è in casa
  (bobina: 205–215 °C fino a 100 mm/s).
- `petg`: 240 °C ugello, 80 °C piano, ventola 40–50 % (quello di sistema
  stava a 220 °C e ventola 60–80 %).

**Il materiale deve essere quello nella stampante.** Il 12 dicembre un
gcode da PETG su una bobina di PLA ha tenuto il piano a 80 °C: il primo
strato è rimasto molle, l'ugello l'ha trascinato e i bordi si sono
staccati. I profili sono in `modelli-3d/slicer/kobra-2-neo/`.

| Pezzo | Materiale | Orientamento | Riemp. | Supporti | Tempo ~ |
| --- | --- | --- | --- | --- | --- |
| `provino-nfc` | PLA o PETG | appoggiato | 20% | no | 30 min |
| `calibro-parti-piccole` | PLA | in piedi | 20% | no | 1 h |
| ~~`vinile`~~ | — | **eliminato il 25 ottobre**: la musica sta su tessere | | | |
| `scocca` | **PETG** | **capovolta**, coperchio sul piano | 25% | no | 10–14 h |
| `fondo` | PETG | faccia esterna sul piano | 25% | no | 2 h |
| `piatto-nfc` | PETG (altro colore) | appoggiato | 30% | no | 15 min |
| `sportello-usb` | PETG | appoggiato, bottoncino in alto | 40% | no | 5 min |
| `pomello-cursore` | PETG | **su un fianco** | 40% | no | 15 min |
| `culla-cursore` | PETG | lato aperto in alto | 30% | no | 25 min |
| `camera-altoparlante` | PETG | fondo chiuso sul piano | 30% | no | 35 min |
| `sportellino-batteria` | PETG | faccia esterna sul piano | 30% | no | 20 min |
| ~~`raccoglitore-carte`~~ | — | **superato**: portatessere esterno, da modellare | | | |


> Le **carte delle storie non si stampano**: si comprano già con il tag NFC
> dentro (CR80, 85,6 × 54). Si disegnano con un adesivo sopra, oppure si
> comprano stampabili a getto d'inchiostro. Una statuina stampata costava due
> ore e una pausa a metà per infilare il tag.

Nessun pezzo ha bisogno di supporti: è un vincolo di progetto, non un caso.
Se lo slicer ne propone, c'è qualcosa fuori posto — meglio capire cosa prima
di stampare.

## PETG o PLA

- **Case:** PETG. Regge il calore di un'auto d'estate e si scheggia meno.
  Temperature tipiche: 240 °C ugello, 80 °C piano, ventola al 40–50 %.
- **Carte e provini:** PLA, più facile e più preciso; tanto non scaldano.

## La pausa per infilare il tag NFC

I **dischi della musica** hanno una sede chiusa per il tag: il tag va messo
**durante** la stampa. (Le carte il tag ce l'hanno già dentro.)

1. Nello slicer, a **Z = 2,0 mm**, inserisci una pausa
   (*Add pause at height* / *Inserisci pausa*: genera il comando giusto per la
   stampante — `PAUSE` con Klipper, `M600` con Marlin).
2. Quando la stampa si ferma, appoggia il tag adesivo nella sede, lato adesivo
   in basso, premendo che resti in piano.
3. Riprendi. Lo strato successivo chiude la sede.

Se preferisci non fermare la stampa: in `base-statuina.scad` metti
`TAPPO = true`, stampa anche il tappo e incollalo dopo aver messo il tag.

**Prima di stampare sei dischi, provane uno** e verifica col box (o col
provino NFC) che il tag si legga.

## Dopo la stampa

- **Inserti a caldo M2,5:** 4 nei pilastrini della scocca (per il fondo) e 2
  nei pilastrini del cursore. Punta del saldatore a 220 °C, inserto in asse,
  pressione lenta: deve scendere a filo, non affondare.
- **Piatto NFC:** si incolla dall'interno (cianoacrilato o bistadesivo sul
  bordo). Si incastra dal basso e non può cadere dentro: sotto c'è comunque il
  PN5180 a fargli da battuta.
- **Griglia altoparlante:** un pezzetto di rete anti-polvere incollato
  all'interno tiene fuori briciole e polvere.
- **Spigoli:** passare un dito su tutto. Se qualcosa graffia, carta vetrata
  400. È un oggetto per un bambino di 2 anni.

## Verifiche obbligatorie sui pezzi stampati

- [ ] Il fondo si avvita e resta a filo, senza bordi che tagliano
- [ ] **Ritenzione** dei cappucci dei tasti e della manopola: non si staccano
      (EN 71-1 §8.4.2.1, 90 N). Dal calibro Ø31,7 ci passano per forza
- [ ] Il portatessere non entra tutto nel calibro Ø31,7 → vedi `provini/`
- [ ] La tessera resta nello scanso per attrito e si sfila da sotto con un dito