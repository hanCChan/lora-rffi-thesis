# 毕设详解写作 — GPT 交接包（GitHub 链接全集）

> 把本文档全文复制给 GPT，并说明任务：**基于以下仓库与冻结 commit，撰写一篇「硕士毕设详解」**（背景、三章创新、实验结论、协议边界、答辩要点、写作状态），不要新增实验、不要夸大 EM-CR、不要修改冻结数值。

---

## 一、仓库总览（两个主仓 + 一个备用仓）

| 角色 | 仓库 | 说明 |
|------|------|------|
| **毕设写作主仓（Markdown + LaTeX + PDF）** | https://github.com/hanCChan/lora-rffi-thesis | 论文正文、Overleaf、图表资产、答辩 Q&A |
| **实验与代码主仓** | https://github.com/hanCChan/rf-hstu-lora | 模型、脚本、Paper1/2/第5章实验结果 |
| **备用/历史仓（可选）** | https://github.com/hanCChan/lunwen | 早期 lunwen 推送，非当前主写作仓 |

**GitHub 用户：** `hanCChan`

---

## 二、毕设写作仓 `lora-rffi-thesis`（优先阅读）

### 仓库根

- 首页 README：https://github.com/hanCChan/lora-rffi-thesis
- 默认分支：`master`
- **最新质量修复 commit：** https://github.com/hanCChan/lora-rffi-thesis/commit/334d460

### 论文题目

- **中文：** 面向复杂部署环境的 LoRa 设备射频指纹鲁棒认证方法研究
- **英文：** Research on Robust LoRa Radio-Frequency Fingerprint Authentication under Complex Deployment Conditions

### 一键 Overleaf 上传包

- ZIP：https://github.com/hanCChan/lora-rffi-thesis/blob/master/thesis_overleaf_pack.zip
- LaTeX 工程目录：https://github.com/hanCChan/lora-rffi-thesis/tree/master/overleaf
- 主文件：`overleaf/main.tex`（XeLaTeX + BibTeX）

### 合并总稿（Markdown）

- https://github.com/hanCChan/lora-rffi-thesis/blob/master/thesis_main.md
- 摘要：https://github.com/hanCChan/lora-rffi-thesis/blob/master/abstract_cn.md

### 六章 Markdown 草稿

| 章 | 链接 |
|----|------|
| 第1章 绪论 | https://github.com/hanCChan/lora-rffi-thesis/blob/master/chapters/chapter1_introduction.md |
| 第2章 理论与数据集 | https://github.com/hanCChan/lora-rffi-thesis/blob/master/chapters/chapter2_background_dataset.md |
| 第3章 OOB RF-HSTU | https://github.com/hanCChan/lora-rffi-thesis/blob/master/chapters/chapter3_oob_rfhstu.md |
| 第4章 RCPA-T | https://github.com/hanCChan/lora-rffi-thesis/blob/master/chapters/chapter4_cross_receiver_rcpa.md |
| 第5章 EM + Open-set | https://github.com/hanCChan/lora-rffi-thesis/blob/master/chapters/chapter5_em_openset.md |
| 第6章 总结展望 | https://github.com/hanCChan/lora-rffi-thesis/blob/master/chapters/chapter6_conclusion.md |

### 六章 LaTeX 扩写版（约 80 页，以本目录为准）

| 章 | 链接 |
|----|------|
| 第1章 | https://github.com/hanCChan/lora-rffi-thesis/blob/master/overleaf/chapters/chapter01.tex |
| 第2章 | https://github.com/hanCChan/lora-rffi-thesis/blob/master/overleaf/chapters/chapter02.tex |
| 第3章 | https://github.com/hanCChan/lora-rffi-thesis/blob/master/overleaf/chapters/chapter03.tex |
| 第4章 | https://github.com/hanCChan/lora-rffi-thesis/blob/master/overleaf/chapters/chapter04.tex |
| 第5章 | https://github.com/hanCChan/lora-rffi-thesis/blob/master/overleaf/chapters/chapter05.tex |
| 第6章 | https://github.com/hanCChan/lora-rffi-thesis/blob/master/overleaf/chapters/chapter06.tex |
| 附录 | https://github.com/hanCChan/lora-rffi-thesis/blob/master/overleaf/appendix.tex |

### 写作元文档（GPT 必读）

