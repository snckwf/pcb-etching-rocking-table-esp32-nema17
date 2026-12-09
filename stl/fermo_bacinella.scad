// fermo_bacinella.scad — staffa ad L per bloccare la bacinella sul piano mobile.
// Stampare x4, posizionarle agli angoli o ai lati lunghi della bacinella nello slicer
// (ruotale semplicemente di 90/180° secondo il lato).
// Tutte le misure in mm.

/* [Bacinella] */
altezza_bacinella = 50;  // altezza esterna della bacinella (misurala!)
margine_sopra     = 5;   // quanto il fermo sale oltre il bordo bacinella

/* [Geometria] */
larg_base     = 28;
prof_base     = 22;
sp_base       = 4;
larg_alzata   = 22;
sp_alzata     = 4;
foro_vite_M4  = 4.5;
d_testa_svasa = 9;

/* [Qualità] */
$fn = 48;

altezza_alzata = altezza_bacinella + margine_sopra;

module foro_svasato(d_vite=4.5, d_testa=9, h=20) {
    cylinder(d=d_vite, h=h, $fn=32);
    translate([0,0,-0.01]) cylinder(d1=d_testa, d2=d_vite, h=(d_testa-d_vite)/2, $fn=32);
}

difference() {
    union() {
        // base orizzontale da avvitare sul piano
        translate([-larg_base/2, -prof_base/2, 0]) cube([larg_base, prof_base, sp_base]);
        // alzata verticale contro il bordo della bacinella
        translate([-larg_alzata/2, -prof_base/2, 0]) cube([larg_alzata, sp_alzata, altezza_alzata]);
    }
    // 2 fori per avvitare la base al piano
    for (x = [-larg_base/2+7, larg_base/2-7])
        translate([x, 0, -0.5]) foro_svasato(d_vite=foro_vite_M4, d_testa=d_testa_svasa, h=sp_base+1);
}
