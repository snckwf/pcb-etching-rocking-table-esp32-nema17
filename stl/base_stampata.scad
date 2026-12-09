// base_stampata.scad — base fissa stampata in 3D, pezzo unico.
// Sostituisce il pannello in legno/alluminio: TUTTA la struttura ora è stampata.
// Stessa logica "a waffle" di piano_stampato.scad (pelle + nervature) per non
// sprecare filamento/tempo su un pannello grande, con pattini pieni nei punti
// di fissaggio dei pezzi imbullonati sopra:
//  - supporto_cerniera.stl (cuscinetto libero del perno) a y = y_cerniera
//  - supporto_motore_nema17.stl (staffa motore) a y = y_motore
//  - scatola_elettronica_corpo.stl (elettronica INTEGRATA nella base, non più
//    separata: vano dedicato oltre la staffa motore, dal lato opposto alla
//    cerniera, fuori dall'ingombro del piano mobile)
//  - rail_finecorsa.stl x2 (uno specchiato) alle estremità X del piano, con
//    canalina cavi a "T" verso la scatola elettronica
//
// RICHIEDE un piano di stampa >= 360x410mm (Kobra 3 Max 420x420mm — stessa
// stampante già necessaria per piano_stampato.stl). Non entra nella Kobra
// normale (220x220) né nella i3 Mega (210x210).
//
// ORIENTAMENTO DI STAMPA: come piano_stampato.stl — pelle liscia a contatto col
// piatto (diventa il fondo della base, dove vanno i piedini), nervature verso
// l'alto, aperte: nessun supporto necessario. Qui NON serve capovolgere nulla:
// si stampa e si usa nello stesso verso (i pezzi si avvitano sul lato nervato,
// che diventa così il "sopra" della base — le nervature restano a vista, non
// tocca nulla di importante).
//
// Tutte le quote sono coerenti con blocco_perno_piano.scad, supporto_cerniera.scad,
// supporto_motore_nema17.scad, scatola_elettronica.scad e assembly_scad/assemblaggio.scad.
// Tutte le misure in mm.

/* [Base] */
mecc_x = 360;             // larghezza zona meccanismo (invariata dalla versione precedente)
mecc_y = 320;             // lunghezza zona meccanismo (invariata: y da -160 a +160)
vano_elettronica_y = 95;  // estensione in -Y per il vano elettronica (oltre la staffa motore) — tarata sulla flangia della scatola (profondita 80 + 2x6 bordo flangia = 92, +3 margine). Cresciuta da 85: la scatola si e' allargata (profondita 70->80) per la basetta 90x70mm col modulo LM2596.
base_x = mecc_x;                        // 360
y_base_max =  mecc_y/2;                 // +160, bordo lato cerniera (invariato)
y_base_min = -(mecc_y/2 + vano_elettronica_y); // -255, nuovo bordo oltre il vano elettronica
base_y = y_base_max - y_base_min;       // 415 -> entra ancora nella Kobra 3 Max (420x420), margine ridotto a 5mm
sp_pelle    = 3;
h_nervature = 9;          // altezza nervature (spessore totale ~12mm: base più sollecitata a compressione che a flessione)
sp_totale   = sp_pelle + h_nervature;

/* [Griglia nervature] */
passo_nervatura = 50;
sp_nervatura    = 3;
sp_bordo        = 5;

/* [Cuscinetto perno — supporto_cerniera.scad] */
y_cerniera    = 144;          // stessa quota di assemblaggio.scad
larg_base_c   = 34;           // = larg_base in supporto_cerniera.scad
prof_base_c   = 24;           // = prof_base in supporto_cerniera.scad
foro_vite_M4  = 4.5;
pad_cerniera_x = larg_base_c + 6;
pad_cerniera_y = prof_base_c + 6;

