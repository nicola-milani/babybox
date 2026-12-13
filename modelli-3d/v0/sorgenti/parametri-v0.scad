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
// arcade EG Starts da 24 mm, che arrivavano l'11.
// Misurati il 12 dicembre col calibro: filetto 12, testa 15, dado 19 ai
// vertici, 7 mm dal sotto della testa alla fine del corpo, circa 6,5 mm
// di filetto. Parete (2,4) + rondella spaccata (1,5) + dado (~2) fanno
// 5,9: ci sta, la parete resta piena. Se il dado morde poco, si toglie
// la rondella e si mette una goccia di colla sul dado.
ARC_FORO      = 12.0;  // filetto da 12
ARC_FLANGIA   = 15;    // diametro della testa a vista
ARC_PANNELLO  = PARETE;// nessun assottigliamento: il filetto basta
ARC_DADO      = 19;    // dado esagonale, da spigolo a spigolo
ARC_SVASO_D   = 0;
ARC_PROF      = 7 - ARC_PANNELLO + 1;  // ingombro dietro la parete, fili esclusi
ARC_PUNTA     = 0.8;   // quanto la punta della goccia sporge dal cerchio:
                       // deve restare sotto la testa del tasto (15 > 12,25 + 1,6)

// Posizioni sul fronte: X dal centro, Z dal fondo.
// Fila alta: indietro, play/pausa, avanti. Fila bassa: volume - e +,
// ai lati dell'altoparlante.
ARC_FILA_ALTA_Z  = 76;
ARC_FILA_ALTA_X  = [-38, 0, 38];
ARC_FILA_BASSA_Z = 36;
ARC_FILA_BASSA_X = [-43, 43];

// ---------- Altoparlante ----------
// Tyenaza 4 ohm 3 W (B098TN7115), misurato il 12 dicembre: 38 mm di
// diametro, circa 16 mm d'altezza col magnete (difficile da misurare:
// meglio la sede un po' piu' profonda).
ALT_D        = 38;
ALT_ALT      = 16;
ALT_Z        = 36;    // centro, alla quota della fila bassa
ALT_TUBO_OD  = ALT_D + 12;
ALT_CAMERA_SEDE = ALT_D + 6.4;
// Il tubo deve contenere l'altoparlante (ALT_ALT + 1, la sede) e dietro
// i 5 mm dell'innesto della camera chiusa: col tubo da 12 del cubo
// l'innesto non avrebbe dove entrare.
ALT_TUBO_LUNG = ALT_ALT + 1 + 5;

// ---------- Niente LED di stato nella v0 ----------
CON_LED      = false;

// ---------- Fondo a incastro, niente viti ----------
// Deciso l'11 dicembre: le viti non si comprano. Il fondo ha quattro
// alette a scatto che si agganciano in una gola ricavata nei rinforzi
// della scocca. Il dente ha la faccia di ritegno a 45 gradi: a mano
// il fondo non si tira (non c'e' niente da afferrare), con un
// cacciavite piatto nella tacca accanto all'aletta si sgancia.
// Dentro c'e' la cella al litio: un bimbo non deve poterlo aprire.
AGG_LARGO    = 12;    // larghezza di un'aletta
AGG_SP       = 1.6;   // spessore del braccio (4 linee)
AGG_LUNG     = 11;    // dalla piastra alla punta: piu' lungo, piu' flessibile
AGG_DENTE    = 1.2;   // sporgenza del dente
AGG_INVITO   = 2.0;   // altezza della rampa d'invito, in cima
AGG_PIATTO   = 0.6;   // tratto verticale del dente
AGG_RINFORZO = 1.8;   // rinforzo della parete in cui si scava la gola
AGG_LEVA_X   = 10;    // tacca per il cacciavite, sotto il fondo
AGG_LEVA_H   = 1.2;
// [angolo del lato, posizione lungo il lato]. Angolo 0 = destra (+X),
// 90 = retro (+Y), 180 = sinistra, 270 = fronte. La posizione e' lungo
// +Y ruotato: sul retro -24 vuol dire X = +24, sul fronte 24 e' X = +24.
// Fronte e retro stanno a X = +24 per scansare il tubo dell'altoparlante,
// l'interruttore e la porticina USB.
AGGANCI      = [[0, 0], [180, 0], [270, 24], [90, -24]];

// ---------- Batteria: cella nuda nel portabatteria di Omega ----------
BATT_TIPO    = "portabatteria";
BATT_X       = 24;    // centro del portabatteria, lato destro
BATT_Y       = 12;    // spostato verso il retro: davanti ci sono i tasti
BATT_HOLDER_X = 21;   // rimisurato il 13 dicembre, leggendo dallo 0 del nonio:
BATT_HOLDER_Y = 75.5; // 21 x 75,5, alto 19 (il 12 dicembre era letto dal bordo
                      // del cursore, 2 mm in meno). Il tetto e' a ~22 dal piano
BATT_GUIDA_H  = 4;    // altezza delle sponde che lo tengono in posizione

// ---------- Interruttore generale (Omega, 6 piedini, alette a vite) ----------
// Misurato il 12 dicembre: levetta 1 x 3 che sporge 3,5 dalla faccia,
// corsa di circa 1 mm, fori delle alette a 18 mm. Viti non ce ne sono:
// si incolla con la colla a caldo, i fori fanno da presa per la colla.
// La levetta e' piu' lunga dello spessore del fondo (3): l'interruttore
// sta su due rialzi sotto le alette, cosi' la punta resta 0,3 mm dentro
// l'incasso e il box non ci appoggia sopra. Dall'incasso se ne vede
// 1,3 mm: si sposta con l'unghia, un bambino no.
SW_VITI      = 18;
SW_LEVA      = 3.5;
SW_RIALZO    = SW_LEVA - FONDO_SP + 0.3;   // 0,8
// Fessura per la levetta: non si sa se scorre per il lungo o per il
// largo, la fessura va bene in tutti e due i versi (1 + corsa + gioco,
// 3 + corsa + gioco).
SW_FORO_X    = 3.4;
SW_FORO_Y    = 4.8;

// ---------- Modulo di ricarica TP4056 USB-C ----------
// La presa sta dietro la porticina scorrevole del retro (USB_X, USB_Z
// di parametri.scad). Il modulo si appoggia su una torretta del fondo
// che lo porta alla quota giusta.
// Misurato il 12 dicembre (ARCELI B0D46FNYYN, con protezione):
// basetta 15 x 25, USB-C alta 3 sopra la basetta, sborda di ~1 mm.
TP_X         = 15;
TP_Y         = 25;
TP_PCB_SP    = 1.6;
TP_USB_H     = 3;
TP_USB_SPORGE = 1;    // quanto la presa sborda oltre il bordo della basetta
TP_BORDO     = 1.6;   // sponde della sede
TP_SOTTO_Z   = USB_Z - TP_USB_H/2 - TP_PCB_SP;  // faccia inferiore della basetta

// Il retro, dietro la porticina, e' spesso PARETE + PAD_SPORT_SP = 5,8.
// La spina si ferma col corpo di plastica dietro la porticina, in fondo
// alla gola (SPORT_PROF_GOLA), e il suo metallo e' lungo ~6,6: la presa
// deve stare a ridosso della gola, non sulla faccia interna. Il bordo
// della basetta entra quindi in un incasso del rinforzo, profondo quanto
// serve a lasciare 0,3 mm fra la presa e la gola.
PAD_SPORT_SP = 3.4;
TP_INCASSO   = PARETE + PAD_SPORT_SP - SPORT_PROF_GOLA - 0.3 - TP_USB_SPORGE;  // 1,5
