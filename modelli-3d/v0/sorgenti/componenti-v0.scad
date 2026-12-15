// ============================================================
// componenti-v0.scad — i componenti al loro posto, per il visore
// ------------------------------------------------------------
// Non si stampa. Sagome semplificate dei componenti, nelle stesse
// coordinate di scocca e fondo, per vedere e controllare dove sta
// ogni cosa e se si toccano. Le misure vengono da parametri-v0.scad;
// le sagome dei componenti non misurati (interruttore, chip, prese)
// sono indicative.
//
// openscad -D 'parte="mt3608"' -o mt3608.stl componenti-v0.scad
// esporta un pezzo solo; senza -D li mette tutti.
// ============================================================
include <../../sorgenti/libreria.scad>
include <parametri-v0.scad>

parte = "tutti";

PEZZI = ["batteria", "tp4056", "interruttore", "mt3608", "millefori",
         "freenove", "max98357", "pcm5102a", "rc522", "altoparlante",
         "tasti_verde", "tasti_giallo", "tasti_blu", "tasto_genitori", "jack", "tessera",
         "led_stato", "ds3231", "partitore"];

for (p = PEZZI) if (parte == "tutti" || parte == p) componente(p);

module componente(p) {
    if (p == "batteria") batteria();
    else if (p == "tp4056") tp4056();
    else if (p == "interruttore") interruttore();
    else if (p == "mt3608") mt3608();
    else if (p == "millefori") millefori();
    else if (p == "freenove") freenove();
    else if (p == "max98357") max98357();
    else if (p == "pcm5102a") pcm5102a();
    else if (p == "rc522") rc522();
    else if (p == "altoparlante") altoparlante();
    else if (p == "tasti_verde") tasti("verde");
    else if (p == "tasti_giallo") tasti("giallo");
    else if (p == "tasti_blu") tasti("blu");
    else if (p == "tasto_genitori") tasto_genitori();
    else if (p == "jack") jack();
    else if (p == "tessera") tessera();
    else if (p == "led_stato") led_stato();
    else if (p == "ds3231") ds3231();
    else if (p == "partitore") partitore();
}

Y_FRONTE_INT = -(BOX_Y/2 - PARETE);
Y_RETRO_INT  = BOX_Y/2 - PARETE;
MB_SOPRA     = MB_Z + MB_SP;                 // faccia superiore della millefori
MOD_Z        = MB_SOPRA + PIN_PLASTICA;      // basetta di MAX e PCM

// ---------- alimentazione, sul fondo ----------
module batteria() {
    // portabatteria aperto sopra, con la cella dentro
    translate([BATT_X, BATT_Y, FONDO_SP])
        difference() {
            translate([0, 0, 19/2]) cube([BATT_HOLDER_X, BATT_HOLDER_Y, 19], center = true);
            translate([0, 0, 19/2 + 2]) cube([BATT_HOLDER_X - 2, BATT_HOLDER_Y - 4, 19], center = true);
        }
    translate([BATT_X, BATT_Y, FONDO_SP + 2 + 9.25]) rotate([90, 0, 0])
        cylinder(h = 65, d = 18.4, center = true);
}

module tp4056() {
    y_bordo = BOX_Y/2 - PARETE - PAD_SPORT_SP + TP_INCASSO;
    translate([USB_X, y_bordo - TP_Y/2, TP_SOTTO_Z + TP_PCB_SP/2])
        cube([TP_X, TP_Y, TP_PCB_SP], center = true);
    // presa USB-C, che sborda di TP_USB_SPORGE
    translate([USB_X, y_bordo - 7.5/2 + TP_USB_SPORGE, TP_SOTTO_Z + TP_PCB_SP + TP_USB_H/2])
        cube([9, 7.5, TP_USB_H], center = true);
    // chip
    translate([USB_X, y_bordo - 16, TP_SOTTO_Z + TP_PCB_SP + 0.6])
        cube([5, 5, 1.2], center = true);
}

// A testa in giu': la levetta passa dalla fessura, le alette sui rialzi.
module interruttore() {
    z0 = FONDO_SP + SW_RIALZO;
    translate([SW_X, SW_Y, 0]) {
        translate([0, 0, z0 + 0.4]) cube([SW_VITI + 7, 8, 0.8], center = true);     // alette
        translate([0, 0, z0 + 0.8 + 3.5]) cube([13, 7, 7], center = true);           // corpo
        translate([0, 0, z0 - SW_LEVA/2]) cube([4, 5.5, SW_LEVA], center = true);    // levetta
        for (x = [-3.5, 0, 3.5], y = [-1.6, 1.6])                                     // piedini
            translate([x, y, z0 + 7.8 + 2]) cube([0.8, 1.6, 4], center = true);
    }
}

module mt3608() {
    z0 = FONDO_SP + 1;                       // sul biadesivo
    translate([MT_CX, MT_CY, z0]) rotate([0, 0, 90]) {     // in verticale, VOUT verso il retro
        translate([0, 0, 0.8]) cube([MT_X, MT_Y, 1.6], center = true);
        translate([-6, 0, 1.6 + 2]) cube([7, 7, 4], center = true);                  // bobina
        translate([8, 2, 1.6 + MT_ALT/2 - 0.8]) cube([9.5, 4.8, MT_ALT - 1.6], center = true); // trimmer
    }
}