/* [Staffa motore — supporto_motore_nema17.scad] */
y_motore      = -160;         // = y_motore_piastra in assemblaggio.scad (bordo base)
larg_piastra  = 60;           // = larg_piastra in supporto_motore_nema17.scad
prof_piede    = 34;           // = prof_piede in supporto_motore_nema17.scad
pad_motore_x  = larg_piastra + 6;
pad_motore_y  = prof_piede + 6;

/* [Supporti finecorsa KW3A — rail_finecorsa.scad + carrello_finecorsa.scad] */
// NUOVO meccanismo (sostituisce la vecchia staffa/camma a pendolo vicino alla
// cerniera, scartata su feedback esplicito dell'utente — vedi
// stl/archivio_finecorsa_pendolo/): 2 guide verticali indipendenti avvitate
// DIRETTAMENTE sulla base, in corrispondenza delle estremità X del piano
// (dove l'escursione verticale per un dato angolo di inclinazione è massima,
// essendo la cerniera sull'asse Y). Ogni guida porta un carrello scorrevole
// (bloccato con 1 vite M4 in un'asola verticale) su cui è avvitato lo switch
// KW3A: si sceglie l'altezza facendo scorrere il carrello, per tarare
// l'angolo di intervento. Stesso pezzo per i 2 lati (pattino/fori simmetrici
// in X, nessun mirror necessario per i fori quadrati di fissaggio).
x_finecorsa     = 147;    // vicino al bordo del piano (piano_x/2 = 150)
y_finecorsa     = -70;    // da confermare in fase di montaggio insieme all'utente
rail_piede_x    = 30;     // = piede_x in rail_finecorsa.scad
rail_piede_y    = 26;     // = piede_y in rail_finecorsa.scad
rail_piede_yc   = 5;      // = post_y/2 in rail_finecorsa.scad: offset Y del piede
                           // rispetto al punto di riferimento (fronte guida) della guida
rail_foro_dx    = 10;      // = foro_piede_dx in rail_finecorsa.scad
rail_foro_dy    = 8;       // = foro_piede_dy in rail_finecorsa.scad
pad_fc_x        = rail_piede_x + 6;
pad_fc_y        = rail_piede_y + 6;

/* [Canalina cavi finecorsa -> scatola elettronica] */
// canalina a "T" con coperchio a scatto (coprifilo_finecorsa.scad, stampare 3
// pezzi con -D 'LUNGHEZZA=...' — vedi lunghezze in fondo al file): dai 2
// supporti finecorsa (sinistro e destro) fino al foro passacavi esistente sul
// retro della scatola elettronica (y_canale_fine = y_vano_out + scat_profondita,
// calcolato più sotto), passando per un giunto a T in x_canale_giunto.
// x_canale_giunto e' definito piu' sotto, dopo x_vano_c: deve cadere sul foro
// cavi posteriore della scatola, che si e' spostata.
largh_canale   = 10;
sp_parete_c    = 2;
h_parete_c     = 8;
sp_labbro      = 1.2;
spor_labbro    = 1.1;
largh_est_c    = largh_canale + 2*sp_parete_c;
margine_giunto = largh_est_c/2;

