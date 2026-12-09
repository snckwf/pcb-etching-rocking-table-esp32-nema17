// scatola_elettronica.scad — contenitore per PCB preforata (ESP32+A4988+step-down
// TUTTI saldati sulla stessa basetta) + morsettiere solo se servono.
// Coperchio separato (compilare due volte, vedi variabile PARTE in fondo).
// VERSIONE INTEGRATA: la scatola ha una flangia con 4 fori di fissaggio, per
// essere avvitata direttamente sopra il vano dedicato in base_stampata.stl (non è
// più un contenitore separato "a lato" — vedi assembly_scad/assemblaggio.scad e
// istruzioni_montaggio.md). Va comunque tenuta LONTANA dalla bacinella: il vano
// nella base è dal lato opposto alla cerniera, oltre la staffa motore.
//
// VERSIONE PCB PREFORATA 9x7cm: le colonnine non seguono più il footprint ESP32,
// ma i 4 angoli di una basetta millefori 90x70mm — sopra ci sono saldati ESP32,
// driver A4988 e step-down **LM2596** (43x21x13mm, con i suoi due fori M3: se
// preferisci puoi anche fissarlo con viti proprie invece di saldarlo ai fori
// millefori, il layout in immagini/layout_pcb_preforata.png mostra entrambe le
// cose) — restano cablate a parte solo eventuali morsettiere di potenza.
// Basetta ingrandita da 70x50 a 90x70mm apposta per fare spazio al LM2596 (ben
// più ingombrante di un mini step-down generico): di conseguenza la profondità
// della scatola (`profondita`) è cresciuta da 70 a 80mm — vedi anche la nota
// su base_stampata.scad (vano_elettronica_y ricalcolato di conseguenza, la
// base resta comunque entro i 420x420mm della Kobra 3 Max).
// Colonnine più alte per lo spazio di saldatura sotto la basetta.
// Foro jack alimentazione DC sul pannello POSTERIORE (faccia opposta ai comandi),
// per tenere il cavo di rete lontano dai comandi/bacinella.
//
// VERSIONE COPERCHIO+PANNELLO IN UN PEZZO SOLO (sostituisce sia la vecchia
// slitta a scatto SIA il pannello separato avvitato con orecchiette, che non
// piaceva: troppi punti di fissaggio, troppo lavoro per un'unica funzione):
// il coperchio è ora una lastra piatta che si avvita con 4 viti autofilettanti
// nelle colonnine agli angoli del corpo (INVARIATO), MA porta stampato di
// getto, come un unico pezzo, anche il "cofano" con display OLED ed encoder
// (stessa geometria a cuneo di quello che prima era pannello_controllo.scad,
// vedi modulo console_shell() più sotto) — niente più pannello da avvitare a
// parte, niente più orecchiette. Il cofano cresce direttamente dalla lastra,
// in una posizione fissa (console_x0/console_y0) scelta per restare lontana
// dai 4 fori d'angolo. Il fondo del cofano è aperto verso l'interno della
// scatola: il foro passacavi (Ø12mm) scende attraverso la lastra proprio
// sotto al cofano, così i fili di OLED ed encoder arrivano dritti alla
// basetta ESP32 senza uscire mai all'esterno.
// pannello_controllo.scad/.stl (il vecchio pezzo separato) sono archiviati in
// stl/archivio_pannello_separato/ — non più usati, tenuti solo per storico.
// Tutte le misure in mm.

/* [Scatola] */
larghezza   = 110;
profondita  = 80;   // 70->80: la basetta e' cresciuta a 90x70mm per fare posto al LM2596 (vedi sotto)
altezza     = 40;
sp_parete   = 2;
sp_fondo    = 1.6;

/* [Coperchio a vite — lastra piatta chiusa, niente più slitta] */
sp_coperchio       = 2.5;   // più robusto di prima: non deve più flettere per scorrere
coperchio_inset    = 7;     // distanza dei 4 fori/colonnine dagli spigoli esterni
foro_vite_coperchio = 3.4;  // M3 passante, testa svasata dall'alto
d_testa_svasa_coperchio = 6.5;
colonnina_cop_d    = 6;     // diametro del pilastro attorno al foro (poi raccordato alle 2 pareti)
colonnina_cop_foro = 2.6;   // autofilettante
colonnina_cop_h    = 15;    // profondita' del foro pilota nel pilastro d'angolo (il pilastro e' a tutta altezza)

