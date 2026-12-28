# Finding a relevant product safety notice · 查找同类安全通报

[English](#english) · [中文](#中文) · [Connection guide / 接入指南](../README.md#choose-your-client)

## English

**Can a child reach a loose part?** Look for the same mechanism in a similar product. A matching word alone can point to the wrong design.

- **Magnetic puzzles.** In [A12/0758/16](https://ec.europa.eu/safety-gate-alerts/screen/webReport/alertDetail/211609), small magnets could come loose from a fishing puzzle. Compare how the magnets are retained. A separate [Irish CCPC notice](https://www.ccpc.ie/consumer-advice/product-safety/product-safety-notifications/details/product-safety-information-notice-on-janod-chunky-fruits-and-vegetables-set-magnetic-puzzle) concerns a magnetic fruit and vegetable puzzle. Keep that national notice separate from Safety Gate. A magnetic ball set also matched the keywords, but does not establish how puzzle pieces are secured.
- **Light-up blocks.** In [A12/1514/17](https://ec.europa.eu/safety-gate-alerts/screen/webReport/alertDetail/283929), detaching part of the light unit exposed button batteries. In [SR/03533/25](https://ec.europa.eu/safety-gate-alerts/screen/webReport/alertDetail/10096205), the battery compartment could be opened without tools. Ask for photos of the assembled unit and evidence showing how the exact model keeps batteries inaccessible.

**Ordering hair dryers?** Two notices cite electric shock, but they point to different checks before placing an order.

- [SR/04386/25](https://ec.europa.eu/safety-gate-alerts/screen/webReport/alertDetail/10096984) concerns wire insulation inside the BASU-1601 switches. Ask the supplier to identify the switch assembly for your model and show the corresponding insulation test results.
- [A12/01618/23](https://ec.europa.eu/safety-gate-alerts/screen/webReport/alertDetail/10008765) concerns power cord anchorage. Compare the cord fixing on the sample with the tested design, then ask for the cord pull test record.

**Ordering string lights advertised for outdoor use?** Check the plug's suitability for the stated exposure and whether the tested insulation covers the exact assembly you plan to sell. Safety Gate [A12/00516/22](https://ec.europa.eu/safety-gate-alerts/screen/webReport/alertDetail/10005207?lang=en) describes electric shock risk in model EK-04 and removal of its marketplace listing. The [Irish CCPC notice](https://www.ccpc.ie/consumer-advice/product-safety/product-safety-notifications/details/shein-recalls-g40-led-outdoor-string-lights-sold-on-shein-marketplace) separately records a recall of a different model, HJ-15L, for electric shock and fire risks. Keep the actions and models with their own sources.

These are historical examples, not findings about the product you plan to sell. Check the linked authority records before relying on them.

## 中文

**孩子能接触到哪些小部件？** 查同类通报时，先对照实物结构，再判断案例能否帮助你向厂家核实问题。

- **磁性拼图**　[A12/0758/16](https://ec.europa.eu/safety-gate-alerts/screen/webReport/alertDetail/211609) 涉及钓鱼拼图的小磁铁松脱。可请厂家说明磁铁如何固定。[爱尔兰 CCPC 的果蔬拼图公告](https://www.ccpc.ie/consumer-advice/product-safety/product-safety-notifications/details/product-safety-information-notice-on-janod-chunky-fruits-and-vegetables-set-magnetic-puzzle) 是成员国资料，须与欧盟 Safety Gate 通报分开标注。同一次还搜到了磁球套装，不能据此判断拼图的固定结构。
- **发光积木**　[A12/1514/17](https://ec.europa.eu/safety-gate-alerts/screen/webReport/alertDetail/283929) 涉及发光部件脱落后可接触纽扣电池。[SR/03533/25](https://ec.europa.eu/safety-gate-alerts/screen/webReport/alertDetail/10096205) 涉及无需工具就能打开电池仓。可请厂家提供实际型号的装配照片及电池防护验证资料。

**准备采购吹风机，样品要重点查哪里？** 两款吹风机的通报都提到触电，问题却出在不同位置。

- [SR/04386/25](https://ec.europa.eu/safety-gate-alerts/screen/webReport/alertDetail/10096984) 涉及 BASU-1601 开关内部导线绝缘。请供应商标出同型号开关的内部结构，并指出检测报告中对应的绝缘测试结果。
- [A12/01618/23](https://ec.europa.eu/safety-gate-alerts/screen/webReport/alertDetail/10008765) 涉及电源线固定。先核对样品和报告使用的固定结构是否相同，再看电源线拉力测试记录。

**准备采购户外灯串？** 请厂家核对插头是否适合所宣称的使用环境，并确认绝缘测试覆盖拟售的实际型号。Safety Gate [A12/00516/22](https://ec.europa.eu/safety-gate-alerts/screen/webReport/alertDetail/10005207?lang=en) 涉及 EK-04 的触电风险，通报所列措施为平台下架。[爱尔兰 CCPC 公告](https://www.ccpc.ie/consumer-advice/product-safety/product-safety-notifications/details/shein-recalls-g40-led-outdoor-string-lights-sold-on-shein-marketplace) 涉及另一型号 HJ-15L 的触电和火灾风险，措施为召回。引用时把两款型号和各自措施分开。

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

### Hair dryer and electric shock · 吹风机与触电

Use this only when the user specifies electric shock. For a general safety search, leave out the hazard. 仅在用户明确询问触电时限定这一风险。泛查时保留其他风险的可能性。

```json
{
  "query": "hair dryer electric shock",
  "required_groups": [
    "hair dryer|hairdryer|sèche-cheveux|sèche cheveux",
    "electric shock|electrocution|choc électrique|électrocution"
  ],
  "limit_per_source": 2
}
```

### USB wall charger recalls · USB 墙充召回

“Have any USB wall chargers been recalled for electric shock?” Keep both **USB** and **recall** in the search. A phone sold with a charger is only a lead unless the notice identifies the charger and confirms the action.

“有没有 USB 墙充因触电风险被召回？”检索时保留 **USB** 和**召回**两个条件。如果通报只提到手机附带充电器，先核对充电器类型和处置措施，再决定能否引用。

```json
{
  "query": "USB charger electric shock recall",
  "required_groups": [
    "USB",
    "charger|adapter|adaptor",
    "electric shock|electrocution",
    "recall|recalled"
  ],
  "limit_per_source": 2
}
```

Check the measures in the original notice. [EU Safety Gate A11/00162/24](https://ec.europa.eu/safety-gate-alerts/screen/webReport/alertDetail/10092413) identifies the EZRA HC57 USB wall charger. Inadequate insulation could expose users to electric shock. The record lists both withdrawal from the market and recall from consumers. Withdrawal alone does not establish a recall. Cite an Irish CCPC notice under its own name.

打开原通报核对处置措施。上面的欧盟 Safety Gate 通报涉及 EZRA HC57 USB 墙充，绝缘不足可能导致触电。通报同时列出撤市和从消费者手中召回。只查到撤市时，不能据此认定已召回。引用爱尔兰 CCPC 公告时，请标明实际来源。