| 文档 | 链接 | 用途 |
|------|------|------|
| 全文提纲 | https://github.com/hanCChan/lora-rffi-thesis/blob/master/THESIS_OUTLINE.md | 章节结构、创新点 |
| 创新点总结 | https://github.com/hanCChan/lora-rffi-thesis/blob/master/THESIS_INNOVATION_SUMMARY.md | 三项贡献与局限 |
| 实验映射表 | https://github.com/hanCChan/lora-rffi-thesis/blob/master/THESIS_EXPERIMENT_MAP.md | 实验—章节—commit |
| 图表清单 | https://github.com/hanCChan/lora-rffi-thesis/blob/master/THESIS_FIGURE_TABLE_LIST.md | 所有图路径 |
| 答辩 Q&A | https://github.com/hanCChan/lora-rffi-thesis/blob/master/appendix/defense_qa.md | 15 题答辩准备 |
| 协议审计 | https://github.com/hanCChan/lora-rffi-thesis/blob/master/appendix/PROTOCOL_AUDIT.md | 三章协议不可混用 |
| 术语表 | https://github.com/hanCChan/lora-rffi-thesis/blob/master/references/TERMINOLOGY.md | 中文译法统一 |
| 参考文献 bib | https://github.com/hanCChan/lora-rffi-thesis/blob/master/references/thesis_refs.bib | 111 条 |
| 扩写计划 | https://github.com/hanCChan/lora-rffi-thesis/blob/master/docs/EXPANSION_PLAN_80P.md | 80 页目标 |
| 本地编译 | https://github.com/hanCChan/lora-rffi-thesis/blob/master/docs/LOCAL_BUILD.md | XeLaTeX / Tectonic |
| 质量检查报告 | https://github.com/hanCChan/lora-rffi-thesis/blob/master/build/QUALITY_CHECK_REPORT.md | PDF v2 验收 |

### 图表资产

- 图（PDF）：https://github.com/hanCChan/lora-rffi-thesis/tree/master/assets/figures
- 表（CSV/TeX）：https://github.com/hanCChan/lora-rffi-thesis/tree/master/assets/tables

### 关键 commit 时间线（写作仓）

| Commit | 链接 | 说明 |
|--------|------|------|
| `1f64414` | https://github.com/hanCChan/lora-rffi-thesis/commit/1f64414 | 写作包初版 |
| `74352fd` | https://github.com/hanCChan/lora-rffi-thesis/commit/74352fd | 扩写 ~80 页 LaTeX |
| `334d460` | https://github.com/hanCChan/lora-rffi-thesis/commit/334d460 | 修复 [?]、图、表、页码 |

---

## 三、实验代码仓 `rf-hstu-lora`（实验来源，勿改结论）

### 仓库与分支

- 首页：https://github.com/hanCChan/rf-hstu-lora
- **毕设实验分支：** https://github.com/hanCChan/rf-hstu-lora/tree/thesis-em-openset
- 主分支：https://github.com/hanCChan/rf-hstu-lora/tree/main

### 其他相关分支

| 分支 | 链接 | 对应成果 |
|------|------|----------|
| `paper-ready-v3` | https://github.com/hanCChan/rf-hstu-lora/tree/paper-ready-v3 | Paper 1 / IoTJ 最终表图 |
| `iotj-submit-final-v1` | https://github.com/hanCChan/rf-hstu-lora/tree/iotj-submit-final-v1 | IoTJ 投稿 |
| `thesis-rffi-extension` | https://github.com/hanCChan/rf-hstu-lora/tree/thesis-rffi-extension | Paper 2 扩展 |

### 冻结 commit（实验不可再扩）

| 内容 | Commit | 链接 |
|------|--------|------|
| **第5章 EM + open-set 收口** | `f9dbe1c` | https://github.com/hanCChan/rf-hstu-lora/commit/f9dbe1c |
| Markdown 写作包同步 | `b4f50f1` | https://github.com/hanCChan/rf-hstu-lora/commit/b4f50f1 |
| Overleaf 包同步 | `72a296c` | https://github.com/hanCChan/rf-hstu-lora/commit/72a296c |

### 第 5 章文档与图（代码仓内）

| 文档 | 链接 |
|------|------|
| 第5章最终总结 | https://github.com/hanCChan/rf-hstu-lora/blob/thesis-em-openset/docs/thesis_chapter5_em_openset/CHAPTER5_FINAL_SUMMARY.md |
| 第5章表格 | https://github.com/hanCChan/rf-hstu-lora/blob/thesis-em-openset/docs/thesis_chapter5_em_openset/CHAPTER5_TABLES.md |
| 第5章图索引 | https://github.com/hanCChan/rf-hstu-lora/blob/thesis-em-openset/docs/thesis_chapter5_em_openset/CHAPTER5_FIGURES.md |
| 第5章图文件 | https://github.com/hanCChan/rf-hstu-lora/tree/thesis-em-openset/docs/thesis_chapter5_em_openset/figures |

### 写作包（代码仓副本）

- https://github.com/hanCChan/rf-hstu-lora/tree/thesis-em-openset/docs/thesis

### Paper 1（第 3 章）资源

| 资源 | 链接 |
|------|------|
| IoTJ 论文 LaTeX | https://github.com/hanCChan/rf-hstu-lora/tree/thesis-em-openset/docs/iotj_paper |
| 最终表 | https://github.com/hanCChan/rf-hstu-lora/tree/thesis-em-openset/outputs/paper_ready_v3/final_tables |
| 最终图 | https://github.com/hanCChan/rf-hstu-lora/tree/thesis-em-openset/outputs/paper_ready_v3/final_figures |
| 第3章结果整理 | https://github.com/hanCChan/rf-hstu-lora/blob/thesis-em-openset/experiments/thesis/chapter3_iotj_results/CHAPTER3_RESULTS.md |

