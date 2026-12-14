// ============================================================
// cavi-v0.scad — il percorso dei fili, per il visore
// ------------------------------------------------------------
// Non si stampa. Ogni filo e' una spezzata di tubetti fra punti
// scelti a mano: dice da dove a dove va e per dove passa, non la
// lunghezza esatta. I fasci (RC522, tasti) sono un tubo piu' grosso.
// Colori nel visore come nella pagina dei collegamenti: un gruppo, un
// colore (RC522 verde, tasti blu, cuffie e partitore marrone).
//
// openscad -D 'gruppo="rosso"' -o rosso.stl cavi-v0.scad
// ============================================================
include <../../sorgenti/libreria.scad>
include <parametri-v0.scad>

gruppo = "tutti";
$fn = 10;

module filo(punti, d = 1.6) {
    for (i = [0 : len(punti) - 2])
        hull() {
            translate(punti[i]) sphere(d = d);
            translate(punti[i + 1]) sphere(d = d);
        }
}

// Piazzole, in coordinate del box
TP_Y0 = BOX_Y/2 - PARETE - PAD_SPORT_SP + TP_INCASSO - TP_Y + 1.5;  // capo del TP4056 verso il fronte
TP_PAD_Z = TP_SOTTO_Z + TP_PCB_SP + 0.5;
TP_OUTP = [USB_X - 6.5, TP_Y0, TP_PAD_Z];
TP_BP   = [USB_X - 2.5, TP_Y0, TP_PAD_Z];
TP_BN   = [USB_X + 2.5, TP_Y0, TP_PAD_Z];
TP_OUTN = [USB_X + 6.5, TP_Y0, TP_PAD_Z];

MT_Z = FONDO_SP + 1 + 1.6 + 0.5;
// MT3608 in verticale: VIN davanti (verso l'interruttore), VOUT dietro
MT_VINP  = [MT_CX + 4, MT_CY - MT_X/2 + 2, MT_Z];
MT_VINN  = [MT_CX - 4, MT_CY - MT_X/2 + 2, MT_Z];
MT_VOUTP = [MT_CX + 4, MT_CY + MT_X/2 - 2, MT_Z];
MT_VOUTN = [MT_CX - 4, MT_CY + MT_X/2 - 2, MT_Z];

// Interruttore a slitta: il comune e' il piedino centrale, ed e' li' che
// arriva uno dei due rossi; l'altro va su un piedino esterno.
SW_A = [SW_X, SW_Y, FONDO_SP + SW_RIALZO + 11];
SW_B = [SW_X + 3.5, SW_Y, FONDO_SP + SW_RIALZO + 11];

BATT_P = [BATT_X, BATT_Y + BATT_HOLDER_Y/2 - 3, FONDO_SP + 8];
BATT_N = [BATT_X, BATT_Y - BATT_HOLDER_Y/2 + 3, FONDO_SP + 8];

MB_SOTTO = MB_Z - 0.5;                   // i fili dal fondo entrano da sotto
MB_SOPRA = MB_Z + MB_SP + 0.5;           // quelli dalla scocca da sopra
MB_X0 = MB_CX - MB_X/2;  MB_X1 = MB_CX + MB_X/2;
MB_Y0 = MB_CY - MB_Y/2;  MB_Y1 = MB_CY + MB_Y/2;

// ---------- alimentazione ----------
module rosso() {
    // + della cella al B+ del TP4056, lungo il fondo
    filo([BATT_P, [BATT_X - 14, BATT_P[1], 5], [-24, 30, 5], [TP_BP[0], TP_Y0 - 4, 9], TP_BP]);
    // OUT+ del TP4056 all'interruttore
    // lungo il fondo fino alla millefori, poi sopra l'MT3608: lontano dall'aletta sinistra
    // lungo il fondo a destra dell'MT3608, poi sopra l'interruttore
    filo([TP_OUTP, [TP_OUTP[0], TP_Y0 - 4, 7], [-30, 22, 5], [-30, -40, 5], [-30, -48, 17], [SW_A[0] + 1, SW_Y + 5, 17], SW_A]);
    // dall'interruttore al VIN+ dell'MT3608
    filo([SW_B, [SW_B[0] + 3, SW_Y + 6, 10], [MT_VINP[0] + 2, MT_VINP[1] - 4, 8], MT_VINP]);
    // VOUT+ dell'MT3608 alla linea 5 V della millefori
    filo([MT_VOUTP, [MT_VOUTP[0] + 1, MB_Y0 + 3, 14], [mb_x(18) - 1, MB_Y0 + 7, 21], [mb_x(18), mb_y(22), 21],
          [mb_x(18), mb_y(22), MB_SOTTO]]);
}

module nero() {
    filo([BATT_N, [BATT_X - 14, BATT_N[1], 5], [-26, 24, 5], [TP_BN[0], TP_Y0 - 4, 9], TP_BN]);
    // a destra dell'MT3608, poi sopra la basetta fino a VIN-
    filo([TP_OUTN, [TP_OUTN[0], TP_Y0 - 5, 7], [-28, 18, 4.5], [-28, -6, 4.5], [MT_VINN[0], -6, 17],
          [MT_VINN[0], MT_VINN[1] + 2, 17], MT_VINN]);
    filo([MT_VOUTN, [MT_VOUTN[0] + 3, MB_Y0 + 3, 14], [mb_x(17), MB_Y0 + 7, 20], [mb_x(17), mb_y(23), 20],
          [mb_x(18), mb_y(23), MB_SOTTO]]);
}

