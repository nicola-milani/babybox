# Simulatore del box — documento di progetto

Scritto il **25 ottobre 2026**, dopo la sessione di brainstorming con Nicola.
Consegna della 1.0 prevista per venerdì 20 novembre: **26 giorni**.

---

## Perché esiste

L'ordine dei componenti **non è partito** (era previsto martedì 20). Tutto il
lavoro che non dipende dai pezzi va fatto ora, e la prima cosa che serve è
poter **vedere e provare il box senza averlo**.

La paura da cui nasce, nelle parole di Nicola: *«scoprire tardi che le
interazioni col dispositivo richiedono un tipo di interfaccia diverso»*. Non è
una paura teorica: nelle due ore di questa sessione, un disegno della console a
grandezza naturale con un righello calibrato ha fatto **cambiare il progetto
fisico** — da console orizzontale 180 × 110 × 45 (891 cm³) a box verticale
100 × 40 × 140 (560 cm³), con un modo diverso di presentare la tessera e un comando di
volume diverso. Nessun millimetro era stato stampato e nessun pezzo comprato:
è il momento più economico possibile per scoprirlo.

**Il lavoro è terminato quando Nicola apre il simulatore nel browser del Mac e
può provare il box intero**: tessere, tasti, volume, fasce di riposo, modalità
configurazione, e accanto la web UI che vedrebbe il genitore.

---

## L'oggetto simulato

Deciso il 25 ottobre; sostituisce sia il cubo sia la console v2/v3. I documenti
`hardware/pinout.md`, `hardware/bom.csv`, `hardware/ordine.md` e
`docs/varianti/` **vanno riscritti su questi numeri prima dell'ordine** — è
lavoro separato da questo documento, ma va fatto prima che partano i soldi.

| | |
| --- | --- |
| Forma | Box **verticale** 100 × 40 × 140 mm, angoli ampiamente raccordati (riferimento: Yoto Player), PETG |
| Perché non meno di 100 | la tessera è **85,6 mm** e le due pareti dello scanso 5 mm l'una: **95,6 è il minimo fisico** finché la tessera si presenta di piatto e per lungo. I 100 lasciano 2,2 mm di gioco per lato, il giusto per infilarla senza mirare |
| Fronte | **altoparlante Ø40 a sinistra** (x 6–46, y 10–50) · **manopola del volume in alto a destra** (cappuccio Ø20) · LED WS2812 singolo nell'angolo · tre tasti in fascia y 53–79: **da capo** e **il prossimo** Ø20 a sinistra, **play/pausa Ø26** a destra · **scanso per la tessera** 90 × 56 sul bordo inferiore (y 84–140) |
| I comandi | **play/pausa** più grande e di colore diverso, **da capo** e **il prossimo** affiancati e più piccoli, **manopola a scatti** per il volume. Nessuna pressione lunga, nessuna combinazione |
| I tasti | **niente arcade**: cappucci **stampati da noi** su microinterruttori **12 × 12**, con una gonna di guida che li tiene dritti. Il foro nel guscio è il diametro del cappuccio più 0,5 mm, invece dei 28–35 mm di flangia di un arcade: è ciò che permette di scendere a 100 di larghezza. **Da provare**: un 6 × 6 ha 0,25 mm di corsa, i 12 × 12 il doppio — è l'unico punto dove un bambino potrebbe non capire di aver premuto |
| Scanso | chiuso sopra e ai lati, **aperto sotto**: la tessera si appoggia o si fa scorrere da sotto. Due bozzette da 0,5 mm sulle pareti laterali la trattengono per attrito. Antenna del PN5180 subito dietro quella parete |
| Volume | **manopola a scatti** (encoder EC11 con detent) **sul fronte**, in alto a destra: nessun comando sui fianchi |
| Retro e fondo | tasto genitori in pozzetto da 6 mm · interruttore da viaggio · USB-C del TP4056 dietro porticina scorrevole |
| Tessere | **fuori dal box**, in un portatessere esterno. Non si attacca al retro: finirebbe sopra il lettore |
| Dentro | con la cassa a sinistra la **batteria scende sotto di lei** invece di starle dietro: i 24 mm della culla non competono più con i 10 della cassa. PN5180 dietro lo scanso, DevKit in piedi nella colonna destra |

