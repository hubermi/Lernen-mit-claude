---
name: lernzettel
description: Use when a student wants a printable study sheet / summary of the material for a topic or an upcoming exam ("Lernzettel", "Stoffübersicht", "Zusammenfassung als PDF", "Spickzettel zum Lernen", "zum Ausdrucken", "alles auf einen Blick") — builds a Lernzettel with a summarizing overview of the subject matter strictly from the complete school material in the learning folder, renders it as an A4 PDF that can be printed or forwarded, and stores HTML + PDF in the folder structure. Usually called from the lernen skill.
version: 1.3.0
tags: [lernzettel, stoffuebersicht, zusammenfassung, pdf, drucken, schule]
triggers:
  - "Lernzettel"
  - "Stoffübersicht"
  - "Zusammenfassung als PDF"
  - "zum Ausdrucken"
language: de
---

# Lernzettel-Skill — Stoffübersicht als PDF

> **Schritt 0 — IMMER zuerst: aktuellen Stand holen.** Bevor dieser Skill irgendetwas anderes tut:
> `.claude/skills/lernen/scripts/sync.sh --pull` ausführen — außer es lief in dieser Lernsitzung
> gerade erst (z. B. Aufruf aus `lernen`, dort Schritt 0). Meldet es `SKILLS AKTUALISIERT`, **diese
> `SKILL.md` sofort neu lesen** (und die übrigen genannten, die gebraucht werden, ggf.
> `skillset/CLAUDE.md`) und nur nach der neuen Fassung weiterarbeiten. Details: `lernen`, Schritt 0.
> Zwischenstände **laufend** speichern und pushen (Protokoll mit `Status: läuft` und „Weiter mit",
> nach jeder Aufgabe bzw. jedem Abschnitt) — Regeln: `lernen`, Schritt 8, *Zwischenstände*.
> Fortschritt nie nur im Kontext behalten.

**Ziel:** Aus den **vollständigen Unterlagen** der Schule einen übersichtlichen Lernzettel erstellen:
erst die Stoffübersicht auf einen Blick, dann je Teilthema das Wichtigste. Ergebnis ist ein
**A4-PDF**, das man ausdrucken, aufs Handy legen oder weiterleiten kann (z. B. an Eltern, Lernpartner,
Nachhilfe).

