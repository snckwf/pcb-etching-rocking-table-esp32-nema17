// carrello_finecorsa.scad — PROPOSTA v5 — carrello che scorre sulla guida
// rail_finecorsa.scad. Lo switch KW3A si monta ORIZZONTALE (lato lungo,
// 28mm, in orizzontale — NON in piedi) sulla faccia esterna del carrello,
// sopra la vite di bloccaggio, riproducendo l'orientamento della scheda
// tecnica (leva verso l'alto).
//
// Il carrello si blocca in altezza con 1 vite M4 (passa nell'asola della
// guida e si avvita nel dado M4 intrappolato dietro la guida). Essendo lo
// switch orizzontale (solo 16mm "consumati" in verticale, non 28mm come nel
// montaggio in piedi) resta piu' spazio utile per la regolazione.
//
// KW3A-25 (da scheda tecnica utente, RIVISTA): corpo 28x16x10mm, montato con
// il lato lungo (28mm) ORIZZONTALE, leva verso l'alto. I 2 fori di fissaggio
// NON sono allineati sulla stessa riga: guardando bene la scheda, il foro
// piccolo (Ø3.1mm, quotato "opening size") sta in ALTO vicino ai terminali,
// l'altro foro (piu' grande, non quotato) sta in BASSO dalla parte opposta,
// vicino alla leva — cioe' sono ai DUE ANGOLI OPPOSTI del corpo, in
// diagonale, non affiancati alla stessa altezza come nella versione
// precedente (ERRATA, corretta qui).
// La quota 22.2mm e' la distanza orizzontale fra i 2 fori (=28-2*2.9, quindi
// 2.9mm dal bordo sx/dx). La distanza VERTICALE fra i 2 fori non e' quotata
// in scheda: qui e' stimata per simmetria (2.9mm dal bordo sup/inf, come
// l'orizzontale) = 16-2*2.9 = 10.2mm. VERIFICA CON IL CALIBRO sul tuo switch
// reale prima di stampare in via definitiva: se la diagonale non coincide
// correggi sw_margine_v sotto e ricompila.
// Vite M3 autofilettante nel carrello (foro pilota unico, va bene anche se
// il foro nello switch e' piu' grande di 3.1mm da un lato). Tutte le misure
// in mm.

/* [Switch KW3A-25 — montato orizzontale, fori in DIAGONALE] */
sw_lunghezza      = 28;   // orizzontale (X)
sw_larghezza      = 16;   // verticale (Z)
sw_spessore       = 10;   // Y, sporge dalla piastra verso l'esterno
sw_interasse_fori = 22.2; // distanza orizzontale fra i 2 fori (da scheda)
sw_margine_foro   = (sw_lunghezza - sw_interasse_fori) / 2;  // 2.9mm dal bordo sx/dx
sw_margine_v      = 2.9;  // STIMATO per simmetria: dal bordo sup/inf (da verificare col calibro)
sw_d_vite_pilota  = 2.5;  // pilota M3 autofilettante

/* [Posizione switch rispetto al foro di bloccaggio] */
clamp_clearance = 7;   // dal centro vite di bloccaggio (z=0) al bordo inferiore dello switch:
                        // spazio per testa vite M4 + chiave, sotto lo switch

/* [Piastra] */
margine_piastra = 3;
piastra_x  = sw_lunghezza + 2*margine_piastra;         // 34: switch centrato in X
piastra_z_min = -margine_piastra;                       // margine sotto la vite di bloccaggio
piastra_z_max = clamp_clearance + sw_larghezza + margine_piastra;  // sopra lo switch
piastra_sp = 5;
foro_vite_M4 = 4.6;

$fn = 32;

module piastra() {
    translate([-piastra_x/2, -piastra_sp, piastra_z_min])
        cube([piastra_x, piastra_sp, piastra_z_max - piastra_z_min]);
}

module foro_bloccaggio() {
    // asse a x=0, z=0 locale (allineato con l'asola della guida)
    translate([0, -piastra_sp - 0.5, 0])
        rotate([-90,0,0])
        cylinder(d=foro_vite_M4, h=piastra_sp + 1, $fn=24);
}

module fori_switch() {
    // switch centrato in X, base a z=clamp_clearance, leva verso l'alto.
    // I 2 fori sono in DIAGONALE (angoli opposti del corpo), non affiancati:
    // uno in basso-sinistra (vicino leva), uno in alto-destra (vicino terminali).
    translate([-sw_interasse_fori/2, -piastra_sp - 0.5, clamp_clearance + sw_margine_v])
        rotate([-90,0,0])
        cylinder(d=sw_d_vite_pilota, h=piastra_sp + 1, $fn=16);
    translate([sw_interasse_fori/2, -piastra_sp - 0.5, clamp_clearance + sw_larghezza - sw_margine_v])
        rotate([-90,0,0])
        cylinder(d=sw_d_vite_pilota, h=piastra_sp + 1, $fn=16);
}

difference() {
    piastra();
    union() {
        foro_bloccaggio();
        fori_switch();
    }
}
