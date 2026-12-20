# 有限域契约验证

- 实现提交 `a9f9edd04deced042775c6f4d595c9bb53c3e8ee`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为Weaviate 混合语义检索器，按 alpha(0..100) 融合向量分与关键词分，结合类目与确定度阈值筛选对象。
- [独立判据及枚举](model.k) 生成 36 个观察值，期望为真的有 18 个，为假的有 18 个。
- 输入边界为alpha 0/50/100/120、certainty 0/50/80 与类目过滤 0..2 共 36 组语义查询。
- 契约文件 SHA-256 为 `b1ce609b3a75ffec79f86a852662c76e0b637e4d953d7c5cf5d94a11bf3605df`。

## 结果

```text
states: 71 generated, 36 distinct, 0 left on queue, depth 2
actions (times enabled): Done=35 Evaluate=35
VERDICT: PASS
states: 73 generated, 37 distinct, 0 left on queue, depth 2
actions (times enabled): Done=36 Evaluate=36
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if req_id <= 0 || alpha < 0 || alpha > 100 || certainty < 0 || certainty > 100 {` 改为 `    if req_id <= 0 || alpha < 0 || alpha >= 100 || certainty < 0 || certainty > 100 {` 后，第 18 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
