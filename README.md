# LoRa 射频指纹鲁棒认证 — 硕士学位论文

**中文题目（候选）：** 面向复杂部署环境的 LoRa 设备射频指纹鲁棒认证方法研究

**英文题目（候选）：** Robust LoRa Radio-Frequency Fingerprint Authentication under Complex Deployment Conditions

**作者：** 韩成成（待填学号、学院）

**类型：** 硕士学位论文 Markdown 初稿写作包（非最终排版稿）

---

## 仓库说明

本仓库为 **毕业论文正文写作整合包**，包含提纲、六章草稿、实验映射、图表清单与答辩 Q&A。  
**实验代码、checkpoint 与原始结果 CSV** 位于独立代码仓：

| 项目 | 链接 |
|------|------|
| 代码仓库 | https://github.com/hanCChan/rf-hstu-lora |
| 写作包 commit | `b4f50f1`（`docs/thesis/` 完整写作包） |
| 第 5 章实验 commit | `f9dbe1c`（EM + open-set 收口） |
| 分支 | `thesis-em-openset` |

---

## 三条创新主线

| 章 | 创新点 | 对应成果 |
|----|--------|----------|
| 第 3 章 | OOB-guided RF-HSTU，cross-day 鲁棒建模 | Paper 1 / IoTJ |
| 第 4 章 | Cross-receiver 诊断 + RCPA-T | Paper 2 |
| 第 5 章 | EM benchmark + open-set 认证 + 失效分析 | Chapter 5（**非 EM-CR 成功**） |

```text
第 3 章：同接收机跨日 → 学到 device embedding
    ↓ cross-RX 失效
第 4 章：OOB 纠缠诊断 → RCPA-T 目标原型校准
    ↓ 复杂 EM + 未知设备
第 5 章：扰动评估协议 → open-set → CFO 失效边界
```

---

## Overleaf LaTeX 包

| 项 | 路径 / 链接 |
|----|-------------|
| Overleaf 工程目录 | `overleaf/` |
| 一键上传 ZIP | `thesis_overleaf_pack.zip`（约 219 KB，含 17 张 PDF 图） |
| 编译器 | **XeLaTeX**，主文件 `main.tex` |
| 说明 | `overleaf/README.md` |

上传 Overleaf：New Project → Upload Project → 选择 `thesis_overleaf_pack.zip`。

## 文档结构

```text
README.md                          ← 本文件
overleaf/                          ← LaTeX Overleaf 工程
thesis_overleaf_pack.zip           ← Overleaf 上传包
THESIS_OUTLINE.md                  ← 全文提纲
THESIS_INNOVATION_SUMMARY.md         ← 创新点总结
THESIS_EXPERIMENT_MAP.md           ← 实验映射表
THESIS_FIGURE_TABLE_LIST.md          ← 图表清单
THESIS_DEFENSE_QA.md                 ← 答辩 15 题
chapters/
  chapter1_introduction.md           ← 第 1 章 绪论
  chapter2_background_dataset.md     ← 第 2 章 理论与数据集
  chapter3_oob_rfhstu.md             ← 第 3 章 OOB RF-HSTU
  chapter4_cross_receiver_rcpa.md    ← 第 4 章 RCPA-T
  chapter5_em_openset.md             ← 第 5 章 EM + Open-set
  chapter6_conclusion.md             ← 第 6 章 总结展望
references/chapter5/                 ← 第 5 章详细表格与图索引（参考）
```

---

## 关键实验数值（写作速查）

### 第 3 章 cross-day
- Ours：**75.0±5.3%** vs CNN-IQ **54.2±14.2%**（+20.8 pp）
- concat fusion collapse；cross-attn 稳定

### 第 4 章 RCPA-T（block-disjoint, pooled）
- Source-only：~20%
- K=5/10/20：**58.3% / 69.4% / 75.0%**
- Linear probe K=5：59.0%（略高于 RCPA-T 58.3%）

### 第 5 章 EM + open-set
- Clean closed-set：**83.3%**（Ours）
- CFO ≥0.003：**~4.2%**（CNN 与 Ours 共同失效）
- NBI 10 dB：**87.5%**（Ours）vs 29.2%（CNN）
- Open-set Prototype AUROC：**0.917±0.059**；MSP：**0.425**
- CFO 0.003 open-set：AUROC **0.492**，known **3.3%**
- **EM-CR：初步探索未达标，不作主方法**

---

## 图表资源路径（在代码仓内）

排版时需从代码仓复制 PDF/PNG：

| 章 | 路径 |
|----|------|
| 3 | `outputs/paper_ready_v3/final_figures/` |
| 4 | `docs/paper2_rcpa/figures/` |
| 5 | `docs/thesis_chapter5_em_openset/figures/` |

详见 `THESIS_FIGURE_TABLE_LIST.md`。

---

## 写作与答辩原则

1. 中文学术论文风格，claim 与实验对应；
2. 不写「完全解决认证」；
3. **不要把 EM-CR 写成第三创新点核心**；
4. 诚实报告 CFO 失效与 EM-CR 负结果；
5. 各章协议（norm、split、K-shot）不可混用。

---

## 下一步工作

1. 人工通读六章草稿：主线是否顺、EM-CR 是否写过头；
2. 导出 Word / LaTeX 学校模板；
3. 补 Fig 1-1、Table 2-1（数据集统计）等待绘内容；
4. 统一全文图编号与中文图注。

---

## License

学术论文草稿；实验代码见 [rf-hstu-lora](https://github.com/hanCChan/rf-hstu-lora) 仓库许可。
