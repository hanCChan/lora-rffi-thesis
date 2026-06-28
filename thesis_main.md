# 面向复杂部署环境的 LoRa 设备射频指纹鲁棒认证方法研究

**Research on Robust LoRa Radio-Frequency Fingerprint Authentication under Complex Deployment Conditions**

作者：韩成成 | 指导教师：王子阳 | 北京航空航天大学

---

# 摘要

低功耗广域物联网中，LoRa 终端的大规模部署使设备身份认证成为网络安全的关键环节。传统密码认证在资源受限终端上面临密钥管理与克隆设备威胁，射频指纹识别（RFFI）利用发射机硬件非理想性实现物理层身份验证，可作为逻辑层认证的补充手段。然而，真实部署中存在跨日期信道漂移、跨接收机前端失配、复杂电磁扰动以及未知设备入网等问题，使 LoRa RFFI 的识别与认证可靠性面临严峻挑战。

本文围绕上述挑战，从建模、跨域校准与复杂环境评估三个层次开展研究。首先，针对同接收机跨日期场景，提出带外（OOB）频谱引导的 cross-attentive RF-HSTU 混合模型，融合带内 IQ 与带外谱证据；在 OSU LoRa 数据集上文件级识别准确率达 $75.0\pm5.3\%$，较 CNN-IQ 基线提升约 20.8 个百分点。其次，诊断跨接收机迁移失败机理，揭示 OOB 路径上的接收机诱导特征纠缠；提出 RCPA-T 目标接收机原型校准方法，在 block-disjoint 少样本协议下 $K{=}20$ 时准确率达 $75.0\%$，显著优于 source-only 近随机水平。再次，构建复杂电磁扰动评估协议并扩展开放集未知设备认证；实验表明 Prototype 评分 AUROC 为 $0.917\pm0.059$，优于 MSP/Energy 等 softmax 置信度方法；载波频偏同时破坏已知类分类与未知拒识，为当前系统最强失效模式。扰动一致性训练（EM-CR）初步探索未形成稳定鲁棒增益，作为未来工作讨论。

本文工作为 LoRa RFFI 在复杂部署条件下提供了可复现的评估协议、诊断框架与性能边界分析，对提升物联网物理层认证可靠性具有参考价值。

**关键词：** LoRa；射频指纹识别；设备认证；带外频谱；跨接收机；开放集认证；电磁扰动

---

# Abstract

In low-power wide-area IoT networks, massive LoRa deployments make device authentication a critical security requirement. Cryptographic authentication on resource-constrained terminals faces key-management and device-cloning risks; radio-frequency fingerprint identification (RFFI) exploits transmitter hardware impairments for physical-layer identity and can complement logical-layer authentication. Practical LoRa RFFI, however, suffers from cross-day drift, cross-receiver mismatch, complex electromagnetic perturbations, and unknown devices not seen during training.

This thesis addresses these challenges through modeling, target-domain calibration, and rigorous evaluation. For same-receiver cross-day scenarios, we propose an out-of-band (OOB) guided cross-attentive RF-HSTU hybrid model fusing in-band IQ and OOB spectral evidence, achieving $75.0\pm5.3\%$ file-level accuracy on the OSU LoRa dataset, outperforming a CNN-IQ baseline by 20.8 percentage points. For cross-receiver deployment, we diagnose transfer failure and receiver-induced OOB feature entanglement, and introduce RCPA-T target-receiver prototype calibration, reaching $75.0\%$ at $K{=}20$ labeled windows per device under a block-disjoint protocol, far above source-only near-chance performance. We further build an electromagnetic perturbation benchmark and extend open-set unknown-device authentication; Prototype scoring achieves $0.917\pm0.059$ AUROC, clearly outperforming MSP/Energy confidence methods; carrier frequency offset is identified as the strongest failure mode, degrading both known-class classification and unknown rejection. Perturbation-consistency training (EM-CR) is reported as preliminary exploration rather than a main contribution.

The thesis provides reproducible protocols, diagnostic evidence, and honest performance boundaries for LoRa RFFI under complex deployment conditions.

**Keywords:** LoRa; radio-frequency fingerprinting; device authentication; out-of-band spectrum; cross-receiver calibration; open-set authentication; electromagnetic perturbation

---

# 正文


---

# 第 1 章 绪论

## 1.1 研究背景

低功耗广域网络（Low-Power Wide-Area Network, LPWAN）是物联网（Internet of Things, IoT）大规模连接的重要基础设施。其中，LoRa（Long Range）基于 chirp spread spectrum（CSS）物理层，在 Sub-GHz 频段以较低发射功率实现公里级通信，已被广泛应用于智能抄表、环境监测、资产追踪等场景。随着终端设备数量增长，**设备身份认证**成为网络安全与业务可信的前提：只有经过授权的 LoRa 节点才应被网关接纳并处理其上行数据。

传统认证依赖预置密钥、数字证书或与安全模块（如 SE/TPM）配合的密码协议。对于成本敏感、算力与存储受限的 LoRa 终端，纯密码方案在密钥分发、更新与侧信道防护方面面临持续压力。因此，业界与学术界探索**物理层安全**补充手段，其中射频指纹识别（Radio-Frequency Fingerprint Identification, RFFI）通过区分发射机硬件非理想性来实现「设备即身份」，无需在每次通信中交换长密钥，具有部署灵活、与上层协议解耦等特点。

