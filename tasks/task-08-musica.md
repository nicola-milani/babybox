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

- **Caricamento in un passo:** pulsante "Nuova tessera musica" → appoggia la tessera → scegli la canzone dal telefono. Il box crea `/musica/<titolo>/`, salva il file, crea l'associazione di tipo musica, titolo da ID3 o nome file.
- **Formati:** MP3 e AAC (M4A), fino a 20 MB.
- **Volume uniforme:** ReplayGain se presente, per allineare canzoni e storie.
- **Controllo genitori:** una canzone conta come una storia.
- **Esportazione:** "Esporta personaggio" vale anche per le tessere della musica.

## Accettazione
- [ ] Da telefono, dalla tessera vergine alla canzone che suona: meno di 60 s
- [ ] Riappoggiando la tessera la canzone riparte dall'inizio
- [ ] Un bambino di 2 anni separa le tessere storia dalle tessere musica guardandole
