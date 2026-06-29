# Overleaf 编译说明（质量修复版）

## 必设项（Menu）

| 设置 | 值 |
|------|-----|
| **Compiler** | **XeLaTeX** |
| **Main document** | **main.tex** |
| **TeX Live** | Latest |

## 参考文献 `[?]` 修复说明

正文出现 `[?]` 是因为 **BibTeX 未执行** 或参考文献在附录之后未输出。

当前 `main.tex` 已：
- 将 `\bibliography{refs}` 移至**附录之前**
- 使用 `\bibliographystyle{unsrtnat}` + `natbib`
- `refs.bib` 含 111 条，与正文 cite key 一致（`python3 scripts/check_bib_keys.py` → missing 0）

**首次上传或改 bib 后请：**

1. Menu → **Recompile from scratch**
2. 确认 Logs 中有 `bibtex main` 且无 `undefined citations`
3. PDF 末尾应出现「参考文献」章节

若仍 `[?]`：检查 Project 根目录是否有 `refs.bib`，且与 `main.tex` 同级目录结构正确。

## 图片占位框

图 2-1、2-2 已改为 **TikZ 内嵌**（`figures/ch02/*_tikz.tex`），不再依赖外部 PDF，不会出现「见图 / 待编译」占位文字。

## 表格

表 2-1 使用 `tabularx` + `makecell` + `threeparttable`，列宽自适应 `\textwidth`。

## 页码

封面 `\pagenumbering{gobble}`；摘要从罗马数字 I 起；正文从阿拉伯数字 1 起。已取消封面后多余空白页。

## 本地完整编译

```bash
cd /path/to/lora-rffi-thesis
chmod +x build/build_v2.sh
./build/build_v2.sh
# 输出 build/thesis_expanded_v2.pdf
```
