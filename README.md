# k-stats-sketch

K1660 · 基数估计 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

HyperLogLog 寄存器调和平均基数估计器，校验桶精度 p ∈ [2, 6] 并满足幂等性（重复键不增高寄存器值）。

## 架构与安装

根门面 [`stats_sketch.k`](stats_sketch.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import stats_sketch;`：

```sh
k add kense-labs/k-stats-sketch --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](stats_sketch.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：桶精度 p、重复元素与独立元素集合共 24 组状态。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
