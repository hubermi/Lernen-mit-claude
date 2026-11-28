# Lernen mit Claude

Ein Skillset für [Claude Code](https://claude.com/claude-code), das Schülerinnen und Schüler beim Lernen begleitet —
abgestimmt auf Schulart, Bundesland und Klassenstufe. Alle Informationen und Lernunterlagen werden in einer
gut nachvollziehbaren Ordnerstruktur abgelegt und automatisch in ein Git-Repository gepusht.

## Skills

| Skill | Zweck |
|---|---|
| **`lernen`** | Einstieg in jede Lernsitzung: Profil anlegen (Schulart, Bundesland, Klasse), Fach abfragen, Unterlagen und Beispielaufgaben anfordern, Lernmodus wählen, alles speichern und pushen |
| **`priming`** | Neuer Stoff: Vorwissen aktivieren, Landkarte des Themas aus den Unterlagen bauen, eigene Fragen und Vermutungen sammeln, dann die Unterlagen damit durcharbeiten |
| **`feynman`** | Verständnis: Thema in eigenen Worten erklären wie für ein jüngeres Kind, Nachfragen, Lücken mit den eigenen Unterlagen schließen, Merkblatt in eigenen Worten |
| **`lernzettel`** | Lernzettel mit zusammenfassender Stoffübersicht aus den vollständigen Unterlagen erstellen — als A4-PDF zum Ausdrucken oder Weiterleiten (kompakt 1 Seite oder ausführlich bis 4 Seiten) |
| **`lernplan`** | Lernplan bis zur Schulaufgabe: Themen und Übungsaufgaben vorgeben, Schwierigkeit je Thema, Termin und verfügbare Zeit je Tag abfragen → Tagesplan mit Wiederholungen, verschachtelten (gemischten) Übungsblöcken, Probeschulaufgabe und Wiederholungstag; wird in späteren Sitzungen abgehakt und angepasst, immer auch als PDF (bei jeder Änderung neu erzeugt) |
| **`wiederholen`** | Stoff wiederholen, fächerübergreifend: Zeitfenster abfragen, fällige Themen aller Fächer nach verteiltem Lernen (Spaced Repetition, Leitner-Stufen) abfragen — priorisiert und getaktet nach den Ergebnissen der Lernstandsanalyse |
| **`schulaufgabe`** | Probeschulaufgaben (45 min) nach dem Stil der Beispielaufgaben erstellen, bearbeiten lassen, korrigieren (Punkte, keine Note) und über die Hinweis-Treppe verbessern |
| `lernen/hinweis-treppe.md` | Regel für Fehler: 1. Fehlversuch → Hinweis *wo* · 2. → genaue Erklärung · erst nach dem 3. → Ergebnis bzw. entscheidender Schritt; nie eine komplette Lösung |
| `lernen/interleaving.md` | Verschachteltes Lernen: erst kurz blocken, dann ähnliche Aufgabentypen und alte Themen mischen — für Lernpläne, Übungsaufgaben und Probeschulaufgaben |
| `lernzettel/scripts/lernzettel-pdf.sh` | HTML → A4-PDF über Chrome/Chromium/Edge im Headless-Modus, ersatzweise WeasyPrint oder wkhtmltopdf (für Lernzettel und Lernpläne) |
| `lernen/scripts/sync.sh` | Commit + Pull (Rebase) + Push; `--pull` holt den Stand zu Sitzungsbeginn, aktualisiert das Skills-Submodul und meldet geänderte Skills |
| `lernen/settings.vorlage.json` | Hooks für `.claude/settings.json` des Lernordners: SessionStart holt beim Start den aktuellen Stand; UserPromptSubmit erzwingt eine frische Sitzung je Lernstart |
| `lernen/scripts/neustart-pruefen.py` | Hook-Skript: blockiert Startsätze („Ich will lernen") in schon benutzten Sitzungen → `/clear` oder neue Sitzung |

### Lernmodi

| Modus | Skill |
|---|---|
| Neuer Stoff | `priming` |
| Verständnis | `feynman` |
| Schulaufgaben-Vorbereitung | `schulaufgabe` |
| Lernzettel (PDF) | `lernzettel` |
| Lernplan bis zur Prüfung | `lernplan` |
| Üben / Hausaufgaben | in `lernen` (mit Hinweis-Treppe) |
| Stoff wiederholen (alle Fächer) | `wiederholen` |

## Einrichtung

1. Ein (privates!) Git-Repository für die Lerndaten anlegen und klonen — das ist der Lernordner.
2. Dieses Repository als Submodul einbinden und die Skills verlinken (empfohlen — so bleiben die
   Skills automatisch aktuell, `sync.sh --pull` holt bei jedem Sitzungsstart die neueste Fassung):
   ```bash
   git submodule add https://github.com/hubermi/Lernen-mit-claude.git skillset
   mkdir -p .claude && ln -s ../skillset/.claude/skills .claude/skills
   echo "@skillset/CLAUDE.md" > CLAUDE.md
   git add -A && git commit -m "Lern-Skillset eingebunden" && git push
   ```
   Hooks einrichten — der **SessionStart-Hook** holt bei jedem Start von Claude Code mit `sync.sh --pull`
   den aktuellen Stand von Lerndaten und Skills, der **UserPromptSubmit-Hook** (`neustart-pruefen.py`)
   sorgt dafür, dass jede Lernsitzung in einer frischen Sitzung beginnt („Ich will lernen" in einer
   schon benutzten Sitzung wird blockiert mit der Bitte um `/clear` bzw. eine neue Sitzung):
   ```bash
   cp skillset/.claude/skills/lernen/settings.vorlage.json .claude/settings.json
   git add -A && git commit -m "SessionStart-Hook: Stand beim Start holen" && git push
   ```
   Auf einem weiteren Gerät nach dem Klonen: `git submodule update --init`.
   (Alternativ `.claude/` und `CLAUDE.md` einfach in den Lernordner kopieren.)
   Für PDF-Lernzettel und -Lernpläne muss auf dem Gerät **Chrome, Chromium oder Edge** installiert sein
   (ohne Browser entsteht nur die HTML-Datei, die man selbst als PDF drucken kann).
3. Im Lernordner Claude Code starten und schreiben: **„Ich will lernen."**
   Beim ersten Mal wird das Profil angelegt.

## Ablage im Lernordner

```
README.md                  ← Übersicht
profil.md                  ← Schulart, Bundesland, Klasse, Notizen, Verlauf
Klasse-08/
  README.md
  Mathematik/
    README.md              ← Themenstand, Lücken, Termine
    Unterlagen/            ← Hefteinträge, Buchseiten (Foto + Abschrift)
    Beispielaufgaben/      ← Original-Aufgaben aus Buch, Arbeitsblättern, alten Proben
    Probeschulaufgaben/    ← aufgaben.md, loesung.md, bearbeitung.md, korrektur.md, verbesserung.md
    Zusammenfassungen/     ← Merkblätter in eigenen Worten
    Lernzettel/            ← Stoffübersichten als HTML + PDF zum Drucken
    Lernplan/              ← Lernpläne bis zur Prüfung (zum Abhaken, optional PDF)
    Sitzungen/             ← Lernprotokolle
```

## Datenschutz

Der Lernordner enthält persönliche Daten eines Kindes (Profil, Hefteinträge, Lernstand).
Er sollte deshalb **immer in einem privaten Repository** liegen. Dieses Repository enthält nur die Skills.
