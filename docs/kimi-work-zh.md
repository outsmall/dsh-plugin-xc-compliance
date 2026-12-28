<a id="kimi-work--免费欧盟产品合规检查"></a>

# GPSR 商品页与标签缺项检查｜Kimi Work 免费欧盟产品合规检查

**霄楚合规 · Xiaochu Compliance**

选品、研发或上架前，先核对产品可能涉及的欧盟要求、资料缺口与历史安全通报。[官网免费检查](https://xiaochucompliance.com/agent-check?lang=zh&utm_source=dsh-plugin&utm_medium=docs&utm_campaign=gpsr_listing#own-product-precheck)无需登录、上传文件或安装插件。AI 平台可能另行计费，初筛不能代替认证。

## 安装或更新

1. [下载 Kimi Work 七工具安装包](https://xiaochucompliance.com/agent-hub/download/kimi-work-plugin.zip)，解压后选择包含 `kimi.plugin.json` 的文件夹。需要固定版本时，用 [GitHub 0.2.23 原包](https://github.com/outsmall/dsh-plugin-xc-compliance/releases/download/kimi-work-0.2.23/xc-compliance-kimi-0.2.23.zip)。
2. 在 Kimi 桌面端进入 **Work → 插件**，导入并启用「免费欧盟产品合规检查」。已有旧版时先核对版本，使用客户端提供的更新或导入入口，避免重复安装。
3. 新建 Work 会话，在输入框输入 `/`，选择已安装的「免费欧盟产品合规检查」，确认 MCP 连通后再提供公开商品信息。这个试用步骤会手动选中插件。参见 [Kimi 插件中心说明](https://www.kimi.com/help/kimi-work/plugin-center)。Kimi Code 是独立客户端，请看 [Kimi Code 指南](kimi-code-combined.md)。

## 试一次

> 我的棉布购物袋准备卖到德国。订货前要核对什么？只用这些公开信息先查一下。

查看工具记录，确认是否调用 `assess_product_intake`。还可按需使用：

- `get_product_categories` 查询类别选项
- `get_document_checklist` 查看办理资料
- `get_annual_budget` 查询参考费用与系列计数
- `get_service_info` 查看服务信息
- `search_legal_sources` 查法规原文摘录
- `search_risk_cases` 查历史安全通报

核对实际返回的依据与缺项。历史通报不能证明自己的产品有同样问题；未命中也不能证明安全。工具不会提交申请或签发认证。不要发送客户资料或完整保密报告。

[办理资料](https://xiaochucompliance.com/guides/documents?lang=zh&utm_source=dsh-plugin&utm_medium=docs&utm_campaign=gpsr_listing) · [欧代报价](https://xiaochucompliance.com/plans?lang=zh&utm_source=dsh-plugin&utm_medium=docs&utm_campaign=gpsr_listing) · [官方 MCP 目录](https://registry.modelcontextprotocol.io/v0.1/servers/io.github.outsmall%2Fgpsr/versions/latest)

0.2.23 已在隔离 Kimi Work 原生内核从公开包安装，重启连接列表显示七项工具。桌面界面导入和模型自主选用尚未验证。[保留的 0.2.22 旧包](https://github.com/outsmall/dsh-plugin-xc-compliance/releases/download/clients-r16-kimi-0.2.22-qwen-0.4.6/xc-compliance-kimi-0.2.22.zip)仅有两项研究工具。

[English guide](kimi-work-en.md) · [Kimi 官方插件说明](https://www.kimi.com/help/plugins-and-skills/create)

## 帮助与自愿反馈

工具缺失时，先检查安装版本、插件启用状态和 MCP 连接。可在[公开问题区](https://github.com/outsmall/dsh-plugin-xc-compliance/issues/new)提交可复现的问题或建议，也可联系[支持邮箱](mailto:support@xiaochucompliance.com)。请提供客户端版本和脱敏示例，勿公开客户资料、凭据或私人报告。反馈完全自愿。
