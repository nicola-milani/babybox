# Task 9 · Pagina "casa" per i genitori

Nato dall'osservazione del 18 ottobre: la web UI di ESPuino ha 155 campi e 11
linguette, ed è fatta per chi costruisce il box, non per chi mette a letto un
bambino.

> **Aggiornato il 29 ottobre.** La frase originale diceva che sei funzioni
> erano spente nel firmware e mostrate lo stesso: non è più vero per due di
> loro. **LED** (dal 18 ottobre, tolto il display) ed **encoder** (dal 25, la
> manopola) adesso sono accesi e servono. Restano spente Bluetooth, MQTT, FTP
> e cuffie — e quelle tre linguette ESPuino le nasconde già da sé.

**Mockup già pronto e provabile:** `python3 test/webui-locale/server.py`, poi
`http://localhost:8081/casa`. Da lì si copia struttura, testi e gesti.

## Due interventi, indipendenti

### 9a · Sfoltire la web UI di ESPuino — **fatto il 29 ottobre**
Fatto con lo stesso meccanismo `data-visible` che ESPuino usa per MQTT, FTP e
Bluetooth, che restano nascoste da sé. Nascoste anche:

- **Comandi** — i comandi stanno sulla pagina casa, e i tre tasti disegnati
  sul fronte si premono davvero;
- **MediaHub** — funzione che questo box non usa;
- **Aiuto** — è aiuto per chi costruisce il box, non per chi lo usa.

Restano sei: Tessere, WiFi, Generale, Controllo genitori, Aggiornamenti,
Strumenti. Nello stesso passaggio la linguetta «Statuine» è diventata
**«Tessere»**, insieme a tutte le altre occorrenze nella traduzione.

### 9b · La pagina "casa" — **fatta il 26-29 ottobre**
Nuova pagina servita su `/`, pensata per il telefono: in alto il coperchio
disegnato con lo stato reale (cosa suona, batteria, WiFi, ora), sotto quattro
azioni — **nuova tessera storia**, **nuova tessera musica**, **nanna**, **carica storie** —
e in fondo un link discreto alle impostazioni avanzate, che restano quelle di
ESPuino.

Fatto: la pagina è servita su `/` (le impostazioni complete su `/avanzate`),
disegna il fronte verticale coi colori decisi, e prende i dati veri da un
endpoint nuovo `/stato` — una chiamata sola ogni tre secondi, perché il box ha
un core occupato a decodificare MP3. I tre tasti disegnati comandano il box
tramite `/comando`, che accetta una lista chiusa di tre comandi e **rispetta il
controllo genitori**: in fascia di riposo risponde 409, perché altrimenti la
nanna sarebbe un suggerimento.

**«Nanna» funziona davvero** (29 ottobre): i quattro tempi e «togli il blocco»
chiamano `/genitori`, e «fino al mattino» manda `nannaMinuti: 0`, che è il
valore che il firmware stesso documenta nel suo log.

**«Nuova tessera storia» e «nuova tessera musica» funzionano** (29 ottobre),
in tre passi: si apre il foglio, si appoggia la tessera, si sceglie la cartella
dalla microSD. Dettagli che contano:

- Il box dice quale tessera è stata appoggiata tramite `ultimaTessera` in
  `/stato`, e la pagina la guarda ogni 700 ms **solo mentre il foglio è
  aperto**. Si confronta con la tessera che c'era all'apertura, altrimenti si
  «assocerebbe» quella che sta suonando in quel momento.
- Le cartelle arrivano da `/explorer`, l'associazione si salva con
  `POST /rfid`.
- **I due modi non sono intercambiabili**: una storia è `AUDIOBOOK` (3) e
  riprende da dove era rimasta, una canzone è `ALL_TRACKS_OF_DIR_SORTED` (5) e
  riparte dall'inizio. È la differenza che il task 8 chiede.
- Una tessera **già assegnata** viene segnalata prima di sovrascriverla:
  riassegnarla per sbaglio cancella una storia.