LoRa RFFI 的研究近年来受到关注，但在真实部署中仍面临多重挑战：采集条件随日期与环境变化而发生漂移；换用不同接收机时观测分布显著偏移；复杂电磁干扰与未知设备入网使闭集识别假设不再成立。本文围绕上述挑战，从建模、跨域校准与复杂环境评估三个层面展开研究，目标是在可复现协议下**提高认证鲁棒性**、**诊断失效机理**并**提供开放集评估框架**，而非声称已完全解决 LoRa 设备认证问题。

## 1.2 传统密码认证与物理层认证的互补关系

密码认证在逻辑层保证消息来源与完整性，其安全性建立在密钥保密与协议正确性之上。LoRaWAN 等标准已定义 Join 与重密钥流程，但终端侧实现质量参差不齐，且大规模密钥管理成本高昂。物理层指纹认证可作为**辅助因子**：在网关侧对上行信号进行射频特征分析，与逻辑层凭证交叉验证，用于检测克隆设备、伪造发射机或未登记硬件。

需要明确的是，RFFI 不能替代密码学认证对语义安全与抗重放的保证；本文关注的是**在既定数据集与协议下提升识别与拒识的可靠性**，为后续与 LoRaWAN 安全模块融合提供算法与评估基础。

## 1.3 射频指纹认证的基本思路

射频指纹源于发射链路中的模拟与混合信号非理想性，包括功率放大器非线性、I/Q 不平衡、载波频偏（CFO）、相位噪声、滤波器频率响应差异等。这些特征在设备生产过程中部分固化，难以通过软件完全抹除，因而可用于区分不同发射机。

RFFI 系统通常包含：信号预处理、特征提取或深度嵌入、分类器或距离度量、以及（在认证场景下）阈值判决。闭集识别假设测试设备均属于训练见过的类别；开放集认证则要求对**未知设备**具备拒识能力。本文贯穿两种设定，并在第 5 章重点讨论开放集指标与 embedding-based scorer 的适用性。

## 1.4 LoRa RFFI 面临的三类挑战

### 1.4.1 跨日期与环境变化

同一接收机在不同日期采集的数据，可能因温度漂移、本振老化、天线位置微调及环境多径变化而导致特征分布偏移。同接收机跨日（same-receiver cross-day）是评估时间鲁棒性的标准设定。本文第 3 章针对该问题提出带外频谱引导的 RF-HSTU 混合模型。

### 1.4.2 跨接收机部署失配

新网关入网或接收机更换时，接收端射频前端引入额外的频率响应与噪声特性，使「设备指纹 + 接收机指纹」的联合分布改变。严格 source-only 跨接收机测试下，闭集准确率可降至接近随机水平。第 4 章诊断接收机诱导的 OOB 特征纠缠，并提出 RCPA-T 进行少样本目标接收机校准。

### 1.4.3 复杂电磁扰动与未知设备

现场存在 AWGN、CFO、窄带干扰、相位噪声、I/Q 失衡、滤波器漂移及复合应力等扰动，闭集精度显著退化。同时，认证系统需拒绝未登记设备。第 5 章构建电磁扰动 benchmark，扩展开放集协议，并分析 CFO 等关键失效模式。扰动一致性训练（EM-CR）仅作初步探索，不作为主方法。

## 1.5 本文研究内容

本文以 OSU LoRa 公开数据集及配套实验协议为基础，围绕「带外证据 + 时序建模 + 跨域校准 + 复杂环境评估」展开：

1. 提出 OOB-guided cross-attentive RF-HSTU，融合带内 IQ 与带外谱证据，提升 same-receiver cross-day 闭集识别性能；
2. 系统诊断 cross-receiver 失败机理，揭示 OOB 路径上的 receiver-induced feature entanglement，并提出 RCPA-T 在 block-disjoint 少样本协议下进行目标接收机原型校准；
3. 建立 LoRa RFFI 复杂电磁扰动评估协议，开展闭集鲁棒性、CNN-IQ 对比、开放集认证及 EM 应力下 open-set 实验，论证 embedding-space scoring 的优势并刻画 CFO 失效边界。

## 1.6 主要创新点

**创新点一（第 3 章）：** 提出 OOB-guided cross-attentive RF-HSTU 混合架构，利用 in-band IQ 与 out-of-band spectral evidence 共同建模 LoRa 硬件指纹，在 same-receiver cross-day 设置下文件级准确率达 75.0±5.3%，较 CNN-IQ 提升约 20.8 个百分点。

**创新点二（第 4 章）：** 诊断跨接收机迁移失败，发现 OOB 路径存在接收机诱导的特征纠缠；提出 RCPA-T，利用每设备 K 个带标签目标接收机窗口构造目标原型，在 block-disjoint 协议下 K=20 时达 75.0%，显著优于 source-only 近随机水平。

**创新点三（第 5 章）：** 构建复杂电磁扰动 benchmark 与开放集未知设备认证协议；系统量化六类扰动及混合应力下的退化规律；证明 Prototype / Mahalanobis 等嵌入空间评分优于 MSP / Energy；指出 CFO 同时破坏已知类分类与未知拒识，为当前系统最强 failure mode。

## 1.7 论文结构安排

- **第 2 章** 介绍 LoRa CSS 原理、射频指纹来源、闭集与开放集认证指标及 OSU 数据集与各类 split 协议；
- **第 3 章** 阐述 OOB-guided RF-HSTU 模型、训练评估协议、主结果与消融，并讨论 cross-receiver stress 局限；
- **第 4 章** 分析跨接收机失配与 OOB 纠缠，介绍 RCPA-T 及同协议 baseline，讨论方法假设与局限；
- **第 5 章** 定义电磁扰动模型，报告闭集鲁棒性、CNN 对比、开放集及 EM 下 open-set 结果，并诚实讨论 EM-CR 初步实验；
- **第 6 章** 总结全文工作、创新点与不足，展望未来研究方向。