### Come si usa, e cosa è cambiato

La tessera **non resta dentro**: la si appoggia o la si fa scorrere nello
scanso e la storia parte; la riproduzione la governa il tasto play/pausa. Prima
la pausa si faceva sfilando la tessera, che era l'unico gesto che un bambino di
due anni capisce senza spiegazioni: **quel gesto è stato scambiato con un
tasto**, cioè con un'astrazione, e i tasti sono diventati tre. In cambio il box
si rimpicciolisce del 37 % e la tessera, stando nello scanso sul **fronte**,
resta visibile e continua a fare da «schermo» del box.

Il bambino non accende e non spegne niente: il box si sveglia con la tessera o
con un tasto e si riaddormenta da solo. L'interruttore è del genitore, serve al
viaggio, e sta su OUT+ del TP4056 così il box si carica anche spento.

### Opzionale, dopo la 1.0: jack cuffie

Lato firmware c'è già tutto (`HEADPHONE_ADJUST_ENABLE`, pin `HP_DETECT`, tetto
di volume **separato** per le cuffie). Lato hardware non è «solo un jack»: il
MAX98357A è un amplificatore in ponte per altoparlanti e le cuffie non si
attaccano alla sua uscita. Serve un piccolo DAC per cuffie sullo stesso bus
I2S, il jack e un pin di rilevamento (6–10 €). Le cuffie Bluetooth **non sono
un'alternativa**: l'ESP32-S3 non ha il Bluetooth Classic, e la libreria A2DP è
già esclusa dalla build.

### Cosa cambia nel firmware: quasi niente

| Cosa | Come |
| --- | --- |
| Pausa togliendo la tessera | impostazione della web UI → si spegne |
| Play/pausa | `CMD_PLAYPAUSE` assegnato dalla pagina «Azioni dei tasti» |
| Manopola | ESPuino legge **nativamente** un encoder (`RotaryEncoder.h`); il cursore a slitta no — leggerlo era lavoro nostro nel task 1, e **si cancella** |
| Pin | si liberano GPIO2 e 42 (il cursore voleva anche un pin per alimentarlo: 330 µA sempre accesi, un terzo del budget di M2). Encoder A/B su 14/15; la pressione **non si collega** (play/pausa ha un tasto suo), terzo tasto su 17, rilevamento cuffie su 2 o 42 |
| Etichette dei tasti | in `it.json` dicono «Tasto avanti/indietro»: nomi che diventano bugie appena si rimappa. Diventano **sinistro / centrale / destro** |
| «Da capo» | `CMD_FIRSTTRACK` riporta all'inizio della cartella e per una fiaba basta. Il «ricomincia *questa* traccia» esatto richiede un comando nuovo nel fork, come `CMD_BOX_MODO_CONFIG` |

Le azioni dei tasti sono **configurabili dalla web UI**: la mappatura non va
indovinata al primo colpo, va solo scelta bene come valore di partenza. «I
bambini crescono in fretta» — il genitore la cambia dal telefono, senza
ricaricare il firmware.

---

## Obiettivi del simulatore

1. **Due metà sullo stesso stato.** A sinistra il box, a destra la web UI del
   genitore. Quello che fai da una parte si vede dall'altra.
2. **Scala vera, 1:1.** Il browser non sa quanto è grande lo schermo: in CSS un
   millimetro è convenzionale e su un Mac viene circa il 25 % più piccolo del
   vero. Si calibra **appoggiando un bancomat** (85,6 × 54, la stessa misura
   delle tessere) e muovendo un cursore; la taratura resta salvata. Righello in
   millimetri e griglia da 10 mm. **Senza questo il simulatore inganna**: è
   quello che ha fatto cambiare il progetto oggi.
