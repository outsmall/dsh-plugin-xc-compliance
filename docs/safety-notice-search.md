# Finding a relevant product safety notice · 查找同类安全通报

[English](#english) · [中文](#中文) · [Connection guide / 接入指南](../README.md#choose-your-client)

## English

**Can a child reach a loose part?** Look for the same mechanism in a similar product. A matching word alone can point to the wrong design.

- **Magnetic puzzles.** In [A12/0758/16](https://ec.europa.eu/safety-gate-alerts/screen/webReport/alertDetail/211609), small magnets could come loose from a fishing puzzle. Compare how the magnets are retained. A separate [Irish CCPC notice](https://www.ccpc.ie/consumer-advice/product-safety/product-safety-notifications/details/product-safety-information-notice-on-janod-chunky-fruits-and-vegetables-set-magnetic-puzzle) concerns a magnetic fruit and vegetable puzzle. Keep that national notice separate from Safety Gate. A magnetic ball set also matched the keywords, but does not establish how puzzle pieces are secured.
- **Light-up blocks.** In [A12/1514/17](https://ec.europa.eu/safety-gate-alerts/screen/webReport/alertDetail/283929), detaching part of the light unit exposed button batteries. In [SR/03533/25](https://ec.europa.eu/safety-gate-alerts/screen/webReport/alertDetail/10096205), the battery compartment could be opened without tools. Ask for photos of the assembled unit and evidence showing how the exact model keeps batteries inaccessible.

These are historical examples, not findings about the product you plan to sell. Check the linked authority records before relying on them.

## 中文

**孩子能接触到哪些小部件？** 查同类通报时，先对照实物结构，再判断案例能否帮助你向厂家核实问题。

- **磁性拼图**　[A12/0758/16](https://ec.europa.eu/safety-gate-alerts/screen/webReport/alertDetail/211609) 涉及钓鱼拼图的小磁铁松脱。可请厂家说明磁铁如何固定。[爱尔兰 CCPC 的果蔬拼图公告](https://www.ccpc.ie/consumer-advice/product-safety/product-safety-notifications/details/product-safety-information-notice-on-janod-chunky-fruits-and-vegetables-set-magnetic-puzzle) 是成员国资料，须与欧盟 Safety Gate 通报分开标注。同一次还搜到了磁球套装，不能据此判断拼图的固定结构。
- **发光积木**　[A12/1514/17](https://ec.europa.eu/safety-gate-alerts/screen/webReport/alertDetail/283929) 涉及发光部件脱落后可接触纽扣电池。[SR/03533/25](https://ec.europa.eu/safety-gate-alerts/screen/webReport/alertDetail/10096205) 涉及无需工具就能打开电池仓。可请厂家提供实际型号的装配照片及电池防护验证资料。

历史通报帮助确定核对重点。请打开原文复核，不能直接据此判定自己的商品有同样问题。

## MCP examples · 调用示例

Tested with the connected XC research tool `search_risk_cases` against saved records. Use the fields supported by your client. Each block below is one argument object. No model selection was tested here.

以下两组参数分别用于磁性拼图和发光积木。已连接的 XC 检索工具使用历史资料，本次为直接调用。


```json
{
  "query": "magnetic puzzle magnets",
  "required_groups": [
    "puzzle|jigsaw",
    "magnet|magnetic"
  ],
  "limit_per_source": 2
}
```


```json
{
  "query": "building blocks button battery",
  "required_groups": [
    "blocks|bricks|building block",
    "button battery|button batteries|button cell|coin cell"
  ],
  "limit_per_source": 2
}
```

Use one group per concept and separate alternatives with `|`. Keep agency names out of required terms. When a specific notification is requested, use its complete identifier instead. Check the product, risk and URL on the same record. Report an incomplete lookup separately from a completed search with no matches.

每组只放一个概念，同义词用 `|` 分隔。不要把机构名称当成商品必含词。指定通报时直接使用完整编号。品名、风险和链接须来自同一条记录。查询未完成和查完没有匹配要分开说明。