/* [Console OLED+encoder integrata nel coperchio — ex pannello_controllo.scad] */
// Cofano a cuneo (hull di due "tappi" rettangolari, uno basso davanti e uno
// alto dietro), stessa costruzione della vecchia pannello_controllo.scad, ora
// incorporata nel coperchio. Posizionata a console_x0/console_y0 sulla lastra
// (110x80mm), centrata in X, con margine dai 4 fori d'angolo su tutti i lati.
console_pnl_larg   = 78;   // larghezza cofano (asse X)
console_angolo     = 40;   // inclinazione della faccia col display, rispetto all'orizzontale
console_lung       = 56;   // lunghezza della faccia inclinata (ipotenusa)
console_h_front    = 8;    // altezza del bordo anteriore (basso, lato comandi)
console_sp_par     = 2.5;  // spessore pareti del cofano (vero spessore, corretto per la pendenza)

// derivati dalla geometria (non toccare: si ricalcolano da soli)
console_pnl_prof   = console_lung*cos(console_angolo);              // impronta a terra
console_h_back     = console_h_front + console_lung*sin(console_angolo); // altezza bordo posteriore
console_sp_top_vert = console_sp_par/cos(console_angolo);           // spessore verticale equiv. sulla falda

// posizione del cofano sulla lastra: centrato in X, spostato verso il lato
// comandi (Y piccola) restando a debita distanza dai 4 fori d'angolo
console_x0 = (larghezza - console_pnl_larg)/2;    // 16
console_y0 = 15;

/* [Display OLED + encoder, sulla faccia inclinata della console] */
encoder_cx = console_pnl_larg*0.22;  encoder_cy = 15;
d_asse_encoder = 7.2;        // asse encoder KY-040 (bussola filettata, si fissa da fuori col suo dado)
larg_oled  = 26;             // finestra display OLED 0.96" (poco più ampia dell'area attiva ~21.7x10.9mm)
alt_oled   = 14;
oled_cx    = console_pnl_larg*0.62;  oled_cy = 34;

/* [Fissaggio display OLED — colonnine sul retro per il TUO modulo a 4 fori] */
// Interasse indicativo (nessun datasheet unico per questi cloni, fonti in
// istruzioni_montaggio.md): MISURA il tuo modulo col calibro prima di stampare
// in via definitiva — se non coincide, correggi i valori sotto e ricompila.
oled_fix          = true;
oled_foro_dx      = 22.35;
oled_foro_dy      = 23.11;
oled_offset_y     = 3.16;
d_vite_oled       = 1.8;    // foro pilota per vite autofilettante da 2mm, senza dado
colonnina_oled_d  = 5;
colonnina_oled_h  = 4;

/* [Foro passacavi verso l'interno della scatola, sotto la console] */
d_foro_cavi  = 12;
foro_cavi_cx = larghezza*0.5;
foro_cavi_cy = profondita*0.32;   // ricade dentro l'impronta della console (vedi sopra)

/* [Fori pannello frontale — solo LED e buzzer, restano verticali] */
d_led      = 3.2;
d_buzzer_fori = 1.5;      // reticolo fori per il buzzer
n_buzzer_fori = 5;

/* [Ventola raffreddamento A4988 — 30x30x10mm 5V, sulla parete frontale] */
// Ventola 30x30x10 5V montata all'INTERNO della parete destra (vedi la
// REVISIONE qui sotto per il perche' e per la posizione).
vent_lato        = 30;    // ventola 30x30x10mm
vent_passo_viti  = 24;    // interasse fori di fissaggio standard per ventole 30mm
vent_apertura_d  = 22;    // Ø passaggio aria: un cerchio lascia pieni i 4 angoli
                           // dove vanno le viti, senza bisogno di rinforzi lì
vent_foro_vite   = 2.8;   // pilota per vite autofilettante M3 (stesso valore
                           // usato altrove nel progetto per autofilettanti M3)
vent_boss_d      = 6;     // colonnina di rinforzo interna intorno a ogni foro vite
vent_boss_sporgenza = 2.5; // sporgenza colonnina verso l'interno (resta a
                           // 0.5mm dal bordo della basetta PCB, niente collisioni)
