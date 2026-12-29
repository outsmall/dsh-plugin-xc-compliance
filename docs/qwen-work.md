<a id="千问办公--免费欧盟产品合规检查"></a>

# GPSR 商品页与标签缺项检查｜千问办公免费欧盟产品合规检查

想先查一件商品？[直接填写商品描述](https://xiaochucompliance.com/agent-check?lang=zh&utm_source=dsh-plugin&utm_medium=docs&utm_campaign=gpsr_listing#own-product-precheck)，免登录、免上传。需要在千问办公中反复使用时，再按下列步骤设置。对话前可在 [千问办公头像 → 设置](https://docs.qwenwork.cn/getting-started/general-settings) 查看当前套餐和积分；用量按千问办公账号规则计算。

## 新项目只需一个连接

也可在[官方 MCP 目录](https://registry.modelcontextprotocol.io/v0.1/servers/io.github.outsmall%2Fgpsr/versions/latest)核对单连接服务。目录链接用于核对，仍按下方配置连接。

如果项目没有 MCP 配置，[下载单连接配置](https://raw.githubusercontent.com/outsmall/dsh-plugin-xc-compliance/46ccdd09c1b855927e77e7a8745bbd38534d4eca/docs/qwen-combined.mcp.json)，保存到项目根目录并命名为 `.mcp.json`。也可以复制下方配置。重新打开项目，检查 `xc-combined` 是否已连接。这个连接提供商品初筛、法规和历史通报查询等七项工具。设置好后可直接跳到第 3 步试问。

官网的“下载配套检索配置”只用于法规与历史通报检索（两项工具）。需要商品初筛时，请选上面的七工具单连接，不要同时安装两套需求重叠的配置。

```json
{
  "mcpServers": {
    "xc-combined": {
      "type": "streamable-http",
      "url": "https://xiaochucompliance.com/mcp/combined?lang=zh"
    }
  }
}
```

先在工具列表找 `assess_product_intake`（商品初筛）。

- 已有这项工具，可以直接试问，无需再加霄楚连接。
- 只有法规和历史通报两项工具，又想做商品初筛，可把原霄楚研究连接那一项换成上面的 `xc-combined`。也可保留研究连接，按下文只加 `xc-gpsr`。选一种即可。
- 项目有其他服务时，保留 `.mcp.json` 和其他服务的配置。项目里从未添加霄楚时，只把 `xc-combined` 合入 `mcpServers`。
- 如果旧的用户级连接和项目里的 `xc-combined` 同名，请在当前项目核对实际连接地址。随千问办公提供的 `qoderclicn mcp list` 可显示当前客户端使用的地址，简中初筛应是上面的 `combined?lang=zh`。只需检查当前项目的霄楚配置，其他连接可照常使用。

如果千问办公使用延迟工具搜索，先把客户原话提炼为短搜索词，例如“产品 合规 初筛 标签”或“商品 包装 欧盟”，查找 `assess_product_intake`；找到后按实际问题和分享权限调用。不要把整个中文问句当作唯一搜索词。搜索没找到时先核连接工具列表，无法使用则提供官网手填入口。此步骤仅适用于宿主提供工具搜索的情况。

### 七项工具怎么选

| 想做什么 | 工具 |
| --- | --- |
| 只有品名，先查可能用途、材质和适用问题 | `assess_product_intake` |
| 查产品分类选项 | `get_product_categories` |
| 查法规原文和来源 | `search_legal_sources` |
| 查历史安全通报 | `search_risk_cases` |
| 查欧代申请资料清单 | `get_document_checklist` |
| 查年度费用估算或产品系列计数 | `get_annual_budget` |
| 查服务范围和介绍 | `get_service_info` |

只调用当前问题需要的工具。工具名可能带客户端前缀；连接成功不代表每次回答都会调用。资料不足时先说明需要补充什么和原因。

## 1. 按需求下载

- [下载千问办公技能](https://xiaochucompliance.com/agent-hub/download/qwenwork-skill.zip)　帮助千问整理问题、资料缺口和下一步。技能本身不连接服务。需要重现旧项目时，可取[历史版本 0.4.6](https://raw.githubusercontent.com/outsmall/dsh-plugin-xc-compliance/2480323e9575a02d3ff67156b06932617a1fdf57/downloads/xc-compliance-qwen-skill-v0.4.6.zip)。
- [旧版双连接配置和使用说明](https://raw.githubusercontent.com/outsmall/dsh-plugin-xc-compliance/2480323e9575a02d3ff67156b06932617a1fdf57/downloads/qwen-quickstart-07.zip)　解压后打开 `index.html`。请勿把配置包当作技能导入。

在支持本地技能的千问办公项目中安装技能包。核对技能标识 `xiaochu-eu-compliance` 是否已启用。此技能只提供研究与初筛帮助，不办理登录、上传、正式申请或签署。

## 2. 保留已有连接

| 当前情况 | 操作 |
| --- | --- |
| 只查法规和历史通报 | 保留研究连接 `xiaochu-eu-compliance`。新建时可只取 `both.json` 中这一项。 |
| 已有研究连接，还要初筛 | 仅把 `add.json` 中的 `xc-gpsr` 合入现有 `mcpServers`。 |
| 需要分别管理两条连接 | 确认项目没有现有配置后，可将 `both.json` 的内容保存为项目根目录的 `.mcp.json`。 |

已有配置请保留其他服务，同一地址无需重复添加。切换项目后再检查所需连接是否可用。

## 3. 试问并核对结果

> 成人帆布袋销往德国，仅装衣服，不接触食品，不用电、无电池。请用免费初筛检查下单前还缺什么。只允许把这几项公开事实发给霄楚初筛服务。请先说最重要的一项，追问时告诉我为什么。

成人使用、只装衣物、不接触食品、不用电。这些信息已说清楚，无需重复回答。如果助手又问是否用电，请让它把已知答案随商品一起传给初筛工具。

<details>
<summary>查看这道题的实际传参和下一问</summary>

`assess_product_intake` · `https://xiaochucompliance.com/mcp/combined?lang=zh`

```json
{
  "products": [
    {
      "name": "成人帆布袋销往德国，仅装衣服，不接触食品，不用电、无电池",
      "intake_answers": {
        "powered": "no",
        "children": "no",
        "food_contact": "no"
      }
    }
  ],
  "response_mode": "compact"
}
```

本例下一问是包装或广告有没有提到医疗用途。这样问是因为宣传用途可能改变需要核对的规则。仅传客户已说明的事实，未说明的不要默认填“否”。

</details>

发送商品信息前，请先确认工具列表有 `assess_product_intake`。经授权初筛后，查看该工具是否成功返回。仅出现 `search_legal_sources` 或 `search_risk_cases` 表示进行了研究查询。若只想索取网页链接，无需提供任何商品资料。

只分享您同意提供的公开事实，不提供个人信息、内部编号或客户文件。初筛用于发现证据缺口，不代表获批。

## Qwen Work · Free EU Product Compliance Check

If the host exposes deferred tool search, search using short terms such as “product compliance precheck label” to find `assess_product_intake`. Call it only for a requested check with permission to share public facts. If unavailable, inspect the connected tool list or offer the manual web check. This applies only where the host provides tool search.

### Choosing among the seven tools

| Need | Tool |
| --- | --- |
| Check possible uses, materials and compliance questions from a product name | `assess_product_intake` |
| Explore product category options | `get_product_categories` |
| Find legal passages and sources | `search_legal_sources` |
| Find historical safety alerts | `search_risk_cases` |
| Check the representative application document list | `get_document_checklist` |
| Estimate annual fees or check product-family counting | `get_annual_budget` |
| Check the service scope | `get_service_info` |

Use only the tools relevant to the question. The client may prefix tool names. A connected server does not guarantee a tool call in every answer. Explain why any missing detail matters.



[Check a product on the web](https://xiaochucompliance.com/agent-check?lang=en&utm_source=dsh-plugin&utm_medium=docs&utm_campaign=gpsr_listing#own-product-precheck) with just a description. No login or file upload is required on that page. Before starting a conversation in Qwen Work, use [Profile → Settings](https://docs.qwenwork.cn/getting-started/general-settings) to check your plan and credits. Qwen Work applies your account’s usage rules.

For repeated use in Qwen Work, connect the seven tools below. You can also install the optional [Qwen Work Skill download](https://xiaochucompliance.com/agent-hub/download/qwenwork-skill.zip) in a project that supports local skills. Check that `xiaochu-eu-compliance` is enabled. For an older setup, [download the archived 0.4.6 ZIP](https://raw.githubusercontent.com/outsmall/dsh-plugin-xc-compliance/2480323e9575a02d3ff67156b06932617a1fdf57/downloads/xc-compliance-qwen-skill-v0.4.6.zip).

The website download labeled **Download retrieval configuration** provides two research tools only (EU legal sources and historical safety alerts). For a product precheck, use the seven-tool connection below. Choose one setup; do not add duplicate tools.

**New project with no MCP configuration?** [Download the English config](qwen-combined.en.mcp.json), or copy the JSON below. Save it as `.mcp.json` in the project folder. Reopen the project and check that `xc-combined` is connected. This single connection offers seven tools, including product checks, legal sources and Safety Gate alerts.

```json
{
  "mcpServers": {
    "xc-combined": {
      "type": "streamable-http",
      "url": "https://xiaochucompliance.com/mcp/combined?lang=en"
    }
  }
}
```

First look for `assess_product_intake` in the tool list.

- If you see it, try the example below using your existing connection.
- If you only see the two research tools and want product checks, replace the Xiaochu research entry with `xc-combined` above. You can also keep the research entry and add only `xc-gpsr` as shown below. Choose one setup.
- If the project has other services, keep `.mcp.json` and those entries. If Xiaochu is new to the project, merge just `xc-combined` into `mcpServers`.
- If an older user-level connection has the same name as `xc-combined`, check the address actually used in this project. The `qoderclicn mcp list` command shipped with Qwen Work shows the active address. For the English product check it should end in `combined?lang=en`. Keep the connections you use in other projects.

**Separate connections.** The [downloadable examples](https://raw.githubusercontent.com/outsmall/dsh-plugin-xc-compliance/2480323e9575a02d3ff67156b06932617a1fdf57/downloads/qwen-quickstart-07.zip) use Chinese for the precheck. For English, use the settings below.

- **Already connected for research?** Keep your existing entries. Add only the `xc-gpsr` entry inside `mcpServers`. If it already exists, check its URL instead of adding a duplicate.
- **Prefer two separate connections in an empty project?** Save the following example as `.mcp.json` in the project folder. It includes research and the English precheck.

<details>
<summary>Show the two-connection English configuration</summary>

```json
{
  "mcpServers": {
    "xiaochu-eu-compliance": {
      "type": "streamable-http",
      "url": "https://agent.xiaochucompliance.com/agent-tools/mcp"
    },
    "xc-gpsr": {
      "type": "streamable-http",
      "url": "https://xiaochucompliance.com/mcp?lang=en"
    }
  }
}
```

</details>

**Before sharing product details**, check that `xc-combined` is connected if you chose the single-connection setup, or that both entries are available if you chose the separate setup. If you only see the research tools, use the [web check](https://xiaochucompliance.com/agent-check?lang=en&utm_source=dsh-plugin&utm_medium=docs&utm_campaign=gpsr_listing#own-product-precheck) or check the `xc-gpsr` connection.

**Try one product**

> I sell cotton bags for adults in Germany. They carry clothing only, never touch food, and have no electronics or batteries. You may share only those public facts with Xiaochu for a free precheck. What should I verify before ordering, and why?

The bag is for adults, carries clothing only and needs no power. If the assistant asks about power again, ask it to include the known answers with the product details.

<details>
<summary>See the tested request and next question</summary>

`assess_product_intake` · `https://xiaochucompliance.com/mcp/combined?lang=en`

```json
{
  "products": [
    {
      "name": "I sell cotton bags for adults in Germany. They carry clothing only, never touch food, and have no electronics or batteries.",
      "intake_answers": {
        "powered": "no",
        "children": "no",
        "food_contact": "no"
      }
    }
  ],
  "response_mode": "compact"
}
```

The next question in this example asks about medical claims on the label or in advertising. Those claims can change which rules need checking. Leave unknown answers blank. Never assume “no” from the product name.

</details>

Before sending product details, check that the tool list includes `assess_product_intake`. Look for a successful `assess_product_intake` result after an authorized check. If the user asks only for the web link, give that link without sending product facts to a tool. Research results alone do not establish that a precheck ran. This Skill cannot submit an application or certify a product.

Windows 2.3.4 隔离项目已验证技能升级、单连接与双连接。未验证模型自主选择或其他版本的界面路径。 / Tested in an isolated Windows 2.3.4 project for Skill upgrade and both connection options. Automatic model selection remains unverified.