**Wird normalerweise aus `lernen` aufgerufen** (Lernmodus „Lernzettel"). Profil, Fach, Thema bzw.
Prüfungsstoff und die Pfade zu Unterlagen und Beispielaufgaben sind dann bekannt, und Schritt 6 von
`lernen` (vollständige Unterlagen anfordern, mit Option „Es ist schon alles da") ist erledigt.
Bei direktem Aufruf zuerst `lernen` (Schritte 0–6) durchlaufen — **ohne vollständige Unterlagen
kein Lernzettel.**

**Abgrenzung:** Der Lernzettel ist eine von Claude erstellte Übersicht des Schulstoffs. Das
**Merkblatt in eigenen Worten** (Skill `feynman`, Ordner `Zusammenfassungen/`) bleibt davon getrennt —
es ist das Ergebnis der eigenen Denkarbeit und wird nicht durch den Lernzettel ersetzt.

---

## Ablauf

```
① Umfang klären (Thema / ganzer Prüfungsstoff, kompakt / ausführlich)
        ↓
② Alle Unterlagen + Beispielaufgaben vollständig lesen
        ↓
③ Lernzettel als HTML nach Vorlage schreiben
        ↓
④ PDF erzeugen, Seitenzahl prüfen, ggf. kürzen
        ↓
⑤ Ergebnis zeigen: Pfad, Öffnen/Drucken, Weiterleiten
        ↓
⑥ Speichern: Fach-README verlinken → commit + push
```

---

## Schritt 1 — Umfang klären

Mit dem Frage-Werkzeug, **eine** Frage mit zwei Teilen (Vorschlag aus dem Kontext zuerst):

- **Stoff:** nur das aktuelle Thema · **der ganze Prüfungsstoff** der anstehenden Schulaufgabe/
  Klassenarbeit (aus „Anstehende Termine" der Fach-README; dann alle dort genannten Themen)
- **Länge:** **kompakt** (möglichst 1 Seite — Überblick zum Wiederholen kurz vor der Prüfung) ·
  **ausführlich** (2–4 Seiten — zum Lernen, mit Beispielen)

Gibt es zu einem Teil des Prüfungsstoffs keine Unterlagen im Fachordner: das **einmal** sagen
und fragen, ob noch etwas nachgereicht wird (dann zurück zu `lernen` Schritt 6a) oder ob der
Lernzettel ohne diesen Teil erstellt werden soll. Fehlende Teile werden im Lernzettel unten
als „Nicht in den Unterlagen enthalten" vermerkt — **nicht** aus Allgemeinwissen aufgefüllt.

---

## Schritt 2 — Unterlagen vollständig lesen

- **Alle** Dateien zum Stoff in `Unterlagen/` lesen — Abschriften und Originale (Bilder, PDFs).
  Nicht nur Dateinamen deuten.
- `Beispielaufgaben/` lesen: Sie zeigen, **was** abgefragt wird und mit welchen **Operatoren**
  (berechne, begründe, beschreibe, erläutere …). Daraus entsteht „Das musst du können".
- Vorhandene `Zusammenfassungen/` und Lücken aus der Fach-README berücksichtigen: Offene Lücken
  bekommen im Lernzettel einen Merke- oder Achtung-Kasten.

---

## Schritt 3 — Lernzettel schreiben

Vorlage kopieren: `.claude/skills/lernzettel/vorlage.html` →
`Klasse-NN/<Fach>/Lernzettel/JJJJ-MM-TT_thema-kurz.html`
(Ordner `Lernzettel/` bei Bedarf anlegen; bei Prüfungsstoff z. B. `2026-12-05_schulaufgabe-2.html`).
Platzhalter `{{…}}` ersetzen, nicht benötigte Blöcke löschen, Blöcke für weitere Teilthemen kopieren.

### Aufbau

| Block | Inhalt |
|---|---|
| **Kopf** | Thema bzw. „Schulaufgabe Nr. X", Fach, Klasse, Schulart, Bundesland, Stand-Datum, Prüfungstermin (falls bekannt) |
| **Stoffübersicht** | Alle Teilthemen als Kacheln, je ein Satz, worum es geht — in der Reihenfolge der Unterlagen. Das ist der Kern: der ganze Stoff auf einen Blick. |
| **Je Teilthema** | Kernaussagen (Stichpunkte) · **Merke**-Kasten mit Regel/Formel/Definition **wörtlich wie im Heft** · **Beispiel** aus den Unterlagen mit Lösungsweg (nur „ausführlich") |
| **Wichtige Begriffe** | Tabelle Begriff → Bedeutung (Fachbegriffe, Vokabeln, Daten/Jahreszahlen je nach Fach) |
| **Typische Fehler** | aus den offenen Lücken und den Korrekturen der Probeschulaufgaben, sonst weglassen |
| **Das musst du können** | Checkliste „Ich kann …", formuliert mit den Operatoren der Beispielaufgaben |
| **Fußzeile** | Quellen (welche Unterlagen) · ggf. „Nicht in den Unterlagen enthalten: …" |

### Regeln für den Inhalt

- **Nur Stoff aus den Unterlagen.** Keine Inhalte aus Allgemeinwissen ergänzen, keine anderen
  Rechenwege als im Heft, Fachbegriffe und Schreibweisen so wie in den Unterlagen
  (Lehrkraft-Notation hat Vorrang).
- Sprache und Tiefe an **Klasse und Schulart** anpassen. Kurze Sätze, Stichpunkte, Du-Form.
- **Kompakt:** keine Beispiele, Begriffe und Fehler nur, wenn Platz bleibt — Ziel 1 Seite.
  **Ausführlich:** je Teilthema ein Beispiel; höchstens 4 Seiten.
- Fachtypisch gestalten: Mathe/Physik → Formeln + Musterrechnung; Sprachen → Grammatikregel,
  Signalwörter, Beispielsätze, Vokabeltabelle; Geschichte/Erdkunde → Zeitleiste oder Tabelle
  (Ereignis · Datum · Bedeutung); Biologie → Begriffe, Abläufe als nummerierte Schritte.
- Bilder aus den Unterlagen nur, wenn sie zum Verständnis nötig sind (z. B. Skizze, Karte):
  relativ verlinken (`../Unterlagen/…jpg`), das Skript lädt sie mit.
- Brüche, Potenzen, Formeln mit HTML schreiben (`<sup>`, `<sub>`, `&frac12;`, `·`, `√`), keine
  LaTeX-Syntax. Sonderzeichen als UTF-8.
- Für die Hinweis-Treppe gilt: Der Lernzettel enthält Regeln und **Beispiele aus den Unterlagen**,
  aber **keine Lösungen** zu offenen Übungs- oder Hausaufgaben.

---

## Schritt 4 — PDF erzeugen

```bash
.claude/skills/lernzettel/scripts/lernzettel-pdf.sh "Klasse-NN/<Fach>/Lernzettel/JJJJ-MM-TT_thema.html"
```

Das Skript erzeugt das PDF daneben (gleicher Name, `.pdf`) mit Chrome/Chromium/Edge im
Headless-Modus und meldet `OK: … (N Seite(n))` oder `FEHLER: …`.

- **Seitenzahl prüfen:** kompakt mehr als 1 Seite bzw. ausführlich mehr als 4 Seiten →
  kürzen (Beispiele, Begriffe straffen) und neu erzeugen. Eine fast leere letzte Seite ebenfalls
  durch Kürzen vermeiden.
- Wenn möglich das Ergebnis ansehen (z. B. erste Seite als Bild rendern mit
  `pdftoppm -r 60 -png -f 1 -l 1 <pdf> /tmp/vorschau`) und auf abgeschnittene Tabellen oder leere
  Bereiche prüfen.
- Ein Lernzettel wird **grundsätzlich immer als PDF** ausgegeben — die HTML-Datei ist nur die Vorstufe.

**PDF ausgeben:** Das PDF der Person direkt bereitstellen — steht ein Werkzeug zum Senden von
Dateien an die Person zur Verfügung (z. B. in der App), das PDF damit schicken; sonst den Pfad
nennen und sagen, dass es nach dem Push auch im Repository liegt.

**Bei `FEHLER`** (kein Konverter): Erlaubt die Umgebung Installationen, einmal WeasyPrint
nachinstallieren (`pip install --user weasyprint`) und das Skript erneut ausführen. Klappt es
trotzdem nicht: ehrlich sagen, dass das PDF noch fehlt (nie behaupten, es gäbe eines), die HTML-Datei
ist fertig. Im Sitzungsprotokoll unter **„Weiter mit"** „PDF nachholen" vermerken — die nächste
Sitzung erzeugt es als Erstes.

---

## Schritt 5 — Ergebnis zeigen

Kurz und konkret:

> „Dein Lernzettel ist fertig: `Klasse-07/Mathematik/Lernzettel/2026-11-27_bruchrechnung.pdf`
> (1 Seite). Du kannst ihn ausdrucken oder weiterschicken."

- Das PDF **ausgeben** (siehe Schritt 4, *PDF ausgeben*); am Rechner zusätzlich anbieten, es zu
  **öffnen** (Linux `xdg-open`, macOS `open`, Windows `start ""`).
- **Weiterleiten:** Das PDF liegt im Git-Repository und ist nach dem Push auch dort abrufbar.
  Selbst per E-Mail oder Messenger verschicken nur, wenn die Person ausdrücklich darum bittet und ein
  entsprechendes Werkzeug verfügbar ist — sonst den Pfad nennen.
- Lernzettel sind zum **Lernen**, nicht als Spickzettel in der Prüfung gedacht — keinen Hinweis
  geben, wie man ihn in der Prüfung verwenden könnte.
- Vorschlag für den nächsten Schritt: mit dem Lernzettel als Landkarte **Feynman** (Verständnis)
  oder **Probeschulaufgabe** machen.

---

## Schritt 6 — Speichern

- HTML **und** PDF bleiben in `Klasse-NN/<Fach>/Lernzettel/`. Ein neuer Lernzettel zum selben Stoff
  bekommt ein neues Datum im Dateinamen — alte nicht überschreiben.
- In der Fach-README in der Themen-Tabelle in der Spalte *Zusammenfassung* zusätzlich verlinken,
  z. B. `[Lernzettel (PDF)](Lernzettel/2026-11-27_bruchrechnung.pdf)`.
- Im Sitzungsprotokoll unter „Was geübt wurde" vermerken.
- Speichern:

```bash
.claude/skills/lernen/scripts/sync.sh "<Fach>: Lernzettel <Thema> erstellt"
```

---

## Grenzen und Regeln

- Kein Lernzettel ohne vorherige Abfrage der **vollständigen Unterlagen** (`lernen` Schritt 6).
- Nur Inhalte aus den Unterlagen; Lücken offen benennen, nicht auffüllen.
- Keine Lösungen offener Übungs-/Hausaufgaben oder Probeschulaufgaben auf den Lernzettel.
- Keine persönlichen Daten außer Vorname (optional), Klasse, Schulart, Bundesland — der Lernzettel
  wird womöglich weitergegeben.
- Merkblätter in eigenen Worten (`Zusammenfassungen/`) nie durch den Lernzettel ersetzen oder überschreiben.
