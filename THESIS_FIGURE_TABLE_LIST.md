# 毕业论文图表清单

格式：编号 / 中文标题 / 文件路径 / 来源 commit / 是否最终版 / 备注

**图题表题须中文为主**（轴标签可英文，见 `references/TERMINOLOGY.md`）。

---

## 第 1 章

| 编号 | 中文标题 | 路径 | 来源 commit | 最终版 | 备注 |
|------|----------|------|-------------|--------|------|
| 图 1-1 | LoRa 物联网射频指纹认证应用场景图 | `assets/figures/ch01/fig1_1_lora_auth_scenario.tex` | 正式化 | 草稿 | TikZ，需编译为 PDF 嵌入 |
| — | — | — | — | — | 无实验创新图 |

---

## 第 2 章

| 编号 | 中文标题 | 路径 | 来源 commit | 最终版 | 备注 |
|------|----------|------|-------------|--------|------|
| 图 2-1 | LoRa CSS chirp 时频示意图 | `assets/figures/ch02/fig2_1_lora_css_chirp.tex` | 正式化 | 草稿 | TikZ |
| 图 2-2 | 闭集识别与开放集认证流程对比 | `assets/figures/ch02/fig2_2_closed_vs_openset.tex` | 正式化 | 草稿 | TikZ |
| 表 2-1 | OSU LoRa 数据集与实验子集统计 | `assets/tables/table2_1_dataset_stats.md` | manifest | 待核实 | CSV: `table2_1_dataset_stats.csv` |

---

## 第 3 章

| 编号 | 中文标题 | 路径 | 来源 commit | 最终版 | 备注 |
|------|----------|------|-------------|--------|------|
| 图 3-1 | OOB-guided RF-HSTU 总体架构 | `assets/figures/ch03/fig1_model_architecture.pdf` | paper-ready-v3 | ✅ | 轴标签可中文化 |
| 图 3-2 | 跨日期各随机种子文件级识别准确率 | `assets/figures/ch03/fig2_cross_day_seed_bars.pdf` | paper-ready-v3 | ✅ | |
| 图 3-3 | 融合方式与 Chirp 嵌入消融 | `assets/figures/ch03/fig3_fusion_chirp_ablation.pdf` | paper-ready-v3 | ✅ | |
| 图 3-4 | 部署距离偏移（留一距离） | `assets/figures/ch03/fig4_distance_shift.pdf` | paper-ready-v3 | ✅ | LOCO |
| 图 3-5 | 跨接收机 stress test（局限性） | `assets/figures/ch03/fig5_cross_receiver_stress.pdf` | paper-ready-v3 | ✅ | 引出第 4 章 |
| 图 3-6 | 结果汇总（可选） | `assets/figures/ch03/fig_results_summary.pdf` | paper-ready-v3 | ✅ | 附录可选 |
| 表 3-1 | 跨日期主结果 | `assets/tables/ch03/table1_cross_day_main.csv` | paper-ready-v3 | ✅ | |
| 表 3-2 | Fusion/Chirp 消融 | `assets/tables/ch03/table2_fusion_chirp_ablation.csv` | paper-ready-v3 | ✅ | |
| 表 3-3 | 部署偏移 LOCO | `assets/tables/ch03/table3_deployment_shift.csv` | paper-ready-v3 | ✅ | ratio OOB footnote |
| 表 3-4 | 跨接收机 stress | `assets/tables/ch03/table4_cross_receiver_stress.csv` | paper-ready-v3 | ✅ | limitation |
| 表 3-5 | 边缘部署 profile | `assets/tables/ch03/table5_edge_deployment.csv` | paper-ready-v3 | ✅ | 可选附录 |

---

## 第 4 章

