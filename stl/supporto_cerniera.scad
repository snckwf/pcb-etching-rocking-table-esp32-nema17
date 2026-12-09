// supporto_cerniera.scad — CUSCINETTO libero per il perno cerniera del piano basculante.
// VERSIONE AZIONAMENTO DIRETTO (stepper coassiale): stampare x1 sola, sul lato
// OPPOSTO al motore (il perno esce dal lato motore e si accoppia allo stepper
// tramite giunto rigido D20L25 5x8mm; questo supporto regge solo l'estremità libera).
//
// IMPORTANTE — con barra filettata M8 + dadi che serrano il piano (blocco_perno_piano),
// piano e perno diventano un UNICO BLOCCO RIGIDO che ruota insieme, azionato dal
// motore. Questo supporto deve quindi lasciare il perno LIBERO DI RUOTARE (è un
// cuscinetto, non un fissaggio): foro con gioco di rotazione, NON press-fit/incollato
// come nella versione precedente — altrimenti il perno non può girare e il motore
// lavora contro un blocco fisso.
// Tutte le misure in mm. Modificare solo i parametri qui sotto.

/* [Perno cerniera] */
d_perno       = 8;      // diametro nominale/major della barra filettata M8
gioco_rot     = 0.3;    // gioco di rotazione per lato (stesso valore di blocco_perno_piano.scad)
extra_foro_v  = 0.2;    // extra per fori verticali FDM (se stampi col foro in verticale, vedi sotto)
// Bloccaggio ASSIALE (non rotazionale): un dado + controdado (o dado autobloccante)
// subito fuori dalla colonna, serrati appena a contatto e poi bloccati con una
// goccia di frenafiletti (Loctite 243) — devono impedire al perno di scorrere via,
// SENZA stringere sulla colonna: deve restare libero di girare. Un velo di grasso
// al silicone nel foro riduce l'attrito e l'usura della PETG nel tempo.

/* [Geometria supporto] */
altezza_foro   = 30;     // altezza asse del foro da terra (lascia spazio al meccanismo sottostante)
larg_base      = 34;     // larghezza base di fissaggio
prof_base      = 24;     // profondità base di fissaggio
sp_base        = 6;      // spessore base
larg_colonna   = 16;     // larghezza colonna verticale
sp_colonna     = 14;     // spessore (profondità) colonna verticale
foro_vite_M4   = 4.5;    // fori fissaggio alla base in legno
d_testa_svasa  = 9;      // svasatura per testa vite M4

/* [Qualità] */
$fn = 64;

// ---- moduli riutilizzabili ----
module foro_svasato(d_vite=4.5, d_testa=9, h=20) {
    cylinder(d=d_vite, h=h, $fn=32);
    translate([0,0,-0.01]) cylinder(d1=d_testa, d2=d_vite, h=(d_testa-d_vite)/2, $fn=32);
}

d_foro_perno = d_perno + gioco_rot*2 + extra_foro_v;

module corpo() {
    union() {
        // base di fissaggio
        translate([-larg_base/2, -prof_base/2, 0])
            cube([larg_base, prof_base, sp_base]);
        // colonna verticale che regge il foro
        translate([-larg_colonna/2, -sp_colonna/2, 0])
            cube([larg_colonna, sp_colonna, altezza_foro + d_foro_perno/2 + 3]);
    }
}

module fori_base() {
    dx = larg_base/2 - 7;
    dy = prof_base/2 - 7;
    for (x = [-dx, dx])
        for (y = [-dy, dy])
            translate([x, y, -0.5]) foro_svasato(d_vite=foro_vite_M4, d_testa=d_testa_svasa, h=sp_base+1);
}

difference() {
    corpo();
    // foro passante per il perno (asse Y, orizzontale, trasversale al piano)
    translate([0, 0, altezza_foro])
        rotate([-90,0,0])
            cylinder(d=d_foro_perno, h=sp_colonna+2, center=true, $fn=48);
    fori_base();
}
