# k-distributed-failure

K0800 · 故障检测器 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

心跳阈值故障检测器，校验 0 < suspect_ms < dead_ms 与单调时间，将对端判定为 ALIVE(0)/SUSPECT(1)/DEAD(2)。

## 架构与安装

根门面 [`distributed_failure.k`](distributed_failure.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import distributed_failure;`：

```sh
k add kense-labs/k-distributed-failure --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](distributed_failure.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：怀疑阈值 2、死亡阈值 2..4 与心跳间隔 -1..6 共 32 组故障检测判定。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
