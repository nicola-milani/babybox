// ============================================================
// aggancio-v0.scad — alette a scatto fra fondo e scocca della v0
// ------------------------------------------------------------
// Lo includono sia fondo-v0.scad sia scocca-v0.scad, cosi' aletta
// e gola nascono dallo stesso profilo e non si scollano.
//
// Ogni modulo disegna il pezzo sul lato destro (+X), con la
// posizione lungo il lato su +Y; per_ogni_aggancio() lo ruota
// sui lati elencati in AGGANCI.
//
// Profilo, visto di lato (u verso la parete, z verso l'alto, a
// fondo montato):
//
//        parete | rinforzo |   braccio
//               |      ____|___
//               |     |gola  /|     <- rampa d'invito
//               |     |     | |
//               |     |____ \ |     <- ritegno a 45 gradi
//               |          |  |
//   ____________|__________|__|____ piastra del fondo
// ============================================================

R_INT  = BOX_X/2 - PARETE;             // faccia interna della parete
R_RINF = R_INT - AGG_RINFORZO;         // faccia del rinforzo
U_BRAC = R_RINF - GIOCO;               // faccia esterna del braccio
Z_RIT  = FONDO_SP + AGG_LUNG - AGG_INVITO - AGG_PIATTO - AGG_DENTE;  // inizio del ritegno

module per_ogni_aggancio() {
    for (a = AGGANCI)
        rotate([0, 0, a[0]]) translate([0, a[1], 0]) children();
}

// Estrude un profilo (u, z) lungo il lato, centrato.
module lungo_il_lato(largo) {
    rotate([90, 0, 0]) linear_extrude(height = largo, center = true) children();
}

// ---------- sul fondo ----------
module aletta() {
    z0 = FONDO_SP;
    zt = FONDO_SP + AGG_LUNG;
    lungo_il_lato(AGG_LARGO)
        polygon([[U_BRAC - AGG_SP, z0 - 0.1], [U_BRAC, z0 - 0.1],
                 [U_BRAC, Z_RIT],
                 [U_BRAC + AGG_DENTE, Z_RIT + AGG_DENTE],
                 [U_BRAC + AGG_DENTE, zt - AGG_INVITO],
                 [U_BRAC, zt],
                 [U_BRAC - AGG_SP, zt]]);
}

// Tacca sotto il bordo del fondo: ci entra la lama del cacciavite.
module leva() {
    translate([R_INT - GIOCO - 1, 0, AGG_LEVA_H/2 - 0.05])
        cube([2 + 0.1, AGG_LEVA_X, AGG_LEVA_H + 0.1], center = true);
}

// ---------- sulla scocca ----------
// Rinforzo contro la parete. In cima e' smussato a 45 gradi: la scocca
// si stampa capovolta e li' sarebbe uno sbalzo.
module rinforzo() {
    largo = AGG_LARGO + 8;
    z0 = FONDO_SP;
    zt = FONDO_SP + AGG_LUNG + 1.5;
    lungo_il_lato(largo)
        polygon([[R_RINF, z0], [R_INT + 0.1, z0],
                 [R_INT + 0.1, zt + AGG_RINFORZO], [R_RINF, zt]]);
}

// Gola nel rinforzo: la faccia bassa e' a 45 gradi come il ritegno del
// dente, e ci combacia a fondo appoggiato. Sopra c'e' mezzo millimetro
// di aria.
module gola() {
    u0 = R_RINF - 0.1;
    u1 = U_BRAC + AGG_DENTE + 0.3;
    zt = FONDO_SP + AGG_LUNG + 0.5;
    lungo_il_lato(AGG_LARGO + 2*GIOCO + 1)
        polygon([[u0, Z_RIT + (u0 - U_BRAC)], [u1, Z_RIT + (u1 - U_BRAC)],
                 [u1, zt], [u0, zt]]);
}

// Varco nell'appoggio del fondo, dove passa il braccio.
module varco_appoggio() {
    translate([R_RINF - 2.5, 0, FONDO_SP + 3])
        cube([5.1, AGG_LARGO + 2, 6.2], center = true);
}
