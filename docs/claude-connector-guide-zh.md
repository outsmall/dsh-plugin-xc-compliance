<a id="免费欧盟产品合规检查"></a>

# GPSR 商品页与标签缺项检查｜Claude 免费欧盟产品合规检查

**霄楚合规**

准备将商品销往欧洲？用简短的产品描述初查可能适用的法规和资料缺口。[官网免费检查](https://xiaochucompliance.com/agent-check?lang=zh&utm_source=dsh-plugin&utm_medium=docs&utm_campaign=gpsr_listing#own-product-precheck)无需登录或上传文件。

**在 Claude 中使用：** [打开 Claude 目录的免费欧盟产品合规检查](https://claude.ai/directory/free-eu-product-compliance-check)。登录 Claude 后即可查看连接器和连接状态。连接器提供七项只读工具，无需霄楚账号。无需登录时，可使用上方官网免费检查。

**办理欧代前可以先核验：** [查看我们的意大利增值税号和欧盟 VIES 核验入口](https://xiaochucompliance.com/?lang=zh#identity)。已有霄楚授权的客户可[查询授权记录](https://xiaochucompliance.com/verify?lang=zh&utm_source=dsh-plugin&utm_medium=docs&utm_campaign=gpsr_listing)。确认您的商品由谁负责时，请核对书面委任中的公司主体、适用型号、职责和有效期。

想先确认费用和办理步骤？可直接查阅[欧代办理指南](https://xiaochucompliance.com/guides/eu-representative?lang=zh&utm_source=dsh-plugin&utm_medium=docs&utm_campaign=gpsr_listing#appointment)和[现行套餐与费用](https://xiaochucompliance.com/plans?lang=zh&utm_source=dsh-plugin&utm_medium=docs&utm_campaign=gpsr_listing)，无需先连接 Claude、登录或提交商品资料。价格参考和初筛都不是正式委任；签署前请核对书面授权覆盖的商品与任务。如需按您的商品范围获取报价，可[到客户工作台申请人工复核报价](https://xiaochucompliance.com/app?lang=zh&utm_source=dsh-plugin&utm_medium=docs&utm_campaign=gpsr_listing)。

## Claude Code

[公开市场](https://github.com/outsmall/gpsr-mcp)提供 `gpsr@xiaochu-gpsr` 1.0.4。在 Claude Code 中执行：

```sh
claude plugin marketplace add outsmall/gpsr-mcp
claude plugin install gpsr@xiaochu-gpsr
claude plugin list --json
```

确认插件已启用，MCP 列表中出现 `xiaochu-combined`。插件还包含固定为 `gpsr-mcp@0.3.6` 的本地 GPSR 表格工具。已连接统一服务时不要重复添加。Claude Code 可能需要单独登录，使用费用由平台决定。

匿名表格核对请在记录中确认本地 `review_listing_fields` 成功返回；商品描述初筛请确认远程 `assess_product_intake` 成功返回，只提供您同意分享的公开信息。请勿向远程服务发送表格。初次使用时可能会下载本地工具包。

## Claude 目录

在 Claude 连接器目录搜索 **Free EU Product Compliance Check**（提供方 **XIAOCHU COMPLIANCE**），打开条目并按账号可用的选项连接。目录不支持自动连接，需要时可按下方步骤手动连接。

## 在 Claude 中连接

此公开只读端点如提示身份验证，请选择「无」，无需连接 OAuth 账号。按 [Anthropic 的远程连接器说明](https://support.claude.com/en/articles/11175166-get-started-with-custom-connectors-using-remote-mcp)添加以下地址，并在当前对话启用：

```
https://xiaochucompliance.com/mcp/combined?lang=zh
```

可用性取决于 Claude 套餐及工作区设置。旧研究地址 `https://agent.xiaochucompliance.com/agent-tools/mcp` 保留，仅提供法规和通报检索。需要初筛等功能时添加统一地址即可。

如果 Claude 弹出工具权限提示，请先核对工具名称。确认这是您要做的查询，再选「允许一次」。公开工具无需登录霄楚账号。可在答复中的工具记录确认查询是否真正执行。

如果答复只显示网页搜索，而您希望使用合规工具，请打开 [Claude 官方目录条目](https://claude.ai/directory/free-eu-product-compliance-check)，选择「在对话中试用」，把预填的提示词换成自己的问题。答复的活动记录会显示 Claude 是否实际使用了霄楚工具。

## 可以询问什么

- `assess_product_intake` — 根据已提供事实初筛可能适用的法规及资料缺口。
- `get_product_categories` — 查看产品分类。
- `get_service_info` — 查询公开服务信息。
- `get_document_checklist` — 查看标准申请资料清单。
- `get_annual_budget` — 查询年度参考价或产品系列计费规则。
- `search_legal_sources` — 检索收录的官方法规和指南原文。
- `search_risk_cases` — 检索历史公开安全通报。

试问：“我准备把充电台灯卖到德国，可能涉及哪些欧盟法规？哪些信息会改变判断，为什么？”

确认 Claude 实际调用了对应工具。结果仅供预审，不能替代正式合规评估或产品批准。请核对官方来源及适用日期，不要提交敏感资料。

## 隐私与帮助

服务会接收查询及必要筛选条件。运行日志可能包含 IP、时间、接口路径和状态。参见[隐私政策](https://agent.xiaochucompliance.com/legal/privacy)和[数据管理](https://agent.xiaochucompliance.com/legal/data-management)。联系 [support@xiaochucompliance.com](mailto:support@xiaochucompliance.com)。
