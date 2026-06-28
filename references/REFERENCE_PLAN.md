# 参考文献整理计划（REFERENCE_PLAN）

目标：毕业论文正文核心引用 **约 50 篇**；`thesis_refs.bib` 总库 **60–90 篇**（已合并 Paper 1/2 验证条目）。

**原则：** 不伪造 BibTeX；无法确认的条目放在 `to_verify`；优先使用 IoTJ / Paper 2 已验证 `refs.bib`。

---

## 已入库（`thesis_refs.bib`）

来源：`rf-hstu-lora/docs/paper2_rcpa/refs.bib`（已验证为主）

### A. LoRa / LoRaWAN / IoT 安全（~8）

| 键 | 主题 | 建议章节 |
|----|------|----------|
| `lorawan_spec` | LoRaWAN 规范 | Ch1, Ch2 |
| `zanella2014iot_smart_cities` | IoT 智慧城市 | Ch1 |
| `yang2017iot_security_survey` | IoT 安全综述 | Ch1 |
| `zhang2019phy_layer_security_iot` | 物理层安全 IoT | Ch1, Ch2 |
| `xie2021physical_layer_auth_survey` | 物理层认证综述 | Ch1, Ch2 |

### B. 射频指纹识别（~10）

| 键 | 主题 | 建议章节 |
|----|------|----------|
| `brik2008wireless_device_id` | 辐射计指纹经典 | Ch2 |
| `xu2015device_fingerprinting_survey` | 设备指纹综述 | Ch2 |
| `xie2024rffi_iot_survey` | RFFI IoT 综述 | Ch2 |
| `jian2020deeplearning_rf_fingerprinting` | DL RFFI 大规模实验 | Ch2, Ch3 |
| `riyaz2018deep_cnn_radio_id` | CNN 射频识别 | Ch3 |
| `sankhe2019oracle` | ORACLE | Ch3 |
| `cekic2020robust_wireless_fingerprinting` | 跨时空鲁棒 | Ch3, Ch4 |

### C. LoRa RFFI / OSU 数据集（~12）

| 键 | 主题 | 建议章节 |
|----|------|----------|
| `shen2021lora_jsac` / `shen2021lora_spectrogram_cnn` | LoRa RFFI | Ch2, Ch3 |
| `shen2022scalable_lora_rffi` | 信道鲁棒 LoRa RFFI | Ch3, Ch4 |
| `elmaghbub2021lora_wild` | 野外部署敏感性 | Ch1, Ch3 |
| `hamdaoui2022deeplearning` | 部署变化 | Ch1, Ch3 |
| `elmaghbub2021dataset_release` | RF 数据集发布 | Ch2 |
| `alshawabka2021deeplora` | DeepLoRa | Ch2 |
| `ahmed2024lora_rffi_survey` | LoRa RFFI 综述 | Ch2 |
| `ma2025receiver_independent_rffi` | 接收机无关 RFFI | Ch4 |

### D. OOB / WideScan（~4）

| 键 | 主题 | 建议章节 |
|----|------|----------|
| `elmaghbub2020widescan` | WideScan OOB | Ch3 |
| `zhou2021robust_rffi_iotj` | 鲁棒指纹提取 | Ch3 |
| `xie2018coherent_rff_iotj` | 相干积分 RFF | Ch2 |

### E. 跨接收机 / 域适应（~10）

| 键 | 主题 | 建议章节 |
|----|------|----------|
| `shen2024receiveragnostic` | 接收机无关协作 RFFI | Ch4 |
| `yang2024cross_receiver_da` | 跨接收机 DA | Ch4 |
| `yang2025scrffi` | Source-free 跨接收机 | Ch4 对比 |
| `sun2016deepcoral` | Deep CORAL | Ch4 baseline |
| `wang2021tent` | TENT TTA | Ch4 |
| `lim2023ttn` | TTN | Ch4 |
| `liang2020shot` | SHOT source-free | Ch4 |
| `ben2010domain_adaptation` | 域适应理论 | Ch4 |
| `ganin2016domain_adversarial` | DANN | Ch4 |

### F. 原型 / 度量学习（~4）

| 键 | 主题 | 建议章节 |
|----|------|----------|
| `snell2017prototypical` | Prototypical Networks | Ch4, Ch5 |
| `wen2016center_loss` | Center Loss | Ch3 |
| `khosla2020supcon` | SupCon | Ch3 对比 |

### G. 开放集 / OOD（已追加，见 bib 末尾）

| 键 | 主题 | 建议章节 |
|----|------|----------|
| `bendale2016open_set` | Open Set 经典 | Ch2, Ch5 |
| `hendrycks2017baseline` | OOD baseline | Ch5 |
| `lee2018mahalanobis` | Mahalanobis OOD | Ch5 |

### H. 序列建模 / 注意力（~2）

| 键 | 主题 | 建议章节 |
|----|------|----------|
| `vaswani2017attention` | Transformer | Ch3 |

---

## to_verify（待人工核实后入库）

| 候选主题 | 说明 |
|----------|------|
| OSU LoRa 数据集原始论文 | 确认 Shen et al. WCNC 2021 与 JSAC 2021 引用哪篇为主数据集描述 |
| RF-HSTU / Mamba 状态空间 | 若正文引用 HSTU/Mamba，需补 Gu & Dao 2023 等 verified 条目 |
| CFO / phase noise 射频损伤教材级文献 | Ch5 物理动机，建议补 2–3 篇经典通信教材或综述 |
| IQ imbalance 经典文献 | Ch2, Ch5 |
| MixStyle / statistic augmentation | EM-CR future work 引用 |
| 北航学位论文格式规范 | 非学术 bib |

---

## 各章引用预算（正文 ~50 篇）

| 章 | 建议引用数 |
|----|------------|
| 第 1 章 | 8–12 |
| 第 2 章 | 12–18 |
| 第 3 章 | 10–14 |
| 第 4 章 | 10–14 |
| 第 5 章 | 8–12 |
| 第 6 章 | 2–4 |

---

## 下一步

1. 在 `chapters/*.md` 与 `overleaf/chapters/*.tex` 中插入 `\cite{}`；
2. 删除未使用的 bib 条目或移至 `thesis_refs_extended.bib`；
3. 用 Zotero / JabRef 导出与 `thesis_refs.bib` 去重合并。