// REVISIONE 2026-10-25: la ventola era sulla parete FRONTALE. Montata
// all'interno, il suo corpo da 10mm finiva sopra la basetta (che ora arriva a
// 4mm dalla parete): non ci stava. Spostata sulla parete DESTRA, dove non c'e'
// niente, e centrata sul driver A4988: la basetta e' a 16.7mm dal bordo
// sinistro, l'A4988 sta sdraiato sulle colonne Q-X righe 10-15 della
// millefori, quindi il suo centro cade a X=72.0, Y=21.4 nella scatola.
// Cosi' la ventola soffia DRITTO sul dissipatore da 16mm di distanza, invece
// di sparare lungo tutta la basetta.
vent_cy = 27;    // centro ventola, Y. Il driver (Y 14.0-27.7) resta tutto dentro i 30mm
                 // della ventola; non si puo' centrare esatto a 21.4 perche' il corpo
                 // andrebbe a sbattere sulla colonnina del coperchio a (103,7).
vent_cz = 23;    // centro ventola, Z (il driver sugli zoccoli sta fra 18 e 29mm)
vent_n_barre = 3;   // barre paradita nel foro di aspirazione (parete esposta lato comandi)
vent_barra_sp = 1.5;

/* [Sfogo aria passivo — parete posteriore, lato opposto alla ventola] */
// Una ventola sola in una scatola altrimenti chiusa ricircola l'aria senza
// raffreddare granché: queste feritoie danno uno sbocco all'aria spinta
// dalla ventola, per un vero flusso trasversale sopra la basetta.
// Posizione lontana dal foro jack (x=55) e dal foro cavi finecorsa (x=20).
sfogo_cx          = 90;
sfogo_cz          = 20;
sfogo_n_feritoie  = 5;
sfogo_larg        = 20;   // lunghezza orizzontale di ogni feritoia
sfogo_h           = 3;    // altezza di ogni feritoia (stretta: dito non passa)
sfogo_passo       = 5;    // passo verticale fra le feritoie

/* [Foro jack alimentazione — pannello POSTERIORE] */
d_jack     = 12;    // jack DC 5.5x2.1mm da pannello, foro standard 12mm
jack_cx    = larghezza*0.5;
jack_cz    = altezza*0.55;

/* [Foro cavi meccanismo (finecorsa) — stesso pannello POSTERIORE, in basso] */
// qui entrano i 4 fili dei 2 microswitch KW3A (carrello_finecorsa.stl x2), che
// arrivano rasoterra dalla canalina a T di base_stampata.scad (x locale 20,
// allineato a x_canale_giunto di base_stampata.scad: x_vano_c-larghezza/2+20 = 112-55+20 = 77)
d_foro_cavi_mecc  = 10;
foro_mecc_cx      = 20;
foro_mecc_cz      = 8;

/* [Colonnine per PCB preforata 7x5cm] */
// REVISIONE 2026-10-25: l'utente usa una millefori 7x5cm (24x18 fori), non piu'
// la 9x7cm, e sopra ci stanno SOLO ESP32 e A4988. Lo step-down LM2596 esce
// dalla basetta e va nella sua culla, qui sotto (culla_lm2596).
// I 4 fori di fissaggio NON sono agli angoli della basetta: sono 4 fori della
// griglia allargati a Ø3, in B2/W2/B17/W17 (vedi preforata/layout_preforata.py).
// Da quelle sigle: passo 2.54, margine X 5.79, margine Y 3.41 ->
//   x = 8.33 e 61.67  (interasse 53.34)
//   y = 5.95 e 44.05  (interasse 38.10, misurati dal bordo BASSO della basetta)
pcb_x = 70;
pcb_y = 50;
pcb_hx = [8.33, 61.67];   // posizione dei fori lungo X, dal bordo sinistro basetta
pcb_hy = [5.95, 44.05];   // posizione dei fori lungo Y, dal bordo inferiore basetta
// Posizione della basetta nella scatola: spostata in avanti (lato ventola) e
// a destra, cosi' l'A4988 (colonne S-V della millefori) finisce proprio dietro
// la ventola sulla parete DESTRA (vent_cy/vent_cz). Dietro resta la fascia per il LM2596.
pcb_off_x = 16.7;
pcb_off_y = 4.0;   // 4mm: lascia passare le colonnine di rinforzo della ventola
colonnina_d_est  = 7;
colonnina_d_foro = 2.6;   // autofilettante per vite da lamiera/PCB
colonnina_h      = 8;     // spazio per le saldature sotto la basetta

