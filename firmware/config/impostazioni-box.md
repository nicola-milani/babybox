# Configurazione del firmware

Verificato sul fork di **ESPuino 3.1** (commit `b157ba4`) il 17 ottobre 2026.
Parecchie cose sono cambiate rispetto a quello che davamo per scontato: qui
sotto c'è lo stato reale.

## I tre file della nostra configurazione

Stanno **qui**, non dentro il fork, e ci arrivano con `./firmware/applica-config.sh`:

| File | Dove finisce | Come |
| --- | --- | --- |
| `platformio-override.ini` | `ESPuino/platformio-override.ini` | symlink — in ESPuino è in `.gitignore`, è il punto di personalizzazione previsto |
| `settings-override.h` | `ESPuino/src/settings-override.h` | symlink — idem |
| `settings-custom.h` | `ESPuino/src/settings-custom.h` | copia — questo file è tracciato dal fork, la modifica si vede come differenza del submodule (voluto) |

Così il fork resta pulito: l'unica differenza rispetto al master di ESPuino è
il file dei pin, più il ramo `italiano` con la traduzione. Comodo per gli
allineamenti mensili (task 5).

> `settings-override.h`, quando esiste, **sostituisce del tutto** `settings.h`:
> è una copia di quello di ESPuino 3.1 con le nostre righe marcate `[BOX]`.
> Al prossimo allineamento va rigenerato dal `settings.h` nuovo e vanno
> riapplicate quelle righe. Sono 32.

## Quello che pensavamo di dover compilare, e invece no

ESPuino 3.1 ha spostato nella web UI (preferenze in NVS) quasi tutte le
opzioni della nostra lista:

| Opzione di partenza | Com'è adesso |
| --- | --- |
| `RFID_READER_TYPE_PN5180` | Non esiste più: c'è `RFID_READER_TYPE_RUNTIME` (0 = auto, 1 = MFRC522 SPI, 2 = MFRC522 I2C, 3 = PN5180). L'abbiamo messa a **3**, ma si cambia anche dalla web UI |
| `PN5180_ENABLE_LPCD` | Preferenza a runtime (`pn5180Lpcd`): si accende dalla web UI, niente ricompilazione |
| `PAUSE_WHEN_RFID_REMOVED` | Impostazione della web UI |
| `SAVE_PLAYPOS_BEFORE_SHUTDOWN` | Impostazione della web UI |
| `SAVE_PLAYPOS_WHEN_RFID_CHANGE` | Impostazione della web UI |
| `MEASURE_BATTERY_VOLTAGE` | Ancora una `#define`: attiva da noi, accende da sola `BATTERY_MEASURE_ENABLE` |
| `SD_MMC_1BIT_MODE` | Ancora una `#define`: già attiva di default |

**Conseguenza pratica:** il task 1 è più corto di quanto sembrasse. Quasi
tutto si configura dal telefono al primo avvio, e va scritto nella guida
invece che nel firmware.

## Quello che abbiamo acceso e quello che abbiamo spento

*(Stato verificato il 25 ottobre, a build riuscita.)*

**Acceso:**

- `NEOPIXEL_ENABLE` — acceso il 18 ottobre, quando è stato tolto il display:
  senza schermo, un WS2812 dietro una finestrella sul fronte è l'unico segnale
  visivo che il box ha. Fino al 25 ottobre questa riga diceva ancora il
  contrario.
- `USEROTARY_ENABLE` — acceso il 25 ottobre: il volume è una manopola a scatti
  (EC11 su GPIO14/15). Prima era un cursore a slitta, che ESPuino non sa
  leggere. Senza questa riga `RotaryEncoder.cpp` non viene nemmeno compilato.

**Spento:**

- `BLUETOOTH_ENABLE` — mangia flash e RAM, non ci serve.
- `MQTT_ENABLE`, `FTP_ENABLE` — non servono; l'FTP per di più si attiva con
  una combinazione di tasti, che il progetto vieta.
- `HEADPHONE_ADJUST_ENABLE` — spento **per ora**: il jack cuffie è opzionale e
  rimandato a dopo la 1.0. Quando arriverà basta accenderlo, perché ESPuino ha
  già il pin `HP_DETECT` e un tetto di volume separato per le cuffie.
- **Tutte le azioni lunghe e tutte le combinazioni** dei tasti: ogni
  `BUTTON_n_LONG` e ogni `BUTTON_MULTI_nn` è `CMD_NOTHING`. È la regola "niente
  pressione lunga per il bambino", applicata dove conta davvero.

