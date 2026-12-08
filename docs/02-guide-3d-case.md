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

Pick the variant that matches your kit:

| Variant | Size (W x H x D) | Use when |
| :--- | :--- | :--- |
| `grove` | 64.2 x 87.7 x 16.4 mm | The kit has the 3 Grove connectors soldered. |
| `nogrove` | 64.2 x 87.7 x 14.6 mm | The kit has no Grove connectors (marked DNP in schematic v3). |

Key features:

- **Flat front:** a 1.0 mm clear lens sits flush in the front shell, with a black bezel underneath that rests on the OLED glass.
- **Low key caps:** printed caps sit on the TS-1102S buttons and stick out 1.2 mm (`grove`) or 1.7 mm (`nogrove`).
- **2 x AAA:** battery box at the bottom with a sliding battery door and slots for the contacts of a store-bought 2 x AAA holder; a 5 V boost module feeds the kit through J9.
- **Side power switch** with ON / OFF engraved, and an L-shaped keychain hole in the bottom-right corner.

<table align="center">
  <tr>
    <td align="center"><img src="../resources/images/case/case_exploded.png" alt="Exploded view" width="480"/></td>
    <td align="center"><img src="../resources/images/case/case_inside_battery.png" alt="Inside with batteries" width="480"/></td>
  </tr>
</table>
<p align="center"><strong><em>Figure 2:</em></strong> Exploded view and inside view</p>

<table align="center">
  <tr>
    <td align="center"><img src="../resources/images/case/case_technical_drawing.png" alt="Technical drawing" width="900"/></td>
  </tr>
</table>
<p align="center"><strong><em>Figure 3:</em></strong> Main views and dimensions (v7.1, Grove variant)</p>

Full dimensions: [technical drawing (PDF)](../resources/case/ak_pocket_v7_drawing.pdf). The PDF is from v7; v7.1 keeps the same outer dimensions.

### What changed in v7.1

v7.1 keeps the v7 shape and fit. It changes the engravings and the battery box:

- **Front:** plain, with no signature. Only "OK" and the 2 arrows under the keys remain, 4 mm tall.
- **Side doors:** plain, with no text. The finger grooves at the top edge stay.
- **Switch side:** "OFF" / "ON" 1.9 mm tall.
- **Back:** the "AK BASE KIT STM32L151" line is gone. The logo is the AK symbol only, 1.4 times larger (35.9 x 34.9 mm), centered, in a 0.8 mm deep recess. The logo inlay on plate 2 matches it.
- **Battery box:** new slots hold the metal contacts of a store-bought 2 x AAA holder (see [Section IV](#iv-extra-parts)).
- **Battery door:** "+" and "-" marks 3.5 mm tall above each battery replace the old text and arrow.
- The lens and the lens cut file are unchanged.

---

## II. Files

All case files are in [resources/case/](../resources/case/):

```
resources/case/
├── 3mf_p2s/                  # v7.1 plates for Bambu Lab P2S (one plate per material)
├── stl_grove/                # v7.1 STL parts, Grove variant
├── stl_nogrove/              # v7.1 STL parts, no-Grove variant
├── source/                   # v7 OpenSCAD source, lens cut file (DXF/SVG), logo
└── ak_pocket_v7_drawing.pdf  # technical drawing
```

Every STL is already in print orientation, with the same part as on the P2S plates.

| STL part | Description | Suggested color |
| :--- | :--- | :--- |
| `*_front.stl` | Front shell (outer face down) | Main color |
| `*_back.stl` | Back shell with battery box and switch holder | Main color |
| `*_bezel.stl` | Screen bezel (top face down) | Matte black |
| `*_lens.stl` | 1.0 mm lens. Print in clear PETG at 100% infill, or laser cut 1 mm acrylic from `source/ak_pocket_v7_lens_mica_1mm.dxf` / `.svg` | Clear |
| `*_key_cap.stl` (print 3), `*_rst_cap.stl` | Low key caps with a bottom flange so they cannot fall out | Black |
| `*_bat_door.stl`, `*_door_r.stl`, `*_door_l.stl` | Battery door and 2 sliding side doors | Main color |
| `*_logo_inlay.stl` | Optional logo inlay for the back | Contrast color |

---

## III. Printing

### 1. Any printer (STL)

- PLA or PETG, 0.2 mm layers, no support.
- Lens: 0.1 mm layers with ironing on the top surface. A laser-cut acrylic lens is much clearer.

### 2. Bambu Lab P2S (3MF)

Each `.3mf` file in `3mf_p2s/` is one plate in one material, with every part already oriented and centered on the 256 x 256 bed. Use the 3 files that match your variant (`grove_16.4mm` or `nogrove_14.6mm`).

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
| 1 | Slide switch SS12D00G3 (3 mm lever) | Bend the 3 pins flat or cut them to 1 mm, then solder wires. |
| 1 | 5 V boost module, max 16 x 11.4 x 4 mm, input from 2.0 V | For example Pololu U1V11F5. |
| 1 | Schottky diode 1N5819 or SS14 | Blocks USB current from flowing back into the boost module. |
| 2 | 2.0 mm pitch right-angle male pins | Plug into J9. |
| - | AWG28-30 wire | |

> **Note:** The case works without the battery parts. Leave them out and power the kit from USB.

---

## V. Battery wiring

<table align="center">
  <tr>
    <td align="center"><img src="../resources/images/case/case_wiring_battery.png" alt="Battery wiring" width="900"/></td>
  </tr>
</table>
<p align="center"><strong><em>Figure 4:</em></strong> Battery wiring to J9</p>

```text
Battery+ (left end of battery box) -> switch -> boost IN+
Battery- (left end of battery box) ----------> boost IN-
boost OUT+ -> 1N5819 anode -> cathode -> J9 pin 10 (+5V)
boost OUT- ---------------------------> J9 pin 9  (GND)
```

1. Set the boost module output to exactly 5.0 V **before** connecting it to the kit.
2. Check J9 with a multimeter: with USB plugged in, pin 10 should read about 4.6 V against pin 9.
3. The case floor under J9 is thinned to 0.6 mm to make room for the right-angle pins.
4. Route the battery wires along the open channel in the left block, through the slot in the divider, around the bottom-left screw post, to the switch.
5. USB and batteries can be connected at the same time. Switch OFF when running from USB for a long time to save the batteries.

---

## VI. Assembly

1. Push the battery contacts into the slots of the battery box from the PCB side, before closing the case. The wire end has 2 single slots, 11.2 mm wide, with a 0.6 mm wall between them so the terminals cannot touch: the spring contact ("-") and the flat contact ("+"). The other end has one 23 mm slot for the double contact. The slots are 0.9 mm thick. Put the spring contact at the end marked "-" on the battery door.
2. Put the switch into its holder on the left side (lever through the slot) and fix it with a drop of glue. Stick the boost module to the floor in the top corner area.
3. Plug the 2 male pins into J9 pins 9/10 and place the PCB on the 4 posts.
4. Remove the 4 original black key caps. Drop the 3 printed key caps and the reset cap into their holes from the inside of the front shell.
5. Glue the lens into the screen recess (a few dots of UV glue or thin double-sided tape). Place the black bezel over the OLED.
6. Close the front shell and fit the 4 M3 x 12 screws from the back.
7. Fit the 2 side doors: slide them into the rails from the top edge and push down until they click. To open, press the finger groove at the top and push up.
8. Insert the batteries and slide the battery door up until it clicks.

<table align="center">
  <tr>
    <td align="center"><img src="../resources/images/case/case_section.png" alt="Cross sections of both variants" width="900"/></td>
  </tr>
</table>
<p align="center"><strong><em>Figure 5:</em></strong> Cross sections, Grove and no-Grove variants</p>

---

## VII. Customizing the case

The case is generated from [source/ak_pocket_v7.scad](../resources/case/source/ak_pocket_v7.scad) with [OpenSCAD](https://openscad.org/).

> **Note:** This source is still v7. It still has the signature, the door text, and the full AK Foundation logo, and it has no battery contact slots. Use the v7.1 STL or 3MF files to print the current case.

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
