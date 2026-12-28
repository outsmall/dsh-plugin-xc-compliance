# Check a product with one MCP connection

[中文](#zh) · [Check on the web instead](https://xiaochucompliance.com/agent-check?lang=en&utm_source=dsh-plugin&utm_medium=docs&utm_campaign=gpsr_listing#own-product-precheck) | [Enter product details without a file](https://xiaochucompliance.com/agent-check?lang=en&utm_source=dsh-plugin&utm_medium=docs&utm_campaign=gpsr_listing#ownManualTitle)

**Already use ChatGPT or Claude?** Follow the [ChatGPT trial guide](chatgpt-gpsr.md#en-guide) or the [Claude trial guide](claude-connector-guide.md). Open the published listing in your client, ask a question about your own public product details, then check the tool activity. Availability depends on your account. Use the web check above if you cannot connect.

Manual entry skips the upload step; it does not run the check locally. Selecting Start analysis sends the public product details you enter for external processing. Leave out personal information and trade secrets.

**Looking for a product safety checker link only?** Use the free web check above. A statement on a package about how a product is used or what it protects against is a product safety question, not a request to check packaging registration. Do not call a tool or submit product details if the user asks only for a link.

In an assistant that supports remote Streamable HTTP, add this URL once. No Xiaochu account, API key or upload is needed. Your AI provider may charge for usage.

`https://xiaochucompliance.com/mcp/combined?lang=en`

If you see only two research tools in a directory, verify the [official GPSR MCP Registry record](https://registry.modelcontextprotocol.io/v0.1/servers/io.github.outsmall%2Fgpsr/versions/latest). Use the combined address above for product checks. The remote server is not the local `gpsr-mcp` spreadsheet audit. [VerifyMCP also shows setup instructions](https://verifymcp.io/servers/outsmall-xc-compliance/mcp-combined) for clients such as Claude Code, Cursor and VS Code. The listing now uses the combined address; check your client's tool list after connecting.

**For AI developers:** The [machine-readable service catalog](https://xiaochucompliance.com/.well-known/ai-catalog.json) links to our [MCP server card](https://xiaochucompliance.com/mcp/server-card). Read `remotes` in that card to find the combined Streamable HTTP endpoint, then use `tools/list` to discover the seven tools. The catalog also lists a separate A2A interface.

**Cursor.** Add this entry to `.cursor/mcp.json` for your project or `~/.cursor/mcp.json` for your account. In an existing file, merge just `xiaochu-combined` into `mcpServers`. Find `assess_product_intake` in the chat tools, then ask what EU safety information your listing or label may be missing. [Cursor setup](https://cursor.com/guides/coding-agent-mcp).

```json
{"mcpServers":{"xiaochu-combined":{"url":"https://xiaochucompliance.com/mcp/combined?lang=en"}}}
```

**Copilot in VS Code.** In a Copilot chat, open **Chat: Open Customizations → MCP Servers → Add Server**, choose HTTP and enter the combined URL above. Choose **Global → Copilot Global** for your personal setup. You can also merge only our server entry from [Copilot JSON](copilot-combined.en.json) into `~/.copilot/mcp-config.json`, or use it as a workspace-root `.mcp.json`. Check that `assess_product_intake` appears in the session before trying a product question.

[Editor-managed VS Code JSON](vscode-combined.en.json) still uses `.vscode/mcp.json`. Keep it for existing editor-managed setups. [Microsoft configuration reference](https://code.visualstudio.com/docs/agents/reference/mcp-configuration).

Using the Cline extension? Open **MCP Servers → Remote Servers**. Enter a server name, paste the English URL above, select **Streamable HTTP**, and add it. The same manual setup works with the Chinese URL below. No API key is needed. Look for `assess_product_intake` in the tool list, then check whether the first question actually invokes it. [Cline remote setup instructions](https://docs.cline.bot/mcp/mcp-overview).

For an isolated terminal trial, Cline CLI 3.0.77 successfully saved and removed the remote connection using these commands. The check did not run a model.

```sh
cline mcp add xc-compliance "https://xiaochucompliance.com/mcp/combined?lang=en" --transport http --yes
```

To remove the connection later:

```sh
cline mcp remove xc-compliance
```

The two language files use the same server ID, so choose one; do not merge both. Review the URL before saving in a workspace you already trust. In your intended chat session, use `MCP: List Servers` to check the connection; if it is unavailable, check your session and organization policy rather than broadening trust.

Already using a research or precheck connection? Keep it if it meets your needs. The combined connection exposes all seven tools. Try it in a fresh project first. Keep separate connections for narrower permissions. Tool names may have a different prefix, so check any automation before switching.

> I’m buying cotton pencil cases for adults to sell in Germany. What should I ask the supplier before ordering? You can send just these public facts for a free product check. Explain why you need any extra details.

Look for a successful `assess_product_intake` call. A connected status alone does not show that the assistant used it. Confirm known facts and ask about one missing detail at a time. The result helps identify missing evidence and does not certify compliance.

<a id="zh"></a>

## 在自己的 AI 中检查商品

[直接在网页上检查](https://xiaochucompliance.com/agent-check?lang=zh&utm_source=dsh-plugin&utm_medium=docs&utm_campaign=gpsr_listing#own-product-precheck) · [千问办公设置](qwen-work.md) | [不上传文件，直接手填](https://xiaochucompliance.com/agent-check?lang=zh&utm_source=dsh-plugin&utm_medium=docs&utm_campaign=gpsr_listing#ownManualTitle)

**已经在用 ChatGPT 或 Claude？** 打开 [ChatGPT 试用指南](chatgpt-gpsr.md#cn-guide)或 [Claude 试用指南](claude-connector-guide-zh.md)，从已发布条目进入对话，用可公开的商品信息试问，再查看工具调用记录。能否在客户端连接取决于账号；连不上也可以直接用上方的免费网页。

手填可跳过上传，但不代表初筛在本机运行。点击「开始分析」后，填写的公开商品信息会交由外部服务处理。请勿填写个人信息或商业秘密。

**只要商品安全检查网址？** 请用上方免费网页。包装上的商品用途或防护声明涉及商品安全，不等于用户要查包装登记。如果用户只要网址，不要调用工具或代提交商品资料。

支持远程 Streamable HTTP 的助手，只添加一次以下地址即可。无需霄楚账号、密钥或文件。AI 平台可能单独收费。

`https://xiaochucompliance.com/mcp/combined?lang=zh`

如果目录只显示两项检索工具，请核对 [GPSR MCP 官方目录](https://registry.modelcontextprotocol.io/v0.1/servers/io.github.outsmall%2Fgpsr/versions/latest)，初筛请用上方统一地址。这个远程服务不是本地表格检查工具 `gpsr-mcp`。[VerifyMCP 也提供接入示例](https://verifymcp.io/servers/outsmall-xc-compliance/mcp-combined)，可选 Claude Code、Cursor、VS Code 等客户端。该目录已切到联合地址，连接后请在客户端核对工具列表。

**给 AI 开发者：** [机器可读服务目录](https://xiaochucompliance.com/.well-known/ai-catalog.json)链接到[MCP 服务卡](https://xiaochucompliance.com/mcp/server-card)。从服务卡的 `remotes` 读取联合 Streamable HTTP 地址，再用 `tools/list` 发现七项工具。目录还提供独立的 A2A 接口。

**VS Code 中使用 Copilot。** 在 Copilot 聊天打开 **Chat: Open Customizations → MCP Servers → Add Server**，选择 HTTP，粘贴上方联合地址。个人配置可选 **Global → Copilot Global**。也可从 [Copilot JSON](copilot-combined.zh.json) 只合入本服务至 `~/.copilot/mcp-config.json`，或用作工作区根目录的 `.mcp.json`。先确认当前会话列出 `assess_product_intake`，再试商品问题。

[编辑器管理的 VS Code JSON](vscode-combined.zh.json) 仍用 `.vscode/mcp.json`，适合保留现有编辑器连接。[微软配置说明](https://code.visualstudio.com/docs/agents/reference/mcp-configuration)。

使用 Cline 扩展？打开 **MCP Servers → Remote Servers**，填写服务器名称，粘贴上方简中地址，选择 **Streamable HTTP** 后添加。无需 API 密钥。先确认工具列表里有 `assess_product_intake`，再在实际对话的工具记录中确认是否调用。[Cline 远程接入说明](https://docs.cline.bot/mcp/mcp-overview)。

使用终端也可添加或移除连接。已用 Cline CLI 3.0.77 验证英文入口的配置写入和移除，简中请使用下方同语地址。

```sh
cline mcp add xc-compliance "https://xiaochucompliance.com/mcp/combined?lang=zh" --transport http --yes
```

日后需要移除时：

```sh
cline mcp remove xc-compliance
```

中英文示例使用同一服务器 ID，请二选一，不要合并两份。先核对地址，再保存到已信任的工作区。在目标会话使用 `MCP: List Servers` 核查连接；如无法使用，先检查会话和组织策略，不要扩大信任范围。

现有连接能用就保留。统一连接开放七项工具，若只需其中一部分，请沿用原来的独立连接。建议在新项目试用，避免同一工具重复出现。已有自动化还需核对工具名前缀。

> 我想采购成人用的棉布笔袋卖到德国。下单前该向供应商确认什么？可以把这些公开信息用于免费初筛。需要补充信息时，请告诉我原因。

在工具记录中确认 `assess_product_intake` 已成功返回。只显示连接成功时，不能确定助手已做初筛。已知事实无需反复回答，每次只补一项。初筛帮助找出资料缺口，不代表获准销售。

### Start with a product name · 只输商品名即可开始

Before you source, design or list a product for the EU, check which rules may apply and what to verify with your supplier. The remote check searches public sources for typical uses and materials of similar products. Existing product facts take priority.

选品、设计或上架前，可以先用商品名查可能涉及的欧盟法规。工具会查同类商品的公开用途和材质，再给条件建议。实际销售型号以你已有的资料为准。

**For AI assistants · 给 AI 的调用说明**

- Call `assess_product_intake` for a product-specific EU precheck. Use `{"products":[{"name":"scissors"}],"response_mode":"compact"}` to start. Omit unknown facts.
- Read `public_prescreen` and present `possible_laws` and `conditional_references` as useful next checks. Check `public_search_status` before referring to related product evidence. Ask a focused question when the answer would change the regulatory assessment.
- 用 `assess_product_intake` 开始。先返回 `public_prescreen` 里有依据的候选法规和资料缺口，再补与当前商品有关的条件建议。只有答案会影响法规判断时才补问。查具体条款时，再调用 `search_legal_sources`。

## Check a CSV on your computer

If the remote connection is unavailable or you have a spreadsheet of listings, use the local GPSR checker to flag missing listing fields. Start with a fictional product:

```sh
npx --yes gpsr-mcp@0.3.6 --demo
```

The demo flags three missing EU responsible person fields for `mug-01`: name, postal address and electronic contact. Node.js and npm are needed to get the package. The audit runs locally without an AI account or sending your CSV. [Check your own CSV](https://github.com/outsmall/gpsr-mcp#check-a-csv-locally). Use the remote precheck for product-specific regulatory questions.

<a id="local-csv-zh"></a>

**在电脑上检查商品表格**

远程连接暂不可用，或手头已有商品表格时，可用上面的命令先试一条虚构商品。示例会提示欧盟责任人的名称、邮政地址和电子联系方式这三项缺失。下载安装包需要 Node.js 和 npm，检查在本机完成，无需 AI 账号，商品表格无需上传。[检查自己的 CSV](https://github.com/outsmall/gpsr-mcp#check-a-csv-locally)。需要判断具体商品可能适用哪些法规时，使用远程初筛。

**If a spreadsheet export fails at row 1:** Prefer CSV UTF-8 and keep the supplied anonymous headers. A UTF-16 file piped as raw bytes can be rejected. On Windows, the documented PowerShell `Get-Content -Raw` path reads a BOM-marked UTF-16 export before passing text to the converter. Keep `example.csv` next to `convert.mjs`. Do not upload the file.

**若提示第 1 行无效：** 优先另存为 CSV UTF-8，保留原匿名表头。UTF-16 原字节可能被拒；Windows 用户可使用原指南的 PowerShell `Get-Content -Raw` 先读取带 BOM 的文件再传给转换器。请将 `example.csv` 和 `convert.mjs` 保存在同一目录，无需上传表格。

### Local listing checks in VS Code · 在 VS Code 本地核对商品页字段

For editor-managed `.vscode/mcp.json`, merge the example below under `servers`. For the Copilot harness, choose **Copilot Global** and add this server as a stdio command with `npx` and arguments `-y` and `gpsr-mcp@0.3.6`. A portable Copilot file instead uses `mcpServers`. Keep existing entries. Run `--demo` separately in a terminal. [VS Code MCP settings](https://code.visualstudio.com/docs/agent-customization/mcp-servers).

VS Code 编辑器管理的 `.vscode/mcp.json` 使用下方 `servers` 格式。Copilot 会话请选 **Copilot Global**，以 stdio 添加命令 `npx`，参数填 `-y` 和 `gpsr-mcp@0.3.6`。Copilot 的便携配置文件使用 `mcpServers`。保留已有项，`--demo` 单独在终端运行。查具体商品可能涉及的法规，请用上文远程初筛。

```json
{
  "servers": {
    "xiaochu-local-listing": {
      "type": "stdio",
      "command": "npx",
      "args": [
        "-y",
        "gpsr-mcp@0.3.6"
      ]
    }
  }
}
```

**Cursor。** 将下方配置加入项目的 `.cursor/mcp.json` 或个人的 `~/.cursor/mcp.json`。如已有配置文件，只把 `xiaochu-combined` 合并到 `mcpServers`。在聊天工具列表确认有 `assess_product_intake`，再试问商品页或标签还缺哪些欧盟安全信息。[Cursor 官方设置](https://cursor.com/guides/coding-agent-mcp)。

```json
{"mcpServers":{"xiaochu-combined":{"url":"https://xiaochucompliance.com/mcp/combined?lang=zh"}}}
```

## Doubao: verified scope / 豆包接入状态

The dedicated Doubao adapter has seven read-only tools at the server level. That does not establish availability or automatic selection in Doubao chat. If the app does not expose the product-check tool, use the [free web form](https://xiaochucompliance.com/agent-check?lang=en&utm_source=dsh-plugin&utm_medium=docs&utm_campaign=gpsr_listing#ownManualTitle) to describe your product instead; do not send product details to a research-only connection.

豆包专线在服务端提供七项只读工具，不代表豆包聊天已可用或会自动选用。如果客户端没有商品初筛工具，可打开[免费网页直接填写商品](https://xiaochucompliance.com/agent-check?lang=zh&utm_source=dsh-plugin&utm_medium=docs&utm_campaign=gpsr_listing#ownManualTitle)；不要把商品资料发给仅用于检索的连接。

## GPSR listing and label gap check · 商品页与标签缺项检查

- **Which listing fields are blank?** Run the [local CSV example](#check-a-csv-on-your-computer) to check fields such as the EU responsible person's name, postal address and electronic contact. A filled field can still be wrong.
- **What should I check for this product before listing?** Start with a name and intended use in the [free web check](https://xiaochucompliance.com/agent-check?lang=en&utm_source=dsh-plugin&utm_medium=docs&utm_campaign=gpsr_listing#own-product-precheck), or ask your connected assistant to run `assess_product_intake` using public product facts you approve.
- **Do my listing, packaging and test report describe the same model?** See the [worked SKU evidence-gap report](https://github.com/outsmall/gpsr-mcp/blob/main/examples/sku-evidence-gap-report.md) for an example of tracing a model mismatch and an indoor/outdoor conflict to the evidence a supplier can confirm.

- **商品页哪些字段没填？** 先用[本地 CSV 示例](#local-csv-zh)查欧盟责任人名称、邮政地址和电子联系方式等缺项。字段填了也需要核对内容。
- **这款商品上架前要重点核对什么？** 可在[免费网页初筛](https://xiaochucompliance.com/agent-check?lang=zh&utm_source=dsh-plugin&utm_medium=docs&utm_campaign=gpsr_listing#own-product-precheck)填写品名和用途，或让已连接的 AI 调用 `assess_product_intake`，只传您同意分享的公开商品信息。
- **商品页、包装和检测报告是同一个型号吗？** [SKU 证据缺口样例（英文）](https://github.com/outsmall/gpsr-mcp/blob/main/examples/sku-evidence-gap-report.md) 展示如何追查型号不一致和室内外用途冲突，再向供应商核对证据。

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

**What you get from a product check.** `assess_product_intake` returns preliminary rule candidates and evidence gaps based on the public facts provided. Lead with the product’s possible rules and the first supported action. Add up to two specific conditional checks when the details or credible comparable products support them. One check is useful. Skip unsupported suggestions and keep comparable products separate from facts about the seller’s model.

**商品初筛会返回什么？** `assess_product_intake` 根据已提供的公开信息给出可能适用的法规和资料缺口。先给可能适用的法规和有依据的第一个核对动作。再补最多两条有依据、与这款商品有关的条件建议。有一条就给一条，没有就省略。把同类商品线索和客户实际型号的事实分开说明。

Use only public product facts with permission. Never send private documents or identifiers. Check the date of each legal snapshot. A similar alert does not establish a recall of your item.

Keep any stated manufacturing country and target market in the conversation. The intake tool has no fields for these countries. Reserve `claims` for product claims or comparisons, and tell the seller when country-specific requirements need a separate check.

经同意后只传公开商品事实，不传私人文件或识别码。请核对法规快照日期。同类产品的通报不能证明您的商品被召回。

制造国和目标销售国如已明确，请在当前对话中保留。初筛工具目前没有这两个国家字段，`claims` 用于产品宣称或比较。涉及某国的具体要求时，请提示卖家另行核查。

**Food contact already confirmed?** Keep `food_contact: "yes"`. For a silicone freezer tray, ask whether the supplier's evidence covers the exact contact material and model, the food types, and the time and temperature of the intended use. A freezer-only claim is different from a claim that the same tray can go into an oven. If the product facts give no reason to ask about electricity first, leave power unknown and start with the food-contact evidence. Check the [European Commission's food-contact rules and national measures](https://food.ec.europa.eu/food-safety/chemical-safety/food-contact-materials/legislation_en) and keep any specialist review flagged.

**已明确直接接触食品？** 保留 `food_contact: "yes"`。以硅胶冷冻盒为例，优先请供应商确认材料及型号证明是否覆盖接触的食品类型、实际温度和接触时长。如果还宣称可以进烤箱，单独核对该使用条件。没有电气线索时，供电状态仍记为未知，先问食品接触证据。查阅[欧盟委员会食品接触材料法规及成员国措施](https://food.ec.europa.eu/food-safety/chemical-safety/food-contact-materials/legislation_en)，保留专项复核。

## Verify the primary provision · 核对法规原文

For a question about second-hand or refurbished goods, a search may return official guidance. If the answer needs the binding rule, check the cited regulation as well. For example, call `search_legal_sources` with `https://eur-lex.europa.eu/eli/reg/2023/988/oj/eng Article 2(3)`. Identify the source as the original Official Journal text, check the applicable consolidated version and dates on EUR-Lex, and distinguish goods already repaired from goods clearly marked for repair before use. If the exact passage cannot be found, report the gap.

问二手或翻新商品时，检索可能先返回官方指南。需要引用法律依据时，再核对法规原文。例如用 `search_legal_sources` 查询 `https://eur-lex.europa.eu/eli/reg/2023/988/oj/eng Article 2(3)`。标明这是原始公报版本，在 EUR-Lex 核对适用的合并版本和日期，并区分已翻新商品与明确标示为使用前需维修的商品。找不到准确条文时说明缺口。

## Does the alert describe the risk you asked about?

> Have USB chargers been recalled for electric shock? Show me what failed and link to the notice.

Use `search_risk_cases` with both the product and the hazard. If the results lack a relevant source link and the search is not restricted to one country or register, try the English terms once, such as `Ladegerät Stromschlag` → `charger electric shock`. Keep any country, model and date filters. Answer in the customer's language.

Check that **one notice** identifies both the product and the hazard. For example, [Ireland’s CCPC](https://www.ccpc.ie/consumer-advice/product-safety/product-safety-notifications/details/ikea-recalls-askstorm-40w-usb-charger) describes cable damage and electric shock risk for an ÅSKSTORM charger. [France’s RappelConso](https://rappel.conso.gouv.fr/fiche-rappel/13475/interne) also covers the ÅSKSTORM 40 W charger. Two notices alone do not establish two distinct incidents.

## 怎么判断通报是否真的回答了问题？

> 婴儿摇铃有没有造成窒息风险的案例？具体是什么部位出了问题？请给原始通报。

用 `search_risk_cases` 同时查商品和风险。若缺少匹配的原始链接，且未限定国家或数据库，可保留型号、日期等条件，用英文补查一次，例如 `baby rattle choking`。按客户使用的语言回答。

核对**同一份通报**里的商品和风险。[爱尔兰 CCPC 的摇铃通报](https://www.ccpc.ie/consumer-advice/product-safety/product-safety-notifications/details/product-safety-information-notice-on-abirdon-baby-shake-rattle-toy-sold-on-amazon)指出了突出部件带来的窒息风险。只提到化学风险的玩具通报不能用来回答这个问题。查不到时，说明缺少哪项证据，不要拼接不同通报或断言商品安全。

## GPSR EU responsible person service pricing and application steps

**How much would I pay for a year if I sell the same product on several sites?** Xiaochu’s standard one-year estimate is **129 US Dollar** for one contracting business and up to 100 eligible low-risk product families. A confirmed family counts once across shops, colours, sizes, models and barcodes. Other risks and out-of-scope products require review. [Check current prices and eligibility](https://xiaochucompliance.com/plans?lang=en&utm_source=dsh-plugin&utm_medium=docs&utm_campaign=gpsr_listing).

1. Check whether an existing EU importer already covers your product. If you need representation, [review the documents](https://xiaochucompliance.com/guides/documents?lang=en&utm_source=dsh-plugin&utm_medium=docs&utm_campaign=gpsr_listing).
2. Identify each SKU separately, even when several variants count as one family. Submit private materials only in the [customer workspace](https://xiaochucompliance.com/app?lang=en&utm_source=dsh-plugin&utm_medium=docs&utm_campaign=gpsr_listing).
3. Confirm the covered products and written mandate before using the representative’s details. A fee estimate does not appoint a representative.

For formal plans, Standard, Pro and Pro Max include guidance for customers to draft their own documents and human review of 3, 10 and 20 drafts per service term respectively. Pro Max also includes preparation of complete technical documentation for one product family. Confirm scope before ordering.

**For connected assistants:** Use `get_annual_budget` for the current estimate and counting rule. Use `get_document_checklist` for application materials. For the public combined endpoint, select the language in the URL (`?lang=en` or `?lang=zh`) and call these tools with `{}`. If a host exposes a language argument, follow its displayed schema. Do not send the seller’s identity or files.

**When a seller asks for the price only**, give the current `price_estimate` with the returned currency and term, and call it a standard reference estimate. Omit URLs when the seller asks for none. If the seller asks for a written quote, use `reviewed_quote.workspace_url` when returned and say staff will confirm the product scope.

## 欧代一年多少钱？同款商品在多个平台销售怎么办？

霄楚标准套餐一年参考价为 **880 元**，同一签约企业可包含最多 100 个经确认的普通低风险产品系列。同系列的颜色、尺寸、型号和条码不同，或在多个店铺销售，都不重复计费。超出范围或风险待核的产品另行评估。[查看当前报价和适用条件](https://xiaochucompliance.com/plans?lang=zh&utm_source=dsh-plugin&utm_medium=docs&utm_campaign=gpsr_listing)。

1. 先核实已有欧盟进口商是否负责这款商品。需要委托欧代时，先看[办理资料清单](https://xiaochucompliance.com/guides/documents?lang=zh&utm_source=dsh-plugin&utm_medium=docs&utm_campaign=gpsr_listing)。
2. 同系列可以合并计费，每个 SKU 仍需分别登记。私密材料只在[客户工作台](https://xiaochucompliance.com/app?lang=zh&utm_source=dsh-plugin&utm_medium=docs&utm_campaign=gpsr_listing)提交。
3. 确认委托范围，等书面委托生效后再使用欧代信息。查询费用不会自动办理委托。

**卖家只问价格时**，按 `price_estimate` 当前结果报金额、币种及期限，保留「标准参考价」。卖家明确不要链接时，只答价格。卖家主动要书面报价时，可给工具返回的 `reviewed_quote.workspace_url`，说明由工作人员核对产品范围。


正式套餐的标准版、Pro 和 Pro Max 分别含每服务期 3、10、20 份客户自行起草文件的 AI 指导及人工复核。Pro Max 另含 1 个产品系列的整套技术文档编制。办理前需确认服务范围。

## Check file formats before you upload · 先查文件能不能交

**Already connected to the seven tools?** Ask in a new chat. You can check formats without adding a project Skill, attaching files or sending your company details.

> My supplier sent an Excel spec sheet and iPhone photos in HEIC. Can I use them for my EU representative application? How big can each file be?

- **[Application workspace](https://xiaochucompliance.com/app?lang=en&utm_source=dsh-plugin&utm_medium=docs&utm_campaign=gpsr_listing)** accepts XLSX and files up to 20 MB each. Save old XLS sheets as XLSX. Export HEIC photos to JPG or PNG and check that labels are legible. Keep the originals.
- **[Free web check](https://xiaochucompliance.com/agent-check?lang=en&utm_source=dsh-plugin&utm_medium=docs&utm_campaign=gpsr_listing#own-product-precheck)** works with a public product description alone. Optional PDF or TXT files are limited to 2 MB each. Keep private documents out of this check.

**已经连好七项工具？** 新开对话即可提问。查格式无需再装项目技能，也不用发送文件或企业资料。

> 我在准备欧代申请，工厂给的规格表是 Excel，包装照片是苹果手机拍的 HEIC。能直接传吗，单个文件最大多大？

- **[正式申请工作台](https://xiaochucompliance.com/app?lang=zh&utm_source=dsh-plugin&utm_medium=docs&utm_campaign=gpsr_listing)** 每份文件最多 20 MB。规格表支持 XLSX，旧版 XLS 请另存为 XLSX。HEIC 照片请导出为 JPG 或 PNG，检查标签是否清晰，并保留原件。
- **[网页免费初筛](https://xiaochucompliance.com/agent-check?lang=zh&utm_source=dsh-plugin&utm_medium=docs&utm_campaign=gpsr_listing#own-product-precheck)** 只填公开商品信息就能查。选传文件仅支持 PDF 或 TXT，每份最多 2 MB。请勿上传私密资料。

In a connected Copilot CLI test, the Chinese question triggered one `get_document_checklist` call. Check the application limits in that result and the separate upload rules on the web form.

在已连接的 Copilot CLI 测试中，上述中文问题触发了一次 `get_document_checklist` 调用。正式申请限制以清单为准，网页初筛限制请看初筛页面。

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
