# Contribuer

## Prérequis

- MuseScore 4.0+ (Qt 6)
- LilyPond 2.22+ (testé avec 2.24+)

## Flux de contribution

1. Forkez le dépôt et créez une branche dédiée (`feat/...` ou `fix/...`).
2. Modifiez `export_not_angka.qml` et/ou `notangka_lib.ily` (gardez la bibliothèque embarquée synchronisée avec `notangka_lib.ily`).
3. Vérifiez l'absence de `console.log`, de secrets ou de chemins absolus personnels.
4. Testez l'export sur une partition SATB dans MuseScore 4 et compilez le `.ly` avec LilyPond.
5. Ouvrez une Pull Request claire en décrivant le changement et les tests effectués.
