# Task 7 · Esportazione e importazione (M3)

Backup, sostituzione di un box rotto, passaggio di personaggi ad altre famiglie. ESPuino fa già il backup delle associazioni; noi lo estendiamo.

- **Esporta configurazione** (priorità 1.0): ✅ **fatto il 29 ottobre**.
  `GET /esporta` dà un JSON con numero di formato, nome del box, fuso orario,
  tutte le tessere e le regole del controllo genitori.
  **Delle tessere si esporta la stringa NVS grezza**: dentro ci sono già
  cartella, modo, posizione salvata e ultima traccia, nel formato che il
  firmware sa rileggere. Smontarla per rimontarla uguale sarebbe solo un modo
  in più di sbagliare.
- **Esporta personaggio** (se c'è tempo, altrimenti 1.1): TAR non compresso generato al volo, con la cartella audio della carta e la sua associazione.
- ~~**Esporta tutto:** la web UI spiega di copiare la microSD dal PC.~~
  **Non vale più dal 25 ottobre**: la microSD sta dietro le viti e non esce.
  Gli audio si caricano e si riscaricano dalla web UI; il backup qui è della
  configurazione, e lo dice.
- **Importa:** ✅ **fatto**. Si sceglie il file, la pagina dice *quante tessere
  sono nuove, quante verrebbero sovrascritte* e se le regole vengono
  sostituite, e solo dopo si preme Applica. **L'anteprima si calcola nella
  pagina**, confrontando il file con `/esporta` del box davanti a noi: il
  firmware non deve saper fare un diff, e il genitore vede cosa sta per
  sovrascrivere prima di premere.
- ✅ **Numero di formato nel file**, e l'importazione rifiuta un file di
  formato più nuovo: non è burocrazia, un file di domani scriverebbe tessere
  che un firmware di ieri non sa rileggere.

## Dove sta, nella web UI

Non una linguetta nuova: dentro **Strumenti**, che è già una delle sei
rimaste dopo lo sfoltimento del task 9a. Aggiungerne una settima avrebbe
disfatto il lavoro appena fatto.

**«Esporta personaggio» (TAR) resta fuori dalla 1.0**, come diceva il task:
serve a passare una storia ad altre famiglie, non a rimettere in piedi un box.

## Accettazione
- [ ] Configurazione esportata da un box e importata su un box vuoto con la stessa microSD: tessere e regole funzionano senza altri passaggi
- [ ] L'anteprima dice il numero giusto di tessere nuove e sovrascritte
- [ ] Un file con un numero di formato più alto viene rifiutato invece che applicato a metà

Le prime due si provano con due box, o con lo stesso box svuotato: è
l'unica parte che non si può verificare dal Mac.
