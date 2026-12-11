// ============================================================================
// export_not_angka.qml — Plugin MuseScore 4 : Export LilyPond Not Angka
// Compatible MuseScore 4.4+ (Qt 6 / MuseScore 4.4–4.7+)
// ============================================================================

import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Dialogs as QtDialogs
import MuseScore 3.0
import FileIO 3.0

MuseScore {
    id: pluginRoot

    title: "Export Not Angka (LilyPond)"
    description: "Exports choral scores to Indonesian numerical notation (Not Angka) in LilyPond (.ly) with automatic choral lyrics reconstruction."
    version: "1.0.0-beta.1"
    categoryCode: "composing-arranging-tools"
    pluginType: "dialog"
    thumbnailName: "thumbnail.png"
    requiresScore: true

    width: 640
    height: 670

    // --- UI Localization (EN default, FR, ID) ---
    property string uiLang: "en"
    readonly property var langCodes: ["en", "fr", "id"]
    readonly property var i18n: ({
        en: {
            headerTitle: "LilyPond Export — Not Angka (Indonesian Notation)",
            langLabel: "Language:",
            groupHeaderKey: "1. Header and Key (Movable Do)",
            titleLabel: "Title:",
            titlePlaceholder: "Song title",
            composerLabel: "Composer:",
            composerPlaceholder: "Composer / Arranger (optional)",
            tonicLabel: "Tonic (1 = ...):",
            modeLabel: "Mode:",
            majorRadio: "Major (1 = Do)",
            minorRadio: "Relative minor (6 = La)",
            detectedPrefix: "Detected from score: key signature ",
            detectedTime: " | time ",
            groupLyrics: "2. Choral Lyrics",
            lyricsCompact: "Compact SATB Choral Mode (1 shared line under B, auto-split on divergence)",
            lyricsFull: "Full Mode (reconstructed lyric line under each voice)",
            groupOutput: "3. Output File and Compilation",
            pathPlaceholder: "Choose destination .ly file...",
            browseBtn: "Browse...",
            embedLib: "100% standalone .ly file (embed notangka_lib.ily in header)",
            compilePdf: "Compile to PDF with LilyPond:",
            lilyBinPlaceholder: "Path to lilypond (e.g. /opt/homebrew/bin/lilypond)",
            statusReady: "Ready to export.",
            statusNoScore: "No score open.",
            statusNoNotes: "No notes detected in the score.",
            statusWriteError: "Write error: ",
            statusWriteDenied: "Write denied by MuseScore 4: save inside ~/Documents/MuseScore4/Scores/ (allowed folder).",
            statusExportOk: "Export succeeded: ",
            statusUnsafePath: "Invalid LilyPond path or binary (disallowed characters). Compile manually via terminal.",
            statusCompiling: "Compiling with LilyPond...",
            statusPdfOk: "Export .ly + PDF compilation finished in: ",
            statusPdfFallback: ".ly file written, but LilyPond could not be launched from MuseScore. Compile via terminal: lilypond ",
            closeBtn: "Close",
            exportLyPdfBtn: "Export (.ly + PDF)",
            exportLyBtn: "Export (.ly)",
            dialogTitle: "Save Not Angka LilyPond File",
            dialogFilterLy: "LilyPond Files (*.ly)",
            dialogFilterAll: "All Files (*)",
            minorTag: "minor",
            defaultTitle: "Not Angka Score",
            tonicItems: [
                "1 = C  (rel. A minor)",
                "1 = Db / C#  (rel. Bb minor)",
                "1 = D  (rel. B minor)",
                "1 = Eb  (rel. C minor)",
                "1 = E  (rel. C# minor)",
                "1 = F  (rel. D minor)",
                "1 = F# / Gb  (rel. D# minor)",
                "1 = G  (rel. E minor)",
                "1 = Ab  (rel. F minor)",
                "1 = A  (rel. F# minor)",
                "1 = Bb  (rel. G minor)",
                "1 = B  (rel. G# minor)"
            ]
        },
        fr: {
            headerTitle: "Export LilyPond — Not Angka (Notation indonésienne)",
            langLabel: "Langue :",
            groupHeaderKey: "1. En-tête et Tonalité (Do mobile)",
            titleLabel: "Titre :",
            titlePlaceholder: "Titre du chant",
            composerLabel: "Compositeur :",
            composerPlaceholder: "Compositeur / Arrangeur (optionnel)",
            tonicLabel: "Tonique (1 = ...) :",
            modeLabel: "Mode :",
            majorRadio: "Majeur (1 = Do)",
            minorRadio: "Relatif mineur (6 = La)",
            detectedPrefix: "Détecté depuis la partition : armure ",
            detectedTime: " | mesure ",
            groupLyrics: "2. Paroles chorales",
            lyricsCompact: "Mode Choral Compact SATB (1 seule ligne sous B, séparation auto si décalage)",
            lyricsFull: "Mode Complet (une ligne de paroles reconstruite sous chaque voix)",
            groupOutput: "3. Fichier de sortie et compilation",
            pathPlaceholder: "Choisir l'emplacement du fichier .ly...",
            browseBtn: "Parcourir...",
            embedLib: "Fichier .ly 100 % autonome (intégrer notangka_lib.ily en en-tête)",
            compilePdf: "Compiler en PDF avec LilyPond :",
            lilyBinPlaceholder: "Chemin vers lilypond (ex: /opt/homebrew/bin/lilypond)",
            statusReady: "Prêt à exporter.",
            statusNoScore: "Aucune partition ouverte.",
            statusNoNotes: "Aucune note détectée dans la partition.",
            statusWriteError: "Erreur d'écriture : ",
            statusWriteDenied: "Écriture refusée par MuseScore 4 : enregistrez dans ~/Documents/MuseScore4/Scores/ (dossier autorisé).",
            statusExportOk: "Export réussi : ",
            statusUnsafePath: "Chemin ou binaire LilyPond invalide (caractères non autorisés). Compilez manuellement via terminal.",
            statusCompiling: "Compilation LilyPond en cours...",
            statusPdfOk: "Export .ly + compilation PDF terminés dans : ",
            statusPdfFallback: "Fichier .ly écrit, mais LilyPond n'a pas pu être lancé depuis MuseScore. Compilez via terminal : lilypond ",
            closeBtn: "Fermer",
            exportLyPdfBtn: "Exporter (.ly + PDF)",
            exportLyBtn: "Exporter (.ly)",
            dialogTitle: "Enregistrer le fichier LilyPond Not Angka",
            dialogFilterLy: "Fichiers LilyPond (*.ly)",
            dialogFilterAll: "Tous les fichiers (*)",
            minorTag: "mineur",
            defaultTitle: "Partition Not Angka",
            tonicItems: [
                "1 = C  (rel. La mineur)",
                "1 = Db / C#  (rel. Sib mineur)",
                "1 = D  (rel. Si mineur)",
                "1 = Eb  (rel. Do mineur)",
                "1 = E  (rel. Do# mineur)",
                "1 = F  (rel. Ré mineur)",
                "1 = F# / Gb  (rel. Ré# mineur)",
                "1 = G  (rel. Mi mineur)",
                "1 = Ab  (rel. Fa mineur)",
                "1 = A  (rel. Fa# mineur)",
                "1 = Bb  (rel. Sol mineur)",
                "1 = B  (rel. Sol# mineur)"
            ]
        },
        id: {
            headerTitle: "Ekspor LilyPond — Not Angka",
            langLabel: "Bahasa:",
            groupHeaderKey: "1. Judul dan Nada Dasar (Do = ...)",
            titleLabel: "Judul:",
            titlePlaceholder: "Judul lagu",
            composerLabel: "Komponis:",
            composerPlaceholder: "Komponis / Aransemen (opsional)",
            tonicLabel: "Nada dasar (1 = ...):",
            modeLabel: "Tangga nada:",
            majorRadio: "Mayor (1 = Do)",
            minorRadio: "Minor relatif (6 = La)",
            detectedPrefix: "Terdeteksi dari partitur: tanda mula ",
            detectedTime: " | birama ",
            groupLyrics: "2. Lirik Paduan Suara",
            lyricsCompact: "Mode Paduan Suara Ringkas SATB (1 baris di bawah B, pisah otomatis jika berbeda)",
            lyricsFull: "Mode Lengkap (baris lirik direkonstruksi di bawah setiap suara)",
            groupOutput: "3. Berkas Keluaran dan Kompilasi",
            pathPlaceholder: "Pilih lokasi berkas .ly...",
            browseBtn: "Telusuri...",
            embedLib: "Berkas .ly mandiri 100% (sertakan notangka_lib.ily di header)",
            compilePdf: "Kompilasi ke PDF dengan LilyPond:",
            lilyBinPlaceholder: "Lokasi biner lilypond (mis. /opt/homebrew/bin/lilypond)",
            statusReady: "Siap mengekspor.",
            statusNoScore: "Tidak ada partitur terbuka.",
            statusNoNotes: "Tidak ada not terdeteksi di partitur.",
            statusWriteError: "Kesalahan penulisan: ",
            statusWriteDenied: "Penulisan ditolak MuseScore 4: simpan di ~/Documents/MuseScore4/Scores/ (folder diizinkan).",
            statusExportOk: "Ekspor berhasil: ",
            statusUnsafePath: "Lokasi atau biner LilyPond tidak valid (karakter terlarang). Kompilasi manual lewat terminal.",
            statusCompiling: "Mengompilasi dengan LilyPond...",
            statusPdfOk: "Ekspor .ly + kompilasi PDF selesai di: ",
            statusPdfFallback: "Berkas .ly tersimpan, tetapi LilyPond gagal dijalankan dari MuseScore. Kompilasi lewat terminal: lilypond ",
            closeBtn: "Tutup",
            exportLyPdfBtn: "Ekspor (.ly + PDF)",
            exportLyBtn: "Ekspor (.ly)",
            dialogTitle: "Simpan Berkas LilyPond Not Angka",
            dialogFilterLy: "Berkas LilyPond (*.ly)",
            dialogFilterAll: "Semua Berkas (*)",
            minorTag: "minor",
            defaultTitle: "Partitur Not Angka",
            tonicItems: [
                "1 = C  (rel. A minor)",
                "1 = Db / C#  (rel. Bb minor)",
                "1 = D  (rel. B minor)",
                "1 = Eb  (rel. C minor)",
                "1 = E  (rel. C# minor)",
                "1 = F  (rel. D minor)",
                "1 = F# / Gb  (rel. D# minor)",
                "1 = G  (rel. E minor)",
                "1 = Ab  (rel. F minor)",
                "1 = A  (rel. F# minor)",
                "1 = Bb  (rel. G minor)",
                "1 = B  (rel. G# minor)"
            ]
        }
    })

    function tr(key) {
        var dict = i18n[uiLang] || i18n.en
        return (dict[key] !== undefined) ? dict[key] : (i18n.en[key] || key)
    }

    function detectInitialLanguage() {
        try {
            var loc = Qt.locale().name.toLowerCase()
            if (loc.indexOf("fr") === 0) return "fr"
            if (loc.indexOf("id") === 0 || loc.indexOf("in") === 0) return "id"
        } catch (e) {}
        return "en"
    }

    // --- État détecté de la partition ---
    property int detectedFifths: 0
    property int detectedTonicIdx: 0
    property string detectedTimeSig: "4/4"
    property string detectedTempo: ""
    property string outputFilePath: ""
    property var availableVerses: [0]

    // Table des 12 toniques (index = pitch class 0..11)
    readonly property var tonicTable: [
        { pc: 0,  label: "C",       relMinor: "A",  fifths: 0  },
        { pc: 1,  label: "Db / C#", relMinor: "Bb", fifths: -5 },
        { pc: 2,  label: "D",       relMinor: "B",  fifths: 2  },
        { pc: 3,  label: "Eb",      relMinor: "C",  fifths: -3 },
        { pc: 4,  label: "E",       relMinor: "C#", fifths: 4  },
        { pc: 5,  label: "F",       relMinor: "D",  fifths: -1 },
        { pc: 6,  label: "F# / Gb", relMinor: "D#", fifths: 6  },
        { pc: 7,  label: "G",       relMinor: "E",  fifths: 1  },
        { pc: 8,  label: "Ab",      relMinor: "F",  fifths: -4 },
        { pc: 9,  label: "A",       relMinor: "F#", fifths: 3  },
        { pc: 10, label: "Bb",      relMinor: "G",  fifths: -2 },
        { pc: 11, label: "B",       relMinor: "G#", fifths: 5  }
    ]

    // Correspondance armure (-7..+7) -> pitch class majeur
    readonly property var fifthsToPc: ({
        "-7": 11, "-6": 6, "-5": 1, "-4": 8, "-3": 3, "-2": 10, "-1": 5,
        "0": 0,   "1": 7,  "2": 2,  "3": 9,  "4": 4,  "5": 11,  "6": 6, "7": 1
    })

    FileIO {
        id: fileWriter
        onError: function(msg) {
            statusLabel.text = tr("statusWriteError") + msg
            statusLabel.color = "#c0392b"
        }
    }

    QProcess {
        id: lilyProcess
    }

    QtDialogs.FileDialog {
        id: saveFileDialog
        title: tr("dialogTitle")
        fileMode: QtDialogs.FileDialog.SaveFile
        defaultSuffix: "ly"
        nameFilters: [tr("dialogFilterLy"), tr("dialogFilterAll")]
        onAccepted: {
            var p = urlToLocalPath(saveFileDialog.selectedFile.toString())
            if (p) {
                p = p.replace(/\.ly$/i, "")
                if (!/not[_-]?angka/i.test(p)) {
                    p += "_not_angka"
                }
                p += ".ly"
            }
            outputFilePath = p
            pathField.text = p
        }
    }

    onRun: {
        uiLang = detectInitialLanguage()
        langCombo.currentIndex = Math.max(0, langCodes.indexOf(uiLang))
        if (!curScore) {
            statusLabel.text = tr("statusNoScore")
            return
        }
        detectScoreMetadata()
    }

    // ========================================================================
    // USER INTERFACE (EXPORT DIALOG)
    // ========================================================================
    Rectangle {
        anchors.fill: parent
        color: "#f7f8fa"

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 14
            spacing: 10

            RowLayout {
                Layout.fillWidth: true
                spacing: 8

                Label {
                    Layout.fillWidth: true
                    text: tr("headerTitle")
                    font.pixelSize: 16
                    font.bold: true
                    color: "#1e293b"
                }

                Label {
                    text: tr("langLabel")
                    font.pixelSize: 12
                    color: "#475569"
                }

                ComboBox {
                    id: langCombo
                    implicitWidth: 140
                    model: ["English", "Français", "Bahasa Indonesia"]
                    currentIndex: 0
                    onActivated: function(index) {
                        var savedTonic = tonicCombo.currentIndex
                        uiLang = langCodes[index] || "en"
                        tonicCombo.currentIndex = savedTonic
                    }
                }
            }

            // 1. Header & Key
            GroupBox {
                title: tr("groupHeaderKey")
                Layout.fillWidth: true

                GridLayout {
                    anchors.fill: parent
                    columns: 2
                    columnSpacing: 12
                    rowSpacing: 6

                    Label { text: tr("titleLabel") }
                    TextField {
                        id: titleField
                        Layout.fillWidth: true
                        placeholderText: tr("titlePlaceholder")
                    }

                    Label { text: tr("composerLabel") }
                    TextField {
                        id: composerField
                        Layout.fillWidth: true
                        placeholderText: tr("composerPlaceholder")
                    }

                    Label { text: tr("tonicLabel") }
                    ComboBox {
                        id: tonicCombo
                        Layout.fillWidth: true
                        model: tr("tonicItems")
                        currentIndex: detectedTonicIdx
                    }

                    Label { text: tr("modeLabel") }
                    RowLayout {
                        spacing: 16
                        RadioButton {
                            id: radioMajor
                            text: tr("majorRadio")
                            checked: true
                        }
                        RadioButton {
                            id: radioMinor
                            text: tr("minorRadio")
                        }
                    }

                    Label {
                        Layout.columnSpan: 2
                        font.pixelSize: 11
                        color: "#475569"
                        text: tr("detectedPrefix") +
                              (detectedFifths >= 0 ? "+" + detectedFifths : detectedFifths) +
                              tr("detectedTime") + detectedTimeSig +
                              (detectedTempo ? " | " + detectedTempo : "")
                    }
                }
            }

            // 2. Choral Lyrics Mode
            GroupBox {
                title: tr("groupLyrics")
                Layout.fillWidth: true

                ColumnLayout {
                    anchors.fill: parent
                    spacing: 6

                    RadioButton {
                        id: radioLyricsCompact
                        text: tr("lyricsCompact")
                        checked: true
                    }
                    RadioButton {
                        id: radioLyricsFull
                        text: tr("lyricsFull")
                    }
                }
            }

            // 3. Output & LilyPond Compilation
            GroupBox {
                title: tr("groupOutput")
                Layout.fillWidth: true

                ColumnLayout {
                    anchors.fill: parent
                    spacing: 8

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 8

                        TextField {
                            id: pathField
                            Layout.fillWidth: true
                            placeholderText: tr("pathPlaceholder")
                            text: outputFilePath
                            onTextChanged: outputFilePath = text
                        }
                        Button {
                            text: tr("browseBtn")
                            onClicked: saveFileDialog.open()
                        }
                    }

                    CheckBox {
                        id: checkEmbedLib
                        text: tr("embedLib")
                        checked: true
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 8

                        CheckBox {
                            id: checkRunLilypond
                            text: tr("compilePdf")
                            checked: true
                        }
                        TextField {
                            id: lilyBinField
                            Layout.fillWidth: true
                            enabled: checkRunLilypond.checked
                            text: Qt.platform.os === "osx" ? "/opt/homebrew/bin/lilypond" : "lilypond"
                            placeholderText: tr("lilyBinPlaceholder")
                        }
                    }
                }
            }

            // Status bar
            Label {
                id: statusLabel
                Layout.fillWidth: true
                wrapMode: Text.WordWrap
                font.pixelSize: 12
                color: "#334155"
                text: tr("statusReady")
            }

            // Action buttons
            RowLayout {
                Layout.fillWidth: true
                Item { Layout.fillWidth: true }

                Button {
                    text: tr("closeBtn")
                    onClicked: quit()
                }
                Button {
                    text: checkRunLilypond.checked ? tr("exportLyPdfBtn") : tr("exportLyBtn")
                    highlighted: true
                    onClicked: performExport()
                }
            }
        }
    }

    // ========================================================================
    // UTILITAIRES FICHIERS & MÉTADONNÉES
    // ========================================================================
    function urlToLocalPath(urlStr) {
        if (!urlStr) return ""
        var p = decodeURIComponent(urlStr)
        if (p.indexOf("file:///") === 0) {
            // Windows : file:///C:/... -> C:/... ; macOS/Linux : file:///Users/... -> /Users/...
            if (p.length > 9 && p.charAt(9) === ":") {
                return p.substring(8)
            }
            return p.substring(7)
        }
        return p
    }

    function dirName(filePath) {
        var idx = Math.max(filePath.lastIndexOf("/"), filePath.lastIndexOf("\\"))
        return idx >= 0 ? filePath.substring(0, idx) : "."
    }

    function cleanMuseScoreText(raw) {
        if (!raw) return ""
        var s = String(raw)
        s = s.replace(/<sym>metNoteQuarterUp<\/sym>/gi, "♩")
        s = s.replace(/<sym>metNoteHalfUp<\/sym>/gi, "𝅗𝅥")
        s = s.replace(/<sym>metNoteEighthUp<\/sym>/gi, "♪")
        s = s.replace(/<sym>metNoteWhole<\/sym>/gi, "𝅝")
        s = s.replace(/<sym>metAugmentationDot<\/sym>/gi, ".")
        s = s.replace(/<sym>[^<]*<\/sym>/gi, "")
        s = s.replace(/<[^>]+>/g, "")
        s = s.replace(/&amp;/g, "&").replace(/&lt;/g, "<").replace(/&gt;/g, ">").replace(/&quot;/g, "\"")
        return s.replace(/\s+/g, " ").trim()
    }

    function extractTitleAndComposer() {
        var title = ""
        var composer = ""

        // 1. Remonter avant firstMeasure via .prev pour lire le cadre vertical (VBox)
        var mb = (curScore.firstMeasure && curScore.firstMeasure.prev) ? curScore.firstMeasure.prev : null
        var guard = 0
        while (mb && guard < 10) {
            guard++
            var els = mb.elements ? mb.elements : (mb.el ? mb.el : null)
            if (els && els.length > 0) {
                var textItems = []
                for (var i = 0; i < els.length; i++) {
                    var el = els[i]
                    if (el && el.text) {
                        var cleaned = cleanMuseScoreText(el.text)
                        if (cleaned.length > 0) {
                            textItems.push({ el: el, text: cleaned })
                        }
                    }
                }
                for (var j = 0; j < textItems.length; j++) {
                    var item = textItems[j]
                    var st = (item.el.subStyle !== undefined) ? item.el.subStyle : -1
                    // Tid.TITLE = 1, Tid.COMPOSER = 3 dans MuseScore 4
                    if (st === 1 && !title) title = item.text
                    else if (st === 3 && !composer) composer = item.text
                }
                if (!title && textItems.length >= 1) title = textItems[0].text
                if (!composer && textItems.length >= 2) composer = textItems[textItems.length - 1].text
            }
            mb = mb.prev
        }

        // 2. Repli sur les métadonnées (si renseignées et non valeurs par défaut)
        var defaultTitles = ["Partition sans titre", "Untitled score", ""]
        var defaultComposers = ["Compositeur / Arrangeur", "Composer / arranger", ""]
        var metaTitle = curScore.metaTag ? curScore.metaTag("workTitle") : curScore.title
        var metaComposer = curScore.metaTag ? curScore.metaTag("composer") : curScore.composer

        if (!title && metaTitle && defaultTitles.indexOf(metaTitle.trim()) === -1) {
            title = cleanMuseScoreText(metaTitle)
        }
        if (!composer && metaComposer && defaultComposers.indexOf(metaComposer.trim()) === -1) {
            composer = cleanMuseScoreText(metaComposer)
        }
        if (!title && curScore.scoreName && curScore.scoreName.length > 0) {
            title = curScore.scoreName
        } else if (!title && curScore.filePath) {
            var fp = curScore.filePath
            var slash = Math.max(fp.lastIndexOf("/"), fp.lastIndexOf("\\"))
            title = (slash >= 0 ? fp.substring(slash + 1) : fp).replace(/\.[^/.]+$/, "")
        }
        return { title: title || tr("defaultTitle"), composer: composer }
    }

    function detectScoreMetadata() {
        var cursor = curScore.newCursor()
        cursor.track = 0
        cursor.rewind(Cursor.SCORE_START)

        var fifths = 0
        if (cursor.keySignature !== undefined && cursor.keySignature !== null) {
            fifths = cursor.keySignature
        }
        detectedFifths = fifths
        var pc = fifthsToPc[String(fifths)]
        detectedTonicIdx = (pc !== undefined) ? pc : 0
        tonicCombo.currentIndex = detectedTonicIdx

        var m = curScore.firstMeasure
        if (m && m.timesigActual) {
            detectedTimeSig = m.timesigActual.numerator + "/" + m.timesigActual.denominator
        }

        // Détection du tempo initial (nettoyage des balises <sym>/<font> MuseScore)
        detectedTempo = ""
        if (m) {
            var seg = m.firstSegment
            while (seg) {
                if (seg.annotations) {
                    for (var i = 0; i < seg.annotations.length; i++) {
                        var ann = seg.annotations[i]
                        if (ann.type === Element.TEMPO_TEXT) {
                            var bpm = ann.tempo ? Math.round(ann.tempo * 60) : 0
                            detectedTempo = cleanMuseScoreText(ann.text)
                            if (!detectedTempo && bpm > 0) {
                                detectedTempo = "♩ = " + bpm
                            }
                            break
                        }
                    }
                }
                if (detectedTempo) break
                seg = seg.nextInMeasure
            }
        }

        // Chemin par défaut : dossier de la partition (avec suffixe _not_angka.ly), sinon Documents/MuseScore4/Scores
        var home = (fileWriter.homePath && fileWriter.homePath()) ? fileWriter.homePath() : ""
        var scoresDir = home ? (home + "/Documents/MuseScore4/Scores") : ""
        var baseName = "partition"
        var targetDir = scoresDir
        if (curScore.filePath && curScore.filePath.length > 0) {
            var fp = curScore.filePath
            var slash = Math.max(fp.lastIndexOf("/"), fp.lastIndexOf("\\"))
            var fn = (slash >= 0) ? fp.substring(slash + 1) : fp
            baseName = fn.replace(/\.[^/.]+$/, "")
            if (slash >= 0) {
                targetDir = fp.substring(0, slash)
            }
        } else if (curScore.title && curScore.title.length > 0) {
            baseName = curScore.title.replace(/[^a-zA-Z0-9_-]/g, "_")
        }
        if (targetDir) {
            outputFilePath = targetDir + "/" + baseName + "_not_angka.ly"
            saveFileDialog.currentFolder = "file://" + targetDir
        } else {
            outputFilePath = baseName + "_not_angka.ly"
        }
        pathField.text = outputFilePath

        var meta = extractTitleAndComposer()
        titleField.text = meta.title
        composerField.text = meta.composer
    }

    // ========================================================================
    // CONVERSION HAUTEURS -> NOT ANGKA (DO MOBILE, CONVENTION CHORALE SATB)
    // ========================================================================
    function pitchToNotAngka(pitch, tpc, tonicPc, keyFifths, octaveShift) {
        // Octave centrale chorale : C4..G4 (60..67), Ab3..B3 (56..59)
        // Convention indonésienne SATB : Ténor et Basse décalés de +1 octave (octaveShift = +12)
        var baseMidi = (tonicPc >= 8) ? (48 + tonicPc) : (60 + tonicPc)
        var shift = octaveShift ? octaveShift : 0
        var relSemi = (pitch + shift) - baseMidi
        var oct = Math.floor(relSemi / 12)
        var pc = ((relSemi % 12) + 12) % 12

        // Degrés diatoniques majeurs
        var diatonic = {
            0: { deg: 1, alt: 0 },
            2: { deg: 2, alt: 0 },
            4: { deg: 3, alt: 0 },
            5: { deg: 4, alt: 0 },
            7: { deg: 5, alt: 0 },
            9: { deg: 6, alt: 0 },
            11: { deg: 7, alt: 0 }
        }
        if (diatonic[pc] !== undefined) {
            return { deg: diatonic[pc].deg, alt: 0, oct: oct }
        }

        // Degrés chromatiques : utiliser TPC relatif à l'armure pour choisir # (/) ou b (\)
        var preferFlat = false
        if (tpc !== undefined && tpc !== null) {
            var relTpc = tpc - (14 + keyFifths)
            preferFlat = (relTpc <= -2)
        } else {
            preferFlat = (keyFifths < 0)
        }

        var sharpMap = {
            1:  { deg: 1, alt: 1 },
            3:  { deg: 2, alt: 1 },
            6:  { deg: 4, alt: 1 },
            8:  { deg: 5, alt: 1 },
            10: { deg: 6, alt: 1 }
        }
        var flatMap = {
            1:  { deg: 2, alt: -1 },
            3:  { deg: 3, alt: -1 },
            6:  { deg: 5, alt: -1 },
            8:  { deg: 6, alt: -1 },
            10: { deg: 7, alt: -1 }
        }
        var chosen = preferFlat ? flatMap[pc] : sharpMap[pc]
        return { deg: chosen.deg, alt: chosen.alt, oct: oct }
    }

    // ========================================================================
    // CONVERSION DURÉES & DÉCOUPAGE SUR LA GRILLE DES TEMPS
    // ========================================================================
    function ticksToLyDur(ticks) {
        // 480 ticks = noire (4)
        var map = {
            1920: "1",
            960:  "2",
            480:  "4",
            240:  "8",
            120:  "16",
            60:   "32",
            30:   "64"
        }
        if (map[ticks]) return map[ticks]
        // Triolets simples (approximations en durée de base)
        if (ticks === 320) return "4"
        if (ticks === 160) return "8"
        if (ticks === 80)  return "16"
        return "4"
    }

    function decomposeDuration(durTicks, offsetInMeasure, beatTicks) {
        // Découpe une durée en tranches alignées sur les temps (pour points de prolongation .)
        var slices = []
        var rem = durTicks
        var pos = offsetInMeasure
        var stdUnits = [480, 240, 120, 60, 30]

        var guard = 0
        while (rem > 0 && guard < 64) {
            guard++
            var toNextBeat = beatTicks - (pos % beatTicks)
            if (toNextBeat <= 0) toNextBeat = beatTicks

            // Choisir la plus grande unité standard <= min(rem, toNextBeat)
            var maxAllowed = Math.min(rem, toNextBeat)
            var picked = 0
            for (var i = 0; i < stdUnits.length; i++) {
                if (stdUnits[i] <= maxAllowed) {
                    picked = stdUnits[i]
                    break
                }
            }
            if (picked === 0) {
                // Gestion des triolets ou durées non binaires
                picked = Math.min(rem, maxAllowed)
            }
            slices.push({ offset: pos, ticks: picked })
            pos += picked
            rem -= picked
        }
        return slices
    }

    // ========================================================================
    // MOTEUR DE RECONSTRUCTION & PROPAGATION DES PAROLES (SECTION 2)
    // ========================================================================
    function extractLyricsDatabase(activeTracks) {
        var versesFound = {}
        var perTrack = {}   // perTrack[verse][track][tick] = { text, syllabic, tick, track }
        var globalByTick = {} // globalByTick[verse][tick] = { text, syllabic, tick, track }

        var m = curScore.firstMeasure
        while (m) {
            var seg = m.firstSegment
            while (seg) {
                if (seg.segmentType === Segment.ChordRest) {
                    var tick = seg.tick
                    for (var t = 0; t < curScore.ntracks; t++) {
                        var el = seg.elementAt(t)
                        if (!el || !el.lyrics || el.lyrics.length === 0) continue
                        for (var li = 0; li < el.lyrics.length; li++) {
                            var lyr = el.lyrics[li]
                            var v = (lyr.verse !== undefined && lyr.verse !== null) ? lyr.verse : 0
                            var txt = lyr.text ? lyr.text.trim() : ""
                            if (txt.length === 0) continue

                            versesFound[v] = true
                            if (!perTrack[v]) perTrack[v] = {}
                            if (!perTrack[v][t]) perTrack[v][t] = {}
                            if (!globalByTick[v]) globalByTick[v] = {}

                            var entry = {
                                text: txt,
                                syllabic: lyr.syllabic,
                                tick: tick,
                                track: t
                            }
                            perTrack[v][t][tick] = entry

                            // Si Voix 1 n'a pas de parole à ce tick, Voix 2 (ou toute autre voix) la fournit
                            if (!globalByTick[v][tick] || t < globalByTick[v][tick].track) {
                                globalByTick[v][tick] = entry
                            }
                        }
                    }
                }
                seg = seg.nextInMeasure
            }
            m = m.nextMeasure
        }

        // Fusion intelligente des couplets parasites (ex: syllabes saisies par erreur en ligne 2 sur un trou de ligne 1)
        var verses = Object.keys(versesFound).map(function(k) { return parseInt(k, 10) })
        verses.sort(function(a, b) { return a - b })

        if (verses.length > 1 && globalByTick[verses[0]]) {
            var baseV = verses[0]
            var keptVerses = [baseV]
            for (var ci = 1; ci < verses.length; ci++) {
                var candV = verses[ci]
                var candTicks = Object.keys(globalByTick[candV] || {})
                var overlap = 0
                for (var ti = 0; ti < candTicks.length; ti++) {
                    if (globalByTick[baseV][candTicks[ti]]) overlap++
                }
                // Si moins de 20 % de chevauchement avec le couplet 1, fusionner dans le couplet 1
                if (candTicks.length > 0 && (overlap / candTicks.length) < 0.2) {
                    for (var mt = 0; mt < candTicks.length; mt++) {
                        var tkKey = candTicks[mt]
                        if (!globalByTick[baseV][tkKey]) {
                            globalByTick[baseV][tkKey] = globalByTick[candV][tkKey]
                        }
                    }
                    var candTracks = Object.keys(perTrack[candV] || {})
                    for (var ctr = 0; ctr < candTracks.length; ctr++) {
                        var trKey = candTracks[ctr]
                        if (!perTrack[baseV][trKey]) perTrack[baseV][trKey] = {}
                        var trTicks = Object.keys(perTrack[candV][trKey])
                        for (var tti = 0; tti < trTicks.length; tti++) {
                            var ttk = trTicks[tti]
                            if (!perTrack[baseV][trKey][ttk]) {
                                perTrack[baseV][trKey][ttk] = perTrack[candV][trKey][ttk]
                            }
                        }
                    }
                } else {
                    keptVerses.push(candV)
                }
            }
            verses = keptVerses
        }

        // Identifier la voix principale (celle portant le plus de paroles dans le couplet 1, ex. Soprano)
        var primaryTrack = 0
        var maxCount = -1
        if (verses.length > 0 && perTrack[verses[0]]) {
            var trKeys = Object.keys(perTrack[verses[0]])
            for (var pk = 0; pk < trKeys.length; pk++) {
                var trId = parseInt(trKeys[pk], 10)
                var cnt = Object.keys(perTrack[verses[0]][trId]).length
                if (cnt > maxCount || (cnt === maxCount && trId < primaryTrack)) {
                    maxCount = cnt
                    primaryTrack = trId
                }
            }
        }

        // Construire primaryByTick et la chronologie globale triée par tick pour chaque couplet
        var primaryByTick = {}
        var timelines = {}
        for (var vi = 0; vi < verses.length; vi++) {
            var vv = verses[vi]
            primaryByTick[vv] = (perTrack[vv] && perTrack[vv][primaryTrack]) ? perTrack[vv][primaryTrack] : {}
            var ticks = Object.keys(globalByTick[vv]).map(function(k) { return parseInt(k, 10) })
            ticks.sort(function(a, b) { return a - b })
            timelines[vv] = ticks.map(function(tk) { return globalByTick[vv][tk] })
        }

        return {
            verses: verses,
            primaryTrack: primaryTrack,
            primaryByTick: primaryByTick,
            perTrack: perTrack,
            globalByTick: globalByTick,
            timelines: timelines
        }
    }

    function extractSlurRangesByTrack() {
        // Retourne slurRanges[track] = [{ startTick, endTick }, ...]
        var ranges = {}
        if (!curScore.spanners) return ranges
        for (var i = 0; i < curScore.spanners.length; i++) {
            var sp = curScore.spanners[i]
            if (sp.type === Element.SLUR) {
                var tr = sp.track
                if (!ranges[tr]) ranges[tr] = []
                var st = sp.spannerTick ? sp.spannerTick.ticks : -1
                var len = sp.spannerTicks ? sp.spannerTicks.ticks : 0
                if (st >= 0 && len > 0) {
                    ranges[tr].push({ startTick: st, endTick: st + len })
                }
            }
        }
        return ranges
    }

    function isInsideSlurContinuation(slurRangesForTrack, tick) {
        if (!slurRangesForTrack) return false
        for (var i = 0; i < slurRangesForTrack.length; i++) {
            var r = slurRangesForTrack[i]
            // STRICTEMENT après startTick et <= endTick (le premier son d'une liaison porte la syllabe)
            if (tick > r.startTick && tick <= r.endTick) {
                return true
            }
        }
        return false
    }

    function reconstructLyricsForVoice(track, attacks, lyricDb, verse, slurRangesForTrack) {
        // Pour chaque attaque (note non liée par tieBack, non silence), reconstruire la syllabe
        var ownMap = (lyricDb.perTrack[verse] && lyricDb.perTrack[verse][track]) ? lyricDb.perTrack[verse][track] : {}
        var primMap = (lyricDb.primaryByTick && lyricDb.primaryByTick[verse]) ? lyricDb.primaryByTick[verse] : {}
        var globMap = lyricDb.globalByTick[verse] || {}
        var timeline = lyricDb.timelines[verse] || []

        // Indexer les attaques par mesure pour éviter les doublons de syllabe (ex. Ma de Basse + Ma de Soprano)
        var primTextsByMeasure = {}
        for (var a = 0; a < attacks.length; a++) {
            var atk = attacks[a]
            if (primMap[atk.tick]) {
                if (!primTextsByMeasure[atk.measureIdx]) primTextsByMeasure[atk.measureIdx] = {}
                primTextsByMeasure[atk.measureIdx][primMap[atk.tick].text.toLowerCase()] = true
            }
        }

        var result = []
        var cursorIdx = 0
        var inImitation = false

        for (var i = 0; i < attacks.length; i++) {
            var att = attacks[i]
            var tick = att.tick

            if (ownMap[tick]) {
                // 1. Priorité absolue à la syllabe propre de cette voix
                var own = ownMap[tick]
                result.push({
                    kind: "syllable",
                    text: own.text,
                    syllabic: own.syllabic,
                    tick: tick,
                    measureIdx: att.measureIdx,
                    srcTrack: own.track
                })
                inImitation = false
                while (cursorIdx < timeline.length && timeline[cursorIdx].tick <= tick) {
                    cursorIdx++
                }
            } else if (primMap[tick]) {
                // 2a. Héritage prioritaire depuis la voix principale (Soprano) au même tick
                var pr = primMap[tick]
                result.push({
                    kind: "syllable",
                    text: pr.text,
                    syllabic: pr.syllabic,
                    tick: tick,
                    measureIdx: att.measureIdx,
                    srcTrack: pr.track
                })
                inImitation = false
                while (cursorIdx < timeline.length && timeline[cursorIdx].tick <= tick) {
                    cursorIdx++
                }
            } else if (globMap[tick]) {
                // 2b. Héritage depuis une autre voix (ex. Basse) UNIQUEMENT si cela ne duplique pas
                // une syllabe que la voix principale chante déjà dans cette mesure (corrige "Ma Ma")
                var gl = globMap[tick]
                var duplicatedInPrimary = Boolean(primTextsByMeasure[att.measureIdx] &&
                                                  primTextsByMeasure[att.measureIdx][gl.text.toLowerCase()])
                if (duplicatedInPrimary) {
                    result.push({
                        kind: "melisma",
                        text: "_",
                        syllabic: Lyrics.SINGLE,
                        tick: tick,
                        measureIdx: att.measureIdx
                    })
                } else {
                    var prevWasWordEnd = (i === 0 ||
                                          result[i - 1].kind !== "syllable" ||
                                          result[i - 1].syllabic === Lyrics.SINGLE ||
                                          result[i - 1].syllabic === Lyrics.END)
                    var glIsMidOrEnd = (gl.syllabic === Lyrics.MIDDLE || gl.syllabic === Lyrics.END)
                    var shouldImitate = (inImitation || (prevWasWordEnd && glIsMidOrEnd)) &&
                                        cursorIdx < timeline.length &&
                                        timeline[cursorIdx].tick < tick

                    if (shouldImitate) {
                        var imm = timeline[cursorIdx]
                        result.push({
                            kind: "syllable",
                            text: imm.text,
                            syllabic: imm.syllabic,
                            tick: tick,
                            measureIdx: att.measureIdx,
                            srcTrack: imm.track
                        })
                        inImitation = (imm.syllabic === Lyrics.BEGIN || imm.syllabic === Lyrics.MIDDLE)
                        cursorIdx++
                    } else {
                        result.push({
                            kind: "syllable",
                            text: gl.text,
                            syllabic: gl.syllabic,
                            tick: tick,
                            measureIdx: att.measureIdx,
                            srcTrack: gl.track
                        })
                        inImitation = false
                        while (cursorIdx < timeline.length && timeline[cursorIdx].tick <= tick) {
                            cursorIdx++
                        }
                    }
                }
            } else if (isInsideSlurContinuation(slurRangesForTrack, tick)) {
                // Mélisme explicite sous une liaison (slur)
                result.push({
                    kind: "melisma",
                    text: "_",
                    syllabic: Lyrics.SINGLE,
                    tick: tick,
                    measureIdx: att.measureIdx
                })
            } else if (cursorIdx < timeline.length && timeline[cursorIdx].tick < tick) {
                // 3. Décalage polyphonique / entrée en imitation : attribuer la syllabe en attente
                var pending = timeline[cursorIdx]
                var dupPending = Boolean(primTextsByMeasure[att.measureIdx] &&
                                         primTextsByMeasure[att.measureIdx][pending.text.toLowerCase()])
                if (dupPending) {
                    result.push({
                        kind: "melisma",
                        text: "_",
                        syllabic: Lyrics.SINGLE,
                        tick: tick,
                        measureIdx: att.measureIdx
                    })
                } else {
                    result.push({
                        kind: "syllable",
                        text: pending.text,
                        syllabic: pending.syllabic,
                        tick: tick,
                        measureIdx: att.measureIdx,
                        srcTrack: pending.track
                    })
                    inImitation = (pending.syllabic === Lyrics.BEGIN || pending.syllabic === Lyrics.MIDDLE)
                    cursorIdx++
                }
            } else {
                // Mélisme implicite (note supplémentaire sans nouvelle syllabe)
                result.push({
                    kind: "melisma",
                    text: "_",
                    syllabic: Lyrics.SINGLE,
                    tick: tick,
                    measureIdx: att.measureIdx
                })
            }
        }
        return result
    }

    function escapeLyricWord(text) {
        if (!text) return "_"
        var clean = String(text)
            .replace(/[\r\n\t]+/g, " ")
            .replace(/\\/g, "")
            .replace(/"/g, "\\\"")
            .trim()
        if (clean.length === 0) return "_"
        // Toujours entourer de guillemets pour neutraliser toute injection LilyPond/Scheme (#, $, \, etc.)
        return "\"" + clean + "\""
    }

    function formatLyricsToLilyPond(reconstructed, skipMeasureSet, labelPrefix) {
        // Convertit une liste d'attaques reconstruites en flux \lyricmode propre
        // Insère automatiquement -- (BEGIN/MIDDLE), __ (mélisme court), _ (mélisme), \skip 1 (vide/compact)
        // Si labelPrefix (ex. "B:" ou "SAT:") est fourni, préfixe discrètement en italique le début de chaque passage affiché
        var firstSylIdx = -1
        var lastSylIdx = -1
        for (var k = 0; k < reconstructed.length; k++) {
            if (reconstructed[k].kind === "syllable") {
                if (firstSylIdx === -1) firstSylIdx = k
                lastSylIdx = k
            }
        }
        if (firstSylIdx === -1) return ""

        var tokens = []
        var prevWasSkipped = true
        for (var i = 0; i < reconstructed.length; i++) {
            var item = reconstructed[i]
            if (skipMeasureSet && skipMeasureSet[item.measureIdx]) {
                tokens.push("\\skip 1")
                prevWasSkipped = true
                continue
            }

            if (item.kind === "melisma") {
                if (i < firstSylIdx || i > lastSylIdx + 3) {
                    tokens.push("\\skip 1")
                } else {
                    tokens.push("_")
                }
                continue
            }

            var word = escapeLyricWord(item.text)
            if (labelPrefix && prevWasSkipped) {
                var cleanPrefix = String(labelPrefix).replace(/[\r\n\t]+/g, " ").replace(/\\/g, "").replace(/"/g, "\\\"")
                var cleanTxt = String(item.text).replace(/[\r\n\t]+/g, " ").replace(/\\/g, "").replace(/"/g, "\\\"").trim()
                word = "\\markup \\concat { \\italic \"" + cleanPrefix + " \" \"" + cleanTxt + "\" }"
            }
            prevWasSkipped = false

            var nextSkipped = (i + 1 >= reconstructed.length) ||
                              Boolean(skipMeasureSet && skipMeasureSet[reconstructed[i + 1].measureIdx])
            var isMidWord = (item.syllabic === Lyrics.BEGIN || item.syllabic === Lyrics.MIDDLE) && !nextSkipped
            var nextIsMelisma = (i + 1 < reconstructed.length &&
                                 reconstructed[i + 1].kind === "melisma" &&
                                 i + 1 <= lastSylIdx + 3 &&
                                 !nextSkipped)

            if (isMidWord) {
                tokens.push(word + " --")
            } else if (nextIsMelisma) {
                tokens.push(word + " __")
            } else {
                tokens.push(word)
            }
        }
        return tokens.join(" ")
    }

    // ========================================================================
    // ANALYSE DES VOIX ACTIVES & EXTRACTION MUSICALE
    // ========================================================================
    function detectActiveVoices() {
        var active = []
        for (var t = 0; t < curScore.ntracks; t++) {
            var hasNotes = false
            var m = curScore.firstMeasure
            while (m && !hasNotes) {
                var seg = m.firstSegment
                while (seg) {
                    if (seg.segmentType === Segment.ChordRest) {
                        var el = seg.elementAt(t)
                        if (el && el.type === Element.CHORD) {
                            hasNotes = true
                            break
                        }
                    }
                    seg = seg.nextInMeasure
                }
                m = m.nextMeasure
            }
            if (hasNotes) {
                var staffIdx = Math.floor(t / 4)
                var voiceInStaff = t % 4
                var alpha = "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
                var vSuffix = (active.length < alpha.length) ? alpha.charAt(active.length) : ("X" + alpha.charAt(active.length % alpha.length))
                active.push({
                    track: t,
                    staffIdx: staffIdx,
                    voiceInStaff: voiceInStaff,
                    id: "voice" + vSuffix,
                    label: ""
                })
            }
        }

        // Attribution des noms de pupitres S, A, T, B (ou V1..Vn)
        var satbLabels = ["S", "A", "T", "B"]
        if (active.length === 4) {
            for (var i = 0; i < 4; i++) active[i].label = satbLabels[i]
        } else if (active.length === 3) {
            var tri = ["S", "A", "B"]
            for (var j = 0; j < 3; j++) active[j].label = tri[j]
        } else if (active.length === 2) {
            active[0].label = "S"
            active[1].label = "A"
        } else if (active.length === 1) {
            active[0].label = "V"
        } else {
            for (var k = 0; k < active.length; k++) {
                active[k].label = (k < 4) ? satbLabels[k] : ("V" + (k + 1))
            }
        }
        return active
    }

    function isChordTiedBack(chord) {
        if (!chord || !chord.notes || chord.notes.length === 0) return false
        // Considère l'accord lié si la note principale (la plus haute) possède un tieBack
        var topNote = chord.notes[chord.notes.length - 1]
        return (topNote.tieBack !== null && topNote.tieBack !== undefined)
    }

    function isChordTiedForward(chord) {
        if (!chord || !chord.notes || chord.notes.length === 0) return false
        var topNote = chord.notes[chord.notes.length - 1]
        return (topNote.tieForward !== null && topNote.tieForward !== undefined)
    }

    function getBarlineCommand(measure) {
        var isLast = (measure.nextMeasure === null || measure.nextMeasure === undefined)
        var repEnd = Boolean(measure.repeatEnd)
        if (repEnd) return "\\bar \":|.\""
        if (isLast) return "\\bar \"|.\""

        // Vérifier une éventuelle double barre explicite en fin de mesure
        var seg = measure.lastSegment
        if (seg && seg.segmentType === Segment.EndBarLine) {
            var bl = seg.elementAt(0)
            if (bl && bl.barlineType !== undefined) {
                // BarLineType: DOUBLE = 2, END = 32 (valeurs MuseScore)
                if (bl.barlineType === 2) return "\\bar \"||\""
                if (bl.barlineType === 32) return "\\bar \"|.\""
            }
        }
        return "|"
    }

    function extractVoiceMusic(voiceInfo, tonicPc, keyFifths, slurRangesForTrack) {
        var track = voiceInfo.track
        var octaveShift = (voiceInfo.label === "T" || voiceInfo.label === "B") ? 12 : 0
        var measuresData = []
        var attacks = [] // Liste des attaques porteuses de paroles : { tick, measureIdx }

        var prevNum = -1
        var prevDen = -1
        var measureIdx = 0
        var m = curScore.firstMeasure

        while (m) {
            var num = m.timesigActual ? m.timesigActual.numerator : 4
            var den = m.timesigActual ? m.timesigActual.denominator : 4
            var measureTicks = Math.round((480 * 4 * num) / den)
            var isCompound = (den === 8 && (num % 3 === 0) && num >= 6)
            var beatTicks = isCompound ? 240 : Math.round(480 * (4 / den))
            var beamGroupTicks = isCompound ? 720 : beatTicks

            var prefix = ""
            if (num !== prevNum || den !== prevDen) {
                prefix += "\\time " + num + "/" + den + " "
                prevNum = num
                prevDen = den
            }
            if (Boolean(m.repeatStart)) {
                prefix += "\\bar \".|:\" "
            }

            // Collecter les tranches atomiques de la mesure
            var slices = []
            var seg = m.firstSegment
            var mStartTick = seg ? seg.tick : 0
            var foundAny = false

            while (seg) {
                if (seg.segmentType === Segment.ChordRest) {
                    var el = seg.elementAt(track)
                    if (el && (el.type === Element.CHORD || el.type === Element.REST)) {
                        foundAny = true
                        var offset = seg.tick - mStartTick
                        var durTicks = el.duration
                            ? Math.round((480 * 4 * el.duration.numerator) / el.duration.denominator)
                            : beatTicks
                        if (durTicks <= 0) durTicks = beatTicks

                        var parts = decomposeDuration(durTicks, offset, beatTicks)

                        if (el.type === Element.REST) {
                            for (var ri = 0; ri < parts.length; ri++) {
                                slices.push({
                                    absTick: mStartTick + parts[ri].offset,
                                    offset: parts[ri].offset,
                                    ticks: parts[ri].ticks,
                                    lyDur: ticksToLyDur(parts[ri].ticks),
                                    baseToken: "r" + ticksToLyDur(parts[ri].ticks),
                                    isRest: true,
                                    isBeamable: false,
                                    tieOut: false
                                })
                            }
                        } else {
                            // Element.CHORD — prendre la note la plus haute de la voix
                            var topNote = el.notes[el.notes.length - 1]
                            var na = pitchToNotAngka(topNote.pitch, topNote.tpc, tonicPc, keyFifths, octaveShift)
                            var tiedBack = isChordTiedBack(el)
                            var tiedFwd = isChordTiedForward(el)

                            if (!tiedBack) {
                                attacks.push({
                                    tick: seg.tick,
                                    measureIdx: measureIdx
                                })
                            }

                            for (var pi = 0; pi < parts.length; pi++) {
                                var pTicks = parts[pi].ticks
                                var lyDur = ticksToLyDur(pTicks)
                                var isLastPart = (pi === parts.length - 1)
                                var isDotSlice = tiedBack || (pi > 0)
                                var tok = isDotSlice
                                    ? ("\\naDot " + lyDur)
                                    : ("\\na #" + na.deg + " #" + na.alt + " #" + na.oct + " " + lyDur)

                                slices.push({
                                    absTick: mStartTick + parts[pi].offset,
                                    offset: parts[pi].offset,
                                    ticks: pTicks,
                                    lyDur: lyDur,
                                    baseToken: tok,
                                    isRest: false,
                                    isDot: isDotSlice,
                                    isBeamable: (pTicks < 480),
                                    tieOut: (!isLastPart) || (isLastPart && tiedFwd)
                                })
                            }
                        }
                    }
                }
                seg = seg.nextInMeasure
            }

            // Si la voix est silencieuse sur toute la mesure (voix 2 non saisie)
            if (!foundAny) {
                var emptyParts = decomposeDuration(measureTicks, 0, beatTicks)
                for (var ei = 0; ei < emptyParts.length; ei++) {
                    slices.push({
                        absTick: mStartTick + emptyParts[ei].offset,
                        offset: emptyParts[ei].offset,
                        ticks: emptyParts[ei].ticks,
                        lyDur: ticksToLyDur(emptyParts[ei].ticks),
                        baseToken: "r" + ticksToLyDur(emptyParts[ei].ticks),
                        isRest: true,
                        isBeamable: false,
                        tieOut: false
                    })
                }
            }

            // Appliquer les ligatures horizontales [ ... ] groupées par temps
            applyBeamingByBeat(slices, beamGroupTicks)

            measuresData.push({
                measureIdx: measureIdx,
                prefix: prefix,
                slices: slices,
                barCmd: getBarlineCommand(m)
            })

            measureIdx++
            m = m.nextMeasure
        }

        return {
            measuresData: measuresData,
            attacks: attacks,
            measureCount: measureIdx
        }
    }

    function renderVoiceMusicCode(measuresData, explicitSlurs, reconstructedLyrics) {
        // Construire la liste des liaisons (Slurs MuseScore + mélismes automatiques)
        var spans = []
        if (explicitSlurs) {
            for (var s = 0; s < explicitSlurs.length; s++) {
                spans.push({ startTick: explicitSlurs[s].startTick, endTick: explicitSlurs[s].endTick })
            }
        }
        if (reconstructedLyrics && reconstructedLyrics.length > 0) {
            var ri = 0
            while (ri < reconstructedLyrics.length) {
                if (reconstructedLyrics[ri].kind === "syllable") {
                    var rj = ri + 1
                    while (rj < reconstructedLyrics.length && reconstructedLyrics[rj].kind === "melisma") {
                        rj++
                    }
                    // Mélisme de 2 à 5 notes sur une même syllabe -> ajouter une liaison courbe
                    if (rj - ri >= 2 && rj - ri <= 5) {
                        spans.push({
                            startTick: reconstructedLyrics[ri].tick,
                            endTick: reconstructedLyrics[rj - 1].tick
                        })
                    }
                    ri = rj
                } else {
                    ri++
                }
            }
        }

        // Aplatir les tranches de notes (non silences) pour placer ( et ) sans chevauchement
        var noteSlices = []
        for (var m = 0; m < measuresData.length; m++) {
            var sls = measuresData[m].slices
            for (var k = 0; k < sls.length; k++) {
                if (!sls[k].isRest && !sls[k].isDot) {
                    noteSlices.push(sls[k])
                }
            }
        }

        spans.sort(function(a, b) { return a.startTick - b.startTick })
        var lastEndTick = -1
        for (var sp = 0; sp < spans.length; sp++) {
            var span = spans[sp]
            if (span.startTick <= lastEndTick) continue // éviter les liaisons imbriquées
            var startSlice = null
            var endSlice = null
            for (var ni = 0; ni < noteSlices.length; ni++) {
                if (!startSlice && noteSlices[ni].absTick >= span.startTick && noteSlices[ni].absTick < span.endTick) {
                    startSlice = noteSlices[ni]
                }
                if (noteSlices[ni].absTick <= span.endTick && noteSlices[ni].absTick > span.startTick) {
                    endSlice = noteSlices[ni]
                }
            }
            if (startSlice && endSlice && startSlice !== endSlice) {
                startSlice.slurStart = true
                endSlice.slurEnd = true
                lastEndTick = endSlice.absTick
            }
        }

        var measuresCode = []
        for (var mi = 0; mi < measuresData.length; mi++) {
            var md = measuresData[mi]
            var tokens = md.slices.map(function(sl) {
                var out = sl.baseToken
                if (sl.beamStart) out += "["
                if (sl.beamEnd) out += "]"
                if (sl.slurStart) out += "("
                if (sl.slurEnd) out += ")"
                if (sl.tieOut) out += "~"
                return out
            })
            measuresCode.push("    " + md.prefix + tokens.join(" ") + " " + md.barCmd + " % m." + (md.measureIdx + 1))
        }
        return measuresCode.join("\n")
    }

    function applyBeamingByBeat(slices, beamGroupTicks) {
        var i = 0
        while (i < slices.length) {
            if (!slices[i].isBeamable) {
                i++
                continue
            }
            var groupIdx = Math.floor(slices[i].offset / beamGroupTicks)
            var j = i
            while (j + 1 < slices.length &&
                   slices[j + 1].isBeamable &&
                   Math.floor(slices[j + 1].offset / beamGroupTicks) === groupIdx) {
                j++
            }
            if (j > i) {
                slices[i].beamStart = true
                slices[j].beamEnd = true
            }
            i = j + 1
        }
    }

    // ========================================================================
    // COMPARAISON POUR MODE CHORAL COMPACT (S/A, T/B)
    // ========================================================================
    function computeMatchingMeasures(refRec, otherRec, totalMeasures) {
        // Compare les mots chantés par mesure (tolère les petites notes de passage/mélismes)
        var refByM = {}
        var otherByM = {}
        for (var i = 0; i < refRec.length; i++) {
            var r = refRec[i]
            if (r.kind !== "syllable") continue
            if (!refByM[r.measureIdx]) refByM[r.measureIdx] = []
            refByM[r.measureIdx].push(r.text.toLowerCase())
        }
        for (var j = 0; j < otherRec.length; j++) {
            var o = otherRec[j]
            if (o.kind !== "syllable") continue
            if (!otherByM[o.measureIdx]) otherByM[o.measureIdx] = []
            otherByM[o.measureIdx].push(o.text.toLowerCase())
        }

        var matching = {}
        var allMatch = true
        for (var m = 0; m < totalMeasures; m++) {
            var rSig = (refByM[m] || []).join(" ")
            var oSig = (otherByM[m] || []).join(" ")
            if (rSig === oSig || oSig.length === 0) {
                matching[m] = true
            } else {
                allMatch = false
            }
        }
        return { matching: matching, allMatch: allMatch }
    }

    // ========================================================================
    // GÉNÉRATION DU FICHIER LILYPOND COMPLET (.ly)
    // ========================================================================
    function getInlineNotAngkaLibrary() {
        return [
            "%{ ============================================================================",
            "   Bibliothèque autonome Not Angka (intégrée par export_not_angka.qml)",
            "   ============================================================================ %}",
            "",
            "#(define (na-note-head-callback deg alt oct)",
            "   (lambda (grob)",
            "     (let* ((base-stil (grob-interpret-markup grob",
            "                         (markup #:normal-text #:fontsize 0.6 (number->string deg))))",
            "            (x-ext (ly:stencil-extent base-stil X))",
            "            (y-ext (ly:stencil-extent base-stil Y))",
            "            (x-mid (* 0.5 (+ (car x-ext) (cdr x-ext))))",
            "            (y-mid (* 0.5 (+ (car y-ext) (cdr y-ext))))",
            "            (half-w (max 0.45 (* 0.60 (- (cdr x-ext) (car x-ext)))))",
            "            (half-h (max 0.62 (* 0.58 (- (cdr y-ext) (car y-ext)))))",
            "            (with-acc",
            "             (cond",
            "              ((> alt 0)",
            "               (ly:stencil-add",
            "                base-stil",
            "                (make-line-stencil 0.11",
            "                                   (- x-mid half-w) (- y-mid half-h)",
            "                                   (+ x-mid half-w) (+ y-mid half-h))))",
            "              ((< alt 0)",
            "               (ly:stencil-add",
            "                base-stil",
            "                (make-line-stencil 0.11",
            "                                   (- x-mid half-w) (+ y-mid half-h)",
            "                                   (+ x-mid half-w) (- y-mid half-h))))",
            "              (else base-stil)))",
            "            (dot-r 0.12)",
            "            (dot-gap 0.36)",
            "            (dot-stil (make-circle-stencil dot-r 0.0 #t)))",
            "       (cond",
            "        ((> oct 0)",
            "         (let loop ((i 1) (st with-acc))",
            "           (if (> i oct)",
            "               st",
            "               (let ((y-pos (+ (cdr y-ext) 0.28 (* (- i 1) dot-gap))))",
            "                 (loop (+ i 1)",
            "                       (ly:stencil-add",
            "                        st",
            "                        (ly:stencil-translate dot-stil (cons x-mid y-pos))))))))",
            "        ((< oct 0)",
            "         (let ((n (- oct)))",
            "           (let loop ((i 1) (st with-acc))",
            "             (if (> i n)",
            "                 st",
            "                 (let ((y-pos (- (car y-ext) 0.28 (* (- i 1) dot-gap))))",
            "                   (loop (+ i 1)",
            "                         (ly:stencil-add",
            "                          st",
            "                          (ly:stencil-translate dot-stil (cons x-mid y-pos)))))))))",
            "        (else with-acc)))))",
            "",
            "#(define (na-rest-stencil grob)",
            "   (grob-interpret-markup grob (markup #:normal-text #:fontsize 0.6 \"0\")))",
            "",
            "#(define (na-dot-stencil grob)",
            "   (let* ((dot (make-circle-stencil 0.13 0.0 #t)))",
            "     (ly:stencil-translate dot (cons 0.42 0.42))))",
            "",
            "#(define (na-single-flag-stencil grob)",
            "   (let* ((stem (ly:grob-parent grob X))",
            "          (dur-log (if (ly:grob? stem) (ly:grob-property stem 'duration-log 3) 3))",
            "          (bars (max 0 (- dur-log 2))))",
            "     (if (<= bars 0)",
            "         empty-stencil",
            "         (let loop ((i 0) (st empty-stencil))",
            "           (if (>= i bars)",
            "               st",
            "               (let* ((y-pos (- 0.0 (* i 0.36)))",
            "                      (line (make-line-stencil 0.15 -0.52 y-pos 0.52 y-pos)))",
            "                 (loop (+ i 1) (ly:stencil-add st line))))))))",
            "",
            "na =",
            "#(define-music-function (deg alt oct dur) (integer? integer? integer? ly:duration?)",
            "   #{",
            "     \\tweak stencil #(na-note-head-callback deg alt oct)",
            "     b' $dur",
            "   #})",
            "",
            "naDot =",
            "#(define-music-function (dur) (ly:duration?)",
            "   #{",
            "     \\tweak stencil #na-dot-stencil",
            "     b' $dur",
            "   #})",
            "",
            "notAngkaStaffSettings = \\with {",
            "  \\remove \"Clef_engraver\"",
            "  \\remove \"Key_engraver\"",
            "  \\remove \"Time_signature_engraver\"",
            "  \\override StaffSymbol.line-count = #1",
            "  \\override StaffSymbol.transparent = ##t",
            "  \\override BarLine.bar-extent = #'(-0.75 . 1.55)",
            "  \\override BarLine.hair-thickness = #1.2",
            "  \\override VerticalAxisGroup.staff-staff-spacing =",
            "    #'((basic-distance . 2.9)",
            "       (minimum-distance . 2.5)",
            "       (padding . 0.35)",
            "       (stretchability . 0.5))",
            "  \\override InstrumentName.font-family = #'serif",
            "  \\override InstrumentName.self-alignment-X = #RIGHT",
            "  \\override ShortInstrumentName.font-family = #'serif",
            "  \\override ShortInstrumentName.self-alignment-X = #RIGHT",
            "}",
            "",
            "notAngkaVoiceSettings = {",
            "  \\stemUp",
            "  \\slurDown",
            "  \\override Stem.stencil = #point-stencil",
            "  \\override Stem.length = #5.2",
            "  \\override Beam.damping = #+inf.0",
            "  \\override Beam.positions = #'(2.6 . 2.6)",
            "  \\override Beam.beam-thickness = #0.20",
            "  \\override Beam.length-fraction = #0.60",
            "  \\override Slur.height-limit = #1.1",
            "  \\override Slur.thickness = #1.0",
            "  \\override Flag.stencil = #na-single-flag-stencil",
            "  \\override Rest.stencil = #na-rest-stencil",
            "  \\override MultiMeasureRest.stencil = #na-rest-stencil",
            "  \\override Dots.stencil = ##f",
            "  \\override Tie.stencil = ##f",
            "  \\override Accidental.stencil = ##f",
            "}"
        ].join("\n")
    }

    function escapeLyString(str) {
        if (!str) return ""
        return str.replace(/\\/g, "\\\\").replace(/"/g, "\\\"").replace(/\r?\n/g, " ")
    }

    function generateLilyPondDocument() {
        var tonicInfo = tonicTable[tonicCombo.currentIndex] || tonicTable[0]
        var tonicPc = tonicInfo.pc
        var keyFifths = (tonicCombo.currentIndex === detectedTonicIdx) ? detectedFifths : tonicInfo.fifths
        var isMinor = radioMinor.checked
        var compactMode = radioLyricsCompact.checked

        var tonicHeader = isMinor
            ? ("6 = " + tonicInfo.relMinor + "  (1 = " + tonicInfo.label + ", " + tr("minorTag") + ")")
            : ("1 = " + tonicInfo.label)

        var activeVoices = detectActiveVoices()
        if (activeVoices.length === 0) {
            return null
        }

        var lyricDb = extractLyricsDatabase(activeVoices)
        var slurRanges = extractSlurRangesByTrack()
        var verses = lyricDb.verses.length > 0 ? lyricDb.verses : []

        // Extraire la musique, reconstruire les paroles et placer les liaisons (Slurs + mélismes)
        var voiceData = []
        for (var i = 0; i < activeVoices.length; i++) {
            var vInfo = activeVoices[i]
            var mus = extractVoiceMusic(vInfo, tonicPc, keyFifths, slurRanges[vInfo.track])
            var recByVerse = {}
            for (var vi = 0; vi < verses.length; vi++) {
                var vNum = verses[vi]
                recByVerse[vNum] = reconstructLyricsForVoice(
                    vInfo.track, mus.attacks, lyricDb, vNum, slurRanges[vInfo.track]
                )
            }
            var firstVerseRec = (verses.length > 0) ? recByVerse[verses[0]] : []
            var renderedMusic = renderVoiceMusicCode(mus.measuresData, slurRanges[vInfo.track], firstVerseRec)
            voiceData.push({
                info: vInfo,
                musicCode: renderedMusic,
                attacks: mus.attacks,
                measureCount: mus.measureCount,
                lyricsByVerse: recByVerse
            })
        }

        var meta = extractTitleAndComposer()
        var scoreTitle = escapeLyString(titleField.text.trim() || meta.title)
        var scoreComposer = escapeLyString(composerField.text.trim() || meta.composer)

        var out = []
        out.push("\\version \"2.24.0\"")
        out.push("#(set-global-staff-size 16.5)")
        out.push("")
        if (checkEmbedLib.checked) {
            out.push(getInlineNotAngkaLibrary())
        } else {
            out.push("\\include \"notangka_lib.ily\"")
        }
        out.push("")
        out.push("\\header {")
        out.push("  title = \"" + scoreTitle + "\"")
        if (scoreComposer.length > 0) {
            out.push("  composer = \"" + scoreComposer + "\"")
        }
        out.push("  tagline = ##f")
        out.push("}")
        out.push("")
        out.push("\\paper {")
        out.push("  top-margin = 10\\mm")
        out.push("  bottom-margin = 10\\mm")
        out.push("  left-margin = 12\\mm")
        out.push("  right-margin = 12\\mm")
        out.push("  indent = 8\\mm")
        out.push("  short-indent = 6\\mm")
        out.push("  system-system-spacing = #'((basic-distance . 8.5) (minimum-distance . 7.0) (padding . 1.2))")
        out.push("}")
        out.push("")
        out.push("\\markup \\fill-line {")
        out.push("  \\bold \\sans \"" + escapeLyString(tonicHeader + "   " + detectedTimeSig + (detectedTempo ? "   " + detectedTempo : "")) + "\"")
        out.push("  \"\"")
        out.push("}")
        out.push("")

        // Déclarations des voix musicales
        for (var idx = 0; idx < voiceData.length; idx++) {
            var vd = voiceData[idx]
            out.push(vd.info.id + "Music = {")
            out.push("  \\notAngkaVoiceSettings")
            out.push(vd.musicCode)
            out.push("}")
            out.push("")
        }

        // Assemblage du ChoirStaff (style Not Angka indonésien compact)
        out.push("\\score {")
        out.push("  \\new ChoirStaff \\with {")
        out.push("    \\override SystemStartBracket.stencil = ##f")
        out.push("    \\override SystemStartBar.stencil = ##f")
        out.push("  } <<")
        out.push("    \\set Score.melismaBusyProperties = #'(tieMelismaBusy)")
        out.push("")

        if (!compactMode || voiceData.length < 2) {
            // Mode Complet : paroles sous chaque voix
            for (var c = 0; c < voiceData.length; c++) {
                var vFull = voiceData[c]
                out.push("    \\new Staff = \"staff" + vFull.info.id + "\" \\with {")
                out.push("      \\notAngkaStaffSettings")
                out.push("      instrumentName = \"" + vFull.info.label + " |\"")
                out.push("      shortInstrumentName = \"" + vFull.info.label + " |\"")
                out.push("    } \\new Voice = \"" + vFull.info.id + "\" { \\" + vFull.info.id + "Music }")
                for (var fv = 0; fv < verses.length; fv++) {
                    var fVerse = verses[fv]
                    var lyrStr = formatLyricsToLilyPond(vFull.lyricsByVerse[fVerse], null)
                    if (lyrStr.trim().length > 0) {
                        out.push("    \\new Lyrics \\lyricsto \"" + vFull.info.id + "\" {")
                        out.push("      " + lyrStr)
                        out.push("    }")
                    }
                }
                out.push("")
            }
        } else {
            // Mode Choral Compact SATB avec placement contextuel et étiquettes discrètes :
            // - Mesures homorythmiques : 1 seule ligne commune tout en bas sous la Basse (B).
            // - Si la Basse diverge : ligne "SAT:" placée entre T et B, ligne "B:" placée sous B.
            // - Si A ou T diverge : ligne dédiée "A:" / "T:" placée sous sa propre portée uniquement sur les mesures divergentes.
            var refVoice = voiceData[0]
            var lastVoice = voiceData[voiceData.length - 1]
            var lastStaffName = "staff" + lastVoice.info.id
            var aboveLastStaffName = (voiceData.length >= 2) ? ("staff" + voiceData[voiceData.length - 2].info.id) : lastStaffName

            // Pré-calculer les divergences par couplet pour chaque voix
            var cmpByVoiceAndVerse = {}
            for (var cv = 1; cv < voiceData.length; cv++) {
                cmpByVoiceAndVerse[cv] = {}
                for (var vv = 0; vv < verses.length; vv++) {
                    var vKey = verses[vv]
                    cmpByVoiceAndVerse[cv][vKey] = computeMatchingMeasures(
                        refVoice.lyricsByVerse[vKey],
                        voiceData[cv].lyricsByVerse[vKey],
                        voiceData[cv].measureCount
                    )
                }
            }

            // Portées S, A, T, B
            for (var sv = 0; sv < voiceData.length; sv++) {
                var vItem = voiceData[sv]
                out.push("    \\new Staff = \"staff" + vItem.info.id + "\" \\with {")
                out.push("      \\notAngkaStaffSettings")
                out.push("      instrumentName = \"" + vItem.info.label + " |\"")
                out.push("      shortInstrumentName = \"" + vItem.info.label + " |\"")
                out.push("    } \\new Voice = \"" + vItem.info.id + "\" { \\" + vItem.info.id + "Music }")

                // Pour les voix intermédiaires (A, T) : afficher une ligne dédiée uniquement si elles divergent de S
                if (sv > 0 && sv < voiceData.length - 1) {
                    for (var dv = 0; dv < verses.length; dv++) {
                        var dVerse = verses[dv]
                        var cmpMid = cmpByVoiceAndVerse[sv][dVerse]
                        if (!cmpMid.allMatch) {
                            var divMid = formatLyricsToLilyPond(vItem.lyricsByVerse[dVerse], cmpMid.matching, vItem.info.label + ":")
                            if (divMid.trim().length > 0) {
                                out.push("    \\new Lyrics \\lyricsto \"" + vItem.info.id + "\" {")
                                out.push("      " + divMid)
                                out.push("    }")
                            }
                        }
                    }
                }
            }
            out.push("")

            // Paroles communes + séparation contextuelle SAT (entre T et B) / B (sous B) si la Basse diverge
            var lastIdx = voiceData.length - 1
            for (var rv = 0; rv < verses.length; rv++) {
                var rVerse = verses[rv]
                var bassCmp = cmpByVoiceAndVerse[lastIdx][rVerse]

                if (bassCmp && !bassCmp.allMatch && voiceData.length >= 3) {
                    // Mesures où B diverge : SAT affiché entre T et B avec préfixe "SAT:"
                    var upperLabel = voiceData.slice(0, lastIdx).map(function(x) { return x.info.label }).join("") + ":"
                    var satDivLyr = formatLyricsToLilyPond(refVoice.lyricsByVerse[rVerse], bassCmp.matching, upperLabel)
                    if (satDivLyr.trim().length > 0) {
                        out.push("    \\new Lyrics \\with { alignBelowContext = \"" + aboveLastStaffName + "\" } \\lyricsto \"" + refVoice.info.id + "\" {")
                        out.push("      " + satDivLyr)
                        out.push("    }")
                    }
                    // Ligne principale sous B : texte commun sur les mesures homorythmiques + texte B ("B:") sur les mesures divergentes
                    var nonBassMatching = {}
                    for (var mm = 0; mm < lastVoice.measureCount; mm++) {
                        if (!bassCmp.matching[mm]) nonBassMatching[mm] = true
                    }
                    var homorhythmicMain = formatLyricsToLilyPond(refVoice.lyricsByVerse[rVerse], nonBassMatching, null)
                    if (homorhythmicMain.trim().length > 0) {
                        out.push("    \\new Lyrics \\with { alignBelowContext = \"" + lastStaffName + "\" } \\lyricsto \"" + refVoice.info.id + "\" {")
                        out.push("      " + homorhythmicMain)
                        out.push("    }")
                    }
                    var bassDivLyr = formatLyricsToLilyPond(lastVoice.lyricsByVerse[rVerse], bassCmp.matching, lastVoice.info.label + ":")
                    if (bassDivLyr.trim().length > 0) {
                        out.push("    \\new Lyrics \\with { alignBelowContext = \"" + lastStaffName + "\" } \\lyricsto \"" + lastVoice.info.id + "\" {")
                        out.push("      " + bassDivLyr)
                        out.push("    }")
                    }
                } else {
                    // Toutes les voix homorythmiques avec B : 1 seule ligne commune sous B
                    var mainLyr = formatLyricsToLilyPond(refVoice.lyricsByVerse[rVerse], null, null)
                    if (mainLyr.trim().length > 0) {
                        out.push("    \\new Lyrics \\with { alignBelowContext = \"" + lastStaffName + "\" } \\lyricsto \"" + refVoice.info.id + "\" {")
                        out.push("      " + mainLyr)
                        out.push("    }")
                    }
                }
            }
            out.push("")
        }

        out.push("  >>")
        out.push("  \\layout {")
        out.push("    \\context {")
        out.push("      \\Lyrics")
        out.push("      \\override LyricText.font-size = #-1.0")
        out.push("      \\override VerticalAxisGroup.nonstaff-relatedstaff-spacing.padding = #0.3")
        out.push("      \\override VerticalAxisGroup.nonstaff-nonstaff-spacing.padding = #0.15")
        out.push("    }")
        out.push("  }")
        out.push("}")
        out.push("")

        return out.join("\n")
    }

    // ========================================================================
    // EXÉCUTION DE L'EXPORT & COMPILATION LILYPOND
    // ========================================================================
    function performExport() {
        if (!curScore) {
            statusLabel.text = tr("statusNoScore")
            statusLabel.color = "#c0392b"
            return
        }
        if (!outputFilePath || outputFilePath.trim().length === 0) {
            saveFileDialog.open()
            return
        }

        var lyContent = generateLilyPondDocument()
        if (!lyContent) {
            statusLabel.text = tr("statusNoNotes")
            statusLabel.color = "#c0392b"
            return
        }

        // Si mode \include externe, générer aussi notangka_lib.ily dans le même dossier
        if (!checkEmbedLib.checked) {
            var libPath = dirName(outputFilePath) + "/notangka_lib.ily"
            fileWriter.source = libPath
            fileWriter.write("\\version \"2.24.0\"\n\n" + getInlineNotAngkaLibrary() + "\n")
        }

        fileWriter.source = outputFilePath
        var ok = fileWriter.write(lyContent)
        if (!ok) {
            statusLabel.text = tr("statusWriteDenied")
            statusLabel.color = "#c0392b"
            return
        }

        statusLabel.color = "#15803d"
        statusLabel.text = tr("statusExportOk") + outputFilePath

        if (checkRunLilypond.checked) {
            var bin = lilyBinField.text.trim() || "lilypond"
            var outDir = dirName(outputFilePath)
            var unsafePattern = /["'`$()\r\n\0;|&<>]/
            var hasBackslashOnUnix = (Qt.platform.os !== "windows") && (/\\/.test(bin) || /\\/.test(outDir) || /\\/.test(outputFilePath))
            if (unsafePattern.test(bin) || unsafePattern.test(outDir) || unsafePattern.test(outputFilePath) ||
                hasBackslashOnUnix ||
                bin.charAt(0) === "-" || outDir.charAt(0) === "-" || outputFilePath.charAt(0) === "-") {
                statusLabel.color = "#c0392b"
                statusLabel.text = tr("statusUnsafePath")
                return
            }
            var binCmd = (bin.indexOf(" ") >= 0) ? ("\"" + bin + "\"") : bin
            var cmd = binCmd + " -o \"" + outDir + "\" \"" + outputFilePath + "\""
            statusLabel.color = "#1d4ed8"
            statusLabel.text = tr("statusCompiling")
            lilyProcess.start(cmd)
            var finished = lilyProcess.waitForFinished(30000)
            if (finished) {
                statusLabel.color = "#15803d"
                statusLabel.text = tr("statusPdfOk") + outDir
            } else {
                statusLabel.color = "#b45309"
                statusLabel.text = tr("statusPdfFallback") + "\"" + outputFilePath + "\""
            }
        }
    }
}
