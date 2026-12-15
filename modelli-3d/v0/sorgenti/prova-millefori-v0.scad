// ============================================================
// prova-millefori-v0.scad — piastrina di prova dei perni della millefori
// ------------------------------------------------------------
// Una cornice sottile coi quattro perni nelle posizioni delle colonnine
// del fondo. Si appoggia la millefori, lato delle scritte sopra, con
// l'angolo R01 sulla scritta: se i quattro perni entrano nei fori senza forzare, le
// colonnine del fondo sono giuste. Se uno tocca, si dice da che parte.
// Venti minuti di stampa, pochi grammi.
//
// openscad -o ../stl/prova-millefori-v0.stl prova-millefori-v0.scad
// ============================================================
include <../../sorgenti/libreria.scad>
include <parametri-v0.scad>

$fn = 40;
SP = 1.2;          // spessore della cornice
BARRA = 4;         // larghezza dei lati della cornice
PIASTRA = 9;       // lato dei quadrati sotto i perni

function centro(sx, sy) = mb_foro(sx, sy) - [MB_CX, MB_CY];

module piastrina() {
    // cornice: i quattro angoli uniti a due a due
    for (sy = [-1, 1]) hull() for (sx = [-1, 1])
        translate(centro(sx, sy)) translate([-BARRA/2, -BARRA/2, 0]) cube([BARRA, BARRA, SP]);
    for (sx = [-1, 1]) hull() for (sy = [-1, 1])
        translate(centro(sx, sy)) translate([-BARRA/2, -BARRA/2, 0]) cube([BARRA, BARRA, SP]);
    for (sx = [-1, 1], sy = [-1, 1])
        translate(centro(sx, sy)) {
            translate([-PIASTRA/2, -PIASTRA/2, 0]) cube([PIASTRA, PIASTRA, SP]);
            cylinder(h = SP + MB_SP + 1, d = MB_PERNO_D);
        }
    // «R01» accanto all'angolo davanti a sinistra
    translate(centro(-1, -1) + [6, 4, SP - 0.01])
        linear_extrude(0.6) text("R01", size = 4, halign = "left", valign = "bottom");
}

piastrina();