## 本章小结

本章从 IoT 与 LoRa 部署背景出发，说明了射频指纹认证对传统密码手段的补充价值，归纳了跨日漂移、跨接收机失配与复杂电磁及开放集三类挑战，概述了本文三条研究主线与创新点，并给出了章节安排。全文强调在可复现协议下提高鲁棒性与可评估性，而非宣称已彻底解决 LoRa 设备认证问题。

---

# 第 2 章 相关理论与数据集

## 2.1 LoRa 物理层与 CSS 基本原理

LoRa 采用 chirp spread spectrum：发射端对带宽 \(B\) 内线性调频 chirp 进行调制，通过改变 chirp 起始频率编码符号。接收端通过 de-chirp 与 FFT 完成解扩，具有较好的抗噪与扩频增益。CSS 结构使信号在时域与频域均呈现可辨识的 chirp 形态，为「chirp-aware」深度模型提供结构先验。

本文实验使用 Sub-GHz LoRa 采集数据，采样率与窗口长度与 OSU 数据集设定一致；每个样本为固定长度的复基带 IQ 片段，可同步提取带外（out-of-band, OOB）功率谱作为辅助输入。

## 2.2 射频指纹的物理来源

设备间可区分性主要来自模拟前端非理想性：

| 来源 | 机理简述 | 对观测的影响 |
|------|----------|--------------|
| PA 非线性 | 功放饱和与 AM-AM/AM-PM | 谐波与带外再生 |
| I/Q 不平衡 | 正交调制器增益/相位误差 | 镜像频率与谱不对称 |
| CFO | 本振频率偏差 | IQ 相位旋转、chirp 偏移 |
| 相位噪声 | 本振随机抖动 | 谱线展宽、短时相位扩散 |
| 滤波器响应 | 带宽与滚降差异 | 带边形状与群延迟 |

接收机侧同样引入频率响应、噪声与 ADC 非线性，在跨接收机场景中与设备指纹**耦合**，第 4 章将专门分析 OOB 路径上的接收机纠缠。

## 2.3 闭集识别与认证的区别

**闭集识别（closed-set identification）** 假设测试样本标签空间与训练集相同，评价指标多为准确率、Macro-F1 等。本文在文件级采用 mean-logits voting：同一文件内多窗口 logits 平均后 argmax。

**认证（authentication）** 在开放集设定下还需判决「是否属于已知登记设备」。已知类样本应被接受（低 FRR），未知类应被拒绝（低 FAR）。仅优化闭集 softmax 不足以保证开放集性能，第 5 章比较多种 scoring 函数。

## 2.4 开放集认证常用指标

设得分函数 \(s(x)\) 越大表示更倾向已知类（或越小表示未知，需统一方向）：

- **AUROC**：以已知为正类，得分排序下的 ROC 曲线下面积，综合反映可分性；
- **EER**：FAR 与 FRR 相等时的错误率；
- **FAR / FRR**：在固定阈值下的假接受率与假拒绝率；
- **FPR@95TPR**：在 TPR=95% 时的 FPR，衡量高检出率下的误报水平。

阈值应在**验证集**选定，不得在测试集上调参。本文 open-set 采用 20 known + 4 unknown 设备划分，报告 3 seeds 的均值与标准差。

## 2.5 OSU LoRa 数据集

OSU LoRa 数据集包含多台 LoRa 发射机在不同日期、配置、位置与接收机下的采集记录。每条记录含复 IQ 及元数据（设备 ID、日期、接收机、扩频因子等）。本文主要使用：

- **Cross-day split：** 训练 Day1–3，验证 Day4，测试 Day5；
- **Cross-receiver：** 源接收机 RX1/RX2 训练，目标接收机测试；
- **EM perturbation：** 在测试阶段对 IQ 施加可控合成扰动；
- **Open-set：** 从设备集合中 hold-out 部分 ID 作为 unknown。

具体设备数与文件数以实验 manifest 为准；论文中应附统计表（见 `THESIS_FIGURE_TABLE_LIST.md` Table 2-1，待从 manifest 汇总）。

## 2.6 实验协议概要

### 2.6.1 Cross-day（第 3 章）

- Manifest：`data/paper/cross_day_day1to5_source_only.csv`
- OOB 归一化：zscore（主实验）
- 训练：batch 128，lr 3e-3，80 epochs，5 seeds
- 评估：Day5 test，file-level mean-logits

### 2.6.2 Cross-receiver 与 RCPA-T（第 4 章）

- **Block-disjoint：** support 与 query 窗口来自不重叠的数据块，防止少样本泄漏；
- RCPA-T：冻结主干与源分类器，用 K 个 labeled target windows/device 估计目标原型；
- 对比：source-only、RCPA-S、linear probe、head fine-tuning 等同协议 baseline。

### 2.6.3 EM 与 open-set（第 5 章）

- 闭集 EM：Day5，256 windows/file，六类单扰动 + mixed stress；
- Open-set clean：20 known + 4 unknown，Prototype / Mahalanobis / MSP / Energy；
- Open-set under EM：在 10 种应力条件下重复开放集评估；
- EM-CR：仅 debug 规模，不进入 full training 结论。

## 2.7 本章涉及的主要符号

| 符号 | 含义 |
|------|------|
| \(x_{\mathrm{IQ}}\) | 带内 IQ 窗口 |
| \(x_{\mathrm{OOB}}\) | 带外谱特征 |
| \(K\) | 每设备目标域 labeled 窗口数 |
| CFO norm | 归一化载波频偏强度 |

## 本章小结

