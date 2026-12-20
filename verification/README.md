# 有限域契约验证

- 实现提交 `b006969da9805167b8160c4127c8c46b761480a6`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为心跳阈值故障检测器，校验 0 < suspect_ms < dead_ms 与单调时间，将对端判定为 ALIVE(0)/SUSPECT(1)/DEAD(2)。
- [独立判据及枚举](model.k) 生成 21 个观察值，期望为真的有 12 个，为假的有 9 个。
- 输入边界为怀疑阈值 2、死亡阈值 2..4 与心跳间隔 -1..6 共 32 组故障检测判定。
- 契约文件 SHA-256 为 `db7c6a5cec739b5fb6dd1f28e8cc95032522d9d8c8e821cbd28883a29c633429`。

## 结果

```text
states: 41 generated, 21 distinct, 0 left on queue, depth 2
actions (times enabled): Done=20 Evaluate=20
VERDICT: PASS
states: 43 generated, 22 distinct, 0 left on queue, depth 2
actions (times enabled): Done=21 Evaluate=21
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if elapsed >= dead_ms {` 改为 `    if elapsed > dead_ms {` 后，第 11 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
