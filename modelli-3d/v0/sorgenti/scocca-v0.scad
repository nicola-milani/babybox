// ============================================================
// scocca-v0.scad — pareti + coperchio della versione 0
// ------------------------------------------------------------
// Il cubo del 18 ottobre, con il fronte rifatto:
//   - sopra:  la vaschetta della tessera, chiusa dal piatto-nfc
//             (sotto ci sta incollato l'RC522);
//   - fronte: tre tasti da 12 mm in fila (da capo, play, avanti)
//             e i due del volume ai lati dell'altoparlante, ognuno
//             col suo simbolo inciso sopra;
//   - retro:  la USB-C del TP4056 dietro la porticina scorrevole, e a
//             destra il jack delle cuffie nella sua tasca;
//   - fondo:  pezzo separato, fondo-v0.scad, a incastro: qui i
//             rinforzi con la gola in cui scattano le sue alette.
// Spariti rispetto al cubo: cursore, tasti sul coperchio, LED,
// code di rondine dei raccoglitori.
//
// STAMPA: capovolta, coperchio sul piano. Nessun supporto: i fori
// dei tasti sono a goccia troncata, con la punta verso il fondo
// del box (che in stampa e' l'alto), e la testa del tasto la copre.
//
// Riferimento come scocca.scad: origine al centro della pianta,
// z = 0 sotto, z = BOX_Z sopra, fronte verso -Y.
// ============================================================
include <../../sorgenti/libreria.scad>
include <parametri-v0.scad>
include <aggancio-v0.scad>

scocca_v0();

Y_INT = -(BOX_Y/2 - PARETE);          // faccia interna della parete frontale

module scocca_v0() {
    difference() {
        union() {
            difference() {
                scatola_arrotondata(BOX_X, BOX_Y, BOX_Z, RAGGIO_VERT, RAGGIO_TOP);
                cavita_interna();
            }
            tubo_altoparlante();
            pad_sportello();
            tasca_jack();
            per_ogni_aggancio() rinforzo();
        }
        vaschetta_tessera();
        tagli_frontale();
        simboli_tasti();
        tasca_led();
        tagli_retro();
        foro_jack();
        per_ogni_aggancio() gola();
    }
    appoggio_fondo();
}

module cavita_interna() {
    translate([0, 0, -1])
        piastra(BOX_X - 2*PARETE, BOX_Y - 2*PARETE,
                BOX_Z - TOP_SP + 1, RAGGIO_VERT - PARETE);
}

// ---------- coperchio: solo la vaschetta della tessera ----------
// Identica al cubo: foro passante che si restringe verso il basso,
// chiuso dal piatto-nfc che entra da sotto e non si puo' spingere dentro.
module vaschetta_tessera() {
    lx = NFC_X_LUNG + GIOCO_FORO;
    ly = NFC_Y_LARG + GIOCO_FORO;
    translate([NFC_X, NFC_Y, BOX_Z - NFC_PROF])
        piastra(lx, ly, NFC_PROF + 0.1, NFC_RAGGIO);
    translate([NFC_X, NFC_Y, BOX_Z - TOP_SP - 0.01])
        hull() {
            piastra(lx - 0.9, ly - 0.9, 0.02, NFC_RAGGIO - 0.45);
            translate([0, 0, TOP_SP - NFC_PROF])
                piastra(lx, ly, 0.02, NFC_RAGGIO);
        }
    // tacche per sollevare la tessera con un dito
    for (sy = [-1, 1])
        translate([NFC_X, NFC_Y + sy * ly/2, BOX_Z - NFC_PROF])
            cylinder(h = NFC_PROF + 0.1, d = NFC_TACCA_D);
    // smusso di invito
    translate([NFC_X, NFC_Y, BOX_Z - 0.9])
        hull() {
            piastra(lx, ly, 0.02, NFC_RAGGIO);
            translate([0, 0, 1.0])
                piastra(lx + 1.6, ly + 1.6, 0.02, NFC_RAGGIO + 0.8);
        }
}

// ---------- fronte: tasti e altoparlante ----------
module tubo_altoparlante() {
    translate([0, Y_INT + ALT_TUBO_LUNG/2, ALT_Z]) rotate([90, 0, 0])
        cylinder(h = ALT_TUBO_LUNG, d = ALT_TUBO_OD, center = true);
}

function posizioni_tasti() =
    concat([for (x = ARC_FILA_ALTA_X)  [x, ARC_FILA_ALTA_Z]],
           [for (x = ARC_FILA_BASSA_X) [x, ARC_FILA_BASSA_Z]]);

module tagli_frontale() {
    for (p = posizioni_tasti()) {
        // foro passante a goccia troncata
        translate([p[0], -BOX_Y/2 - 0.1, p[1]])
            rotate([-90, 0, 0])
                linear_extrude(height = PARETE + 0.2)
                    goccia(ARC_FORO + GIOCO_FORO);
        // assottigliamento dall'interno, se il filetto dei tasti non
        // bastasse per parete + rondella + dado (ARC_PANNELLO < PARETE)
        if (PARETE > ARC_PANNELLO)
        translate([p[0], -BOX_Y/2 + ARC_PANNELLO, p[1]])
            rotate([-90, 0, 0])
                cylinder(h = PARETE - ARC_PANNELLO + 0.1, d = ARC_SVASO_D);
    }