**«Carica storie» carica davvero** (29 ottobre): prima dove — una cartella che
c'è già o una storia nuova, basta il nome perché le cartelle mancanti le crea
il firmware — poi quali file, con l'avanzamento. **Un file alla volta, in
coda**: ESPuino ha un doppio buffer e un task di scrittura condivisi, e due
caricamenti insieme si pestano i piedi. Alla fine propone di associare una
tessera, che è il passo che serve davvero dopo.

La nota del mockup diceva di togliere la microSD e copiare dal computer: non
vale più, la scheda sta dietro le viti dal 25 ottobre. Ora dice che la prima
volta conviene riempirla al computer **prima di chiudere il case**.

### Prima accensione — **fatta il 29 ottobre**

`accesspoint.html` è la pagina che il box apre quando non conosce nessuna rete.
È stata vestita coi colori del box, messa in italiano (`lang="it"`, e
l'italiano aggiunto al selettore delle lingue, dove non c'era) e le è stato
aggiunto il **fuso orario**.

**Il fuso orario non era un menù da aggiungere: era una costante da liberare.**
Fino al 29 ottobre stava in `settings.h` come `constexpr`, compilato nel
firmware. Un box portato o regalato in un altro fuso aveva le fasce della nanna
sfasate di ore, e non c'era modo di sistemarlo senza ricompilare. Ora sta in
NVS (`System_GetTimeZone` / `System_SetTimeZone`), col valore compilato come
ripiego, e si imposta da `POST /fuso`. Nello stesso passaggio i server NTP sono
passati da tedeschi a italiani.

**Resta volutamente leggera.** ESPuino serve questa pagina invece di
`management.html` perché il portale captive di iOS e Android è un browser
ristretto con un tempo di caricamento stretto: vestirla non vuol dire
appesantirla.

**Il task 9 è completo.** La schermata del primo avvio che stava in
`casa.html` come eredità del mockup è stata tolta: era irraggiungibile da
quando è sparita la barra del mockup, e pesava nella flash.

**Tre difetti trovati provando la pagina col mouse**, che nessuna verifica
automatica poteva vedere, e che valgono come lezione: la barra «casa / riposo /
primo avvio» era un comando del mockup ed era rimasta nella pagina del box; il
riquadro dello stato nella schermata di riposo mostrava dati inventati
(«riprende alle 15:30», batteria 61 %) perché aggiornavo solo la schermata
casa; e l'aggiornamento automatico ogni tre secondi chiamava `vai()`, che
chiama `chiudi()` — quindi chiudeva il foglio sotto le dita, e nessun foglio
riusciva a restare aperto.

Serve anche la **prima accensione**: scelta del WiFi, nome del box, lingua,
fuso orario, ora. ESPuino ha già la pagina dell'access point: va rivestita.

## Fatto il 18 ottobre: come si entra in configurazione fuori casa

ESPuino apre già la propria rete all'accensione **se nessuna rete conosciuta
è a portata**, con captive portal: fuori casa funziona da solo. Due buchi
però c'erano, e sono chiusi:

- la rete si chiudeva dopo 5 minuti (`ApTimeout`, impostabile dalla web UI);
- una volta chiusa non si riapriva più senza spegnere e riaccendere, perché
  l'access point partiva solo al primo tentativo dopo l'avvio.

Adesso una **pressione lunga sul tasto genitori** (sul fondo, incassato)
chiama `Wlan_ForceAccessPoint()` e apre la rete in qualunque momento, anche
col WiFi di casa a portata. Il box lo dice a voce con
`/sistema/modalita-configurazione.mp3` e lo segnala col LED: senza display
non c'è altro modo di accorgersene.

## Vincoli
- **Niente risorse da internet**: caratteri, stili e immagini stanno sul box.
  I caratteri vanno ritagliati con `pyftsubset` (nel mockup: 36 KB in tutto).
- Bersagli da toccare con una mano sola, mai sotto i 3,5 rem.
- Scura di partenza: si usa alle 7 del mattino e alle 20:30.

## Accettazione
- [ ] Una carta nuova si associa dal telefono in meno di 30 s
- [ ] Una tessera musica nuova suona in meno di 60 s
- [ ] La pagina si apre e funziona con il telefono collegato alla rete del box,
      senza internet
- [ ] Un genitore che non ha mai visto il box arriva in fondo al primo avvio
      senza chiedere aiuto
