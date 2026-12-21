# Check a product with one MCP connection

[中文](#zh) · [Check on the web instead](https://xiaochucompliance.com/agent-check?lang=en#own-product-precheck)

In an assistant that supports remote Streamable HTTP, add this URL once. No Xiaochu account, API key or upload is needed. Your AI provider may charge for usage.

`https://xiaochucompliance.com/mcp/combined?lang=en`

Already using a research or precheck connection? Keep it if it meets your needs. The combined connection exposes all seven tools. Try it in a fresh project first. Keep separate connections for narrower permissions. Tool names may have a different prefix, so check any automation before switching.

> I’m buying cotton pencil cases for adults to sell in Germany. What should I ask the supplier before ordering? You can send just these public facts for a free product check. Explain why you need any extra details.

Look for a successful `assess_product_intake` call. A connected status alone does not show that the assistant used it. Confirm known facts and ask about one missing detail at a time. The result helps identify missing evidence and does not certify compliance.

<a id="zh"></a>

## 在自己的 AI 中检查商品

[直接在网页上检查](https://xiaochucompliance.com/agent-check?lang=zh#own-product-precheck) · [千问办公设置](qwen-work.md)

支持远程 Streamable HTTP 的助手，只添加一次以下地址即可。无需霄楚账号、密钥或文件。AI 平台可能单独收费。

`https://xiaochucompliance.com/mcp/combined?lang=zh`

现有连接能用就保留。统一连接开放七项工具，若只需其中一部分，请沿用原来的独立连接。建议在新项目试用，避免同一工具重复出现。已有自动化还需核对工具名前缀。

> 我想采购成人用的棉布笔袋卖到德国。下单前该向供应商确认什么？可以把这些公开信息用于免费初筛。需要补充信息时，请告诉我原因。

在工具记录中确认 `assess_product_intake` 已成功返回。只显示连接成功时，不能确定助手已做初筛。已知事实无需反复回答，每次只补一项。初筛帮助找出资料缺口，不代表获准销售。

## Choose a tool · 按问题选择

| Question · 需求 | Tool |
| --- | --- |
| Product gaps · 商品缺什么资料 | `assess_product_intake` |
| Legal text and version · 法规条文与版本 | `search_legal_sources` |
| Historical alerts · 历史安全通报 | `search_risk_cases` |
| Application documents · 办理资料清单 | `get_document_checklist` |
| Product categories · 产品分类 | `get_product_categories` |
| Annual estimate · 年费估算 | `get_annual_budget` |
| Service scope · 服务范围 | `get_service_info` |

Use only public product facts with permission. Never send private documents or identifiers. Check the date of each legal snapshot. A similar alert does not establish a recall of your item.

经同意后只传公开商品事实，不传私人文件或识别码。请核对法规快照日期。同类产品的通报不能证明您的商品被召回。

## Kimi Code · 中文示例

For an empty Kimi Code configuration, use this in `mcp.json`. For English, change only `lang=zh` to `lang=en`. In an existing configuration, merge the entry without replacing other servers.

空配置可直接使用下例。已有其他服务时只合入 `xc-combined`，不要覆盖原配置。

```json
{
  "mcpServers": {
    "xc-combined": {
      "url": "https://xiaochucompliance.com/mcp/combined?lang=zh",
      "enabledTools": [
        "get_service_info",
        "get_document_checklist",
        "get_annual_budget",
        "get_product_categories",
        "assess_product_intake",
        "search_risk_cases",
        "search_legal_sources"
      ]
    }
  }
}
```

## DeepSeek Harness · 中文示例

Save as `xc-combined-zh.yml` in a new folder. For a session without existing Xiaochu connections, run the following command. Restart without the patch to go back.

在新文件夹保存为 `xc-combined-zh.yml`，在未启用其他霄楚连接的会话中使用。下次启动去掉该参数即可恢复。

```json
[
  {
    "insert": [
      {
        "id": "xc-combined-session",
        "config": {
          "serverName": "xc-combined",
          "transport": "streamable-http",
          "url": "https://xiaochucompliance.com/mcp/combined?lang=zh",
          "headers": {},
          "expandTemplates": false,
          "reconnect": {
            "enabled": false
          },
          "startupTimeoutMs": 20000,
          "toolCallTimeoutMs": 20000,
          "closeTimeoutMs": 4000,
          "failOnStartupError": true
        },
        "name": "@deepseek-ai/dsh-mcp-client"
      }
    ]
  }
]
```

```powershell
dsh.cmd --profile web --patch ./xc-combined-zh.yml
```

Tested in isolated Windows sessions with Kimi Code 2.9.1 and DeepSeek Harness 0.2.2-rc.5 using scripted calls. Automatic tool selection depends on your assistant.

在 Windows 隔离环境中以指定调用验证了上述两个版本。助手是否自主选择工具取决于实际使用环境。