/* [Vano elettronica — scatola_elettronica.scad, flangia] */
scat_larghezza  = 110;
scat_profondita = 80;  // = profondita in scatola_elettronica.scad (cresciuta da 70 per la basetta 90x70mm + LM2596)
sp_bordo_fl     = 6;
inset_flangia   = 8;
foro_flangia_M3 = 3.4;
// il vano è SPOSTATO LATERALMENTE (x_vano_c) rispetto al centro: il corpo del
// motore NEMA17 sporge ~40mm oltre la sua staffa (oltre y_motore, fuori dalla
// base, a sbalzo) — se il vano fosse centrato in X ci finirebbe dentro. Spostato
// di lato lascia libera la zona del motore (x: -21..21) con margine.
// Il pannello frontale della scatola resta rivolto verso il bordo esterno (-Y).
// REVISIONE 2026-10-26: scatola spostata a DESTRA (x_vano_c 100 -> 112) per
// stare lontana dalla staffa del motore, e centrata in Y nel suo vano: prima
// l'origine era sul bordo esterno della base (y_vano_out) e la flangia
// sporgeva 6mm oltre il bordo. Ora il corpo scatola parte da y_scat0.
x_vano_c   = 112;                                // centro vano in X: flangia 51..173, staffa motore -30..30
y_vano_out = -(mecc_y/2 + vano_elettronica_y);  // -245: bordo esterno base
y_vano_in  = -mecc_y/2;                          // -160: confine con la zona meccanismo
pad_vano_x = scat_larghezza + 2*sp_bordo_fl + 2;
pad_vano_y = scat_profondita + 2*sp_bordo_fl + 2;
y_vano_c   = (y_vano_out + y_vano_in)/2;         // -207.5: centro del vano
y_scat0    = y_vano_c - scat_profondita/2;       // -247.5: bordo esterno del CORPO scatola (flangia -253.5)
// La canalina si ferma al BORDO DELLA FLANGIA della scatola (prima entrava
// sotto la flangia e 7mm dentro l'impronta della scatola: collisione). I cavi
// escono dalla canalina e salgono nel foro Ø10 sul retro, 6mm piu' in la'.
y_canale_fine = y_scat0 + scat_profondita + sp_bordo_fl + 0.5;   // -161.0
x_canale_giunto = x_vano_c - scat_larghezza/2 + 20;  // 77: sotto il foro cavi (foro_mecc_cx=20 in scatola_elettronica.scad)

/* [Piedini] */
d_piedino = 20;   // diametro di riferimento per piedini adesivi in gomma (nessun foro necessario)
inset_piedino = 18;

/* [Qualità] */
$fn = 32;

module pelle() {
    translate([-base_x/2, y_base_min, 0])
        cube([base_x, base_y, sp_pelle]);
}

module bordo() {
    difference() {
        translate([-base_x/2, y_base_min, sp_pelle])
            cube([base_x, base_y, h_nervature]);
        translate([-base_x/2+sp_bordo, y_base_min+sp_bordo, sp_pelle-0.5])
            cube([base_x-2*sp_bordo, base_y-2*sp_bordo, h_nervature+1]);
    }
}

module griglia() {
    n_x = floor(base_x/passo_nervatura);
    n_y = floor(base_y/passo_nervatura);
    for (i = [1:n_x])
        translate([-base_x/2 + i*base_x/(n_x+1) - sp_nervatura/2, y_base_min+sp_bordo, sp_pelle])
            cube([sp_nervatura, base_y-2*sp_bordo, h_nervature]);
    for (j = [1:n_y])
        translate([-base_x/2+sp_bordo, y_base_min + j*base_y/(n_y+1) - sp_nervatura/2, sp_pelle])
            cube([base_x-2*sp_bordo, sp_nervatura, h_nervature]);
}

module pattino(cx, cy, lx, ly) {
    translate([cx-lx/2, cy-ly/2, sp_pelle])
        cube([lx, ly, h_nervature]);
}

// --- fori cuscinetto cerniera (replica fori_base() di supporto_cerniera.scad) ---
module fori_cerniera() {
    dx = larg_base_c/2 - 7;
    dy = prof_base_c/2 - 7;
    for (x = [-dx, dx])
        for (y = [-dy, dy])
            translate([x, y_cerniera+y, -0.5]) cylinder(d=foro_vite_M4, h=sp_totale+1, $fn=24);
}

// --- fori staffa motore (replica fori_piede() di supporto_motore_nema17.scad) ---
// nota: nel file originale i 2 fori sono a y_local = prof_piede-8 (non simmetrici),
// con y_local=0 coincidente con y_motore
module fori_motore() {
    dx = larg_piastra/2 - 8;
    dy = prof_piede - 8;
    for (x = [-dx, dx])
        translate([x, y_motore+dy, -0.5]) cylinder(d=foro_vite_M4, h=sp_totale+1, $fn=24);
}