本章介绍了 LoRa CSS 与射频指纹物理来源，区分了闭集识别与开放集认证及相应指标，概述了 OSU LoRa 数据集与本文采用的 cross-day、cross-receiver、EM 与 open-set 协议。后续三章分别在上述协议下展开方法与实验，协议边界在各章开头将再次说明以避免混用结论。

---

# 第 3 章 带外频谱引导的 RF-HSTU 鲁棒建模

> 对应成果：Paper 1 / IoTJ 投稿主体  
> 实验数据：`outputs/paper_ready_v3/`  
> 本章不涉及第 4 章 RCPA 与第 5 章 EM/open-set 协议

## 3.1 问题定义

本章关注 **same-receiver cross-day** 闭集设备识别：训练与测试使用同一接收机，但测试日（Day5）与训练日（Day1–3）不同。目标是在时间与环境漂移存在时，仍能稳定区分多台 LoRa 发射机。该设定排除了换接收机带来的域偏移，聚焦「建模层」能否利用带内与带外互补信息提升鲁棒性。

评价指标：文件级准确率（File-Acc）、文件级 Macro-F1（File-F1），以及窗口级指标作参考。Chance level 约为 4.17%（24 类）。

## 3.2 OOB-guided RF-HSTU 模型结构

最终模型记为 **F_cross_attn_chirp_plain**（下文称 Ours），整体为双分支混合架构（见图 3-1，来源 `fig1_model_architecture.pdf`）。

### 3.2.1 CNN Stem（IQ 分支入口）

对复 IQ 进行浅层卷积下采样，得到多尺度时序特征图，作为后续时序建模的输入。CNN stem 负责局部波形模式提取，计算开销适中。

### 3.2.2 RF-HSTU 时序建模

在 stem 输出上堆叠 RF-HSTU（Hierarchical State Space Token Unit）块，对长序列 token 进行层次化状态空间建模，捕获 chirp 跨时间的依赖。相比纯 CNN，RF-HSTU 更适合 LoRa CSS 的长时结构。

### 3.2.3 OOB 分支

对 IQ 计算带外功率谱（或预提取 OOB 特征），经轻量编码器得到 OOB token 序列。带外谱对 PA 非线性、滤波滚降等硬件差异敏感，与带内 chirp 解调路径信息互补。

### 3.2.4 Cross-attention 融合

**不使用**简单 concat，而采用 in-band token 作为 Query、OOB token 作为 Key/Value 的 cross-attention，使融合发生在对齐后的语义空间。消融表明 concat fusion 在跨日下严重 collapse（见 3.5 节）。

### 3.2.5 Chirp-aware Embedding

引入与 LoRa chirp 结构相关的嵌入或位置编码，作为辅助先验。消融显示在 cross-attention 已启用时，chirp 对均值准确率影响有限，但有助于稳定训练。

### 3.2.6 分类头与投票

全局池化后接线性分类器；测试时对同一文件内多窗口 logits 做 **mean-logits voting** 得到文件级预测。

## 3.3 训练与评估协议

| 项目 | 设定 |
|------|------|
| 数据 manifest | `cross_day_day1to5_source_only.csv` |
| Train / Val / Test | Day1–3 / Day4 / Day5 |
| OOB 归一化 | zscore |
| Batch size | 128 |
| Learning rate | 3e-3 |
| Epochs | 80 |
| Seeds | 5 |
| 基线 | CNN-IQ、RF-HSTU（无 OOB） |

所有超参在验证集上选取；测试集仅用于最终报告。

## 3.4 跨日期主结果

表 3-1 汇总主结果（CSV：`table1_cross_day_main.csv`）。

| 模型 | File-Acc (%) | File-F1 (%) |
|------|--------------|-------------|
| CNN-IQ | 54.2±14.2 | 45.6±14.8 |
| RF-HSTU（无 OOB） | 66.7±3.4 | 59.1±4.5 |
| **Ours** | **75.0±5.3** | **67.9±6.8** |

Ours 相对 CNN-IQ 平均提升 **+20.8 pp**；bootstrap 95% CI 约为 [+9.2, +32.5] pp；5 seeds 上为 4 win / 1 tie / 0 loss。Per-seed File-Acc：83.3, 70.8, 70.8, 79.2, 70.8。

图 3-2 展示各 seed 柱状对比。结论：在 same-receiver cross-day 下，OOB-guided cross-attentive RF-HSTU 显著优于 CNN-IQ 与无 OOB 的 RF-HSTU，支持创新点一的核心 claim。

**克制表述：** 提升显著但绝对精度仍受数据集规模与类数限制，尚不能等同于「野外万能识别器」。

## 3.5 消融实验

### 3.5.1 Fusion 与 Chirp（表 3-2）

| Fusion | Chirp | File-Acc (%) |
|--------|-------|--------------|
| concat | × | 18.3±18.6 |
| concat | ✓ | 9.7±2.0 |
| cross-attn | × | 75.0±3.4 |
| cross-attn | ✓ | **75.0±5.3** |

**结论：** cross-attention 是稳定增益来源；concat 在跨日下 collapse；chirp 不改变 cross-attn 均值。

### 3.5.2 无 OOB

RF-HSTU 无 OOB：66.7±3.4%，低于 Ours 75.0%，说明 OOB 分支贡献明确。

## 3.6 部署偏移分析（LOCO）

表 3-3 报告按配置、位置、距离留一（LOCO）的扩展实验（OOB norm 为 ratio，与 3.4 主实验 footnote 不同）。

要点：

- 配置（SF7/8/11）与多数位置/距离设定下 Ours 优于 CNN；
- 室外场景个别 fold CNN 略优；
- 距离 10–20 m 时 Ours 为 20.8–37.5%，CNN 多为 4.2–8.3%。

