# Export Not Angka (LilyPond) — Plugin MuseScore 4

[![CI](https://github.com/CariacouP/musescore-not-angka-indonesian-notation/actions/workflows/ci.yml/badge.svg)](https://github.com/CariacouP/musescore-not-angka-indonesian-notation/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
![MuseScore 4](https://img.shields.io/badge/MuseScore-4.0%2B-1f74bc)
![LilyPond](https://img.shields.io/badge/LilyPond-2.22%2B-4c9a2a)

Plugin MuseScore 4 (`export_not_angka.qml`) pour exporter une partition chorale vers LilyPond (`.ly`) en notation numérique indonésienne (*Not Angka*) avec reconstruction automatique des paroles.

## Fichiers du dépôt

- `export_not_angka.qml` : plugin MuseScore 4 (QML/JavaScript).
- `notangka_lib.ily` : bibliothèque LilyPond/Scheme autonome (également intégrable directement dans le `.ly`).

## Installation dans MuseScore 4

### macOS
1. Copiez `export_not_angka.qml` dans :
   ```bash
   ~/Documents/MuseScore4/Plugins/
   ```
2. Ouvrez **MuseScore 4** → menu **Plugins** → **Gérer les plugins**.
3. Cochez **Export Not Angka (LilyPond)** puis cliquez sur **OK**.

### Windows
1. Copiez `export_not_angka.qml` dans :
   ```text
   %USERPROFILE%\Documents\MuseScore4\Plugins\
   ```
2. Ouvrez **MuseScore 4** → menu **Plugins** → **Gérer les plugins**.
3. Cochez **Export Not Angka (LilyPond)** puis cliquez sur **OK**.

### Linux
1. Copiez `export_not_angka.qml` dans :
   ```bash
   ~/Documents/MuseScore4/Plugins/
   ```
2. Ouvrez **MuseScore 4** → menu **Plugins** → **Gérer les plugins**.
3. Cochez **Export Not Angka (LilyPond)** puis cliquez sur **OK**.

## Utilisation

1. Ouvrez votre partition chorale (2 portées SA/TB ou 4 portées SATB).
2. Lancez **Plugins** → **Export Not Angka (LilyPond)**.
3. Vérifiez la tonique (`1 = ...`) et le mode (**Majeur** ou **Relatif mineur**).
4. Choisissez le mode de paroles :
   - **Mode Choral Compact** : ligne commune sous la Basse, séparation automatique en cas de décalage polyphonique.
   - **Mode Complet** : une ligne reconstruite sous chaque voix.
5. Sélectionnez le fichier `.ly` de destination et cliquez sur **Exporter (.ly)**.

## Compilation LilyPond

### Installer LilyPond (si absent)
- **macOS (Homebrew)** :
  ```bash
  brew install lilypond
  ```
- **Windows (winget)** :
  ```powershell
  winget install LilyPond.LilyPond
  ```
- **Linux (Debian/Ubuntu)** :
  ```bash
  sudo apt install lilypond
  ```

### Compiler le fichier exporté en PDF
```bash
lilypond mon_chant_not_angka.ly
```
La commande génère `mon_chant_not_angka.pdf` dans le même dossier.

> Pour compiler directement depuis le plugin, cochez **Compiler en PDF avec LilyPond** et renseignez le chemin du binaire (ex. `/opt/homebrew/bin/lilypond` sur macOS Apple Silicon).

## Sécurité

Consultez [SECURITY.md](SECURITY.md) pour la politique de signalement et les recommandations d'usage sur des partitions tierces.

## Contribuer & Licence

- Contributions : voir [CONTRIBUTING.md](CONTRIBUTING.md).
- Historique des versions : voir [CHANGELOG.md](CHANGELOG.md).
- Licence : [MIT](LICENSE).
