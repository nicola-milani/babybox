// ============================================================
// parametri-v0.scad — le misure della versione 0 (dicembre 2026)
// ------------------------------------------------------------
// La v0 riusa il case a cubo del 18 ottobre (130 x 130 x 100),
// che era nato proprio per tasti arcade e tessera appoggiata
// sopra. Questo file si include DOPO libreria.scad: in OpenSCAD
// vale l'ultima assegnazione, quindi qui si cambia solo cio' che
// la v0 fa diversamente. Tutto il resto viene da
// ../../sorgenti/parametri.scad.
//
// Le misure [VERIFICARE] si prendono col calibro sui pezzi
// arrivati, PRIMA di stampare la scocca (10-14 ore).
// Vedi docs/v0-tonuino.md.
// ============================================================

// ---------- Tasti da 12 mm sul fronte ----------
// GTIWUNG, 12 pezzi in 6 colori, fili gia' saldati: corpo filettato
// che si stringe col dado da dietro. Presi il 5 dicembre al posto degli
// arcade EG Starts da 24 mm, che arrivavano l'11. Col dado lo spessore
// della parete conta poco: niente assottigliamento attorno al foro.
ARC_FORO      = 12.0;  // foro del pannello [VERIFICARE: filetto M12, foro da 12 a 12,5]
ARC_FLANGIA   = 15;    // diametro della testa a vista [VERIFICARE]
ARC_PANNELLO  = PARETE;// nessun assottigliamento
ARC_SVASO_D   = 0;
ARC_DADO      = 18;    // ingombro del dado ai vertici, dentro il box [VERIFICARE]
ARC_PROF      = 22;    // ingombro dietro il pannello, fili esclusi [VERIFICARE]
ARC_PUNTA     = 0.8;   // quanto la punta della goccia sporge dal cerchio:
                       // deve restare sotto la testa del tasto

// Posizioni sul fronte: X dal centro, Z dal fondo.
// Fila alta: indietro, play/pausa, avanti. Fila bassa: volume - e +,
// ai lati dell'altoparlante.
ARC_FILA_ALTA_Z  = 76;
ARC_FILA_ALTA_X  = [-38, 0, 38];
ARC_FILA_BASSA_Z = 36;
ARC_FILA_BASSA_X = [-43, 43];

// ---------- Altoparlante ----------
// Quello tondo del kit DFPlayer (KeeYees B07X2CZZDJ, 2 W 8 ohm).
// Va anche per la prova di ESPuino col MAX98357A.
ALT_D        = 40;    // diametro esterno [VERIFICARE: potrebbe essere 28 o 36]
ALT_ALT      = 6;     // altezza col magnete [VERIFICARE]
ALT_Z        = 36;    // centro, alla quota della fila bassa
ALT_TUBO_OD  = ALT_D + 12;
ALT_CAMERA_SEDE = ALT_D + 6.4;

// ---------- Niente LED di stato nella v0 ----------
CON_LED      = false;

// ---------- Viti: autofilettanti, niente inserti a caldo ----------
// Gli inserti M2,5 non sono nell'ordine della v0. Il pilastrino ha un
// preforo da autofilettante lungo quasi quanto il pilastrino.
INSERTO_D    = AUTOFIL_D;  // 2,1
INSERTO_H    = 10;
V0_VITE      = "autofilettante 2,5 x 10 per plastica, testa svasata";

// ---------- Batteria: cella nuda nel portabatteria di Omega ----------
BATT_TIPO    = "portabatteria";
BATT_X       = 24;    // centro del portabatteria, lato destro
BATT_Y       = 12;    // spostato verso il retro: davanti ci sono i tasti
BATT_HOLDER_X = 24;   // [VERIFICARE sul portabatteria Omega BH-C-18650-1]
BATT_HOLDER_Y = 78;   // [VERIFICARE]
BATT_GUIDA_H  = 4;    // altezza delle sponde che lo tengono in posizione

// ---------- Modulo di ricarica TP4056 USB-C ----------
// La presa sta dietro la porticina scorrevole del retro (USB_X, USB_Z
// di parametri.scad). Il modulo si appoggia su una torretta del fondo
// che lo porta alla quota giusta.
TP_X         = 17.5;  // larghezza della basetta [VERIFICARE: ARCELI B0D46FNYYN]
TP_Y         = 28;    // lunghezza [VERIFICARE]
TP_PCB_SP    = 1.6;
TP_USB_H     = 3.3;   // altezza del connettore USB-C sopra la basetta [VERIFICARE]
TP_BORDO     = 1.6;   // sponde della sede
