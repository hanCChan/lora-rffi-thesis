#!/usr/bin/env bash
# 编译扩写版硕士论文 PDF
# 需要：XeLaTeX + BibTeX（推荐 Overleaf，Compiler 选 XeLaTeX）
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OUT="$ROOT/build"
TEX="$ROOT/overleaf"
mkdir -p "$OUT"

if command -v xelatex >/dev/null 2>&1; then
  cd "$TEX"
  xelatex -interaction=nonstopmode -output-directory="$OUT" main.tex
  bibtex "$OUT/main" || bibtex main
  xelatex -interaction=nonstopmode -output-directory="$OUT" main.tex
  xelatex -interaction=nonstopmode -output-directory="$OUT" main.tex
  cp "$OUT/main.pdf" "$OUT/thesis_expanded_v1.pdf"
  echo "Built: $OUT/thesis_expanded_v1.pdf"
elif [[ -x "$ROOT/build/tectonic" ]]; then
  cd "$TEX"
  "$ROOT/build/tectonic" -X compile main.tex --outdir "$OUT" || {
    echo "Tectonic failed (network/fonts). Use Overleaf." >&2
    exit 1
  }
  cp "$OUT/main.pdf" "$OUT/thesis_expanded_v1.pdf"
else
  echo "Install texlive-xetex or upload overleaf/ to Overleaf." >&2
  exit 1
fi

# 页数统计
if command -v pdfinfo >/dev/null 2>&1; then
  pdfinfo "$OUT/thesis_expanded_v1.pdf" | grep Pages
fi
