// supporto_motore_nema17.scad — staffa per fissare uno stepper NEMA17 in asse
// con la cerniera (azionamento diretto, senza eccentrico/biella).
// Il motore va imbullonato con 4 viti M3 sulla faccia verticale; il suo albero
// si accoppia al perno della cerniera (tondino 6mm) tramite un giunto rigido/
// flessibile 5x6mm acquistato (NON stampato: più affidabile con le inversioni
// di rotazione continue dell'oscillazione).
//
// IMPORTANTE: "altezza_asse" deve essere IDENTICO al parametro "altezza_foro"
// di supporto_cerniera.scad, altrimenti l'albero motore e il perno cerniera
// non risultano allineati e il giunto lavora storto.
// Tutte le misure in mm.

/* [NEMA17] */
lato_nema        = 42.3;   // lato del corpo motore (per il riscontro visivo/ingombro)
interasse_fori   = 31.0;   // interasse standard fori di fissaggio NEMA17 (quadrato)
foro_vite_M3     = 3.4;    // fori passanti per viti M3 di fissaggio motore
d_boss_albero    = 24;     // foro centrale: clearance per il boss/albero sporgente del motore

/* [Geometria staffa] */
altezza_asse   = 30;    // altezza asse motore/cerniera da terra — DEVE combaciare con supporto_cerniera.scad
larg_piastra   = 60;    // lato della piastra verticale (> lato_nema per margine)
sp_piastra     = 5;     // spessore piastra verticale
prof_piede     = 34;    // profondità del piede di base (in direzione opposta al motore)
sp_piede       = 6;     // spessore piede di base
foro_vite_M4   = 4.5;   // fori fissaggio del piede alla base in legno
d_testa_svasa  = 9;
sp_nervatura   = 5;     // spessore delle nervature di rinforzo laterali

/* [Qualità] */
$fn = 64;

module foro_svasato(d_vite=4.5, d_testa=9, h=20) {
    cylinder(d=d_vite, h=h, $fn=32);
    translate([0,0,-0.01]) cylinder(d1=d_testa, d2=d_vite, h=(d_testa-d_vite)/2, $fn=32);
}

altezza_piastra = altezza_asse + lato_nema/2 + 6;

module piastra() {
    // piastra verticale nel piano XZ, spessore lungo Y, base a Y=0..sp_piastra
    translate([-larg_piastra/2, 0, 0])
        cube([larg_piastra, sp_piastra, altezza_piastra]);
}

module piede() {
    translate([-larg_piastra/2, 0, 0])
        cube([larg_piastra, prof_piede, sp_piede]);
}

module nervatura(x_pos) {
    // cuneo triangolare (prisma) tra piastra (y=0) e piede (z=0..sp_piede),
    // costruito con polyhedron per evitare ambiguità di rotazione.
    D = prof_piede;                          // profondità (lungo Y)
    H = min(altezza_asse, prof_piede - 4);   // altezza (lungo Z)
    pts = [
        [0,0,0], [0,D,0], [0,0,H],                          // faccia anteriore x=0
        [sp_nervatura,0,0], [sp_nervatura,D,0], [sp_nervatura,0,H]  // faccia posteriore
    ];
    faces = [
        [0,1,2],       // faccia x=0
        [3,5,4],       // faccia x=sp_nervatura
        [0,3,4,1],     // faccia inferiore (z=0)
        [1,4,5,2],     // ipotenusa
        [2,5,3,0]      // faccia laterale (y=0)
    ];
    translate([x_pos,0,0]) polyhedron(points=pts, faces=faces);
}

module fori_motore() {
    for (x = [-interasse_fori/2, interasse_fori/2])
        for (z = [altezza_asse-interasse_fori/2, altezza_asse+interasse_fori/2])
            translate([x, -1, z])
                rotate([-90,0,0])
                    cylinder(d=foro_vite_M3, h=sp_piastra+2, $fn=32);
}

module foro_albero() {
    translate([0,-1,altezza_asse])
        rotate([-90,0,0])
            cylinder(d=d_boss_albero, h=sp_piastra+2, $fn=$fn);
}

module fori_piede() {
    dx = larg_piastra/2 - 8;
    dy = prof_piede - 8;
    for (x = [-dx, dx])
        translate([x, dy, -0.5])
            foro_svasato(d_vite=foro_vite_M4, d_testa=d_testa_svasa, h=sp_piede+1);
}

difference() {
    union() {
        piastra();
        piede();
        nervatura(-larg_piastra/2 + 2);
        nervatura(larg_piastra/2 - 2 - sp_nervatura);
    }
    fori_motore();
    foro_albero();
    fori_piede();
}
