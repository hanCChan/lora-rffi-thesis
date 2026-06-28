# 表 2-1 OSU LoRa 数据集与本文实验子集统计

> 数据来源：`rf-hstu-lora/data/paper/*.csv` manifest（commit `thesis-em-openset`）  
> 窗口长度 8192 采样点；采样率 1 MS/s；SF7，BW 125 kHz。  
> **注：** 原始 Device9 在 Day2 缺失，全实验排除后重映射为 24 类（device 1–8, 10–25 → label 0–23）。

| 实验子集 | 协议名称 | 接收机 | 采集日 | 设备数 | 文件数 | 每设备文件数 | 窗口/文件（典型） | 使用章节 | 备注 |
|----------|----------|--------|--------|--------|--------|--------------|-------------------|----------|------|
| Cross-day 主实验 | `cross_day_source_only` | RX0（室内单接收机） | Day1–5 | 24 | 120 | 5（每 day 1 文件） | ~2441（训练默认）；Ch5 eval 256 | 第 3、5 章 | Train Day1–3 / Val Day4 / Test Day5 |
| Cross-day oracle val | `oracle_target_val` | RX0 | Day1–5 | 24 | 144 | — | ~2441 | 附录 | 含 oracle 目标验证 |
| Cross-receiver RX1→RX2 | `cross_receiver_source_only` | RX1 train, RX2 test | —（跨日合并） | 24 | 72 | 3 | ~2441；RCPA 块级划分 | 第 4 章 | `rx1_to_rx2_source_only.csv` |
| Cross-receiver RX2→RX1 | `cross_receiver_source_only` | RX2 train, RX1 test | — | 24 | 72 | 3 | ~2441 | 第 4 章 | 双向迁移 |
| Same-RX upper bound | `upper_bound_same_receiver` | RX1 或 RX2 | — | 24 | 72 | 3 | ~2441 | 第 4 章附录 | 同接收机对照上界 |
| Open-set（第 5 章） | open-set split | RX0, Day5 test | Day5 | 20 known + 4 unknown | 24 test files（known 部分） | — | 256（Ch5）；clean 全文件 | 第 5 章 | 3 unknown split seeds |
| EM perturbation（第 5 章） | 合成扰动 eval | RX0, Day5 | Day5 | 24（闭集）/ 20+4（开放集） | 同 cross-day test | — | **256** | 第 5 章 | 测试阶段施加扰动 |

## 待人工核实（TODO）

| 项 | 说明 |
|----|------|
| `receiver=0` 与 RX1/RX2 编号 | manifest 中 cross-day 使用 receiver=0；cross-receiver 使用 1/2，需在正文统一表述 |
| 每文件精确窗口数 | 约 2441（8192 点窗口）；以 `scripts/evaluate.py` 与数据文件为准 |
| 室外/配置/距离子集 | 见 `data/manifest_configs_*.csv` 等，第 3 章 LOCO 扩展，待补行 |
| 采集场景元数据 | location、distance、sf 字段见 manifest，可扩展 Table 2-1 |

## CSV 副本

机器可读版本：`assets/tables/table2_1_dataset_stats.csv`
