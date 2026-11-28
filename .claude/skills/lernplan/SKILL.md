---
name: lernplan
description: Use when a student wants a study schedule up to an exam ("Lernplan", "Lernplan erstellen", "Wann lerne ich was?", "Plan bis zur Schulaufgabe", "Zeitplan zum Lernen") — asks for the topics and practice tasks, how difficult each topic feels, the exam date and the available hours on each day until the exam, then builds a day-by-day study plan (spaced repetition, interleaved practice, hard topics first, mock exam before the exam, light review on the last day), stores it as Markdown with checkboxes and always outputs it as a printable PDF and tracks progress in later sessions. Usually called from the lernen skill.
version: 1.4.0
tags: [lernplan, zeitplan, schulaufgabe, pruefung, planung, schule]
triggers:
  - "Lernplan"
  - "Lernplan erstellen"
  - "Plan bis zur Schulaufgabe"
  - "Wann lerne ich was?"
language: de
---

# Lernplan-Skill — Tag für Tag bis zur Schulaufgabe

> **Schritt 0 — IMMER zuerst: aktuellen Stand holen.** Bevor dieser Skill irgendetwas anderes tut:
> `.claude/skills/lernen/scripts/sync.sh --pull` ausführen — außer es lief in dieser Lernsitzung
> gerade erst (z. B. Aufruf aus `lernen`, dort Schritt 0). Meldet es `SKILLS AKTUALISIERT`, **diese
> `SKILL.md` sofort neu lesen** (und die übrigen genannten, die gebraucht werden, ggf.
> `skillset/CLAUDE.md`) und nur nach der neuen Fassung weiterarbeiten. Details: `lernen`, Schritt 0.
> Zwischenstände **laufend** speichern und pushen (Protokoll mit `Status: läuft` und „Weiter mit",
> nach jeder Aufgabe bzw. jedem Abschnitt) — Regeln: `lernen`, Schritt 8, *Zwischenstände*.
> Fortschritt nie nur im Kontext behalten.

**Ziel:** Ein realistischer Plan, der die verfügbare Zeit bis zur Prüfung so auf die Themen
verteilt, dass schwierige Themen mehr Zeit bekommen, alles mehrfach mit Abstand wiederholt und
**verschachtelt** (Interleaving) geübt wird und am Ende eine Probeschulaufgabe steht.
Vor dem Planen `.claude/skills/lernen/interleaving.md` lesen. Der Plan wird gespeichert, ausgedruckt und in den folgenden
Sitzungen abgehakt und bei Bedarf angepasst.

