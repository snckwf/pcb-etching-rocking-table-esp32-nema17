// dima_foratura_base.scad — dima di foratura per una base in LEGNO al posto
// di base_stampata.stl (che su stampanti lente richiede troppe ore: e' un
// blocco 360x415x12mm a griglia). Questa dima e' un solo pezzo, SOTTILISSIMO
// (sp_dima = 0,6mm, 3 strati da 0,2: richiesta dell'utente 2026-10-26): e'
// una MASCHERA DI TRACCIATURA + sagoma di taglio, non una boccola di
// foratura e non una parte strutturale. Stampa in poco tempo.
//
// USO:
//  1. Taglia il pannello di legno a 360x415mm: il perimetro esterno di
//     questa dima E' la sagoma (appoggiala sul legno, traccia il contorno,
//     taglia con sega/pantografo).
//  2. Appoggia la dima sul pannello tagliato, allineata ai 4 bordi (stessa
//     forma esatta, combacia).
//  3. Fissala con nastro di carta e SEGNA il centro di ogni foro col
//     punteruolo (i fori hanno il diametro finale: 4.5mm per le M4, 3.4mm
//     per le M3 della scatola). Togli la dima e trapana sui segni. A 0,6mm
//     NON fa da boccola: la punta la sfonderebbe.
//  4. Riferimento completo con quote e legenda dei 4 gruppi di fori:
//     immagini/dima_foratura_base.png (generato da dima_foratura_base.py).
//
// Le quote (posizioni fori, y_cerniera/y_motore/x_vano_c/x_finecorsa/ecc.)
// DEVONO restare identiche a base_stampata.scad: se cambi lì i parametri,
// cambia anche qui. Tutte le misure in mm.

/* [Sagoma pannello — identica a base_stampata.scad] */
mecc_x = 360;             // larghezza zona meccanismo
mecc_y = 320;             // lunghezza zona meccanismo (y da -160 a +160)
vano_elettronica_y = 95;  // estensione in -Y per il vano elettronica
base_x = mecc_x;                        // 360
y_base_max =  mecc_y/2;                 // +160
y_base_min = -(mecc_y/2 + vano_elettronica_y); // -255
base_y = y_base_max - y_base_min;       // 415

/* [Dima — spessore e telaio] */
sp_dima         = 0.6;  // spessore: 3 strati da 0,2mm. Maschera di tracciatura, non boccola
sp_bordo        = 6;    // larghezza del perimetro esterno (= linea di taglio del pannello)
passo_nervatura = 60;   // passo delle nervature interne di irrigidimento
sp_nervatura    = 4;

/* [Cuscinetto perno — supporto_cerniera.scad] */
y_cerniera    = 144;
larg_base_c   = 34;
prof_base_c   = 24;
foro_vite_M4  = 4.5;
pad_cerniera_x = larg_base_c + 6;
pad_cerniera_y = prof_base_c + 6;

/* [Staffa motore — supporto_motore_nema17.scad] */
y_motore      = -160;
larg_piastra  = 60;
prof_piede    = 34;
pad_motore_x  = larg_piastra + 6;
pad_motore_y  = prof_piede + 6;

/* [Supporti finecorsa KW3A — rail_finecorsa.scad] */
x_finecorsa     = 147;
y_finecorsa     = -70;
rail_piede_x    = 30;
rail_piede_y    = 26;
rail_piede_yc   = 5;
rail_foro_dx    = 10;
rail_foro_dy    = 8;
pad_fc_x        = rail_piede_x + 6;
pad_fc_y        = rail_piede_y + 6;

/* [Vano elettronica — scatola_elettronica.scad, flangia] */
scat_larghezza  = 110;
scat_profondita = 80;
sp_bordo_fl     = 6;
inset_flangia   = 8;
foro_flangia_M3 = 3.4;
// REVISIONE 2026-10-26: scatola spostata a DESTRA (x_vano_c 100 -> 112) per
// stare lontana dalla staffa del motore, e centrata in Y nel suo vano: prima
// l'origine era sul bordo esterno della base (y_vano_out) e la flangia
// sporgeva 6mm oltre il bordo. Ora il corpo scatola parte da y_scat0.
x_vano_c   = 112;
y_vano_out = -(mecc_y/2 + vano_elettronica_y); // -245
y_vano_in  = -mecc_y/2;                         // -160
pad_vano_x = scat_larghezza + 2*sp_bordo_fl + 2;
pad_vano_y = scat_profondita + 2*sp_bordo_fl + 2;
y_vano_c   = (y_vano_out + y_vano_in)/2;        // -207.5
y_scat0    = y_vano_c - scat_profondita/2;      // -247.5: bordo esterno del corpo scatola

