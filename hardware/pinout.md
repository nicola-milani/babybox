# Assegnazione dei pin — ESP32-S3 DevKitC-1 N16R8

Da confermare sulla breadboard.

**Pin da evitare su questa scheda:** 33–37 (con la PSRAM **octal** della N16R8
il chip li usa tutti e cinque, non solo 35–37 come si legge in giro), 3, 45, 46
(strapping), 19–20 (USB nativa). GPIO0 è strapping ma è il tasto BOOT, e lo
usiamo apposta come tasto genitori.

**Margine:** togliendo il display erano tornati liberi sei GPIO (12–17); due
sono andati al LED di stato. Il 25 ottobre il cursore a slitta è diventato una
manopola a scatti, che ha preso 14 e 15 e ha restituito 2 e 42. Restano quindi
**2, 16 e 42**: uno dei tre diventa `HP_DETECT` se un domani arriva il jack
cuffie, gli altri due sono margine.

| Periferica | Segnale | GPIO | Note |
| --- | --- | --- | --- |
| MAX98357A | BCLK | 4 | |
| MAX98357A | LRC | 5 | |
| MAX98357A | DIN | 6 | |
| MAX98357A | SD (shutdown) | 18 | Basso = amplificatore spento |
| PN5180 | SCK | 8 | Bus SPI dedicato al lettore |
| PN5180 | MOSI | 9 | |
| PN5180 | MISO | 10 | |
| PN5180 | NSS | 11 | |
| PN5180 | BUSY | 41 | |
| PN5180 | RST | 48 | Su alcune DevKitC-1 è il LED RGB: verificare |
| PN5180 | IRQ | 1 | **Serve all'LPCD**: è il pin che sveglia il box quando appoggi la statuina. Deve essere un GPIO RTC (0–21) |
| LED di stato | Dati (WS2812) | 12 | Dietro la finestrella sul fronte |
| LED di stato | Alimentazione | 13 | Alto solo da svegli: un WS2812 assorbe ~1 mA anche spento |
| Liberi | — | 2, 16, 42 | 2 e 42 erano del cursore a slitta, tolto il 25 ottobre; 16 era del display |
| microSD | CLK | 39 | SD_MMC 1 bit, impostati con `setPins()` (vedi nota) |
| microSD | CMD | 38 | |
| microSD | D0 | 40 | |
| DS3231 | SDA | 43 | Pin UART0: i log passano dalla USB nativa |
| DS3231 | SCL | 44 | |
| Manopola volume | A (CLK) | 14 | Encoder EC11 **con scatti**; ESPuino lo legge nativamente |
| Manopola volume | B (DT) | 15 | La pressione dell'encoder **non si collega**: play/pausa ha un tasto suo |
| Tasto play/pausa | — | 21 | Pin RTC: è **il tasto che risveglia il box**; pull-up interno |
| Tasto «il prossimo» | — | 47 | Pull-up interno; non è un pin RTC, non sveglia (va bene) |
| Tasto «da capo» | — | 17 | Pull-up interno |
| Tasto genitori | — | 0 | In parallelo al tasto BOOT |
| Batteria | ADC | 7 | Partitore 100 kΩ / 100 kΩ + 100 nF |


## I pin della microSD: risolto il 18 ottobre

Non erano provvisori per scelta, ma per un problema vero: ESPuino chiama
`SD_MMC.begin()` senza `setPins()`, e sull'ESP32-S3 i pin di SD_MMC passano
dalla matrice GPIO — il core Arduino, per la variante `esp32s3`, **non ne
assegna nessuno**. Non c'erano default da adottare: senza `setPins()` la
scheda non si monta, qualunque GPIO si scelga.

Risolto con tre righe nel fork (`SdCard.cpp`, marcate `[BOX]`) che leggono
`BOX_SD_CLK/CMD/D0` dal file dei pin. 38/39/40 sono quindi definitivi, e si
cambiano da `firmware/config/settings-custom.h` come tutti gli altri.

## Verifiche sulla breadboard (spuntare quando confermato)

- [ ] GPIO48 libero (nessun LED RGB collegato) oppure spostare RST del PN5180 su GPIO16
- [ ] **Verificare anche GPIO38**: su alcune revisioni della DevKitC-1 il LED RGB sta lì, e 38 è il CMD della microSD
- [ ] SD_MMC su 38/39/40 funziona con la PSRAM octal (i pin ora sono dichiarati nel firmware)
- [ ] Log su USB nativa con UART0 occupata dal DS3231
- [ ] Partitore batteria: lettura tarata con multimetro
- [ ] Modulo microSD a 3,3 V nativo (quelli con AMS1117 + 74LVC125 non vanno)
- [ ] Regolatore 3,3 V da almeno 500 mA e bassa caduta (ME6211 / AP2112K)
- [ ] Manopola: verso di rotazione e numero di scatti coerenti col volume
- [ ] Cappucci stampati sui 12 × 12: corsa e forza provate con una mano piccola

Collegamento per collegamento e insidie note: [`cablaggio.md`](cablaggio.md).
