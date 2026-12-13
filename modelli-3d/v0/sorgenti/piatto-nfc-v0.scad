// ============================================================
// piatto-nfc-v0.scad — il piatto della tessera, con le guide dell'RC522
// ------------------------------------------------------------
// E' il piatto del cubo (case/sorgenti/piatto-nfc.scad) con quattro
// angolari sotto: l'RC522 ci entra col retro contro il piatto e si
// ferma col biadesivo spesso. Il modulo e' spostato di RC_SPOSTA_X
// perche' l'antenna, non il centro della basetta, stia sotto la
// tessera.
//
// STAMPA: faccia a vista sul piano, angolari verso l'alto. Nessun
// supporto.
// ============================================================
include <../../sorgenti/libreria.scad>
include <parametri-v0.scad>
use <../../case/sorgenti/piatto-nfc.scad>

piatto_nfc_v0();

module piatto_nfc_v0() {
    piatto_nfc();
    guide_rc522();
}

// In coordinate del piatto: z = 0 e' la faccia che guarda dentro il box.
module guide_rc522() {
    lx = RC_X + 2*GIOCO;
    ly = RC_Y + 2*GIOCO;
    sp = 1.6;
    braccio = 6;
    translate([RC_SPOSTA_X, 0, 0.01]) mirror([0, 0, 1])
        for (sx = [-1, 1], sy = [-1, 1])
            translate([sx * lx/2, sy * ly/2, 0])
                difference() {
                    translate([sx * (sp - braccio)/2, sy * (sp - braccio)/2, RC_GUIDA_H/2])
                        cube([braccio + sp, braccio + sp, RC_GUIDA_H + 0.01], center = true);
                    translate([-sx * braccio/2, -sy * braccio/2, RC_GUIDA_H/2])
                        cube([braccio, braccio, RC_GUIDA_H + 1], center = true);
                }
}