该实验说明模型对部分部署因子有一定泛化，但绝对精度随 held-out 条件仍显著波动，属于附录级扩展而非主 claim。

## 3.7 跨接收机 Stress Test（局限性与第 4 章动机）

**协议：** strict source-only；验证集为源 RX；测试集为目标 RX；3 seeds；F 使用 ratio OOB norm。

| 方向 | CNN-IQ (%) | Ours (%) |
|------|------------|----------|
| RX1→RX2 | 4.2±0.0 | **18.1±3.9** |
| RX2→RX1 | 23.6±15.3 | 15.3±7.1 |

Chance：4.17%。

**分析：**

- RX1→RX2：Ours 优于 CNN，但 18.1% 仍远低于 cross-day 75%；
- RX2→RX1：方向不对称，CNN 有时更优 → **不能声称 receiver-invariant**；
- OOB 路径在跨 RX 时可能引入接收机谱偏置，加剧失配。

因此，第 3 章方法解决的是 **同接收机跨日鲁棒建模**；strict cross-receiver 需第 4 章 target-side calibration。

## 3.8 边缘部署参考

表 3-4（可选）：CNN-IQ 约 1.16M 参数、2.45 ms；Hybrid Ours 约 47.7K 参数（仅统计部分分支）、1.12 ms（bs=1）。说明混合架构在特定实现下具备边缘推理可行性，完整认证系统部署仍超出本章范围。

## 3.9 本章小结

本章针对 same-receiver cross-day 闭集识别，提出 OOB-guided cross-attentive RF-HSTU。实验表明：（1）cross-attention 融合优于 concat；（2）OOB 与 RF-HSTU 联合将 File-Acc 提升至 75.0±5.3%，显著优于 CNN-IQ；（3）部署 LOCO 扩展显示一定泛化但波动大；（4）strict cross-receiver 下性能接近 chance，且 OOB 可能参与接收机诱导混淆——这直接引出第 4 章的失配诊断与 RCPA-T 校准。

本章 **未** 解决换接收机、复杂电磁扰动与开放集认证问题，相关协议与结论见第 4、5 章。

---

# 第 4 章 跨接收机失配诊断与 RCPA-T 校准

> 对应成果：Paper 2  
> 实验数据：`experiments/cross_receiver_calibration/results/paper2_main/`、`docs/paper2_rcpa/`  
> 本章协议为 block-disjoint cross-receiver，与第 3 章 cross-day、第 5 章 EM 不同

## 4.1 跨接收机问题定义

部署新网关或更换接收机后，观测信号分布因接收端射频前端差异而发生系统性偏移。本章在 **cross-receiver** 设定下研究：源接收机 \(R_s\) 上训练，目标接收机 \(R_t\) 上测试。若仅使用源域分类器（source-only），闭集准确率约 **19–21%**，接近 24 类随机水平（4.17%）。

目标：在**少量目标域标签**可用时，校准分类决策使目标接收机上识别性能可实用化，同时诚实说明方法假设（非 source-free、非新 backbone）。

## 4.2 接收机诱导的 OOB 特征纠缠

### 4.2.1 现象描述

第 3 章表明 OOB 谱对硬件指纹敏感；但在跨接收机时，OOB 同时承载**接收机频率响应与噪声底**信息。设备特征与接收机特征在嵌入空间**纠缠**（entanglement），源域学到的类几何在目标域失效。

### 4.2.2 诊断证据

图 4-1（`fig1_diagnosis_summary.pdf`）汇总四类证据：

1. **OOB spectral bias：** RX1 与 RX2 平均带外谱存在系统差异；
2. **Receiver probe：** 仅用 OOB 嵌入训练接收机二分类，准确率 **72.7%** → OOB 含强 RX 信息；
3. **Embedding distance ratio：** 跨 RX 时 fused 嵌入类内/类间距离比 collapse（如 **0.22**），几何不可分；
4. **Prediction collapse：** top-1 预测质量集中（约 **95.8%**），类间决策边界失效。

对比：CNN-IQ 跨 RX ratio 约 1.25，形态不同，但 source-only 仍 near chance。

**结论：** cross-receiver 失败不仅是「域偏移」泛泛描述，而是 OOB 路径上**接收机诱导特征纠缠**可通过探针与几何指标具体验证。

## 4.3 诊断实验设置

- 嵌入提取：冻结第 3 章训练好的 Ours 主干；
- 探针实验：线性分类器区分 RX1/RX2，分别用 IQ-only、OOB-only、fused 嵌入；
- 统计：类内/类间欧氏距离比、预测熵与 top-1 mass。

详细数值见 `experiments/cross_receiver_diagnosis/`。

## 4.4 RCPA-T 方法

### 4.4.1 符号与组件

- **Frozen backbone：** 与第 3 章一致的 OOB RF-HSTU，参数冻结；
- **Source classifier / source prototype：** 源域训练得到的分类头与每类源原型；
- **Target-receiver prototype：** 在目标接收机上，用每设备 K 个 labeled windows 估计类中心 \(\mu_c^{(t)}\)；
- **推理：** 目标域样本嵌入与 \(\mu_c^{(t)}\) 最近原型分类。

### 4.4.2 RCPA 变体

- **RCPA-S：** 仅源原型，无目标校准；
- **RCPA-T：** 目标原型（本章主方法）；
- **RCPA-B：** 双向或其他消融变体（见表 4-3）。

### 4.4.3 Block-disjoint support / query split

Support 集用于估计目标原型或训练 probe；query 集用于测试。二者在数据块级别**不重叠**，避免少样本场景下的信息泄漏。该协议较严格，有利于辩护 K-shot 结论的可信度。

