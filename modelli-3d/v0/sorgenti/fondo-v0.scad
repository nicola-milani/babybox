// ============================================================
// fondo-v0.scad — piastra di fondo della versione 0
// ------------------------------------------------------------
// STAMPA: faccia esterna sul piano, sponde verso l'alto.
// Nessun supporto.
//
// Rispetto al fondo del cubo: niente sportellino della batteria
// (si arriva alla cella svitando il fondo, come alla microSD),
// niente colonnine della millefori (la v0 e' cablata coi dupont).
// In piu': le sponde del portabatteria e la torretta che porta il
// TP4056 alla quota della presa USB-C sul retro.
// Restano l'interruttore e il foro del tasto genitori: alla v0
// TonUINO il tasto non serve, a ESPuino si' (GPIO0).
// ============================================================
include <../../sorgenti/libreria.scad>
include <parametri-v0.scad>

fondo_v0();

FONDO_X = BOX_X - 2*PARETE - 2*GIOCO;
FONDO_Y = BOX_Y - 2*PARETE - 2*GIOCO;
FONDO_R = RAGGIO_VERT - PARETE - GIOCO;
BOSS_POS_X = BOX_X/2 - RAGGIO_VERT;
BOSS_POS_Y = BOX_Y/2 - RAGGIO_VERT;

module fondo_v0() {
    difference() {
        union() {
            piastra(FONDO_X, FONDO_Y, FONDO_SP, FONDO_R);
            sponde_batteria();
            torretta_tp4056();
            sede_tasto_genitori();
        }
        viti_scocca();
        taglio_interruttore();
        foro_tasto_genitori();
    }
}

module viti_scocca() {
    for (sx = [-1, 1], sy = [-1, 1])
        translate([sx * BOSS_POS_X, sy * BOSS_POS_Y, 0])
            foro_svasato(FONDO_SP);
}

// ---------- portabatteria ----------
// Due sponde lungo i lati lunghi e una battuta in fondo: il
// portabatteria ci entra e si ferma col biadesivo o con una vite
// nel suo foro centrale.
module sponde_batteria() {
    sp = 2;
    lx = BATT_HOLDER_X + 2*GIOCO;
    ly = BATT_HOLDER_Y + 2*GIOCO;
    translate([BATT_X, BATT_Y, FONDO_SP])
        difference() {
            translate([0, 0, BATT_GUIDA_H/2])
                cube([lx + 2*sp, ly + 2*sp, BATT_GUIDA_H], center = true);
            translate([0, 0, BATT_GUIDA_H/2])
                cube([lx, ly, BATT_GUIDA_H + 0.2], center = true);
            // aperture ai due capi per i fili
            for (sy = [-1, 1])
                translate([0, sy * (ly/2 + sp/2), BATT_GUIDA_H/2 + 1])
                    cube([8, sp + 0.4, BATT_GUIDA_H], center = true);
        }
}

// ---------- TP4056 ----------
// La basetta sta orizzontale, con la USB-C rivolta al retro e a filo
// della parete interna (ispessita dal pad della porticina).
Y_PARETE_RETRO = BOX_Y/2 - PARETE - 3.4;           // 3,4 = PAD_SPORT_SP della scocca
TP_SOTTO_Z     = USB_Z - TP_USB_H/2 - TP_PCB_SP;  // quota della faccia inferiore della basetta

module torretta_tp4056() {
    h = TP_SOTTO_Z - FONDO_SP;
    lx = TP_X + 2*GIOCO;
    y_retro = Y_PARETE_RETRO - 0.5;
    y_centro = y_retro - TP_Y/2;
    translate([USB_X, y_centro, FONDO_SP])
        difference() {
            union() {
                // colonna piena fino alla basetta
                translate([0, 0, h/2])
                    cube([lx + 2*TP_BORDO, TP_Y, h], center = true);
                // sponde laterali che tengono la basetta
                translate([0, 0, h + (TP_PCB_SP + 0.8)/2])
                    cube([lx + 2*TP_BORDO, TP_Y, TP_PCB_SP + 0.8], center = true);
            }
            translate([0, 0, h + (TP_PCB_SP + 1)/2])
                cube([lx, TP_Y + 0.2, TP_PCB_SP + 1.01], center = true);
            // scavo sotto: i componenti saldati sotto la basetta, e meno plastica
            translate([0, -2, h/2 + 1])
                cube([lx - 4, TP_Y - 8, h], center = true);
        }
}

// ---------- interruttore generale ----------
// Nel fondo del cubo i due cubi erano centrati su z = -0,1: la fessura
// arrivava a 1,5 mm e non passava da parte a parte. Qui e' corretto.
module taglio_interruttore() {
    translate([SW_X, SW_Y, FONDO_SP/2])
        cube([SW_FORO_X, SW_FORO_Y, FONDO_SP + 0.4], center = true);
    translate([SW_X, SW_Y, SW_INCASSO/2 - 0.05])
        cube([SW_VITI + 6, SW_FORO_Y + 6, SW_INCASSO + 0.1], center = true);
    for (sx = [-1, 1])
        translate([SW_X + sx * SW_VITI/2, SW_Y, -0.1])
            cylinder(h = FONDO_SP + 0.2, d = 2.4);
}

// ---------- tasto genitori (come il cubo) ----------
module foro_tasto_genitori() {
    translate([GEN_X, GEN_Y, -0.1])
        cylinder(h = FONDO_SP + 0.2, d = GEN_FORO_D);
    translate([GEN_X, GEN_Y, -0.1])
        cylinder(h = GEN_POZZO_H + 0.1, d = GEN_POZZO_D);
}

module sede_tasto_genitori() {
    lato_int = 6.6;
    sp = 1.8;
    h = 3.5;
    translate([GEN_X, GEN_Y, FONDO_SP])
        difference() {
            translate([0, 0, h/2])
                cube([lato_int + 2*sp, lato_int + 2*sp, h], center = true);
            translate([0, 0, h/2 - 0.1])
                cube([lato_int, lato_int, h + 0.3], center = true);
            translate([0, -(lato_int/2 + sp/2), h/2 + 0.6])
                cube([4, sp + 0.4, h], center = true);
        }
}