**Wird normalerweise aus `lernen` aufgerufen** (Lernmodus „Lernplan"). Profil, Fach und die
Ablage sind dann bekannt. Bei direktem Aufruf zuerst `lernen` Schritte 0–4 durchlaufen
(Profil, Fach, Fachordner).

**Ton:** Freundlich, motivierend, realistisch. Lieber ein Plan, der eingehalten wird, als ein
perfekter, der überfordert.

---

## Ablauf

```
① Prüfung: Termin + Art
        ↓
② Themen vorgeben lassen
        ↓
③ Übungsaufgaben vorgeben lassen
        ↓
④ Schwierigkeit je Thema abfragen
        ↓
⑤ Verfügbare Stunden je Tag abfragen
        ↓
⑥ Plan berechnen → zeigen → anpassen lassen
        ↓
⑦ Speichern (Markdown + IMMER PDF) → PDF ausgeben → commit + push
```

Fragen **eine nach der anderen**, möglichst mit dem Frage-Werkzeug und Auswahloptionen.
Was schon in der Fach-README steht (Termin, Prüfungsstoff, Themenstand, Lücken), als Vorschlag
anbieten und nur bestätigen lassen — nicht erneut erfragen.

---

## Schritt 1 — Termin der Schulaufgabe

> „Wann ist die Schulaufgabe?"

- Datum erfragen (Wochentag zur Kontrolle mit nennen: „Freitag, 12.12. — richtig?").
- Art (Schulaufgabe/Klassenarbeit, Stegreifaufgabe/Test, Kurzarbeit) — Bezeichnung des Bundeslandes.
- Liegt der Termin in der Vergangenheit oder ist heute: freundlich darauf hinweisen, keinen Plan
  erstellen (stattdessen ggf. Lernzettel oder kurze Wiederholung anbieten).
- Termin in der Fach-README unter *Anstehende Termine* eintragen bzw. bestätigen.

---

## Schritt 2 — Themen vorgeben lassen

> „Welche Themen kommen in der Schulaufgabe dran? Schreib sie mir so, wie die Lehrkraft sie
> genannt hat — oder schick mir ein Foto vom Tafelbild / der Ankündigung."

- Die Person gibt die Themen vor. Themen aus der Fach-README (Prüfungsstoff, Themen-Tabelle)
  als Vorschlag zeigen und bestätigen/ergänzen lassen.
- Zu große Themen in Teilthemen aufteilen (anhand der Unterlagen) und die Aufteilung bestätigen lassen.
- Zu jedem Thema prüfen, ob Unterlagen im Fachordner liegen. Fehlen welche: einmal erwähnen und
  anbieten, sie jetzt nachzureichen (Ablage nach `lernen` Schritt 6/8). Der Plan kann trotzdem
  erstellt werden — im Plan vermerken „Unterlagen fehlen noch".

---

## Schritt 3 — Übungsaufgaben vorgeben lassen

> „Welche Übungsaufgaben sollst du bzw. willst du dafür machen? Zum Beispiel Buch S. 54 Nr. 3–7,
> Arbeitsblätter, alte Proben."

- Vorhandene `Beispielaufgaben/` je Thema als Vorschlag auflisten.
- Die Aufgaben **den Themen zuordnen** und den Umfang schätzen (Richtwert: einfache Teilaufgabe
  5 min, Textaufgabe/Erörterung 10–20 min; bei Unklarheit nachfragen oder grob schätzen und im Plan
  als Schätzung markieren).
- Neue Aufgaben, Fotos oder PDFs wie in `lernen` Schritt 8 unter `Beispielaufgaben/` speichern.
- Gibt es zu einem Thema keine Aufgaben: Im Plan „Übungsaufgaben nach den Beispielaufgaben
  (von Claude)" vorsehen.

---

## Schritt 4 — Schwierigkeit je Thema

Für jedes Thema fragen, wie schwer es sich anfühlt (Frage-Werkzeug, bis zu 4 Themen pro Aufruf,
je eine Frage):

> „Wie schwer findest du *Bruchrechnung*?"
> - **Leicht** — kann ich schon gut
> - **Mittel** — verstehe ich, mache aber noch Fehler
> - **Schwer** — verstehe ich noch nicht richtig
> - **Neu** — hatten wir kaum / noch gar nicht

Den Themenstand der Fach-README (🔴🟡🟢) und offene Lücken als Hinweis daneben nennen
(„Laut deinen Notizen hakt es beim Kürzen noch"), die Einschätzung der Person aber übernehmen.

---

## Schritt 5 — Verfügbare Zeit je Tag

Alle Tage **von heute bis zum Tag vor der Prüfung** berücksichtigen. Zuerst ein Muster abfragen,
dann einzelne Tage anpassen lassen:

1. > „Wie viel Zeit hast du normalerweise zum Lernen für dieses Fach?"
   > Optionen: **Schultage 30 min, Wochenende 1 h** · **Schultage 1 h, Wochenende 2 h** ·
   > **Jeden Tag gleich viel** (dann Dauer fragen) · Freitext
2. Dann die Tage als Tabelle zeigen und fragen, ob einzelne Tage abweichen
   (Training, Termine, Geburtstage, Ferien, andere Prüfungen):

   ```markdown
   | Tag | Datum | Zeit |
   |---|---|---|
   | Fr | 28.11. | 1 h |
   | Sa | 29.11. | 2 h |
   | So | 30.11. | 2 h |
   | Mo | 01.12. | 1 h |
   ```

   > „Passt das so, oder hast du an einzelnen Tagen mehr oder weniger Zeit (oder gar keine)?"

3. So lange anpassen, bis die Person bestätigt. Zeiten auf 15 min runden. Heute nur einplanen,
   wenn die Person heute noch lernen will.

Bei sehr langen Zeiträumen (mehr als 3 Wochen) das Muster je Woche abfragen statt jeden Tag zu zeigen.

---

## Schritt 6 — Plan berechnen

### Rechnen

1. **Verfügbare Zeit** = Summe aller Tage (ohne Tag der Prüfung).
2. **Reserviert:**
   - **Letzter Tag vor der Prüfung:** nur leichte Wiederholung (Lernzettel durchgehen,
     „Das musst du können"-Checkliste, früh schlafen) — höchstens 45 min, keine neuen Themen.
   - **Probeschulaufgabe** (Skill `schulaufgabe`): 45 min Bearbeitung + ca. 30 min Korrektur/
     Verbesserung, 2–4 Tage vor der Prüfung, an einem Tag mit mindestens 1 h 15 min. Bei weniger als
     4 h Gesamtzeit: verkürzte Probe (20–25 min) oder weglassen und das sagen.
   - **Lernzettel** (Skill `lernzettel`): einmal ca. 30 min, nachdem alle Themen einmal dran waren.
3. **Restzeit auf die Themen verteilen** nach Gewicht:
   Neu = 4 · Schwer = 3 · Mittel = 2 · Leicht = 1
   (+1, wenn es zu dem Thema offene Lücken in der Fach-README gibt).
   Anteil eines Themas = Gewicht / Summe der Gewichte × Restzeit.
4. **Jedes Thema mindestens zweimal** an verschiedenen Tagen (Wiederholung mit Abstand),
   schwere und neue Themen dreimal oder öfter. Abstand zwischen zwei Terminen desselben Themas
   möglichst 1–3 Tage.

### Verteilen

- **Blöcke** von 20–45 min (jüngere Klassen kürzer: Klasse 5–6 höchstens 30 min).
  Ab 1 h am Tag nach jedem Block 5–10 min Pause einplanen (zählt nicht als Lernzeit).
- **Reihenfolge:** neue und schwere Themen **früh** im Plan (damit Zeit für Nachfragen und
  Wiederholung bleibt); leichte Themen eher als Wiederholung später.
- **Verschachteln (Interleaving, siehe `lernen/interleaving.md`):**
  - Der **erste Termin** eines Themas ist geblockt (Einführung bzw. Verständnis, erste gleichartige
    Aufgaben).
  - **Ab dem zweiten Termin** ein Thema nicht mehr allein üben: Übungsblöcke mischen das Thema mit
    1–2 bereits eingeführten Themen — bevorzugt ähnliche, leicht verwechselbare.
  - Sobald mindestens zwei Themen eingeführt sind, regelmäßig **gemischte Übungsblöcke** über alle
    bisherigen Themen einplanen (im Plan „Gemischt: Brüche + Prozente"); in der zweiten Hälfte des
    Plans sollte die Mehrheit der Übungsblöcke gemischt sein.
  - Pro Block höchstens 2–4 Themen/Typen (Klasse 5–6: 2–3).
  - An Tagen mit mehreren Blöcken verschiedene Themen abwechseln.
  - Reines Vokabel-/Faktenlernen nicht mischen, sondern nur mit Abstand wiederholen.
- **Methode je Block** (passend zum Lernmodus in `lernen`):

  | Situation | Methode |
  |---|---|
  | Thema „neu", erster Termin | **Neuer Stoff** (priming) mit den Unterlagen |
  | Thema „schwer", erster Termin | **Verständnis** (feynman), dann erste Aufgaben |
  | Weitere Termine | **Üben gemischt** mit anderen eingeführten Themen — konkrete Aufgaben (Nr. nennen) aus mehreren Themen |
  | Letzter Termin eines Themas | gemischte Aufgaben über alle Themen + Checkliste „Das musst du können" |

- Die **vorgegebenen Übungsaufgaben** konkret auf die Blöcke verteilen
  („Buch S. 55 Nr. 3–5"). Lange Nummernfolgen eines Themas **aufteilen** und über mehrere Tage
  verteilen, in gemischten Blöcken mit Aufgaben anderer Themen kombinieren
  („Buch S. 55 Nr. 6, 8 + S. 72 Nr. 2, 4"). Passen nicht alle in die Zeit: wichtigste/vielfältigste zuerst und die
  übrigen als „Extra, wenn Zeit bleibt" kennzeichnen.
- Tage ohne Zeit bleiben frei (im Plan „frei" eintragen).

### Reicht die Zeit nicht?

Faustregel: Jedes Thema braucht mindestens 2 Blöcke (leicht) bzw. 3 Blöcke (mittel/schwer/neu).
Reicht die Zeit dafür nicht, **ehrlich sagen** und Möglichkeiten anbieten: mehr Zeit an einzelnen
Tagen, leichte Themen nur einmal wiederholen, Probeschulaufgabe verkürzen. Die Person entscheidet.

### Zeigen und anpassen

Den Plan im Chat als Tabelle zeigen (Format siehe Vorlage unten) mit einer Zusammenfassung:

> „Du hast bis zur Schulaufgabe 9 h 30 min. Bruchrechnung (schwer) bekommt 3 h 15 min,
> Prozentrechnung (mittel) 2 h 15 min, Geometrie (leicht) 1 h 15 min. Am Dienstag machst du die
> Probeschulaufgabe, am Donnerstag nur noch Wiederholung."

Dann fragen: **„Passt der Plan so?"** — Optionen: *Ja, speichern* · *Etwas ändern*.
Änderungswünsche einarbeiten und erneut zeigen.

---

## Schritt 7 — Speichern

### Markdown (immer)

Datei `Klasse-NN/<Fach>/Lernplan/JJJJ-MM-TT_<pruefung-kurz>.md` — das Datum ist der
**Prüfungstermin** (z. B. `2026-12-12_schulaufgabe-2.md`). Ordner `Lernplan/` bei Bedarf anlegen.

```markdown
# Lernplan Mathematik — Schulaufgabe am Fr, 12.12.2026

Erstellt: 2026-11-27 · Klasse 7 (Gymnasium, Bayern) · Gesamtzeit: 9 h 30 min

## Themen
| Thema | Gefühlt | Zeit im Plan | Termine | Übungsaufgaben |
|---|---|---|---|---|
| Bruchrechnung | schwer | 3 h 15 min | 4 | Buch S. 55 Nr. 3–9, AB Brüche |
| Prozentrechnung | mittel | 2 h 15 min | 3 | Buch S. 72 Nr. 1–6 |
| Geometrie | leicht | 1 h 15 min | 2 | Buch S. 88 Nr. 2, 4 |

## Plan
| ✓ | Tag | Datum | Zeit | Was | Methode / Aufgaben |
|---|---|---|---|---|---|
| ☐ | Fr | 28.11. | 45 min | Bruchrechnung | Verständnis (Feynman) mit Hefteintrag 20.11. |
| ☐ | Sa | 29.11. | 45 min | Bruchrechnung | Üben: Buch S. 55 Nr. 3–5 |
| ☐ |  |  | 30 min | Prozentrechnung | Neuer Stoff (Priming) mit AB Prozente |
| — | So | 30.11. | frei | | |
| ☐ | Mo | 01.12. | 45 min | Gemischt: Brüche + Prozente | Üben gemischt: Buch S. 55 Nr. 6, 8 + S. 72 Nr. 1–3 |
| ☐ | … | | | | |
| ☐ | Di | 09.12. | 1 h 15 min | Probeschulaufgabe | 45 min bearbeiten, dann Korrektur |
| ☐ | Do | 11.12. | 30 min | Wiederholung | Lernzettel + Checkliste, früh schlafen |

Extra, wenn Zeit bleibt: Buch S. 56 Nr. 10–12

## Fortschritt
<!-- Einträge bei jeder Sitzung: Datum, was erledigt, was verschoben -->
```

Erledigte Blöcke werden später mit `✅` statt `☐` markiert, verschobene mit `↷` und neuem Datum.

### PDF (IMMER)

Jeder Lernplan wird **grundsätzlich immer auch als PDF** erzeugt und ausgegeben — nicht fragen.
Vorlage `.claude/skills/lernplan/vorlage.html` nach
`Klasse-NN/<Fach>/Lernplan/JJJJ-MM-TT_<pruefung-kurz>.html` kopieren, ausfüllen (Querformat,
Kästchen zum Abhaken auf Papier) und mit dem Lernzettel-Skript umwandeln:

```bash
.claude/skills/lernzettel/scripts/lernzettel-pdf.sh "Klasse-NN/<Fach>/Lernplan/JJJJ-MM-TT_pruefung.html"
```

Ziel: der ganze Plan auf **einer Seite** (bei langen Plänen höchstens zwei).

**PDF ausgeben:** Das PDF der Person direkt bereitstellen — steht ein Werkzeug zum Senden von
Dateien an die Person zur Verfügung (z. B. in der App), das PDF damit schicken; sonst den Pfad
nennen und sagen, dass es nach dem Push auch im Repository liegt.

**Bei `FEHLER`** (kein Konverter): Erlaubt die Umgebung Installationen, einmal WeasyPrint
nachinstallieren (`pip install --user weasyprint`) und das Skript erneut ausführen. Klappt es
trotzdem nicht: ehrlich sagen, dass das PDF noch fehlt (nie behaupten, es gäbe eines), die HTML-Datei
ist fertig. Im Sitzungsprotokoll unter **„Weiter mit"** „PDF nachholen" vermerken — die nächste
Sitzung erzeugt es als Erstes.

### Verlinken und pushen

- Fach-README: unter *Anstehende Termine* den Plan verlinken, z. B.
  `- 2026-12-12: Schulaufgabe (Bruchrechnung, Prozentrechnung, Geometrie) — [Lernplan](Lernplan/2026-12-12_schulaufgabe-2.md)`
- Speichern:

```bash
.claude/skills/lernen/scripts/sync.sh "<Fach>: Lernplan bis <Prüfung> (<Datum>) erstellt"
```

---

## In späteren Sitzungen: Plan verfolgen

`lernen` prüft beim Laden des Fachordners, ob es in `Lernplan/` einen Plan mit Prüfungsdatum
**heute oder in der Zukunft** gibt. Wenn ja:

1. **Was ist heute dran?** Die Blöcke von heute nennen und als Vorschlag für Thema und Lernmodus
   anbieten („Laut Plan heute: Bruchrechnung üben, Buch S. 55 Nr. 3–5 — wollen wir damit starten?").
2. **Rückstand?** Offene `☐`-Blöcke vergangener Tage kurz nennen und fragen, ob sie nachgeholt
   oder gestrichen werden.
3. Am Ende der Sitzung erledigte Blöcke auf `✅` setzen und unter *Fortschritt* eine Zeile ergänzen.
4. **Neu planen**, wenn mehr als ein Block im Rückstand ist, sich die verfügbare Zeit ändert oder
   ein Thema sich als schwerer/leichter herausstellt (Lernstandsanalyse in `lernen`; häufige
   Verwechslungen zweier Themen → mehr gemischte Blöcke mit genau diesen beiden): Schritt 5–6 nur für die **restlichen Tage**
   wiederholen, bereits Erledigtes bleibt stehen. Die Datei wird aktualisiert (nicht neu angelegt).
6. **PDF immer aktuell halten:** Nach jeder Änderung am Plan (Neuplanung, Abhaken, Verschieben)
   HTML aktualisieren und das PDF neu erzeugen — spätestens am Ende der Sitzung — und das neue PDF
   ausgeben.
5. Nach der Prüfung bleibt der Plan unverändert als Archiv liegen.

---

## Grenzen und Regeln

- Themen und Übungsaufgaben gibt die Person vor — keine Themen hinzuerfinden. Vorschläge aus der
  Fach-README sind nur Vorschläge.
- Die Schwierigkeitseinschätzung der Person zählt, auch wenn die Notizen etwas anderes sagen.
- Keine Lernzeit einplanen, die die Person nicht angegeben hat. Nicht zu mehr Zeit drängen —
  höchstens einmal sachlich darauf hinweisen, wenn die Zeit knapp ist.
- Ab dem zweiten Termin eines Themas verschachtelt üben (Interleaving), nicht geblockt.
- Der Tag vor der Prüfung ist immer nur Wiederholung; am Prüfungstag selbst wird nichts eingeplant.
- Probeschulaufgabe immer 45 Minuten (Regel des Skillsets), Korrektur ohne Note.
- Bestehende Lernpläne ergänzen/aktualisieren, nicht überschreiben oder löschen.
- Jeder Lernplan wird immer als PDF erzeugt und ausgegeben; das PDF wird bei jeder Änderung neu erzeugt.
