// piano_stampato.scad — piano mobile stampato in 3D, pezzo unico.
// Struttura a "waffle": pelle liscia + nervature incrociate + pattini pieni
// nei punti di fissaggio, invece di un blocco pieno (troppo peso/tempo/ritiro
// su un pannello 300x250mm).
//
// RICHIEDE un piano di stampa >= 300x250mm (es. Kobra 3 Max 420x420mm).
// NON entra nella Kobra "normale" (220x220) né nella i3 Mega (210x210).
//
// ORIENTAMENTO DI STAMPA: stampa così come modellato — pelle liscia (sp_pelle)
// a diretto contatto col piatto = superficie perfettamente liscia e piana,
// nervature verso l'alto e aperte in cima: NESSUN supporto necessario.
// MONTAGGIO: capovolgi il pezzo finito (rotazione 180° su un asse orizzontale).
// La pelle liscia diventa la faccia SUPERIORE su cui appoggia la bacinella;
// le nervature restano rivolte verso il basso, verso cerniera/meccanismo —
// esattamente come un piano in legno con nervature di irrigidimento sotto.
//
// Punti di fissaggio (quote allineate a blocco_perno_piano.scad, fermo_bacinella.scad
// e a immagini/assembly_scad/assemblaggio.scad):
//  - 2x pattino pieno per blocco_perno_piano.stl, a y = ±110, x = 0
//  - 4x ROTAIA (una per lato) per fermo_bacinella.stl, ciascuna con 5 coppie di
//    fori pre-stampate a passo 10mm: sposta il fermo su qualunque posizione
//    della sua rotaia e riavvitalo, per adattarsi a bacinelle di misure
//    diverse (circa 184-264mm x 118-198mm) invece di un'unica misura fissa —
//    vedi sezione "Fissaggio fermo_bacinella" sotto. Preferite ai fori tondi
//    fissi (misura unica) E alle asole continue (le viti autofilettanti non
//    fanno presa in un'asola: serve un foro tondo pilota preciso).
// Tutte le misure in mm.

/* [Piano] */
piano_x     = 300;
piano_y     = 250;
sp_pelle    = 3;      // spessore pelle liscia (a contatto col piatto in stampa)
h_nervature = 11;     // altezza nervature/pattini sopra la pelle
sp_totale   = sp_pelle + h_nervature;  // spessore complessivo finito (~14mm)

/* [Griglia nervature] */
passo_nervatura = 50;   // interasse celle waffle
sp_nervatura    = 3;    // spessore pareti nervatura
sp_bordo        = 5;    // spessore perimetro esterno

/* [Fissaggio blocco_perno_piano — vedi blocco_perno_piano.scad] */
y_blocco       = 110;   // ±110, come in assemblaggio.scad (y_blocco1/y_blocco2)
pad_blocco_x   = 26;    // profondita blocco (24) + margine
pad_blocco_y   = 22;    // larghezza blocco (20) + margine
foro_blocco_M4 = 4.2;   // foro pilota per vite autofilettante M4
foro_blocco_dy = 4;     // = larghezza_blocco/2 - 6 = 20/2-6

/* [Fissaggio fermo_bacinella — vedi fermo_bacinella.scad] */
// ROTAIE con posizioni multiple invece di 4 pattini a misura fissa: ogni
// rotaia è un pattino allungato con una coppia di fori per ciascuna misura
// di bacinella in fb_x_opzioni / fb_y_opzioni (passo 10mm). fb_x_opzioni
// vale per le rotaie sinistra/destra (misura X della bacinella), fb_y_opzioni
// per quelle davanti/dietro (misura Y). bacinella_x/y sotto restano solo
// come riferimento della misura "di serie" (non usate nei calcoli).
bacinella_x  = 250;   // riferimento — la piu' vicina disponibile è fb_x=125 (bacinella 244mm)
bacinella_y  = 200;   // riferimento — la piu' vicina disponibile è fb_y=102 (bacinella 198mm)
fb_off       = 3;       // stesso offset usato in assemblaggio.scad (bacinella/2 + fb_off = fb_x/fb_y)
pad_fermo_l  = 34;      // >= larg_base (28) + margine — larghezza rotaia sul lato corto
pad_fermo_w  = 26;      // >= prof_base (22) + margine — larghezza rotaia sul lato corto
foro_fermo_M4 = 4.2;
foro_fermo_dx = 7;      // = larg_base/2 - 7 (interasse fori del singolo fermo, invariato)

// posizioni disponibili (passo 10mm): coprono bacinelle da 184 a 264mm (X)
// e da 118 a 198mm (Y) — vedi fb = bacinella/2 + fb_off
fb_x_opzioni = [95, 105, 115, 125, 135];   // rotaie sinistra/destra
fb_y_opzioni = [62, 72, 82, 92, 102];      // rotaie davanti/dietro

/* [Qualità] */
$fn = 32;

rail_x_lo = min(fb_x_opzioni) - pad_fermo_w/2;
rail_x_hi = max(fb_x_opzioni) + pad_fermo_w/2;
rail_y_lo = min(fb_y_opzioni) - pad_fermo_w/2;
rail_y_hi = max(fb_y_opzioni) + pad_fermo_w/2;

