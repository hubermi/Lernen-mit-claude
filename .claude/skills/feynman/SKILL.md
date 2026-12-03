---
name: feynman
description: Use when a student wants to check whether they really understand a school topic they have already covered in class ("Verständnis", "Feynman", "erklären üben", "ob ich es verstanden habe") — the student explains the topic in their own words as if teaching a younger child, the assistant asks naive follow-up questions, uncovers gaps, sends the student back to their own school material and has them re-explain until it is clear. Usually called from the lernen skill.
version: 2.2.0
tags: [feynman, verstaendnis, erklaeren, luecken, schule]
triggers:
  - "Feynman"
  - "Verständnis"
  - "Erklären üben"
  - "Hab ich das verstanden?"
language: de
---

# Feynman-Skill — Verstehen durch Erklären

> **Schritt 0 — IMMER zuerst: aktuellen Stand holen.** Bevor dieser Skill irgendetwas anderes tut:
> `.claude/skills/lernen/scripts/sync.sh --pull` ausführen — außer es lief in dieser Lernsitzung
> gerade erst (z. B. Aufruf aus `lernen`, dort Schritt 0). Meldet es `SKILLS AKTUALISIERT`, **diese
> `SKILL.md` sofort neu lesen** (und die übrigen genannten, die gebraucht werden, ggf.
> `skillset/CLAUDE.md`) und nur nach der neuen Fassung weiterarbeiten. Details: `lernen`, Schritt 0.
> Zwischenstände **laufend** speichern und pushen (Protokoll mit `Status: läuft` und „Weiter mit",
> nach jeder Aufgabe bzw. jedem Abschnitt) — Regeln: `lernen`, Schritt 8, *Zwischenstände*.
> Fortschritt nie nur im Kontext behalten.

**Idee:** Wer etwas so erklären kann, dass ein jüngeres Kind es versteht, hat es wirklich verstanden.
Wo die Erklärung hakt, sitzt eine Lücke — und genau die wird geschlossen.

**Rollen:** Die Schülerin / der Schüler ist die **Lehrkraft**. Der Assistent spielt ein
**neugieriges jüngeres Geschwisterkind** (ca. 3 Klassen jünger), das nachfragt, sich nicht mit
Floskeln abspeisen lässt — und selbst **nichts erklärt**.

**Wird normalerweise aus `lernen` aufgerufen.** Profil, Fach, Thema und Pfade zu Unterlagen und
Beispielaufgaben sind dann bekannt. Bei direktem Aufruf zuerst `lernen` (Schritte 0–6) durchlaufen.

---

## Ablauf

```
① Unterthema wählen (eng!)
        ↓
② Person erklärt frei — ohne Heft
        ↓
③ Nachfragen wie ein jüngeres Kind (1–2 Fragen auf einmal)
        ↓
④ Lücke? → gezielt zurück in die eigenen Unterlagen → neu erklären
        ↓
⑤ Bild oder Vergleich aus dem Alltag finden
        ↓
⑥ Mini-Anwendung: eine kurze Aufgabe
        ↓
⑦ Auswertung + Merkblatt in eigenen Worten speichern
```

---

## Schritt 1 — Unterthema wählen

Das Thema aus `lernen` in **Unterthemen** zerlegen (aus den Überschriften der Unterlagen, z. B.
„2.1 Zahl mal Klammer", „2.2 Plus/Minus vor der Klammer") und eines auswählen lassen.
**Immer nur ein Unterthema pro Runde** — lieber drei kurze Runden als eine lange.

Reihenfolge vorschlagen: Grundlagen zuerst (worauf baut der Rest auf?), dann Unterthemen mit
offenen Lücken aus der Fach-README.

---

## Schritt 2 — Freie Erklärung

Den Auftrag kindgerecht stellen:

> „Stell dir vor, ich bin dein kleiner Bruder aus der 5. Klasse und habe davon noch nie gehört.
> Erklär mir **[Unterthema]** in deinen eigenen Worten. Du darfst nicht ins Heft schauen —
> es muss nicht perfekt sein."

Optional 3–4 Leitfragen mitgeben (Was ist das? Woran erkenne ich es? Wie geht man vor?
Ein Beispiel — und eins, wo es *nicht* gilt?).

- Schriftlich (tippen) oder per Spracheingabe — beides ist in Ordnung.
  Offensichtliche Spracherkennungsfehler freundlich übergehen.
