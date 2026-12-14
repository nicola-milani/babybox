// Verifica dei pin di settings-custom.h, per la 1.0 e per la v0.
//
// Si compila due volte da prove.sh: senza e con -DBOX_V0. Se un pin e'
// usato due volte, cade fra quelli da evitare o non sa fare il suo
// mestiere (risveglio, ADC), la compilazione si ferma con un messaggio
// che dice quale.

#include <cstdio>

// settings-custom.h include Arduino.h e usa adc_attenuation_t: qui basta
// una finta (vedi prove/arduino-finto/Arduino.h).
#define RFID_READER_TYPE_RUNTIME 1
#define MEASURE_BATTERY_VOLTAGE
#define I2C_2_ENABLE
#include "settings-custom.h"

constexpr int NESSUNO = 99;

constexpr int usati[] = {
	BOX_SD_CLK, BOX_SD_CMD, BOX_SD_D0,
	RFID_CS, RFID_MOSI, RFID_MISO, RFID_SCK, RST_PIN,
#ifndef BOX_V0
	RFID_BUSY, RFID_RST, RFID_IRQ,
	ROTARYENCODER_CLK, ROTARYENCODER_DT,
	BOX_LED_PWR,
#else
	HP_DETECT,
#endif
	I2S_DOUT, I2S_BCLK, I2S_LRC, GPIO_PA_EN,
	PAUSEPLAY_BUTTON, NEXT_BUTTON, PREVIOUS_BUTTON, ROTARYENCODER_BUTTON, BUTTON_4, BUTTON_5,
	ext_IIC_DATA, ext_IIC_CLK,
	VOLTAGE_READ_PIN, LED_PIN,
};
constexpr int quanti = sizeof(usati) / sizeof(usati[0]);

constexpr bool tutti_diversi() {
	for (int i = 0; i < quanti; i++)
		for (int j = i + 1; j < quanti; j++)
			if (usati[i] != NESSUNO && usati[i] == usati[j]) return false;
	return true;
}

// 33-37: PSRAM octal della N16R8. 19-20: USB nativa. 3, 45, 46: strapping.
// Lo 0 e' strapping ma e' il tasto BOOT: lo usiamo apposta come genitori.
constexpr bool da_evitare(int p) {
	return (p >= 33 && p <= 37) || p == 19 || p == 20 || p == 3 || p == 45 || p == 46;
}
constexpr bool nessuno_da_evitare() {
	for (int i = 0; i < quanti; i++)
		if (da_evitare(usati[i])) return false;
	return true;
}

static_assert(tutti_diversi(), "due funzioni sullo stesso GPIO");
static_assert(nessuno_da_evitare(), "un GPIO fra 33-37, 19-20, 3, 45, 46");
static_assert(BUTTON_5 == 0, "lo 0 e' riservato al tasto genitori");
static_assert(WAKEUP_BUTTON >= 0 && WAKEUP_BUTTON <= 21, "il tasto che sveglia deve stare su un GPIO RTC (0-21)");
static_assert(VOLTAGE_READ_PIN >= 1 && VOLTAGE_READ_PIN <= 10, "la batteria va letta sull'ADC1 (GPIO 1-10): l'ADC2 si spegne col WiFi");

#ifdef BOX_V0
// Freenove ESP32-S3 WROOM CAM: il 48 e' il suo LED WS2812, il 2 il LED blu,
// 38-40 la sua microSD. Niente encoder: il volume e' su due tasti.
#ifdef BOX_BANCO
static_assert(LED_PIN == 48, "al banco il LED di stato e' quello della Freenove, sul 48");
#else
static_assert(LED_PIN == 13, "nella v0 il LED di stato e' il WS2812 sotto il coperchio, sul 13");
#endif
static_assert(RST_PIN != 48 && RST_PIN != 2 && RST_PIN != NESSUNO, "RST dell'RC522 su un pin libero, non sui LED");
static_assert(BOX_SD_CMD == 38 && BOX_SD_CLK == 39 && BOX_SD_D0 == 40, "la microSD della Freenove e' cablata su 38/39/40");
static_assert(PREVIOUS_BUTTON != NESSUNO && ROTARYENCODER_BUTTON != NESSUNO, "volume - e + sono due tasti");
static_assert(HP_DETECT >= 0 && HP_DETECT <= 21, "rilevamento cuffie su un pin normale");
static_assert(rdiv1 == 983 && rdiv2 == 1006, "il partitore della v0 usa le resistenze misurate: 98,3 verso la cella, 100,6 verso massa");
#endif

int main() {
#if defined(BOX_BANCO)
	std::printf("pin della v0 al banco: %d funzioni, nessun conflitto\n", quanti);
#elif defined(BOX_V0)
	std::printf("pin della v0: %d funzioni, nessun conflitto\n", quanti);
#else
	std::printf("pin della 1.0: %d funzioni, nessun conflitto\n", quanti);
#endif
	return 0;
}