// --- fori flangia scatola elettronica (replica flangia() di scatola_elettronica.scad) ---
module fori_vano() {
    // la scatola ha origine locale nel suo angolo; qui è centrata su x_vano_c
    ox = x_vano_c - scat_larghezza/2;
    oy = y_scat0;
    for (x = [-sp_bordo_fl+inset_flangia, scat_larghezza+sp_bordo_fl-inset_flangia])
        for (y = [-sp_bordo_fl+inset_flangia, scat_profondita+sp_bordo_fl-inset_flangia])
            translate([ox+x, oy+y, -0.5]) cylinder(d=foro_flangia_M3, h=sp_totale+1, $fn=24);
}

// --- fori supporti finecorsa (replica fori_piede() di rail_finecorsa.scad,
// ripetuta sui 2 lati: pattern simmetrico in X, nessun mirror necessario) ---
module fori_finecorsa() {
    for (sx = [-1, 1])
        for (x = [-rail_foro_dx, rail_foro_dx])
            for (y = [-rail_foro_dy, rail_foro_dy])
                translate([sx*x_finecorsa + x, y_finecorsa + rail_piede_yc + y, -0.5])
                    cylinder(d=foro_vite_M4, h=sp_totale+1, $fn=24);
}

// --- canalina cavi (finecorsa -> scatola elettronica), a "T": 2 tratti lungo X
// (dai 2 supporti fino al giunto x_canale_giunto) + 1 tratto lungo Y (giù fino
// al retro della scatola) — coperchi a scatto separati, coprifilo_finecorsa.scad
module canale_dritto(lunghezza) {
    union() {
        translate([0, -largh_est_c/2, sp_totale]) cube([lunghezza, sp_parete_c, h_parete_c]);
        translate([0, largh_est_c/2 - sp_parete_c, sp_totale]) cube([lunghezza, sp_parete_c, h_parete_c]);
        translate([0, -largh_est_c/2, sp_totale + h_parete_c - sp_labbro])
            cube([lunghezza, sp_parete_c + spor_labbro, sp_labbro]);
        translate([0, largh_est_c/2 - sp_parete_c - spor_labbro, sp_totale + h_parete_c - sp_labbro])
            cube([lunghezza, sp_parete_c + spor_labbro, sp_labbro]);
    }
}

module canalina() {
    // ramo destro: da (x_finecorsa, y_finecorsa) verso -X fino al giunto
    translate([x_finecorsa, y_finecorsa, 0]) rotate([0,0,180])
        canale_dritto((x_finecorsa - x_canale_giunto) + margine_giunto);
    // ramo sinistro: da (-x_finecorsa, y_finecorsa) verso +X fino al giunto
    translate([-x_finecorsa, y_finecorsa, 0])
        canale_dritto((x_finecorsa + x_canale_giunto) + margine_giunto);
    // tronco: dal giunto verso -Y fino al retro della scatola elettronica
    translate([x_canale_giunto, y_finecorsa, 0]) rotate([0,0,-90])
        canale_dritto(y_finecorsa - y_canale_fine);   // niente margine in fondo: non deve entrare sotto la flangia
}

difference() {
    union() {
        pelle();
        bordo();
        griglia();
        pattino(0, y_cerniera, pad_cerniera_x, pad_cerniera_y);
        pattino(0, y_motore + prof_piede/2 - 4, pad_motore_x, pad_motore_y + 8); // pattino leggermente allungato sotto il piede
        pattino(x_vano_c, y_vano_c, pad_vano_x, pad_vano_y);
        pattino(x_finecorsa, y_finecorsa + rail_piede_yc, pad_fc_x, pad_fc_y);
        pattino(-x_finecorsa, y_finecorsa + rail_piede_yc, pad_fc_x, pad_fc_y);
        canalina();
    }
    fori_cerniera();
    fori_motore();
    fori_vano();
    fori_finecorsa();
}
