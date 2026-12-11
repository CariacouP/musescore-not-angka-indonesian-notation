# Export Not Angka (LilyPond) — Plugin MuseScore 4

🌐 [English](README.md) | **Bahasa Indonesia**

[![CI](https://github.com/CariacouP/musescore-not-angka-indonesian-notation/actions/workflows/ci.yml/badge.svg)](https://github.com/CariacouP/musescore-not-angka-indonesian-notation/actions/workflows/ci.yml)
[![Status: Beta](https://img.shields.io/badge/Status-Beta-orange.svg)](#)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
![MuseScore 4](https://img.shields.io/badge/MuseScore-4.4%2B-1f74bc)
![LilyPond](https://img.shields.io/badge/LilyPond-2.22%2B-4c9a2a)

> [!NOTE]
> **Rilis Beta:** Plugin ini masih dalam tahap beta dan kemungkinan masih memiliki bug atau kasus khusus (polifoni kompleks, tuplet, penyelarasan lirik). Laporan bug, saran, dan Pull Request sangat diterima — lihat [Issues](https://github.com/CariacouP/musescore-not-angka-indonesian-notation/issues) dan [CONTRIBUTING.md](CONTRIBUTING.md).

Plugin MuseScore 4 (`export_not_angka.qml`) untuk mengekspor partitur paduan suara ke format LilyPond (`.ly`) dalam notasi angka Indonesia (*Not Angka*) dengan rekonstruksi lirik otomatis.

## Contoh (Sebelum / Sesudah)

| Partitur MuseScore 4 (Sebelum) | PDF Not Angka hasil ekspor LilyPond (Sesudah) |
| :---: | :---: |
| ![Sebelum: Partitur SATB MuseScore 4](docs/images/example_before_musescore.png) | ![Sesudah: PDF Not Angka](docs/images/example_after_not_angka.png) |

## Berkas Repositori

- `export_not_angka.qml`: plugin MuseScore 4 (QML/JavaScript) dengan terjemahan antarmuka bawaan (`English`, `Français`, `Bahasa Indonesia`).
- `notangka_lib.ily`: pustaka LilyPond/Scheme mandiri (dapat juga disematkan langsung di dalam berkas `.ly` yang dihasilkan).
- `thumbnail.png`: ikon plugin untuk Plugin Manager MuseScore 4.

## Instalasi di MuseScore 4

Unduh arsip `.zip` terbaru dari [Releases](https://github.com/CariacouP/musescore-not-angka-indonesian-notation/releases) lalu ekstrak folder `export_not_angka/` ke direktori `Plugins` MuseScore 4:

### macOS
1. Salin `export_not_angka/` (atau `export_not_angka.qml`) ke:
   ```bash
   ~/Documents/MuseScore4/Plugins/
   ```
2. Buka **MuseScore 4** → **Plugins** → **Plugin Manager**.
3. Aktifkan **Export Not Angka (LilyPond)** lalu klik **OK**.

### Windows
1. Salin `export_not_angka/` (atau `export_not_angka.qml`) ke:
   ```text
   %USERPROFILE%\Documents\MuseScore4\Plugins\
   ```
2. Buka **MuseScore 4** → **Plugins** → **Plugin Manager**.
3. Aktifkan **Export Not Angka (LilyPond)** lalu klik **OK**.

### Linux
1. Salin `export_not_angka/` (atau `export_not_angka.qml`) ke:
   ```bash
   ~/Documents/MuseScore4/Plugins/
   ```
2. Buka **MuseScore 4** → **Plugins** → **Plugin Manager**.
3. Aktifkan **Export Not Angka (LilyPond)** lalu klik **OK**.

## Cara Penggunaan

1. Buka partitur paduan suara Anda (2 paranada SA/TB atau 4 paranada SATB).
2. Jalankan **Plugins** → **Export Not Angka (LilyPond)**.
3. Periksa nada dasar (`1 = ...`) dan tangga nada (**Mayor** atau **Minor relatif**).
4. Pilih mode tata letak lirik:
   - **Mode Paduan Suara Ringkas (Compact)**: satu baris lirik bersama di bawah Bas, dipisahkan otomatis saat suara berbeda secara polifonis.
   - **Mode Lengkap (Full)**: baris lirik direkonstruksi di bawah setiap suara.
5. Pilih lokasi berkas `.ly` tujuan lalu klik **Ekspor (.ly)**.

## Kompilasi dengan LilyPond

### Instalasi LilyPond (jika belum terpasang)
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

### Kompilasi berkas hasil ekspor ke PDF
```bash
lilypond lagu_saya_not_angka.ly
```
Perintah ini menghasilkan `lagu_saya_not_angka.pdf` di folder yang sama.

> Untuk mengompilasi langsung dari plugin, centang **Kompilasi ke PDF dengan LilyPond** dan masukkan lokasi biner LilyPond (mis. `/opt/homebrew/bin/lilypond` pada macOS Apple Silicon).

## Keamanan

Lihat [SECURITY.md](SECURITY.md) untuk kebijakan pelaporan kerentanan dan panduan keamanan saat mengompilasi partitur dari pihak ketiga.

## Kontribusi & Lisensi

- Kontribusi: lihat [CONTRIBUTING.md](CONTRIBUTING.md).
- Riwayat versi: lihat [CHANGELOG.md](CHANGELOG.md).
- Lisensi: [MIT](LICENSE).
