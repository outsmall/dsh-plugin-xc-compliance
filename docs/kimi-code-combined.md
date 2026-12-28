<a id="kimi-code--free-eu-product-compliance-check"></a>

# GPSR Listing & Label Gap Check · Kimi Code Free EU Product Compliance Check

[No Kimi connection? Enter product details on the free website](https://xiaochucompliance.com/agent-check?lang=en&utm_source=dsh-plugin&utm_medium=docs&utm_campaign=gpsr_listing#ownManualTitle)

Kimi Code CLI and Kimi Work use different plugin and connection settings. This guide is for the CLI. The separate [Kimi Work guide](kimi-work-en.md) covers the 0.2.23 seven-tool plugin; the retained 0.2.22 version has two research tools.

## Connect one server

Kimi Code 2.9.1 connected to this endpoint in an isolated profile. Download [the configuration](kimi-code-combined.json) or copy its `xc-combined` entry into the `mcpServers` object in your Kimi Code MCP configuration. Preserve other entries. The current CLI documents user settings at `~/.kimi-code/mcp.json` (or `$KIMI_CODE_HOME/mcp.json`), and project settings at `.kimi-code/mcp.json` in the repository root. Review the URL before trusting a project. Use only one Xiaochu connection to avoid duplicate tools.

In the CLI, open `/mcp` to check connection status. If your installed version uses a different configuration location, use `/mcp-config` and the [official documentation](https://www.kimi.com/code/docs/en/kimi-code-cli/customization/mcp). No API key is required by this endpoint.

## What to ask

- “I'm selling a reusable shopping bag in Germany. What should I check before ordering?” The relevant tool is `assess_product_intake`.
- Use `search_legal_sources` for legal passages and `search_risk_cases` for historical alerts.
- Use `get_product_categories` for category options, `get_document_checklist` for representative application documents, `get_annual_budget` for an indicative annual estimate and `get_service_info` for service details.

Check the actual tool trace to see what ran. Share only generic public facts, not customer files or personal data. Results are preliminary and do not certify a product. The connection was tested; automatic model selection was not tested.

---

# Kimi Code 接入

[未连接 Kimi？直接在免费网页手填](https://xiaochucompliance.com/agent-check?lang=zh&utm_source=dsh-plugin&utm_medium=docs&utm_campaign=gpsr_listing#ownManualTitle)

本页适用于 Kimi Code CLI。Kimi Work 0.2.23 七工具插件及旧版说明见[单独指南](kimi-work-zh.md)，两者配置不可混用。

下载[配置](kimi-code-combined.zh.json)，将 `xc-combined` 合入现有 `mcpServers`，保留其他服务。当前 CLI 的用户配置为 `~/.kimi-code/mcp.json`，设置了 `KIMI_CODE_HOME` 时使用该目录。项目配置为仓库根目录的 `.kimi-code/mcp.json`。核对地址后再按客户端要求信任项目。通过 `/mcp` 查看连接，或按[官方说明](https://www.kimi.com/code/docs/kimi-code-cli/customization/mcp.html)使用 `/mcp-config`。已有可用连接无需重复添加。

试问“可重复使用的购物袋卖到德国，下单前需要核对什么？”初筛工具是 `assess_product_intake`。法规与历史通报分别用 `search_legal_sources`、`search_risk_cases`，分类、资料、年费和服务信息分别用 `get_product_categories`、`get_document_checklist`、`get_annual_budget`、`get_service_info`。查看实际调用记录；仅分享公开的通用事实。连接已验证，模型自主选择尚未验证。
