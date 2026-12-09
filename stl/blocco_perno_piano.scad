// blocco_perno_piano.scad — blocchetto da avvitare SOTTO il piano mobile
// Stampare x2, da avvitare sotto il piano in corrispondenza del perno che arriva
// dal motore e prosegue fino a "supporto_cerniera" (l'unico cuscinetto libero,
// dall'altra parte). L'asse del foro è lungo Y, IDENTICO orientamento del foro in
// supporto_cerniera.scad.
//
// CON BARRA FILETTATA M8 + DADI: questi due blocchi vengono SERRATI sul perno con
// dadi/controdadi (rondelle contro le facce esterne dei blocchi) — il piano e il
// perno diventano così un blocco rigido unico che ruota insieme, azionato dal
// motore. Il foro qui sotto resta un foro di passaggio (gioco per infilare
// facilmente il perno): è il serraggio dei dadi, non il foro, a bloccare la
// rotazione relativa piano/perno. Metti un frenafiletti (Loctite 243) sui dadi:
// il moto oscillante avanti-indietro tende ad allentarli nel tempo.
//
// IMPORTANTE — coerenza con supporto_cerniera.scad:
// altezza asse foro sopra la base fissa = altezza_foro (in supporto_cerniera.scad, default 30mm).
// Il piano mobile risulterà sospeso a: altezza_foro + dist_foro_da_piano (vedi sotto) dalla base.
// Verifica che questa quota sia > ingombro verticale motore+disco eccentrico prima di stampare tutto.
//
// Consiglio di stampa: asse del foro VERTICALE (perpendicolare al piatto) per un foro
// tondo pulito, poi alesare a punta 8.5-9mm se il perno entra duro.
// Tutte le misure in mm.

/* [Perno cerniera] */
d_perno         = 8;      // diametro nominale perno — 8mm per combaciare col lato "8"
                           // del giunto D20L25 5x8x25mm (5=albero motore, 8=perno cerniera)
gioco_rot       = 0.3;    // gioco scorrevole per lato (rotazione libera)
extra_foro_v    = 0.2;    // extra per fori verticali FDM

/* [Geometria blocco] */
dist_foro_da_piano = 13;  // distanza tra la faccia superiore (contro il piano) e il centro del foro
sporgenza_sotto    = 4;   // materiale sotto il foro (per chiudere il tubo del foro)
larghezza       = 20;     // in direzione dell'asse perno (Y)
profondita      = 24;     // in direzione radiale (X)
foro_vite_M4    = 4.5;    // fori per avvitare al piano da sotto (verso l'alto)
d_testa_svasa   = 9;

/* [Qualità] */
$fn = 64;

d_foro_perno = d_perno + gioco_rot*2 + extra_foro_v;
altezza = dist_foro_da_piano + d_foro_perno/2 + sporgenza_sotto;

module foro_svasato(d_vite=4.5, d_testa=9, h=20) {
    cylinder(d=d_vite, h=h, $fn=32);
    translate([0,0,-0.01]) cylinder(d1=d_testa, d2=d_vite, h=(d_testa-d_vite)/2, $fn=32);
}

module corpo() {
    translate([-profondita/2, -larghezza/2, 0])
        cube([profondita, larghezza, altezza]);
}

centro_foro_z = altezza - dist_foro_da_piano;

difference() {
    corpo();
    // foro perno, asse Y (orizzontale, trasversale — stesso asse di supporto_cerniera)
    translate([0, 0, centro_foro_z])
        rotate([-90,0,0])
            cylinder(d=d_foro_perno, h=larghezza+2, center=true, $fn=48);
    // due viti di fissaggio al piano, dall'alto (faccia z=altezza) verso il basso
    for (y = [-larghezza/2+6, larghezza/2-6])
        translate([0, y, altezza+0.5]) rotate([180,0,0])
            foro_svasato(d_vite=foro_vite_M4, d_testa=d_testa_svasa, h=altezza+1);
}
