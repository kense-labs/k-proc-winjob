# k-proc-winjob

K0139 · 作业对象封装 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

进程作业对象容器，强制活动进程配额上限、拒绝重复挂载与已关闭作业挂载，支持一键终止全部成员进程。

## 架构与安装

根门面 [`proc_winjob.k`](proc_winjob.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import proc_winjob;`：

```sh
k add kense-labs/k-proc-winjob --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](proc_winjob.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：作业开关状态、上限 1..3、已有进程数与新 PID 组合，验证配额上限拦截、重复 PID 拒绝与一键清空。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
