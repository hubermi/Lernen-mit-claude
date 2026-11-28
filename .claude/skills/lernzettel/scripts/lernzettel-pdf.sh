#!/usr/bin/env bash
# Wandelt einen Lernzettel (HTML) in ein druckfertiges A4-PDF um.
# Aufruf: lernzettel-pdf.sh <lernzettel.html> [ausgabe.pdf]
#         Ohne Ausgabe-Pfad entsteht das PDF neben der HTML-Datei (gleicher Name, .pdf).
# Nutzt Chrome / Chromium / Edge im Headless-Modus (Linux, macOS, Windows/Git-Bash),
# sonst ersatzweise WeasyPrint oder wkhtmltopdf.
# Meldet OK, HINWEIS oder FEHLER – wie sync.sh.
set -uo pipefail

IN="${1:-}"
[[ -n "$IN" && -f "$IN" ]] || { echo "FEHLER: HTML-Datei fehlt oder existiert nicht: '${IN}'"; exit 1; }
OUT="${2:-${IN%.*}.pdf}"

find_browser() {
  local c
  for c in google-chrome google-chrome-stable chromium chromium-browser microsoft-edge msedge chrome; do
    command -v "$c" >/dev/null 2>&1 && { command -v "$c"; return 0; }
  done
  for c in \
    "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" \
    "/Applications/Chromium.app/Contents/MacOS/Chromium" \
    "/Applications/Microsoft Edge.app/Contents/MacOS/Microsoft Edge" \
    "/c/Program Files/Google/Chrome/Application/chrome.exe" \
    "/c/Program Files (x86)/Google/Chrome/Application/chrome.exe" \
    "/c/Program Files (x86)/Microsoft/Edge/Application/msedge.exe" \
    "/c/Program Files/Microsoft/Edge/Application/msedge.exe" \
    "$HOME"/.cache/ms-playwright/chromium-*/chrome-linux*/chrome \
    "$HOME"/.cache/ms-playwright/chromium_headless_shell-*/chrome-linux*/headless_shell; do
    [[ -x "$c" ]] && { echo "$c"; return 0; }
  done
  return 1
}

BROWSER="$(find_browser)" || BROWSER=""

# Absolute Pfade (Chrome braucht eine file://-URL, Bilder werden relativ zur HTML-Datei geladen)
abs() { (cd "$(dirname "$1")" && printf '%s/%s' "$(pwd -W 2>/dev/null || pwd)" "$(basename "$1")"); }
IN_ABS="$(abs "$IN")"
mkdir -p "$(dirname "$OUT")"
OUT_ABS="$(abs "$OUT")"

PROFILE="$(mktemp -d 2>/dev/null || mktemp -d -t lernzettel)"
trap 'rm -rf "$PROFILE"' EXIT

rm -f "$OUT"
if [[ -n "$BROWSER" ]]; then
"$BROWSER" --headless=new --disable-gpu --no-sandbox --no-first-run --no-default-browser-check \
  --user-data-dir="$PROFILE" --allow-file-access-from-files \
  --no-pdf-header-footer --print-to-pdf-no-header \
  --virtual-time-budget=5000 \
  --print-to-pdf="$OUT_ABS" "file://$IN_ABS" >/dev/null 2>&1
fi

# Ersatz, wenn kein Browser da ist oder er kein PDF erzeugt hat
if [[ ! -s "$OUT" ]]; then
  if command -v weasyprint >/dev/null 2>&1; then
    weasyprint "$IN_ABS" "$OUT_ABS" >/dev/null 2>&1
  elif python3 -c "import weasyprint" >/dev/null 2>&1; then
    python3 -m weasyprint "$IN_ABS" "$OUT_ABS" >/dev/null 2>&1
  fi
fi
if [[ ! -s "$OUT" ]] && command -v wkhtmltopdf >/dev/null 2>&1; then
  wkhtmltopdf --quiet --enable-local-file-access --print-media-type -s A4 "$IN_ABS" "$OUT_ABS" >/dev/null 2>&1
fi

if [[ -s "$OUT" ]]; then
  if command -v pdfinfo >/dev/null 2>&1; then
    PAGES="$(pdfinfo "$OUT" 2>/dev/null | awk '/^Pages:/{print $2}')"
  else
    PAGES="$(grep -a -o '/Count [0-9]*' "$OUT" 2>/dev/null | awk '{print $2}' | sort -n | tail -1)"
  fi
  echo "OK: PDF erstellt: $OUT (${PAGES:-?} Seite(n))"
else
  echo "FEHLER: PDF konnte nicht erstellt werden (kein Chrome/Chromium/Edge, WeasyPrint oder wkhtmltopdf nutzbar). Die HTML-Datei ist fertig: $IN"
  exit 1
fi
