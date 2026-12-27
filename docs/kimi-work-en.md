# Free EU Product Compliance Check

**by Xiaochu Compliance**

**Check before you buy stock or commit to a design.** Describe your product, materials and intended use to see which safety questions to ask your supplier, what evidence to request and what to check on packaging and online listings. [Check your product for free](https://xiaochucompliance.com/agent-check?lang=en#own-product-precheck) without signing up, uploading files or installing a plugin.

The online form helps screen for GPSR, CE marking, RoHS, EMC, LVD and RED. Use the research tools for EU rules and historical Safety Gate alerts. Your AI provider may charge for usage. A preliminary check cannot certify compliance.

For a separate combined MCP connection, verify [the official registry entry](https://registry.modelcontextprotocol.io/v0.1/servers/io.github.outsmall%2Fgpsr/versions/0.1.5). The Kimi plugin keeps its own two research tools; choose the connection you need to avoid duplicate searches.

---

## Check EU product safety information with Kimi Work

**Selling goods in the EU?** Use Kimi Work to compare model numbers, look up a GPSR provision or find historical safety alerts for similar products. If you only need a first check of your own product, you can start in your browser.

## Choose your next step

- **What should I verify before listing my product?** [Check your own product for free](https://xiaochucompliance.com/agent-check?lang=en#own-product-precheck). Enter a generic name, intended use and material. Use public details only. No sign-in, installation or upload is required. The result identifies points to check and cannot approve a product.
- **Does a safety alert apply to my model?** Use the research plugin below. Compare the product identifiers and hazard with the original notice. An empty search cannot establish safety.
- **What do I need for EU representation?** See the [document checklist](https://xiaochucompliance.com/guides/documents?lang=en) and [service prices](https://xiaochucompliance.com/plans?lang=en). Xiaochu counts a product family once for the same business across marketplaces. Colour, size and barcode variants within that family incur no separate family charge. Register each SKU individually.

## Already installed? Try one question

Open Work in the Kimi desktop app. Check that the plugin is enabled in Plugins. Type `/` in a conversation, select the plugin and try this example.

> My cotton bag’s test report says A. The packaging says B. I haven’t chosen a model number for my online listing. What should I ask the supplier, and who can confirm coverage?

A useful answer keeps the listing model undecided. Ask the supplier how A maps to B and which specifications differ. If coverage is still unclear, ask the laboratory that issued the report for written confirmation. Keep the original report unchanged.

## First installation

Look for **免费欧盟产品合规检查** in Kimi Work. Version 0.2.22 keeps the two research tools and adds a check for ambiguous uses of “lead” in safety alerts.

Use whichever import option your client offers. If you already have version 0.2.22, skip the import.

1. For GitHub import, use the [Kimi-only snapshot](https://github.com/outsmall/dsh-plugin-xc-compliance/tree/bbaeb12b711e2e2b8870f1577cd54df78a9e88f4) exactly as linked. Its root contains `kimi.plugin.json`. Its three plugin files match the ZIP.
2. Alternatively, [download the 0.2.22 ZIP](https://raw.githubusercontent.com/outsmall/dsh-plugin-xc-compliance/1c0dbb427434df403f03766b412fd28c5b751eae/downloads/xc-compliance-kimi-0.2.22.zip). For folder import, extract it and select the directory containing `kimi.plugin.json`.
3. If only Plugin Builder is available, follow the [personal import instructions](../kimi/INSTALL.txt). Desktop conversion remains unverified.

If the direct ZIP link does not open, use the [same 0.2.22 package on GitHub Releases](https://github.com/outsmall/dsh-plugin-xc-compliance/releases/download/clients-r16-kimi-0.2.22-qwen-0.4.6/xc-compliance-kimi-0.2.22.zip).

## Verify a real lookup

**Research connection unavailable?** You can still [check missing GPSR listing fields locally from a CSV](https://github.com/outsmall/gpsr-mcp#check-a-csv-locally). That checker flags fields to review before listing. It does not look up laws or alerts.

We installed the public 0.2.22 ZIP in an isolated Kimi Work runtime. After restart, the Skill loaded and the service listed two research tools. This check did not test desktop import or automatic tool selection.

Check that the research connection is enabled and points to `https://agent.xiaochucompliance.com/agent-tools/mcp/kimi`. It provides two read-only tools, `search_legal_sources` and `search_risk_cases`.

> Use the research tool to look up Safety Gate notification 0988/07. Give me the notification number and the official source link. If the lookup fails, say so.

Check the tool activity for a successful lookup and compare the number with the source. A visible skill alone does not confirm that the service connected. Historical records may be incomplete.

**Using Kimi Code CLI?** The [optional GPSR connection](../README.md#kimi-code-cli-precheck) adds separate product and service checks. The Work plugin itself provides research only. Your AI provider’s usage charges may apply.

[简体中文指南](kimi-work-zh.md)

[Kimi Code seven-tool connection](kimi-code-combined.md) is a separate CLI setup; it does not replace the Kimi Work plugin.
