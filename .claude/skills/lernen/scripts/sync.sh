#!/usr/bin/env bash
# Speichert alle Änderungen im Lern-Repository und pusht sie.
# Aufruf: sync.sh "Commit-Nachricht"     -> add, commit, pull --rebase, push
#         sync.sh --pull                 -> nur aktuellen Stand holen (Sitzungsstart)
set -uo pipefail

ROOT="$(git rev-parse --show-toplevel 2>/dev/null)" || { echo "FEHLER: Kein Git-Repository."; exit 1; }
cd "$ROOT"

has_remote() { git remote get-url origin >/dev/null 2>&1; }

update_skills() {
  # Skills als Git-Submodul eingebunden? Dann neueste Fassung holen und melden, was sich geändert hat.
  [[ -f .gitmodules ]] || { echo "HINWEIS: Skills nicht als Submodul eingebunden – keine automatische Aktualisierung."; return; }
  local sub before after changed
  sub="$(git config -f .gitmodules --get-regexp '^submodule\..*\.path$' | awk 'NR==1{print $2}')"
  before="$(git -C "$sub" rev-parse HEAD 2>/dev/null || echo none)"
  if ! git submodule update --init --remote --quiet; then
    echo "WARNUNG: Skills konnten nicht aktualisiert werden – nutze lokale Fassung."
    return
  fi
  after="$(git -C "$sub" rev-parse HEAD 2>/dev/null || echo none)"
  if [[ "$before" == "$after" ]]; then
    echo "OK: Skills sind aktuell (${after:0:7})."
  else
    changed="$(git -C "$sub" diff --name-only "$before" "$after" 2>/dev/null \
      | sed -n 's#^\.claude/skills/\([^/]*\)/.*#\1#p; s#^CLAUDE\.md$#CLAUDE.md#p' | sort -u | tr '\n' ' ')"
    echo "SKILLS AKTUALISIERT: ${before:0:7} -> ${after:0:7}. Geändert: ${changed:-(unbekannt)}"
    echo "→ Vor dem Weitermachen die geänderten SKILL.md (und ggf. $sub/CLAUDE.md) neu lesen und nach der neuen Fassung arbeiten."
  fi
}

if [[ "${1:-}" == "--pull" ]]; then
  if has_remote; then
    git pull --rebase --autostash --quiet && echo "OK: Stand aktualisiert." \
      || echo "WARNUNG: Pull fehlgeschlagen – arbeite mit lokalem Stand weiter."
  else
    echo "HINWEIS: Kein Remote 'origin' konfiguriert."
  fi
  update_skills
  exit 0
fi

MSG="${1:-Lernstand aktualisieren}"

git add -A
if git diff --cached --quiet; then
  echo "OK: Keine Änderungen zu speichern."
else
  git commit --quiet -m "$MSG" && echo "OK: Commit erstellt: $MSG" || { echo "FEHLER: Commit fehlgeschlagen."; exit 1; }
fi

if ! has_remote; then
  echo "HINWEIS: Kein Remote 'origin' – nur lokal gespeichert."
  exit 0
fi

git pull --rebase --autostash --quiet || { echo "FEHLER: Pull/Rebase fehlgeschlagen – bitte manuell prüfen (git status)."; exit 1; }
git push --quiet && echo "OK: Gepusht nach $(git remote get-url origin)." \
  || { echo "FEHLER: Push fehlgeschlagen – Änderungen sind lokal committet."; exit 1; }
