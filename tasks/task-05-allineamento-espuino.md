> **Verificato il 29 ottobre: oggi non c'è niente da allineare.**
> `git rev-list --left-right --count upstream/master...HEAD` dà **0 19**:
> zero commit a monte che non abbiamo, diciannove nostri che loro non hanno.
> Il `master` di ESPuino è fermo a «Merge dev into master: Version 3.1», che
> è il punto da cui siamo partiti il 17 ottobre. Lo sviluppo vivo è su `dev`,
> che non seguiamo.
>
> Va rifatto il controllo **prima del freeze del 18 novembre**: è un comando,
> non una giornata.

# Task 5 · Allineamento con ESPuino

Una volta al mese:
1. Unire il master di ESPuino nel `main` del fork.
2. Compilare.
3. Ripetere su un box di test le verifiche del task 1.
4. Solo allora aggiornare gli altri box via OTA.

Primo allineamento: settimana 4 (9–15 novembre), prima del freeze.
