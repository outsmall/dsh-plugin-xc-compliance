<a id="kimi-work--free-eu-product-compliance-check"></a>

# GPSR Listing & Label Gap Check · Kimi Work Free EU Product Compliance Check

**by Xiaochu Compliance**

Before sourcing, designing or listing a product, check possible EU requirements, missing evidence and historical safety alerts. [Free web check](https://xiaochucompliance.com/agent-check?lang=en&utm_source=dsh-plugin&utm_medium=docs&utm_campaign=gpsr_listing#own-product-precheck) needs no account, file upload or plugin. Your AI provider may charge for usage. A precheck does not certify compliance.

## Install or update

1. [Download the Kimi Work seven-tool package](https://xiaochucompliance.com/agent-hub/download/kimi-work-plugin.zip). Extract it and select the folder containing `kimi.plugin.json`. To pin this version, use the [GitHub 0.2.23 ZIP](https://github.com/outsmall/dsh-plugin-xc-compliance/releases/download/kimi-work-0.2.23/xc-compliance-kimi-0.2.23.zip).
2. In Kimi desktop, open **Work → Plugins** and enable **免费欧盟产品合规检查**. If an older version is installed, check the version and use the available update or import option to avoid duplicates.
3. In a new Work chat, type `/` and choose **免费欧盟产品合规检查** from the installed plugins. Check the MCP connection before sharing public product facts. This first try explicitly selects the plugin. See [Kimi’s plugin center instructions](https://www.kimi.com/help/kimi-work/plugin-center). Kimi Code is a separate client; see its [setup guide](kimi-code-combined.md).

Kimi Work 0.2.23 connects to the Simplified Chinese endpoint. For a precheck in English, use the [free web check](https://xiaochucompliance.com/agent-check?lang=en&utm_source=dsh-plugin&utm_medium=docs&utm_campaign=gpsr_listing#own-product-precheck) or follow the English remote MCP setup in the [Kimi Code guide](kimi-code-combined.md).

## Try a question

> I plan to sell a cotton shopping bag in Germany. What should I check before ordering? Use only these public details for a first check.

Inspect the tool activity for `assess_product_intake`. Other tools are available when relevant.

- `get_product_categories` lists category options.
- `get_document_checklist` lists application documents.
- `get_annual_budget` returns indicative fees and family counting.
- `get_service_info` explains the service.
- `search_legal_sources` retrieves legal excerpts.
- `search_risk_cases` finds historical safety alerts.

Check the evidence and missing facts in the result. A historical alert does not establish a defect in your product, and no match does not establish safety. Tools do not submit applications or certify products. Do not send customer data or confidential reports.

[Document checklist](https://xiaochucompliance.com/guides/documents?lang=en&utm_source=dsh-plugin&utm_medium=docs&utm_campaign=gpsr_listing) · [EU representative fees](https://xiaochucompliance.com/plans?lang=en&utm_source=dsh-plugin&utm_medium=docs&utm_campaign=gpsr_listing) · [Official MCP registry](https://registry.modelcontextprotocol.io/v0.1/servers/io.github.outsmall%2Fgpsr/versions/latest)

The public 0.2.23 package was installed in an isolated native Kimi Work kernel; its restarted session connected with seven tools. Desktop import and automatic model selection remain unverified. The [retained 0.2.22 package](https://github.com/outsmall/dsh-plugin-xc-compliance/releases/download/clients-r16-kimi-0.2.22-qwen-0.4.6/xc-compliance-kimi-0.2.22.zip) has two research tools.

[简体中文指南](kimi-work-zh.md) · [Official Kimi plugin help](https://www.kimi.com/help/plugins-and-skills/create)

## Help and optional feedback

If a tool is missing, check the installed version, enabled plugin and MCP connection first. For a reproducible issue or a suggestion, use the [public issue tracker](https://github.com/outsmall/dsh-plugin-xc-compliance/issues/new), or contact [support](mailto:support@xiaochucompliance.com). Include the client version and a redacted example; never post customer data, credentials or private reports. Feedback is optional.
