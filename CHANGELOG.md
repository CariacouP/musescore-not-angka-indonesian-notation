# Changelog

All notable changes to this project are documented in this file.

## [1.0.0-beta.1] - 2026-12-11

### Added
- MuseScore 4 plugin (`export_not_angka.qml`) to export choral scores to Indonesian numerical notation (*Not Angka*) via LilyPond (`.ly`).
- Built-in UI localization (`English` default, `Français`, `Bahasa Indonesia`) with automatic locale detection and in-dialog language switcher.
- Plugin icon (`thumbnail.png`) for MuseScore 4 Plugin Manager.
- Standalone LilyPond/Scheme library (`notangka_lib.ily`) compatible with LilyPond 2.22+ / 2.24+.
- **Compact Choral SATB** lyrics mode (automatic divergence detection) and **Full** lyrics mode.
- Optional direct PDF compilation via LilyPond.
- GitHub Actions CI workflow (hygiene/secret scan and LilyPond compilation smoke test).

### Security
- Systematic double-quoting of lyrics to neutralize LilyPond/Scheme code injection.
- Strict path and binary validation before executing `QProcess`.
