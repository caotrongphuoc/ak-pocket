<h1 align="center">Game list</h1>

This guide describes every game in the AK Pocket Game Hub and how to control it with the kit's three buttons: **[Up]**, **[Down]**, and **[Mode]**. It also lists the standalone games that are planned to join the Game Hub.

---

## Table of contents

- [I. Game Hub menu](#i-game-hub-menu)
- [II. Game Hub games](#ii-game-hub-games)
  - [1. Bike Racer](#1-bike-racer)
  - [2. Math Rush](#2-math-rush)
  - [3. Hollow](#3-hollow)
  - [4. UFO](#4-ufo)
  - [5. 3D Map](#5-3d-map)
  - [6. Block Stack](#6-block-stack)
  - [7. T-Rex (Dino Runner)](#7-t-rex-dino-runner)
- [III. Standalone games](#iii-standalone-games)
- [IV. Sources and licenses](#iv-sources-and-licenses)

---

## I. Game Hub menu

<!-- TODO: GIF of the Game Hub menu -->

| Button | Action |
| :---: | :--- |
| **[Up]** / **[Down]** | Move through the game list. Hold to scroll. |
| **[Mode]** | Start the selected game. |

The name in the table below is the name shown in the menu.

| Menu name | Game | Genre |
| :--- | :--- | :--- |
| BIKE RACER | Bike Racer | Racing |
| MATH RUSH | Math Rush | Quiz |
| HOLLOW | Hollow | Arcade |
| UFO | UFO | Shooter |
| 3D MAP | 3D Map | First-person maze |
| BLOCK STACK | Block Stack | Puzzle |
| T-REX | Dino Runner | Endless runner |

---

## II. Game Hub games

### 1. Bike Racer

<!-- TODO: gameplay GIF -->

A motorbike race seen from behind the rider. The road bends left and right; finish 5 laps. The bike keeps a gentle cruising speed on its own, and steering through a bend costs speed, so use the throttle to keep it up.

| Button | In game | After the race |
| :---: | :--- | :--- |
| **[Up]** | Steer right | Race again |
| **[Down]** | Steer left | Race again |
| **[Mode]** | Throttle | Back to the menu |

### 2. Math Rush

<!-- TODO: gameplay GIF -->

A quick arithmetic quiz (addition, subtraction, multiplication, division). Each question shows two answers; pick the right one before the timer runs out. Answering faster earns a time bonus, and every 10 questions the level goes up. The best score is kept while the kit is powered.

| Button | In game | Game over |
| :---: | :--- | :--- |
| **[Up]** | Select the right answer | Play again |
| **[Down]** | Select the left answer | |
| **[Mode]** | Confirm the selected answer | Back to the menu |

### 3. Hollow

<!-- TODO: gameplay GIF -->

You are trapped in a cave whose ceiling and floor keep closing in while debris falls from above. Keep moving to a spot with enough room before the gap closes on you, and survive as long as you can.

| Button | In game | Game over |
| :---: | :--- | :--- |
| **[Up]** | Move right | Play again |
| **[Down]** | Move left | Play again |
| **[Mode]** | | Back to the menu |

### 4. UFO

<!-- TODO: gameplay GIF -->

A side-scrolling shooter. Fly the UFO up and down, shoot the incoming enemies, and avoid getting hit. The UFO has 3 hit points and 3 bombs; a bomb clears the screen when things get busy.

| Button | In game | Game over |
| :---: | :--- | :--- |
| **[Up]** | Fly up | Play again |
| **[Down]** | Fly down | Play again |
| **[Mode]** | Fire | Back to the menu |
| **[Up] + [Down]** | Use a bomb | |

### 5. 3D Map

<!-- TODO: gameplay GIF -->

Walk through a maze in first-person 3D. Look around, explore the corridors, and open the map to see where you are.

| Button | In game |
| :---: | :--- |
| **[Up]** | Walk forward |
| **[Down]** | Turn left |
| **[Mode]** | Turn right |
| Hold **[Down] + [Mode]** for 2 s | Show the map. Press any button to close it. |

> **Note:** 3D Map has no exit to the menu yet. Press **RESET** on the kit to go back to the Game Hub.

### 6. Block Stack

<!-- TODO: gameplay GIF -->

Falling blocks: move and rotate each piece so it fills complete rows. Full rows are cleared and score points; clearing several rows at once scores more. The game ends when the stack reaches the top.

| Button | In game | Game over |
| :---: | :--- | :--- |
| **[Up]** | Move right | Back to the menu |
| **[Down]** | Move left | Back to the menu |
| **[Mode]** | Rotate | Play again |

### 7. T-Rex (Dino Runner)

<!-- TODO: gameplay GIF -->

An endless runner. The dinosaur runs on its own and gets faster over time; jump over the cacti and duck under the birds.

| Button | In game | Game over |
| :---: | :--- | :--- |
| **[Up]** | | Play again |
| **[Down]** | Duck (on the ground) or fall faster (in the air) | Play again |
| **[Mode]** | Jump | Back to the menu |

---

## III. Standalone games

These games were built by the author for the AK Embedded Base Kit as separate firmware. They are planned to be ported into the Game Hub so they can be played from the same menu.

| Game | Description | Controls | Repository | Status |
| :--- | :--- | :--- | :--- | :--- |
| **Zomwar** | Lane defense: hold back the zombies with your gunner and the cars. | **[Up]** / **[Down]** move between 5 lanes, **[Mode]** fires. | [zomwar-game](https://github.com/caotrongphuoc/zomwar-game) | Standalone binary in [resources/bin/](../resources/bin/). Game Hub port planned. |
| **Eleven Meter** | Five-kick penalty shootout against a goalkeeper; score at least 3 to win. | **[Down]** left, **[Up]** center, **[Mode]** right. | [11m-game](https://github.com/caotrongphuoc/11m-game) | Game Hub port planned. |
| **Cat vs Dog Fight** | Turn-based throwing duel over a wall, with wind; 1 player against the computer. | **[Up]** / **[Down]** aim, hold and release **[Mode]** to throw. | [cat-dog-fight](https://github.com/caotrongphuoc/cat-dog-fight) | Game Hub port planned (1 player only: the v3 kit has no nRF24 radio for 2 players). |

To play Zomwar now, flash its binary as described in [03-guide-flashing-firmware.md](03-guide-flashing-firmware.md#iv-flash-a-standalone-game).

---

## IV. Sources and licenses

The Game Hub games are part of [AKOS](https://github.com/the-ak-foundation/akos) (`projects/game_hub/app/games/`). The ported games keep the license of their original authors.

| Game | Folder in AKOS | Origin | License |
| :--- | :--- | :--- | :--- |
| Bike Racer | `bike_racer/` | Port of a game by codingABI | MIT, Copyright (c) 2022-2026 codingABI |
| Math Rush | `math_rush/` | AKOS original | Apache-2.0 |
| Hollow | `hollow/` | AKOS original | Apache-2.0 |
| UFO | `ufo/` | Port of a game by Athene Allen | MIT, Copyright (c) 2018 Athene Allen |
| 3D Map | `map3d/` | Adapted from Arduboy3D by James Howard | MIT, Copyright (c) 2019 James Howard |
| Block Stack | `block_stack/` | AKOS original | Apache-2.0 |
| Dino Runner | `dino_runner/` | Port of [t-rex-duino](https://github.com/AlexIII/t-rex-duino) by AlexIII | MIT, Copyright (c) 2020 github.com/AlexIII |
| Zomwar, Eleven Meter, Cat vs Dog Fight | (planned) | Author's own games | MIT, Copyright (c) 2022 AK Foundation |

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
