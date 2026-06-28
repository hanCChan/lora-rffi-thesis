#!/usr/bin/env bash
# 仅编译指定章节（排错用）
# 用法: ./build/compile_chapter.sh 02
set -euo pipefail
CH="${1:-02}"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OUT="$ROOT/build"
TEX="$ROOT/overleaf"
mkdir -p "$OUT"

if ! command -v xelatex >/dev/null 2>&1; then
  echo "请先安装: sudo apt-get install texlive-xetex texlive-lang-chinese texlive-latex-extra texlive-bibtex-extra" >&2
  exit 1
fi

cd "$TEX"
export TEXINPUTS=".:$ROOT/overleaf//:$ROOT/assets//:"

# 生成临时 main
TMP="$OUT/main_ch${CH}.tex"
cat > "$TMP" << EOF
\\documentclass[12pt,a4paper,openany,fontset=fandol]{ctexbook}
\\usepackage{geometry}
\\geometry{left=3.0cm,right=2.5cm,top=2.5cm,bottom=2.5cm}
\\usepackage{amsmath,amssymb,amsfonts}
\\usepackage[draft]{graphicx}
\\usepackage{booktabs,multirow,array,setspace,caption,subcaption}
\\usepackage[numbers,sort&compress]{natbib}
\\usepackage[hidelinks]{hyperref}
\\usepackage{cleveref}
\\onehalfspacing
\\setlength{\\parindent}{2em}
\\graphicspath{{../assets/figures/ch01/}{../assets/figures/ch02/}{figures/ch3/}{figures/ch4/}{figures/ch5/}}
\\begin{document}
\\input{chapters/chapter${CH}}
\\end{document}
EOF

xelatex -interaction=nonstopmode -output-directory="$OUT" "$TMP"
echo "OK: $OUT/main_ch${CH}.pdf"
