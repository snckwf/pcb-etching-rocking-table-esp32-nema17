// rail_finecorsa.scad — PROPOSTA v3 — guida verticale fissa (avvitata alla
// base stampata) con ASOLA verticale + dado M4 intrappolato sul retro. Ci
// scorre sopra il carrello_finecorsa.scad che porta lo switch KW3A: si
// sceglie l'altezza facendolo scorrere e si blocca stringendo la vite M4.
//
// PERCHE' NON PIU' IL "PETTINE" A MENSOLE FISSE: verificando le quote reali
// dello switch (corpo 28x16x10mm da scheda tecnica) contro il passo di
// 4mm fra le mensole, lo switch (10mm di spessore) sarebbe andato a
// sbattere contro la mensola sopra su quasi tutte le posizioni. La
// regolazione continua con asola + morsetto risolve alla radice il
// problema ed e' anche piu' precisa (nessun salto discreto).
//
// CONVENZIONE DI ACCOPPIAMENTO: la faccia FRONTALE della guida (dove
// appoggia il carrello) e' a Y=0. La guida si sviluppa in Y da 0 (fronte)
// a +post_y (retro, dove sta il dado). Il carrello (vedi
// carrello_finecorsa.scad) ha la sua piastra da -piastra_sp a 0, cosi'
// combaciano esattamente a Y=0.
//
// Stesso pezzo per sinistra/destra (nessuna differenza, e' solo una guida
// verticale simmetrica).
//
// Tutte le misure in mm.

/* [Piede — fissaggio alla base stampata] */
piede_x       = 30;
piede_y       = 26;
sp_piede      = 4;
foro_piede_M4 = 4.2;
foro_piede_dx = 10;
foro_piede_dy = 8;

/* [Colonna guida] */
post_x = 20;   // larghezza
post_y = 10;   // profondita' (spessore della guida), da Y=0 (fronte) a Y=post_y (retro)
post_bottom_margin = 4;   // dal piede all'inizio dell'asola
slot_travel        = 7;   // corsa utile di regolazione in altezza
post_top_margin    = 5;   // dalla fine dell'asola alla cima della guida

/* [Asola + vite di bloccaggio M4] */
slot_w   = 4.6;   // larghezza asola (passaggio vite M4)
dado_af  = 7.3;    // larghezza tra i piani del dado M4 (+ gioco stampa)
dado_sp  = 3.8;    // spessore tasca dado (poco piu' dello spessore dado ~3.2mm)

post_h = post_bottom_margin + slot_travel + post_top_margin;
slot_z0 = sp_piede + post_bottom_margin;          // base dell'asola (globale)
slot_zc = slot_z0 + slot_travel/2;                // centro asola (per la tasca dado)
piede_yc = post_y/2;                              // piede centrato sotto la guida

$fn = 32;

module piede() {
    difference() {
        translate([-piede_x/2, piede_yc - piede_y/2, 0]) cube([piede_x, piede_y, sp_piede]);
        for (x = [-foro_piede_dx, foro_piede_dx])
            for (y = [piede_yc - foro_piede_dy, piede_yc + foro_piede_dy])
                translate([x, y, -0.5]) cylinder(d=foro_piede_M4, h=sp_piede+1, $fn=24);
    }
}

module colonna_piena() {
    translate([-post_x/2, 0, sp_piede]) cube([post_x, post_y, post_h]);
}

// asola verticale (stadio), passante a tutto spessore lungo Y [0..post_y]
module asola_verticale() {
    translate([0, post_y+0.5, 0])
        rotate([90,0,0])
        linear_extrude(height = post_y+1)
        hull() {
            translate([0, slot_z0]) circle(d=slot_w, $fn=24);
            translate([0, slot_z0+slot_travel]) circle(d=slot_w, $fn=24);
        }
}

// tasca esagonale per il dado M4, aperta sul RETRO della guida (Y=post_y),
// centrata sull'asola: il dado si incastra e non gira grazie ai piani
// esagonali; si inserisce a mano prima di stringere la vite dal fronte.
module tasca_dado() {
    translate([0, post_y - dado_sp + 0.1, slot_zc])
        rotate([-90,0,0])
        rotate([0,0,90])
        cylinder(d=dado_af/cos(30), h=dado_sp+0.1, $fn=6);
}

difference() {
    union() {
        piede();
        colonna_piena();
    }
    asola_verticale();
    tasca_dado();
}