/* [Culla per il modulo step-down LM2596 (fuori dalla basetta)] */
// Il modulo (43.5 x 21.5 x ~13mm col trimmer e l'induttanza) si monta IN PIEDI,
// infilato dall'alto in due guide verticali che ne prendono i due lati corti.
// In piedi occupa 8mm di profondita' invece di 30, ci sta nella fascia dietro
// la basetta, e si raffredda meglio (e' proprio davanti agli sfoghi posteriori).
// Nessuna vite e nessuna dipendenza dalla posizione dei suoi fori, che cambia
// da clone a clone. Una fascetta o una goccia di colla a caldo lo blocca.
lm_l        = 43.5;   // lunghezza modulo (asse X)
lm_h        = 21.5;   // altezza modulo da in piedi (asse Z)
lm_sp       = 1.6;    // spessore del suo circuito stampato
lm_gioco    = 0.5;    // gioco nella cava (stampa FDM)
lm_post_x   = 6;      // sezione di ogni montante, X
lm_post_y   = 9;      // sezione di ogni montante, Y
lm_cava_d   = 2.5;    // quanto la cava entra nel montante (asse X)
lm_z_sotto  = 3;      // stacco fra fondo scatola e bordo inferiore del modulo
lm_cx       = 53;     // centro della culla, X
lm_cy       = 61;     // centro della culla, Y (fascia dietro la basetta, davanti al jack)

/* [Flangia di fissaggio alla base] */
sp_flangia   = 3.5;   // spessore flangia (si aggiunge sotto il fondo scatola)
sp_bordo_fl  = 6;      // quanto sporge la flangia oltre le pareti della scatola
foro_flangia_M3 = 3.4;
d_testa_svasa_fl = 7;
inset_flangia   = 8;   // distanza dei 4 fori dagli spigoli della flangia

/* [Qualità] */
$fn = 48;

PARTE = "scatola"; // cambia in "coperchio" e ricompila per generare il secondo file

module colonnina(d_foro=2.6, d_est=7, h=6) {
    difference() {
        cylinder(d=d_est, h=h, $fn=48);
        translate([0,0,1]) cylinder(d=d_foro, h=h, $fn=32);
    }
}

module foro_svasato(d_vite=4.5, d_testa=9, h=20) {
    cylinder(d=d_vite, h=h, $fn=32);
    translate([0,0,-0.01]) cylinder(d1=d_testa, d2=d_vite, h=(d_testa-d_vite)/2, $fn=32);
}

module scatola_corpo() {
    difference() {
        cube([larghezza, profondita, altezza]);
        translate([sp_parete, sp_parete, sp_fondo])
            cube([larghezza-2*sp_parete, profondita-2*sp_parete, altezza]);
    }
}

module colonnine_coperchio() {
    // REVISIONE 2026-10-25 (segnalazione dell'utente): prima erano 4 cilindri
    // alti 15mm APPESI al bordo superiore, a 2mm dalle pareti: nello STL erano
    // 4 corpi staccati, fluttuanti, impossibili da stampare. Ora ognuno e' un
    // PILASTRO d'angolo a tutta altezza, dal fondo al bordo superiore, fuso con
    // le due pareti che formano l'angolo (ci entra di 0,5mm). Posizione del
    // foro invariata (coperchio_inset dagli spigoli esterni): il coperchio non
    // cambia. Il pilastro sostiene anche il coperchio sui 4 angoli.
    e = 0.5;   // quanto il pilastro entra nelle pareti, per fondersi
    for (x = [coperchio_inset, larghezza-coperchio_inset])
        for (y = [coperchio_inset, profondita-coperchio_inset]) {
            wx = (x < larghezza/2)  ? sp_parete : larghezza  - sp_parete;   // faccia interna parete X
            wy = (y < profondita/2) ? sp_parete : profondita - sp_parete;   // faccia interna parete Y
            difference() {
                translate([0, 0, sp_fondo - 1])
                    linear_extrude(height = altezza - sp_fondo + 1)
                        hull() {
                            translate([x, y]) circle(d=colonnina_cop_d, $fn=48);
                            translate([min(wx, x) - e, min(wy, y) - e])
                                square([abs(x - wx) + 2*e, abs(y - wy) + 2*e]);
                        }
                // foro pilota per la vite autofilettante, dall'alto
                translate([x, y, altezza - colonnina_cop_h])
                    cylinder(d=colonnina_cop_foro, h=colonnina_cop_h + 1, $fn=32);
            }
        }
}