| 编号 | 中文标题 | 路径 | 来源 commit | 最终版 | 备注 |
|------|----------|------|-------------|--------|------|
| 图 4-1 | 跨接收机失配诊断（四联图） | `assets/figures/ch04/fig1_diagnosis_summary.pdf` | Paper 2 | ✅ | 谱偏置、probe、距离比、collapse |
| 图 4-2 | RCPA-T 少样本校准曲线 | `assets/figures/ch04/fig2_rcpa_shotcurve.pdf` | Paper 2 | ✅ | |
| 表 4-1 | Source-only 基线 | `assets/tables/ch04/table1_baseline.tex` | Paper 2 | ✅ | |
| 表 4-2 | RCPA-T 主结果 | `assets/tables/ch04/table2_rcpa_shotcurve.tex` | Paper 2 | ✅ | |
| 表 4-3 | RCPA 消融 | `assets/tables/ch04/table3_ablation.tex` | Paper 2 | ✅ | |
| 表 4-4 | 无标签对齐 baseline | `assets/tables/ch04/table5_unlabeled_baselines.tex` | Paper 2 | ✅ | TTA/CORAL |
| 表 4-5 | 同协议 K-shot baseline | `assets/tables/ch04/table6_kshot_baselines.tex` | Paper 2 | ✅ | linear probe vs RCPA-T |

---

## 第 5 章

| 编号 | 中文标题 | 路径 | 来源 commit | 最终版 | 备注 |
|------|----------|------|-------------|--------|------|
| 图 5-1 | 闭集识别电磁鲁棒性退化曲线 | `assets/figures/ch05/fig5_1_em_robustness_curves.pdf` | `f9dbe1c` | ✅ | Ours |
| 图 5-2 | Clean 开放集各评分方法对比 | `assets/figures/ch05/fig5_2_openset_clean.pdf` | `f9dbe1c` | ✅ | |
| 图 5-3 | 电磁扰动敏感性排序 | `assets/figures/ch05/fig5_3_em_stress_ranking.pdf` | `f9dbe1c` | ✅ | |
| 图 5-4 | 电磁应力下开放集 AUROC | `assets/figures/ch05/fig5_4_auroc_under_em.pdf` | `f9dbe1c` | ✅ | |
| 图 5-5 | 电磁应力下开放集等错误率 | `assets/figures/ch05/fig5_5_eer_under_em.pdf` | `f9dbe1c` | ✅ | 可选 |
| 图 5-6 | 电磁应力下已知类识别准确率 | `assets/figures/ch05/fig5_6_known_acc_under_em.pdf` | `f9dbe1c` | ✅ | |
| 图 5-7 | CNN-IQ 与本文方法 AWGN 对比 | `assets/figures/ch05/fig5_cnn_vs_ours_awgn.pdf` | `f9dbe1c` | ✅ | |
| 图 5-8 | CNN-IQ 与本文方法 CFO 对比 | `assets/figures/ch05/fig5_cnn_vs_ours_cfo.pdf` | `f9dbe1c` | ✅ | 共同失效 |
| 图 5-9 | CNN-IQ 与本文方法窄带干扰对比 | `assets/figures/ch05/fig5_cnn_vs_ours_narrowband.pdf` | `f9dbe1c` | ✅ | |
| 表 5-1 | 电磁扰动协议 | `assets/tables/ch05/CHAPTER5_TABLES.md` | `f9dbe1c` | ✅ | 见 md 内 Table 5-1 |
| 表 5-2 | 闭集鲁棒性汇总 | `assets/tables/ch05/em_robustness_summary.csv` | `f9dbe1c` | ✅ | |
| 表 5-3 | CNN 与 Ours EM 对比 | `assets/tables/ch05/cnn_em_robustness_summary.csv` | `f9dbe1c` | ✅ | |
| 表 5-4 | Clean 开放集 | `assets/tables/ch05/` openset summary | `f9dbe1c` | ✅ | |
| 表 5-5 | 电磁应力下开放集 | `assets/tables/ch05/openset_under_em_summary.csv` | `f9dbe1c` | ✅ | |
| 表 5-6 | EM-CR debug（非主方法） | `assets/tables/ch05/debug_suite_summary.csv` | `f9dbe1c` | ✅ | 负结果附表 |

---

## Overleaf 副本路径

`overleaf/figures/ch03|ch04|ch05/` 与 `assets/figures/` 内容对应；上传 `thesis_overleaf_pack.zip` 时一并包含。

---

## 待完成

| 项 | 说明 |
|----|------|
| 图 1-1 / 2-1 / 2-2 PDF | 从 TikZ 编译或手绘终版 |
| 全文图编号统一 | 合并后重新编号 |
| 中文图注重绘 | 实验图轴标签双语或中文 |
