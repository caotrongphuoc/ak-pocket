<h1 align="center">Contributing rules</h1>

This document defines how changes are made to the AK Pocket repository: folder layout, commit message format, file naming, and the steps for publishing a new firmware binary. The conventions follow the ones used in [zomwar-game](https://github.com/caotrongphuoc/zomwar-game/blob/main/docs/02-guide-coding-rules.md).

---

## Table of contents

- [I. Repository layout](#i-repository-layout)
- [II. Commit message convention](#ii-commit-message-convention)
- [III. Document file naming convention](#iii-document-file-naming-convention)
- [IV. Resource file naming convention](#iv-resource-file-naming-convention)
- [V. Firmware release steps](#v-firmware-release-steps)
- [VI. References](#vi-references)

---

## I. Repository layout

```
ak-pocket/
├── .gitignore
├── LICENSE                 # Apache-2.0
├── README.md
├── docs/                   # guides and design documents
└── resources/
    ├── bin/                # firmware binaries ready to flash
    ├── case/               # 3D case files (STL, 3MF, OpenSCAD source, drawing)
    └── images/<group>/     # images used by README and docs
```

The repository does **not** contain game source code. Games are developed in [AKOS](https://github.com/the-ak-foundation/akos) (`projects/game_hub`); this repository only publishes the built binaries.

Only add a folder when it has real content. Do not commit empty folders or placeholder files.

---

## II. Commit message convention

Every commit must follow the format `[ACTION] short description` so the git history stays easy to read and easy to filter.

### 1. Workflow

```bash
git add <path>                                # stage only the files of this change
git commit -m "[ACTION] short description"    # tag is mandatory, keep description short
git push                                      # push to remote
```

### 2. Action tags

| Tag | When to use |
|---|---|
| `[ADD]` | Adding a new file, feature, binary, asset, or document |
| `[UPDATE]` | Updating existing content (new firmware build, case revision, rename, bump version) |
| `[FIX]` | Fixing a bug, a broken link, or a formatting error |
| `[REMOVE]` | Removing a file, binary, or asset |
| `[DOC]` | Documentation-only changes (`docs/`, `README.md`) |
| `[MERGE]` | Branch merges (usually tool-generated, do not hand-edit) |

### 3. Description style

- Tag fully uppercased inside `[]`, followed by exactly one space, then the description.
- Description in lowercase, imperative mood (`add`, `fix`, `rename`, `move`...), no trailing period.
- Keep the length around 70 characters. If longer, shorten it or move the details into the commit body.
- Name the file, game, or version directly when the change touches one, so the history is easy to grep.

### 4. Good examples

```text
[ADD] initial repo structure
[ADD] game hub v1.0.0 binaries for sh1106 and ssd1309
[UPDATE] case front shell v2 with wider oled window
[REMOVE] unused board photo
[DOC] flashing guide troubleshooting section
```

### 5. Examples to avoid

```text
update                          # missing tag
[update] fix something          # tag must be uppercase
[ADD] Added new file.           # no past tense and no trailing period
[FIX] fix bug                   # too vague, which bug?
```

---

## III. Document file naming convention

Files in `docs/` follow the format `<NN>-<category>-<topic>.md`:

| Component | Convention | Example |
|---|---|---|
| `NN` | A 2-digit sequence number, starting from `00`. Reflects reading order: guides come first, design docs come after. | `00`, `01`, `02` |
| `category` | Document category. Only `guide` and `design` are allowed; do not add new categories. | `guide`, `design` |
| `topic` | Main topic, written in `kebab-case` (lowercase, words separated by `-`). | `contributing-rules`, `flashing-firmware` |

Notes:

- When adding a document, continue from the current maximum number.
- Rename documents with `git mv` so the history is preserved.

---

## IV. Resource file naming convention

### 1. Images

Images live under `resources/images/<group>/<lower_snake_case>.<ext>`. Examples of groups: `banner`, `board`, `case`, `games`, `assembly`. Images copied from an upstream repository (for example `board/`) keep their original name.

```
resources/images/banner/banner_ak_pocket.gif
resources/images/games/game_dino_runner.gif
resources/images/assembly/step_01_insert_board.jpg
```

Do not use Nintendo or Game Boy names, logos, or images anywhere in the repository.

### 2. Firmware binaries

Format: `<product>-<firmware>-v<semver>[-<oled>].bin`, all lowercase, words separated by `-`. The `<oled>` suffix (`sh1106`, `ssd1309`) is only used when the binary depends on the OLED driver. Third-party binaries keep their upstream name.

```
resources/bin/ak-base-kit-stm32l151-boot.bin
resources/bin/ak-pocket-game-hub-v1.0.0-sh1106.bin
resources/bin/ak-pocket-game-hub-v1.0.0-ssd1309.bin
resources/bin/zomwar-game-application.bin
```

| Binary | Flash address |
|---|---|
| Bootloader | `0x08000000` |
| Game Hub / standalone application | `0x08003000` |

Never flash an application at `0x08000000`; it overwrites the bootloader.

### 3. 3D case files

Format: `ak_pocket_v<N>_<variant>_<part>.<ext>`, all `lower_snake_case`, `N` is the case revision, `variant` is `grove` or `nogrove`.

```
resources/case/stl_grove/ak_pocket_v7_grove_front.stl
resources/case/stl_nogrove/ak_pocket_v7_nogrove_key_cap.stl
resources/case/3mf_p2s/ak_pocket_v7_grove_16.4mm_plate1_body_main_color.3mf
resources/case/source/ak_pocket_v7.scad
```

Renders of the case go to `resources/images/case/case_<view>.png`. When the case changes, bump the revision number in every file name.

---

## V. Firmware release steps

1. Build the Game Hub in AKOS and check the size with `make size` (must fit in the 116 KB application partition).
2. Copy the binaries into `resources/bin/`, named as in [Section IV.2](#2-firmware-binaries).
3. Flash the binaries from the repository onto a clean kit and play every game.
4. Update `README.md` (game list, Quick Start file names).
5. Create the tag and the GitHub Release, writing the AKOS commit, OLED variant, and game list in the release notes:

   ```bash
   git tag -a vX.Y.Z -m "AK Pocket vX.Y.Z"
   git push origin vX.Y.Z
   gh release create vX.Y.Z resources/bin/*.bin --notes "<release notes>"
   ```

---

## VI. References

- [zomwar-game coding rules](https://github.com/caotrongphuoc/zomwar-game/blob/main/docs/02-guide-coding-rules.md): the commit and document conventions this guide is based on.
- [Semantic Versioning 2.0.0](https://semver.org/spec/v2.0.0.html): version numbers used for firmware and releases.
- [Pro Git: Tagging](https://git-scm.com/book/en/v2/Git-Basics-Tagging): annotated tags used for releases.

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