/* [Qualità] */
$fn = 32;

module bordo() {
    // solo perimetro (telaio), non un pannello pieno: risparmia filamento e
    // tempo di stampa, la sagoma esterna resta comunque quella di taglio
    difference() {
        translate([-base_x/2, y_base_min, 0])
            cube([base_x, base_y, sp_dima]);
        translate([-base_x/2+sp_bordo, y_base_min+sp_bordo, -0.5])
            cube([base_x-2*sp_bordo, base_y-2*sp_bordo, sp_dima+1]);
    }
}

module griglia() {
    // nervature piatte (stesso spessore sp_dima, non rilevate) solo per
    // irrigidire il tampone e collegare i pattini forati al telaio esterno
    n_x = floor(base_x/passo_nervatura);
    n_y = floor(base_y/passo_nervatura);
    for (i = [1:n_x])
        translate([-base_x/2 + i*base_x/(n_x+1) - sp_nervatura/2, y_base_min, 0])
            cube([sp_nervatura, base_y, sp_dima]);
    for (j = [1:n_y])
        translate([-base_x/2, y_base_min + j*base_y/(n_y+1) - sp_nervatura/2, 0])
            cube([base_x, sp_nervatura, sp_dima]);
}

module pattino(cx, cy, lx, ly) {
    translate([cx-lx/2, cy-ly/2, 0]) cube([lx, ly, sp_dima]);
}

// --- fori cuscinetto cerniera (identico a base_stampata.scad) ---
module fori_cerniera() {
    dx = larg_base_c/2 - 7;
    dy = prof_base_c/2 - 7;
    for (x = [-dx, dx])
        for (y = [-dy, dy])
            translate([x, y_cerniera+y, -0.5]) cylinder(d=foro_vite_M4, h=sp_dima+1, $fn=24);
}

// --- fori staffa motore (identico a base_stampata.scad) ---
module fori_motore() {
    dx = larg_piastra/2 - 8;
    dy = prof_piede - 8;
    for (x = [-dx, dx])
        translate([x, y_motore+dy, -0.5]) cylinder(d=foro_vite_M4, h=sp_dima+1, $fn=24);
}

// --- fori flangia scatola elettronica (identico a base_stampata.scad) ---
module fori_vano() {
    ox = x_vano_c - scat_larghezza/2;
    oy = y_scat0;
    for (x = [-sp_bordo_fl+inset_flangia, scat_larghezza+sp_bordo_fl-inset_flangia])
        for (y = [-sp_bordo_fl+inset_flangia, scat_profondita+sp_bordo_fl-inset_flangia])
            translate([ox+x, oy+y, -0.5]) cylinder(d=foro_flangia_M3, h=sp_dima+1, $fn=24);
}

// --- fori supporti finecorsa, 2 lati (identico a base_stampata.scad) ---
module fori_finecorsa() {
    for (sx = [-1, 1])
        for (x = [-rail_foro_dx, rail_foro_dx])
            for (y = [-rail_foro_dy, rail_foro_dy])
                translate([sx*x_finecorsa + x, y_finecorsa + rail_piede_yc + y, -0.5])
                    cylinder(d=foro_vite_M4, h=sp_dima+1, $fn=24);
}

difference() {
    union() {
        bordo();
        griglia();
        pattino(0, y_cerniera, pad_cerniera_x, pad_cerniera_y);
        pattino(0, y_motore + prof_piede/2 - 4, pad_motore_x, pad_motore_y + 8);
        pattino(x_vano_c, y_vano_c, pad_vano_x, pad_vano_y);
        pattino(x_finecorsa, y_finecorsa + rail_piede_yc, pad_fc_x, pad_fc_y);
        pattino(-x_finecorsa, y_finecorsa + rail_piede_yc, pad_fc_x, pad_fc_y);
    }
    fori_cerniera();
    fori_motore();
    fori_vano();
    fori_finecorsa();
}
