# 参考文献审计（REFERENCE_AUDIT）

**文件：** `references/thesis_refs.bib`  
**同步副本：** `overleaf/refs.bib`  
**统计日期：** 2026-06-28（扩写 v1）

---

## 总量

| 项 | 数量 |
|----|------|
| BibTeX 条目总数 | **111** |
| 正文 `\cite` 调用（overleaf chapters+appendix） | **约 204 处** |
| 独立文献键被引用（估计） | **60–70** |
| 中文文献（`to_verify` 标记） | **3** |

---

## 分类覆盖（A–K）

| 类别 | 目标 | 状态 | 代表键 |
|------|------|------|--------|
| A. LoRa/LoRaWAN | 5–8 | ✅ | `lorawan_spec`, `augustin2016lora_survey`, `tan2022lora_security` |
| B. 物理层认证 | 8–10 | ✅ | `xie2021physical_layer_auth_survey`, `zhang2019phy_layer_security_iot` |
| C. RFFI survey | 8–12 | ✅ | `xie2024rffi_iot_survey`, `ahmed2024lora_rffi_survey`, `xu2015device_fingerprinting_survey` |
| D. LoRa RFFI/OSU | 10–15 | ✅ | `shen2021lora_jsac`, `shen2022scalable_lora_rffi`, `elmaghbub2021lora_wild` |
| E. OOB/WideScan | 5–8 | ✅ | `elmaghbub2020widescan`, `zhou2021robust_rffi_iotj` |
| F. CNN/spectrogram | 8–12 | ✅ | `shen2021lora_spectrogram_cnn`, `riyaz2018deep_cnn_radio_id`, `he2016resnet` |
| G. 序列建模/Transformer | 5–8 | ✅ | `vaswani2017attention`, `gu2023mamba`, `bai2018tcn` |
| H. DA/CORAL/TTA | 8–10 | ✅ | `sun2016deepcoral`, `wang2021tent`, `liang2020shot` |
| I. Prototype/度量学习 | 6–10 | ✅ | `snell2017prototypical`, `wen2016center_loss`, `khosla2020supcon` |
| J. Open-set/OOD | 8–12 | ✅ | `bendale2016open_set`, `lee2018mahalanobis`, `hendrycks2017baseline` |
| K. EM impairments | 8–12 | ⚠️ 部分 | `goldsmith2005wireless_comm`, `razavi2011rf_microelectronics`, `proakis2008digital_comm` |

---

## to_verify（需人工核实）

| 键 | 原因 |
|----|------|
| `huang2022lora_rffi_cn` | 中文期刊条目，卷期页待核对 |
| `wang2021rffi_cn` | 同上 |
| `li2020phy_auth_cn` | 同上 |
| 部分 `extra` 合并条目 | 书名/会议名简化，建议 Zotero 核对 DOI |

---

## 正文引用策略

- 第 1 章：背景与综述 **25–35** 处  
- 第 2 章：理论与指标 **20–30** 处  
- 第 3–5 章：方法对比与基线 **每章 30+** 处  
- 第 6 章：总结 **5–10** 处  

**编译要求：** `xelatex` → `bibtex main` → `xelatex` ×2，否则参考文献为空。

---

## 禁止

- 伪造不存在的论文  
- 无 `\cite` 时声称参考文献完整  
