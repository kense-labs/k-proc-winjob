# 有限域契约验证

- 实现提交 `1b974344841503e4bec6d53a8c5cae99fc31a19d`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为进程作业对象容器，强制活动进程配额上限、拒绝重复挂载与已关闭作业挂载，支持一键终止全部成员进程。
- [独立判据及枚举](model.k) 生成 36 个观察值，期望为真的有 5 个，为假的有 31 个。
- 输入边界为作业开关状态、上限 1..3、已有进程数与新 PID 组合，验证配额上限拦截、重复 PID 拒绝与一键清空。
- 契约文件 SHA-256 为 `822c512c183601e69b98786b6f7a5cce93a1be626638dd03089a273deb756ea7`。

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

在临时副本把 `if job.count >= job.max_procs` 改为 `if job.count > job.max_procs` 后，第 23 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
