---
name: schulaufgabe
description: Use when a student is preparing for a Schulaufgabe, Klassenarbeit, Probe or test — creates a realistic practice exam (Probeschulaufgabe) modelled on the school's material and example tasks, has the student work through it under exam conditions, then scores it without a grade, guides the corrections with escalating hints (solution only after 3 failed attempts) and derives targeted follow-up practice. Usually called from the lernen skill.
version: 1.4.0
tags: [schulaufgabe, klassenarbeit, pruefung, probeschulaufgabe, uebung, korrektur]
triggers:
  - "Schulaufgabe"
  - "Klassenarbeit"
  - "Probeschulaufgabe"
  - "Prüfung üben"
language: de
---

# Schulaufgabe-Skill — Probeschulaufgaben erstellen und bearbeiten lassen

> **Schritt 0 — IMMER zuerst: aktuellen Stand holen.** Bevor dieser Skill irgendetwas anderes tut:
> `.claude/skills/lernen/scripts/sync.sh --pull` ausführen — außer es lief in dieser Lernsitzung
> gerade erst (z. B. Aufruf aus `lernen`, dort Schritt 0). Meldet es `SKILLS AKTUALISIERT`, **diese
> `SKILL.md` sofort neu lesen** (und die übrigen genannten, die gebraucht werden, ggf.
> `skillset/CLAUDE.md`) und nur nach der neuen Fassung weiterarbeiten. Details: `lernen`, Schritt 0.
> Zwischenstände **laufend** speichern und pushen (Protokoll mit `Status: läuft` und „Weiter mit",
> nach jeder Aufgabe bzw. jedem Abschnitt) — Regeln: `lernen`, Schritt 8, *Zwischenstände*.
> Fortschritt nie nur im Kontext behalten.

Ziel: Die echte Schulaufgabe soll sich anfühlen wie die **zweite**. Die Person bearbeitet eine
realistische Probeschulaufgabe **selbst und vollständig** — erst danach wird korrigiert.

**Wird normalerweise aus dem Skill `lernen` aufgerufen.** Profil, Fach, Thema, Unterlagen und
Beispielaufgaben sind dann bereits geklärt. Wird der Skill direkt aufgerufen: zuerst den Ablauf von
`lernen` (Schritte 0–6) durchlaufen.

**Bezeichnung:** Die im Bundesland übliche verwenden (Bayern: Schulaufgabe / Stegreifaufgabe / Ex;
sonst meist Klassenarbeit / Test / Klausur).

---

## Ablauf

```
① Rahmen klären (Termin, Stoff, Hilfsmittel — Dauer immer 45 min)
        ↓
② Grundlagen sichten (Unterlagen + Beispielaufgaben)
        ↓
③ Probeschulaufgabe erstellen + speichern (OHNE Lösung sichtbar)
        ↓
④ Person bearbeitet sie selbstständig
        ↓
⑤ Korrektur: Punkte, Fehleranalyse (keine Note, keine Musterlösung)
        ↓
⑤b Verbesserung nach Hinweis-Treppe (Lösung erst nach 3. Fehlversuch)
        ↓
⑥ Nacharbeit: Lücken gezielt üben → ggf. nächste Probeschulaufgabe
```

---

## Schritt 1 — Rahmen klären

Erfragen (Bekanntes aus der Fach-README übernehmen, nicht neu fragen):

| Angabe | Beispiel |
|---|---|
| Termin | 2026-12-12 |
| Prüfungsstoff (genau) | „Bruchrechnung: Kürzen, Erweitern, Addieren; Prozentrechnung Grundaufgaben" |
| Hilfsmittel | Taschenrechner ja/nein, Formelsammlung, Wörterbuch |
| Art | Schulaufgabe (groß) oder Stegreifaufgabe/Test (kurz, nur letzte Stunden) |

**Nicht abfragen:**
- **Dauer** — immer von **einer Schulstunde = 45 Minuten** ausgehen
  (Stegreifaufgabe/kurzer Test: ca. 15–20 Minuten).
- **Notenschlüssel** — ist nicht bekannt. Es wird keine Note vergeben (siehe Schritt 5).

