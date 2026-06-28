# 编译说明（build/）

本目录用于存放编译输出与构建脚本占位。

## Markdown 路线（Word 模板）

1. 使用 `thesis_main.md` 作为总稿
2. Pandoc 转 Word（需按学校模板调整）：

```bash
pandoc thesis_main.md abstract_cn.md -o build/thesis_draft.docx
```

## LaTeX / Overleaf 路线

1. 使用 `overleaf/main.tex` 或上传 `thesis_overleaf_pack.zip`
2. Compiler：**XeLaTeX**
3. 参考文献：`references/thesis_refs.bib`（与 `overleaf/refs.bib` 待同步）

## TikZ 基础图（第 1、2 章）

```bash
cd assets/figures/ch01 && xelatex fig1_1_lora_auth_scenario.tex
cd assets/figures/ch02 && xelatex fig2_1_lora_css_chirp.tex
cd assets/figures/ch02 && xelatex fig2_2_closed_vs_openset.tex
```

生成 PDF 后复制至 `overleaf/figures/ch01/`、`ch02/` 或在正文 `\input` TikZ 源文件。

## 输出文件（不提交 git）

- `build/thesis_draft.pdf`
- `build/thesis_draft.docx`
- `*.aux`, `*.log`
