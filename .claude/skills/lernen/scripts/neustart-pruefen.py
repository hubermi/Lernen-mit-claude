#!/usr/bin/env python3
"""UserPromptSubmit-Hook: Lernstart nur in einer frischen Sitzung.

Startet jemand eine Lernsitzung ("Ich will lernen", "Lernen starten", "Stoff wiederholen" ...)
in einer Sitzung, in der schon gearbeitet wurde, wird die Eingabe blockiert und die Person
gebeten, zuerst /clear zu tippen oder eine neue Sitzung zu starten. So beginnt jede Lernsitzung
mit leerem Kontext.

Fehlertolerant: Bei jedem Problem (kein Transcript, kaputtes JSON ...) wird NICHT blockiert.
"""
import json
import re
import sys

# Kurze Eingaben, die eine neue Lernsitzung beginnen.
START = re.compile(
    r"^\W*(hallo\W+|hi\W+|hey\W+)?"
    r"(ich\s+(will|möchte|moechte|muss)\s+(jetzt\s+|heute\s+)?(lernen|üben|ueben|wiederholen|stoff\s+wiederholen)"
    r"|lass\s+uns\s+(lernen|üben|ueben|wiederholen)"
    r"|lernen(\s+starten)?"
    r"|lernsitzung(\s+starten)?"
    r"|stoff\s+wiederholen\s+starten"
    r"|los\s+geht'?s\s+mit\s+lernen)"
    r"\W*$",
    re.IGNORECASE,
)
MAX_LEN = 80

MESSAGE = (
    "Bevor wir neu mit dem Lernen anfangen: Bitte starte eine frische Sitzung, "
    "damit nichts von vorher durcheinanderkommt. Dein Lernstand bleibt gespeichert!\n\n"
    "So geht's: Tippe /clear und schreib danach nochmal „Ich will lernen“ — "
    "oder starte in der App eine neue Sitzung."
)


def text_of(content):
    if isinstance(content, str):
        return content
    if isinstance(content, list):
        parts = []
        for block in content:
            if isinstance(block, dict):
                if block.get("type") == "tool_result":
                    return None  # keine echte Eingabe
                if block.get("type") == "text":
                    parts.append(block.get("text", ""))
        return "\n".join(parts)
    return None


def earlier_prompts(path, current):
    """Zählt echte Benutzereingaben im Transcript, die nicht die aktuelle sind."""
    count = 0
    with open(path, encoding="utf-8") as fh:
        for line in fh:
            try:
                entry = json.loads(line)
            except ValueError:
                continue
            if entry.get("type") != "user" or entry.get("isMeta"):
                continue
            msg = entry.get("message") or {}
            if msg.get("role", "user") != "user":
                continue
            text = text_of(msg.get("content"))
            if not text or not text.strip():
                continue
            t = text.strip()
            # Slash-Befehle, deren Ausgaben und System-Einschübe zählen nicht.
            if t.startswith("<") or t.startswith("/"):
                continue
            if t == current:
                continue
            count += 1
    return count


def main():
    try:
        data = json.load(sys.stdin)
    except ValueError:
        return 0
    prompt = (data.get("prompt") or "").strip()
    if not prompt or len(prompt) > MAX_LEN or not START.match(prompt):
        return 0
    path = data.get("transcript_path")
    if not path:
        return 0
    try:
        if earlier_prompts(path, prompt) == 0:
            return 0
    except OSError:
        return 0
    json.dump(
        {
            "decision": "block",
            "reason": MESSAGE,
            "hookSpecificOutput": {
                "hookEventName": "UserPromptSubmit",
                "suppressOriginalPrompt": True,
            },
        },
        sys.stdout,
        ensure_ascii=False,
    )
    return 0


if __name__ == "__main__":
    try:
        sys.exit(main())
    except Exception:  # niemals wegen eines Fehlers im Hook blockieren
        sys.exit(0)
