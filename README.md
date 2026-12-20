# k-vcs-blame

K0928 · 逐行归属 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

源码逐行归属区间提取器，校验 1-based 起止行范围并统计区间内涉及的不同提交数与最近提交 ID。

## 架构与安装

根门面 [`vcs_blame.k`](vcs_blame.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import vcs_blame;`：

```sh
k add kense-labs/k-vcs-blame --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](vcs_blame.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：行归属数组与起止行号组合共 32 组逐行归属查询。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
