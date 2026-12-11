# Export Not Angka (LilyPond) — MuseScore 4 Plugin

🌐 **English** | [Bahasa Indonesia](README.id.md)

[![CI](https://github.com/CariacouP/musescore-not-angka-indonesian-notation/actions/workflows/ci.yml/badge.svg)](https://github.com/CariacouP/musescore-not-angka-indonesian-notation/actions/workflows/ci.yml)
[![Status: Beta](https://img.shields.io/badge/Status-Beta-orange.svg)](#)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
![MuseScore 4](https://img.shields.io/badge/MuseScore-4.4%2B-1f74bc)
![LilyPond](https://img.shields.io/badge/LilyPond-2.22%2B-4c9a2a)

> [!NOTE]
> **Beta release:** This plugin is currently in beta and likely still contains bugs or edge cases (complex polyphony, tuplets, lyrics alignment). Bug reports, suggestions, and Pull Requests are very welcome — see [Issues](https://github.com/CariacouP/musescore-not-angka-indonesian-notation/issues) and [CONTRIBUTING.md](CONTRIBUTING.md).

MuseScore 4 plugin (`export_not_angka.qml`) to export choral scores to LilyPond (`.ly`) in Indonesian numerical notation (*Not Angka*) with automatic lyrics reconstruction.

## Example (Before / After)

| MuseScore 4 Score (Before) | Exported Not Angka PDF via LilyPond (After) |
| :---: | :---: |
| ![Before: MuseScore 4 SATB score](docs/images/example_before_musescore.png) | ![After: Exported Not Angka PDF](docs/images/example_after_not_angka.png) |

## Repository Files

- `export_not_angka.qml`: MuseScore 4 plugin (QML/JavaScript) with built-in UI localization (`English`, `Français`, `Bahasa Indonesia`).
- `notangka_lib.ily`: standalone LilyPond/Scheme library (can also be embedded directly inside the generated `.ly` file).
- `thumbnail.png`: plugin icon for MuseScore 4 Plugin Manager.

## Installation in MuseScore 4

Download the latest `.zip` archive from [Releases](https://github.com/CariacouP/musescore-not-angka-indonesian-notation/releases) and extract the `export_not_angka/` folder into your MuseScore 4 `Plugins` directory:

### macOS
1. Copy `export_not_angka/` (or `export_not_angka.qml`) to:
   ```bash
   ~/Documents/MuseScore4/Plugins/
   ```
2. Open **MuseScore 4** → **Plugins** → **Plugin Manager**.
3. Enable **Export Not Angka (LilyPond)** and click **OK**.

### Windows
1. Copy `export_not_angka/` (or `export_not_angka.qml`) to:
   ```text
   %USERPROFILE%\Documents\MuseScore4\Plugins\
   ```
2. Open **MuseScore 4** → **Plugins** → **Plugin Manager**.
3. Enable **Export Not Angka (LilyPond)** and click **OK**.

### Linux
1. Copy `export_not_angka/` (or `export_not_angka.qml`) to:
   ```bash
   ~/Documents/MuseScore4/Plugins/
   ```
2. Open **MuseScore 4** → **Plugins** → **Plugin Manager**.
3. Enable **Export Not Angka (LilyPond)** and click **OK**.

## Usage

1. Open your choral score (2-staff SA/TB or 4-staff SATB).
2. Run **Plugins** → **Export Not Angka (LilyPond)**.
3. Verify the tonic (`1 = ...`) and mode (**Major** or **Relative minor**).
4. Choose the lyrics layout mode:
   - **Compact Choral Mode**: shared lyric line under Bass, automatic split when voices diverge polyphonically.
   - **Full Mode**: reconstructed lyric line under each voice.
5. Select the destination `.ly` file and click **Export (.ly)**.

## Compiling with LilyPond

### Install LilyPond (if not installed)
- **macOS (Homebrew)**:
  ```bash
  brew install lilypond
  ```
- **Windows (winget)**:
  ```powershell
  winget install LilyPond.LilyPond
  ```
- **Linux (Debian/Ubuntu)**:
  ```bash
  sudo apt install lilypond
  ```

### Compile the exported file to PDF
```bash
lilypond my_song_not_angka.ly
```
This generates `my_song_not_angka.pdf` in the same folder.

> To compile directly from the plugin, check **Compile to PDF with LilyPond** and provide the binary path (e.g. `/opt/homebrew/bin/lilypond` on Apple Silicon macOS).

## Security

See [SECURITY.md](SECURITY.md) for the vulnerability disclosure policy and safety guidance when compiling third-party scores.

## Contributing & License

- Contributing: see [CONTRIBUTING.md](CONTRIBUTING.md).
- Changelog: see [CHANGELOG.md](CHANGELOG.md).
- License: [MIT](LICENSE).