## 4.5 主实验结果

### 4.5.1 Source-only 与 RCPA-S

Source-only / RCPA-S 约 **15–21%**，与 chance 接近，确认无目标校准时跨 RX 不可用。

### 4.5.2 RCPA-T K-shot 曲线（图 4-2）

Pooled 3 seeds，block-disjoint：

| K（windows/device） | File-Acc (%) |
|---------------------|--------------|
| 5 | **58.3** |
| 10 | **69.4** |
| 20 | **75.0** |

K=20 与第 3 章 cross-day 75.0% 同量级，说明在目标域少量标签下可恢复大部分同接收机性能。**注意：** 这是在已知 K 个目标域标签的前提下，非无监督迁移。

### 4.5.3 消融（表 4-3）

K=5 时 RCPA-T **57.4%** vs RCPA-S **15.3%**，目标原型不可或缺。

## 4.6 同协议 Baseline 对比

在相同 block-disjoint、相同 K 下对比：

| 方法 | K=5 (%) | K=10 (%) |
|------|---------|----------|
| Linear probe | **59.0** | — |
| Head fine-tuning | — | 见 paper2_main |
| **RCPA-T** | **58.3** | **69.4** |

K=5 时 linear probe 略高于 RCPA-T（约 +0.7 pp），在 seed 方差内。RCPA-T 优势在于无需训练新头、原型可解释、与开放集距离度量自然衔接。无标签对齐方法（Mean-shift、CORAL + cls）约 **20–25%**，无效。

## 4.7 方法局限

1. **需要 labeled target windows：** 每设备至少 K 个带标签窗口，非 source-free；
2. **非新 backbone：** 表征来自第 3 章预训练，本章侧重校准策略；
3. **接收机数量有限：** 实验仅 RX1/RX2，外推需谨慎；
4. **块级 disjoint 协议：** 比随机窗口划分更严，数值可能低于宽松协议；
5. **未解决 EM 应力与 open-set：** 校准后模型在 CFO 等扰动下仍会失效（第 5 章）。

## 4.8 本章小结

本章针对 cross-receiver 闭集识别失败，给出可验证的诊断：OOB 路径存在 receiver-induced feature entanglement。提出 RCPA-T，在冻结主干下用 K 个目标域 labeled windows 构造目标接收机原型，block-disjoint 协议下 K=5/10/20 分别达到 58.3%、69.4%、75.0%，显著优于 source-only。同时诚实报告：需目标域标签、K=5 时与 linear probe 接近、仅两接收机验证。

跨接收机校准后，系统仍面临现场复杂电磁扰动与未知设备入网——这构成第 5 章的研究动机。

---

# 第 5 章 复杂电磁扰动与开放集未知设备认证

> 对应实验：commit `f9dbe1c`，分支 `thesis-em-openset`  
> 详细表格：`docs/thesis_chapter5_em_openset/CHAPTER5_TABLES.md`  
> 图表：`docs/thesis_chapter5_em_openset/figures/`  
> **第三创新点定位：** 评估协议 + 开放集认证 + embedding scorer + 失效分析；**非** EM-CR 新模型成功

## 5.1 问题定义

真实 LoRa 部署除跨日与跨接收机外，还面临：

1. **复杂电磁扰动：** AWGN、CFO、窄带干扰（NBI）、相位噪声、I/Q imbalance、滤波器漂移及混合应力；
2. **开放集身份：** 网关需拒绝未登记设备，而非仅在已知类中 argmax。

本章在**第 3 章训练好的 Ours 模型**（same-receiver cross-day，无 EM 训练）上，构建可复现评估协议，回答：

- 各类扰动下闭集识别如何退化？
- OOB RF-HSTU 相对 CNN-IQ 是否在扰动下仍占优？
- 开放集 unknown 拒识应如何评分？
- 扰动是否同时破坏 known 分类与 unknown 拒识？

**协议要点：** Day5 test，256 windows/file，file-level mean-logits；open-set 为 20 known + 4 unknown 设备，阈值在 val 选取；报告 3 seeds mean±std。

## 5.2 复杂电磁扰动建模

在测试阶段对 IQ 施加合成扰动（训练集不变），主要包括：

| 类型 | 参数示例 | 说明 |
|------|----------|------|
| AWGN | SNR 30–50 dB | 加性高斯白噪声 |
| CFO | norm 0.001–0.005 | 载波频偏引起的相位旋转 |
| Narrowband | SIR 10–30 dB | 带内窄带干扰 |
| Phase noise | σ 0.01–0.1 | 本振相位噪声 |
| IQ imbalance | gain/phase 偏差 | 镜像与谱不对称 |
| Filter drift | 滚降变化 | 接收滤波器漂移 |
| Mixed stress | 多扰动组合 | 复合场景 |

扰动强度分档覆盖「轻度—极端」，便于绘制退化曲线（图 5-1）。实现细节见 `experiments/em_robustness_openset/`。

## 5.3 闭集识别下的电磁鲁棒性评估

### 5.3.1 Ours 主结果（seed0，表 5-2）

| 条件 | File-Acc (%) |
|------|--------------|
| Clean | **83.3** |
| AWGN 30 dB | 70.8 |
| AWGN 20 dB | 显著下降 |
| CFO norm ≥ 0.003 | **~4.2** |
| NBI SIR 10 dB | **87.5** |
| Phase noise（大 σ） | 中等下降 |
| IQ imbalance / filter drift | 中等退化 |
| Mixed stress | 接近最差单扰动 |

### 5.3.2 扰动敏感性排序（图 5-6）

