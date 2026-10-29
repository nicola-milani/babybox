# Task 8 · Musica (M3)

> **Cambiato il 25 ottobre: i dischi stampati non esistono più.** Una tessera
> della musica è una tessera CR80 identica a quella delle storie, con un
> **cerchio disegnato sopra**. Cadono la stampa 3D del disco, la pausa M600
> per il cambio colore e l'adesivo NTAG da incollare (B2). Cade anche il
> principio «la forma dice il tipo»: la distinzione ora è solo nel disegno,
> quindi **dev'essere netta** — a due anni si riconoscono le immagini, non le
> sfumature.
>
> Lato firmware non cambia niente: il tipo sta nel tag, non nella forma.

Ogni tag ha un tipo, **storia** o **musica**, e tutte le tessere usano gli
stessi NTAG213 e lo stesso lettore.

| Aspetto | Tessera storia | Tessera musica |
| --- | --- | --- |
| Segno sulla tessera | il disegno della storia | un **cerchio** ben visibile |
| Contenuto | Cartella con più tracce | Una canzone o piccola raccolta |
| Modalità di default | Audiolibro con ripresa | Riparte sempre dall'inizio |
| Opzioni | Casuale, traccia singola | Ripeti, una volta, raccolta casuale |
| Nella web UI | Titolo, traccia N di M | Nota musicale e titolo |

- **Caricamento in un passo:** ✅ **fatto col task 9b**. Dalla pagina casa:
  «Nuova tessera musica» → appoggi la tessera → scegli la cartella. Il modo
  `ALL_TRACKS_OF_DIR_SORTED` (5) la fa ripartire sempre dall'inizio, contro
  l'`AUDIOBOOK` (3) delle storie, che riprende.
- **Controllo genitori:** ✅ **già vero, verificato il 29 ottobre**. In
  `RfidCommon.cpp` la chiamata a `ControlloGenitoriBox_PuoPartire` sta **prima**
  di qualunque distinzione di modo: vale per ogni tessera, quindi una canzone
  conta come una storia senza che serva scrivere niente.
- **Nella web UI:** ✅ `/stato` dice il tipo, e la pagina casa cambia verbo —
  «sta raccontando» per una storia, «♪ sta suonando» per una canzone. Il tipo
  non è un campo del tag: è il modo di riproduzione.
- **Esportazione:** vale anche per le tessere della musica (task 7).

### Tre cose che il task dava per scontate e il codice smentisce (29 ottobre)

1. **~~Formati: MP3 e AAC (M4A)~~ → solo MP3.** `AudioPlayer.cpp:399` lo dice
   esplicitamente, con tanto di link al forum: core 1 decodifica *e* legge i
   tasti e la manopola, e **i decoder pesanti (AAC/m4a) affamano l'ingresso**.
   Su un box il cui unico modo di comandarlo sono tre tasti e una manopola,
   una canzone in AAC renderebbe i comandi lenti o morti. Non è una preferenza
   di formato: è l'interfaccia che smette di funzionare.
2. **~~Volume uniforme con ReplayGain~~ → non esiste.** Nel sorgente di
   ESPuino non c'è una riga su ReplayGain. Il volume uniforme si ottiene
   **normalizzando i file quando si preparano**, a −16 LUFS, che è già quello
   che chiede il task 4.
3. **~~Riappoggiando la tessera la canzone riparte dall'inizio~~.** Era vero
   quando la tessera restava dentro il box. Oggi la tessera si appoggia e
   torna nel portatessere, e **`dontAcceptRfidTwice` deve restare acceso**:
   se la tessera resta appoggiata nello scanso, il lettore la rilegge e senza
   quel blocco la storia ripartirebbe da capo in continuazione. Ripartire
   dall'inizio è il mestiere del **tasto blu «da capo»**, che adesso c'è.
   Il blocco si scioglie da solo a riproduzione finita
   (`AudioPlayer_ArmRfidResetOnIdle`), quindi riappoggiare una tessera finita
   la fa ripartire.

## Impostazioni da mettere al primo avvio

- `dontAcceptRfidTwice` **acceso** (vedi sopra)
- `resumeOnSameRfid` **acceso**: riappoggiare una tessera in pausa riprende
- pausa togliendo il tag **spenta** (dal 25 ottobre la tessera non resta dentro)

## Accettazione
- [ ] Da telefono, dalla tessera vergine alla canzone che suona: meno di 60 s
- [ ] Il tasto «da capo» fa ripartire la canzone dall'inizio
- [ ] Una tessera lasciata nello scanso **non** fa ripartire la storia a ciclo
- [ ] Un bambino di 2 anni separa le tessere storia dalle tessere musica guardandole
