# k-observe-console

K0835 · 彩色控制台输出 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

彩色控制台日志输出器，按最小日志级别过滤事件并在 TTY/管道模式下切换 ANSI 级别着色，统计已输出与已过滤条数。

## 架构与安装

根门面 [`observe_console.k`](observe_console.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import observe_console;`：

```sh
k add kense-labs/k-observe-console --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](observe_console.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：事件级别 0..5、最小阈值 0..4 与 TTY 开关共 48 组日志输出判定。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
