---
name: wiederholen
description: Use when a student wants to review material they have already learned, across all subjects ("wiederholen", "Stoff wiederholen", "Wiederholung", "was muss ich wiederholen", "alles nochmal abfragen", "Abfrage") — asks for the available time window first, then selects due topics from all subjects of the current class according to spaced repetition (expanding intervals, Leitner boxes) prioritised by the results of the ongoing learning-progress analysis (open gaps, shaky topics, confusions, upcoming exams), quizzes them with active recall in the style of the example tasks, updates the cross-subject review schedule and the subject READMEs, and commits and pushes. Usually called from the lernen skill.
version: 1.2.0
tags: [wiederholen, spaced-repetition, verteiltes-lernen, abfrage, faecheruebergreifend, schule]
triggers:
  - "Wiederholen"
  - "Stoff wiederholen"
  - "Wiederholung"
  - "Frag mich ab"
language: de
---

# Wiederholen-Skill — Verteiltes Lernen über alle Fächer

> **Schritt 0 — IMMER zuerst: aktuellen Stand holen.** Bevor dieser Skill irgendetwas anderes tut:
> `.claude/skills/lernen/scripts/sync.sh --pull` ausführen — außer es lief in dieser Lernsitzung
> gerade erst (z. B. Aufruf aus `lernen`, dort Schritt 0). Meldet es `SKILLS AKTUALISIERT`, **diese
> `SKILL.md` sofort neu lesen** (und die übrigen genannten, die gebraucht werden, ggf.
> `skillset/CLAUDE.md`) und nur nach der neuen Fassung weiterarbeiten. Details: `lernen`, Schritt 0.
> Zwischenstände **laufend** speichern und pushen (Protokoll mit `Status: läuft` und „Weiter mit",
> nach jeder Aufgabe bzw. jedem Abschnitt) — Regeln: `lernen`, Schritt 8, *Zwischenstände*.
> Fortschritt nie nur im Kontext behalten.

**Ziel:** In einem vorgegebenen Zeitfenster genau den Stoff abfragen, der **jetzt fällig** ist —
fächerübergreifend, nach den Regeln des verteilten Lernens (Spaced Repetition) und vor allem
gesteuert durch die **Ergebnisse der Lernstandsanalyse**: Was nicht sitzt, kommt bald wieder;
was sicher sitzt, rückt in immer größere Abstände.

