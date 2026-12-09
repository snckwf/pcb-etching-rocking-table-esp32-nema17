# Motorized rocking table for PCB etching: fully 3D printed, NEMA17 direct drive, ESP32 with OLED menu and web page

> 📖 **Full article (in Italian):**  
> **[Rocking table for PCB etching - www.emgi.it](https://www.emgi.it/2026/12/09/piano-basculante-incisione-pcb-esp32-nema17/)**
>
> More electronics, Arduino, ESP32, Home Assistant and 3D printing projects at **[www.emgi.it](https://www.emgi.it)**

![Rocking table for PCB etching](images/cover.png)

> 🚧 **Work in progress.** Mechanics, electronics box, perfboard layout, full schematic and firmware are done and checked on the drawings; the main parts are printed and assembly has started. The firmware compiles but has not been uploaded to the board yet and the table has not etched its first PCB. Images are renders. Photos, a video and the fixes found on the bench will follow.

Etching PCBs at home (ferric chloride, or hydrogen peroxide + hydrochloric acid) is faster and more even if the tray is **rocked all the time**. Doing it by hand for 10–20 minutes is boring and not repeatable, so I designed a **motorized rocking table, fully 3D printed**: a **NEMA17** stepper tilts the table back and forth in direct drive, an **ESP32** handles speed, angle and duration, and you control it from an **OLED display + rotary encoder** or from a **web page** on your phone.

## What it does

- **rocks the tray** with adjustable speed, amplitude and duration: amplitude is the total angle in whole degrees (1–14°, max 7° per side, default 4° = ±2°)
- **tilt safety switches**: two microswitches trip at about 9° (liquid would spill at 13.5°): the motor stops at once, the driver is disabled, buzzer and LED signal the alarm and the display shows the side
- **re-arm** from the encoder or the web page: the table slowly moves away from the switch, then asks you to confirm zero
- **ZERO TABLE**: motor free, level the table by hand, confirm with the encoder
- **OLED 0.96" menu** with encoder: Speed, Amplitude, Duration, Zero table
- **built-in web page** (ESP32 on your home WiFi): live status, settings, start, stop, re-arm, zero; mDNS name `piano-basculante.local`
- **works without WiFi** from encoder and display, reconnects in the background every 30 s
- **emergency STOP** button on interrupt, top priority
- table with **movable stops** for trays from about 184×118 to 264×198 mm, no reprinting

## Hardware

| Part | Qty | Notes |
|---|---|---|
| ESP32 DevKit 30 pin (ESP-WROOM-32) | 1 | on female headers; row spacing 25.4 mm |
| A4988 driver (Pololu format) | 1 | on headers, 1/8 step, with heatsink |
| NEMA17 stepper | 1 | about 1.2 A/phase |
| Rigid coupling 5×8×25 mm (D20) | 1 | 5 mm motor shaft → M8 pivot |
| LM2596 step-down | 1 | 12 V → 5 V, standing in a cradle |
| SSD1306 0.96" I2C OLED | 1 | on the tilted panel |
| KY-040 rotary encoder | 1 | menu |
| KW3A lever microswitch | 2 | tilt safety switches |
| NO push button | 1 | emergency STOP |
| Buzzer + LED | 1 + 1 | signals |
| 30×30×10 mm 5 V fan | 1 | blows on the A4988 heatsink |
| 7×5 cm perfboard | 1 | 24×18 holes |
| 12 V 2 A power supply | 1 | 5.5×2.1 mm plug |
| Inline 5×20 fuse holder + 2 A slow-blow fuse | 1 | on the 12 V positive |
| M8 threaded rod, nuts, M3/M4 screws | – | pivot and fixings |
| PETG | ~1.2 kg | less with a wooden base |

## Mechanics

- Table 300×250 mm hinged on an **M8 threaded rod**: free bearing on one side, **rigid coupling straight to the NEMA17** on the other (no cams or rods).
- The KW3A switches are **safety switches**, not working end stops: mounted horizontally on carriages sliding on vertical rails at the table ends, the table edge presses the lever only if it tilts too much. Height set with an M4 screw to trip at about 9°.
- Base 360×415 mm: **printed** (with a T cable channel) or **wood**, with a **0.6 mm marking template** for all the holes.
- Found at assembly: the hinge axis was too low and the switches would trip at 1–3.5°, inside normal rocking. Fix: **spacers** (10/15/20 mm) under both brackets, same holes, same distance between the brackets. With **20 mm** spacers they trip at 8.6–11.3° (adjustable).

![Hinge and direct-drive NEMA17](images/mechanism.png)
![Wooden base marking template](images/template.png)

## Electronics

ESP32 and A4988 on a 7×5 cm perfboard (A4988 lying flat next to the ESP32), 56 wires, layout generated and checked by a script. The LM2596 stands in a cradle inside the box; the 30 mm fan sits on the right wall in line with the driver heatsink, air exits from the rear slots. One-piece lid with a tilted console for display and encoder.
Power: **12 V 2 A** (peak about 1.5 A). A 12 V 1 A supply can't handle torque peaks.

![Schematic](images/schematic.png)
![Perfboard layout](images/perfboard.png)
![Electronics box with LM2596 cradle](images/box.png)

## Firmware

Arduino sketch with **AccelStepper**: OLED menu, safety switches on interrupt with a 20 ms check (a glitch doesn't stop anything), latched alarm until re-arm, emergency STOP, web server (`/`, `/stato`, `/imposta`, `/avvia`, `/stop`, `/riarma`, `/azzera`) and mDNS. Every requested position is also limited in software to ±7° (`SEMIAMPIEZZA_MAX_GRADI`).

The firmware will be published here after the bench tests.

> Code comments and on-screen texts are in Italian (`piano` = table, `azzera` = zero, `riarma` = re-arm, `velocita` = speed, `ampiezza` = amplitude, `durata` = duration).

💡 **You don't need to know how to program: ask Claude.** When the firmware is out, attach it to a chat with Claude and ask for help to set it up, compile and upload it, one step at a time.

## Status

- ✅ mechanics, electronics box and wooden-base template
- ✅ perfboard layout and full schematic, script-checked
- ✅ firmware with menu, web page, safety alarm, re-arm, zero and STOP (compiled)
- ✅ assembly (19 steps) and wiring (13 steps) HTML guides
- ✅ main parts printed, wooden base drilled with the template
- ⏳ reprint of the updated electronics box, perfboard wiring
- ⏳ set the switch carriages to trip at ~9°
- ⏳ firmware upload, bench test and first etched PCB

Files: [`stl/`](stl/) (STL + OpenSCAD sources, spacers in `stl/spacers/`), [`docs/`](docs/) (assembly and wiring guides in HTML, in Italian, schematic PDF, perfboard layout and wire list). Firmware after the bench tests.

Last modified: 09/12/2026

## License

- Code: [MIT](LICENSE)
- 3D models, diagrams and images: [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/)

---

**Author:** Massimiliano Sandrin - **[eMGi.it](https://www.emgi.it)** · Questions and comments below the article on the website.