    // sede dell'altoparlante, appoggiato contro la parete
    sede = ALT_ALT + 1;
    translate([0, Y_INT + sede/2 - 0.05, ALT_Z]) rotate([90, 0, 0])
        cylinder(h = sede + 0.1, d = ALT_D + GIOCO_FORO, center = true);
    // controforo in cui si innesta la camera chiusa
    translate([0, Y_INT + sede + (ALT_TUBO_LUNG - sede)/2, ALT_Z]) rotate([90, 0, 0])
        cylinder(h = ALT_TUBO_LUNG - sede + 0.2, d = ALT_CAMERA_SEDE, center = true);
    // griglia
    translate([0, -BOX_Y/2 - 0.1, ALT_Z]) rotate([-90, 0, 0])
        griglia_tonda(ALT_D - 4, PARETE + 0.4);
}

// Cerchio con la punta a 45 gradi verso +Y del 2D. Con rotate([-90,0,0])
// il +Y del 2D diventa -Z, cioe' il fondo del box: in stampa (scocca
// capovolta) e' l'alto, e la punta evita il ponte. Troncata ad ARC_PUNTA
// dal cerchio, cosi' resta sotto la testa del tasto.
module goccia(d) {
    r = d/2;
    intersection() {
        hull() {
            circle(d = d);
            translate([0, r * sqrt(2)]) square(0.01, center = true);
        }
        translate([-d, -2*d]) square([2*d, 2*d + r + ARC_PUNTA]);
    }
}

// ---------- retro: USB-C dietro la porticina, sfiati ----------
// Copiato dal cubo: la porticina (case/stl/sportello-usb.stl) e' la stessa.
module pad_sportello() {
    lung = SPORT_CORSA_X2 - SPORT_CORSA_X1 + 12;
    translate([(SPORT_CORSA_X1 + SPORT_CORSA_X2)/2,
               BOX_Y/2 - PARETE - PAD_SPORT_SP/2, USB_Z])
        cube([lung, PAD_SPORT_SP, SPORT_GOLA + 10], center = true);
}

module tagli_retro() {
    centro = (SPORT_CORSA_X1 + SPORT_CORSA_X2) / 2;
    corsa = SPORT_CORSA_X2 - SPORT_CORSA_X1;
    translate([centro, BOX_Y/2 - SPORT_PROF_GOLA/2 + 0.01, USB_Z])
        cube([corsa, SPORT_PROF_GOLA, SPORT_GOLA], center = true);
    translate([centro, BOX_Y/2 - SPORT_PROF_APE/2 + 0.01, USB_Z])
        cube([corsa, SPORT_PROF_APE + 0.1, SPORT_APERTURA], center = true);
    translate([USB_X, BOX_Y/2 - PARETE - PAD_SPORT_SP/2, USB_Z])
        cava_y(USB_W, USB_H, PARETE + PAD_SPORT_SP + 1, r = 1.2);
    // incasso per il bordo della basetta del TP4056 (vedi TP_INCASSO)
    z0 = TP_SOTTO_Z - 0.5;
    z1 = USB_Z + TP_USB_H/2 + 0.5;
    translate([USB_X, BOX_Y/2 - PARETE - PAD_SPORT_SP + TP_INCASSO/2 - 0.05, (z0 + z1)/2])
        cube([TP_X + 2*GIOCO, TP_INCASSO + 0.1, z1 - z0], center = true);
    // forellino accanto alla presa, a filo della basetta del TP4056:
    // guarda di taglio i suoi due LED di carica (vedi LEDC_X)
    translate([LEDC_X, BOX_Y/2 - (PARETE + PAD_SPORT_SP)/2, TP_SOTTO_Z + TP_PCB_SP + LEDC_D/2 - 0.2]) rotate([90, 0, 0])
        cylinder(h = PARETE + PAD_SPORT_SP + 1, d = LEDC_D, center = true);
    for (i = [0 : 4])
        translate([-24 + i * 12, BOX_Y/2 - PARETE/2 - 0.1, 48])
            cava_y(6, 22, PARETE + 1, r = 2);
}

// ---------- appoggio del fondo ----------
// Il fondo spinge contro questa battuta e le alette lo tengono li'.
// Dove passano le alette la battuta e' interrotta.
module appoggio_fondo() {
    lar = 3;
    alt = 5;
    difference() {
        translate([0, 0, FONDO_SP])
            hull() {
                piastra(BOX_X - 2*PARETE, BOX_Y - 2*PARETE, 0.02, RAGGIO_VERT - PARETE);
                translate([0, 0, alt])
                    piastra(BOX_X - 2*PARETE - 2*lar, BOX_Y - 2*PARETE - 2*lar,
                            0.02, max(RAGGIO_VERT - PARETE - lar, 0.6));
            }
        translate([0, 0, FONDO_SP - 0.1])
            piastra(BOX_X - 2*PARETE - 2*lar, BOX_Y - 2*PARETE - 2*lar,
                    alt + 0.2, max(RAGGIO_VERT - PARETE - lar, 0.6));
        per_ogni_aggancio() varco_appoggio();
    }
}

