# 实验可复现性说明（Experiment Reproducibility）

## 代码仓库

| 项 | 值 |
|----|-----|
| URL | https://github.com/hanCChan/rf-hstu-lora |
| 分支 | `thesis-em-openset` |
| 第 5 章实验 commit | `f9dbe1c` |
| 写作包 commit | `b4f50f1` |
| 毕设正式化 commit | 见仓库最新 `master` |

## 环境

| 用途 | Python 环境（记录自实验日志） |
|------|-------------------------------|
| CUDA 训练/评估 | `/new_nfs/haiyu/anaconda3/bin/python` |
| 绘图 | `/new_nfs/liuyida/anaconda3/envs/qwen3_lf/bin/python` |

## 数据

- OSU LoRa 原始数据路径（manifest 内）：`data/raw/osu_lora/...`
- 实验 manifest：`rf-hstu-lora/data/paper/*.csv`
- 24 类标签：排除 raw Device9 后重映射

## 各章复现入口

### 第 3 章（Paper 1）

- 结果汇总：`outputs/paper_ready_v3/final_tables/`
- 协议文档：`docs/experiment_protocol.md`
- 图表副本：本仓 `assets/figures/ch03/`、`assets/tables/ch03/`

### 第 4 章（Paper 2 / RCPA）

- 结果：`experiments/cross_receiver_calibration/results/paper2_main/`
- 图表副本：本仓 `assets/figures/ch04/`、`assets/tables/ch04/`
- 诊断：`experiments/cross_receiver_diagnosis/`

### 第 5 章（EM + Open-set）

- 脚本目录：`experiments/em_robustness_openset/`
- 结果目录：
  - `results/em_full_20260628/`（Ours EM）
  - `results/em_full_20260628_cnn/`（CNN EM）
  - `results/openset_full_20260628_1123/`（open-set clean）
  - `results/openset_under_em_20260628/`（open-set under EM）
  - `results/emcr_debug_20260628/`（EM-CR debug，非 full）
- Core-change 审计：`experiments/em_robustness_openset/CORE_CHANGE_AUDIT.md`

## 未纳入仓库的内容

- 模型 checkpoint（`.pt`）
- 原始 `.dat` 大文件（需自行获取 OSU LoRa 数据）
- 完整训练 log

## 本仓图表与代码仓关系

毕设仓 `assets/` 为**最终版图表快照**，来源 commit 见 `THESIS_FIGURE_TABLE_LIST.md`。若需重新生成，在代码仓按上表脚本运行后覆盖复制。
