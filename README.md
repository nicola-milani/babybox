# Box racconta storie open source

Box audio per bambini dai 2 anni, open source e a batteria. Si appoggia nello **scanso sul fronte** una **tessera** (PVC, formato carta di credito, con il tag NFC dentro) — storia o musica, cambia solo il disegno — e il box riproduce dalla microSD. La tessera non resta dentro: ferma e riparte col tasto play/pausa. Le tessere stanno in un portatessere esterno stampato.

**Forma:** box verticale **100 × 40 × 140 mm**, angoli morbidi, tre tasti e una manopola a scatti → [`docs/forma-del-box.md`](docs/forma-del-box.md).

- **Firmware:** fork di [ESPuino](https://github.com/biologist79/ESPuino) (PlatformIO) su ESP32-S3 N16R8, con controllo genitori e italiano.
- **Hardware:** PN5180, MAX98357A, DS3231, cella 18650 sostituibile con ricarica USB-C. Nessuno schermo: lo stato si legge dalla web UI. Costo dei pezzi che finiscono in un box: 65–105 € (il filamento è stato regalato).
- **Gestione:** web UI da browser su `nomebox.local`, nessuna app.
- **Case, cappucci dei tasti e portatessere:** stampati in 3D, sorgenti parametrici nel repository. Le tessere si comprano già fatte, storie e musica allo stesso modo.

**Obiettivo:** versione 1.0 funzionante entro **venerdì 20 novembre 2026** → vedi [PIANO_DI_LAVORO.md](PIANO_DI_LAVORO.md).

**Per partire:** com'è fatto → [`docs/forma-del-box.md`](docs/forma-del-box.md) · cosa comprare → [`hardware/ordine.md`](hardware/ordine.md) · come collegare →
[`hardware/cablaggio.md`](hardware/cablaggio.md) · cosa stampare →
[`modelli-3d/stampa.md`](modelli-3d/stampa.md).

## Struttura

| Cartella | Contenuto |
| --- | --- |
| `docs/` | Specifiche complete, **forma del box** (`forma-del-box.md`), roadmap, decisioni prese; strade esplorate e superate in `docs/varianti/` |
| `tasks/` | Un file per task firmware (1–8), con criteri di accettazione: si passano a Claude Code uno alla volta |
| `firmware/` | Istruzioni per il fork di ESPuino e le nostre configurazioni/moduli |
| `hardware/` | Lista d'ordine (`ordine.md`), componenti (`bom.csv`), pinout, schema di cablaggio |
| `modelli-3d/` | Case, cappucci, portatessere: sorgenti OpenSCAD parametrici + STL, istruzioni di stampa |
| `audio/` | Regole di registrazione, suoni di sistema, storie (gli MP3 non vanno su git) |
| `test/` | Checklist di verifica per milestone e test d'uso |

## Documento di progetto

La versione "viva" delle specifiche è il documento *Box racconta storie open source — Progetto*. I file in `docs/` ne sono una copia per lavorare offline e con Claude Code: se cambi qualcosa di sostanziale, aggiorna entrambi.

## Licenze

- **Firmware, script e documentazione:** GPL-3.0 (`LICENSE`), come ESPuino da cui deriva il firmware.
- **Modelli 3D:** CC BY-SA 4.0 (`modelli-3d/LICENSE`).
- **Registrazioni audio:** non stanno qui, sono di chi le ha fatte.

Dettagli e motivazioni in [LICENSE-note.md](LICENSE-note.md).
