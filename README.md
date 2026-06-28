# 面向复杂部署环境的 LoRa 设备射频指纹鲁棒认证方法研究

**Research on Robust LoRa Radio-Frequency Fingerprint Authentication under Complex Deployment Conditions**

硕士学位论文初稿工程仓（Markdown + LaTeX + 图表资产）

| 项 | 值 |
|----|-----|
| 作者 | 韩成成（学号、学院待填） |
| 指导教师 | 王子阳 |
| 单位 | 北京航空航天大学 |
| 主仓 | 本仓库 `lora-rffi-thesis` |
| 实验来源 | [rf-hstu-lora](https://github.com/hanCChan/rf-hstu-lora) 分支 `thesis-em-openset` |

---

## 仓库结构

```text
lora-rffi-thesis/
├── README.md
├── thesis_main.md              # 六章合并总稿 + 摘要
├── abstract_cn.md / abstract_en.md
├── chapters/                   # 分章 Markdown
├── assets/
│   ├── figures/ch01–ch05/      # 图表实体（PDF + TikZ 草稿）
│   └── tables/                 # CSV / TeX / MD
├── references/
│   ├── thesis_refs.bib         # 参考文献（~50+ 验证条目）
│   ├── REFERENCE_PLAN.md
│   └── TERMINOLOGY.md
├── appendix/
│   ├── PROTOCOL_AUDIT.md
│   ├── experiment_reproducibility.md
│   └── defense_qa.md
├── overleaf/                   # XeLaTeX 工程
├── thesis_overleaf_pack.zip    # Overleaf 一键上传
├── build/                      # 编译输出占位
└── THESIS_*.md                 # 提纲、实验映射、图表清单
```

---

## 三条创新主线（实验已收口，不再扩实验）

| 章 | 内容 |
|----|------|
| 第 3 章 | OOB-guided RF-HSTU，same-receiver cross-day |
| 第 4 章 | Cross-receiver 诊断 + RCPA-T |
| 第 5 章 | EM benchmark + open-set（**非 EM-CR 成功**） |

---

## 快速开始

### 阅读总稿

打开 `thesis_main.md`（含摘要 + 六章 + 附录索引）。

### Overleaf 排版

1. 上传 `thesis_overleaf_pack.zip` 或同步 `overleaf/`
2. Compiler：**XeLaTeX**，主文件 `main.tex`

### Word 路线

见 `build/README.md`（Pandoc 转 Word，再套学校模板）。

---

## 冻结 commit 对照

| 内容 | Commit |
|------|--------|
| 第 5 章 EM + open-set | `f9dbe1c` |
| Markdown 写作包 | `b4f50f1` |
| Overleaf 初版 | `f5470f1` |
| 正式化工程包 | 见本次 push |

---

## 下一步（人工）

1. 学校 Word/LaTeX 模板替换封面与页眉页脚
2. 编译 TikZ 基础图（图 1-1、2-1、2-2）并嵌入正文
3. 核实 Table 2-1 待办项
4. 在正文中插入 `\cite{}` 并压缩至 ~50 篇核心引用
5. 通读：主线是否顺、EM-CR 是否写过头、三章协议是否混用

---

## License

学术论文草稿；实验代码见 rf-hstu-lora 仓库许可。
