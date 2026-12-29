<a id="free-eu-product-compliance-check-for-minimax-code"></a>

# GPSR Listing & Label Gap Check · Free EU Product Compliance Check for MiniMax Code

**by Xiaochu Compliance**

Preparing a product for Europe? Start with the [free web check](https://xiaochucompliance.com/agent-check?lang=en&utm_source=dsh-plugin&utm_medium=docs&utm_campaign=gpsr_listing#own-product-precheck). Enter the product name and intended use. Add materials if known. No sign-in, file upload or plugin is needed for the web check.

## Plugin and MCP

The [community pull request](https://github.com/MiniMax-AI/MiniMax-Code-Plugins/pull/81) for MiniMax Code is awaiting upstream review. We have not confirmed a listing in MiniMax's official marketplace, and a local discovery check does not mean the plugin is listed there. The seven-tool candidate has not been published through that review.

For hosts that support a remote Streamable HTTP MCP server, the public connection is `https://xiaochucompliance.com/mcp/combined?lang=en` (use `lang=zh` for Chinese). No API key is required for this public endpoint. The host decides whether to select a tool. Check its tool list before relying on a particular function.

The tools cover preliminary product screening, product categories, legal excerpts, historical safety alerts, document checklists, annual fee estimates and service scope. Try: “I plan to sell a rechargeable desk lamp in Germany. What should I check before ordering, and why?” Share only public product facts. Results are preliminary; have a qualified person review them. Your AI provider may charge for usage.

### Add the seven-tool check to a project

In a MiniMax Code build that supports [project MCP settings](https://github.com/MiniMax-AI/minimax-code/blob/main/packages/local-runtime-v2/docs/project-mcp.md), merge this entry into `.mcp.json` in the session's main project folder. Keep the other entries. Choose `lang=en` or `lang=zh` on this one connection. The server needs no credentials. Use `/mcp xc-compliance` to inspect its configuration and status.

Use the `mcode` launcher from the official installation. An isolated MiniMax Code 0.8.8 session using a scripted local model loaded all seven read-only tools and completed one public service-info call. A normal session requires MiniMax sign-in. Automatic selection by a live model has yet to be verified.

```json
{
  "mcpServers": {
    "xc-compliance": {
      "type": "http",
      "url": "https://xiaochucompliance.com/mcp/combined?lang=en"
    }
  }
}
```

项目配置：支持项目级 MCP 的 MiniMax Code 可在会话主项目目录的 `.mcp.json` 合并以上条目，保留其他服务。简中将 URL 改为 `lang=zh`；用 `/mcp xc-compliance` 查看。使用 MiniMax 官方安装提供的 `mcode` 启动器。以 0.8.8 在隔离配置和本地脚本模型下实测，宿主加载七项只读工具，一次公开服务信息调用成功。正式会话需要 MiniMax 登录，真实模型自主调用待验证。也可先用上方免登录网页。

### Confirm the check actually ran

Look for a successful `assess_product_intake` entry in the tool activity. A research result or a written answer alone does not confirm a product check. If no product check ran, use the free web check above or verify that the host exposes `assess_product_intake` before sharing any details. If you only want the web link, do not send product details to a tool.

## 中文

**GPSR 商品页与标签缺项检查。** [官网免费检查](https://xiaochucompliance.com/agent-check?lang=zh&utm_source=dsh-plugin&utm_medium=docs&utm_campaign=gpsr_listing#own-product-precheck)填写商品名称和用途，材质按已知补充，无需登录、上传文件或安装插件。提交到 MiniMax 社区插件仓库的 [PR #81](https://github.com/MiniMax-AI/MiniMax-Code-Plugins/pull/81) 仍待审核，是否收录到官方市场尚未核实。隔离环境识别成功不代表已上架。

支持远程 Streamable HTTP 的宿主可连接 `https://xiaochucompliance.com/mcp/combined?lang=zh`。连接后先核实际工具列表，再询问适用法规、缺项原因、历史通报、资料清单或年费。只分享可公开的产品事实；初筛需要人工复核，AI 平台可能另行计费。

请在工具调用记录中确认 `assess_product_intake` 成功。只有检索结果或文字回答，不代表完成商品初筛。若没有执行，可用上方免费网页自查，或先确认客户端有初筛工具，再分享资料。只要网址时，不必向工具提交商品资料。