Lingua: **`LANGUAGE IT`** dal 18 ottobre, da quando il task 3 ha aggiunto
`LogMessages_IT.cpp`. (Fino al 25 ottobre questa riga diceva ancora «per ora
EN».)

## Stato della compilazione (17 ottobre, verificato)

Il firmware compila per la nostra scheda: **RAM 14,8 %**, **flash 45,5 %**
della partizione app da 6,25 MB con OTA. Resta molto spazio per i moduli dei
task 2, 6 e 7.

Ci sono volute sette build. Le quattro trappole, tutte di ESPuino o della
piattaforma, nessuna del nostro box:

1. **PlatformIO 6.2.0 non va**: tira dentro tool-scons 4.11 e rompe il link.
   Serve la 6.1.19 su Python 3.12 — vedi `../README.md`.
2. **`platform = espressif32` nell'ambiente S3 di ESPuino** scavalca la
   piattaforma pinnata e fa sparire `managed_components/`: la build muore su
   `https_server.crt not found`. Il nostro ambiente eredita `[env]` e basta.
3. **L'ESP32-S3 non ha il Bluetooth Classic**: la libreria ESP32-A2DP si
   rifiuta di compilare, va esclusa con `lib_ignore` (il Bluetooth lo
   avevamo già spento, ma la libreria sta in `lib_deps`).
4. **PSRAM octal**: `custom_sdkconfig` di pioarduino viene ignorato quando il
   framework è `arduino, espidf`. Serve `sdkconfig.defaults.esp32s3`.

Le ultime tre valgono per chiunque compili ESPuino su un S3, perché la loro
CI prova solo schede ESP32. Restano nel nostro fork: su questo progetto non
si aprono pull request verso progetti altrui.

## Punti aperti, da chiudere alla prima accensione

1. ~~**Pin della microSD.**~~ **Risolto il 18 ottobre.** Si era detto che
   ESPuino usasse i default del core: non è così. Sull'ESP32-S3 i pin di
   SD_MMC passano dalla matrice GPIO e per la variante `esp32s3` il core
   **non ne assegna nessuno**, quindi senza `setPins()` la scheda non si
   monta e basta — non c'era nessun default da adottare. Risolto con tre
   righe in `src/SdCard.cpp` (marcate `[BOX]`) che leggono
   `BOX_SD_CLK/CMD/D0` da `settings-custom.h`: 38/39/40 sono definitivi.
2. **GPIO48 / LED RGB.** Su molte DevKitC-1 è il LED RGB: se c'è, RST del
   PN5180 si sposta.
3. ~~**Risveglio con la carta (LPCD).**~~ **Chiuso il 18 ottobre, ed era
   meno grave di come l'avevamo scritto.** Nell'header dell'IDF, fuori
   dall'ESP32, `ESP_EXT1_WAKEUP_ALL_LOW` è un alias deprecato di
   `ANY_LOW` con lo stesso valore: il risveglio avrebbe funzionato lo stesso,
   l'avviso era solo rumore. Sostituito comunque con una costante scelta in
   base al chip, così la compilazione resta pulita e si legge cosa succede.
   **Resta da provare sul banco** che l'LPCD svegli davvero il box: quello
   dipende dal PN5180 e dai suoi ponticelli, non da questa riga.
4. **Log sulla USB nativa.** `ARDUINO_USB_CDC_ON_BOOT=1` è già
   nell'ambiente: da verificare che i log escano davvero, visto che UART0
   (43/44) la usa il DS3231.

## Valori da tarare col box in mano

- Volume massimo: partire basso e salire a orecchio con l'altoparlante scelto.
- Sleep per inattività: 10 minuti (da confermare).
- Nome host: `babybox-cucina`.
- Offset del partitore batteria: dalla web UI, col multimetro (task 1).
- **Soglie della batteria** (14 dicembre): avviso 3,4 V, critica 3,2 V,
  scala del LED da 3,3 a 4,1 V, per la cella al litio. Al primo avvio
  ESPuino scrive i valori di partenza nella NVS e poi legge solo quelli: la
  Freenove caricata il 13 dicembre ha ancora 3,0 / 2,9 / 2,9-3,3, e vanno
  corretti a mano dalla web UI (Impostazioni → Batteria).

## La v0: ambiente `boxstorie-v0` (13 dicembre 2026)

La v0 gira sulla Freenove ESP32-S3 WROOM CAM (stesso modulo N16R8) con un
RC522, il volume su due tasti e le cuffie. Non è un fork a parte: è un
secondo ambiente PlatformIO che aggiunge `-DBOX_V0`, e i nostri due file
di configurazione cambiano solo dentro i blocchi `#ifdef BOX_V0`. La 1.0
(`boxstorie`) compila come prima.

