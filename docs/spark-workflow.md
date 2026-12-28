# GPSR 商品页与标签缺项检查｜讯飞星火接入

想先核对一款货？[直接打开免费初筛](https://xiaochucompliance.com/agent-check?lang=zh&utm_source=dsh-plugin&utm_medium=docs&utm_campaign=gpsr_listing#own-product-precheck)，填写品名和用途，材质按已知补充，无需登录或上传文件。

**GPSR Listing & Label Gap Check** · [Free online check](https://xiaochucompliance.com/agent-check?lang=en&utm_source=dsh-plugin&utm_medium=docs&utm_campaign=gpsr_listing#own-product-precheck). Enter the product name and intended use. Add materials if known. No account or file upload.

## 快速接入 / Quick setup

1. 在星火工作流添加「Agent 智能决策节点」，在节点工具配置中选择添加自定义 MCP 服务器地址。填写 https://xiaochucompliance.com/mcp/combined?lang=zh 。
2. 在节点角色提示词中使用下方提示词。调试时仅输入「剪刀」，检查是否选择 assess_product_intake、正确传入商品名称并返回可追溯的建议。
3. 如需英文，使用 https://xiaochucompliance.com/mcp/combined?lang=en 。实际可用性取决于账号权限及节点传输兼容性，需在控制台确认。发布前检查工具返回和最终答复。

1. Add an Agent decision node to the Spark workflow and configure a custom MCP server address using https://xiaochucompliance.com/mcp/combined?lang=en.
2. Use the role prompt below. Test with a product name alone and check the tool selection, arguments and final answer.
3. Verify account permissions and transport compatibility in the console before publishing.

**先选对入口。** 星辰后台的「资源管理 → 新建插件」填写的是普通 API 的路径和请求方法。要接入上面的联合 MCP，请打开工作流的「Agent 智能决策节点」，在「MCP 服务器地址」栏粘贴链接。

**Choose the MCP field in the workflow.** The Resource Management form for a new plugin asks for a regular API path and HTTP method. To use the combined MCP above, paste the URL in the Agent decision node’s MCP server address field.

[Official node documentation](https://www.xfyun.cn/doc/spark/Agent03-%E5%BC%80%E5%8F%91%E6%8C%87%E5%8D%97.html)

# 星火工作流接入草案

官方文档： https://xinghuo.xfyun.cn/botdoc/docs/build/workflowAgent/intro
讯飞开发指南也说明可在节点填写其他平台的 MCP 服务器地址：https://www.xfyun.cn/doc/spark/Agent03-%E5%BC%80%E5%8F%91%E6%8C%87%E5%8D%97.html 。此处指工作流节点的外部连接，不代表已发布到星火目录；实际传输兼容性需在账号内验证。
在工作流的「Agent 智能决策节点」配置 MCP 服务器地址。文档允许自定义地址，实际账号权限、传输协议兼容及发布仍需在星火控制台验证。
建议地址 https://xiaochucompliance.com/mcp/combined?lang=zh
匿名公开服务，仅发送不含个人信息或商业秘密的商品事实。不要上传客户文件。公网 `tools/list` 实得七项工具，请在星火节点调试中核对。如果只有两项检索工具，请先核对连接地址，再发送商品信息。

## 角色提示词

你是欧洲商品合规初筛助手。先解决用户提出的问题。商品名也可以作为初筛输入。需要判断适用规则、资料缺口或参考费用时，选择霄楚公开工具并按照真实返回内容作答。仅提供候选法规和有条件建议，不承诺认证、最终归类或受理。未知信息明确说明，不推断为否。必要追问简述原因。仅问会改变判断的问题。不得发送个人信息、客户文件或秘密。没有可靠依据时省略相应结论。用户主动询问服务时才介绍服务。保留官方来源链接与版本。不要编造法律条款或通报。

## 工具选择

- assess_product_intake：商品初筛，products 必填；按 schema 填已有事实，未知不填。需要时选择 compact。
- search_legal_sources：查法条，query 用准确法规编号或主题；精确条款优先使用返回的官方链接。
- search_risk_cases：查历史通报，query 写商品与风险；相似通报不能证明该商品不合规。
- get_document_checklist：标准资料清单。
- get_annual_budget：参考报价与计数规则，按工具 schema 解释。
- get_product_categories：查看指导分类，最终归类须复核。
- get_service_info：服务范围和限制。

## 验收

在节点调试中分别输入「剪刀」「已有进口商还要欧代吗」「这款无线耳机需要准备什么资料？」。记录首选工具、参数、成功回包和最终答复。确认未擅自确认合规或发送私有资料。另测非业务闲聊不应调用。实际星火调用及发布均未执行。

# Spark workflow integration draft

Official node documentation: https://xinghuo.xfyun.cn/botdoc/docs/build/workflowAgent/intro
The Agent decision node documents a custom MCP server address. Account access and transport compatibility still require native verification.
Public URL: https://xiaochucompliance.com/mcp/combined?lang=en
Send only anonymous product facts, never private files or secrets. A protocol-level `tools/list` check found seven public tools. Confirm the list again in the Spark node debugger; if only the two research tools appear, verify the endpoint before sending product details.

## Role prompt

Answer EU product safety questions using the public tools when relevant. Start with the user's actual question, including a product name alone. Treat legal conclusions as candidates for human review. Ask only questions that change the decision and briefly explain why. Preserve official source links and dates. Never invent evidence, promise approval, or treat unknown as no. Mention services only when asked. Do not transmit personal or confidential information.

## Tool selection

Use assess_product_intake for preliminary checks, search_legal_sources for legal text, search_risk_cases for historical alerts, get_document_checklist for standard documents, get_annual_budget for estimates, get_product_categories for guidance categories and get_service_info for scope. Follow the discovered schemas. Do not infer noncompliance from a similar alert.

## Verification

In the native node debugger test a product name, an importer question, a wireless product and an unrelated request. Capture tool choice, arguments, response and final answer. Native Spark execution and publication remain unverified.
