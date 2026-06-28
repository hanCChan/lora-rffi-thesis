# 本地编译硕士论文 PDF

仓库路径：`/data1/hcc/lora-rffi-thesis`  
LaTeX 工程：`overleaf/`  
输出：`build/thesis_expanded_v1.pdf`

---

## 方式 A：TeX Live + XeLaTeX（推荐，最稳）

### 1. 安装（Ubuntu / Debian，需 sudo）

```bash
sudo apt-get update
sudo apt-get install -y \
  texlive-xetex \
  texlive-lang-chinese \
  texlive-latex-extra \
  texlive-fonts-recommended \
  texlive-bibtex-extra \
  biber \
  latexmk
```

完整版（体积大，约 5 GB，缺包更少）：

```bash
sudo apt-get install -y texlive-full
```

### 2. 一键编译

```bash
cd /data1/hcc/lora-rffi-thesis
./build/compile_thesis.sh
```

或手动（与脚本等价）：

```bash
cd /data1/hcc/lora-rffi-thesis/overleaf
OUT=../build
mkdir -p "$OUT"

xelatex -interaction=nonstopmode -output-directory="$OUT" main.tex
bibtex "$OUT/main"
xelatex -interaction=nonstopmode -output-directory="$OUT" main.tex
xelatex -interaction=nonstopmode -output-directory="$OUT" main.tex

cp "$OUT/main.pdf" "$OUT/thesis_expanded_v1.pdf"
pdfinfo "$OUT/thesis_expanded_v1.pdf" | grep Pages
```

**说明：** 必须跑 **bibtex** 再跑两遍 **xelatex**，参考文献才会出现。

### 3. 用 latexmk（自动多遍）

```bash
cd /data1/hcc/lora-rffi-thesis/overleaf
latexmk -xelatex -interaction=nonstopmode -outdir=../build main.tex
cp ../build/main.pdf ../build/thesis_expanded_v1.pdf
```

---

## 方式 B：Tectonic（单文件、自动拉包，需网络）

仓库已放置 musl 版（若存在）：

```bash
/data1/hcc/lora-rffi-thesis/build/tectonic --version
```

编译（首次会从网络下载 TeX 资源，需稳定网络）：

```bash
cd /data1/hcc/lora-rffi-thesis/overleaf
../build/tectonic -X compile main.tex --keep-logs --outdir ../build
cp ../build/main.pdf ../build/thesis_expanded_v1.pdf
```

若报 `UnicodeData.txt not found`：重试或换网络；或改用方式 A。

自行下载 Tectonic（glibc 较老机器用 musl）：

```bash
curl -fsSL -o /tmp/t.tar.gz \
  "https://github.com/tectonic-typesetting/tectonic/releases/download/tectonic%400.15.0/tectonic-0.15.0-x86_64-unknown-linux-musl.tar.gz"
tar -xzf /tmp/t.tar.gz -C /data1/hcc/lora-rffi-thesis/build/
```

---

## 排错阶段：只编译某一章（更快）

编辑 `overleaf/main.tex`，在 `\begin{document}` **之前**加：

```latex
\includeonly{chapters/chapter02}
```

或临时注释其它章：

```latex
% \input{chapters/chapter01}
\input{chapters/chapter02}
% \input{chapters/chapter03}
...
```

跳过图片（加快排错）：

```latex
\usepackage[draft]{graphicx}
```

修完所有章后改回 `\usepackage{graphicx}` 并去掉 `\includeonly`。

---

## 方式 C：Overleaf 免费版超时时的策略

1. 本地用方式 A 生成完整 PDF（无时间上限）
2. 或 Overleaf：Auto Compile Off、`[draft]{graphicx}`、先 `\includeonly` 单章排错
3. 全文仍超时 → 升级 Overleaf 或只用本地编译

---

## 已修复的 LaTeX 错误

- `chapter02.tex` 表 2-1：`tabular` 列数已与 9 列表头对齐（此前 8 列导致 `Extra alignment tab`）

---

## 输出文件

| 文件 | 说明 |
|------|------|
| `build/thesis_expanded_v1.pdf` | 最终 PDF |
| `build/main.log` | 错误日志 |
| `build/main.bbl` | 参考文献列表（bibtex 生成） |

编译失败时查看：

```bash
grep -i "^!" /data1/hcc/lora-rffi-thesis/build/main.log | head -20
```