**Wird normalerweise aus `lernen` aufgerufen** (Lernmodus „Stoff wiederholen"). In diesem Modus
wird **kein Fach** abgefragt — `lernen` Schritte 3–6 entfallen. Bei direktem Aufruf vorher
`lernen` Schritte 0–2 durchlaufen (Stand holen, Profil, Schuljahr).

Es gelten wie überall: **Hinweis-Treppe** (`.claude/skills/lernen/hinweis-treppe.md`),
**keine kompletten Lösungen**, **laufende Lernstandsanalyse** (`lernen`), **Interleaving**
(`.claude/skills/lernen/interleaving.md`). Diese Dateien vor dem Start lesen.

**Ton:** Locker, zügig, ermutigend — eher Quiz als Prüfung. Erfolge sichtbar machen
(„Das sitzt jetzt seit drei Wiederholungen — kommt erst in zwei Wochen wieder.").

---

## Was die Forschung sagt (kurz)

- **Verteilt statt gebündelt:** Stoff wird besser behalten, wenn er mehrmals mit wachsenden
  Abständen wiederholt wird, statt am Stück (Ebbinghaus; Cepeda et al. 2006, Metaanalyse mit
  über 300 Experimenten).
- **Abrufen statt Nachlesen:** Aktives Erinnern („Was weißt du noch über …?") wirkt viel stärker
  als erneutes Lesen (Testing-Effekt, Roediger & Karpicke 2006). Deshalb wird **abgefragt**,
  nicht vorgelesen.
- **Abstände an den Erfolg koppeln:** Richtig erinnert → nächster Abstand länger; vergessen →
  wieder kurz (Leitner-System). Wiederholen kurz vor dem Vergessen bringt am meisten.
- **Abstand und Prüfungstermin:** Der beste Abstand hängt davon ab, wie lange etwas behalten werden
  soll — grob 10–20 % der Zeit bis zum Prüfungstermin (Cepeda et al. 2008). Steht eine Prüfung an,
  werden die Abstände für deren Stoff verkürzt.

---

## Ablauf

```
① Zeitfenster abfragen
        ↓
② Wiederholungsplan laden (oder aus den Fach-READMEs aufbauen)
        ↓
③ Fällige Themen auswählen — priorisiert nach Lernstandsanalyse
        ↓
④ Kurz zeigen, was drankommt → los
        ↓
⑤ Abfragen (aktives Erinnern, gemischt), laufend analysieren und anpassen
        ↓
⑥ Neue Abstände festlegen, Plan + Fach-READMEs aktualisieren, Protokoll → commit + push
```

---

## Schritt 1 — Zeitfenster abfragen (IMMER zuerst)

> „Wie viel Zeit hast du jetzt zum Wiederholen?"
> - **10 Minuten** · **20 Minuten** · **30 Minuten** · **45 Minuten** · Freitext

Das Zeitfenster ist verbindlich: Die Auswahl in Schritt 3 wird so bemessen, dass sie hineinpasst,
und gegen Ende wird rechtzeitig abgeschlossen (letzte 2–3 Minuten für Rückmeldung und Ausblick).
Richtwert: **3–5 Minuten je Thema** (2–4 Abruffragen bzw. kurze Aufgaben), bei Klasse 5–6 und bei
Themen mit offener Lücke eher 5 Minuten.

Optional, nur wenn es sich anbietet (nicht jedes Mal fragen): „Soll ich ein Fach weglassen oder
eins bevorzugen?" — z. B. wenn morgen eine Prüfung ist.

---

## Schritt 2 — Wiederholungsplan laden

Der Plan liegt fächerübergreifend im aktuellen Klassenordner: `Klasse-NN/Wiederholung/wiederholungsplan.md`
(Ordner bei Bedarf anlegen). Beim Klassenwechsel beginnt im neuen Klassenordner ein neuer Plan; der
alte bleibt als Archiv unverändert.

### Aufbau

```markdown
# Wiederholungsplan — Klasse 7 (2026/27)

Abstände nach Stufe: 1 → 1 Tag · 2 → 3 Tage · 3 → 7 Tage · 4 → 14 Tage · 5 → 30 Tage · 6 → 60 Tage

| Fach | Thema | Stand | Stufe | Zuletzt | Fällig | Hinweise aus der Lernstandsanalyse |
|---|---|---|---|---|---|---|
| Mathematik | Bruchrechnung: Kürzen | 🟡 | 2 | 2026-11-27 | 2026-11-30 | große Zahlen; verwechselt mit Erweitern |
| Mathematik | Bruchrechnung: Erweitern | 🟢 | 3 | 2026-11-27 | 2026-12-04 | verwechselt mit Kürzen |
| Englisch | Simple Past: unregelmäßige Verben | 🟡 | 1 | 2026-11-28 | 2026-11-29 | go/went, see/saw unsicher |
| Biologie | Aufbau der Zelle | 🟢 | 4 | 2026-11-20 | 2026-12-04 | — |

## Verlauf
<!-- je Wiederholungssitzung eine Zeile: Datum, Dauer, Anzahl Themen, Link zum Protokoll -->
```

- **Thema** so fein wie die Themen/Teilthemen der Fach-README bzw. so, wie die Lernstandsanalyse
  Lücken benannt hat (eine Lücke kann ein eigenes Teilthema sein).
- Nur Stoff, der **schon gelernt** wurde (mindestens einmal behandelt) und zu dem es
  **Unterlagen** gibt. Stoff mit Stand 🔴 neu, der noch nie behandelt wurde, gehört nicht hinein
  (dafür ist Modus *Neuer Stoff* da).
- Gilt für das **aktuelle Schuljahr**. Alte Klassenordner bleiben unverändert; Grundlagen aus
  früheren Klassen nur aufnehmen, wenn die Lernstandsanalyse zeigt, dass sie für aktuellen Stoff
  fehlen (Notiz in der Hinweis-Spalte, z. B. „Grundlage aus Klasse 6").

### Plan existiert nicht (oder ein Fach fehlt darin) → aufbauen

Alle `Klasse-NN/<Fach>/README.md` des aktuellen Schuljahres lesen, dazu die letzten
Sitzungsprotokolle und Korrekturen/Verbesserungen von Probeschulaufgaben. Jedes Thema mit Startstufe
nach der Lernstandsanalyse eintragen:

| Befund | Startstufe |
|---|---|
| Offene Lücke · in der Verbesserung erst mit Stufe 3 der Hinweis-Treppe gelöst · „sitzt nicht" | 1 |
| 🟡 in Arbeit · „wackelt" · richtig erst nach Hinweisen | 2 |
| 🟢 sitzt | 3 |
| 🟢 sitzt und in mehreren Sitzungen sicher beim 1. Versuch | 4 |

**Fällig** = Zuletzt geübt + Abstand der Stufe; ist das Datum schon vorbei, ist das Thema heute fällig.
Den aufgebauten Plan speichern (`sync.sh "Wiederholungsplan angelegt"`) und in `Klasse-NN/README.md`
verlinken.

### Plan existiert → abgleichen

Vor der Auswahl prüfen, ob seit der letzten Wiederholung **neue Erkenntnisse** in den Fach-READMEs
oder Sitzungsprotokollen stehen (neue Lücken, neue Themen, Stand geändert, neue Verwechslungen).
Diese einarbeiten — die neuere Erkenntnis gewinnt (siehe Regeln in Schritt 6).

---

## Schritt 3 — Fällige Themen auswählen

Kandidaten: alle Themen mit **Fällig ≤ heute**. Reihenfolge der Priorität:

1. **Prüfung bald** — Thema gehört zum Stoff einer Prüfung in den nächsten 7 Tagen
   (Fach-README *Anstehende Termine*, laufender Lernplan).
2. **Offene Lücke / Stufe 1** — laut Lernstandsanalyse sitzt es nicht.
3. **Verwechslungspaare** — ist ein Teil des Paares fällig, den anderen mitnehmen (auch wenn er
   noch nicht fällig ist), damit gezielt unterschieden wird.
4. **Am längsten überfällig** (Tage seit Fällig).
5. **Niedrigere Stufe** vor höherer.

So viele Themen nehmen, wie ins Zeitfenster passen. Ist **mehr fällig, als Zeit ist**: Rest bleibt
fällig und kommt beim nächsten Mal zuerst — kurz sagen („3 Themen schieben wir auf morgen.").
Ist **weniger fällig, als Zeit ist**: mit den Themen auffüllen, deren Fälligkeit am nächsten liegt,
bevorzugt mit Hinweisen aus der Lernstandsanalyse (keine sicheren Stufe-5/6-Themen vorziehen).
Ist **gar nichts fällig**: das ehrlich sagen und anbieten, die nächstfälligen Themen vorzuziehen
oder in einem Fach mit `lernen` weiterzumachen.

**Prüfung bald:** Für Themen einer Prüfung in den nächsten 14 Tagen höchstens einen Abstand von
etwa einem Fünftel der Resttage verwenden (mindestens 1 Tag), damit sie vor der Prüfung noch
mindestens einmal drankommen. Gibt es einen laufenden Lernplan, nicht doppeln: Themen, die laut
Plan heute ohnehin dran sind, hier nur kurz abrufen.

---

## Schritt 4 — Kurz zeigen, was drankommt

Eine knappe Liste, keine lange Erklärung:

> „In 20 Minuten schaffen wir 5 Themen:
> Mathe — Kürzen und Erweitern (die zwei verwechselst du gern), Englisch — unregelmäßige Verben,
> Bio — Zelle, Deutsch — Kommasetzung bei Nebensätzen. Los geht's!"

---

## Schritt 5 — Abfragen

### Vorbereitung je Thema

Kurz (still) in den Unterlagen, Zusammenfassungen und Beispielaufgaben des Themas nachlesen, was
genau dazugehört und in welchem Stil gefragt wird. Gefragt wird **nur Stoff aus den Unterlagen**,
Aufgaben im **Stil der Beispielaufgaben**. Die Hinweise aus der Lernstandsanalyse bestimmen, **was**
abgefragt wird: bekannte Lücken und Verwechslungen gezielt, Sicheres nur stichprobenartig.
Dabei auch die **Fachbegriffe** des Themas aus den Unterlagen notieren — sie werden mit abgefragt
(Regeln: `lernen`, Abschnitt „Fachbegriffe beim Abfragen").

### Fragen

Je Thema 2–4 Fragen/kurze Aufgaben, vom freien Erinnern zum Konkreten:

1. **Freier Abruf:** „Was weißt du noch über *Aufbau der Zelle*?" — die Person sagt alles, was ihr
   einfällt, ohne Unterlagen. Danach nicht alles korrigieren, sondern Fehlendes über Fragen holen.
2. **Gezielte Abruffrage** zu dem, was fehlte oder als Lücke bekannt ist.
3. **Kurze Anwendungsaufgabe** im Stil der Beispielaufgaben (bei Rechen-/Grammatik-/Übungsstoff).

Regeln:
- **Nie vorher den Stoff zeigen oder zusammenfassen** — erst abrufen lassen, dann rückmelden.
- **Gemischt** nach `interleaving.md`: Fächer abwechseln, innerhalb eines Fachs verwandte Themen
  nebeneinander, Verwechslungspaare direkt hintereinander ohne Typ-Überschrift. Ausnahme:
  Vokabeln/Fakten einfach verteilt abfragen.
- Bei Fehlern **Hinweis-Treppe**; **keine kompletten Lösungen**. Im Wiederholen-Modus die Treppe
  zügig gehen — bei reinem Faktenwissen (Vokabel, Jahreszahl, Begriff) nach dem 2. Fehlversuch die
  Antwort nennen und mit Verweis auf die Stelle in den Unterlagen erklären; das Thema kommt dann
  in derselben Sitzung am Ende noch einmal kurz dran.
- **Fachbegriffe einfordern:** Antworten mit den Begriffen aus den Unterlagen erwarten; inhaltlich
  richtig, aber ohne Fachwort → nachfragen „Wie heißt das Fachwort dafür?"; je Thema mindestens eine
  Begriffsfrage (Begriff ↔ Bedeutung).
- Nach jeder Antwort kurze Rückmeldung (richtig / was fehlt), dann weiter — keine langen Vorträge.

### Laufende Lernstandsanalyse — hier besonders wichtig

Für **jedes** Thema wird mitgeschrieben, wie der Abruf lief. Daraus ergibt sich sofort die
Bewertung, die Abfrage passt sich **während der Sitzung** an:

| Ergebnis beim Abruf | Bewertung | Sofort in der Sitzung |
|---|---|---|
| Frei und vollständig erinnert, Aufgabe beim 1. Versuch richtig | **sitzt** | nach 1–2 Fragen weiter, Rest der Fragen sparen |
| Teilweise erinnert / richtig erst nach Hinweis 1 | **wackelt** | eine weitere Frage zum Fehlenden |
| Kaum erinnert / Hinweis 2 oder Stufe 3 nötig / Methode verwechselt | **sitzt nicht** | kurz an den Unterlagen klären lassen (Person liest die Stelle selbst), am Ende der Sitzung erneut abrufen |

Zusätzlich beobachten:
- **Muster über Themen hinweg** (z. B. dieselbe Grundlage fehlt in zwei Themen, Rechenfehler
  durchgängig) → als eigene Lücke notieren und als eigenes Thema in den Plan aufnehmen.
- **Verwechslungen** → Paar im Plan in der Hinweis-Spalte bei beiden Themen vermerken.
- **Zeit:** Läuft ein Thema länger, weil es nicht sitzt, lieber ein sicheres Thema später streichen
  (bleibt fällig) als die Lücke liegen lassen.
- Zeigt sich ein größeres Verständnisproblem, das sich nicht in 5 Minuten klären lässt: nicht im
  Wiederholen-Modus „nachlernen", sondern notieren und für das Fach eine eigene Sitzung
  (*Verständnis* oder *Üben*) vorschlagen.

Am Ende des Zeitfensters (letzte 2–3 Minuten): Themen, die „sitzt nicht" waren, noch einmal ganz
kurz abrufen, dann Rückmeldung:

> „Super — Zelle und Erweitern sitzen richtig gut, die kommen erst in 1–2 Wochen wieder.
> Beim Kürzen mit großen Zahlen hakt es noch, das fragen wir morgen nochmal ab."

---

## Schritt 6 — Abstände und Ablage aktualisieren

**Laufend, nicht erst am Ende:** Protokoll zu Beginn mit `**Status:** läuft` anlegen; nach **jedem
abgefragten Thema** dessen Zeile im Protokoll und im Wiederholungsplan (Stufe, Fällig, Hinweise)
sofort aktualisieren und pushen (`sync.sh "Wiederholung: Zwischenstand"`). Bricht die Sitzung ab,
sind die schon abgefragten Themen damit korrekt eingeplant, der Rest bleibt fällig.

### Neue Stufe je Thema

| Bewertung in dieser Sitzung | Neue Stufe |
|---|---|
| **sitzt** | Stufe + 1 (höchstens 6) |
| **wackelt** | Stufe bleibt (ist sie 1: auf 2) |
| **sitzt nicht** | zurück auf Stufe 1 |

Zusätzliche Regeln aus der Lernstandsanalyse:
- Thema hat noch eine **offene Lücke** in der Fach-README → höchstens Stufe 2.
- Teil eines **Verwechslungspaars**, das heute wieder verwechselt wurde → beide höchstens Stufe 2.
- **Prüfung** im Fach steht an → Abstand begrenzen (siehe Schritt 3).
- Erkenntnisse aus anderen Sitzungen nach der letzten Wiederholung (z. B. im Üben-Modus wieder
  Fehler) gehen vor: Thema dann wie „sitzt nicht" bzw. „wackelt" behandeln.

**Fällig** = heute + Abstand der neuen Stufe. **Zuletzt** = heute. Hinweis-Spalte aktualisieren
(erledigte Hinweise streichen, neue ergänzen).

### Fach-READMEs

Für jedes abgefragte Fach in `Klasse-NN/<Fach>/README.md`:
- Themenstand anpassen (Stufe 1 → 🟡, ab Stufe 3 sicher beim 1. Versuch → 🟢), *Zuletzt geübt* setzen.
- Neue Lücken unter **Offene Lücken** mit Datum ergänzen; geschlossene als erledigt markieren.

### Protokoll

Datei `Klasse-NN/Wiederholung/Sitzungen/JJJJ-MM-TT_wiederholung.md` (bei mehreren am Tag `_2`, `_3`):

```markdown
# 2026-11-28 — Wiederholung (20 min)

**Status:** läuft · **Zeitfenster:** 20 min · **Beginn:** 16:00

| Fach | Thema | Ergebnis | Stufe alt → neu | Nächste Wiederholung |
|---|---|---|---|---|
| Mathematik | Kürzen | sitzt nicht (große Zahlen) | 2 → 1 | 2026-11-29 |
| Biologie | Aufbau der Zelle | sitzt | 4 → 5 | 2026-12-28 |

## Erkenntnisse
- Verwechselt Kürzen/Erweitern nicht mehr, aber Teiler großer Zahlen fehlen → neues Thema „Teilbarkeitsregeln"

## Verschoben
- Deutsch: Kommasetzung (war fällig, keine Zeit mehr)
```

Unter *Verlauf* im Wiederholungsplan eine Zeile ergänzen, dann speichern:

```bash
.claude/skills/lernen/scripts/sync.sh "Wiederholung JJJJ-MM-TT: <N> Themen"
```

Zum Abschluss verabschieden und erinnern: „Wenn du das nächste Mal lernst, starte bitte eine neue
Sitzung (oder tipp `/clear`)." (siehe `lernen` Schritt 0, *Frische Sitzung*)

---

## Grenzen und Regeln

- **Immer zuerst das Zeitfenster** abfragen und einhalten; kein Fach abfragen.
- Nur Stoff, der schon gelernt wurde und in den Unterlagen steht — nichts Neues einführen.
- Abrufen vor Rückmelden; nie den Stoff vorab zusammenfassen.
- Auswahl und Abstände immer nach Fälligkeit **und** den Ergebnissen der Lernstandsanalyse.
- Hinweis-Treppe und „keine kompletten Lösungen" gelten auch hier.
- Wiederholungsplan ergänzen und aktualisieren, nie neu anlegen, wenn einer existiert; nichts löschen.
  Pläne alter Klassenordner nicht verändern.
