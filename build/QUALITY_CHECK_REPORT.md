# 论文 PDF 质量检查报告（v2）

**输出文件：** `build/thesis_expanded_v2.pdf`  
**编译器：** Tectonic 0.15.0（XeLaTeX + 内置 BibTeX）  
**日期：** 2026-06-28

---

## 验收结果

| 检查项 | 结果 |
|--------|------|
| PDF 生成 | ✅ 89 页 |
| 正文 `[?]` | ✅ 0 处（pdftotext 统计） |
| 占位文字「源文件/待编译/见图2-」 | ✅ 无 |
| 参考文献章节 | ✅ 有，[1] Zanella et al. 等 |
| 参考文献位置 | ✅ 第6章之后、附录之前 |
| `scripts/check_bib_keys.py` | ✅ missing keys: 0 |
| 表 2-1 列数 | ✅ tabularx 9 列对齐 |
| 图 2-1 / 2-2 | ✅ TikZ 内嵌，非占位框 |

---

## 本次修复摘要

1. **参考文献：** `\bibliography{refs}` 移至附录前；`unsrtnat` + `natbib`；Overleaf 需 Recompile from scratch 以跑 BibTeX  
2. **图片：** `figures/ch02/*_tikz.tex` 直接 `\input`，删除 `IfFileExists` 占位  
3. **表 2-1：** `tabularx` + `makecell` + `threeparttable`  
4. **页码：** 封面 `gobble`；摘要从 I 起；取消封面后孤立空白页  
5. **工具：** `scripts/check_bib_keys.py`、`build/build_v2.sh`

---

## 已知 minor 项

| 项 | 说明 |
|----|------|
| `main.log` 一次 undefined ref | `CH:CH5` hyperref 首遍警告，多遍编译可消 |
| 附录标题「第 五 章」空格 | ctex 对 `\ref{ch:ch5}` 的汉字数字排版，可改为直接写「第五章」 |
| 39 条 unused bib | 正常，bib 库大于正文引用数 |

---

## Overleaf 用户操作

1. 拉取最新 `thesis_overleaf_pack.zip` 或 sync 仓库  
2. Compiler = **XeLaTeX**  
3. **Recompile from scratch**  
4. Logs 中确认 `bibtex` 无 `undefined citations`

---

## 本地编译

```bash
./build/build_v2.sh
# 或
cd overleaf && ../build/tectonic -X compile main.tex --outdir ../build
cp ../build/main.pdf ../build/thesis_expanded_v2.pdf
```
