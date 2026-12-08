<h1 align="center">Flashing firmware</h1>

This guide shows how to put the AK Pocket firmware on an AK Embedded Base Kit v3 (SSD1309 OLED): installing `ak-flash`, flashing the Game Hub over USB, flashing the bootloader on a blank kit, and fixing common errors.

---

## Table of contents

- [I. Before you start](#i-before-you-start)
- [II. Install ak-flash](#ii-install-ak-flash)
- [III. Flash the Game Hub](#iii-flash-the-game-hub)
- [IV. Flash a standalone game](#iv-flash-a-standalone-game)
- [V. Flash the bootloader (blank kit only)](#v-flash-the-bootloader-blank-kit-only)
- [VI. Troubleshooting](#vi-troubleshooting)

---

## I. Before you start

The STM32L151 flash is split into three partitions:

```text
[ 0x08000000 - 0x08001FFF ] : Bootloader Partition (8 KB)
=> ak-base-kit-stm32l151-boot.bin

[ 0x08002000 - 0x08002FFF ] : BSF Shared Partition (4 KB)
=> Used for data sharing between Bootloader and Application

[ 0x08003000 - 0x0801FFFF ] : Application Partition (116 KB)
=> AK Pocket Game Hub, or one standalone game
```

The application partition holds **one firmware at a time**: the Game Hub, or a standalone game such as Zomwar. Flashing one replaces the other.

| File in [resources/bin/](../resources/bin/) | Address | When to flash |
| :--- | :---: | :--- |
| `ak-pocket-game-hub-v1.1.0.bin` | `0x08003000` | Current Game Hub with 16 games. |
| `ak-pocket-game-hub-v1.0.0.bin` | `0x08003000` | Previous Game Hub with Mini Clock. |
| `zomwar-game-application.bin` | `0x08003000` | Only if you want Zomwar on its own. |
| `ak-base-kit-stm32l151-boot.bin` | `0x08000000` | Only on a blank kit, or after the bootloader was erased. |

> **Warning:** Always flash an application at `0x08003000`. Flashing it at `0x08000000` overwrites the bootloader, and the kit then needs an ST-Link to recover (see [Section V](#v-flash-the-bootloader-blank-kit-only)).

You need:

- An AK Embedded Base Kit v3 (1.54" SSD1309 OLED).
- A USB cable for the kit's USB port.
- A Linux PC (or a Raspberry Pi) to run `ak-flash`.

---

## II. Install ak-flash

[ak-flash](https://github.com/ak-embedded-software/ak-flash) is a small CLI that sends a firmware to the kit's bootloader over the USB serial port.

```bash
git clone https://github.com/ak-embedded-software/ak-flash.git
cd ak-flash
make
sudo make install
```

Check that it is on the `PATH`. Run without arguments, it prints its usage:

```bash
ak-flash
```

> **Note:** Some documents write the command as `ak_flash`. The installed binary is `ak-flash`.

Give your user access to the serial port (log out and back in afterwards):

```bash
sudo usermod -aG dialout $USER
```

---

## III. Flash the Game Hub

1. Plug the kit into the PC and find its port:

   ```bash
   ls /dev/ttyUSB*
   ```

2. Flash the Game Hub at the application address:

   ```bash
   ak-flash /dev/ttyUSB0 resources/bin/ak-pocket-game-hub-v1.1.0.bin 0x08003000
   ```

3. When it finishes, the kit restarts into the Game Hub menu. Use **[Up]** / **[Down]** to pick a game and **[Mode]** to start it. See [04-guide-game-list.md](04-guide-game-list.md) for the controls of every game.

---

## IV. Flash a standalone game

A standalone game uses the same application address as the Game Hub:

```bash
ak-flash /dev/ttyUSB0 resources/bin/zomwar-game-application.bin 0x08003000
```

To go back to the Game Hub, flash `ak-pocket-game-hub-v1.1.0.bin` again as in [Section III](#iii-flash-the-game-hub).

---

## V. Flash the bootloader (blank kit only)

`ak-flash` talks to the bootloader, so it cannot install the bootloader itself. If the kit already runs any AK firmware (the factory demo, Zomwar, the Game Hub...), the bootloader is there and you can skip this section.

On a blank kit, or after the bootloader was overwritten, flash it through the SWD header with an **ST-Link**:

- With [STM32CubeProgrammer](https://www.st.com/en/development-tools/stm32cubeprog.html) (the tool used by the AK Base Kit `boot/Makefile`):

  ```bash
  STM32_Programmer_CLI -c port=SWD -w resources/bin/ak-base-kit-stm32l151-boot.bin 0x08000000 -rst
  ```

- Or with the open source [stlink](https://github.com/stlink-org/stlink) tools:

  ```bash
  st-flash write resources/bin/ak-base-kit-stm32l151-boot.bin 0x08000000
  ```

Then flash the Game Hub over USB as in [Section III](#iii-flash-the-game-hub).

---

## VI. Troubleshooting

| Problem | Fix |
| :--- | :--- |
| `Permission denied` on `/dev/ttyUSB0` | Add your user to the `dialout` group (see [Section II](#ii-install-ak-flash)), or run the command once with `sudo`. |
| No `/dev/ttyUSB*` appears | Try another cable (some are charge-only) or another USB port. Check `dmesg \| tail` right after plugging the kit in. |
| `invalid arguments` | `ak-flash` needs exactly 3 arguments: port, file, address. |
| `ak-flash` waits forever or fails the handshake | Put the kit into boot mode by hand: hold **[Mode]**, press and release **RESET**, keep **[Mode]** held until the LIFE LED blinks fast, then run the command again. Close any serial monitor that holds the port. |
| Checksum error on the first try | Run the same command again. |
| The screen stays black after flashing | Make sure the application was flashed at `0x08003000`. If the bootloader was overwritten, restore it as in [Section V](#v-flash-the-bootloader-blank-kit-only). |
| The picture is shifted or garbled | The kit has a different OLED. AK Pocket supports only the AK Base Kit v3 with the SSD1309 OLED. |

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
