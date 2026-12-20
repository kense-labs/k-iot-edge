# k-iot-edge

K1879 · 本地规则求值 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

边缘本地规则滞回求值器，带死区迟滞防抖 (threshold + deadband 触发、threshold - deadband 复位)，拒绝负死区。

## 架构与安装

根门面 [`iot_edge.k`](iot_edge.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import iot_edge;`：

```sh
k add kense-labs/k-iot-edge --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](iot_edge.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：死区配置、先前激活态与当前读数共 16 组边缘规则滞回求值验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
