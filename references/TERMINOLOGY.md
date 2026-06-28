# 全文术语表（TERMINOLOGY）

本文统一采用以下中文译法；英文缩写首次出现须给出中文全称。

| 英文 / 缩写 | 中文统一译法 | 说明 |
|-------------|--------------|------|
| LoRa | 远距离低功耗无线通信技术（LoRa） | 不单独译“长距离” |
| LPWAN | 低功耗广域网络 | |
| LoRaWAN | LoRa 广域网络协议 | |
| IoT | 物联网 | |
| RFFI | 射频指纹识别 | Radio-Frequency Fingerprint Identification |
| RF fingerprint authentication | 射频指纹认证 | 强调认证场景时用 |
| device authentication | 设备认证 | |
| in-band | 带内（信号/特征） | |
| OOB / out-of-band | 带外（频谱/特征） | |
| IQ | IQ 基带信号 | 不写“I/Q 信号”混用 |
| CSS | chirp 扩频 | Chirp Spread Spectrum |
| chirp | 线性调频 chirp | |
| PA nonlinearity | 功率放大器非线性 | |
| I/Q imbalance | I/Q 不平衡 | |
| CFO | 载波频偏 | Carrier Frequency Offset |
| phase noise | 相位噪声 | |
| narrowband interference (NBI) | 窄带干扰 | |
| filter drift | 滤波器漂移 | |
| EM perturbation | 电磁扰动 | |
| mixed stress | 混合电磁应力 | |
| cross-day | 跨日期 | |
| cross-receiver | 跨接收机 | |
| receiver mismatch | 接收机失配 | |
| receiver-induced feature entanglement | 接收机诱导特征纠缠 | 第 4 章核心术语 |
| domain shift | 域偏移 | |
| source-only | 仅源域（训练） | 无目标域适配 |
| source-free | 无源域适应 | 本文 RCPA-T **不是** source-free |
| block-disjoint | 块级不相交划分 | support/query 无块重叠 |
| K-shot / K labeled windows | 每设备 $K$ 个带标签窗口 | |
| RCPA | 接收机校准原型适配 | Receiver-Calibrated Prototype Adaptation |
| RCPA-T | 目标接收机原型校准（RCPA-T） | Target-receiver prototype |
| RCPA-S | 源接收机原型（RCPA-S） | Source prototype baseline |
| frozen backbone | 冻结主干网络 | |
| prototype | 类原型 / 原型 | 嵌入空间类中心 |
| linear probe | 线性探针 | 冻结主干 + 线性分类头 |
| head fine-tuning | 分类头微调 | |
| closed-set identification | 闭集识别 | |
| open-set authentication | 开放集认证 | |
| unknown device rejection | 未知设备拒识 | |
| known device | 已知（登记）设备 | |
| unknown device | 未知（未登记）设备 | |
| MSP | 最大 Softmax 概率 | Maximum Softmax Probability |
| Energy score | 能量分数 | |
| Prototype distance | 原型距离 | 嵌入到类原型的距离 |
| Mahalanobis distance | 马氏距离 | |
| AUROC | 受试者工作特征曲线下面积 | |
| EER | 等错误率 | Equal Error Rate |
| FAR | 误接受率 | False Accept Rate |
| FRR | 误拒绝率 | False Reject Rate |
| FPR@95TPR | 在真阳性率 95\% 时的假阳性率 | |
| File-level accuracy | 文件级识别准确率 | 原 File-Acc |
| Macro-F1 | 宏平均 F1 | |
| mean-logits voting | logits 均值投票 | 同文件多窗口 logits 平均 |
| EM-CR | 电磁扰动一致性正则 | 初步探索，非主方法 |
| failure mode | 失效模式 | |
| chance level | 随机猜测水平 | 24 类约 4.17\% |
| deployment shift | 部署偏移 | 配置/位置/距离等 |

## 图题表题规范

- 图题、表题以中文为主；坐标轴可保留英文缩写并在图注说明。
- 示例：「图 5-3 闭集识别在电磁扰动下的退化曲线（文件级识别准确率）」

## 避免混用

| 不推荐 | 推荐 |
|--------|------|
| 完全解决认证问题 | 提高鲁棒性 / 提供评估协议 |
| EM-CR 显著提升鲁棒性 | EM-CR 初步探索未达主方法标准 |
| source-free 跨接收机 | 少样本目标接收机校准（RCPA-T） |
| 第 3 章跨接收机主结果 | 第 3 章 cross-receiver **limitation** |
