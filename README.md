# k-db-weaviate

K0658 · 语义搜索接口 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

Weaviate 混合语义检索器，按 alpha(0..100) 融合向量分与关键词分，结合类目与确定度阈值筛选对象。

## 架构与安装

根门面 [`db_weaviate.k`](db_weaviate.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import db_weaviate;`：

```sh
k add kense-labs/k-db-weaviate --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](db_weaviate.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：alpha 0/50/100/120、certainty 0/50/80 与类目过滤 0..2 共 36 组语义查询。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