module pelle() {
    translate([-piano_x/2, -piano_y/2, 0])
        cube([piano_x, piano_y, sp_pelle]);
}

module bordo() {
    difference() {
        translate([-piano_x/2, -piano_y/2, sp_pelle])
            cube([piano_x, piano_y, h_nervature]);
        translate([-piano_x/2+sp_bordo, -piano_y/2+sp_bordo, sp_pelle-0.5])
            cube([piano_x-2*sp_bordo, piano_y-2*sp_bordo, h_nervature+1]);
    }
}

module griglia() {
    n_x = floor(piano_x/passo_nervatura);
    n_y = floor(piano_y/passo_nervatura);
    for (i = [1:n_x])
        translate([-piano_x/2 + i*piano_x/(n_x+1) - sp_nervatura/2, -piano_y/2+sp_bordo, sp_pelle])
            cube([sp_nervatura, piano_y-2*sp_bordo, h_nervature]);
    for (j = [1:n_y])
        translate([-piano_x/2+sp_bordo, -piano_y/2 + j*piano_y/(n_y+1) - sp_nervatura/2, sp_pelle])
            cube([piano_x-2*sp_bordo, sp_nervatura, h_nervature]);
}

module pattino(cx, cy, lx, ly) {
    translate([cx-lx/2, cy-ly/2, sp_pelle])
        cube([lx, ly, h_nervature]);
}

module fori_pattino_blocco(cy) {
    for (dy = [-foro_blocco_dy, foro_blocco_dy])
        translate([0, cy+dy, -0.5]) cylinder(d=foro_blocco_M4, h=sp_totale+1, $fn=24);
}

module fori_pattino_fermo(cx, cy, asse) {
    if (asse == "x")
        for (dx = [-foro_fermo_dx, foro_fermo_dx])
            translate([cx+dx, cy, -0.5]) cylinder(d=foro_fermo_M4, h=sp_totale+1, $fn=24);
    else
        for (dy = [-foro_fermo_dx, foro_fermo_dx])
            translate([cx, cy+dy, -0.5]) cylinder(d=foro_fermo_M4, h=sp_totale+1, $fn=24);
}

// --- rotaie multi-posizione per fermo_bacinella --------------------------
// Sinistra/destra: il fermo è ruotato 90° (interasse fori lungo Y, fisso),
// e scorre in X tra le misure di fb_x_opzioni -> rotaia allungata in X,
// larga pad_fermo_l in Y (come i vecchi pattini fissi).
module rotaia_x(cy, x_da, x_a, larghezza_y) {
    translate([x_da, cy - larghezza_y/2, sp_pelle])
        cube([x_a - x_da, larghezza_y, h_nervature]);
}
// Davanti/dietro: interasse fori lungo X (fisso), il fermo scorre in Y tra
// le misure di fb_y_opzioni -> rotaia allungata in Y, larga pad_fermo_l in X.
module rotaia_y(cx, y_da, y_a, larghezza_x) {
    translate([cx - larghezza_x/2, y_da, sp_pelle])
        cube([larghezza_x, y_a - y_da, h_nervature]);
}

module fori_rotaia_x(segno) {
    // segno=+1 rotaia destra, -1 rotaia sinistra
    for (fx = fb_x_opzioni)
        for (dy = [-foro_fermo_dx, foro_fermo_dx])
            translate([segno*fx, dy, -0.5]) cylinder(d=foro_fermo_M4, h=sp_totale+1, $fn=24);
}

module fori_rotaia_y(segno) {
    // segno=+1 rotaia dietro (+Y), -1 rotaia davanti (-Y)
    for (fy = fb_y_opzioni)
        for (dx = [-foro_fermo_dx, foro_fermo_dx])
            translate([dx, segno*fy, -0.5]) cylinder(d=foro_fermo_M4, h=sp_totale+1, $fn=24);
}

difference() {
    union() {
        pelle();
        bordo();
        griglia();
        // pattini pieni fissaggio blocco_perno_piano (x2)
        pattino(0, -y_blocco, pad_blocco_x, pad_blocco_y);
        pattino(0,  y_blocco, pad_blocco_x, pad_blocco_y);
        // rotaie multi-posizione fissaggio fermo_bacinella (x4)
        rotaia_x(0, rail_x_lo,  rail_x_hi, pad_fermo_l);   // destra
        rotaia_x(0, -rail_x_hi, -rail_x_lo, pad_fermo_l);  // sinistra
        rotaia_y(0, -rail_y_hi, -rail_y_lo, pad_fermo_l);  // davanti
        rotaia_y(0, rail_y_lo,  rail_y_hi, pad_fermo_l);   // dietro
    }
    fori_pattino_blocco(-y_blocco);
    fori_pattino_blocco(y_blocco);
    fori_rotaia_x(1);    // destra
    fori_rotaia_x(-1);   // sinistra
    fori_rotaia_y(-1);   // davanti
    fori_rotaia_y(1);    // dietro
}
