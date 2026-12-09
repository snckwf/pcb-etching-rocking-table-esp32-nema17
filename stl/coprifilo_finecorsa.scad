// coprifilo_finecorsa.scad — coperchio a scatto per la canalina cavi stampata
// in base_stampata.scad (finecorsa -> scatola elettronica). Si preme dall'alto:
// le due pareti della canalina si aprono di un soffio e il coperchio scatta
// sotto i due labbri di ritegno in cima. Per toglierlo, fai leva con un
// cacciavite piatto nelle due tacche alle estremità.
//
// STAMPARE 3 PEZZI, uno per tratto della canalina a "T" (i valori di default
// qui sotto sono già quelli giusti per i tre tratti — vedi base_stampata.scad):
//   xvfb-run -a openscad -o coprifilo_dx.stl    -D 'LUNGHEZZA=77'  coprifilo_finecorsa.scad
//   xvfb-run -a openscad -o coprifilo_sx.stl    -D 'LUNGHEZZA=231' coprifilo_finecorsa.scad
//   xvfb-run -a openscad -o coprifilo_tronco.stl -D 'LUNGHEZZA=91' coprifilo_finecorsa.scad
// REVISIONE 2026-10-26: scatola spostata a destra, giunto a x=77.
// (77 = (x_finecorsa-x_canale_giunto)+margine_giunto — ramo destro; 231 =
// (x_finecorsa+x_canale_giunto)+margine_giunto — ramo sinistro, molto più
// lungo perché attraversa quasi tutta la base; 91 =
// (y_finecorsa-y_canale_fine), senza margine — tronco verticale verso la
// scatola — nella versione corrente di base_stampata.scad. Se cambi quei
// parametri, ricalcola/ricompila anche qui. I 3 coperchi si fermano al
// giunto a T (che resta scoperto dall'alto, senza cappuccio dedicato: è un
// tratto cortissimo, i cavi ci passano senza problemi).
//
// Se il coperchio entra troppo duro o troppo lento, aggiusta "gioco" qui sotto
// e ristampa (è normale dover tarare un accoppiamento a scatto stampato in 3D).
// Tutte le misure in mm.

/* [Deve combaciare con la canalina in base_stampata.scad] */
LUNGHEZZA    = 100;   // sovrascritto con -D alla compilazione, vedi sopra
largh_canale = 10;
sp_parete_c  = 2;
h_parete_c   = 8;
sp_labbro    = 1.2;
spor_labbro  = 1.1;

/* [Coperchio] */
sp_coperchio_c = 2;
gioco          = 0.3;   // gioco radiale per lo scatto: aumenta se entra troppo duro
d_tacca        = 8;     // tacca semicircolare alle estremità, per fare leva e toglierlo

$fn = 32;

largh_est_c     = largh_canale + 2*sp_parete_c;
largh_coperchio = largh_est_c - 2*gioco;

module coperchio_base() {
    // smusso sui 2 bordi superiori lunghi, per facilitare l'inserimento a scatto
    hull() {
        translate([0, -largh_coperchio/2 + 0.6, 0]) cube([LUNGHEZZA, largh_coperchio - 1.2, sp_coperchio_c]);
        translate([0, -largh_coperchio/2, 0.6]) cube([LUNGHEZZA, largh_coperchio, sp_coperchio_c - 0.6]);
    }
}

difference() {
    coperchio_base();
    // 2 fori passanti vicino alle estremità: infilaci la punta di un
    // cacciavite piatto e fai leva verso l'alto per sfilare il coperchio
    inset_tacca = d_tacca/2 + 4;
    translate([inset_tacca, 0, -1]) cylinder(d=d_tacca, h=sp_coperchio_c+2, $fn=24);
    translate([LUNGHEZZA-inset_tacca, 0, -1]) cylinder(d=d_tacca, h=sp_coperchio_c+2, $fn=24);
}
