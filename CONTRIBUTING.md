# Contributing

## Prerequisites

- MuseScore 4.0+ (Qt 6)
- LilyPond 2.22+ (tested with 2.24+)

## Contribution Workflow

1. Fork the repository and create a dedicated branch (`feat/...` or `fix/...`).
2. Edit `export_not_angka.qml` and/or `notangka_lib.ily` (keep the embedded library in sync with `notangka_lib.ily`).
3. Ensure there are no `console.log` statements, secrets, or personal absolute paths.
4. Test the export on an SATB score in MuseScore 4 and compile the `.ly` file with LilyPond.
5. Open a clear Pull Request describing the change and the tests performed.
