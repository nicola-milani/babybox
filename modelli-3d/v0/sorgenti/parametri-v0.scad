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
// Filetto 12 e circa 6,5 mm di filetto (letti dalla foto del calibro).
// Rimisurati il 13 dicembre dallo 0 del nonio: testa 17,5, dado 16 ai
// vertici, 10 mm dal sotto della testa alla fine del corpo. Parete (2,4) + rondella spaccata (1,5) + dado (~2) fanno
// 5,9: ci sta, la parete resta piena. Se il dado morde poco, si toglie
// la rondella e si mette una goccia di colla sul dado.
ARC_FORO      = 12.0;  // filetto da 12
ARC_FLANGIA   = 17.5;  // diametro della testa a vista
ARC_PANNELLO  = PARETE;// nessun assottigliamento: il filetto basta
ARC_DADO      = 16;    // dado esagonale, da spigolo a spigolo
ARC_SVASO_D   = 0;
ARC_PROF      = 10 - ARC_PANNELLO + 1;  // ingombro dietro la parete, fili esclusi
ARC_PUNTA     = 0.8;   // quanto la punta della goccia sporge dal cerchio:
                       // deve restare sotto la testa del tasto (17,5 > 12,25 + 1,6)

// Posizioni sul fronte: X dal centro, Z dal fondo.
// Fila alta: indietro, play/pausa, avanti. Fila bassa: volume - e +,
// ai lati dell'altoparlante.
ARC_FILA_ALTA_Z  = 76;
ARC_FILA_ALTA_X  = [-38, 0, 38];
ARC_FILA_BASSA_Z = 36;
ARC_FILA_BASSA_X = [-43, 43];

// Funzione e colore di ogni tasto, nello stesso ordine: fila alta da
// sinistra, poi fila bassa. I GTIWUNG arrivano in coppie di colore
// (rosso, verde, blu, giallo, bianco): le coppie vanno alle funzioni che
// stanno insieme, il verde da solo al play. Rosso e bianco di scorta.
TASTI_FUNZIONE = ["da_capo", "play", "avanti", "meno", "piu"];
TASTI_COLORE   = ["giallo", "verde", "giallo", "blu", "blu"];

// Simboli incisi sopra ogni tasto, sulla faccia del fronte. Si sentono al
// tatto e si possono ripassare col pennarello indelebile.
SIMB_ALTO    = 8;     // altezza del simbolo
SIMB_PROF    = 0.6;   // profondita' dell'incisione (la parete e' 2,4)
SIMB_SOPRA   = 14.5;  // dal centro del tasto al centro del simbolo

// ---------- Altoparlante ----------
// Tyenaza 4 ohm 3 W (B098TN7115), rimisurato il 13 dicembre dallo 0 del
// nonio: 40 mm di diametro, 19 mm d'altezza col magnete.
ALT_D        = 40;
ALT_ALT      = 19;
ALT_Z        = 36;    // centro, alla quota della fila bassa
ALT_TUBO_OD  = ALT_D + 12;
ALT_CAMERA_SEDE = ALT_D + 6.4;
// Il tubo deve contenere l'altoparlante (ALT_ALT + 1, la sede) e dietro
// i 5 mm dell'innesto della camera chiusa: col tubo da 12 del cubo
// l'innesto non avrebbe dove entrare.
ALT_TUBO_LUNG = ALT_ALT + 1 + 5;

// ---------- LED di stato: un WS2812 sotto il coperchio ----------
// Il LED della v0 non e' quello del cubo (CON_LED, sul fronte, che ora
// ha tasti e simboli): e' un WS2812 singolo su basetta tonda, in una
// tasca sotto il coperchio davanti al vassoio. Sopra restano 0,8 mm di
// plastica, che diffonde la luce: nessun foro. Si vede dall'alto e un
// po' dal davanti.
CON_LED      = false;
LEDV0_X      = 0;
LEDV0_Y      = -46;
LEDV0_D      = 10;     // basetta del WS2812 [VERIFICARE quando c'e']
LEDV0_ALT    = 3.2;    // basetta + LED 5050
LEDV0_FINESTRA = 0.8;

