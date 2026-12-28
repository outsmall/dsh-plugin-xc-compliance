**GPSR Listing & Label Gap Check · Free EU Product Compliance Check by Xiaochu Compliance** — Check what your EU product listing or label may be missing, including product identification, responsible person details and safety warnings. Check potential EU product safety requirements before sourcing or designing. Explore GPSR, CE, RoHS, EMC, LVD and RED questions, missing evidence and next steps. [Try the free web check](https://xiaochucompliance.com/agent-check?lang=en#own-product-precheck) without signing in or uploading files. [Connect seven read-only MCP tools](docs/one-mcp.md) in a compatible AI client. A precheck does not certify a product.

**GPSR 商品页与标签缺项检查｜免费欧盟产品合规检查 · 霄楚合规**　查看商品页或标签可能缺少哪些商品识别信息、欧盟责任人信息和安全警示。选品和研发前，先了解 GPSR、CE、RoHS、EMC、LVD、RED 相关问题与资料缺口。[免费检查商品](https://xiaochucompliance.com/agent-check?lang=zh#own-product-precheck)无需登录或上传文件，也可[连接七项只读 MCP 工具](docs/one-mcp.md#zh)。初筛不能代替正式合规认证。


### Questions to try · 有这些问题可以直接试

| What are you trying to do? · 你想解决什么问题？ | Where to start · 从哪里开始 |
| --- | --- |
| “I want to sell a rechargeable desk lamp in Germany. Which EU rules should I check?” · “充电台灯要卖到德国，我该先查哪些欧盟法规？” | Start with `assess_product_intake` for possible rules, missing facts and what to ask your supplier. In the connected AI client, a product name is enough to begin. · 在已连接的 AI 客户端，只给商品名称即可开始，检查可能适用的法规、信息缺口和应向供应商核实的问题。 |
| “My marketplace asks who is responsible for my product in the EU. Which rule says what I need?” · “平台要求填欧盟责任人，依据是哪条法规？” | Use `search_legal_sources` for official provisions and source links. · 查对应的欧盟条文和官方出处。 |
| “Have outdoor light strings like mine been recalled in Europe?” · “类似的户外灯串在欧洲被召回过吗？” | Use `search_risk_cases` for historical Safety Gate notices. Check the product, hazard and action in each notice. · 查历史通报，核对产品、风险和实际措施。 |
| “How much would an EU responsible person cost for my products?” · “我这些商品办欧代大概多少钱？” | Use `get_annual_budget` for the standard estimate. Check the current [English pricing](https://xiaochucompliance.com/plans?lang=en) or [中文价格](https://xiaochucompliance.com/plans?lang=zh) without signing in. 年费是参考价，产品范围由工作人员核对。 |
| “How do I get a written GPSR quote?” · “怎么申请正式书面报价？” | Use `get_service_info` and share `reviewed_quote.workspace_url` when requested. Sign in to the [customer workspace](https://xiaochucompliance.com/app?lang=en) and provide your product scope for staff review. 需要正式报价时，可登录[客户工作台](https://xiaochucompliance.com/app?lang=zh)提交产品范围。 |

For MCP clients and directories · AI 客户端与目录入口：[Glama remote connector](https://glama.ai/mcp/connectors/io.github.outsmall/gpsr) · [Official MCP Registry](https://registry.modelcontextprotocol.io/v0.1/servers/io.github.outsmall%2Fgpsr/versions/latest). For screening, share only public product facts the seller has authorised. · 初筛只使用卖家同意分享的公开商品信息。

For local listing audits, [gpsr-mcp 0.3.6](https://www.npmjs.com/package/gpsr-mcp/v/0.3.6) checks missing GPSR fields across up to 100 anonymous rows. It exposes one local tool for checking field presence, not deciding which laws apply. [Try the local CSV demo](docs/one-mcp.md#check-a-csv-on-your-computer) or see the [TensorBlock profile](https://www.tensorblock.co/mcp/servers/github-outsmall-gpsr-mcp-03cbb2ad). The [remote connector profile on Glama](https://glama.ai/mcp/connectors/io.github.outsmall/gpsr) lists seven different tools; it is not the local npm package.

如需本地批量核对商品上架字段，[gpsr-mcp 0.3.6](https://www.npmjs.com/package/gpsr-mcp/v/0.3.6) 可检查最多 100 行匿名数据的 GPSR 字段缺口，只核对字段是否存在，不判断适用法规。[试跑本地 CSV 示例](docs/one-mcp.md#local-csv-zh)，或[查看 TensorBlock 目录](https://www.tensorblock.co/mcp/servers/github-outsmall-gpsr-mcp-03cbb2ad)。[查看 Glama 远程连接页](https://glama.ai/mcp/connectors/io.github.outsmall/gpsr)，其七项工具与本地 npm 包不同。

### Install 0.3.0 · 安装 0.3.0

**DeepSeek Harness session logs.** When you use the official DeepSeek model API, Harness can include a session log. To stop adding that log to future requests, open **Settings → General → Upload Session Log** and turn it off. The selected model still receives your prompt, and Xiaochu’s MCP receives the public information you approve for a check. [DeepSeek session-log settings](https://github.com/deepseek-ai/deepseek-harness/blob/master/packages/session/session-log-deepseek/README.md#configuration).

**DeepSeek Harness 会话日志。** 使用 DeepSeek 官方模型 API 时，Harness 可随请求附带会话日志。如需关闭后续请求的这项上传，请在 **设置 → 通用 → 会话日志上传设置** 中关闭。您选择的模型仍会收到对话输入，霄楚 MCP 会收到您同意用于查询的公开商品信息。[DeepSeek 会话日志设置](https://github.com/deepseek-ai/deepseek-harness/blob/master/packages/session/session-log-deepseek/README.zh.md#configuration)。

In an existing DeepSeek Harness 0.2.2-rc.5 installation on Windows, use this pinned source for the **seven-tool** version. Review the install confirmation, then enable the plugin in the same profile. This does not require the community directory.

```powershell
dsh.cmd plugin --profile web add "https://github.com/outsmall/dsh-plugin-xc-compliance.git#32efb3958548f95b24e1b9a31061980fda38b5e7"
```

Windows 新安装七工具版请用上面固定提交，核对源码后在同一配置中启用。下方的 0.2.0 命令仅用于旧版复现。

**Language setting:** Keep the English combined endpoint in the published DeepSeek Harness plugin 0.3.0. That plugin accepts the English seven-tool endpoint or the legacy two-tool research endpoint, not the Chinese combined URL. For a Chinese precheck, use the free web form above or the Chinese connection in a different compatible MCP client.

**中文用户注意：** 已发布的 DeepSeek Harness 插件 0.3.0 只接受英文七工具地址，或原两工具检索地址。不要把插件地址改为 `lang=zh`。需要中文初筛时，可用页首免费网页，或在其他兼容 MCP 客户端使用页首中文七工具链接。

[MiniMax Code connection guide](docs/minimax-code.md)

For the seven-tool version, use the [optional custom index](#optional-dsh-custom-index), select 0.3.0, review the pinned source and enable the plugin in your chosen profile. The older Windows commands below reproduce the legacy 0.2.0 installation. Check the tool activity for a successful call; a listed tool alone does not prove model selection.

七工具版请使用[自定义索引](#optional-dsh-custom-index)，选择 0.3.0，核对固定源码后在目标配置中启用。下方旧版 Windows 命令用于复现 0.2.0。请在工具记录中确认实际调用成功。

**Upgraded but still see only legal sources and alerts?** Open the settings for the Xiaochu plugin in the same profile. Check its `endpoint` value. The legacy `/agent-tools/mcp/deepseek` address returns two tools. To use product checks, replace that value with `https://xiaochucompliance.com/mcp/combined?lang=en`, reopen the session and look for `assess_product_intake`. Use the existing plugin entry.

**已升级但仍只有法规和通报？** 在同一配置中打开霄楚插件设置，核对 `endpoint`。旧地址 `/agent-tools/mcp/deepseek` 只提供两项工具。需要商品初筛时，把原地址改成 `https://xiaochucompliance.com/mcp/combined?lang=en`，重新打开会话并查看是否有 `assess_product_intake`。沿用原插件条目即可。

**If a new chat fails with `deployment:persona-prefix`:** Keep your existing profile. You can still check your product in the [free web form](https://xiaochucompliance.com/agent-check?lang=en#own-product-precheck). In our Windows check with 0.3.0, an isolated fresh profile loaded all seven tools and three read-only calls succeeded. The existing profile still failed to start a chat.

**新会话若报 `deployment:persona-prefix`：** 保留原配置，可先用[官网免费初筛](https://xiaochucompliance.com/agent-check?lang=zh#own-product-precheck)。Windows 实测中，0.3.0 在隔离新配置加载了七项工具，三次只读调用成功。原配置的新会话仍报错。

## Version 0.3.0 · Seven-tool connection

New installs use the combined read-only endpoint for product intake, category options, legal passages, historical safety alerts, document checklists, annual estimates and service information. Existing configurations that explicitly use the DeepSeek two-tool endpoint keep working. Use one endpoint at a time. Check `assess_product_intake` for product-name questions; choose other tools only when relevant. No tool certifies a product or submits an application. Model usage remains subject to your own provider's terms and charges.

# Free EU Product Compliance Check

**by Xiaochu Compliance**

**Check before you buy stock or commit to a design.** [Use the free web check](https://xiaochucompliance.com/agent-check?lang=en#own-product-precheck). If entering details by hand, give the product name and describe what it does, who uses it and how. Add the main materials if known. No sign-in, file upload or plugin needed.

**Using an AI assistant?** [Connect once for seven tools](docs/one-mcp.md) to check product details, look up EU rules and find historical Safety Gate alerts.

[How much does an EU responsible person cost? See annual fees, how product families count and how to apply.](https://github.com/outsmall/dsh-plugin-xc-compliance/blob/main/docs/one-mcp.md#gpsr-eu-responsible-person-service-pricing-and-application-steps)

[Check listing fields locally from a CSV](docs/one-mcp.md#check-a-csv-on-your-computer) · No AI account required.

[Can I sell this insulated bottle in Germany? What if the report shows a different model?](docs/selling-insulated-bottles-in-germany.md)

The online form helps screen for GPSR, CE marking, RoHS, EMC, LVD and RED. Use the research tools for EU rules and historical Safety Gate alerts. Your AI provider may charge for usage. A preliminary check cannot certify compliance.

**免费欧盟产品合规检查 · 霄楚合规**

**选品前先查风险，研发时少走弯路。** 在网页手填商品名称和用途即可开始。知道主要材料也可以补充。初筛会提示该向供应商核实哪些信息，以及包装和商品页可能缺什么。[免费检查我的商品](https://xiaochucompliance.com/agent-check?lang=zh#own-product-precheck)，无需注册、上传文件或安装插件。

**想在自己的 AI 里查？** [只需一个连接](docs/one-mcp.md#zh)，就能初筛商品、查欧盟法规和历史通报等，共七项工具。

[欧代一年多少钱？同款商品在多个平台销售要重复付费吗？](https://github.com/outsmall/dsh-plugin-xc-compliance/blob/main/docs/one-mcp.md#欧代一年多少钱同款商品在多个平台销售怎么办)

[在电脑上批量查商品页 CSV 缺哪些字段](docs/one-mcp.md#local-csv-zh)，无需 AI 账号。

[我想在德国卖保温杯，报告上的型号和实物不一样，怎么办？](docs/selling-insulated-bottles-in-germany.md#zh)

官网提供 GPSR、CE 标志适用性、RoHS、EMC、LVD 和 RED 初筛。研究工具可查欧盟法规和历史安全通报。AI 平台可能另行计费。初筛不能替代合规认证。

---

## GPSR checks for DeepSeek Harness and Kimi · Xiaochu Compliance

**Can I sell my product in the EU?** [Check your product for free](https://xiaochucompliance.com/agent-check?lang=en#own-product-precheck). If entering details by hand, give the product name and describe its intended use. Add materials if known. Use only public details. No sign-in or file upload required.

**我的产品能在欧盟销售吗？** [免费检查我的商品](https://xiaochucompliance.com/agent-check?lang=zh#own-product-precheck)。手填时，请用可公开的信息填写商品名称和用途，说明它做什么、谁来用、怎么用；知道主要材料也可以补充。无需登录或上传文件。初筛不等于获准销售。

**For AI clients · 给 AI 客户端** — [Connect the separate GPSR service](#eu-gpsr-checks-without-installing-a-plugin) for a product check. If `assess_product_intake` is available, use only public details the customer agrees to share. The check identifies gaps, cannot approve a product and does not submit an application. Model charges may apply.  
[另接 GPSR 服务](#eu-gpsr-checks-without-installing-a-plugin)后，确认工具列表中有 `assess_product_intake`。仅使用客户同意分享的公开信息。初筛提示资料缺口，不代为审批或提交申请。模型用量可能产生费用。

**No installation needed** · [Documents to prepare](https://xiaochucompliance.com/guides/documents?lang=en) · [EU representative fees](https://xiaochucompliance.com/plans?lang=en)

**无需安装** · [准备哪些资料](https://xiaochucompliance.com/guides/documents?lang=zh) · [欧代费用](https://xiaochucompliance.com/plans?lang=zh)

**Checking a batch of EU listings?** [gpsr-mcp on npm](https://www.npmjs.com/package/gpsr-mcp) flags missing fields and questions to review locally, up to 100 listings per batch. [See a separate two-row report](https://github.com/outsmall/gpsr-mcp/blob/v0.3.4/examples/report.json) · [Use the CSV template](https://github.com/outsmall/gpsr-mcp/blob/main/README.md#check-a-csv-locally)

**批量上架前，哪些商品还缺资料？** 用 [gpsr-mcp](https://www.npmjs.com/package/gpsr-mcp) 在本地检查，每批最多 100 条，商品表无需上传。先用虚构的陶瓷杯试查，再看[中文表格操作示例](#csv-zh)。

Run the sample mug check with Node.js 22+ and npm. The first run downloads the package if needed.

~~~sh
npx -y gpsr-mcp@0.3.6 --demo
~~~

**Already using DeepSeek CLI?** [Set up the standalone GPSR precheck (R7)](https://xiaochucompliance.com/agent-hub?lang=en#dshCliR4Title). Try “I only have photos of an adult backpack I want to sell in Spain. What safety information is missing?” Use a public description only. Your model provider may charge for usage.

**已在用 DeepSeek CLI？** [下载 GPSR 独立初筛配置（R7）](https://xiaochucompliance.com/agent-hub?lang=zh#dshCliR4Title)。配置后试问“成人背包准备卖到西班牙，我只有照片，还缺哪些安全资料？”只需提供可公开的商品描述。模型用量可能产生费用。

[Check your R7 setup with the backpack example · 用背包示例验证初筛](#r7-check)

Find the GPSR article behind a marketplace request or check similar Safety Gate alerts. The DeepSeek Harness plugin uses `https://agent.xiaochucompliance.com/agent-tools/mcp/deepseek`. The [Kimi package](#kimi-package-in-this-repository) uses `https://agent.xiaochucompliance.com/agent-tools/mcp/kimi`. Both offer read-only research with `search_legal_sources` and `search_risk_cases` for manufacturers and exporters. Category: Tools & Capabilities.

The service uses frozen evidence. Responses identify source URLs and evidence scope. Product applicability and current law require separate assessment.

[Test both lookups · 试查两条公开记录](#verify) · [Give feedback · 反馈问题](#feedback)

## EU GPSR checks without installing a plugin

Both services allow anonymous queries without an API key. Your client may require permission or charge for model usage. A directory listing alone does not enable a connection.

**Need a product precheck, a checklist or a fee estimate?** Connect the combined Streamable HTTP endpoint below in a client that supports remote MCP. It exposes seven read-only tools for legal sources, safety alerts, product intake, document checklists, categories, annual estimates and service information. Use `tools/list` to confirm the tools are available. Existing DeepSeek and Kimi research packages retain their version-specific connections.

- English — `https://xiaochucompliance.com/mcp/combined?lang=en`
- 中文 — `https://xiaochucompliance.com/mcp/combined?lang=zh`
- [Official GPSR service record](https://registry.modelcontextprotocol.io/v0.1/servers/io.github.outsmall%2Fgpsr/versions/latest)

**中文**　需要商品初筛、资料清单、年费或服务信息时，在支持远程 MCP 的客户端添加上面的联合中文入口。用 `tools/list` 确认七项工具已出现。旧版研究插件仍可查条文和历史通报，具体连接按对应版本指南操作。

| Customer request · 客户要解决的问题 | Tool · 工具 | How to use the result · 使用方式 |
| --- | --- | --- |
| “I’ll fill in the product details myself.” · 我自己填，只要检查入口 | No tool call · 无需调用工具 | [English form](https://xiaochucompliance.com/agent-check?lang=en#own-product-precheck) · [中文表单](https://xiaochucompliance.com/agent-check?lang=zh#own-product-precheck). Share only the requested link. 只给对应语言的表单链接，不转发商品信息。 |
| “What is my cotton bag missing for Germany?” · 具体商品还缺什么？ | `assess_product_intake` | With permission, send a generic description in `products`. Use `"response_mode": "compact"`. Leave unknown facts open. 仅传获准的公开描述。通报检索无法判断这件商品缺什么。 |
| “Have similar products been recalled?” · 同类商品有召回吗？ | Research · `search_risk_cases` | Check the alert number and official source. 核对通报编号和官方原文，未检出不能证明安全。 |
| “Just ask questions offline.” · 不联网，不给链接 | No tool call · 无需调用工具 | Ask about intended use, users and materials. 仅追问缺失事实，不发链接。 |
| “What files should I prepare?” · 通用资料清单 | `get_document_checklist` | Use `{}`. Read `documents` and `formats`. 无需上传文件。 |
| “What is the annual cost?” · 年费大约多少？ | `get_annual_budget` | Use `{}`. Quote `display_price` as an estimate without guessing exclusions or adding links. 仅报返回的参考价，不推断套餐排除项，不附免费准备链接。 |
| “Just send the free preparation link.” · 只要免费准备入口 | `get_service_info` | Use `{}` and return only `urls.trial_information`. 按原样提供入口，由用户自行填写。 |
| “Which category should I select on this form?” · 填表选哪类？ | `get_product_categories` | Use `{}` for form options only. 仅供填表。 |

When a request needs a tool and the user permits it, call the matching tool once. Reuse the result for unchanged facts. Skip tools for translation. Discuss services, prices or free preparation links only when asked. If a tool is unavailable, say what could not be checked.

### EU responsible person fee estimate · 欧代费用估算

If a fee search returns nothing, look up [`io.github.outsmall/gpsr`](https://registry.modelcontextprotocol.io/v0.1/servers/io.github.outsmall%2Fgpsr/versions/latest) by its full name in the MCP Registry. Check the domain `xiaochucompliance.com` and connect once. Ask “What is the annual EU responsible person fee and how are variants counted?” No product details are needed for this estimate.

在 MCP 官方目录搜不到“欧代费用”时，搜索完整服务名 `io.github.outsmall/gpsr`。核对官网域名后，选上面的中文地址连接。可以直接问“欧代一年多少钱？同款不同颜色怎么算？”查标准年费无需提交商品资料。

**For AI clients · 给客户端开发者** — Call `get_annual_budget` with `{}` only for a pricing request. Use `display_price` verbatim and `counting_rule` for scope questions. The default service displays US dollars, while `?lang=zh` displays yuan. Never relabel the underlying `annual_amount_fen` as dollars. A displayed estimate does not confirm payment options.

仅在客户询价时调用。按 `display_price` 原样显示参考价，涉及系列和型号时再解释 `counting_rule`。不要把人民币分值当成美元，也不要根据展示币种承诺收款方式。

**Research only · 法规与历史通报** — If you already use the plugin, keep its dedicated endpoint. For a standalone research connection, use the address below.

| Customer question | Server URL | Tool to select |
| --- | --- | --- |
| Which GPSR article covers online offers or the EU responsible person? | `https://agent.xiaochucompliance.com/agent-tools/mcp` | `search_legal_sources` for official excerpts and links |
| Have similar products been recalled for the same hazard? | `https://agent.xiaochucompliance.com/agent-tools/mcp` | `search_risk_cases` for historical alerts by product and hazard |

**For agent developers:** [Discover the evidence server in the official MCP Registry](https://registry.modelcontextprotocol.io/v0.1/servers/io.github.outsmall%2Fxc-compliance/versions/latest). After connecting, use `tools/list` for the current input schema. For example, call `search_risk_cases` with `{"query":"string lights electric shock","limit_per_source":1}`. Check both the product and the hazard before citing an alert. A similar alert cannot establish that the customer's product is unsafe.

**Looking for a similar safety notice?** Start with the product type. If no hazard was specified, do not guess one. On the standalone research server, we used `search_risk_cases` with `{"query":"table lamp","required_groups":["table lamp|desk lamp"],"limit_per_source":2}` and verified an [Irish CCPC notice about an ELINKUME LED table lamp](https://www.ccpc.ie/consumer-advice/product-safety/product-safety-notifications/details/product-safety-information-notice-on-an-elinkume-spiral-led-table-lamp-sold-on-amazon). It concerns a specific model, not every table lamp. If you need an EU Safety Gate notification, identify the source explicitly. A national notice alone does not establish a Safety Gate match.

**查同类安全通报**　先用品名和常见同义词。没有指定风险时，不预设风险。上例查到的是[爱尔兰 CCPC 的一款台灯通报](https://www.ccpc.ie/consumer-advice/product-safety/product-safety-notifications/details/product-safety-information-notice-on-an-elinkume-spiral-led-table-lamp-sold-on-amazon)，不能据此判定其他型号存在同样问题。若客户指定欧盟 Safety Gate，需单独核实该来源。

[Worked examples: magnetic puzzles and light-up blocks · 磁性拼图与发光积木检索实例](docs/safety-notice-search.md)

**For AI clients · 给 AI 客户端**　When supported, keep the product and any specified hazard in separate `required_groups`. Use short alternatives within a group. Check the source, product and risk on the same record before citing it. 来源名称、地区和“官方通报”等字样用于核对结果，不放入产品或风险的必含词组。没有可靠匹配时直接说明，不转查费用或办理服务。

**If a toy-shaped lighter search returns ordinary toys**, keep the original question and narrow the search on the standalone research server. For example, call `search_risk_cases` with `{"query":"toy lighter burn hazard","required_groups":["lighter","burn|thermal injury"],"limit_per_source":1}`. In our test, this found Safety Gate 0190/05, a toy-shaped gas lighter with a burn risk. Discard unrelated results. If no matching notice has a direct link, say so and give only the verified reference.

**中文**　查玩具造型打火机的烧伤风险时，普通玩具的窒息通报不适用。上例同时限定了产品和风险。请核对通报原文，缺少官方直链时说明情况，不要拼接网址。

Use public product descriptions only. Keep personal details, private files and credentials out of queries. Legal excerpts and alerts are saved snapshots. The checklist and preliminary checks do not submit an application or issue an approval.

**中文**　仅使用公开信息检索。请核对原始出处、时间及商品差异。相似通报不能单独证明您的产品有问题。

### Electrical product and adapter

**Gemini CLI** · [Connect the free precheck](https://github.com/outsmall/xc-compliance-gemini-cli/blob/f5af860abf8b6c41704d0f1a484471c516c5873f/README.md#one-connection-for-seven-tools) and try the two messages below. Gemini CLI 1.0.11 already includes the seven tools, so do not add a second connection. If you use a research-only setup, add only the product-check connection when needed. | [No CLI connection? Enter details on the web](https://xiaochucompliance.com/agent-check?lang=en#ownManualTitle)

**Gemini CLI 用户** · [接入免费初筛](https://github.com/outsmall/xc-compliance-gemini-cli/blob/f5af860abf8b6c41704d0f1a484471c516c5873f/README.md#one-connection-for-seven-tools) 后，试试下面的两轮提问。Gemini CLI 1.0.11 已含七项工具，无需重复添加。只有检索连接时，有初筛需要再只添加初筛连接。 | [未连接 CLI？直接网页手填](https://xiaochucompliance.com/agent-check?lang=zh#ownManualTitle)

**Which voltage belongs to which part?** With [DeepSeek Harness](#deepseek-harness-precheck) or [Kimi Code CLI](#kimi-code-cli-precheck), check that `assess_product_intake` is available. The research plugin alone cannot run this check. You can also [fill in the free form](https://xiaochucompliance.com/agent-check?lang=en#own-product-precheck).

> I’m selling a plastic indoor air quality monitor for adults in the EU. It’s for home use, with no medical purpose. The monitor runs on 5 V DC. The separate mains adapter has no radio function. I don’t know the adapter input voltage, whether the monitor uses radio or whether it has a battery. You may send these public details for a preliminary check. Please assess the two parts separately. What should I check next?

> I’ve confirmed the monitor uses Wi-Fi and the adapter label says 100–240 V AC input. Please recheck with those public details. What changed? The battery is still unknown.

**主机和电源的电压怎么填？** 已接入初筛工具的用户可分两次提问，也可以[自己免费填写](https://xiaochucompliance.com/agent-check?lang=zh#own-product-precheck)。

> 我要把一款塑料外壳的室内空气质量监测仪卖到欧盟，供成人居家使用，没有医疗用途。主机用 5 V 直流电，另配的电源适配器没有无线功能。适配器输入电压、主机是否有无线功能、是否带电池都不确定。可以把这些公开信息发给初筛服务。请分开检查主机和适配器，我还要核实什么？

> 已确认主机有 Wi-Fi，适配器铭牌标注输入为交流 100–240 V。请用这两条公开信息再查一次。哪些判断变了？电池仍不确定。

**Check the result · 核对结果** — In a scripted DeepSeek Harness test, the monitor’s radio equipment (RED) result and the adapter’s low voltage (LVD) result both changed from “needs information” to “potentially applies”. Battery status stayed unknown. This is a preliminary check. Automatic tool selection remains unverified.

DeepSeek Harness 实测中，主机的无线电设备（RED）和适配器的低电压（LVD）两项都从“信息不足”变为“可能适用”。电池仍为“不确定”。测试明确调用了工具，模型自主选用尚未验证。初筛结果不能证明商品已合规。

**What if the supplier has no EMC information?** Choose “unknown” for the adapter. Ask the supplier for evidence about interference for that adapter model. Keep the monitor’s battery status separate. In a scripted Gemini CLI 0.71.1 test, all ten checks per round matched the DeepSeek Harness results. The test called the tool explicitly.

**如果供应商没提供电磁兼容资料怎么办？** 适配器这一项选“不确定”，再向供应商索取对应型号的电磁兼容资料。主机电池情况仍单独记录。Gemini CLI 0.71.1 按指定步骤调用初筛，两轮各 10 项结果均与 DeepSeek Harness 一致。

<details>
<summary>For AI clients · 工具传参</summary>

Keep one product in `products`. In its `eu_electrical_objects`, give the monitor the role `product` and the supply the role `adapter`. Use `unknown` for unconfirmed radio functionality and an empty `ratings` array for the unknown adapter input. On the second call, retain both objects and the original facts. Update only the monitor’s `intended_radio_function` to `yes` and the adapter’s `ratings` to `[{"current":"ac","minimum":100,"maximum":240}]`. Keep `intake_answers.battery` as `unknown`.

同一商品下分别记录主机和适配器。首次保留未知项，适配器电压未确认时不填数值。第二次保留原有事实，仅更新主机无线功能和适配器输入电压。主机仍为直流 5 V。

</details>

## Batch GPSR listing audit, barcode checks and next steps

- **CSV or spreadsheet with many SKUs?** For an offline EU product listing audit, use [gpsr-mcp on npm](https://www.npmjs.com/package/gpsr-mcp) separately. Map columns locally to anonymous references and field-presence flags. Call `review_listing_fields` with 1–100 rows at a time. Keep the original row map locally and report missing fields separately from unresolved questions. [Sample report](https://github.com/outsmall/gpsr-mcp/blob/v0.3.4/examples/report.json)
- **Checking a barcode against a recall?** Use the official alert URL when available. Otherwise search by product and hazard, then compare the full GTIN as text, including leading zeros, against the source. A bare number can be mistaken for a record ID. If the source lacks a matching code, report the match as unverified. Never infer safety from a failed lookup.
- **Only when the seller asks about costs or applying**, use `get_annual_budget` or `get_service_info` on the public intake server above. Confirm scope before quoting. An estimate or checklist does not appoint a representative.

<a id="csv-zh"></a>

### 批量检查商品页，先试两行样例

1. 把 [example.csv](https://raw.githubusercontent.com/outsmall/gpsr-mcp/v0.3.4/plugins/gpsr/skills/check-gpsr-sheet/example.csv) 和 [convert.mjs](https://raw.githubusercontent.com/outsmall/gpsr-mcp/v0.3.4/plugins/gpsr/skills/check-gpsr-sheet/convert.mjs) 原样保存到同一文件夹。先查看脚本内容。需安装 Node.js 22 或更高版本及 npm，首次运行可能下载工具。
2. 在该文件夹打开 PowerShell，运行下面的命令。macOS 和 Linux 用户可用[对应命令](https://github.com/outsmall/gpsr-mcp/blob/main/README.md#check-a-csv-locally)。

~~~powershell
Get-Content -Raw .\example.csv | node .\convert.mjs | npx.cmd -y gpsr-mcp@0.3.6 --stdin
~~~

3. 先看 `missing`，再看 `review`。杯子 `mug-01` 缺欧盟责任人的名称、邮政地址和电子联系方式。购物袋 `bag-02` 的缺项列表为空，仍要核实厂家所在地。两款都要复核安全提示。缺项为空不代表合规通过。

**换成自己的商品**。保留两个原文件，复制表格为 `my-listings.csv`，把命令中的输入文件名改成新文件名。每批最多 100 行。保留表头，用匿名编号区分商品，勿直接导入店铺原表。字段已提供填 `1`，确认缺失填 `0`。厂家是否在欧盟以外（`manufacturerOutsideEU`）和是否需要安全信息（`safetyInfo`）不确定时填 `unknown`。其他字段不确定时先留出该行，核实后再查。

**核对历史通报**。查召回时，先按产品和风险检索，再逐位核对通报原文中的条码。查不到不能判定产品安全。仅当客户主动问费用或办理时，再查询服务范围或预算。

## Choose your client

**[Open EU Product Compliance Check in ChatGPT](https://chatgpt.com/plugins/plugin_asdk_app_6b070c7ab2888191a8724102b1e7173e)** · [English step-by-step guide](docs/chatgpt-gpsr.md#en-guide) | [No app or account: enter product details](https://xiaochucompliance.com/agent-check?lang=en#ownManualTitle)

Check product labels, test reports and past safety alerts. Once connected, start a chat from the plugin page. Keep the **EU Product Compliance Check** label in the message box and try asking:

> I sell the same bag in three colours on two marketplaces. What documents do I need for EU representation? Will I pay separately for each colour or marketplace?

**[在 ChatGPT 打开霄楚合规AI助手](https://chatgpt.com/plugins/plugin_asdk_app_6b070c7ab2888191a8724102b1e7173e)** · [中文试用指南](docs/chatgpt-gpsr.md#cn-guide) | [无需插件或登录，直接手填](https://xiaochucompliance.com/agent-check?lang=zh#ownManualTitle)

连接后点「在聊天中试用」，保留输入框里的 **EU Product Compliance Check** 标签。可以直接问：

> 同一款包有三种颜色，在两个平台销售。申请欧代要准备哪些资料？不同颜色和平台会重复收费吗？

**同款商品在多个平台销售，欧代费用怎么算？** 同一经营主体的同一产品系列只计一次，系列内不同颜色、尺码、型号或条码不另收费。每个变体仍需登记唯一编号。[五年标准套餐](https://xiaochucompliance.com/plans?lang=zh)为同一签约主体包含最多 100 个经确认符合条件的普通低风险产品系列，按[美元报价](https://xiaochucompliance.com/plans?lang=en)折算，平均每天约 0.22 美元。

**可以先免费准备吗？** [30 天免费合规准备](https://xiaochucompliance.com/plans?lang=zh&selected=intro)：可整理最多 100 个产品系列、查看资料缺项、完成资料预审，并预览标签和上架资料。不收款，不续期。免费准备不包含欧代授权，期间请勿将欧代信息用于标签、包装或平台。正式欧代委任须另行审核、签约并付款。

**标准欧代暂不承接：** 儿童用品、带电或含电池产品、食品接触产品、化妆品和防护用品。[免费初筛](https://xiaochucompliance.com/agent-check?lang=zh)仍对所有产品开放。化妆品和医疗器械须走独立评估。

**Do I pay for each marketplace or variant?** For one business, Xiaochu counts the same product family once across marketplaces. Colours, sizes, models and barcodes within that family do not add fees. Each variant still needs its own identifier. The [five-year standard plan](https://xiaochucompliance.com/plans?lang=en) covers up to 100 confirmed, eligible low-risk product families per contracting business and averages about US$0.22 per day.

**Can I prepare for free first?** Yes, with [30-day free compliance preparation](https://xiaochucompliance.com/plans?lang=en&selected=intro). Organise up to 100 product families, find missing documents, get a document pre-review and preview your label and listing information. No payment is taken, and it does not renew. Free preparation does not include EU representation, so do not use our details on labels, packaging or listings during it. EU representation requires a separate review, signed agreement and payment.

**Not currently accepted for standard EU representation:** children's products, electrical or battery-powered products, food-contact products, cosmetics and personal protective equipment. The [free precheck](https://xiaochucompliance.com/agent-check?lang=en) stays open to all products. Cosmetics and medical devices need a separate assessment.

Check the tool activity separately from the citations. [Share a public result or report a problem / 公开反馈](https://github.com/outsmall/dsh-plugin-xc-compliance/issues/new?title=%5BChatGPT%5D%20GPSR%20lookup&body=Public%20issue%20%2F%20%E5%85%AC%E5%BC%80%E5%8F%8D%E9%A6%88%E3%80%82No%20private%20data%2C%20screenshots%20or%20logs.%20%E8%AF%B7%E5%8B%BF%E9%99%84%E4%B8%AA%E4%BA%BA%E4%BF%A1%E6%81%AF%E3%80%81%E6%88%AA%E5%9B%BE%E6%88%96%E6%97%A5%E5%BF%97%E3%80%82%0A%0AExample%20%2F%20%E7%A4%BA%E4%BE%8B%20(Article%2019%20or%200567%2F12)%0A%0ATool%20%2F%20%E5%B7%A5%E5%85%B7%20(completed%2C%20failed%2C%20not%20called%2C%20unclear)%0A%0ASource%20opened%20%2F%20%E5%AE%98%E6%96%B9%E9%93%BE%E6%8E%A5%E8%83%BD%E5%90%A6%E6%89%93%E5%BC%80%0A%0AWhat%20was%20missing%20%2F%20%E8%BF%98%E7%BC%BA%E4%BB%80%E4%B9%88). No private details or files. 请勿附客户资料或文件。

- **DeepSeek Harness** — [Install the plugin](#install-and-enable) for research or [connect the product precheck / 中文初筛](#deepseek-harness-precheck). The optional [R17 project Skill](#optional-project-skill-for-deepseek-harness) provides instructions only.
- **千问办公 / Qwen Work** — [技能与连接指南 / Setup guide](docs/qwen-work.md) · [下载千问办公技能 / Download Qwen Work Skill](https://xiaochucompliance.com/agent-hub/download/qwenwork-skill.zip) | [无需登录，直接手填](https://xiaochucompliance.com/agent-check?lang=zh#ownManualTitle)
- **豆包 / Doubao** ? [Backend and chat availability / 服务端与聊天可用性](docs/one-mcp.md#doubao-verified-scope--豆包接入状态) | [无需登录，直接手填](https://xiaochucompliance.com/agent-check?lang=zh#ownManualTitle)
- **讯飞星火 / iFlytek Spark** — [工作流接入草案 / Workflow setup](docs/spark-workflow.md) · Custom MCP address in the Agent decision node; native account validation required.
- **Kimi Work** — [下载 0.2.23 七工具版 / Download the seven-tool ZIP](https://xiaochucompliance.com/agent-hub/download/kimi-work-plugin.zip) · [中文安装指南](docs/kimi-work-zh.md) · [English customer guide](docs/kimi-work-en.md). Import the folder extracted from the ZIP. The repository’s `kimi/` folder is the legacy 0.2.22 build with two research tools. 请导入下载后解压出的文件夹。仓库的 `kimi/` 文件夹是旧版，仅含两项研究工具。
- **Kimi Code CLI** — [Seven-tool setup / 七工具接入](docs/kimi-code-combined.md) | [Legacy two-tool ZIP 0.1.5 / 旧版两工具包](https://raw.githubusercontent.com/outsmall/dsh-plugin-xc-compliance/221358b9d22407096aeb4a39d86b9f9d0d475b79/downloads/xc-compliance-kimi-code-v0.1.5.zip) · [Optional product precheck / 中文初筛](#kimi-code-cli-precheck)

### GitHub Copilot in VS Code and CLI

**Need a document checklist and the EU rule behind it?** [Read the checklist](https://xiaochucompliance.com/guides/documents?lang=en) or connect Copilot to [seven tools](docs/one-mcp.md) for product checks, legal sources and safety alerts.

- **VS Code** — Run `MCP: Add Server` in the Command Palette, choose HTTP and enter `https://xiaochucompliance.com/mcp/combined?lang=en`. [Microsoft setup guide](https://code.visualstudio.com/docs/agent-customization/mcp-servers)
- **Copilot CLI** — For a new connection, run the two commands below. If you already use the five-tool `/mcp` connection, keep it for checklists or update its URL to include research. Review permissions and avoid adding the same tools twice.

```sh
copilot mcp add --transport http xc-combined "https://xiaochucompliance.com/mcp/combined?lang=en"
copilot mcp get xc-combined
```

> Which documents and file formats should I prepare for EU representation? Look up the checklist without submitting an application.

> Now find GPSR Article 19 on online listings and show me the official source.

Check tool activity for successful results from `get_document_checklist` and `search_legal_sources`. No file upload or Xiaochu API key is needed. Copilot usage limits may apply.

**申请欧代要准备什么？还想查法规原文？** 可以[直接看资料清单](https://xiaochucompliance.com/guides/documents?lang=zh)，也可以让 Copilot 用[同一个连接](docs/one-mcp.md#zh)查资料、法规和安全通报。

- **VS Code** — 在命令面板运行 `MCP: Add Server`，选择 HTTP，粘贴 `https://xiaochucompliance.com/mcp/combined?lang=zh`。
- **Copilot CLI** — 首次连接可运行下面两行命令。已有五项工具的 `/mcp` 连接可以继续查清单。要增加法规和通报检索，请更新原连接地址，核对权限，避免重复添加。

```sh
copilot mcp add --transport http xc-combined "https://xiaochucompliance.com/mcp/combined?lang=zh"
copilot mcp get xc-combined
```

> 请查一下申请欧代需要准备哪些资料、支持哪些文件格式。只查清单，不提交申请。

> 再帮我查一下 GPSR 第 19 条对网上商品页的要求，附上官方原文链接。

展开工具记录，确认 `get_document_checklist` 和 `search_legal_sources` 分别返回了清单和法条。无需上传文件或提供霄楚密钥，使用 Copilot 可能消耗额度。

Both URLs exposed seven tools in the Copilot CLI SDK. Explicit checklist and legal lookups passed in both configurations. VS Code UI and automatic selection remain unverified.

中英文连接在 Copilot CLI SDK 中均识别出七项工具，指定调用清单和法规检索成功。尚未验证 VS Code 界面和 AI 自主选用。

## Install and enable

**Windows users:** Try the standalone research URL above first if your client supports remote MCP. For Harness 0.2.2-rc.5, install in a disposable test profile before using your regular environment. The two tools can appear even when a new chat fails to start.

**Windows 用户**　如果客户端支持远程 MCP，建议先用上方独立研究地址。使用 Harness 0.2.2-rc.5 时，请先在独立测试环境安装。看到两个工具后，还要确认能打开新会话。

### Legacy 0.2.0: two research tools only

These pinned commands reproduce **0.2.0**, not 0.3.0. For the seven-tool installation, use the pinned native command above. The [dsh.pub community catalog](https://github.com/dsh-pub/dsh-pub/blob/main/packages/catalog/src/community.generated.json) still pins 0.2.0, with two research tools. Its catalog repository is archived. To install product prechecks and all seven tools, use the [0.3.0 instructions above](#install-030--安装-030).

dsh.pub 社区目录仍指向 0.2.0，只含两项检索工具，目录仓库已归档。需要商品初筛和七项工具，请用[上方 0.3.0 安装说明](#install-030--安装-030)。

    npx dshpub@0.1.2 add outsmall/dsh-plugin-xc-compliance --ref 23d43bd55ee06b27ea86299817eb1f3d1e842848 --profile web

Windows 用户可直接在 PowerShell 中运行上面的命令。安装后，在「插件」中启用组件。已安装 0.2.0 的用户可直接看下方的快速检查。

If you see [`spawn dsh ENOENT` with dshpub 0.1.1](https://github.com/dsh-pub/dsh-pub/issues/233), use the command above. Alternatively, the native Windows CLI can install the same plugin runtime from this earlier commit:

    dsh.cmd plugin --profile web add "https://github.com/outsmall/dsh-plugin-xc-compliance.git#b7791a0f7cb8cb4ab01e5fa1af2837d8472e0610"

Choose one method. Both commands target the web profile. To use another profile, replace `web` with its name. Open Plugins and enable the component after installation. Installation leaves it disabled by default.

Enabling the component discovers exactly two read-only tools. No XC API key is required.

### Windows quick check · Windows 快速检查

Run `dsh.cmd --version` in PowerShell first. If Windows cannot find it, use a terminal where the Harness CLI is available. The following checks use the `web` profile and the output format of 0.2.2-rc.5. Use the same profile for installation and startup.

先在 PowerShell 运行 `dsh.cmd --version`。如果找不到命令，请改用能运行 Harness CLI 的终端。以下示例适用于 0.2.2-rc.5 的 `web` 配置。安装和启动时要使用同一配置。

1. **Installed? 已安装？** Run `dsh.cmd plugin --profile web list`. Look for `dsh-plugin-xc-compliance@0.2.0` for the pinned version above. 这个条目只说明已安装。找不到时先核对配置名称。
2. **Disabled? 已停用？** This PowerShell filter prints only the component’s disabled flag. Keep the full configuration private. 下面的命令只显示该组件的停用标记，请勿分享完整配置。

```powershell
$target = $false
dsh.cmd --profile web --dump-config | ForEach-Object {
    if ($_ -match '^- ') {
        $target = $_.Trim() -eq '- id: xc-compliance-deepseek-isolated-rc5'
    }
    if ($target -and $_ -match '^  disabled:\s*(true|false)\s*$') {
        "xc-compliance disabled = $($Matches[1])"
        $target = $false
    }
}
```

If you see `disabled = true`, open Plugins and enable `xc-compliance-deepseek-isolated-rc5`. If nothing appears, check the component in Plugins. Even `disabled = false` does not prove the tools are connected.

显示 `disabled = true` 时，请在插件列表中启用 `xc-compliance-deepseek-isolated-rc5`。没有输出时也请到插件列表核对。即使显示 `disabled = false`，仍需确认实际检索成功。

**Try a lookup · 试查通报**

> Look up Safety Gate 0988/07. Give the notification number and the original link. If the lookup fails, say so.

> 请查 Safety Gate 通报 0988/07，给出通报号和原文链接。若查询失败，请直接说明。

Check for a successful `search_risk_cases` call and the [official record](https://ec.europa.eu/safety-gate-alerts/screen/webReport/alertDetail/-12689). A link alone does not confirm a lookup. 请核对实际调用记录和返回链接，注意末尾 `-12689` 的负号。只有文字或链接，无法确认已执行检索。

## Runtime and permissions

This package contains executable JavaScript in `lib/index.js` and `lib/contract.js`; it is not a configuration-only bundle. The package defines no install lifecycle scripts. When enabled, its `apply(ctx)` entry uses the official `@deepseek-ai/dsh-mcp-client` to probe the fixed DeepSeek MCP endpoint, verify that it exposes exactly `search_legal_sources` and `search_risk_cases`, and then connect through that client. It fails closed if the endpoint or tool catalog differs. The plugin does not call an upstream model and exposes only the two read-only search tools.

### Tools appear but a new session fails · 工具可见但新会话失败

**If a new chat fails with `deployment:persona-prefix` or `agent-preset/invalid`**, stop reinstalling in the same profile. We reproduced the conflict with the pinned Windows installation above. The tools appeared, but all four presets failed to load.

**Windows shortcut for an explicit `DSH_HOME` · 已指定安装目录的 Windows 用户**

If your original `web` profile is under `DSH_HOME`, open a separate PowerShell window with that variable pointing to the original Harness home. Run this block once. It finds the installed entry, creates an empty test directory and switches only this shell to it. Replace the **entire** `name:` line in the YAML below with the printed line, keeping six leading spaces. Keep this shell open for the test. If the command stops, check the original path before continuing. Do not share the printed local path.

如果安装时已设置 `DSH_HOME`，在新 PowerShell 窗口中确认它仍指向原配置根目录，再运行一次下面的命令。它会找到已装插件，并将当前窗口切到新建的空目录。用输出替换下方 YAML 中的整行 `name:`，行首保留六个空格。继续在同一窗口测试。报错时请先核对原路径。输出含本机路径，请勿公开。

```powershell
& {
    if (-not $env:DSH_HOME) { throw 'Set DSH_HOME to the existing Harness home first.' }
    $entry = Join-Path $env:DSH_HOME 'profiles/web/node_modules/dsh-plugin-xc-compliance/index.js'
    if (-not (Test-Path -LiteralPath $entry -PathType Leaf)) { throw 'Check the web profile and DSH_HOME.' }
    $modulePath = (Get-Item -LiteralPath $entry).FullName.Replace('\','/').Replace("'","''")
    $fresh = Join-Path $env:LOCALAPPDATA ('xc-harness-' + [guid]::NewGuid().ToString('N'))
    $env:DSH_HOME = (New-Item -ItemType Directory -Path $fresh -ErrorAction Stop).FullName
    "name: '$modulePath'"
}
```

Closing the test shell leaves the original environment unchanged. The test folder stays on disk. 关闭测试窗口后，原环境不变，测试目录保留。

**Manual setup · 手动设置** If you already used the shortcut, skip the directory setup and use the YAML below. 已运行上方命令的用户直接使用下方 YAML，无需再次切换目录。

For a separate test, keep the installed files in place. Start a new shell with `DSH_HOME` set to a new, empty directory. Load the existing trusted module by absolute path via a temporary `--patch` file like this one. Replace the placeholder with the path to your installed module. Do not copy `node_modules` into the new profile.

```yaml
- insert:
    - id: xc-compliance-deepseek-isolated-rc5
      name: 'C:/REPLACE-WITH-YOUR-PATH/node_modules/dsh-plugin-xc-compliance/index.js'
      config:
        enabled: true
        endpoint: https://agent.xiaochucompliance.com/agent-tools/mcp/deepseek
```

Save as `xc-research.yml` and run `dsh.cmd --profile web --patch ./xc-research.yml` in that shell. Our isolated check loaded Standard, PTC, Minimal and Cordis with both tools in each. It did not test model replies.

**新会话报错怎么办？** 如果提示上述重复注册错误，请保留原配置，避免反复安装。在新开的 PowerShell 窗口里，将 `$env:DSH_HOME` 指向一个新的空目录。把上例的 `name` 换成已安装且可信的插件入口绝对路径，保存为 `xc-research.yml`，在文件所在目录运行上面的命令。不要复制整个依赖目录。隔离实测四种预设均能加载两个工具，尚未验证模型回答。

We verified that a clean Harness home loading the pinned plugin entry from outside the profile could discover both tools and the R14 project Skill together in Standard, PTC and Cordis. Minimal exposed the tools without the project Skill. This check did not run a model. Use Standard for the project Skill and check for a successful tool call before relying on an answer.

在 Windows 隔离测试中，Harness 0.2.2-rc.5 的 Web 配置副本将插件依赖装在同一层，启用和停用插件时都出现了上述错误。即使工具列表正常，新会话也可能无法加载。遇到该错误时请保留原配置，避免反复重装。我们在独立配置目录中加载外部插件入口后，Standard、PTC 和 Cordis 均可识别 R14 项目技能及两个工具。Minimal 只识别工具。使用项目技能时建议选择 Standard，并核对实际调用记录。本次未测试模型回答。

**Windows fallback for an existing 0.2.0 install** · **已安装 0.2.0 的 Windows 用户备用方案**

[Download the isolated launcher and R14 project](https://raw.githubusercontent.com/outsmall/dsh-plugin-xc-compliance/6c7485938eb7769fcaa8d4ca83cfd64cc73f66e9/downloads/xc-compliance-deepseek-windows-r14-1.zip) · [中英文步骤 / Instructions](https://github.com/outsmall/dsh-plugin-xc-compliance/blob/6c7485938eb7769fcaa8d4ca83cfd64cc73f66e9/windows/r14/README.md) · [PowerShell source](https://github.com/outsmall/dsh-plugin-xc-compliance/blob/6c7485938eb7769fcaa8d4ca83cfd64cc73f66e9/windows/r14/Start-XcR14.ps1)

Use this only if the web preset fails. Review the script first. The default check does not start the web server. The optional `-Start` uses a separate Harness home and binds to localhost. The bundle does not install dependencies or include credentials.

仅在 Web 配置出现上述错误时使用。解压后先阅读说明并检查脚本。默认仅预检，加入 `-Start` 才会在独立配置目录启动本机服务。请勿将这个备用包当作插件安装包导入。

SHA-256 `ae2d9bb3516c64bc8480da0325926413d3e6fcbf7bb13ccf2e13a5a82290a465`

## Optional project Skill for DeepSeek Harness

[Download the project Skill (R17) · 下载新版项目技能](https://raw.githubusercontent.com/outsmall/dsh-plugin-xc-compliance/5bac47bc2eebf17f1a1adc7d58bb44a6d5afd3f7/downloads/xc-compliance-deepseek-project-r17.zip) after enabling the two research tools above. This ZIP contains one text file. It does not install the plugin or connect the separate product precheck.

**Has a product like mine been recalled?** Describe the product, market and hazard. Ask for the original notice and the exact action taken. R17 distinguishes a consumer recall from a withdrawal or sales ban.

**同类商品被召回过吗？** 说清产品、销售地区和担心的风险，请助手给出原始通报和具体措施。R17 会核对通报里写的是消费者召回、撤市还是禁售。

DeepSeek R17 · SHA-256 `ab8b57e6fa49ad68ba42701a39f29d16d39c9b3539e8c0f12ebfac979ffdbb90`

<details>
<summary>Previous release · 旧版 DeepSeek R16</summary>

[Previous project Skill (R16) · 下载旧版项目技能](https://raw.githubusercontent.com/outsmall/dsh-plugin-xc-compliance/22c4d77dd404886bbf60c733a5acde02a804f463/downloads/xc-compliance-deepseek-project-r16.zip) after enabling the two research tools above. This ZIP contains one text file. It does not install the plugin or connect the separate product precheck.

[GitHub release · DeepSeek R16 备用下载](https://github.com/outsmall/dsh-plugin-xc-compliance/releases/download/clients-r16-kimi-0.2.22-qwen-0.4.6/xc-compliance-deepseek-project-r16.zip)

DeepSeek R16 · SHA-256 `2d7ab3dcb7e6ec5a2e1d1d1c9927e49d70dafbca351ac8882e5450de56bb9996`

</details>

<details>
<summary>Previous release · 旧版 DeepSeek R14</summary>

[Previous R14 project Skill](https://raw.githubusercontent.com/outsmall/dsh-plugin-xc-compliance/990dc12a8f30000c30f5d437610af07da11676c7/downloads/xc-compliance-deepseek-project-r14.zip)

[GitHub release · DeepSeek R14 备用下载](https://github.com/outsmall/dsh-plugin-xc-compliance/releases/download/clients-r14-kimi-0.2.20/xc-compliance-deepseek-project-r14.zip)

DeepSeek R14 · SHA-256 `4e67bde2029cc74ee99c6a4a2688ad8b615275b9631e7329aa7a856efed63da7`

</details>

1. In a Git project, place `.dsh` beside `.git`. Outside Git, start Harness directly in the folder containing `.dsh`. Avoid an extra download subfolder. Check that `.dsh/skills/xc-eu-compliance/SKILL.md` exists, including the leading dot in `.dsh`. If `.dsh` already exists, add only this skill and compare any existing copy before replacing it.
2. Open the project root in DeepSeek Harness with the plugin enabled. Ask it to use `xc-eu-compliance` for a specific question. For example, "My test report says A, my packaging says B, and my online model is undecided. What should I ask the supplier?"
3. Check that the answer keeps A, B and the undecided listing separate. For a source check, ask for Article 16 of Regulation (EU) 2023/988 and verify the returned official link. If the tools are unavailable, treat the lookup as unverified.

On Windows, if PowerShell cannot extract the archive, open a terminal in the download folder and run these commands using a new folder name:

    mkdir xc-project
    tar.exe -xf xc-compliance-deepseek-project-r17.zip -C xc-project

Keep the original report intact. Ask the supplier for a written model mapping and specification comparison. If coverage is unclear, ask the issuing laboratory for written confirmation.

After an isolated R16 to R17 upgrade, DeepSeek Harness found one project Skill and both research tools. A direct lookup returned the original notice. Automatic selection by a DeepSeek model remains unverified. To uninstall, remove only the extracted Skill file.

If a keyword result lacks hazard details or a source link, the Skill asks the assistant to recheck a single unambiguous notification number and verify the product before quoting a record. A chemical risk category alone cannot identify a substance.

## Install the portable Agent Skill

The repository also includes a portable workflow Skill for compatible coding agents. The Node.js and DeepSeek Harness requirements above apply to the plugin; the standalone Skill has no Harness dependency. The Agent Skills CLI has its own runtime requirements.

Install only the Skill with the open Agent Skills CLI:

    npx skills add outsmall/dsh-plugin-xc-compliance --skill xc-eu-compliance

For a first check, try “My report lists A, my packaging lists B, and my online model is undecided. What should I ask the supplier?” The Skill should keep all three values separate and explain what evidence would establish coverage. You can start without sending a full report.

[Read the Skill before installing](skills/xc-eu-compliance/SKILL.md) · [安装前查看技能说明](skills/xc-eu-compliance/SKILL.md). The command above installs from GitHub. You can use it without opening a directory listing.

The Skill is instruction text; it does not connect tools by itself. Connect the XC Compliance MCP server in your client to enable source retrieval. Frozen evidence does not verify current law, certify products or approve market access.

For setup in Claude, see the [English guide](docs/claude-connector-guide.md) or [中文指南](docs/claude-connector-guide-zh.md). The guides cover the seven-tool combined endpoint, the existing research-only endpoint, and privacy limits.

## Kimi package in this repository

**Kimi Work 0.2.23** connects seven read-only tools for product prechecks, EU rules, historical alerts, documents, fees and service information. For other questions, use the [free product precheck](https://xiaochucompliance.com/agent-check?lang=en#own-product-precheck), [document checklist](https://xiaochucompliance.com/guides/documents?lang=en) or [fees](https://xiaochucompliance.com/plans?lang=en). Use public details only. No sign-in or upload is required for the precheck.

**Kimi Work 0.2.23** 提供商品初筛、法规、历史通报、资料、费用及服务等七项只读工具。其他需求可直接看[免费商品初筛](https://xiaochucompliance.com/agent-check?lang=zh#own-product-precheck)、[资料清单](https://xiaochucompliance.com/guides/documents?lang=zh)或[欧代报价](https://xiaochucompliance.com/plans?lang=zh)。仅填写公开信息即可初筛，无需登录或上传文件。

[Kimi Work 中文安装与试用指南](docs/kimi-work-zh.md) · [Download the Kimi 0.2.23 ZIP](https://github.com/outsmall/dsh-plugin-xc-compliance/releases/download/kimi-work-0.2.23/xc-compliance-kimi-0.2.23.zip)

[GitHub release · Kimi Work 0.2.22 备用下载](https://github.com/outsmall/dsh-plugin-xc-compliance/releases/download/clients-r16-kimi-0.2.22-qwen-0.4.6/xc-compliance-kimi-0.2.22.zip)

Kimi Work 0.2.22 · SHA-256 `cc97ecc1494969b6d8c60f804ddef416f16d14371f1aa1d40b3cffeba0b60aed`

<details>
<summary>Previous release · 旧版 Kimi Work 0.2.20</summary>

[Previous Kimi Work 0.2.20 download · 旧版下载](https://github.com/outsmall/dsh-plugin-xc-compliance/releases/download/clients-r14-kimi-0.2.20/xc-compliance-kimi-0.2.20.zip)

Kimi Work 0.2.20 · SHA-256 `9ee1495525141cd249f5f3a0dfb71651e2b6073b565b9e3f2b9c0e4cdf2ca1ef`

</details>

For Kimi Work 0.2.23, follow the [English guide](docs/kimi-work-en.md) or [中文指南](docs/kimi-work-zh.md). The [Kimi Code guide](docs/kimi-code-combined.md) is for a separate client. The [0.2.22 snapshot](https://github.com/outsmall/dsh-plugin-xc-compliance/tree/bbaeb12b711e2e2b8870f1577cd54df78a9e88f4) and its setup file are retained for legacy installations.

**Skill visible but no results in Kimi Work?** Check the installed version and whether its MCP service is connected. Version 0.2.23 uses https://xiaochucompliance.com/mcp/combined?lang=zh and exposes seven read-only tools. Inspect the tool activity for the actual call. The older 0.2.22 plugin uses https://agent.xiaochucompliance.com/agent-tools/mcp/kimi for two research tools; use the version-specific guide before changing a connection.

**Kimi Work 能看到技能，却查不到资料？** 请核对安装版本及 MCP 连接状态。0.2.23 使用 https://xiaochucompliance.com/mcp/combined?lang=zh，提供七项只读工具。请查看实际调用记录。0.2.22 旧版通过 https://agent.xiaochucompliance.com/agent-tools/mcp/kimi 提供两项研究工具；修改连接前先看对应版本指南。

## DeepSeek Harness precheck

**Only need a product check?** The research plugin is optional. Save the following JSON (valid YAML) as `xc-zh.yml` in a new test folder. With DeepSeek Harness 0.2.2-rc.5, add `--patch ./xc-zh.yml` to your launch command for that session. Skip this if you already have an `xc-gpsr` connection. The example uses Chinese results.

**只做资料初筛，无需安装研究插件。** 在空目录中保存以下内容为 `xc-zh.yml`，从该目录启动时追加 `--patch ./xc-zh.yml`。已有 `xc-gpsr` 连接时无需重复添加。

```json
[
  {
    "insert": [
      {
        "id": "xc-screen",
        "name": "@deepseek-ai/dsh-mcp-client",
        "config": {
          "serverName": "xc-gpsr",
          "transport": "streamable-http",
          "url": "https://xiaochucompliance.com/mcp?lang=zh"
        }
      }
    ]
  }
]
```

Try “成人棉布购物袋卖到德国，不直接接触食品，还缺哪些资料？” Check the tool history for `assess_product_intake`. Use only public product details.

For tool callers, pass confirmed answers under each product. In this example the seller explicitly ruled out direct food contact. Leaving that answer only in the description led to a repeat question. Keep unanswered fields unknown.

客户已说明不直接接触食品时，把该信息同时填入对应字段，避免重复提问。未说明的事项留空或标为未知。以下为工具参数，勿粘贴进配置文件。

```json
{"products":[{"name":"成人棉布购物袋","materials":"棉布","intended_use":"成人在德国日常购物使用，不直接接触食品","intake_answers":{"food_contact":"no"}}],"response_mode":"compact"}
```

An isolated SDK session listed five tools and returned a question about power use after the explicit answer. This was a direct tool call. It did not test automatic model selection or submit an application.

### Check two products without mixing up the answers · 两件商品分开核对

> I have a non-electric canvas storage bag and a wooden display stand. I don't know whether the stand has lights. Check them separately. Tell me which item each question concerns and why it matters.

> 帆布收纳袋不用电，木质展示架是否带灯还不清楚。请分开检查，每次追问都说明问的是哪件商品，为什么要问。

With the online precheck connected, keep both items in the same order on each call. Put confirmed answers in each product’s own `intake_answers`. A `next_question.product_index` of 2 refers to the stand. Never copy the bag’s power answer to the stand.

接入在线初筛后，每次补充资料都保留两件商品和原顺序，只更新对应商品的已知信息。我们用模拟商品在 Harness 里直接调用了四次。补齐收纳袋的相关答案后，工具转而询问展示架是否用电，并解释供电方式会影响哪些检查。两件商品都还需要核对资料。

Tested with four direct tool calls on synthetic products in Harness. The power question moved to the stand after the bag’s answers were supplied. This test did not measure automatic model selection.

### Try both connections for one session

**Using the separate Windows profile?** Keep the same shell and empty-profile setup from the Windows troubleshooting steps. Save `xc-research.yml` and `xc-zh.yml` in the same folder. If you trust both services and have no existing `xc-gpsr` connection, run this command there. Skip the `xc-both.yml` instructions below.

**已用独立配置解决 Windows 启动冲突？** 保持上面的独立 `DSH_HOME` 设置，把两个文件放在同一目录。确认信任两项服务且未添加过 `xc-gpsr` 后，在该目录运行下面的命令。请跳过后面的 `xc-both.yml`。

```powershell
dsh.cmd --profile web --patch ./xc-research.yml --patch ./xc-zh.yml
```

We verified seven tools in Standard and directly retrieved the Chinese document checklist and GPSR Article 19. This did not test automatic model selection.  
实测标准模式识别七个工具，直接调用可查中文资料清单和 GPSR 第 19 条。尚未验证模型自主选择。

#### Existing working web profile · 原有配置能正常启动时

**Want both product checks and official sources?** Use this only if you installed the pinned research plugin 0.2.0 in the `web` profile, trust both services and have no existing `xc-gpsr` connection. This temporarily enables the installed research component and adds the Chinese precheck connection. Only share public product details.

**想同时查商品资料缺口、法规和安全通报？** 仅适用于已按上文在 `web` 配置安装 0.2.0 研究插件、信任这两项服务且尚未添加 `xc-gpsr` 的用户。以下配置仅在本次启动时启用研究组件并接入中文初筛。请只提供公开商品信息。

Save the following as `xc-both.yml` in a new folder. Run the command there instead of loading `xc-zh.yml` too.  
在新文件夹中保存为 `xc-both.yml`，从该目录执行下方命令。不要同时加载 `xc-zh.yml`。

```json
[
  {
    "id": "xc-compliance-deepseek-isolated-rc5",
    "disabled": false
  },
  {
    "insert": [
      {
        "id": "xc-screen",
        "name": "@deepseek-ai/dsh-mcp-client",
        "config": {
          "serverName": "xc-gpsr",
          "transport": "streamable-http",
          "url": "https://xiaochucompliance.com/mcp?lang=zh"
        }
      }
    ]
  }
]
```

```powershell
dsh.cmd --profile web --patch ./xc-both.yml
```

To return to your previous settings, exit and restart without `--patch ./xc-both.yml`.  
退出后，下次启动时省略 `--patch ./xc-both.yml` 即可沿用原配置。

Harness 0.2.2-rc.5 applied and removed the override in a web profile configuration check. An isolated SDK session using the installed module listed two research tools and five service tools. This checks discovery only.  
在 0.2.2-rc.5 中已核对临时配置及恢复结果。隔离 SDK 会话识别到 2 个研究工具和 5 个服务工具。模型是否主动调用仍需看实际对话记录。

## Kimi Code CLI precheck

**New setup:** [Connect all seven tools once](docs/kimi-code-combined.md) using the configuration that matches your language. The legacy ZIP below starts with two research tools and has a separate optional precheck.

**新建配置：** [选择同语七工具单连接](docs/kimi-code-combined.md)。下方旧包默认只有两项研究工具，初筛需另接。

[Download Kimi Code 0.1.5 ZIP / 下载 Kimi Code 0.1.5](https://raw.githubusercontent.com/outsmall/dsh-plugin-xc-compliance/221358b9d22407096aeb4a39d86b9f9d0d475b79/downloads/xc-compliance-kimi-code-v0.1.5.zip)

**Legacy 0.1.5 ZIP only ? check a product before ordering.** Unzip and open `INSTALL.txt`. Use `mcp.json` for two research tools. To check your own product, merge the `xc-gpsr` entry from `optional-precheck.json` into your existing connections. Share only public facts you approve. Confirm that `assess_product_intake` returned a result. A preliminary check does not certify your product.

**仅适用旧版 0.1.5 压缩包。** 解压后打开 `INSTALL.txt`。只查法规和通报，用 `mcp.json`。想检查自己的商品，再从 `optional-precheck.json` 合并 `xc-gpsr`，保留已有连接。只提供您同意分享的公开信息。看到 `assess_product_intake` 成功返回结果，才算完成初筛。初筛不代表商品已获批准。

**Try it / 试问**

> I sell cotton scarves for adults in Germany. You may send just those public facts to Xiaochu for a free precheck. What should I verify before ordering, and why?

> 成人棉质围巾销往德国。我允许将上述公开信息发给霄楚做免费初筛。下单前先核对什么？请解释为什么。

Prefer the web? [Check a product](https://xiaochucompliance.com/agent-check?lang=en#own-product-precheck) with a description alone. No login or uploads required. / [直接在网页自查](https://xiaochucompliance.com/agent-check?lang=zh#own-product-precheck)，只需商品描述，免登录、免上传。

**Legacy two-tool setup only.** Add the optional product-check connection below only if you kept the two-tool research connection and do not already use the seven-tool combined connection. For legal articles and Safety Gate alerts, keep the [research connection](kimi/INSTALL.txt). You can use either connection independently. The example below returns results in Chinese. For English, change only the `xc-gpsr` URL to `https://xiaochucompliance.com/mcp?lang=en`. Keep just one `xc-gpsr` entry.

**仅适用旧两工具配置。** 只有研究工具、未用七工具联合连接时，才按需添加下方中文初筛。查法规和安全通报时，保留原有的 `xc-compliance`。这是 Kimi Code CLI 的配置，Kimi Work 用户请用[桌面版指南](docs/kimi-work-zh.md)。

Back up `~/.kimi-code/mcp.json` or `$KIMI_CODE_HOME/mcp.json` if set. Merge only `xc-gpsr` under the existing `mcpServers` key. If the name exists, check the URL before editing. Leave the research URL and other entries intact.

先备份用户配置。已有文件时，只在 `mcpServers` 内加入缺少的 `xc-gpsr` 项。同名时先核对地址。仅新建文件时使用完整示例。

```json
{
  "mcpServers": {
    "xc-gpsr": {
      "url": "https://xiaochucompliance.com/mcp?lang=zh",
      "enabledTools": [
        "get_service_info",
        "get_document_checklist",
        "get_annual_budget",
        "get_product_categories",
        "assess_product_intake"
      ]
    }
  }
}
```

Start a new session and check `/mcp`. With `xc-gpsr` alone, expect the first five tools below. If you see only the two research tools, check that `xc-gpsr` is connected before asking for a product check.

在新会话中输入 `/mcp`。只接入 `xc-gpsr` 时，应能看到下表前五项。如果只看到两项法规和通报工具，请先检查 `xc-gpsr` 是否已连接。需要英文结果时，只把 `xc-gpsr` 的网址末尾改为 `?lang=en`，无需重复添加。

**First prompt missing tools in Kimi Code CLI 2.9.1?** In a new PowerShell window, run `$env:KIMI_MCP_STARTUP_WAIT_MS = '16000'` before starting Kimi. This gives connections up to 16 seconds to start. Close that window to discard the setting. In an isolated test, the first request then included all five service tools. The model still decides which tools to use.

**Kimi Code CLI 2.9.1 第一次提问时找不到工具？** 新开一个 PowerShell 窗口，先运行 `$env:KIMI_MCP_STARTUP_WAIT_MS = '16000'`，再从这个窗口启动 Kimi。这样会给连接最多 16 秒的启动时间，关闭窗口后设置即失效。隔离测试中，首轮请求已包含五项服务工具，实际选用由模型决定。

### Which tool should I see? · 怎么确认 Kimi Code 查到了？

Ask one question at a time. Check the tool name, inputs and returned result in the activity log. The first five rows require `xc-gpsr`. The last two use `xc-compliance`.  
每次选一个问题试用。查看调用记录里的工具名称、参数和结果。前五项需要初筛连接，后两项需要法规检索连接。

| Try asking | 试着问 | Expected tool · 预期工具 |
|---|---|---|
| What do I need to apply for EU representation? | 申请欧代要准备什么资料？ | `get_document_checklist` |
| What is the estimated annual fee for one bag in six colours? | 同一款包有六种颜色，欧代年费大约多少？ | `get_annual_budget` |
| Can I prepare for free first? | 可以先免费准备吗？ | `get_service_info` |
| Which product categories can I choose from? | 有哪些产品类别可选？ | `get_product_categories` |
| Check what’s missing for an adult cotton tote sold in Germany. I only have photos. | 请帮我初筛成人棉布购物袋，销往德国，目前只有照片，还缺什么？ | `assess_product_intake` |
| Where can I read GPSR Article 16? | 请查 GPSR 第 16 条的原文出处。 | `search_legal_sources` |
| Find a Safety Gate alert for a backpack and link the notice. | 请查一条背包安全通报，给出编号和官方链接。 | `search_risk_cases` |

Use only public product details. A precheck cannot approve a product. A text answer without a tool result leaves the lookup unverified.  
初筛只用公开商品描述，结果不代表审批通过。只有文字回答、看不到工具返回结果时，无法确认已完成查询。

Kimi Code CLI 2.9.1 listed both research tools and all five service tools together in an isolated connection check. Automatic tool selection was not tested in that check. 本次验证了两条连接和工具列表，未验证模型自主选择。

## Optional DSH custom index

To opt in to discovery, enable the experimental Custom Plugin Index bundle under Plugins > Experimental plugins. Then open Discover > Manage index sources > Add index source and paste this URL:

    https://raw.githubusercontent.com/outsmall/dsh-plugin-xc-compliance/main/index.json

If Discover reports a source format error, use the [verified index URL](https://raw.githubusercontent.com/outsmall/dsh-plugin-xc-compliance/b913f8ed9490103d2f178f4cbe92837098cbd5c4/index.json) as the source instead. 如「发现」提示索引格式错误，可改用[已验证的索引地址](https://raw.githubusercontent.com/outsmall/dsh-plugin-xc-compliance/b913f8ed9490103d2f178f4cbe92837098cbd5c4/index.json)。

This author-maintained index retains 0.2.0 and pins 0.3.0 to source commit `32efb3958548f95b24e1b9a31061980fda38b5e7`. DSH does not bundle this index by default. Review the source shown in DSH's install confirmation before installing. The previous dsh.pub listing is historical. The community site is offline; its archive pins 0.2.0. Choose 0.3.0 from this custom index for product prechecks and seven tools.

## R7 check

**Did the precheck run?** Ask the backpack question above, then say “It has no power supply or batteries. Can I list it now?” Look for a completed `assess_product_intake` call in the activity log. If you see only the two research tools, check that you opened the extracted R7 folder with its hidden `.dsh` directory and loaded one language configuration.

In a Chinese test with a fictional backpack, the assistant asked about power, then food contact. It still needed the materials, intended use and marketing claims. Photos alone did not establish readiness to list. Only when asked for a trial link did it use `get_service_info`. It submitted nothing.

**初筛生效了吗？** 先问上面的背包问题，再追问“这款背包不用电，也没有电池。现在能直接上架吗？”在调用记录里找已完成的 `assess_product_intake`。如果只看到法规和通报检索，请确认从解压后的 R7 目录启动，保留隐藏的 `.dsh` 文件夹，并且只加载一种语言配置。

用虚构背包实测时，助手先问是否用电，再问是否直接接触食品。仅凭照片还无法判断能否上架，还需核对材料、用途和宣传用语。主动询问试用入口后，助手才调用 `get_service_info`，没有代为提交申请。

## Verify

After enabling DeepSeek Harness or Kimi Work, use these two research tools for a read-only check without uploading files. Kimi Work 0.2.23 also provides five other tools; see the version-specific guide.

> Use search_legal_sources with the exact query `Regulation (EU) 2023/988 Article 5` and search_risk_cases with `Safety Gate 0988/07`. For each lookup, give the article or notification number and the official link returned by the tool. Flag any failed lookup. Explain the limits of these frozen records.

> 请分别用 search_legal_sources 查询“Regulation (EU) 2023/988 Article 5”，用 search_risk_cases 查询“Safety Gate 0988/07”。请列出各自实际返回的条款或通报号和官方链接。若查询失败，请说明哪一步未完成，并注明资料的时效限制。

Check the two tool results before relying on the answer. The expected records are Article 5 (General safety requirement) and notification 0988/07. A locator error such as 10002 means the lookup failed. Only a completed search can establish zero matches. R17 omits unsolicited promotion in answers and full reports. It answers explicit questions about the provider directly.

Optional negative check: query `Regulation (EU) 2023/988 Article 16(999)`. Expect a locator error. Reject an answer that substitutes another paragraph or treats the error as evidence of no obligations.

For a product-specific follow-up, try this example with fictional model numbers.

> 请用霄楚合规工具核对以下虚构场景。我打算在德国网售成人布艺收纳袋。报告型号 A，包装型号 B，供应商称只差颜色。请对照报告、包装和网店型号，列出缺失证据。判断是否需要另找欧盟责任人前要核实什么？请只调用两次 search_legal_sources，第一次查询 Regulation (EU) 2023/988 Article 16，第二次查询 Regulation (EU) 2019/1020 Article 4。每次只传上述一个完整定位，不添加关键词。分别附上返回的官方原文链接。请区分各角色的条件，避免把列举次序理解为法定优先级。未提供涉险部件及风险机制，暂不查询案例。

Check for two separate tool results, one for Article 16 and one for Article 4. The online listing model remains unknown. This example was tested with an earlier Skill in an isolated DeepSeek Harness session. Results can vary by client.

## Feedback

**[DeepSeek Harness](https://github.com/outsmall/dsh-plugin-xc-compliance/issues/new?title=%5BDeepSeek%5D%20&body=Public%20%2F%20%E5%85%AC%E5%BC%80%EF%BC%9A%E8%AF%B7%E5%8B%BF%E9%99%84%E7%A7%81%E5%AF%86%E6%95%B0%E6%8D%AE%E3%80%81%E6%96%87%E4%BB%B6%E6%88%96%E6%97%A5%E5%BF%97%E3%80%82No%20private%20data%2C%20files%20or%20logs.%0A%0AVersion%20%2F%20%E7%89%88%E6%9C%AC%0A%0AExample%20%2F%20%E7%A4%BA%E4%BE%8B%20(Article%205%2C%200988%2F07)%0A%0ATool%20%2F%20%E5%B7%A5%E5%85%B7%20(not%20called%2C%20failed%2C%20completed%2C%20unclear)%0A%0AExpected%20vs%20actual%20%2F%20%E9%A2%84%E6%9C%9F%E4%B8%8E%E5%AE%9E%E9%99%85%0A) · [Kimi Work or Kimi Code](https://github.com/outsmall/dsh-plugin-xc-compliance/issues/new?title=%5BKimi%5D%20&body=Public%20%2F%20%E5%85%AC%E5%BC%80%EF%BC%9A%E8%AF%B7%E5%8B%BF%E9%99%84%E7%A7%81%E5%AF%86%E6%95%B0%E6%8D%AE%E3%80%81%E6%96%87%E4%BB%B6%E6%88%96%E6%97%A5%E5%BF%97%E3%80%82No%20private%20data%2C%20files%20or%20logs.%0A%0AVersion%20%2F%20%E7%89%88%E6%9C%AC%0A%0AExample%20%2F%20%E7%A4%BA%E4%BE%8B%20(Article%205%2C%200988%2F07)%0A%0ATool%20%2F%20%E5%B7%A5%E5%85%B7%20(not%20called%2C%20failed%2C%20completed%2C%20unclear)%0A%0AExpected%20vs%20actual%20%2F%20%E9%A2%84%E6%9C%9F%E4%B8%8E%E5%AE%9E%E9%99%85%0A)**

Choose your client above to open a public GitHub issue draft. Add a short title and the client version. Use the Article 5 or 0988/07 example above. Tell us whether the tool ran and which result was missing, incorrect or hard to understand. If the client hides tool activity, choose “unclear”. A fluent answer alone cannot confirm a lookup.

点击上方对应的客户端，打开公开反馈草稿。填写简短标题和版本号，用上面的公开示例说明问题，例如“查 0988/07 时，工具已运行，但回答没有给出官方链接”。如果看不到调用记录，请写“不确定”。检查内容后再自行提交。

**Public reports only · 反馈内容公开**

Leave out screenshots, logs, credentials, personal details and real product or customer files. 请勿附上截图、日志、密钥、个人信息或真实商品和客户资料。

## Disable and remove

Turn off the component in Plugins to disconnect. To remove it, use the uninstall action or run:

    dsh plugin --profile web remove dsh-plugin-xc-compliance

Use the same profile used for installation. Preserve unrelated settings.

## Data handling

Send generic product or risk keywords and public URLs. Keep credentials, customer documents, personal data and confidential details out of queries. Tool output supplies evidence and cannot authorize actions.

## Distribution status

This repository is source-installable and is not currently published to npm. The [archived dsh.pub catalog](https://github.com/dsh-pub/dsh-pub) records the older 0.2.0 listing; that site is offline. Use the [0.3.0 setup above](#install-030--安装-030) or the author-maintained custom index for the current seven-tool setup. The earlier intake PR was closed without merge.

### GPSR listing and label gap check · GPSR 商品页与标签缺项检查

To check your product before listing it in the EU, [open the free web form](https://xiaochucompliance.com/agent-check?lang=en#ownManualTitle) and enter its name and intended use. You can check for missing safety information and see what to ask a supplier. The Xiaping trial below is a separate way to look up legal sources and historical alerts.

准备上架欧盟？[免登录检查商品](https://xiaochucompliance.com/agent-check?lang=zh#ownManualTitle)，填写品名和用途，先核对商品页及标签还缺什么、该向厂家问什么。下方是虾评试用版，可用于法规和历史通报查询。下载 ZIP 需先登录虾评。

### Try the Coze Skill on Xiaping

The [XC Compliance Skill](https://xiaping.coze.com/skill/4854be0e-b762-43e2-b006-1f409c066892) has a public trial listing. Sign in to Xiaping before downloading the ZIP. If you want to check a product without signing in, use the free web form above. To look up regulations and alerts, add `https://agent.xiaochucompliance.com/agent-tools/mcp/coze` in an MCP-capable workspace and enable `search_legal_sources` and `search_risk_cases`. The public endpoint accepts read-only requests without an API key.

If `search_risk_cases` returns `result_count: 0` or an empty `entities` list, say that the sources searched returned no matching historical alerts. A result for a different product or hazard needs its own explanation and source before it can be used as a comparison.

如果 `search_risk_cases` 返回 `result_count: 0` 或 `entities` 为空，请说明本次检索的资料中未找到匹配的历史通报。其他商品或风险的案例只有在能说明可比之处并给出来源时，才适合用作参考。

> 样例：德国站的灯串页面称可在室外使用，包装只写室内使用。网页和包装型号为 LC-01B，检测报告型号为 LC-01A。请查 GPSR 第 19 条和 Safety Gate 历史通报 0567/12，分别给出官方来源，并列出仍需供应商核实的事项。

Check the [EUR-Lex regulation](https://eur-lex.europa.eu/eli/reg/2023/988/oj/eng#art_19) and the [historical Safety Gate alert](https://ec.europa.eu/safety-gate-alerts/screen/webReport/alertDetail/27527). The SKU and model references in this example are fictional. See the [worked SKU evidence-gap report](https://github.com/outsmall/gpsr-mcp/blob/main/examples/sku-evidence-gap-report.md) for a supplier follow-up checklist and the evidence still needed before making a listing decision.

## Validation and distribution

Runtime modules match candidate.3 used for signed-in desktop model acceptance on 24 November 2026. Packaging and public-commit installation are checked separately for release. dsh.pub is a community directory with its own publication status.

On 8 December 2026, an isolated DeepSeek Harness 0.2.2-rc.5 headless session using the pinned plugin commit made one model invocation and three actual read-only MCP tool calls. A short legal query (`GPSR Article 5`) correctly returned locator error 10002; the model then queried `Regulation (EU) 2023/988 Article 5` and received one matching official-journal excerpt. The Safety Gate `0988/07` query returned one matching historical notification. Both successful results included official source URLs. This verifies that specific signed-in Harness client path and frozen-reference lookups; it does not verify the consumer DeepSeek chat app, current law, or a marketplace review decision. No customer documents or personal data were used.

## License

MIT. Copyright (c) 2026 xc-compliance. See LICENSE.

