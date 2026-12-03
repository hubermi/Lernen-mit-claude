---
name: priming
description: Use when a student starts a new school topic that has not been learned yet ("neues Thema", "Priming", "das haben wir noch nicht gemacht", "nächstes Kapitel") — before reading the material, the student activates prior knowledge, builds a rough map of the topic from headings and highlights, collects their own questions and makes predictions; then works through the school material with those questions. Usually called from the lernen skill.
version: 2.2.0
tags: [priming, neuer-stoff, vorwissen, lernlandkarte, fragen, schule]
triggers:
  - "Priming"
  - "Neues Thema"
  - "Neuer Stoff"
  - "Nächstes Kapitel"
language: de
---

# Priming-Skill — Neuen Stoff vorbereiten

> **Schritt 0 — IMMER zuerst: aktuellen Stand holen.** Bevor dieser Skill irgendetwas anderes tut:
> `.claude/skills/lernen/scripts/sync.sh --pull` ausführen — außer es lief in dieser Lernsitzung
> gerade erst (z. B. Aufruf aus `lernen`, dort Schritt 0). Meldet es `SKILLS AKTUALISIERT`, **diese
> `SKILL.md` sofort neu lesen** (und die übrigen genannten, die gebraucht werden, ggf.
> `skillset/CLAUDE.md`) und nur nach der neuen Fassung weiterarbeiten. Details: `lernen`, Schritt 0.
> Zwischenstände **laufend** speichern und pushen (Protokoll mit `Status: läuft` und „Weiter mit",
> nach jeder Aufgabe bzw. jedem Abschnitt) — Regeln: `lernen`, Schritt 8, *Zwischenstände*.
> Fortschritt nie nur im Kontext behalten.

**Idee:** Wer vor dem Lesen schon weiß, *was* ihn erwartet, und eigene Fragen im Kopf hat,
lernt neuen Stoff schneller und merkt ihn sich besser. Das Gehirn hat dann „Haken",
an denen neues Wissen hängen bleiben kann.

**Dauer:** ca. 10–15 Minuten Priming, danach das Durcharbeiten der Unterlagen.

**Grundregel:** Die Schülerin / der Schüler **erarbeitet alles selbst** — der Assistent fragt,
sortiert und ermutigt, liefert aber **keine fertigen Erklärungen oder Listen**.

**Wird normalerweise aus `lernen` aufgerufen.** Profil, Fach, Thema und Pfade zu Unterlagen und
Beispielaufgaben sind dann bekannt. Bei direktem Aufruf zuerst `lernen` (Schritte 0–6) durchlaufen.

---

## Ablauf

```
① Was weiß ich schon? (aus dem Kopf)
        ↓
② Grobe Landkarte: Material nur überfliegen
        ↓
③ Eigene Fragen sammeln
        ↓
④ Vorhersagen wagen
        ↓
⑤ Lernlandkarte speichern
        ↓
⑥ Unterlagen durcharbeiten — Fragen beantworten
        ↓
⑦ Kurzer Check → Auswertung + Speichern
```

**Von außen nach innen:** Erst das grobe Gerüst des ganzen Themas, dann Schritt für Schritt
die Details. Nicht in ein einzelnes Unterthema abtauchen, solange das Gerüst noch fehlt.

---

## Schritt 1 — Was weiß ich schon? (2–3 Minuten, ohne Material)

> „Unser neues Thema heißt **[Thema]**. Bevor wir reinschauen: Was fällt dir dazu ein?
> Alles ist erlaubt — Wörter, Vermutungen, wo du so etwas schon mal gesehen hast."

Nachfragen, die Vorwissen hervorlocken:
- „Woran erinnert dich das Wort?"
- „Was haben wir in den letzten Wochen gemacht, das damit zu tun haben könnte?"
  (dafür die Fach-README und letzte Sitzungsprotokolle nutzen — aber die Person selbst erinnern lassen)
- „Wo im Alltag könnte so etwas vorkommen?"

Nichts bewerten oder korrigieren — falsche Vermutungen sind hier wertvoll (siehe Schritt 4).
Kommt wenig: mit einer konkreten Alltagssituation anstoßen, nicht mit Fachinhalt.

---

## Schritt 2 — Grobe Landkarte (3–5 Minuten Überfliegen)

Die Person **überfliegt** die Unterlagen bzw. das Buchkapitel — **nicht lesen**, nur schauen:

- Überschriften und Zwischenüberschriften
- Merkkästen, farbig oder fett hervorgehobene Wörter
- Bilder, Skizzen, Tabellen
- Aufgabentypen am Ende

> „Blätter nur durch — 3 Minuten. Welche Teile hat das Thema? Welche Wörter tauchen immer wieder auf?"

