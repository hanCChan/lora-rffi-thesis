# 硕士论文 80 页扩写计划（EXPANSION_PLAN_80P）

**仓库：** `lora-rffi-thesis`  
**基线 commit：** `22052c4`（骨架版 PDF 约 25 页，参考文献为空）  
**目标：** 约 **85 页** 可送导师初审的正式初稿（删改后稳定 75–85 页）

---

## 1. 当前 PDF 页数评估

| 问题 | 现状 |
|------|------|
| 总页数 | 约 **25 页**（Overleaf XeLaTeX 编译 `overleaf/main.tex`） |
| 正文第 1–6 章 | 约 **16 页**，每章 2–4 页 |
| 参考文献 | **空**（正文无 `\cite`，BibTeX 无引用项输出） |
| 排版 | 图占半页、章节后空白大、内容密度低 |
| 定性 | **骨架 + 实验摘要汇编**，非硕士论文正文标准 |

---

## 2. 目标页数分配

| 部分 | 目标页数 |
|------|----------|
| 封面、摘要、目录、图表目录 | 8–10 |
| 第 1 章 绪论 | 9–11 |
| 第 2 章 相关理论与数据集 | 12–15 |
| 第 3 章 OOB RF-HSTU | 14–16 |
| 第 4 章 Cross-receiver + RCPA | 14–16 |
| 第 5 章 EM + Open-set | 14–16 |
| 第 6 章 总结与展望 | 4–6 |
| 参考文献 | 4–6 |
| 附录 | 5–8 |
| **合计** | **约 85** |

---

## 3. 每章扩写要点

### 第 1 章（目标 10 页）

**新增小节：** 1.1.1–1.1.3、1.2.1–1.2.4、1.3.1–1.3.5、1.4.1–1.4.3  
**补文献：** 20–30 处 `\cite`（LoRa/IoT 安全、RFFI 综述、LoRa RFFI、开放集）  
**来源：** IoTJ `01_introduction`、`02_related_work` 改写整合，非整段复制英文

### 第 2 章（目标 14 页）

**新增：** CSS/chirp 公式、指纹物理机理、指标定义公式、OSU 统计表、三章协议关系图  
**补公式：** chirp、CFO、AWGN、IQ imbalance、AUROC/FAR/FRR、Prototype/Mahalanobis  
**补图：** Fig 2-1–2-4（TikZ 草稿已有 ch01/ch02，另增协议关系图）

### 第 3 章（目标 15 页）

**来源：** Paper 1 / `iotj_paper/sections/03_system_model.tex`、`04_method.tex`、`05_experiments.tex`、`06_results.tex`  
**新增：** 8–12 公式、消融与 LOCO 逐表分析、cross-RX limitation 专节  
**禁止：** 声称 receiver-invariant

### 第 4 章（目标 15 页）

**来源：** Paper 2 全文改写  
**新增：** RCPA 完整公式、block-disjoint 图、诊断指标定义、TTA 负结果、同协议 baseline 表解读  
**禁止：** 写成 source-free

### 第 5 章（目标 15 页）

**来源：** `CHAPTER5_*` 文档 + 冻结数值  
**新增：** 各扰动数学模型、open-set 评分公式、under-EM 联合分析、EM-CR 专节（非主方法）  
**禁止：** EM-CR 写成成功创新

### 第 6 章（目标 5 页）

每创新点 2–3 段 + 工程意义 + 不足 + 未来工作分项

---

## 4. 参考文献计划

| 类别 | 目标篇数 | 状态 |
|------|----------|------|
| LoRa/LoRaWAN | 5–8 | `thesis_refs.bib` 已合并 |
| 物理层认证/RFFI survey | 8–12 | 已覆盖 |
| LoRa RFFI/OSU | 10–15 | 已覆盖 |
| OOB/WideScan | 5–8 | 已覆盖 |
| CNN/spectrogram | 5–8 | 已覆盖 |
| 序列建模/Transformer | 5–8 | 已覆盖 |
| DA/CORAL/TTA | 8–10 | 已覆盖 |
| Prototype/Mahalanobis | 6–10 | 已覆盖 |
| Open-set/OOD | 8–12 | 已覆盖 |
| EM impairments | 8–12 | 部分 to_verify |
| **合计** | **70–90** | 合并后约 **111 条**（含 to_verify 中文 3 条） |

正文须插入 `\cite{}`，否则 PDF 参考文献仍为空。

---

## 5. 内容来源映射

| 内容 | 来源 | 章 |
|------|------|-----|
| OOB RF-HSTU 架构与公式 | Paper 1 / IoTJ | 3 |
| Cross-day 主结果与消融 | `outputs/paper_ready_v3` | 3 |
| 诊断 + RCPA-T | Paper 2 | 4 |
| EM + open-set 数值 | commit `f9dbe1c` | 5 |
| EM-CR debug | 负结果，future work | 5.9 |

---

## 6. 仅能写 future work 的内容

- EM-CR full training 成功叙事  
- Source-free 跨接收机无标签校准作为主方法  
- 新 backbone 超越 RF-HSTU  
- 野外未知型号 open-set（非 hold-out）  
- CFO 波形级补偿实现  

---

## 7. 排版修复（Step 9）

- `\usepackage{placeins}` + `\FloatBarrier`  
- 图用 `[htbp]`，宽度 `0.75–0.92\linewidth`，避免独占半页  
- 子图合并（第 5 章 CNN 对比）  
- 禁止靠增大 `\vspace` 凑页数  
- TikZ 基础图编译 PDF 后嵌入  

---

## 8. 交付物

- `overleaf/chapters/chapter01–06.tex` 扩写版  
- `overleaf/appendix.tex`  
- `references/thesis_refs.bib`（70+）  
- `references/REFERENCE_AUDIT.md`  
- `chapters/*.md` 同步扩写  
- `thesis_main.md` 更新  
- `build/thesis_expanded_v1.pdf`  
- `build/THESIS_EXPANSION_REPORT.md`

---

## 9. 验收标准

- [ ] PDF 总页数 ≥ 75 页  
- [ ] 参考文献列表非空，条目 ≥ 70  
- [ ] 每章有文献引用  
- [ ] 三章协议不混用（见 `appendix/PROTOCOL_AUDIT.md`）  
- [ ] EM-CR 表述克制  