// LED di carica del TP4056: due SMD sul lato lungo verso +X, a 7-15 mm
// dalla presa, rivolti in alto. Un forellino nel retro alla loro altezza,
// accanto alla presa, li vede di taglio: se ne accende uno alla volta
// (rosso in carica, blu carica). Con la porticina aperta resta scoperto.
LEDC_X       = USB_X + 8.5;
LEDC_D       = 3;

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
// Rimisurato il 13 dicembre dallo 0 del nonio: levetta 4 x 5,5 che
// sporge 6 dalla faccia, corsa 3, fori delle alette a 20 mm. Viti non
// ce ne sono: si incolla con la colla a caldo, i fori fanno da presa.
// La levetta e' piu' lunga dello spessore del fondo (3): l'interruttore
// sta su due rialzi sotto le alette, cosi' la punta resta 0,3 mm dentro
// l'incasso e il box non ci appoggia sopra. Dall'incasso se ne vede
// 1,3 mm: si sposta con l'unghia, un bambino no.
SW_VITI      = 20;
SW_LEVA      = 6;
SW_RIALZO    = SW_LEVA - FONDO_SP + 0.3;   // 3,3
// Fessura per la levetta, che scorre lungo la linea dei fori (X). Non si
// sa quale dei due lati della levetta stia lungo la corsa: la fessura e'
// fatta per il lato lungo in tutti e due i versi, con 0,4 di gioco per
// parte. Sotto il fondo non si vede. Numeri scritti per esteso: SW_FORO_*
// esiste gia' in parametri.scad, e in OpenSCAD la riassegnazione prende
// il posto della prima, dove le misure della levetta non ci sono ancora.
SW_FORO_X    = 5.5 + 3 + 0.8;   // lato lungo + corsa + gioco = 9,3
SW_FORO_Y    = 5.5 + 0.8;       // 6,3

// ---------- Modulo di ricarica TP4056 USB-C ----------
// La presa sta dietro la porticina scorrevole del retro (USB_X, USB_Z
// di parametri.scad). Il modulo si appoggia su una torretta del fondo
// che lo porta alla quota giusta.
// Rimisurato il 13 dicembre dallo 0 del nonio (ARCELI B0D46FNYYN, con
// protezione): basetta 17 x 27, USB-C alta 3,5 sopra la basetta, sborda
// di ~1 mm.
TP_X         = 17;
TP_Y         = 27;
TP_PCB_SP    = 1.6;
TP_USB_H     = 3.5;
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

// ============================================================
// Alloggi dei componenti (13 dicembre). Ogni pezzo ha il suo posto:
// sul fondo l'alimentazione e la millefori, sotto il piatto l'RC522,
// sul retro il jack. Le misure segnate [VERIFICARE] sono quelle
// tipiche del modulo, non ancora prese col calibro.
// ============================================================

// ---------- Millefori, sollevata sopra il TP4056 ----------
// Sta sul fondo, cosi' aprendo il box l'elettronica viene via tutta
// insieme. Quattro colonnine la tengono sopra la torretta del TP4056 e
// davanti alla camera dell'altoparlante (che finisce a y = -29,6).
MB_X        = 51.5;   // misurata il 15 dicembre
MB_Y        = 70.5;
MB_SP       = 1.6;
MB_FORO_D   = 3.0;    // fori agli angoli, misurati il 15 dicembre
MB_PERNO_D  = 2.4;    // perni delle colonnine: 0,3 mm di gioco per lato
// Fori d'angolo, centro dal bordo [x, y]: dal bordo misurato al bordo del
// foro, piu' il raggio. Davanti = lato della riga 01, sinistra = colonna R
// (lettere come stampate sulla basetta: R a sinistra, A a destra).
// Davanti 2 mm, dietro 1,2; a sinistra 2, a destra 2,25: misurato 3, ma
// sulla piastrina di prova i perni di destra andavano spostati di 0,5-1 mm
// verso il bordo (15 dicembre).
function mb_foro_bordo(sx, sy) = [(sx < 0 ? 2 : 2.25) + MB_FORO_D/2, (sy < 0 ? 2 : 1.2) + MB_FORO_D/2];
function mb_foro(sx, sy) = [MB_CX + sx * (MB_X/2 - mb_foro_bordo(sx, sy)[0]),
                            MB_CY + sy * (MB_Y/2 - mb_foro_bordo(sx, sy)[1])];
MB_CX       = -33;    // centro della basetta
MB_CY       = 9;
MB_Z        = 24;     // faccia inferiore: sopra presa e fili del TP4056 (19,8)
MB_COL_D    = 6;
// La griglia dei fori: 18 colonne (A-R, da sinistra) per 24 righe (1-24,
// dal fronte al retro), passo 2,54, centrata sulla basetta. Sono le
// stesse coordinate dello schema «La millefori, foro per foro».
// Primo foro (R01, davanti a sinistra) misurato il 15 dicembre: 3,5 mm dal lato lungo e 6 dal
// lato corto. 18 x 24 fori, confermati: dall'altra parte 4,8 e 6,1 mm.
// Lato delle scritte sopra. Le funzioni contano le colonne da sinistra:
// colonna 1 = R stampata, colonna 18 = A.
MB_PASSO    = 2.54;
MB_PRIMO_X  = 3.5;
MB_PRIMO_Y  = 6;
function mb_x(colonna) = MB_CX - MB_X/2 + MB_PRIMO_X + (colonna - 1) * MB_PASSO;
function mb_y(riga)    = MB_CY - MB_Y/2 + MB_PRIMO_Y + (riga - 1) * MB_PASSO;