3. **Il suono esce davvero** dalle casse del Mac.
4. **Dietro gira il codice vero** del controllo genitori — il modulo con le 47
   verifiche già scritte — non una sua imitazione in JavaScript. Se il box
   simulato rispetta le regole, le rispetta anche sul tavolo.
5. **La web UI è quella vera di ESPuino in italiano**, servita dalle pagine del
   fork, non un disegno. `test/webui-locale/server.py` lo fa già e va esteso.
6. **Povertà di segnali onesta.** Il box senza display parla solo col suono e un
   LED: il simulatore non deve dire di più. Il pannello con lo stato interno
   esiste, ma **spento per difetto**.
7. **Il ritardo di risveglio è onesto e regolabile** (1, 3, 5 secondi). Il gate
   M1 chiede «tessera → storia in meno di 1 s», ma da deep sleep ci vogliono
   risveglio, montaggio della microSD, apertura del file: il bambino appoggia la
   tessera e **per qualche secondo non succede niente**. Quel silenzio va
   sentito, non ragionato: è la forma concreta della paura da cui nasce tutto.
8. **Il suono di conferma della tessera si può accendere e spegnere**, per
   sentire se davvero copre il buco di silenzio o se diventa un gioco a sé.
   È una delle due o tre domande per cui il simulatore esiste.
9. **La mappatura dei tasti si cambia con una levetta**, per provarne più di una
   con le mani.
10. **Cinque tessere storia e tre tessere musica segnaposto**, generati con le voci italiane del
   Mac. L'elenco vero non è deciso e il simulatore non ha bisogno che lo sia.

### Cosa deve far provare, in concreto

Appoggiare una tessera — **non toglierla**: dal 25 ottobre la tessera non resta
dentro, si appoggia o si fa scorrere e poi torna nel portatessere, e la pausa
la fa il tasto. I tre tasti; la manopola fino al tetto messo dai genitori e non
oltre; entrare in fascia di riposo e sentire il blocco col messaggio della
nanna; la modalità configurazione col tasto genitori; la batteria che scende e
l'annuncio vocale; il LED nei suoi stati; e dal telefono cambiare le regole e
vedere il box obbedire al tentativo dopo.

### Comandi del banco (non sono parte del box: sono del simulatore)

Servono a provare in due minuti cose che sul box vero richiedono ore.

- **Orologio**: spostare l'ora a piacere, e un interruttore «**ora non
  attendibile**» — è lo stato in cui il controllo genitori applica la regola
  più restrittiva, e senza questo comando non si può provare.
- **Batteria**: portarla al livello che si vuole, per sentire l'annuncio vocale.
- **Addormentamento**: il box vero dorme dopo 10 minuti di inattività; nel
  simulatore il tempo è regolabile e parte da 20 secondi, altrimenti il
  risveglio non si prova.
- **Ritardo di risveglio**: 1, 3, 5 secondi.
- **Suono di conferma**: acceso/spento.
- **Mappatura dei tasti**: più di una, da provare con le mani.
- **Pannello dello stato interno**: spento per difetto (vedi anti-obiettivi).

---

## Non obiettivi

- **Non è un emulatore di elettronica.** Niente QEMU, niente Wokwi. Non
  risponde a: GPIO48 ha il LED RGB? l'LPCD sveglia il box? i log escono dalla
  USB nativa? quanto dura la batteria? Quelle sono domande per i pezzi.
- **Non gira su telefono o tablet.** Il browser del Mac basta (scelta di
  Nicola, 25 ottobre).
- **Non decide i contenuti.** Le storie vere restano da registrare.
- **Non sostituisce il banco di prova** della settimana 1.

## Anti-obiettivi — lo renderebbero inutile anche se funzionasse

- **Un simulatore più leggibile del box.** Se lo stato interno è sempre scritto
  accanto, si capisce cosa fa il box leggendo invece che ascoltando — ed è
  esattamente ciò che il bambino non può fare. Il problema dell'interfaccia
  scivolerebbe via sotto il naso.
- **Una web UI finta.** Se è un disegno invece delle pagine vere, misura il
  disegno e non il prodotto.
