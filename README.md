<div align="center">

![Repo Traffic](https://komarev.com/ghpvc/?username=ak-pocket&label=Repo+Traffic&color=blue&style=flat-square)

</div>

<p align="center">
  <img src="https://img.shields.io/badge/language-C-red?style=flat-square&logo=c" alt="Language">
  <img src="https://img.shields.io/badge/mcu-STM32L151-red?style=flat-square" alt="MCU">
  <img src="https://img.shields.io/badge/framework-AKOS-red?style=flat-square" alt="Framework">
  <img src="https://img.shields.io/badge/hardware-AK%20Base%20Kit-red?style=flat-square" alt="Hardware">
</p>

# AK Pocket - Handheld game console built on AK Embedded Base Kit

> The AK Pocket is here, built on the AK Embedded Base Kit (STM32L151) with AKOS at its heart and a library of games.

<p align="center">
  <a href="resources/images/banner/banner_ak_pocket_2x1.png">
    <img src="resources/images/banner/banner_ak_pocket.gif" alt="AK Pocket: 16 games in your pocket - the 3D printed case running the Game Hub menu, the menu icons of all 16 games, and gameplay from each game on the AK Embedded Base Kit; click for the static 2:1 cover" width="1280" height="640"/>
  </a>
</p>

<hr>

## Gameplay Demo

<table align="center">
  <tr>
    <td align="center"><img src="resources/images/games/game_hub_demo.gif" alt="Game Hub gameplay demo" width="512"/></td>
  </tr>
</table>
<p align="center"><strong><em>Figure 1:</em></strong> Gameplay from the 16 games in Game Hub v1.1.0</p>

## Documentation

<div align="center">

| File | Description |
| :---: | :--- |
| [README.md](README.md) | Project overview, game list, and quick start. |
| [docs/01-guide-contributing-rules.md](docs/01-guide-contributing-rules.md) | Commit messages, file naming, and firmware release rules. |
| [docs/02-guide-3d-case.md](docs/02-guide-3d-case.md) | Printing, wiring, and assembling the 3D printed case. |
| [docs/03-guide-flashing-firmware.md](docs/03-guide-flashing-firmware.md) | Installing `ak-flash`, flashing the Game Hub and the bootloader, troubleshooting. |
| [docs/04-guide-game-list.md](docs/04-guide-game-list.md) | Every game in the Game Hub and its controls. |

</div>

## Introduction

AK Pocket turns the [AK Embedded Base Kit](https://epcb.vn/products/ak-embedded-base-kit-lap-trinh-nhung-vi-dieu-khien-mcu) into a pocket-sized handheld game console. The kit slides into a 3D printed case, and the **Game Hub** firmware of [AKOS](https://github.com/the-ak-foundation/akos) puts a library of games one button press away.

AK Pocket is for:

- **Kit owners** who want to turn their board into something they can play with and show off.
- **Embedded learners** who want to see what an event-driven RTOS can run on an MCU with 128 KB of Flash and 16 KB of RAM.
- **Makers** who want a small, hackable console to print, assemble, and customize.

This repository contains **ready-to-flash firmware binaries**, the **3D case files**, and the **documentation**. Game source code lives in the [AKOS repository](https://github.com/the-ak-foundation/akos) (`projects/game_hub`).

## What's Inside

### I. Hardware: AK Embedded Base Kit

<table align="center">
  <tr>
    <td align="center"><img src="resources/images/board/ak-embedded-base-kit-version-3.jpg" alt="AK Embedded Base Kit - STM32L151 - v3.0" width="480"/></td>
  </tr>
</table>
<p align="center"><strong><em>Figure 2:</em></strong> AK Embedded Base Kit - STM32L151</p>

- MCU **STM32L151CBT6**: 128 KB Flash, 16 KB RAM.
- **1.54" OLED** (SSD1309 driver), **3 buttons** (Up, Down, Mode), **buzzer**.
- **RS485**, **Qwiic** and **Grove** connectors.

<table align="center">
  <tr>
    <td align="center"><img src="resources/images/board/board-view-top-bottom.png" width="900"/></td>
  </tr>
</table>
<p align="center"><strong><em>Figure 3:</em></strong> Board view Top + Bottom</p>

### II. Case

<table align="center">
  <tr>
    <td align="center"><img src="resources/images/case/case_front_iso.png" alt="AK Pocket case front" width="400"/></td>
    <td align="center"><img src="resources/images/case/case_back_iso.png" alt="AK Pocket case back" width="400"/></td>
  </tr>
</table>
<p align="center"><strong><em>Figure 4:</em></strong> AK Pocket case, front and back</p>

A pocket-sized 3D printed case (64.2 x 87.7 x 16.4 mm) with a flat front, a clear lens over the OLED, printed key caps, an **ON / OFF** switch next to the USB-C port, and a sliding battery door for **2 x AAA** batteries. The kit can also run from USB.

STL files for any printer and ready-made plates for the Bambu Lab P2S are in [resources/case/](resources/case/). See [docs/02-guide-3d-case.md](docs/02-guide-3d-case.md).

### III. Firmware: AKOS Game Hub

**Flash layout:**

```text
[ 0x08000000 - 0x08001FFF ] : Bootloader Partition (8 KB)
=> ak-base-kit-stm32l151-boot.bin

[ 0x08002000 - 0x08002FFF ] : BSF Shared Partition (4 KB)
=> Used for data sharing between Bootloader and Application

[ 0x08003000 - 0x0801FFFF ] : Application Partition (116 KB)
=> AK Pocket Game Hub (or a standalone game such as Zomwar)
```

> **Warning:** Always flash the application at `0x08003000`. Flashing it at `0x08000000` overwrites the bootloader.

## Game List

<table align="center">
  <tr>
    <td align="center"><img src="resources/images/games/game_hub_menu.gif" alt="Game Hub menu" width="256"/><br/><strong>Game Hub menu</strong></td>
    <td align="center"><img src="resources/images/games/game_bike_racer.gif" alt="Bike Racer" width="256"/><br/><strong>Bike Racer</strong></td>
    <td align="center"><img src="resources/images/games/game_math_rush.gif" alt="Math Rush" width="256"/><br/><strong>Math Rush</strong></td>
  </tr>
  <tr>
    <td align="center"><img src="resources/images/games/game_hollow.gif" alt="Hollow" width="256"/><br/><strong>Hollow</strong></td>
    <td align="center"><img src="resources/images/games/game_ufo.gif" alt="UFO" width="256"/><br/><strong>UFO</strong></td>
    <td align="center"><img src="resources/images/games/game_map3d.gif" alt="3D Map" width="256"/><br/><strong>3D Map</strong></td>
  </tr>
  <tr>
    <td align="center"><img src="resources/images/games/game_block_stack.gif" alt="Block Stack" width="256"/><br/><strong>Block Stack</strong></td>
    <td align="center"><img src="resources/images/games/game_dino_runner.gif" alt="T-Rex" width="256"/><br/><strong>T-Rex</strong></td>
    <td align="center"><img src="resources/images/games/game_zomwar.gif" alt="Zomwar" width="256"/><br/><strong>Zomwar</strong></td>
  </tr>
  <tr>
    <td align="center"><img src="resources/images/games/game_eleven_meter.gif" alt="Eleven Meter" width="256"/><br/><strong>Eleven Meter</strong></td>
    <td align="center"><img src="resources/images/games/game_cat_dog.gif" alt="Cat vs Dog" width="256"/><br/><strong>Cat vs Dog</strong></td>
    <td align="center"><img src="resources/images/games/game_no_brake.gif" alt="No Brake" width="256"/><br/><strong>No Brake</strong></td>
  </tr>
  <tr>
    <td align="center"><img src="resources/images/games/game_pig_fury.gif" alt="Pig Fury" width="256"/><br/><strong>Pig Fury</strong></td>
    <td align="center"><img src="resources/images/games/game_in_the_depth.gif" alt="In The Depth" width="256"/><br/><strong>In The Depth</strong></td>
    <td align="center"><img src="resources/images/games/game_panda_jump.gif" alt="Panda Jump" width="256"/><br/><strong>Panda Jump</strong></td>
  </tr>
  <tr>
    <td align="center"><img src="resources/images/games/game_lumen_run.gif" alt="Lumen Run" width="256"/><br/><strong>Lumen Run</strong></td>
    <td align="center"><img src="resources/images/games/game_auto_snake.gif" alt="Auto Snake" width="256"/><br/><strong>Auto Snake</strong></td>
  </tr>
</table>

The Game Hub opens on a menu: **[Up]** / **[Down]** pick a game, **[Mode]** starts it.

<div align="center">

| Game | Description | Up | Down | Mode | Source / License |
| :--- | :--- | :---: | :---: | :---: | :--- |
| **Bike Racer** | Motorbike race through the bends, 5 laps. | Steer right | Steer left | Throttle | codingABI, MIT |
| **Math Rush** | Arithmetic quiz against the clock, pick 1 of 2 answers. | Right answer | Left answer | Confirm | AKOS, Apache-2.0 |
| **Hollow** | Escape a cave that keeps closing in. | Move right | Move left | - | AKOS, Apache-2.0 |
| **UFO** | Side-scrolling shooter, 3 HP and 3 bombs. | Fly up | Fly down | Fire | Athene Allen, MIT |
| **3D Map** | First-person 3D maze. | Forward | Turn left | Turn right | James Howard (Arduboy3D), MIT |
| **Block Stack** | Falling blocks, clear full rows. | Move right | Move left | Rotate | AKOS, Apache-2.0 |
| **T-Rex** | Endless runner, jump the cacti and duck the birds. | - | Duck | Jump | AlexIII (t-rex-duino), MIT |
| **Zomwar** | Lane defense: hold back the zombies with your gunner and the cars. | Move up | Move down | Fire | [zomwar-game](https://github.com/caotrongphuoc/zomwar-game), MIT |
| **Eleven Meter** | Penalty shootout against a goalkeeper. | Shoot center | Shoot left | Shoot right | [11m-game](https://github.com/caotrongphuoc/11m-game), MIT |
| **Cat vs Dog** | Throwing duel over a wall with wind, against the computer. | Aim higher | Aim lower | Hold to charge, release to throw | [cat-dog-fight](https://github.com/caotrongphuoc/cat-dog-fight), MIT |
| **No Brake** | Race down a winding road against the clock, past the traffic. | Steer right | Steer left | Hold to accelerate | [Project-NoBraKe](https://github.com/tranTrungDung05/Project-NoBraKe), MIT |
| **Pig Fury** | Brawler: punch, kick, and throw axes at the wolves coming from both sides. | Hit right | Hit left | Jump | [AK-Pig-Fury](https://github.com/Tr6r/AK-Pig-Fury), MIT |
| **In The Depth** | Steer a submarine past bombs and spikes, collect gifts. | Dive up | Dive down | - | [In_The_Depth_Game](https://github.com/KimThanhNguyen1409/In_The_Depth_Game), MIT |
| **Panda Jump** | Climb the bamboo, squash the bugs, dodge the arrows. | Move right | Move left | Tap to climb, hold to slide down | [Panda-Jump-Game](https://github.com/MinhQuocNguyenHoang/Panda-Jump-Game), MIT |
| **Lumen Run** | Collect power cells with a rover in a dark station and evade security drones. | Move up | Move down | Tap to pause, hold with Up/Down to steer left/right | AKOS, Apache-2.0 |
| **Auto Snake** | Watch the snake find its own route to food and trim its tail. | - | - | Back to the menu | AKOS, Apache-2.0 |

</div>

Zomwar, Eleven Meter, and Cat vs Dog are the author's standalone AK Base Kit projects; No Brake, Pig Fury, In The Depth, and Panda Jump are AK Base Kit games by other authors. All of them are ported into the Game Hub, and each one goes back to the Game Hub menu from its own menu (**Exit**, or hold **[Mode]** in Eleven Meter).

Full controls, game over buttons, and notes for every game: [docs/04-guide-game-list.md](docs/04-guide-game-list.md).

## Quick Start

AK Pocket runs on the **AK Embedded Base Kit v3** (1.54" **SSD1309** OLED).

1. **Install** [ak-flash](https://github.com/ak-embedded-software/ak-flash) and plug the kit into your PC over USB.
2. **Flash** the Game Hub at the application address:

   ```bash
   ak-flash /dev/ttyUSB0 resources/bin/ak-pocket-game-hub-v1.1.0.bin 0x08003000
   ```

3. **Play:** the kit restarts into the Game Hub menu.

Binaries in [resources/bin/](resources/bin/):

| File | Flash address | Description |
| :--- | :---: | :--- |
| `ak-pocket-game-hub-v1.1.0.bin` | `0x08003000` | Current Game Hub with 16 games, including Lumen Run and Auto Snake. |
| `ak-pocket-game-hub-v1.0.0.bin` | `0x08003000` | Previous Game Hub with 11 games and apps, including Mini Clock. |
| `zomwar-game-application.bin` | `0x08003000` | [Zomwar](https://github.com/caotrongphuoc/zomwar-game) as a standalone game (replaces the Game Hub). |
| `ak-base-kit-stm32l151-boot.bin` | `0x08000000` | AK Base Kit bootloader, only needed on a blank kit (flash with an ST-Link). |

Step-by-step guide and troubleshooting: [docs/03-guide-flashing-firmware.md](docs/03-guide-flashing-firmware.md).

## Build Your Own

1. Get an [AK Embedded Base Kit v3](https://epcb.vn/products/ak-embedded-base-kit-lap-trinh-nhung-vi-dieu-khien-mcu).
2. Print the case and fit the kit into it: [docs/02-guide-3d-case.md](docs/02-guide-3d-case.md).
3. Flash the firmware: [docs/03-guide-flashing-firmware.md](docs/03-guide-flashing-firmware.md).

## Credits

- [AKOS](https://github.com/the-ak-foundation/akos) and the Game Hub project: Apache-2.0, Copyright 2025 AK Foundation.
- [AK Embedded Base Kit](https://github.com/the-ak-foundation/ak-base-kit-stm32l151) bootloader: MIT, Copyright (c) 2022 AK Foundation.
- [Zomwar](https://github.com/caotrongphuoc/zomwar-game), [Eleven Meter](https://github.com/caotrongphuoc/11m-game), [Cat vs Dog Fight](https://github.com/caotrongphuoc/cat-dog-fight): MIT, Copyright (c) 2022 AK Foundation.
- [No Brake](https://github.com/tranTrungDung05/Project-NoBraKe), [Pig Fury](https://github.com/Tr6r/AK-Pig-Fury), [In The Depth](https://github.com/KimThanhNguyen1409/In_The_Depth_Game), [Panda Jump](https://github.com/MinhQuocNguyenHoang/Panda-Jump-Game): MIT, Copyright (c) 2022 AK Foundation.
- Ported games in the Game Hub, all MIT:
  - Dino Runner, from [t-rex-duino](https://github.com/AlexIII/t-rex-duino): Copyright (c) 2020 github.com/AlexIII
  - UFO: Copyright (c) 2018 Athene Allen
  - Map3D: Copyright (c) 2019 James Howard
  - Bike Racer: Copyright (c) 2022-2026 codingABI

The full license text of each ported game is in its folder under `projects/game_hub/app/games/` in the AKOS repository.

## Contact & Support

<p style="font-size: 20px;"><strong>Cao Trong Phuoc</strong> - Software Engineer - Embedded Systems</p>

``` Note
Thank you for visiting this repository.
If you have any questions, suggestions, or feedback about this project or firmware development, feel free to contact me directly.
```

<a href="https://github.com/caotrongphuoc">
  <img src="https://img.shields.io/badge/GitHub-caotrongphuoc-181717?style=for-the-badge&logo=github&logoColor=white"/>
</a>

<a href="https://www.linkedin.com/in/cao-trong-phuoc/">
  <img src="https://img.shields.io/badge/LinkedIn-Cao%20Trong%20Phuoc-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white"/>
</a>