// ---------- millefori e moduli ----------
module millefori() {
    translate([MB_CX, MB_CY, MB_Z])
        difference() {
            translate([0, 0, MB_SP/2]) cube([MB_X, MB_Y, MB_SP], center = true);
            for (sx = [-1, 1], sy = [-1, 1])
                translate([mb_foro(sx, sy)[0] - MB_CX, mb_foro(sx, sy)[1] - MB_CY, -0.1])
                    cylinder(h = MB_SP + 0.2, d = MB_FORO_D);
        }
}

// Posti dello schema della millefori (lettere stampate sulla basetta):
// Freenove in R2-R21 e I2-I21, MAX98357 coi pin in G2-A2, PCM5102A in
// F12-A12, lettore in G10-A10.
FN_CX = mb_x(1) + 11.43;                      // file A e J, 9 passi
FN_CY = mb_y(11.5) + (FN_Y - FN_PCB_Y)/2;     // righe 2-21, prese USB verso il retro

module freenove() {
    zf = MB_SOPRA + FN_FEMMINE;
    // due file di connettori femmina
    for (sx = [-1, 1])
        translate([FN_CX + sx * 11.43, FN_CY - (FN_Y - FN_PCB_Y)/2, MB_SOPRA + FN_FEMMINE/2])
            cube([2.54, FN_PCB_Y - 2, FN_FEMMINE], center = true);
    translate([FN_CX, FN_CY - (FN_Y - FN_PCB_Y)/2, zf + 0.8])
        cube([FN_X, FN_PCB_Y, 1.6], center = true);
    // modulo WROOM con lo schermo, verso il fronte
    translate([FN_CX, FN_CY - FN_Y/2 + 13, zf + 1.6 + 1.6])
        cube([18, 25.5, 3.2], center = true);
    // due prese USB-C sul lato del retro
    for (sx = [-1, 1])
        translate([FN_CX + sx * 7, FN_CY + FN_Y/2 - 4, zf + 1.6 + 1.6])
            cube([9, 8, 3.2], center = true);
}

MAX_CX = mb_x(15);                            // pin in G2-A2, basetta verso il retro
MAX_PIN_Y = mb_y(2);
MAX_CY = MAX_PIN_Y - 1.3 + MAX_Y/2;
PCM_CX = (mb_x(13) + mb_x(18)) / 2;           // pin in F12-A12, jack piccolo verso il retro
PCM_CY = mb_y(12) - 1.5 + PCM_Y/2;

module max98357() {
    translate([MAX_CX, MAX_PIN_Y, MB_SOPRA + PIN_PLASTICA/2])
        cube([MAX_X - 2, 2.54, PIN_PLASTICA], center = true);
    translate([MAX_CX, MAX_CY, MOD_Z + 0.8]) cube([MAX_X, MAX_Y, 1.6], center = true);
    translate([MAX_CX, MAX_CY + 1, MOD_Z + 1.6 + 0.5]) cube([3, 3, 1], center = true);
}

module pcm5102a() {
    translate([PCM_CX, PCM_CY - PCM_Y/2 + 1.5, MB_SOPRA + PIN_PLASTICA/2])
        cube([PCM_X - 3, 2.54, PIN_PLASTICA], center = true);
    translate([PCM_CX, PCM_CY, MOD_Z + 0.8]) cube([PCM_X, PCM_Y, 1.6], center = true);
    translate([PCM_CX, PCM_CY + PCM_Y/2 - 7, MOD_Z + 1.6 + 2.5])
        cube([6, 12, 5], center = true);                                             // jack piccolo
}

// ---------- partitore e connettore del lettore, sulla millefori ----------
// Il partitore sta sotto la Freenove (colonne N e M, righe 13-22); il
// connettore del lettore e' una fila di 7 pin maschi in G10-A10 coi
// cavetti Dupont infilati.
module partitore() {
    for (r = [[13, 17], [18, 22]])
        translate([mb_x(5), (mb_y(r[0]) + mb_y(r[1]))/2, MB_SOPRA + 1.2])
            rotate([90, 0, 0]) cylinder(h = 6.3, d = 2.4, center = true, $fn = 16);
    translate([mb_x(6), (mb_y(18) + mb_y(22))/2, MB_SOPRA + 2.5]) cube([2.5, 4, 5], center = true);
    // connettore del lettore
    translate([(mb_x(12) + mb_x(18))/2, mb_y(10), MB_SOPRA + PIN_PLASTICA/2])
        cube([7 * 2.54, 2.54, PIN_PLASTICA], center = true);
    translate([(mb_x(12) + mb_x(18))/2, mb_y(10), MB_SOPRA + PIN_PLASTICA + DUPONT_H/2])
        cube([7 * 2.54, 2.6, DUPONT_H], center = true);
}

