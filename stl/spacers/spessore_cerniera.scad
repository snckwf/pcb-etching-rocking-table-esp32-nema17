// spessore_cerniera.scad — distanziale/rialzo da mettere SOTTO
// supporto_cerniera.stl per alzare l'asse della cerniera (allineandolo ai
// finecorsa). NON sostituisce il pezzo: è una piastra piatta con GLI STESSI
// fori M4 della base di supporto_cerniera.scad (34x24mm, 4 fori a interasse
// 20x10mm), così si impila esattamente sotto la base esistente.
//
// USO: viti M4 più lunghe (lunghezza originale + SPESSORE + qualche mm di
// margine) passano attraverso supporto_cerniera.stl -> questo spessore ->
// giù nella base stampata/di legno. Se non trovi viti M4 abbastanza lunghe,
// usa vite + dado passante (il foro qui è dritto, senza svasatura, va bene
// in entrambi i casi) e blocca con frenafiletti: il moto oscillante tende
// ad allentare le viti nel tempo.
//
// IMPORTANTE: per non disallineare il giunto rigido motore-perno, usa
// SEMPRE lo stesso SPESSORE anche sotto supporto_motore_nema17 (vedi
// spessore_motore.scad) — le due staffe devono restare alla stessa quota.
//
// Ricompila alle quote richieste (già forniti come STL pronti: 10/15/20mm):
//   openscad -o spessore_cerniera_10mm.stl -D 'SPESSORE=10' spessore_cerniera.scad
//   openscad -o spessore_cerniera_15mm.stl -D 'SPESSORE=15' spessore_cerniera.scad
//   openscad -o spessore_cerniera_20mm.stl -D 'SPESSORE=20' spessore_cerniera.scad
//
// Tutte le misure in mm.

SPESSORE = 10;   // altezza del rialzo — sovrascrivibile da riga di comando (-D)

/* [Impronta — DEVE combaciare con supporto_cerniera.scad] */
larg_base    = 34;    // = larg_base in supporto_cerniera.scad
prof_base    = 24;    // = prof_base in supporto_cerniera.scad
foro_vite_M4 = 4.5;   // stesso diametro nominale
gioco_foro   = 0.3;   // gioco extra sul foro (passante dritto, non filettato: aiuta l'allineamento)

/* [Qualità] */
$fn = 48;

dx = larg_base/2 - 7;   // = 10 — stessa formula di fori_base() in supporto_cerniera.scad
dy = prof_base/2 - 7;   // = 5

module foro() {
    cylinder(d = foro_vite_M4 + gioco_foro, h = SPESSORE + 2, $fn = 32);
}

difference() {
    translate([-larg_base/2, -prof_base/2, 0])
        cube([larg_base, prof_base, SPESSORE]);
    for (x = [-dx, dx])
        for (y = [-dy, dy])
            translate([x, y, -1]) foro();
}