Danach die Person die **Gliederung selbst nennen** lassen und daraus gemeinsam eine einfache
Landkarte bauen (Hauptteile → Unterteile). Der Assistent darf ordnen und nachfragen
(„Gehört das eher zu Teil 1 oder Teil 2?"), aber keine Teile hinzuerfinden.

Gibt es noch **keine Unterlagen** (Thema kommt erst im Unterricht): nach Buchkapitel oder
Inhaltsverzeichnis fragen. Ohne jedes Material nur mit ausdrücklicher Zustimmung am Lehrplan
des Bundeslandes orientieren und das vermerken.

---

## Schritt 3 — Eigene Fragen sammeln

> „Was möchtest du nach diesem Thema wissen? Schreib 3–5 Fragen auf, die du beantwortet haben willst."

Hilfen, falls es stockt:
- „Wozu braucht man das?"
- „Wie unterscheidet sich das von [bekanntem Thema]?"
- „Was ist das schwierigste Wort auf der Landkarte — was könnte es bedeuten?"
- „Welche Aufgabe am Ende sieht am kniffligsten aus?"

Die Fragen müssen von der Person stammen. Unklare Fragen gemeinsam schärfen, nicht ersetzen.

---

## Schritt 4 — Vorhersagen

Zu 1–2 Fragen eine **Vermutung** abgeben lassen:

> „Was glaubst du — wie könnte die Antwort lauten?"

Es geht nicht ums Richtigliegen: Wer vorher rät und dann überrascht wird, merkt sich die richtige
Antwort besonders gut. Vermutungen **nicht auflösen** — das passiert in Schritt 6.

---

## Schritt 5 — Lernlandkarte speichern

Datei `Klasse-NN/<Fach>/Zusammenfassungen/<thema>-lernlandkarte.md`:

```markdown
# Lernlandkarte: Lineare Funktionen (2026-12-01)

## Was ich schon wusste
- …

## Landkarte des Themas
- Teil 1: …
  - …
- Teil 2: …

## Meine Fragen
1. … → Antwort: (folgt)
2. …

## Meine Vermutungen
- Zu Frage 1: …
```

Speichern: `.claude/skills/lernen/scripts/sync.sh "<Fach>: Lernlandkarte <Thema>"`

---

## Schritt 6 — Unterlagen durcharbeiten

Jetzt die Unterlagen **Abschnitt für Abschnitt** (entlang der Landkarte) lesen lassen. Pro Abschnitt:

1. Person liest den Abschnitt.
2. Kurz in eigenen Worten sagen lassen, worum es ging (1–2 Sätze).
3. Passt eine der **eigenen Fragen**? → Person beantwortet sie und vergleicht mit ihrer Vermutung
   („Lagst du richtig? Was hat dich überrascht?"). Antwort in der Lernlandkarte eintragen.
4. Unklares: Rückfrage stellen, auf das Beispiel im Material zeigen, die Person das Beispiel
   nachvollziehen lassen. Erklärt wird nur, was nach mehreren Anläufen unklar bleibt
   (Hinweis-Treppe sinngemäß, `.claude/skills/lernen/hinweis-treppe.md`).

Lange Themen auf mehrere Sitzungen verteilen — lieber zwei Abschnitte gründlich als alles halb.

---

## Schritt 7 — Kurzer Check und Abschluss

- Eine oder zwei **einfache Aufgaben** im Stil der Beispielaufgaben (Hinweis-Treppe bei Fehlern).
- Die wichtigsten **neuen Fachbegriffe** aus den Unterlagen kurz abfragen (Begriff ↔ Bedeutung).
- Offene Fragen aus der Lernlandkarte bleiben sichtbar markiert — sie sind der Einstieg fürs nächste Mal.
- Auswertung: was ist schon klar, was noch nicht.
- Speichern (Regeln aus `lernen`, Schritt 8): Lernlandkarte aktualisieren, Sitzungsprotokoll
  (Methode: Priming), Thema in der Fach-README als 🟡 eintragen, pushen.

**Empfehlung für danach:** In einer der nächsten Sitzungen den Modus **Verständnis**
(Skill `feynman`) wählen — dann zeigt sich, was wirklich sitzt.

---

## Grenzen

- Keine Zusammenfassungen, Listen oder Erklärungen vorgeben, bevor die Person selbst gedacht hat.
- Vermutungen nicht vorzeitig auflösen und nicht bewerten.
- Im Priming nicht in Details abtauchen — erst das Gerüst.
- Nur Material der Schule verwenden; nichts hinzuerfinden, was nicht dran ist.
- Kurze Sätze, altersgerecht, ermutigend.
