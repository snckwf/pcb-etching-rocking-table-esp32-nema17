// spessore_motore.scad — distanziale/rialzo da mettere SOTTO
// supporto_motore_nema17.stl per alzare l'asse motore (allineandolo ai
// finecorsa). NON sostituisce il pezzo: è una piastra piatta con GLI STESSI
// fori M4 del piede di supporto_motore_nema17.scad (impronta 60x34mm, 2 fori
// a interasse 44mm in X), così si impila esattamente sotto il piede esistente.
//
// USO: viti M4 più lunghe (lunghezza originale + SPESSORE + qualche mm di
// margine) passano attraverso supporto_motore_nema17.stl -> questo
// spessore -> giù nella base stampata/di legno. Se non trovi viti M4
// abbastanza lunghe, usa vite + dado passante (il foro qui è dritto, senza
// svasatura) e blocca con frenafiletti: il piede ha solo 2 fori e il motore
// lavora con inversioni continue, quindi qui le viti tendono ad allentarsi
// più che altrove — controllale spesso nelle prime ore di funzionamento.
//
// IMPORTANTE: per non disallineare il giunto rigido motore-perno, usa
// SEMPRE lo stesso SPESSORE anche sotto supporto_cerniera (vedi
// spessore_cerniera.scad) — le due staffe devono restare alla stessa quota.
//
// Ricompila alle quote richieste (già forniti come STL pronti: 10/15/20mm):
//   openscad -o spessore_motore_10mm.stl -D 'SPESSORE=10' spessore_motore.scad
//   openscad -o spessore_motore_15mm.stl -D 'SPESSORE=15' spessore_motore.scad
//   openscad -o spessore_motore_20mm.stl -D 'SPESSORE=20' spessore_motore.scad
//
// Tutte le misure in mm.

SPESSORE = 10;   // altezza del rialzo — sovrascrivibile da riga di comando (-D)

/* [Impronta — DEVE combaciare con supporto_motore_nema17.scad] */
larg_piastra = 60;    // = larg_piastra in supporto_motore_nema17.scad
prof_piede   = 34;    // = prof_piede in supporto_motore_nema17.scad
foro_vite_M4 = 4.5;   // stesso diametro nominale
gioco_foro   = 0.3;   // gioco extra sul foro (passante dritto, non filettato: aiuta l'allineamento)

/* [Qualità] */
$fn = 48;

// stesso sistema di riferimento del piede in supporto_motore_nema17.scad:
// piastra da x=-larg_piastra/2..+larg_piastra/2, y=0..prof_piede
dx = larg_piastra/2 - 8;   // = 22 — stessa formula di fori_piede() nel file originale
dy = prof_piede - 8;       // = 26

module foro() {
    cylinder(d = foro_vite_M4 + gioco_foro, h = SPESSORE + 2, $fn = 32);
}

difference() {
    translate([-larg_piastra/2, 0, 0])
        cube([larg_piastra, prof_piede, SPESSORE]);
    for (x = [-dx, dx])
        translate([x, dy, -1]) foro();
}