// ---------- Moduli sulla millefori ----------
// Freenove su due file di connettori femmina (si sfila); MAX98357 e
// PCM5102A coi loro pin saldati nella millefori.
FN_X        = 28;     // Freenove ESP32-S3 WROOM CAM, misurata
FN_Y        = 57;     // 51 di basetta + le prese USB-C che sbordano
FN_PCB_Y    = 51;
FN_ALT      = 4.5;    // basetta + modulo con lo schermo [VERIFICARE]
FN_FEMMINE  = 8.5;    // altezza dei connettori femmina
MAX_X       = 17.8;   // [VERIFICARE]
MAX_Y       = 19.3;
PCM_X       = 18.5;   // [VERIFICARE]
PCM_Y       = 32;
PIN_PLASTICA = 2.5;   // la plastica nera dei pin, sotto i moduli
DUPONT_H    = 14;     // il connettore di un cavetto Dupont infilato su un pin

// ---------- Orologio DS3231 (con AT24C32 e pila LIR2032), sul fondo ----------
// Ordinato il 14 dicembre, misure tipiche del modulo ZS-042 [VERIFICARE
// all'arrivo]. A destra del portabatteria, pila sotto: la basetta poggia
// su quattro piedini d'angolo e la pila resta libera. Pin a squadra verso
// il retro, coi cavetti Dupont fino alla millefori (SDA R7 = 41, SCL R6
// = 42, VCC H1 = 3V3, GND alla linea).
DS_W        = 22;     // lungo X
DS_L        = 38;     // lungo Y
DS_SP       = 1.6;
DS_ALZO     = 7;      // sotto la basetta: la pila col suo portapila
DS_PILA_D   = 20;
DS_PILA_H   = 5.5;
DS_CX       = 49.5;
DS_CY       = -26.5;  // davanti all'aggancio di destra (y da -6 a 6)

// ---------- Elevatore MT3608, accanto all'interruttore ----------
// Davanti a sinistra, subito dietro l'interruttore, **in verticale**
// come sul fondo vero (15 dicembre): VIN verso l'interruttore, VOUT
// verso il retro e la millefori; + a destra, - a sinistra. Il trimmer
// resta raggiungibile dall'alto. MT_X e' la lunghezza, lungo Y.
MT_X        = 37;     // [VERIFICARE]
MT_Y        = 17;
MT_ALT      = 11;     // basetta + trimmer blu [VERIFICARE]
MT_CX       = -41;    // a destra della colonnina davanti a sinistra
MT_CY       = -27.5;  // dietro l'interruttore
MT_SPONDA_H = 3;

// ---------- RC522 sotto il piatto della tessera ----------
// Incollato col retro contro il piatto (biadesivo spesso 1 mm: copre le
// saldature dei pin), pin verso il basso. L'antenna sta nei 40 mm dal
// lato opposto ai pin: il lettore e' spostato perche' l'antenna stia
// sotto il centro della tessera.
RC_X        = 60;     // [VERIFICARE]
RC_Y        = 39.5;
RC_SP       = 1.6;
RC_SPOSTA_X = -10;    // centro del modulo rispetto al centro del piatto
RC_GUIDA_H  = 2.5;    // altezza delle guide sotto il piatto

// ---------- Jack delle cuffie PJ-392, sul retro a destra ----------
// Lontano dalla porticina USB e sopra il portabatteria. Il corpo entra
// da sotto in una tasca attaccata al retro, piedini in giu'; il filetto
// passa dal foro e il dado lo stringe da fuori.
// Misure del 14 dicembre: corpo 14 x 11,5 x 6, filetto da 6 lungo 3,
// dado da 1, cinque piedini da 3 sulla faccia da 14 x 11,5.
// Il filetto e' corto: parete + dado devono stare nei suoi 3 mm, quindi
// la parete dietro il jack scende a JK_PARETE con un incasso dall'interno.
JK_X        = 46;     // centro sul retro
JK_Z        = 16;     // asse del filetto, a meta' dell'altezza del corpo [VERIFICARE]
JK_L        = 14;     // lungo l'asse della spina
JK_W        = 11.5;
JK_H        = 6;
JK_PIEDINI  = 3;
JK_FILETTO_D = 6;
JK_FILETTO_L = 3;
JK_DADO_SP  = 1;
JK_PARETE   = 1.6;    // 1,6 + dado 1 = 2,6 nei 3 del filetto
JK_FORO_D   = JK_FILETTO_D + 0.4;
JK_FACCIA_Y = BOX_Y/2 - JK_PARETE;   // dove appoggia la faccia del corpo
