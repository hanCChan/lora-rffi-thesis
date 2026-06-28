# 硕士学位论文提纲

## 题目（已定）

**中文：** 面向复杂部署环境的 LoRa 设备射频指纹鲁棒认证方法研究

**英文：** Research on Robust LoRa Radio-Frequency Fingerprint Authentication under Complex Deployment Conditions

**主写作仓：** https://github.com/hanCChan/lora-rffi-thesis  
**实验来源仓：** https://github.com/hanCChan/rf-hstu-lora（分支 `thesis-em-openset`）

---

## 摘要结构

见 `abstract_cn.md`、`abstract_en.md`；总稿见 `thesis_main.md`。

---

## 章节结构

| 章 | 标题 | 对应成果 | 字数建议 |
|----|------|----------|----------|
| 1 | 绪论 | — | 8–10k |
| 2 | 相关理论与数据集 | OSU LoRa | 10–12k |
| 3 | 带外频谱引导的 RF-HSTU 鲁棒建模 | Paper 1 / IoTJ | 15–18k |
| 4 | 跨接收机失配诊断与 RCPA-T 校准 | Paper 2 | 15–18k |
| 5 | 复杂电磁扰动与开放集未知设备认证 | Chapter 5 | 15–18k |
| 6 | 总结与展望 | — | 4–6k |

---

## 三条创新点主线

```text
创新点一（第 3 章）→ same-receiver / cross-day
创新点二（第 4 章）→ cross-receiver diagnosis + RCPA-T
创新点三（第 5 章）→ EM benchmark + open-set（非 EM-CR 成功）
```

---

## 资产目录

| 类型 | 路径 |
|------|------|
| 图表实体 | `assets/figures/`、`assets/tables/` |
| 术语 | `references/TERMINOLOGY.md` |
| 参考文献 | `references/thesis_refs.bib` |
| Overleaf | `overleaf/`、`thesis_overleaf_pack.zip` |
| 合并总稿 | `thesis_main.md` |

---

## 写作原则

1. Claim 与实验一一对应；
2. 三章协议不混用（见 `appendix/PROTOCOL_AUDIT.md`）；
3. EM-CR 写 preliminary；
4. 图题表题中文为主（见 `references/TERMINOLOGY.md`）。

---

## 文档索引

| 文件 | 用途 |
|------|------|
| `THESIS_INNOVATION_SUMMARY.md` | 创新点与贡献 |
| `THESIS_EXPERIMENT_MAP.md` | 实验映射 |
| `THESIS_FIGURE_TABLE_LIST.md` | 图表清单（含 assets 路径） |
| `appendix/defense_qa.md` | 答辩 Q&A |
| `appendix/PROTOCOL_AUDIT.md` | 协议审计 |
