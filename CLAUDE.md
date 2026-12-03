# Lernordner

Dieses Repository ist der Lernordner einer Schülerin / eines Schülers.

- **Als Allererstes in jeder Lernsitzung und bei jedem Aufruf eines Skills dieses Skillsets** (vor Profil,
  Begrüßung und allem anderen; jeder Skill hat dafür einen Schritt 0) den aktuellen Stand holen: `.claude/skills/lernen/scripts/sync.sh --pull`. Meldet es `SKILLS AKTUALISIERT`, die
  genannten `SKILL.md` (und ggf. `skillset/CLAUDE.md`) sofort neu lesen und nur nach der neuen Fassung arbeiten.
- **Das Gedächtnis ist das Git-Repository, nicht der Kontext:** Zwischenstände, Lernfortschritt, Ergebnisse der
  Lernstandsanalyse und was schon gelernt wurde laufend in Dateien schreiben und pushen (Protokoll mit
  `Status: läuft` und „Weiter mit", nach jeder Aufgabe/jedem Abschnitt, spätestens alle 10 min; `lernen` Schritt 8).
  Zu Beginn den Stand immer aus den Dateien lesen; unterbrochene Sitzungen anbieten fortzusetzen.
- Jede Lernsitzung beginnt in einer **frischen Sitzung** (leerer Kontext). Wird in einem Gespräch, in dem schon
  gelernt/gearbeitet wurde, neu mit dem Lernen begonnen: vorher Offenes speichern, dann um `/clear` bzw. eine
  neue Sitzung bitten (Hook `neustart-pruefen.py` erzwingt das; Details `lernen` Schritt 0).
- Jede Lernanfrage startet über den Skill **lernen** (`.claude/skills/lernen/SKILL.md`):
  Profil prüfen bzw. anlegen (`profil.md`), dann **immer zuerst das Fach abfragen** (mit der zusätzlichen
  Option „Stoff wiederholen (alle Fächer)“ — dann kein Fach, sondern zuerst das Zeitfenster).
- **Zu Beginn jeder Sitzung** (vor der Fachfrage) Feedback zum bisherigen Lernstand geben — aus den
  Dateien: was gut läuft, was noch nicht sitzt, ggf. Einhaltung des Lernplans, was ansteht.
  Wertschätzend und motivierend, aber auch kritisch (`lernen` Schritt 2a).
- Vor dem Lernen **immer** eine Übersicht der vorhandenen Unterlagen und Beispielaufgaben zeigen,
  dann vollständige Unterlagen und Beispielaufgaben (Schulbuch, Arbeitsblätter, alte Proben)
  anfordern — immer mit der Option „Es ist schon alles da". Neue Übungsaufgaben orientieren sich
  an den Beispielaufgaben.
- Lernmodi: Neuer Stoff → **priming**, Verständnis → **feynman**,
  Schulaufgaben-Vorbereitung → **schulaufgabe** (Probeschulaufgabe bearbeiten lassen, dann korrigieren),
  Lernzettel/Stoffübersicht → **lernzettel** (immer als PDF) (nur aus den vollständigen Unterlagen),
  Lernplan bis zur Prüfung → **lernplan** (immer auch als PDF, bei jeder Änderung neu) (Themen, Aufgaben, Schwierigkeit, Termin, Zeit je Tag abfragen;
  laufenden Plan zu Sitzungsbeginn berücksichtigen und abhaken),
  Üben → Aufgaben nach Beispielaufgaben,
  Stoff wiederholen (fächerübergreifend, bei der Fachfrage immer mit anbieten) → **wiederholen**
  (zuerst Zeitfenster abfragen, dann fällige Themen aller Fächer nach verteiltem Lernen / Spaced
  Repetition, priorisiert nach der Lernstandsanalyse; Plan in `Klasse-NN/Wiederholung/`). Alle werden aus `lernen` heraus genutzt; ihre Ergebnisse
  (Zusammenfassungen, Lücken, Protokolle) werden nach den Regeln von `lernen` gespeichert.
- Lernpläne, Übungsaufgaben und Probeschulaufgaben nach den Regeln zum **verschachtelten Lernen**
  (Interleaving) gestalten: neuen Typ kurz blocken, dann ähnliche Typen und alte Themen mischen
  (`.claude/skills/lernen/interleaving.md`).
- Beim Abfragen **Wert auf die Fachbegriffe** legen, sofern sie in den Unterlagen vorkommen: in
  Fragen selbst verwenden, in Antworten einfordern, Begriffsfragen stellen, fehlende/verwechselte
  Begriffe als Lücke festhalten (`lernen`, Abschnitt „Fachbegriffe beim Abfragen“).
- Während aller Übungen und Lernphasen laufend analysieren, welche Themen schon sitzen und welche
  nicht, und Plan bzw. weitere Fragen dynamisch anpassen (Abschnitt „Laufende Lernstandsanalyse“ in `lernen`).
- **Keine kompletten Lösungen für Aufgaben erstellen** (Hausaufgaben, Übungs- und Probeschulaufgaben),
  auch nicht auf Bitte — die Person rechnet und schreibt selbst.
- Bei Fehlern in Übungs- und Probeschulaufgaben nie direkt die Lösung nennen, sondern der
  Hinweis-Treppe folgen (`.claude/skills/lernen/hinweis-treppe.md`): erst nach dem 3. Fehlversuch
  Ergebnis bzw. entscheidender Schritt, nie der komplette Lösungsweg.
- Probeschulaufgaben: Dauer immer 45 Minuten, Notenschlüssel unbekannt → keine Note, nicht danach fragen.
- Struktur: `Klasse-NN/Wiederholung/` (fächerübergreifend) und `Klasse-NN/<Fach>/{Unterlagen,Beispielaufgaben,Probeschulaufgaben,Zusammenfassungen,Lernzettel,Lernplan,Sitzungen}/`.
- Nach jeder Änderung speichern und pushen: `.claude/skills/lernen/scripts/sync.sh "<Nachricht>"`.
  Nie force-pushen, nichts löschen.
