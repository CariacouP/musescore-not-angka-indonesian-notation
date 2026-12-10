# Changelog

Tous les changements notables de ce projet sont documentés ici.

## [1.0.0] - 2026-12-11

### Ajouté
- Plugin MuseScore 4 (`export_not_angka.qml`) pour exporter des partitions chorales en notation numérique indonésienne (*Not Angka*) vers LilyPond (`.ly`).
- Bibliothèque LilyPond/Scheme autonome (`notangka_lib.ily`) compatible LilyPond 2.22+ / 2.24+.
- Modes de paroles **Choral Compact SATB** (détection automatique des divergences) et **Complet**.
- Compilation PDF optionnelle directe via LilyPond.
- Workflow GitHub Actions (scan hygiène/secrets + test de compilation LilyPond).

### Sécurité
- Échappement systématique des paroles entre guillemets pour neutraliser l'injection de code Scheme/LilyPond.
- Validation stricte des chemins et du binaire avant exécution de `QProcess`.
