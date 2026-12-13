// ============================================================
// camera-altoparlante-v0.scad — camera chiusa dietro il cono
// ------------------------------------------------------------
// Si innesta nel controforo del tubo portaltoparlante: blocca
// l'altoparlante contro la parete e chiude l'aria dietro il cono.
// Incollare con silicone o colla a caldo (serve tenuta d'aria),
// anche attorno ai fili nella tacca.
//
// Rispetto alla camera del cubo (case/sorgenti/camera-altoparlante.scad)
// e' girata: li' il fondo chiuso stava nell'innesto, a un millimetro dal
// magnete, e dietro il cono restava chiusa pochissima aria (suono debole
// e metallico). Qui l'innesto e' aperto e il fondo sta dall'altra parte:
// dietro il cono c'e' tutto il volume della camera, circa 30 cm3.
//
// STAMPA: fondo chiuso sul piano, innesto verso l'alto. Nessun supporto.
// Il piatto-nfc e la porticina USB non cambiano: si stampano quelli di
// case/stl/.
// ============================================================
include <../../sorgenti/libreria.scad>
include <parametri-v0.scad>

camera_v0();

INNESTO_D = ALT_CAMERA_SEDE - 0.4;
INNESTO_H = 5;
PARETE_C  = 2;
CAMERA_H  = 8;        // corpo fuori dal tubo, fondo compreso: piu' lungo
                      // tocca il portabatteria (BATT_Y)

module camera_v0() {
    difference() {
        union() {
            cylinder(h = CAMERA_H, d = ALT_TUBO_OD);
            // innesto nel controforo del tubo
            translate([0, 0, CAMERA_H - 0.1])
                cylinder(h = INNESTO_H + 0.1, d = INNESTO_D);
        }
        // volume interno, aperto dalla parte dell'innesto
        translate([0, 0, PARETE_C])
            cylinder(h = CAMERA_H + INNESTO_H, d = INNESTO_D - 2*PARETE_C);
        // tacca per i due fili, sul bordo dell'innesto
        translate([INNESTO_D/2 - 1, 0, CAMERA_H])
            cylinder(h = INNESTO_H + 1, d = 3.2);
        // e la sua uscita: una scanalatura nella faccia che batte contro
        // il tubo, fino al bordo esterno. Senza, i fili restavano
        // schiacciati fra la camera e la fine del tubo.
        translate([INNESTO_D/2 - 1, -1.6, CAMERA_H - 2])
            cube([ALT_TUBO_OD/2 - INNESTO_D/2 + 2, 3.2, 2.1]);
    }
}