// ---------- orologio DS3231, sul fondo a destra ----------
module ds3231() {
    z0 = FONDO_SP + DS_ALZO;
    translate([DS_CX, DS_CY, 0]) {
        translate([0, 0, z0 + DS_SP/2]) cube([DS_W, DS_L, DS_SP], center = true);
        translate([0, -4, z0 + DS_SP + 1]) cube([8, 10, 2], center = true);           // chip e memoria
        translate([0, -2, z0 - DS_PILA_H]) cylinder(h = DS_PILA_H, d = DS_PILA_D);    // pila sotto
        // 6 pin a squadra verso il retro, coi Dupont
        translate([0, DS_L/2 - 1.3, z0 + DS_SP + 1.27]) cube([6 * 2.54, 2.54, 2.54], center = true);
        translate([0, DS_L/2 + 2 + DUPONT_H/2, z0 + DS_SP + 1.27]) cube([6 * 2.54, DUPONT_H, 2.6], center = true);
    }
}

// ---------- sopra: RC522 sotto il piatto ----------
module rc522() {
    z_sopra = BOX_Z - TOP_SP - 1;            // 1 mm di biadesivo
    translate([NFC_X + RC_SPOSTA_X, NFC_Y, 0]) {
        translate([0, 0, z_sopra - RC_SP/2]) cube([RC_X, RC_Y, RC_SP], center = true);
        translate([-RC_X/2 + 20, 0, z_sopra - RC_SP - 0.5]) cube([5, 5, 1], center = true);   // chip
        translate([-RC_X/2 + 8, 12, z_sopra - RC_SP - 1.75]) cube([11, 4.5, 3.5], center = true); // quarzo
        // fila di pin verso il basso, e i cavetti Dupont infilati
        translate([-RC_X/2 + 2.5, 0, z_sopra - RC_SP - PIN_PLASTICA/2])
            cube([2.54, 8 * 2.54, PIN_PLASTICA], center = true);
        translate([-RC_X/2 + 2.5, 0, z_sopra - RC_SP - PIN_PLASTICA - 14/2])
            cube([2.6, 8 * 2.54, 14], center = true);
    }
}

module tessera() {
    translate([NFC_X, NFC_Y, BOX_Z - NFC_PROF + 0.05])
        piastra(CARTA_X, CARTA_Y, 0.8, 3.2);
}

// ---------- fronte ----------
module altoparlante() {
    translate([0, Y_FRONTE_INT, ALT_Z]) rotate([-90, 0, 0]) {
        cylinder(h = 4, d = ALT_D);                                     // cestello
        cylinder(h = ALT_ALT - 2, d = 22);                              // magnete
    }
}

module tasti(colore) {
    pos = concat([for (x = ARC_FILA_ALTA_X)  [x, ARC_FILA_ALTA_Z]],
                 [for (x = ARC_FILA_BASSA_X) [x, ARC_FILA_BASSA_Z]]);
    for (i = [0 : len(pos) - 1]) if (TASTI_COLORE[i] == colore)
    let (p = pos[i]) translate([p[0], -BOX_Y/2, p[1]]) rotate([90, 0, 0]) {
        translate([0, 0, 0.01]) cylinder(h = 3, d = ARC_FLANGIA);       // testa, fuori
        translate([0, 0, -10]) cylinder(h = 10, d = ARC_FORO);          // corpo filettato
        translate([0, 0, -PARETE - 2]) cylinder(h = 2, d = ARC_DADO, $fn = 6);
    }
}

module tasto_genitori() {
    translate([GEN_X, GEN_Y, FONDO_SP + 3.5/2]) cube([6, 6, 3.5], center = true);
}

// ---------- retro ----------
module jack() {
    translate([JK_X, JK_FACCIA_Y - JK_L/2, JK_Z]) cube([JK_W, JK_L, JK_H], center = true);
    // filetto col dado fuori
    translate([JK_X, JK_FACCIA_Y, JK_Z]) rotate([-90, 0, 0])
        cylinder(h = JK_FILETTO_L, d = JK_FILETTO_D);
    translate([JK_X, BOX_Y/2, JK_Z]) rotate([-90, 0, 0])
        cylinder(h = JK_DADO_SP, d = 8, $fn = 6);
    // cinque piedini sotto
    for (i = [0 : 4])
        translate([JK_X - JK_W/2 + 1.5 + i * (JK_W - 3)/4, JK_FACCIA_Y - JK_L/2, JK_Z - JK_H/2 - JK_PIEDINI/2])
            cube([0.6, 2, JK_PIEDINI], center = true);
}

// ---------- LED di stato, nella tasca del coperchio ----------
module led_stato() {
    z_sopra = BOX_Z - LEDV0_FINESTRA;
    translate([LEDV0_X, LEDV0_Y, 0]) {
        translate([-2.5, -2.5, z_sopra - 1.6 - 0.05]) cube([5, 5, 1.6]);
        translate([0, 0, z_sopra - LEDV0_ALT - 0.05]) cylinder(h = 1.6, d = LEDV0_D);
    }
}
