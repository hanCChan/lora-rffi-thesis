# 硕士论文扩写报告（THESIS_EXPANSION_REPORT）

**版本：** expanded v1  
**基线：** commit `22052c4`（约 25 页骨架 PDF，参考文献空）  
**扩写 commit：** 见本次 push  
**本地 PDF 编译：** 未成功（无系统 xelatex；tectonic 网络超时）→ **请在 Overleaf 用 XeLaTeX 编译**

---

## 内容规模（扩写后）

| 指标 | 骨架版 | 扩写 v1 |
|------|--------|---------|
| LaTeX 正文+附录行数 | ~400 | **~1984** |
| `\cite{}` 次数 | 0 | **~204** |
| BibTeX 条目 | 44（未引用） | **111** |
| 章 tex 文件 | 6×~50 行 | 6×127–463 行 + appendix 168 行 |

### 各章 LaTeX 行数（估算页数）

| 章 | 行数 | 预估页数（排版后） |
|----|------|-------------------|
| 前置（封面+摘要+目录） | — | 8–10 |
| 第 1 章 | 151 | 9–11 |
| 第 2 章 | 309 | 12–15 |
| 第 3 章 | 463 | 14–16 |
| 第 4 章 | 351 | 14–16 |
| 第 5 章 | 415 | 14–16 |
| 第 6 章 | 127 | 4–6 |
| 附录 | 168 | 5–8 |
| 参考文献（111 条） | — | 4–6 |
| **合计** | — | **约 80–88** |

*预估基于行数、公式与图表数量；以 Overleaf 编译 PDF 为准。*

---

## 图表统计

| 类型 | 数量 |
|------|------|
| 嵌入 PDF 图（ch3–5） | 17 |
| TikZ 草稿（ch01–02） | 3 |
| 表格（含 \input 与文内表） | 15+ |

---

## 参考文献

| 项 | 状态 |
|----|------|
| `thesis_refs.bib` 条目 | 111 |
| `REFERENCE_AUDIT.md` | ✅ |
| 正文 `\cite` | ✅ ~204 处 |
| PDF 参考文献列表 | ⚠️ 需 Overleaf 编译 `bibtex` 后生成 |

---

## 排版修复（main.tex）

- `placeins` + 章末 `\FloatBarrier`
- `natbib` + `plainnat`
- 浮动体间距压缩（非行距灌水）
- 图宽多为 `0.75–0.88\linewidth`
- 第 5 章 CNN 对比使用 `subfigure` 合并

---

## 仍缺 TODO

1. **本地/Overleaf 编译 PDF** 并确认总页数 ≥ 75  
2. **图 1-1、2-1、2-2** TikZ 编译为 PDF 嵌入（或 Overleaf 编译 tex）  
3. **Table 2-1** 部分字段待人工核实（见 `assets/tables/table2_1_dataset_stats.md`）  
4. **3 条中文文献** `to_verify`  
5. **Markdown 章**（`chapters/*.md`）尚未与 LaTeX 全文同步——主稿以 `overleaf/chapters/*.tex` 为准  
6. **学校官方封面/页眉页脚** 模板替换  

---

## Overleaf 编译步骤

1. 上传 `thesis_overleaf_pack.zip` 或同步仓库 `overleaf/`  
2. Compiler：**XeLaTeX**  
3. 主文件：`main.tex`  
4. 编译顺序：XeLaTeX → BibTeX → XeLaTeX ×2  
5. 输出复制为 `build/thesis_expanded_v1.pdf`

---

## 实验结论

**未修改** Paper 1 / Paper 2 / Chapter 5 冻结数值；**未新增实验**。
