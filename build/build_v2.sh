#!/usr/bin/env bash
# 全文编译 + 质量检查 → build/thesis_expanded_v2.pdf
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TEX="$ROOT/overleaf"
OUT="$ROOT/build"
mkdir -p "$OUT"

echo "=== 1. Bib key audit ==="
python3 "$ROOT/scripts/check_bib_keys.py" || exit 1

echo "=== 2. Placeholder audit ==="
BAD=0
for pat in "源文件：assets" "待编译为" "见图2-"; do
  if grep -R "$pat" -n "$TEX/chapters" "$TEX/appendix.tex" 2>/dev/null; then
    BAD=1
  fi
done
if [[ "$BAD" -ne 0 ]]; then
  echo "ERROR: placeholder text still in source" >&2
  exit 1
fi
echo "No placeholder patterns found."

echo "=== 3. Compile ==="
cd "$TEX"
if command -v latexmk >/dev/null 2>&1; then
  latexmk -C -outdir="$OUT" main.tex 2>/dev/null || true
  latexmk -xelatex -interaction=nonstopmode -outdir="$OUT" main.tex
elif command -v xelatex >/dev/null 2>&1; then
  rm -f "$OUT"/*.aux "$OUT"/*.bbl "$OUT"/*.blg "$OUT"/*.log 2>/dev/null || true
  xelatex -interaction=nonstopmode -output-directory="$OUT" main.tex
  bibtex "$OUT/main" || bibtex main
  xelatex -interaction=nonstopmode -output-directory="$OUT" main.tex
  xelatex -interaction=nonstopmode -output-directory="$OUT" main.tex
else
  echo "ERROR: install texlive-xetex (see docs/LOCAL_BUILD.md)" >&2
  exit 1
fi

PDF="$OUT/main.pdf"
if [[ ! -f "$PDF" ]]; then
  echo "ERROR: PDF not generated" >&2
  exit 1
fi
cp "$PDF" "$OUT/thesis_expanded_v2.pdf"

echo "=== 4. Log checks ==="
LOG="$OUT/main.log"
grep -i "Citation.*undefined" "$LOG" && { echo "ERROR: undefined citations"; exit 1; } || true
grep -i "There were undefined citations" "$LOG" && { echo "ERROR: undefined citations"; exit 1; } || true
if [[ ! -f "$OUT/main.bbl" ]]; then
  echo "ERROR: main.bbl not generated — run bibtex" >&2
  exit 1
fi
BBL_LINES=$(grep -c '^\\bibitem' "$OUT/main.bbl" || echo 0)
echo "Bibliography entries in .bbl: $BBL_LINES"

if command -v pdftotext >/dev/null 2>&1; then
  TXT=$(pdftotext "$PDF" - 2>/dev/null || true)
  if echo "$TXT" | grep -q '\[?\]'; then
    echo "WARNING: PDF still contains [?] — bibtex may not have run"
  else
    echo "PDF: no [?] found in text extract"
  fi
  if echo "$TXT" | grep -qE '源文件|待编译为'; then
    echo "ERROR: placeholder in PDF text" >&2
    exit 1
  fi
fi

if command -v pdfinfo >/dev/null 2>&1; then
  pdfinfo "$PDF" | grep Pages
fi

echo "=== OK: $OUT/thesis_expanded_v2.pdf ==="
