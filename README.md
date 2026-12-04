<div align="center">

![Repo Traffic](https://komarev.com/ghpvc/?username=ak-pocket&label=Repo+Traffic&color=blue&style=flat-square)

</div>

<p align="center">
  <img src="https://img.shields.io/badge/mcu-STM32L151-red?style=flat-square" alt="MCU">
  <img src="https://img.shields.io/badge/rtos-AKOS-red?style=flat-square" alt="RTOS">
  <img src="https://img.shields.io/badge/hardware-AK%20Base%20Kit-red?style=flat-square" alt="Hardware">
  <img src="https://img.shields.io/badge/license-Apache--2.0-blue?style=flat-square" alt="License">
  <img src="https://img.shields.io/github/v/release/caotrongphuoc/ak-pocket?style=flat-square&label=release" alt="Release">
</p>

# AK Pocket - Handheld game console built on AK Embedded Base Kit

> The AK Pocket is here, built on the AK Embedded Base Kit (STM32L151) with AKOS at its heart and a library of games.

<!-- TODO: banner GIF 2:1, finished device in its case running the Game Hub menu -->

<hr>

## Gameplay Demo

<!-- TODO: 30-60 s gameplay video -->

*Coming soon.*

## Documentation

<div align="center">

| File | Description |
| :---: | :--- |
| [README.md](README.md) | Project overview, game list, and quick start. |
| [docs/01-guide-contributing-rules.md](docs/01-guide-contributing-rules.md) | Commit messages, file naming, and firmware release rules. |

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

- MCU **STM32L151CBT6**: 128 KB Flash, 16 KB RAM.
- **1.54" OLED**, **3 buttons** (Up, Down, Mode), **buzzer**.
- **RS485**, **Qwiic** and **Grove** connectors.

### II. Case

A two-part 3D printed shell with extended button caps, an OLED window, a buzzer opening, and a USB cut-out. Version 1 is USB powered (battery support is planned for v2).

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

<!-- TODO: add a GIF for each game -->

<div align="center">

| Game | Description | Buttons | Source / License |
| :--- | :--- | :--- | :--- |
| **Bike Racer** | *TBD* | *TBD* | codingABI, MIT |
| **Math Rush** | *TBD* | *TBD* | AKOS, Apache-2.0 |
| **Hollow** | *TBD* | *TBD* | AKOS, Apache-2.0 |
| **UFO** | *TBD* | *TBD* | Athene Allen, MIT |
| **Map3D** | *TBD* | *TBD* | James Howard, MIT |
| **Block Stack** | *TBD* | *TBD* | AKOS, Apache-2.0 |
| **Dino Runner** | *TBD* | *TBD* | AlexIII (t-rex-duino), MIT |
| **Zomwar** *(standalone)* | *TBD* | *TBD* | AK Foundation, MIT |

</div>

## Quick Start

<!-- TODO: fill in file names once v1.0.0 binaries are released -->

1. **Download** the Game Hub `.bin` that matches your OLED (`sh1106` or `ssd1309`) from [Releases](https://github.com/caotrongphuoc/ak-pocket/releases).
2. **Flash** it at the application address:

   ```bash
   ak-flash /dev/ttyUSB0 ak-pocket-game-hub-vX.Y.Z-<oled>.bin 0x08003000
   ```

3. **Play:** reset the kit and pick a game from the Game Hub menu.

## Build Your Own

1. Get an [AK Embedded Base Kit](https://epcb.vn/products/ak-embedded-base-kit-lap-trinh-nhung-vi-dieu-khien-mcu).
2. Print the case.
3. Fit the kit into the case.
4. Flash the firmware (see [Quick Start](#quick-start)).

## Credits

- [AKOS](https://github.com/the-ak-foundation/akos) and the Game Hub project: Apache-2.0, Copyright 2025 AK Foundation.
- [AK Embedded Base Kit](https://github.com/the-ak-foundation/ak-base-kit-stm32l151) bootloader: MIT, Copyright (c) 2022 AK Foundation.
- [Zomwar](https://github.com/caotrongphuoc/zomwar-game): MIT, Copyright (c) 2022 AK Foundation.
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