// ---------- jack delle cuffie ----------
// Tasca attaccata al retro: tre pareti e un tetto, aperta verso il fondo.
// Il jack entra da sotto, si ferma contro il tetto e si incolla; la
// spina lo spinge contro la parete di fondo della tasca. In stampa
// (scocca capovolta) il tetto e' sorretto da uno scivolo a 45 gradi.
Y_RETRO_INT = BOX_Y/2 - PARETE;

module tasca_jack() {
    sp = 1.6;
    lx = JK_W + 2*GIOCO + 2*sp;
    y0 = JK_FACCIA_Y - JK_L - GIOCO;          // fondo della tasca, verso l'interno
    ly = Y_RETRO_INT - y0;
    z_tetto = JK_Z + JK_H/2 + GIOCO;
    z_basso = JK_Z - JK_H/2 - GIOCO;
    difference() {
        union() {
            translate([JK_X - lx/2, y0 - sp, z_basso])
                cube([lx, ly + sp + 0.1, z_tetto + sp - z_basso]);
            // scivolo sopra il tetto, verso la parete
            hull() {
                translate([JK_X - lx/2, y0 - sp, z_tetto + sp - 0.01])
                    cube([lx, ly + sp + 0.1, 0.01]);
                translate([JK_X - lx/2, Y_RETRO_INT - 0.01, z_tetto + sp + ly + sp])
                    cube([lx, 0.11, 0.01]);
            }
        }
        // il corpo, aperto sotto per i piedini
        translate([JK_X - JK_W/2 - GIOCO, y0, z_basso - 0.1])
            cube([JK_W + 2*GIOCO, JK_FACCIA_Y - y0 + 0.01, z_tetto - z_basso + 0.1]);
    }
}

module foro_jack() {
    translate([JK_X, BOX_Y/2 - PARETE/2, JK_Z]) rotate([90, 0, 0])
        cylinder(h = PARETE + 0.4, d = JK_FORO_D, center = true);
    // incasso dall'interno: la parete scende a JK_PARETE davanti al corpo
    translate([JK_X - JK_W/2 - GIOCO, Y_RETRO_INT - 0.1, JK_Z - JK_H/2 - GIOCO])
        cube([JK_W + 2*GIOCO, JK_FACCIA_Y - Y_RETRO_INT + 0.1, JK_H + 2*GIOCO]);
}

// ---------- simboli dei tasti ----------
// Disegnati a mano (i caratteri dei simboli non sono in tutti i font):
// tratti da 1,4 mm, larghi al massimo SIMB_ALTO + 2.
module simboli_tasti() {
    pos = posizioni_tasti();
    for (i = [0 : len(pos) - 1])
        translate([pos[i][0], -BOX_Y/2 + SIMB_PROF, pos[i][1] + SIMB_SOPRA])
            rotate([90, 0, 0])
                linear_extrude(height = SIMB_PROF + 0.1)
                    simbolo(TASTI_FUNZIONE[i], SIMB_ALTO);
}

module simbolo(nome, h) {
    t = 1.4;                                   // spessore del tratto
    if (nome == "play") {                      // play / pausa
        translate([-h/2 - 0.5, 0]) polygon([[0, -h/2], [0, h/2], [h * 0.75, 0]]);
        for (x = [h * 0.42, h * 0.42 + t + 1]) translate([x, -h/2]) square([t, h]);
    } else if (nome == "avanti") {
        for (x = [-h * 0.7, -h * 0.1]) translate([x, 0]) polygon([[0, -h/2], [0, h/2], [h * 0.6, 0]]);
        translate([h * 0.5, -h/2]) square([t, h]);
    } else if (nome == "da_capo") {            // freccia antioraria: si torna all'inizio
        r = h/2;
        mirror([1, 0]) difference() {
            circle(r = r, $fn = 48);
            circle(r = r - t, $fn = 48);
            polygon([[0, 0], [r + 1, r + 1], [-0.2, r + 1]]);   // varco in alto a destra
        }
        mirror([1, 0]) translate([0, r - t/2]) polygon([[-0.4, -2.2], [-0.4, 2.2], [3, 0]]);
    } else if (nome == "meno") {
        translate([-h/2, -t/2 - 0.1]) square([h, t + 0.2]);
    } else if (nome == "piu") {
        translate([-h/2, -t/2 - 0.1]) square([h, t + 0.2]);
        translate([-t/2 - 0.1, -h/2]) square([t + 0.2, h]);
    }
}

// ---------- LED di stato ----------
// Tasca dall'interno nel coperchio: sopra restano LEDV0_FINESTRA mm.
// In stampa (coperchio sul piano) la finestra sono i primi strati.
module tasca_led() {
    translate([LEDV0_X, LEDV0_Y, BOX_Z - TOP_SP - 0.1])
        cylinder(h = TOP_SP - LEDV0_FINESTRA + 0.1, d = LEDV0_D + 2*GIOCO_FORO + 0.4);
}