module fori_pannello_frontale() {
    // pannello frontale = faccia Y=0 — qui restano solo LED e buzzer (bassi,
    // ben visibili). Display+encoder sono sul pannello di controllo SEPARATO
    // (pannello_controllo.scad), avvitato sopra il coperchio.
    // LED di stato
    translate([larghezza*0.85, -1, altezza*0.35])
        rotate([-90,0,0]) cylinder(d=d_led, h=sp_parete+2, $fn=24);
    // reticolo fori buzzer
    for (i = [0:n_buzzer_fori-1])
        translate([larghezza*0.15 + i*6, -1, altezza*0.20])
            rotate([-90,0,0]) cylinder(d=d_buzzer_fori, h=sp_parete+2, $fn=16);
}

module fori_pannello_posteriore() {
    // pannello posteriore = faccia Y=profondita, opposta ai comandi: jack di
    // alimentazione DC, lontano dall'area comandi/bacinella
    translate([jack_cx, profondita-sp_parete-1, jack_cz])
        rotate([-90,0,0]) cylinder(d=d_jack, h=sp_parete+2, $fn=32);
    // foro basso, stesso pannello: cavi dei 2 microswitch di finecorsa, in
    // arrivo rasoterra dalla canalina stampata nella base (vedi base_stampata.scad)
    translate([foro_mecc_cx, profondita-sp_parete-1, foro_mecc_cz])
        rotate([-90,0,0]) cylinder(d=d_foro_cavi_mecc, h=sp_parete+2, $fn=24);
    // feritoie di sfogo aria (vedi modulo fori_sfogo_posteriore più sotto,
    // tenute separate solo per chiarezza di lettura del file)
    fori_sfogo_posteriore();
}

module fori_sfogo_posteriore() {
    // 5 feritoie strette (dito non passa) per dare uno sbocco all'aria della
    // ventola frontale: senza queste la ventola ricircola solo l'aria interna
    for (i = [0 : sfogo_n_feritoie-1])
        translate([sfogo_cx - sfogo_larg/2, profondita-sp_parete-1,
                    sfogo_cz - (sfogo_n_feritoie-1)*sfogo_passo/2 + i*sfogo_passo - sfogo_h/2])
            cube([sfogo_larg, sp_parete+2, sfogo_h]);
}

module foro_ventola_destra() {
    // apertura centrale per il passaggio dell'aria: un cerchio (non un
    // quadrato) lascia pieni i 4 angoli dove vanno le viti della ventola.
    translate([larghezza - sp_parete - 1, vent_cy, vent_cz])
        rotate([0,90,0]) cylinder(d=vent_apertura_d, h=sp_parete+2, $fn=64);
    // 4 fori pilota per le viti: attraversano sia la parete (2mm) sia la
    // colonnina di rinforzo interna (boss_ventola_destra)
    for (y = [-vent_passo_viti/2, vent_passo_viti/2])
        for (z = [-vent_passo_viti/2, vent_passo_viti/2])
            translate([larghezza - sp_parete - vent_boss_sporgenza - 1, vent_cy+y, vent_cz+z])
                rotate([0,90,0])
                cylinder(d=vent_foro_vite, h=sp_parete+vent_boss_sporgenza+2, $fn=16);
}

module boss_ventola_destra() {
    // 4 colonnine sul lato interno della parete destra, intorno ai fori vite:
    // la sola parete (2mm) e' troppo sottile per una vite autofilettante M3.
    for (y = [-vent_passo_viti/2, vent_passo_viti/2])
        for (z = [-vent_passo_viti/2, vent_passo_viti/2])
            translate([larghezza - sp_parete - vent_boss_sporgenza, vent_cy+y, vent_cz+z])
                rotate([0,90,0]) cylinder(d=vent_boss_d, h=vent_boss_sporgenza, $fn=24);
}

module griglia_ventola_destra() {
    // barre paradita stampate di getto nel foro: un Ø22 completamente libero
    // su una parete raggiungibile a mano non va bene. Ogni barra attraversa
    // tutta l'apertura e si ancora nel pieno della parete ai due lati.
    for (i = [1 : vent_n_barre])
        translate([larghezza - sp_parete, vent_cy - vent_apertura_d/2,
                    vent_cz - vent_apertura_d/2 + i*(vent_apertura_d/(vent_n_barre+1)) - vent_barra_sp/2])
            cube([sp_parete, vent_apertura_d, vent_barra_sp]);
}