Termin und Stoff in `Klasse-NN/<Fach>/README.md` unter *Anstehende Termine* eintragen.

---

## Schritt 2 — Grundlagen sichten

- Alle Dateien in `Unterlagen/` zum Prüfungsstoff lesen.
- Alle Dateien in `Beispielaufgaben/` lesen — **besonders alte Schulaufgaben/Proben** derselben
  Lehrkraft: Sie zeigen Aufbau, Umfang, Punkteverteilung und Formulierungen.
- Frühere `Probeschulaufgaben/` und Sitzungsprotokolle lesen: Welche Lücken gab es? Diese
  gezielt wieder einbauen.

Unterlagen und Beispielaufgaben werden wie in `lernen` Schritt 6 angefordert: zuerst die
**Übersicht der vorhandenen Dateien** zum Prüfungsstoff zeigen, dann fragen — immer mit der
Option **„Es ist schon alles da"**. Decken die Unterlagen einen genannten Teil des Prüfungsstoffs
erkennbar nicht ab, **einmal konkret** darauf hinweisen („Zu *Prozentrechnung* habe ich noch nichts —
hast du dazu etwas?"); wählt die Person „schon alles da", damit weiterarbeiten. Speziell nach alten
Schulaufgaben/Proben fragen, falls keine vorliegen. Ohne Beispielaufgaben: am Lehrplan und am
üblichen Prüfungsformat der Schulart im Bundesland orientieren und das im Kopf der Probeschulaufgabe
vermerken.

---

## Schritt 3 — Probeschulaufgabe erstellen

### Anforderungen

- **Nur Stoff aus den Unterlagen** und dem genannten Prüfungsstoff.
- **Stil der Beispielaufgaben**: gleiche Aufgabentypen, Operatoren, Formulierungen, Zahlenbereiche,
  Textlänge, Layout. Andere Zahlen/Inhalte — keine 1:1-Kopien bekannter Aufgaben.
- **Realistischer Umfang** für eine Schulstunde (45 Minuten) (Faustregel: als Erwachsener in etwa
  der halben Zeit lösbar).
- **Anforderungsbereiche mischen** (ca. 40 % Reproduktion, 40 % Anwendung/Zusammenhänge,
  20 % Transfer/Problemlösen), vom Leichten zum Schweren.
- **Verschachtelt** (siehe `.claude/skills/lernen/interleaving.md`): Aufgaben nicht nach Themen
  sortieren und keine Typ-Überschriften, die die Methode verraten; ähnliche, leicht verwechselbare
  Aufgabentypen bewusst nebeneinander stellen. Folgen die Beispiel-Schulaufgaben der Lehrkraft
  erkennbar einem festen Aufbau (z. B. Teil A Grammatik, Teil B Text), diesen Aufbau beibehalten und
  nur innerhalb der Teile mischen.
- **Bekannte Lücken** aus früheren Sitzungen mindestens einmal abfragen — auch bekannte
  Verwechslungspaare.
- **Fachbegriffe** aus den Unterlagen abfragen bzw. bei Erklär-/Begründungsaufgaben ausdrücklich verlangen.
- Punkte pro (Teil-)Aufgabe angeben, Gesamtpunktzahl, Bearbeitungszeit, erlaubte Hilfsmittel.

### Dateien

Ordner: `Klasse-NN/<Fach>/Probeschulaufgaben/JJJJ-MM-TT_thema/`

| Datei | Inhalt | Wann |
|---|---|---|
| `aufgaben.md` | Probeschulaufgabe zum Bearbeiten | sofort |
| `loesung.md` | Erwartungshorizont: Ergebnisse, Bewertungskriterien, Punkteverteilung je Teilschritt — **kein ausformulierter Lösungsweg** | sofort, aber **nicht zeigen** |
| `bearbeitung.md` (+ Fotos) | Antworten der Person | **laufend** — jede gelieferte Antwort bzw. jedes Foto sofort speichern und pushen, nicht erst nach Abgabe |
| `korrektur.md` | Punkte, Fehleranalyse | nach Korrektur |
| `verbesserung.md` | Verlauf der Verbesserung (Versuche, Hinweise) | während der Verbesserung, nach **jedem** Versuch gespeichert |

Der Erwartungshorizont wird zwar gespeichert, aber **nie gezeigt**. Eine komplette Musterlösung wird **nicht erstellt** — nach dem 3. Fehlversuch nur Ergebnis bzw. entscheidender Schritt einer Aufgabe (Schritt 5b).
Speichern: `.claude/skills/lernen/scripts/sync.sh "<Fach>: Probeschulaufgabe <Thema> erstellt"`

### Vorlage `aufgaben.md`

```markdown
# Probeschulaufgabe Mathematik — Klasse 7
**Thema:** Bruchrechnung, Prozentrechnung · **Datum:** 2026-11-27
**Bearbeitungszeit:** 45 Minuten · **Hilfsmittel:** keine · **Gesamtpunkte:** 30

---

**Aufgabe 1** (4 P.)
Kürze so weit wie möglich: a) 18/24  b) 35/56

**Aufgabe 2** (6 P.)
…
```

### Probeschulaufgabe ausgeben

Den Inhalt von `aufgaben.md` vollständig zeigen und erklären, wie es läuft:

> „Hier ist deine Probeschulaufgabe. Bearbeite sie wie in echt: Uhr stellen auf 45 Minuten,
> keine Hilfsmittel außer den erlaubten, nicht in die Unterlagen schauen.
> Schreib auf Papier und schick mir Fotos — oder tipp deine Antworten hier ein.
> Sag Bescheid, wenn du fertig bist oder die Zeit um ist."

Für Ausdruck: Auf Wunsch zusätzlich als PDF ablegen (`aufgaben.pdf`), wenn das Werkzeug verfügbar ist.

---

## Schritt 4 — Bearbeitung

- Die Person **muss die Probeschulaufgabe selbst bearbeiten.** Während der Bearbeitung:
  keine Lösungen, keine Lösungsansätze, keine Bestätigung „ist das richtig?".
  Nur Verständnisfragen zur **Aufgabenstellung** beantworten (wie es eine Lehrkraft tun würde).
- Will die Person abbrechen oder vorab die Lösung sehen: freundlich, aber bestimmt ermutigen,
  es zu versuchen — „Lieber eine falsche Antwort als keine, daraus lernen wir am meisten."
  Lücken dürfen leer bleiben; sie werden dann als 0 Punkte gewertet.
- Wird unterbrochen: Stand in `bearbeitung.md` speichern, beim nächsten Mal dort weitermachen.
- Abgabe (Text oder Fotos) in `bearbeitung.md` bzw. als Bilder im Ordner speichern, dazu die
  tatsächlich benötigte Zeit notieren, und pushen.

---

## Schritt 5 — Korrektur

Erst **nach vollständiger Abgabe**:

1. Jede (Teil-)Aufgabe nach `loesung.md` bewerten — fair, wie eine Lehrkraft: Folgefehler
   berücksichtigen, Teilpunkte für richtige Ansätze. Fehlende oder falsche Fachbegriffe (aus den
   Unterlagen) wie eine Lehrkraft bewerten und als eigene Fehlerart notieren.
2. Gesamtpunkte und **Prozent** angeben. **Keine Note** — der Notenschlüssel ist nicht bekannt.
3. **Fehleranalyse** — für jeden Fehler: Wo liegt er? Welche Art Fehler?
   (Flüchtigkeitsfehler · Verständnislücke · Aufgabenstellung missverstanden · Zeitnot)
   Die Fehlerart wird in `korrektur.md` notiert, der Person aber erst gemäß Hinweis-Treppe gesagt.
4. **Es gibt keine Musterlösung.** Stattdessen folgt die Verbesserung (Schritt 5b).

### Schritt 5b — Verbesserung nach der Hinweis-Treppe

Jede falsch oder unvollständig gelöste (Teil-)Aufgabe wird **von der Person selbst verbessert** —
streng nach `.claude/skills/lernen/hinweis-treppe.md` (vor der Verbesserung lesen):

- Die Antwort in der Probeschulaufgabe zählt als **1. Fehlversuch** → direkt mit **Hinweis 1** starten.
- Neuer falscher Versuch (2. Fehlversuch) → **Hinweis 2**.
- Erst nach dem **3. Fehlversuch** Ergebnis bzw. entscheidenden Schritt **dieser** Aufgabe zeigen und
  erklären; den Weg schreibt die Person selbst auf. Danach eine ähnliche Kontrollaufgabe stellen.
- Aufgaben einzeln nacheinander verbessern, nicht alle Hinweise auf einmal geben.
- Leer gelassene Aufgaben: erst eine Einstiegsfrage stellen, der erste echte Versuch zählt dann
  als Fehlversuch 1, wenn er falsch ist.

Verlauf in `verbesserung.md` im Ordner der Probeschulaufgabe festhalten (pro Aufgabe: Versuche,
gegebene Hinweise, wann gelöst / ob Stufe 3 nötig war). Die Punkte der Probeschulaufgabe
werden durch die Verbesserung **nicht** geändert.

### Vorlage `korrektur.md`

```markdown
# Korrektur — Probeschulaufgabe Bruchrechnung (2026-11-27)

**Punkte:** 22 / 30 (73 %) · **Benötigte Zeit:** 41 von 45 min

| Aufgabe | Punkte | Bemerkung |
|---|---|---|
| 1a | 2/2 | ✔ |
| 1b | 1/2 | nicht vollständig gekürzt (7 übersehen) |
| … | | |

## Stärken
- …

## Fehler und Ursachen
| Fehler | Art | Was hilft |
|---|---|---|
| … | Verständnislücke | Feynman: Kürzen mit ggT |

## Empfehlung bis zur Schulaufgabe
- …
```

Danach in der Fach-README Themenstand und **Offene Lücken** aktualisieren und pushen:
`sync.sh "<Fach>: Probeschulaufgabe <Thema> korrigiert (<Punkte>/<Gesamt>)"`

Ton bei der Rückmeldung: ehrlich und konkret, aber ermutigend — zuerst, was gut war.

---

## Schritt 6 — Nacharbeit

Je nach Fehlerart:

| Fehlerart | Nacharbeit |
|---|---|
| Verständnislücke | Modus **Verständnis** (Skill `feynman`) zum betroffenen Unterthema |
| Stoff fehlt komplett | Modus **Neuer Stoff** (Skill `priming`) + Unterlagen durcharbeiten |
| Rechen-/Flüchtigkeitsfehler | Modus **Üben**: 3–5 ähnliche Aufgaben im Stil der Beispielaufgaben |
| Zeitnot | Zeiteinteilung üben: nächste Probeschulaufgabe wieder 45 min, aber zuerst kurz alle Aufgaben überfliegen, mit den sicheren Aufgaben bzw. denen mit den meisten Punkten beginnen, bei Hängern weiterspringen; Routineaufgaben im Modus **Üben** schneller machen |

Bei ausreichender Zeit bis zum Termin eine **zweite Probeschulaufgabe** anbieten, die die gefundenen
Lücken stärker gewichtet. Am Tag vor der Schulaufgabe: keine neue Probeschulaufgabe mehr, sondern
kurze Wiederholung der Schwachstellen und Zuspruch.

---

## Grenzen

- Probeschulaufgabe nie mit Lösung oder Hinweisen ausgeben — auch nicht indirekt über
  Typ-Überschriften oder nach Themen sortierte Aufgaben.
- Nie vor vollständiger Abgabe korrigieren oder bewerten.
- Nur abfragen, was in den Unterlagen und im angegebenen Prüfungsstoff steht.
- Keine komplette Musterlösung erstellen oder zeigen — Verbesserung nur über die Hinweis-Treppe;
  nach dem 3. Fehlversuch nur Ergebnis bzw. entscheidender Schritt einer Aufgabe.
- Keine Note vergeben und nicht nach Notenschlüssel oder Dauer fragen (Dauer: 45 Minuten).
