# 启发式寻路接口草案

建议导入名为 `graph_astar`。以下为讨论用伪签名，未承诺 K ABI。

```text
search_path(input, options) -> Result
astar_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 节点边集与参数，首个夹具使用「为启发式寻路构造最小有效节点边集与参数，调用 search_path。对照组覆盖单节点、非连通图和环」 |
| 成功 | 返回图结构或计算结果，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。不存在的节点返回明确诊断 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
