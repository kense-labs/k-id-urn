# 统一资源名称接口草案

建议导入名为 `id_urn`。以下为讨论用伪签名，未承诺 K ABI。

```text
parse_urn(s: const u8[:], out: UrnParts&) -> i64
is_valid_urn(s: const u8[:]) -> bool
nid_slice(s: const u8[:], p: UrnParts) -> const u8[:]
nss_slice(s: const u8[:], p: UrnParts) -> const u8[:]
format_urn(nid: const u8[:], nss: const u8[:], out: u8[>..]&) -> i64
urn_eq(a: const u8[:], b: const u8[:]) -> bool
urn_diagnostic(rc: i64) -> const u8[:]
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 标识参数与数据源，首个夹具使用「为统一资源名称构造最小有效标识参数与数据源，调用 parse_urn。对照组覆盖固定输入和两种数据长度」 |
| 成功 | 返回标识或采样结果，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。熵源或输入不足时不返回伪造结果 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