// partitore: il + della cella dopo l'interruttore, dal VIN+ dell'MT3608
module partitore() {
    filo([MT_VINP, [MT_VINP[0] + 1, MB_Y0 + 4, 12], [mb_x(5), MB_Y0 + 4, 21], [mb_x(5), mb_y(13), 21],
          [mb_x(5), mb_y(13), MB_SOTTO]]);
}

// ---------- audio ----------
module altoparlante() {
    // dal morsetto del MAX98357 alla tacca della camera dell'altoparlante
    // esce dalla scanalatura della camera, sul fianco destro del tubo
    y_tubo = -(BOX_Y/2 - PARETE) + ALT_TUBO_LUNG;
    for (dz = [-0.9, 0.9])
        filo([[MB_X1 - 9, MB_Y0 + 2, MB_SOPRA + 3], [12, -27, 36 + dz], [28.5, -29, 36 + dz],
              [28.5, y_tubo + 1, 36 + dz], [23, y_tubo + 1, 36 + dz]], d = 1.2);
}

module cuffie() {
    // L, R e massa dal PCM5102A al jack, piu' il contatto di rilevamento verso il GPIO 16
    for (i = [0 : 2])
        filo([[MB_X1 - 1, 8 + 3*i, MB_SOPRA + 4], [8, 30 + 2*i, 30], [36, 50, 26],
              [JK_X - 2 + 2*i, BOX_Y/2 - PARETE - 5, JK_Z - JK_H/2 - 3], [JK_X - 2 + 2*i, BOX_Y/2 - PARETE - 5, JK_Z - JK_H/2]]);
    filo([[JK_X + 3, BOX_Y/2 - PARETE - 9, JK_Z - JK_H/2], [JK_X + 3, BOX_Y/2 - PARETE - 9, JK_Z - JK_H/2 - 3],
          [34, 47, 30], [-24, 38, 34], [-28, 34, MB_SOPRA]]);
}

// ---------- LED di stato: 3,3 V, massa e dati sul GPIO 13 ----------
module led() {
    filo([[LEDV0_X, LEDV0_Y, BOX_Z - LEDV0_FINESTRA - LEDV0_ALT - 0.5], [LEDV0_X - 4, LEDV0_Y + 2, 80],
          [-22, -40, 66], [MB_X0 + 6, MB_Y0 + 6, 46], [MB_X0 + 6, MB_Y0 + 6, MB_SOPRA]], d = 2.4);
}

// ---------- orologio DS3231: dai Dupont sul retro del modulo, sopra il
// portabatteria e sotto la millefori, fino a A7, A6, K1 e la linea GND ----------
module orologio() {
    y_dup = DS_CY + DS_L/2 + 2 + DUPONT_H;
    z_dup = FONDO_SP + DS_ALZO + DS_SP + 1.3;
    arrivi = [[mb_x(1), mb_y(7)], [mb_x(1), mb_y(6)], [mb_x(11), mb_y(1)], [mb_x(3), mb_y(23)]];
    for (i = [0 : 3])
        filo([[DS_CX - 3 + 2*i, y_dup, z_dup], [DS_CX - 6 + 2*i, y_dup + 2, 27],
              [BATT_X, 38 + i, 27], [-6, 36 + i, 21.5], [mb_x(12), arrivi[i][1], 21.5],
              [arrivi[i][0], arrivi[i][1], 21.5], [arrivi[i][0], arrivi[i][1], MB_SOTTO]], d = 1.2);
}

// ---------- fasci verso la scocca ----------
module rc522() {
    x = NFC_X + RC_SPOSTA_X - RC_X/2 + 2.5;
    filo([[x, NFC_Y, BOX_Z - TOP_SP - 1 - RC_SP - 16.5], [x - 4, NFC_Y - 2, 62], [MB_X0 + 2, 26, 46],
          [(mb_x(12) + mb_x(18))/2, mb_y(10) + 6, 50],
          [(mb_x(12) + mb_x(18))/2, mb_y(10), MB_SOPRA + PIN_PLASTICA + DUPONT_H]], d = 3.5);
}

module tasti() {
    pos = concat([for (x = ARC_FILA_ALTA_X)  [x, ARC_FILA_ALTA_Z]],
                 [for (x = ARC_FILA_BASSA_X) [x, ARC_FILA_BASSA_Z]]);
    // i fili salgono dietro ogni tasto e passano sopra il tubo
    // dell'altoparlante (che arriva a z = 62), poi scendono a sinistra
    raccolta = [-36, -46, 67];
    for (p = pos)
        filo([[p[0], -BOX_Y/2 + PARETE + 9, p[1]], [p[0], -BOX_Y/2 + PARETE + 15, p[1]],
              [p[0], -47, 67], raccolta], d = 2.2);
    filo([raccolta, [-36, MB_Y0 + 4, 40], [-36, MB_Y0 + 4, MB_SOPRA]], d = 3.5);
}

if (gruppo == "tutti" || gruppo == "rosso") rosso();
if (gruppo == "tutti" || gruppo == "nero") nero();
if (gruppo == "tutti" || gruppo == "partitore") partitore();
if (gruppo == "tutti" || gruppo == "altoparlante") altoparlante();
if (gruppo == "tutti" || gruppo == "cuffie") cuffie();
if (gruppo == "tutti" || gruppo == "rc522") rc522();
if (gruppo == "tutti" || gruppo == "tasti") tasti();
if (gruppo == "tutti" || gruppo == "led") led();
if (gruppo == "tutti" || gruppo == "orologio") orologio();
