<h1 align="center">3D printed case guide</h1>

This guide covers the AK Pocket v7.1 case: which files to print, printer settings, the parts to buy, the battery wiring, and the assembly steps. The case fits the AK Embedded Base Kit (board v3 / REV 2.3), has a flat front with a clear lens over the OLED, and runs on 2 x AAA batteries or USB.

---

## Table of contents

- [I. Overview](#i-overview)
- [II. Files](#ii-files)
- [III. Printing](#iii-printing)
- [IV. Extra parts](#iv-extra-parts)
- [V. Battery wiring](#v-battery-wiring)
- [VI. Assembly](#vi-assembly)
- [VII. Customizing the case](#vii-customizing-the-case)

---

## I. Overview

<table align="center">
  <tr>
    <td align="center"><img src="../resources/images/case/case_overview.png" alt="AK Pocket v7.1 case overview" width="900"/></td>
  </tr>
</table>
<p align="center"><strong><em>Figure 1:</em></strong> AK Pocket v7.1 case, front, back, and cross section</p>

Size: **64.2 x 87.7 x 16.4 mm** (W x H x D). There is one variant. It has room for the 3 Grove connectors on the right edge of the kit, and it fits a kit without them as well.

Key features:

- **Flat front:** a 1.0 mm clear lens sits flush in the front shell. A black bezel sits under it, 0.2 mm above the OLED glass.
- **Printed key caps:** they stick out about 2.3 mm. The marks under the keys match the board: down arrow, up arrow, and Enter, from left to right. The reset cap is at the top left.
- **Ports on the right edge** (seen from the front): the USB-C port, the **ON / OFF** power switch next to it, and a window for the RS485 (J10), UART3 (J4), and I2C (J7) connectors. A sliding side door covers the window and the top of the USB-C slot; slide it out to plug in a cable.
- **Left edge:** room for a right-angle 1 x 7 header on the SWD / UART1 row, under the other sliding side door.
- **2 x AAA:** battery box at the bottom with a sliding battery door and slots for the contacts of a store-bought 2 x AAA holder. The batteries feed the kit's own 5 V rail through a diode, with no extra module.

<table align="center">
  <tr>
    <td align="center"><img src="../resources/images/case/case_exploded.png" alt="Exploded view" width="480"/></td>
    <td align="center"><img src="../resources/images/case/case_doors_open.png" alt="Side doors and battery door open" width="480"/></td>
  </tr>
</table>
<p align="center"><strong><em>Figure 2:</em></strong> Exploded view, and the side doors and battery door slid open</p>

<table align="center">
  <tr>
    <td align="center"><img src="../resources/images/case/case_technical_drawing.png" alt="Technical drawing" width="900"/></td>
  </tr>
</table>
<p align="center"><strong><em>Figure 3:</em></strong> Main views and dimensions</p>

Full dimensions: [technical drawing (PDF)](../resources/case/ak_pocket_v7.1_drawing.pdf).

### What changed in this revision

- **Mirror fix:** the earlier files were a mirror image of the board, so the reset key and the USB-C port were on the wrong side. Every part and the lens cut file are flipped back. Seen from the front, the reset key is at the top left and the USB-C port on the right edge, as on the [board](../resources/images/board/board-view-top-bottom.png). All marks still read the right way, and the 2 side doors changed sides.
- **One variant:** the thinner no-Grove variant is gone.
- **No boost module:** the batteries now feed the kit's 5 V rail through a Schottky diode (see [Section V](#v-battery-wiring)).
- **Power switch:** it moved to the right edge, next to the USB-C port, with "ON" / "OFF" on either side. A pocket inside the front shell holds an SS12D00 switch.
- **Ports:** the USB-C slot is wider (10 x 7.3 mm). The port window is 13 mm longer and now shows RS485, UART3, and I2C. The side door on that edge has a thin tongue that covers the top of the USB-C slot.
- **Speaker grille:** the 4 x 4 grille in the back shell now sits over the buzzer (L1), at the top right seen from the back. The mirror fix had moved it to the other side.
- **SWD / UART1 header:** the inner wall of the front shell is 5 mm lower over 20 mm, so a right-angle 1 x 7 header fits.
- **Fit:** the 4 corners have the same 4 mm radius, the side doors close with about 0.05 mm of play, the door ends are filled in, and a blocked part of a door rail is open again.
- **Bezel and key caps:** the bezel is 0.5 mm lower. The key caps are 1.1 mm longer and stick out about 2.3 mm.
- **Wire routing:** the back shell has a wire hole at the end of the battery channel. The inside of the front shell has 2 wire lanes from that hole to the switch.
- **Marks:** down arrow, up arrow, and Enter under the keys instead of "OK". The back keeps the 1.4 times larger AK logo. The battery door keeps the "+" and "-" marks.

---

## II. Files

All case files are in [resources/case/](../resources/case/):

```
resources/case/
├── 3mf_p2s/                    # plates for Bambu Lab P2S (one plate per material)
├── stl_grove/                  # STL parts
├── source/                     # v7 OpenSCAD source, lens cut file (DXF/SVG), logo
└── ak_pocket_v7.1_drawing.pdf  # technical drawing
```

Every STL is already in print orientation, with the same part as on the P2S plates.

| STL part | Description | Suggested color |
| :--- | :--- | :--- |
| `*_front.stl` | Front shell (outer face down), with the switch pocket and wire lanes | Main color |
| `*_back.stl` | Back shell with the battery box, contact slots, and wire hole | Main color |
| `*_bezel.stl` | Screen bezel | Matte black |
| `*_lens.stl` | 1.0 mm lens. Print in clear PETG at 100% infill, or laser cut 1 mm acrylic from `source/ak_pocket_v7_lens_mica_1mm.dxf` / `.svg` | Clear |
| `*_key_cap.stl` (print 3), `*_rst_cap.stl` | Key caps with a bottom flange so they cannot fall out | Black |
| `*_bat_door.stl`, `*_door_l.stl`, `*_door_r.stl` | Battery door and 2 sliding side doors. `door_l` goes on the USB-C edge. | Main color |
| `*_logo_inlay.stl` | Optional logo inlay for the back | Contrast color |

---

## III. Printing

### 1. Any printer (STL)

- PLA or PETG, 0.2 mm layers, no support.
- Lens: 0.1 mm layers with ironing on the top surface. A laser-cut acrylic lens is much clearer.

### 2. Bambu Lab P2S (3MF)

Each `.3mf` file in `3mf_p2s/` is one plate in one material, with every part already oriented and centered on the 256 x 256 bed.

1. Bambu Studio: **File > Import > Import 3MF/STL**. If it asks "load geometry only", answer **Yes** (the files carry no presets).
2. Printer: **Bambu Lab P2S 0.4 nozzle**. Plate: **Textured PEI Plate**.
3. No support, no brim.

| Plate | Parts | Material | Process | Notes |
| :--- | :--- | :--- | :--- | :--- |
| `plate1_body_main_color` | Front, back, battery door, 2 side doors | PLA, main color | 0.20mm Standard @BBL P2S | Outer faces down, so the PEI texture ends up on the outside. 3 walls, 15% gyroid infill. |
| `plate2_bezel_keys_black` | Bezel, 3 key caps, reset cap, logo | Matte black PLA | 0.12mm Fine @BBL P2S | Thin layers keep the cap edges and the logo sharp. |
| `plate3_lens_clear` | 1 mm screen lens | Clear PETG (PETG HF) | 0.12mm Fine @BBL P2S | 100% sparse infill, Aligned Rectilinear, slow outer wall (60 mm/s), ironing on top. On a Smooth PEI Plate, turn the glossy bottom face outward. |

Estimated time and filament (check the exact numbers after slicing):

| Plate | Time | Filament |
| :--- | :--- | :--- |
| 1 | about 1.5 to 2 h | about 45 to 55 g PLA |
| 2 | about 30 to 40 min | under 10 g PLA |
| 3 | about 15 min | about 2 g PETG |

### 3. After printing

- Slide the 2 side doors and the battery door. If they are too tight, sand the rails lightly with 400 grit paper.
- Each key cap must drop freely into its hole. If one sticks, sand the cap body lightly.

---

## IV. Extra parts

| Qty | Part | Note |
| :---: | :--- | :--- |
| 4 | M3 x 12 countersunk screw, DIN 7991 / ISO 10642 (head D6.0, hex socket) | Heads sit flush with the back. |
| 2 | AAA battery | |
| 1 set | Battery contacts from a store-bought 2 x AAA holder: 2 single (spring "-" and flat "+") + 1 double | Push them into the slots of the battery box. |
| 1 | Mini slide switch SS12D00G4 (body 8.6 x 3.6 x 3.5 mm, 4 mm lever) | The lever sticks out about 2 mm. SS12D00G3 also fits, but its lever sticks out only about 1 mm. |
| 1 | Schottky diode 1N5817 | Required: it stops USB power from flowing back into the batteries. |
| - | 26 to 28 AWG soft wire, hot glue or Kapton tape | |
| 1 | Right-angle 1 x 7 male header, 2.54 mm (optional) | For the SWD / UART1 row. Cut the pins to about 4.3 mm past the plastic body. |

> **Note:** The case works without the battery parts. Leave them out and power the kit from USB.

---

## V. Battery wiring

<table align="center">
  <tr>
    <td align="center"><img src="../resources/images/case/case_wiring_battery.png" alt="Battery wiring" width="900"/></td>
  </tr>
</table>
<p align="center"><strong><em>Figure 4:</em></strong> Battery wiring</p>

```text
Battery+ -> switch end pin, switch middle pin -> 1N5817 anode -> cathode (silver band) -> D4 cathode (+5V rail)
Battery- -> USB-C J1 metal shell (GND)
```

1. The 2 AAA cells are in series (about 3 V). The spring goes at the "-" end, the flat contact at the "+" end, and the double contact joins the 2 cells at the far end.
2. **Red (+):** from the "+" contact to the end pin of the switch. From the middle pin of the switch, through the 1N5817 diode (silver band toward the board), to the cathode end (the end with the band) of D4 on the bottom of the board. That pad is the +5V rail; the kit's LDO makes 3.3 V from it.
3. **Black (-):** from the "-" contact to the metal shell of the USB-C port J1 on the bottom of the board. The shell is GND.
4. **The diode is required.** With USB plugged in and the switch ON, it stops 5 V from flowing back into the batteries. Alkaline AAA cells that get charged swell and leak.
5. On batteries the 3.3 V rail runs at about 2.5 to 2.8 V. The STM32L151 and the OLED boost converter (TPS61040, works from 1.8 V) keep running; the CH340 is only needed on USB.
6. Wire lengths: red from the battery about 40 mm, red from the switch about 50 mm (with the diode), black about 55 mm.
7. Routing: the solder tab of each contact goes through its slot into the channel behind the battery box. All 3 wires leave through the wire hole at the end of the channel, each in its own place so they do not cross. Press the red wire from the battery into the inner lane and the red wire from the switch into the outer lane on the inside of the front shell. Under the board, run the black wire along the board edge and the red wire higher up, close to the back shell, about 2 mm apart. A drop of hot glue or Kapton tape keeps them in place.

<table align="center">
  <tr>
    <td align="center"><img src="../resources/images/case/case_inside_battery.png" alt="Inside the back shell with batteries" width="700"/></td>
  </tr>
</table>
<p align="center"><strong><em>Figure 5:</em></strong> Back shell from the inside, with the batteries and the parts on the bottom of the board</p>

---

## VI. Assembly

1. Push the battery contacts into the slots of the battery box from the PCB side, before closing the case. The wire end has 2 single slots, 11.2 mm wide, with a 0.6 mm wall between them so the terminals cannot touch: the spring contact ("-") and the flat contact ("+"). The other end has one 23 mm slot for the double contact. The slots are 0.9 mm thick. Put the spring contact at the end marked "-" on the battery door.
2. Push the slide switch into its pocket on the inside of the front shell, next to the USB-C slot, with the lever through the 4.5 x 2.4 mm slot. Fix it with a drop of hot glue.
3. Solder the wires as in [Section V](#v-battery-wiring).
4. If the kit has the right-angle SWD / UART1 header, cut its pins to about 4.3 mm past the plastic body so the side door closes.
5. Remove the 4 original black key caps. Drop the 3 printed key caps and the reset cap into their holes from the inside of the front shell.
6. Glue the lens into the screen recess (a few dots of UV glue or thin double-sided tape). Place the black bezel over the OLED, centered on the display area.
7. Place the board in the front shell, then fit the back shell and the 4 M3 x 12 screws from the back.
8. Fit the 2 side doors: `door_l`, with the tongue, goes on the USB-C edge. Slide each door into the rails from the top edge and push it down until it closes. To plug in USB or a cable on the right edge, slide that door up and out.
9. Insert the batteries and slide the battery door up until it clicks.

<table align="center">
  <tr>
    <td align="center"><img src="../resources/images/case/case_section.png" alt="Cross section" width="900"/></td>
  </tr>
</table>
<p align="center"><strong><em>Figure 6:</em></strong> Cross section through the screen center and the middle key</p>

---

## VII. Customizing the case

The case was first generated from [source/ak_pocket_v7.scad](../resources/case/source/ak_pocket_v7.scad) with [OpenSCAD](https://openscad.org/).

> **Note:** This source is still v7. It has the mirror error, the old switch and boost module layout, the signature, the door text, and the full AK Foundation logo. Use the STL or 3MF files to print the current case.

Main parameters:

```text
GROVE     = true | false         // kit with or without Grove connectors
KEEP_CAPS = false                // true: keep the original black caps (keys stick out about 7 mm)
SCHEME    = "classic" | "silver" | "red" | ... | "purple"   // preview colors only
SIGNATURE = "PhuocCT2"           // text engraved on the front, or SIG_SVG = "signature.svg"
SLOGAN1 / SLOGAN2                // text engraved on the left side door
```

Export one part:

```bash
openscad -o front.stl -D 'PART="front"' -D GROVE=true ak_pocket_v7.scad
```

`PART` values: `front`, `back`, `bezel`, `lens`, `bat_door`, `door_r`, `door_l`, `logo_inlay`, `key_cap`, `rst_cap`, `lens_2d`.

The signature uses the **Kaushan Script** font (SIL Open Font License). Download `KaushanScript-Regular.ttf` from [Google Fonts](https://fonts.google.com/specimen/Kaushan+Script) and put it next to the `.scad` file before exporting.

> **Note:** Measure your own kit before changing dimensions: `grove_h` (Grove connector height, currently 6.0 mm) and `sw_top` (TS-1102S button height, currently 7.0 mm).

---

## Contact & Support

<p style="font-size: 20px;"><strong>Cao Trong Phuoc</strong> - Software Engineer - Embedded Systems</p>

```
Thanks for stopping by this repository.
If you have any questions, suggestions, or feedback about this project
or about firmware development in general, feel free to reach out to me directly.
```

<a href="https://github.com/caotrongphuoc">
  <img src="https://img.shields.io/badge/GitHub-caotrongphuoc-181717?style=for-the-badge&logo=github&logoColor=white"/>
</a>

<a href="https://www.linkedin.com/in/cao-trong-phuoc/">
  <img src="https://img.shields.io/badge/LinkedIn-Cao%20Trong%20Phuoc-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white"/>
</a>
