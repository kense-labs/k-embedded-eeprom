# k-embedded-eeprom

K1144 · 非易失配置存储 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

非易失 EEPROM 配置存储，追踪单元擦写寿命上限并在写入相同值时跳过物理擦写以延长寿命。

## 架构与安装

根门面 [`embedded_eeprom.k`](embedded_eeprom.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import embedded_eeprom;`：

```sh
k add kense-labs/k-embedded-eeprom --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](embedded_eeprom.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：地址合法性、当前擦写计数与幂等写入共 36 组 EEPROM 写入校验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