**CFO 与强 AWGN** 是对当前系统破坏最强的扰动；**窄带干扰** 在 SIR 10–30 dB 下相对温和（仍约 83–87.5%）。

### 5.3.3 核心结论（闭集）

1. Clean 83.3% 与第 3 章单 seed 峰值一致，说明评估管线与 ckpt 一致（`CORE_CHANGE_AUDIT.md`：默认推理仍 83.33%）；
2. CFO norm ≥ 0.003 时准确率约 **4.2%**，为系统级瓶颈；
3. NBI 10 dB 仍 **87.5%**，相对温和。

## 5.4 CNN-IQ 与 OOB RF-HSTU 对比

表 5-3、图 5-2–5-4。

| 条件 | CNN-IQ (%) | Ours (%) | Δ (pp) |
|------|------------|----------|--------|
| Clean | 62.5 | 83.3 | **+20.8** |
| AWGN 30 dB | 62.5 | 70.8 | +8.3 |
| CFO 0.003 | 4.2 | 4.2 | 0 |
| NBI 10 dB | 29.2 | 87.5 | **+58.3** |

**分析：**

- Ours 在 clean、AWGN 30 dB、NBI 10 dB 下显著优于 CNN-IQ，最大差距在窄带干扰，体现 OOB 路径对部分带内干扰的间接鲁棒性；
- CFO 0.003 下两者均 **~4.2%**，无模型优势 → **物理层结构性失效**，非架构排序问题。

## 5.5 开放集未知设备认证

### 5.5.1 设定

- 20 类 known 设备参与闭集训练；4 类 unknown 设备仅出现在测试；
- Scorer：Prototype distance、Mahalanobis、MSP、Energy；
- 指标：AUROC、EER、FAR、FRR、FPR@95TPR。

### 5.5.2 Clean 结果（3 seeds，表 5-4，图 5-5）

| Scorer | AUROC | EER |
|--------|-------|-----|
| **Prototype** | **0.917±0.059** | **0.0** |
| Mahalanobis | 0.913±0.062 | — |
| Energy | 0.575 | — |
| MSP | 0.425 | — |

**结论：** 嵌入空间 Prototype / Mahalanobis **明显优于** softmax 派生的 MSP / Energy。认证场景应优先采用几何距离评分，而非仅依赖 closed-set 训练后的置信度。

**说明：** 个别 seed AUROC=1.0 与小样本 split 有关，正文以 3-seed 均值为准。

## 5.6 EM stress 下的 open-set 认证

表 5-5、图 5-7–5-9（`openset_under_em_20260628/`）。

Prototype scorer，3 seeds 均值：

| 条件 | AUROC | Known Acc (%) |
|------|-------|---------------|
| Clean | 0.917 | 高 |
| AWGN 30 dB | **0.896** | 仍可用 |
| NBI 10 dB | **0.908** | 高 |
| CFO 0.003 | **0.492** | **3.3** |

**核心结论：**

1. AWGN 30 dB、NBI 10 dB 下 open-set 仍较稳；
2. **CFO 0.003 同时摧毁 known 分类（3.3%）与 unknown 拒识（AUROC 0.492）** — 当前系统最强 failure mode；
3. 开放集问题不能脱离闭集几何：CFO 破坏嵌入结构后，任何阈值均难以兼顾 FAR/FRR。

## 5.7 EM-CR 扰动一致性训练初步分析

EM-CR（EM Consistency Regularization）尝试在 clean 与扰动视图间施加一致性损失，属**初步鲁棒训练探索**，**不作为本章主方法**。

### 5.7.1 Smoke 失败

强 CFO + 全主干微调 + 过长训练：clean **83.3% → 20.8%** 灾难性遗忘。

### 5.7.2 Debug suite（表 5-6，`emcr_debug_20260628/`）

保守设置（冻结主干、head-only、3 epoch）：

| 变体 | Clean (%) | AWGN 30 dB (%) |
|------|-----------|----------------|
| A clean-only FT | ~79.2 | — |
| B EM-Aug | ~79.2 | ~62.5 |
| C weak CFO | — | 70.8 |
| D stopgrad KL | ~79.2 | ~62.5 |

**结论：**

- 保守微调可不崩溃，但 **无稳定鲁棒增益**；
- 简单扰动一致性在小样本与强 CFO 下易导致 clean 退化；
- 后续更适合：课程式扰动、冻结主干、teacher-student、统计风格增强等。

**禁止表述：** 「EM-CR 显著提升鲁棒性」「EM-CR 是第三创新点核心」。

### 5.7.3 协议说明

Debug 使用 64 windows/file，clean 79.2% vs full eval 83.3%，正文需注明协议差异。

## 5.8 本章小结

本章构建 LoRa RFFI **复杂电磁扰动 benchmark** 与 **开放集未知设备认证协议**，系统评估第 3 章 Ours 模型在多种应力下的可靠性边界：

1. **CFO 与强 AWGN** 破坏最强；**NBI** 相对温和；
2. Ours 在 clean、AWGN 30 dB、NBI 10 dB 下优于 CNN-IQ；CFO 0.003 下共同失效；
3. **Prototype / Mahalanobis** 在 open-set 上优于 MSP / Energy；
4. **CFO 同时破坏 known 分类与 unknown 拒识**；
5. **EM-CR** 初步实验未达主方法标准，作 future work，不影响第三创新点（评估协议 + 开放集 + 失效分析）的成立。

全文三条主线至此闭合：第 3 章建模 → 第 4 章跨 RX 校准 → 第 5 章复杂环境与开放集边界。

---

# 第 6 章 总结与展望

## 6.1 全文工作总结

