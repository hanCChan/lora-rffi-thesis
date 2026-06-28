# 三章实验协议审计（PROTOCOL_AUDIT）

**目的：** 防止第 3 / 4 / 5 章协议混用、claim 越界。  
**冻结 commit：** 第 5 章 `f9dbe1c`；写作包 `b4f50f1` / 正式化 `待本次 commit`。

---

## 第 3 章：OOB-guided RF-HSTU

| 项 | 协议 |
|----|------|
| 问题 | Same-receiver **cross-day** 闭集识别 |
| 数据 split | Train **Day1–3**，Val **Day4**，Test **Day5** |
| 接收机 | 单一接收机（manifest `receiver=0`） |
| 训练 | Source-only，**无**目标域校准 |
| OOB 归一化 | 主实验 **zscore**；cross-RX stress / 部分 LOCO 为 **ratio**（须 footnote） |
| 评估 | File-level **mean-logits voting**；5 seeds |
| Chance | 24 类 ≈ **4.17%** |
| 主 claim | Cross-day 75.0% vs CNN 54.2% |

### 明确不是

- ❌ 不是 cross-receiver 主结论章
- ❌ 不是 open-set 认证
- ❌ 不是 EM 扰动训练或评估主章
- ❌ cross-receiver stress（~18%）仅为 **limitation**，不能当作主结果

---

## 第 4 章：Cross-receiver + RCPA-T

| 项 | 协议 |
|----|------|
| 问题 | **Cross-receiver** 闭集识别 + 少样本目标校准 |
| 方向 | RX1↔RX2（双向） |
| Split | **Block-disjoint** support / query（块级不重叠） |
| 校准 | 每设备 **K** 个 **labeled** target-receiver windows |
| 方法 | **RCPA-T**（冻结主干 + 目标原型）；非新 backbone |
| Baseline | Source-only、RCPA-S、linear probe、head FT、CORAL、mean-shift、TTA |
| 主 claim | K=5/10/20 → 58.3% / 69.4% / 75.0%（pooled） |

### 明确不是

- ❌ **不是 source-free**（使用目标域标签构造原型）
- ❌ 不是 same-receiver cross-day 协议（数值不可与第 3 章 75% 直接混谈「同一设置」）
- ❌ 不是 EM 扰动或 open-set 章
- ❌ linear probe K=5（59.0%）略高于 RCPA-T（58.3%）须诚实报告

---

## 第 5 章：EM + Open-set

| 项 | 协议 |
|----|------|
| 问题 | 复杂电磁环境下闭集鲁棒性 + **开放集未知设备认证** |
| 模型 | 第 3 章训练好的 **Ours**（**无** EM 专项训练作为主方法） |
| 闭集 eval | **Day5** test；**256 windows/file**；mean-logits voting |
| Open-set | **20 known + 4 unknown** 设备；**3** unknown split seeds |
| 阈值 | 在 **验证集** 选取，不用测试集调参 |
| Scorer | Prototype、Mahalanobis、MSP、Energy |
| EM | 测试阶段合成 AWGN、CFO、NBI、相位噪声、IQ、filter drift、mixed |
| 主 claim | CFO 最强失效；Proto AUROC 0.917；EM-CR **非主方法** |

### 明确不是

- ❌ 不是 cross-receiver 实验章
- ❌ 不是 RCPA-T 校准章
- ❌ **EM-CR 不是成功主方法**（smoke 崩溃；debug 无稳定增益）
- ❌ open-set unknown 为 **hold-out 已采集设备**，非野外未知型号

---

## 跨章数值对照（禁止错误对比）

| 数值 | 章 | 协议差异 |
|------|-----|----------|
| 75.0% | Ch3 cross-day | 同 RX，Day5 test |
| 75.0% | Ch4 RCPA-T K=20 | 跨 RX，需 K 标签，block-disjoint |
| 83.3% | Ch5 EM clean | 同 RX Day5，**256 win/file**，单 seed |
| 75.0%（Ch3 per-seed） | Ch3 | 单 seed 峰值可与 Ch5 clean 不同，因窗口数与 seed |

---

## 审计结论

| 检查项 | 状态 |
|--------|------|
| 三章协议边界已在正文草稿中分章声明 | ✅ |
| EM-CR 降级为 preliminary | ✅ |
| 图表清单按章分目录 | ✅（`assets/figures/ch03–05`） |
| 术语统一表 | ✅ `references/TERMINOLOGY.md` |

**结论：** 可进入排版阶段；写作时每章开头应重复关键协议一句，避免评审混淆。