### Paper 2（第 4 章）资源

| 资源 | 链接 |
|------|------|
| Paper 2 LaTeX | https://github.com/hanCChan/rf-hstu-lora/tree/thesis-em-openset/docs/paper2_rcpa |
| 诊断与 RCPA 图 | https://github.com/hanCChan/rf-hstu-lora/tree/thesis-em-openset/docs/paper2_rcpa/figures |
| 主实验结果 | https://github.com/hanCChan/rf-hstu-lora/tree/thesis-em-openset/experiments/cross_receiver_calibration/results/paper2_main |

### 第 5 章实验脚本与结果

| 资源 | 链接 |
|------|------|
| EM + open-set 实验目录 | https://github.com/hanCChan/rf-hstu-lora/tree/thesis-em-openset/experiments/em_robustness_openset |
| EM 闭集结果 | https://github.com/hanCChan/rf-hstu-lora/tree/thesis-em-openset/experiments/em_robustness_openset/results/em_full_20260628 |
| Open-set clean | https://github.com/hanCChan/rf-hstu-lora/tree/thesis-em-openset/experiments/em_robustness_openset/results/openset_full_20260628_1123 |
| Open-set under EM | https://github.com/hanCChan/rf-hstu-lora/tree/thesis-em-openset/experiments/em_robustness_openset/results/openset_under_em_20260628 |
| EM-CR debug（负结果） | https://github.com/hanCChan/rf-hstu-lora/tree/thesis-em-openset/experiments/em_robustness_openset/results/emcr_debug_20260628 |
| Core-change 审计 | https://github.com/hanCChan/rf-hstu-lora/blob/thesis-em-openset/experiments/em_robustness_openset/CORE_CHANGE_AUDIT.md |

### 实验协议

- https://github.com/hanCChan/rf-hstu-lora/blob/thesis-em-openset/docs/experiment_protocol.md

---

## 四、三条创新点与冻结数值（GPT 写作时必须遵守）

### 创新点一 — 第 3 章：OOB-guided RF-HSTU（Paper 1）

- Cross-day：Ours **75.0±5.3%** vs CNN-IQ **54.2±14.2%**（+20.8 pp）
- Cross-receiver stress 仅作 **limitation**（RX1→RX2 ~18%），不能 claim receiver-invariant

### 创新点二 — 第 4 章：Cross-receiver 诊断 + RCPA-T（Paper 2）

- Source-only ~20%；RCPA-T K=5/10/20：**58.3% / 69.4% / 75.0%**
- **非 source-free**；需 labeled target windows

### 创新点三 — 第 5 章：EM benchmark + open-set（非 EM-CR 成功）

- Clean **83.3%**；CFO≥0.003 **~4.2%**；NBI 10 dB **87.5%**
- Open-set Prototype AUROC **0.917±0.059**；MSP **0.425**
- CFO 同时破坏 known 分类与 unknown 拒识
- **EM-CR 为 preliminary / future work，不是主方法**

---

## 五、给 GPT 的任务说明（可直接粘贴）

```text
请基于以上 GitHub 仓库内容，撰写一篇「硕士毕设详解」，结构建议：

1. 研究背景与问题（LoRa RFFI、三类部署挑战）
2. 全文架构与三章创新点逻辑关系
3. 第3章：方法（OOB RF-HSTU）+ 主实验 + 消融 + limitation
4. 第4章：诊断（OOB entanglement）+ RCPA-T + baseline + 局限
5. 第5章：EM benchmark + open-set + CNN对比 + EM-CR负结果
6. 关键冻结数值表（不可修改）
7. 三章协议边界（不可混用结论）
8. 答辩高频问题与诚实回答
9. 当前写作/排版状态（lora-rffi-thesis 主仓、89页PDF、Overleaf）
10. 后续人工待办（学校模板、中文文献核实等）

要求：
- 中文，学术论文风格，不口语化
- 不夸大「完全解决认证」
- 不把 EM-CR 写成成功创新点
- 所有数值与仓库文档一致
- 可引用具体 GitHub 文件路径便于核对
```

---

## 六、本地路径（非 GitHub，仅供本人对照）

| 路径 | 说明 |
|------|------|
| `/data1/hcc/lora-rffi-thesis/` | 毕设写作仓本地副本 |
| `/data1/hcc/lora-rffi-thesis/build/thesis_expanded_v2.pdf` | 最新 PDF（89页，本地） |
| `/data1/hcc/llm4RF/` | 实验代码仓本地副本 |

---

## 七、禁止事项（GPT 与用户均需遵守）

- 不要新增实验、不要 EM-CR full training
- 不要修改 Paper 1 / Paper 2 / 第 5 章冻结数值
- 不要把三章协议结论混用（见 PROTOCOL_AUDIT.md）
- 不要把 EM-CR 写成第三创新点核心方法
