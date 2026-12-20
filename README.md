# k-id-urn

K0192 · 统一资源名称 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

RFC 8141 统一资源名称(urn:<NID>:<NSS>)解析器，校验大小写无关 urn 前缀、2..32 字符 NID 语法与非空合法 NSS。

## 架构与安装

根门面 [`id_urn.k`](id_urn.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import id_urn;`：

```sh
k add kense-labs/k-id-urn --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](id_urn.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：枚举合法 URN、1 字符非法 NID、非法首尾连字符、空 NSS 与非法空格字符样本，验证切片边界与拒绝规则。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