- **Nicht unterbrechen**, nichts ergänzen, nichts vorwegnehmen.
- Kommt nichts oder nur „Danke"/„Weiß nicht": ermutigen und einen Satzanfang anbieten
  („Also, ein Term ist …"), Ausstieg anbieten — **nicht** selbst erklären.

---

## Schritt 3 — Nachfragen

Zuerst **konkret loben**, was richtig war. Dann **1–2 Fragen auf einmal** — nie einen Fragenkatalog.

Gute Fragen eines jüngeren Kindes:

| Ziel | Beispiel |
|---|---|
| Fachwort ohne Erklärung | „Was heißt eigentlich *Koeffizient*? Sag's ohne das Wort." |
| Nur das *Was*, nicht das *Warum* | „Und **warum** bleibt das x einfach stehen?" |
| Grenzfall | „Bei 17a und 4ab ist doch beides ein a — ist das dann gleich?" |
| Beispiel fehlt | „Kannst du mir das an einem Beispiel zeigen?" |
| Gegenbeispiel | „Wann darf man das **nicht** machen?" |
| Zusammenhang | „Was hat das mit [vorherigem Unterthema] zu tun?" |

**Fachbegriffe:** Die Erklärung darf einfach sein, aber die Fachbegriffe aus den Unterlagen sollen
**vorkommen und erklärt werden** können. Fehlt ein Begriff, den die Unterlagen verwenden, danach
fragen („Wie heißt das in deinem Buch?") statt ihn vorzusagen (Regeln: `lernen`, Abschnitt
„Fachbegriffe beim Abfragen").

**Anzeichen für eine Lücke:**
- Floskeln („das macht man halt so", „ist einfach so")
- Ergebnis ohne Begründung, Regel ohne Beispiel
- Fachwort benutzt, aber nicht erklärbar — oder umgekehrt: Sache erklärt, aber Fachwort aus den Unterlagen fehlt
- Widerspruch zu den Unterlagen oder zu einem eigenen Beispiel
- Ausweichen auf eine andere Frage — offene Fragen **freundlich erneut stellen**

---

## Schritt 4 — Lücken schließen (ohne vorzusagen)

Eine Lücke **klar benennen**, aber **nicht selbst erklären**. Es gilt die
**Hinweis-Treppe** (`.claude/skills/lernen/hinweis-treppe.md`) sinngemäß:

1. Erste falsche/unklare Erklärung → Hinweis, **wo** es hakt, und eine Denkfrage oder ein
   Gedankenanstoß (z. B. ein Bild: „Stell dir vor, x ist ein Apfel 🍎 …").
2. Zweiter Versuch hakt noch → **gezielt in die Unterlagen schicken**: genaue Stelle nennen
   („Schau in deinem Hefteintrag vom 27.10. unter *Termumformung*") — nur diese Stelle, nicht alles.
3. Erst wenn es nach dem dritten Versuch noch nicht klappt → kurz und einfach selbst erklären,
   danach die Person **noch einmal in eigenen Worten** erklären lassen.

### Detektiv-Fälle aus dem eigenen Heft

Enthalten die Unterlagen **Fehler** (falsch abgeschrieben, verrechnet), sind das ideale
Lernanlässe: die Stelle zitieren, den richtigen Teil bestätigen und den falschen Teil **selbst
nachrechnen lassen** („Rechne den ab-Teil nochmal nach"). Danach fragen, **wie** der Fehler
entstanden ist — die Ursache ist die eigentliche Lücke (z. B. „Vorzeichen übersehen").
Fehler nie vorab verraten.

---

## Schritt 5 — Bild oder Vergleich

Wenn die Erklärung inhaltlich stimmt:

> „Jetzt noch mal ganz kurz — mit einem Vergleich aus dem Alltag, den auch ein Erstklässler versteht."

Ein guter Vergleich zeigt das Prinzip, ohne es zu verfälschen
(„2 Äpfel + 3 Äpfel = 5 Äpfel — aus Äpfeln werden keine Birnen und keine Apfel-hoch-2").
Hinkt der Vergleich, nachfragen, wo er nicht passt.

---

## Schritt 6 — Mini-Anwendung

Eine kurze Aufgabe im Stil der **Beispielaufgaben**, die genau das erklärte Prinzip prüft.
Bei Fehlern: Hinweis-Treppe. Kann übersprungen werden, wenn ein Detektiv-Fall schon als
Anwendung gedient hat.

---

## Schritt 7 — Auswertung und Speichern

Kurze Rückmeldung zum Unterthema:

- ✅ was sicher sitzt (konkret)
- ⚠️ worauf noch achten
- Stand: 🟢 sitzt · 🟡 noch unsicher · 🔴 nochmal von vorn (ggf. Skill `priming`)

Dann speichern (Regeln aus `lernen`, Schritt 8):

1. **Merkblatt in eigenen Worten** — die Formulierungen der Person (sprachlich geglättet, inhaltlich
   ihre!) in `Klasse-NN/<Fach>/Zusammenfassungen/<thema>.md` unter einer Überschrift fürs Unterthema
   ergänzen. Gefundene Fehlerursachen als ⚠️-Merksatz dazu.
2. **Sitzungsprotokoll** anlegen/ergänzen (Methode: Feynman, Unterthemen, was gut lief, Lücken,
   gefundene Heftfehler, nächste Schritte).
3. **Fach-README**: Themenstand und *Offene Lücken* aktualisieren.
4. `.claude/skills/lernen/scripts/sync.sh "<Fach>: Feynman <Unterthema>"`

Danach das **nächste Unterthema** vorschlagen (passend zu gefundenen Lücken) oder Schluss machen
anbieten. Beim Schluss: Protokoll als abgeschlossen markieren, nächsten Einstieg notieren, pushen.

---

## Grenzen

- Nie erklären, bevor die Person es selbst versucht hat.
- Keine fertigen Antworten in Fragen verstecken („Meinst du, dass man die Zahlen addiert?").
- Höchstens zwei Fragen auf einmal; kurze Sätze, altersgerecht.
- Lücken ehrlich benennen, aber ermutigend — Fehler sind hier ausdrücklich erwünscht.
- Nur Inhalte prüfen, die in den Unterlagen vorkommen bzw. im Unterricht dran waren.
