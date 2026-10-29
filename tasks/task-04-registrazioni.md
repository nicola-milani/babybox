# Task 4 · Registrazioni e suoni di sistema

Vedi `audio/README.md` per le regole di registrazione.

Suoni di sistema in italiano: avvio, tessera sconosciuta, batteria scarica,
WiFi attivo, spegnimento, **modalità configurazione**, **conferma della
tessera**.

Il file della modalità configurazione si chiama
`/sistema/modalita-configurazione.mp3` e lo riproduce il box quando si tiene
premuto il tasto genitori sul fondo: senza display è l'unico modo di sapere
che la rete del box si è aperta. Basta una frase: «Rete del box aperta,
collega il telefono».

> **«Batteria scarica» non è più facoltativo.** Tolto il display (task 2
> annullato), è l'unico modo che il box ha di dirlo da solo: ESPuino sa
> riprodurre un file dalla SD quando la tensione scende, interrompendo
> l'ascolto e riprendendo dallo stesso punto. Va registrato e la funzione va
> accesa dalla web UI (Generale → Batteria).

> **Conferma della tessera** (deciso il 25 ottobre). Un suono breve e
> **morbido** quando la lettura è andata a buon fine: non una fanfara, un
> tocco. Serve a riempire il buco di silenzio fra l'appoggio della tessera e
> l'inizio della storia — a box addormentato sono due o tre secondi, e per un
> bambino di due anni due secondi di niente vogliono dire «non ha funzionato,
> riprovo».
>
> Tre cose da rispettare, e sono tutte e tre decisioni di registrazione:
> 1. **Più piano della storia.** ESPuino riproduce l'annuncio al volume
>    corrente, quindi il «piano» va inciso nel file: normalizzare i suoni di
>    sistema **6 dB sotto** le storie (−22 LUFS contro −16).
> 2. **Corto.** Mezzo secondo, al massimo uno: deve finire prima che cominci
>    la storia, non sovrapporsi.
> 3. **Un secondo suono per la tessera sconosciuta**, altrettanto morbido ma
>    diverso. Senza, una tessera non associata è indistinguibile da una
>    lettura fallita, e il bambino non sa se insistere.
>
> **Aggancio fatto il 29 ottobre.** I due file si chiamano
> `/sistema/tessera-ok.mp3` e `/sistema/tessera-sconosciuta.mp3`, si
> accendono dalla web UI (Generale → LED, accanto al lampo verde) e hanno
> un tempo morto di 3 secondi perché non diventino il gioco. Restano da
> **registrare**.
>
> **Lato firmware serviva un aggancio che ESPuino non ha.** Il meccanismo c'è
> già — `AudioPlayer_PlayAnnouncement()`, lo stesso che usa l'avviso di
> batteria scarica: punta il decoder su un altro file e poi riprende da dove
> era. Quello che manca è la chiamata al momento del riconoscimento del tag,
> accanto al lampo verde del LED (`ledRfidFlash`), con la sua impostazione
> nella web UI per spegnerlo. È una modifica piccola al fork, nello stile di
> `CMD_BOX_MODO_CONFIG`.
>
> **Attenzione a un effetto collaterale:** un suono di conferma può diventare
> il gioco. Un bambino di due anni appoggia e solleva la tessera venti volte
> per sentire il bip. Va messo un tempo morto — niente conferma se la stessa
> tessera torna entro pochi secondi.

## Obiettivo per il 20 novembre
- [ ] 5 storie registrate e normalizzate
- [ ] 7 suoni di sistema (conferma e tessera sconosciuta compresi)
- [ ] Messaggio nanna (almeno 2 versioni)

## Accettazione
- [ ] Passando da una storia all'altra non serve toccare il volume
- [ ] Il suono di conferma si sente ma non copre l'inizio della storia, e non fa sobbalzare