module flangia() {
    difference() {
        translate([-sp_bordo_fl, -sp_bordo_fl, 0])
            cube([larghezza+2*sp_bordo_fl, profondita+2*sp_bordo_fl, sp_flangia]);
        // ritaglio interno: la scatola vera e propria si appoggia dentro, non serve
        // materiale della flangia sotto il suo perimetro interno (risparmio filamento)
        translate([sp_parete, sp_parete, -0.5])
            cube([larghezza-2*sp_parete, profondita-2*sp_parete, sp_flangia+1]);
        // 4 fori di fissaggio alla base, svasati dall'alto (testa vite a filo flangia)
        for (x = [-sp_bordo_fl+inset_flangia, larghezza+sp_bordo_fl-inset_flangia])
            for (y = [-sp_bordo_fl+inset_flangia, profondita+sp_bordo_fl-inset_flangia])
                translate([x, y, sp_flangia+0.5]) rotate([180,0,0])
                    foro_svasato(d_vite=foro_flangia_M3, d_testa=d_testa_svasa_fl, h=sp_flangia+1);
    }
}

module culla_lm2596() {
    // due montanti verticali affacciati, ciascuno con una cava verticale:
    // il modulo si infila DALL'ALTO e appoggia sul fondo delle due cave.
    cava_w = lm_sp + lm_gioco;                 // larghezza cava (asse Y)
    luce   = lm_l + lm_gioco;                  // luce fra i fondi delle due cave
    h_post = 1 + lm_z_sotto + lm_h + 2;        // +1 = annegato nel fondo, per fondersi col corpo
    for (sgn = [-1, 1])
        translate([lm_cx + sgn*luce/2 - (sgn > 0 ? 0 : lm_post_x),
                   lm_cy - lm_post_y/2, sp_fondo - 1])
            difference() {
                cube([lm_post_x, lm_post_y, h_post]);
                // cava verticale, aperta verso l'interno della culla
                translate([sgn > 0 ? -0.6 : lm_post_x - lm_cava_d,
                           lm_post_y/2 - cava_w/2, 1 + lm_z_sotto])
                    cube([lm_cava_d + 0.6, cava_w, h_post]);
            }
}

module corpo_scatola_completo() {
    flangia();
    translate([0, 0, sp_flangia]) {
        difference() {
            union() {
                scatola_corpo();
                boss_ventola_destra();     // deve stare qui DENTRO: i fori vite
                                             // della ventola devono attraversare
                                             // anche le colonnine, non solo la parete
            }
            fori_pannello_frontale();
            fori_pannello_posteriore();
            foro_ventola_destra();
        }
        // colonnine per la basetta millefori 70x50mm: NON agli angoli, ma sotto
        // i 4 fori della griglia allargati a Ø3 (B2/W2/B17/W17)
        for (x = pcb_hx)
            for (y = pcb_hy)
                translate([pcb_off_x + x, pcb_off_y + y, sp_fondo - 1])
                    colonnina(d_foro=colonnina_d_foro, d_est=colonnina_d_est, h=colonnina_h + 1);
        culla_lm2596();
        colonnine_coperchio();
        griglia_ventola_destra();     // barre paradita, aggiunte DOPO il taglio
                                        // del foro ventola (attraversano l'apertura)
    }
}

// --- console a cuneo (ex pannello_controllo.scad): hull di un "tappo" basso
// davanti e uno alto dietro -> pareti verticali davanti/dietro/ai fianchi,
// faccia superiore inclinata di conseguenza. Fondo aperto (z=0): il cofano
// cresce direttamente dalla lastra del coperchio, che gli fa da base.
module console_cuneo(larg, prof, h0, h1) {
    hull() {
        cube([larg, 0.5, max(h0,0.05)]);
        translate([0, prof-0.5, 0]) cube([larg, 0.5, max(h1,0.05)]);
    }
}

module console_guscio_esterno() {
    console_cuneo(console_pnl_larg, console_pnl_prof, console_h_front, console_h_back);
}

function console_h_at(y) = console_h_front + (console_h_back-console_h_front)*y/console_pnl_prof;