本文围绕「面向复杂部署环境的 LoRa 设备射频指纹鲁棒认证」展开研究。针对物联网低功耗广域网中设备身份可信需求，在 OSU LoRa 数据集及可复现实验协议下，从**时间漂移（跨日）**、**空间失配（跨接收机）**与**复杂电磁环境及开放集身份**三个维度，递进分析并改进 LoRa RFFI 系统的识别与认证可靠性。

全文不追求单一「端到端万能模型」，而是采用**问题分解 + 协议化评估 + 诚实失效分析**的研究范式，使各章 claim 与实验边界清晰可辩护。

## 6.2 创新点回顾

### 6.2.1 创新点一：OOB-guided RF-HSTU（第 3 章）

提出带外频谱引导的 cross-attentive RF-HSTU 混合模型，融合 in-band IQ 与 out-of-band spectral evidence。在 same-receiver cross-day 闭集协议下，文件级准确率 **75.0±5.3%**，较 CNN-IQ **54.2±14.2%** 提升约 **20.8 pp**；消融证实 cross-attention 优于 concat，OOB 分支贡献明确。同时报告 strict cross-receiver stress 下仍 near chance，为第 4 章铺垫。

### 6.2.2 创新点二：跨接收机诊断与 RCPA-T（第 4 章）

诊断 cross-receiver transfer failure，揭示 OOB 路径上 **receiver-induced feature entanglement**（receiver probe 72.7%，距离比 collapse，预测集中）。提出 RCPA-T，在冻结主干下用每设备 K 个 labeled target-receiver windows 构造目标原型；block-disjoint 协议下 K=5/10/20 达 **58.3% / 69.4% / 75.0%**，远高于 source-only ~20%。诚实对比同协议 linear probe（K=5 59.0%），并说明非 source-free。

### 6.2.3 创新点三：复杂电磁扰动与开放集认证（第 5 章）

构建多类型 EM perturbation benchmark；闭集上量化 AWGN、CFO、NBI 等退化规律；扩展 open-set unknown device authentication。Ours clean **83.3%**；CFO ≥0.003 **~4.2%**；NBI 10 dB **87.5%**；Prototype open-set AUROC **0.917±0.059**，优于 MSP **0.425**；CFO 下 known **3.3%** 与 AUROC **0.492** 双崩溃。EM-CR 为 preliminary，不纳入主结论。

## 6.3 实验结果总结

| 维度 | 关键数值 | 含义 |
|------|----------|------|
| Cross-day | 75.0% vs 54.2% | 同 RX 跨日建模有效 |
| Cross-RX source-only | ~20% | 无校准不可用 |
| RCPA-T K=20 | 75.0% | 少样本目标校准可恢复 |
| EM clean | 83.3% | 与 cross-day 峰值一致 |
| EM CFO 0.003 | 4.2% | 系统级瓶颈 |
| Open-set Proto | 0.917 AUROC | 嵌入距离适合认证 |

## 6.4 不足与局限

1. **数据集规模有限：** OSU LoRa 设备数、天数与场景覆盖有限，结论外推需谨慎；
2. **跨接收机仅 RX1/RX2：** 多接收机、多厂商网关未充分验证；
3. **Open-set unknown：** 从已采集设备中 hold-out，非真实野外未知型号；
4. **CFO 鲁棒性不足：** 当前特征与模型均未解决强 CFO，需波形级补偿；
5. **EM-CR 未形成稳定方法：** 扰动一致性训练易遗忘或无效；
6. **认证系统要素不全：** 密钥融合、重放防护、在线阈值管理与安全审计未实现；
7. **第 3–5 章协议各异：** 读者需注意 norm、split、K-shot 等差异，不可混用数值。

## 6.5 未来展望

1. **多接收机、多场景采集：** 扩展 RX 数量与环境，验证 RCPA-T 与诊断指标的可迁移性；
2. **Waveform-level CFO compensation：** 在特征提取前估计并补偿频偏，缓解最强 failure mode；
3. **Receiver-statistics calibration：** 无标签或弱标签下对接收机谱统计做对齐，向 source-free 靠拢；
4. **Open-set 阈值自适应：** 随环境应力动态调整拒识阈值，降低 FAR/FRR 波动；
5. **课程式 EM 增强与 teacher-student：** 替代简单 EM-CR，在冻结主干前提下渐进引入扰动；
6. **与 LoRaWAN 认证体系结合：** 将 RFFI 作为辅助因子嵌入 Join 与会话安全流程；
7. **更大规模预训练与基础模型：** 跨数据集 RF 表征可能提升小样本校准上限。

## 6.6 结束语

本文在可复现协议下，为 LoRa RFFI 提供了从同接收机鲁棒建模、跨接收机少样本校准到复杂电磁与开放集评估的完整研究链条。实验既报告了显著增益，也标定了 CFO 等失效边界与 EM-CR 等未成功探索。希望本工作为后续 LoRa 物理层安全研究提供基准、方法与诚实的经验参考。

## 本章小结

本章总结了全文工作、三项创新点与核心实验数值，分析了数据集、协议与方法上的不足，并展望了 CFO 补偿、多接收机扩展、开放集阈值与系统级部署等方向。硕士论文的学术贡献在于：**提高特定协议下的鲁棒性、提供评估框架、诊断失效机理**，而非宣称已彻底解决 LoRa 设备认证问题。

---

# 附录

- 实验可复现性：见 appendix/experiment_reproducibility.md
- 协议审计：见 appendix/PROTOCOL_AUDIT.md
- 答辩 Q&A：见 appendix/defense_qa.md
- 参考文献：见 references/thesis_refs.bib