| | 1.0 | v0 |
| --- | --- | --- |
| Lettore | PN5180, `RFID_READER_TYPE_RUNTIME 3` | RC522, `RFID_READER_TYPE_RUNTIME 1`, RST sul 12 |
| Volume | manopola, `USEROTARY_ENABLE` | due tasti: Btn1 (14) `CMD_VOLUMEDOWN`, Btn3 (15) `CMD_VOLUMEUP` |
| Cuffie | spente | `HEADPHONE_ADJUST_ENABLE` + `DETECT_HP_ON_HIGH`, `HP_DETECT` 16 |
| LED | WS2812 sul 12, alimentato dal 13 | WS2812 singolo sotto il coperchio, dati sul 13, alimentato dal 3,3 V |
| Partitore | 100k / 100k | 98,3k / 100,6k misurate (`rdiv1 = 983`, `rdiv2 = 1006`: conta il rapporto) |
| I2C | 43/44, DS3231 | 41/42, niente collegato (sulla Freenove 43/44 sono la seriale USB) |

Pin completi e note: `hardware/pinout.md`, sezione v0. Le verifiche sui
pin di tutte le versioni sono in `firmware/prove.sh`.

### Al banco: `boxstorie-v0-banco` (14 dicembre)

Per provare audio, cuffie, tasti, batteria e web UI prima di collegare
RC522 e LED: aggiunge `-DBOX_BANCO`. Senza `RFID_READER_TYPE_RUNTIME` tutto
il codice del lettore di ESPuino si spegne (ogni funzione `Rfid_*` e'
dentro quella `#if`), quindi l'avvio non resta fermo a cercare il lettore
e il WiFi parte. Il LED di stato torna quello della scheda, sul 48. Le
storie si fanno partire dalla web UI. Col lettore collegato si torna a
`boxstorie-v0`.

Il 14 dicembre, dopo un caricamento dalla OTG e un riavvio dato dalla OTG,
il box si e' fermato all'avvio (ultimo messaggio: volume massimo) senza
errori sulla UART; riavviato dalla UART e' partito normalmente. Causa non
chiarita: se succede di nuovo, riavviare dalla UART o staccare e
riattaccare il cavo, e annotare se si ripete.

**Dalla web UI al primo avvio:** riproduzione mono per l'altoparlante,
volume massimo per altoparlante e per cuffie.

**PlatformIO, 13 dicembre: serve la 6.1.19, non la 6.2.** La piattaforma
pinnata da ESPuino (pioarduino 55.03.311) vuole SCons 4.8.1, PlatformIO 6.2
vuole SCons 4.11.1: a ogni compilazione l'una cancella il pacchetto
dell'altra, anche a build partita, e la build muore con `No module named
'SCons.Tool.FortranCommon'`. La 6.1.18 invece è troppo vecchia (la
piattaforma chiede almeno la 6.1.19) e, prima di rifiutarsi, disinstalla la
piattaforma, che poi si riscarica da sola. Con la **6.1.19** compilano tutte
e due le versioni.

Il Python va dalla 3.10 alla 3.14 (non la 3.15). La notte del 13 la v0 è
stata compilata con un ambiente a parte (Python 3.14 + `platformio==6.1.19`).
`~/.platformio/penv` è stato ricostruito dalla piattaforma stessa con Python
3.14 e PlatformIO 6.2.1, e il 13 dicembre è stato riportato alla 6.1.19.
Quel penv non ha pip: si usa `uv pip install --python
~/.platformio/penv/bin/python platformio==6.1.19`.

**Caricamento sulla Freenove:** dalla porta **USB UART** (chip seriale WCH,
`/dev/cu.usbmodem…`). I messaggi di ESPuino escono invece dalla **USB OTG**
(`ARDUINO_USB_CDC_ON_BOOT=1`); dalla UART arrivano solo quelli del chip, utili
se si riavvia in loop. La prima volta macOS chiede di consentire l'accessorio.

**Senza lettore l'avvio si blocca.** Se l'RC522 non risponde, ESPuino prova
anche gli altri lettori; la libreria MFRC522 I2C, senza niente sul bus, resta
per sempre in `PCD_Reset()` («PCD Still restarting after SoftReset») e il
WiFi non parte. Con l'RC522 collegato non succede. Da valutare: far
proseguire l'avvio quando il lettore scelto non risponde (modifica al core).