module console_guscio_interno() {
    // stesso cuneo, rimpicciolito di console_sp_par sui fianchi e di
    // console_sp_top_vert sulla falda superiore (corretto per la pendenza).
    y0 = console_sp_par;
    y1 = console_pnl_prof - console_sp_par;
    translate([console_sp_par, 0, 0])
        hull() {
            translate([0, y0, 0]) cube([console_pnl_larg-2*console_sp_par, 0.5, max(console_h_at(y0)-console_sp_top_vert,0.1)]);
            translate([0, y1-0.5, 0]) cube([console_pnl_larg-2*console_sp_par, 0.5, max(console_h_at(y1)-console_sp_top_vert,0.1)]);
        }
}

module console_shell() {
    difference() {
        console_guscio_esterno();
        console_guscio_interno();
    }
}

// --- tagli sulla faccia inclinata (finestra OLED, foro encoder), nel piano
// locale della console (già ruotato quando viene chiamato).
module console_tagli_faccia() {
    translate([oled_cx-larg_oled/2, oled_cy-alt_oled/2, -20])
        cube([larg_oled, alt_oled, 30]);
    translate([encoder_cx, encoder_cy, -20])
        cylinder(d=d_asse_encoder, h=30, $fn=32);
}

module console_colonnina_oled(x, y) {
    // Nel sistema di riferimento LOCALE della falda (già ruotato): uno
    // spostamento lungo z locale è una vera distanza perpendicolare alla
    // falda, quindi la superficie interna del guscio è a z locale =
    // -console_sp_par (non -console_sp_top_vert, che serve solo dentro
    // console_guscio_interno() dove il cuneo è in coordinate globali).
    translate([x, y, -console_sp_par])
        difference() {
            translate([0, 0, -colonnina_oled_h])
                cylinder(d=colonnina_oled_d, h=colonnina_oled_h+0.5, $fn=24);
            translate([0, 0, -colonnina_oled_h-0.5])
                cylinder(d=d_vite_oled, h=colonnina_oled_h+0.6, $fn=16);
        }
}

module console_fissaggio_oled() {
    if (oled_fix) {
        cy_pcb = oled_cy - oled_offset_y;
        for (x = [oled_cx - oled_foro_dx/2, oled_cx + oled_foro_dx/2])
            for (y = [cy_pcb - oled_foro_dy/2, cy_pcb + oled_foro_dy/2])
                console_colonnina_oled(x, y);
    }
}

module coperchio() {
    difference() {
        union() {
            // lastra piatta, invariata: si avvita alle 4 colonnine del corpo
            cube([larghezza, profondita, sp_coperchio]);
            // console OLED+encoder, cresce di getto dalla lastra
            translate([console_x0, console_y0, sp_coperchio])
                console_shell();
        }
        // 4 fori passanti svasati, allineati alle colonnine del corpo
        for (x = [coperchio_inset, larghezza-coperchio_inset])
            for (y = [coperchio_inset, profondita-coperchio_inset])
                translate([x, y, sp_coperchio+0.5]) rotate([180,0,0])
                    foro_svasato(d_vite=foro_vite_coperchio, d_testa=d_testa_svasa_coperchio, h=sp_coperchio+1);
        // REVISIONE 2026-10-25 (segnalazione dell'utente): sotto la console la
        // lastra era piena, con solo un foro passacavi Ø12: display ed encoder
        // non si potevano infilare dentro il cofano. Ora la lastra e' APERTA
        // per tutta l'impronta interna della console (filo interno delle sue
        // pareti): display ed encoder si montano da sotto, i cavi scendono da
        // qui, e gli eventuali supporti di stampa sotto la falda si tolgono.
        // Le pareti del cofano restano appoggiate per intero sulla lastra.
        translate([console_x0 + console_sp_par, console_y0 + console_sp_par, -1])
            cube([console_pnl_larg - 2*console_sp_par,
                  console_pnl_prof - 2*console_sp_par, sp_coperchio + 2]);
        // finestra OLED + foro encoder, tagliati nella faccia inclinata
        translate([console_x0, console_y0, sp_coperchio + console_h_front])
            rotate([console_angolo, 0, 0]) console_tagli_faccia();
    }
    // colonnine di fissaggio OLED (addizione, dentro il volume del cofano)
    translate([console_x0, console_y0, sp_coperchio + console_h_front])
        rotate([console_angolo, 0, 0]) console_fissaggio_oled();
}

if (PARTE == "scatola")
    corpo_scatola_completo();
else
    coperchio();