- **Regole del controllo genitori reimplementate.** Due implementazioni che
  divergono sono peggio di nessuna simulazione: darebbero fiducia falsa.
- **Qualunque dipendenza da internet.** Vale la regola del progetto.

## Vincoli

- **Niente risorse dalla rete**: caratteri, fogli di stile, script e immagini
  stanno in locale (regola del progetto, vale anche per il simulatore).
- Tutto in **italiano**.
- Gira sul Mac con il venv `.venv-pio` già presente.
- Si **appoggia su `test/webui-locale/server.py`**, che già serve le pagine vere
  del fork con uno stato finto e dichiara di non fare audio, NFC e SD: sono
  esattamente le tre cose da aggiungere.
- Il tetto di volume dei genitori va rispettato anche nel simulatore.

---

## Scelte fatte da me, marcate come mie

Chi legge può ribaltarle, ma sono già decise perché un builder non doveva
restare fermo ad aspettarle.

- **Il comportamento del box nel simulatore è codice nuovo**, non ESPuino. Il
  solo pezzo di firmware vero che gira è il controllo genitori. Riprodurre il
  resto di ESPuino sarebbe un secondo progetto, e non serve a rispondere alla
  domanda per cui il simulatore esiste.
- **Si parte dalla web UI che esiste oggi**, non dalla pagina «casa» del task 9,
  che è ancora un mockup. Anzi: il simulatore diventa il banco su cui la pagina
  casa viene costruita.
- **La manopola si gira con la rotella del mouse o trascinandola**, uno scatto
  per passo. **Il simulatore non può dire se la manopola è piacevole da
  girare**: quella è una domanda per il pezzo vero, e va nei non obiettivi.
- **L'audio riprende dal punto salvato**, come l'audiolibro sul box: senza, la
  prova della pausa non significa niente.

## Accettazione

Il lavoro è finito quando, col simulatore aperto e **senza aprire nessun
file**:

- [ ] si appoggia una tessera e parte la storia, col ritardo scelto e il suono
      di conferma se acceso;
- [ ] i tre tasti fanno quello che dice la mappatura scelta;
- [ ] la manopola non supera mai il tetto impostato dai genitori;
- [ ] spostando l'orologio dentro una fascia di riposo, la storia successiva è
      bloccata e si sente il messaggio della nanna;
- [ ] con «ora non attendibile» acceso vale la regola più restrittiva;
- [ ] cambiando una regola dalla web UI, il box obbedisce **al tentativo dopo**;
- [ ] la web UI a destra è servita dalle pagine vere del fork e si naviga;
- [ ] la console a sinistra è a 1:1 dopo la taratura col bancomat;
- [ ] tutto funziona con il WiFi del Mac spento.

## Scelte lasciate a chi costruisce

- Come disegnare il box nel browser (SVG o HTML/CSS), purché la scala resti
  1:1 e tutto scali con la taratura.
- Come arrivare al codice C++ vero dal browser: un piccolo binario locale
  interrogato dal server, oppure compilato a WebAssembly. **Vincolo**: deve
  essere lo stesso codice che gira sul box, non una copia.
- Come riprodurre l'audio (presumibilmente `<audio>` HTML).
- Come tenere lo stato condiviso fra le due metà (estensione di `server.py`).
- Quante delle storie segnaposto generare e quanto lunghe.

## Scelte già fatte da registrare altrove

Prima dell'ordine vanno aggiornati, con un commit per argomento:
`hardware/pinout.md` (encoder, terzo tasto, pin liberati), `hardware/bom.csv` e
`hardware/ordine.md` (B4 da potenziometro a encoder EC11 con detent; **via gli arcade B5**,
sostituiti da microinterruttori 12 × 12 con cappucci stampati; **via la
ferrite B8**, le tessere non dormono più dentro; **via il
TPU C2**, gli angoli raccordati in PETG fanno lo stesso lavoro; portatessere
esterno nuovo), `docs/varianti/` (la geometria nuova sostituisce cubo e
console), `PIANO_DI_LAVORO.md` (task 1 più corto: niente lettura del cursore).
