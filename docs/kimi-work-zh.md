# 免费欧盟产品合规检查

**霄楚合规 · Xiaochu Compliance**

**选品前先查风险，研发时少走弯路。** 输入商品名称、材质和用途，了解该向供应商索取哪些资料，包装和商品页还缺什么。[免费检查我的商品](https://xiaochucompliance.com/agent-check?lang=zh#own-product-precheck)，无需注册、上传文件或安装插件。

官网提供 GPSR、CE 标志适用性、RoHS、EMC、LVD 和 RED 初筛。研究工具可查欧盟法规和历史安全通报。AI 平台可能另行计费。初筛不能替代合规认证。

如需单独使用联合 MCP，可先在[官方目录](https://registry.modelcontextprotocol.io/v0.1/servers/io.github.outsmall%2Fgpsr/versions/0.1.5)核对。Kimi 插件仍使用原有两项研究工具；按需选择连接，避免重复查询。

---

## 在 Kimi Work 使用霄楚合规 AI 助手

想先核对报告、包装和网店的型号？可以用下面的示例试一次，不用上传报告、客户信息或账号凭据。

## 您想先解决什么问题？

- **核对型号、查法规或找同类产品的安全通报**，按下方步骤使用 Kimi Work。0.2.22 插件提供法规和通报两项检索。型号差异由助手根据您给出的信息整理。
- **想知道发货前还缺哪些资料**，可直接[免费检查自己的商品](https://xiaochucompliance.com/agent-check?lang=zh#own-product-precheck)。填写可公开的商品名称、用途和材质，查看待核对的信息。无需登录、安装插件或上传文件。
- **申请欧代要准备什么？一年多少钱？** 直接看[办理资料清单](https://xiaochucompliance.com/guides/documents?lang=zh)或[欧代服务报价](https://xiaochucompliance.com/plans?lang=zh)，无需安装其他插件。同一经营主体的同一产品系列，不因颜色、尺码、条码或跨平台销售重复收费。每个 SKU 仍需单独登记。
- **已经在用 Kimi Code 命令行？** 可按[初筛服务连接步骤](../README.md#kimi-code-cli-precheck)接入五项服务工具。只使用 Kimi Work 桌面插件的用户可跳过这一步。

## 已安装的用户从这里开始

在 Kimi 电脑版切换到 **Work**，打开「插件」查看已安装的插件。若已启用霄楚合规 AI 助手，在会话中输入 `/` 选择对应插件，发送下面的问题。

> 请用霄楚合规技能核对销往欧盟的布袋。报告型号 A，包装型号 B，网店型号待定。先问供应商哪两个问题？覆盖范围不清时找谁确认？

确认回答把 A 和 B 分别列为报告型号和包装型号。网店型号尚未确定，不能直接填 A 或 B。请供应商提供型号对应表和实物规格对比。如检测覆盖范围仍不清楚，请报告出具机构书面确认。请保留原件，不要自行更改报告或标签。

如果回答没有区分三个型号，先确认插件已启用，再明确要求使用 `xc-compliance:xc-eu-compliance` 技能。请以客户端显示的技能加载记录为准。

## 第一次安装

新版显示为 **免费欧盟产品合规检查**，保留两项检索工具，补充了区分重金属铅与英文“导致”的检索规则。

以下两种方式任选一种。已安装 0.2.22 的用户无需重复导入。

**支持网址或文件夹导入时**，复制 [0.2.22 安装包地址](https://raw.githubusercontent.com/outsmall/dsh-plugin-xc-compliance/1c0dbb427434df403f03766b412fd28c5b751eae/downloads/xc-compliance-kimi-0.2.22.zip)，或下载解压后选择包含 `kimi.plugin.json` 的文件夹。请勿导入 DeepSeek 或 Kimi Code 的安装包。安装后核对服务地址和两个工具，再试查下方通报。

**支持 GitHub 导入时**，使用 [Kimi 专用版本](https://github.com/outsmall/dsh-plugin-xc-compliance/tree/bbaeb12b711e2e2b8870f1577cd54df78a9e88f4)。这里的三个插件文件与上方 ZIP 一致。不要在链接后加 `/kimi`。

**只提供 Plugin Builder 时**，按以下步骤操作。桌面端转换流程尚未实测。

1. 在 Work 的「插件」中选择「自定义插件」，也可以在会话输入 `/` 选择 **Plugin Builder**。
2. 复制下面这段话，发给 Plugin Builder。请保留链接末尾的版本标识，避免导入包含其他平台文件的默认分支。

> 请从 https://github.com/outsmall/dsh-plugin-xc-compliance/tree/bbaeb12b711e2e2b8870f1577cd54df78a9e88f4 导入我的 Kimi 个人插件。请读取根目录的 kimi.plugin.json，保留技能和两个只读工具。安装前列出服务地址和工具名称供我核对。如果找不到插件清单，请停止，不要换成默认分支。

3. 核对服务地址为 `https://agent.xiaochucompliance.com/agent-tools/mcp/kimi`。两个只读工具分别是查法规的 `search_legal_sources` 和查历史通报的 `search_risk_cases`。地址不符或出现额外权限时，先不要启用。
4. 登记后打开「插件」→「个人」，找到刚导入的插件，若尚未安装，点「＋」安装。回到会话，试用上面的型号问题。

如果上方链接无法下载，可以从 [GitHub Releases 下载同一份 0.2.22 安装包](https://github.com/outsmall/dsh-plugin-xc-compliance/releases/download/clients-r16-kimi-0.2.22-qwen-0.4.6/xc-compliance-kimi-0.2.22.zip)。

## 确认检索工具是否工作

**研究服务暂时连不上？** 您仍可[在电脑上检查商品表格缺少哪些 GPSR 字段](https://github.com/outsmall/gpsr-mcp#check-a-csv-locally)。这项检查提供上架前需要核对的字段，不查询法规或安全通报。

**Kimi 升级后能看到技能，却查不到资料？** 插件和检索服务可以分别关闭。升级会保留原来的服务设置。请先核对服务地址为 `https://agent.xiaochucompliance.com/agent-tools/mcp/kimi`。如果此前已关闭该服务，且现在需要查询，请在客户端允许的情况下重新启用它，再打开新会话。确认有 `search_legal_sources` 和 `search_risk_cases` 两个工具，并检查实际调用记录。没有调用记录时，无法确认检索已执行，无需重复安装。

在启用插件的会话中单独发送下面的问题。

> 请用霄楚合规 AI 助手查询 Safety Gate 通报 0988/07，只给编号、产品类别和官方原文链接。若无法检索，请直接说明。

如果出现调用确认，先核对工具名为 `search_risk_cases`，查询内容是公开通报号 `0988/07`。确认无误后再允许本次查询。查法规时对应的工具是 `search_legal_sources`。若出现其他工具、文件访问或账号授权请求，请停止并核对插件来源。

若提示调用已取消或未获许可，这次查询没有执行。想继续时，重新发送上面的问题并查看确认提示。只有工具成功返回且结果为零，才表示这次在已收录资料里没有找到匹配项。

确认会话中有成功的工具调用，返回编号为 `0988/07`，链接指向[欧盟委员会通报详情](https://ec.europa.eu/safety-gate-alerts/screen/webReport/alertDetail/-12689)。注意链接末尾是 `-12689`，请保留负号。只看到文字或链接时，还不能确认工具已连接。若失败，先核对插件是否启用、服务地址是否正确。

### 用一个问题核对两项检索

> 我准备把一款虚构的插电灯串卖到德国。网页写室外可用，包装写仅限室内。网页和包装型号是 LC-01B，报告摘要写 LC-01A。结合 GPSR 第 19 条和 Safety Gate 通报 0567/12，给出官方来源，再列出要向供应商核实的材料。

在工具活动中分别查看法规和召回两次调用。法规应指向 [EUR-Lex 第 19 条](https://eur-lex.europa.eu/eli/reg/2023/988/oj/eng#art_19)，通报应指向 [Safety Gate 0567/12](https://ec.europa.eu/safety-gate-alerts/screen/webReport/alertDetail/27527)。确认答复把室内外用途冲突与型号覆盖待核分开。任何一路未成功时，可先单独重试该项。示例只需上述文字，无需上传产品或客户资料。 可以打开[英文 SKU 证据缺口报告](https://github.com/outsmall/gpsr-mcp/blob/main/examples/sku-evidence-gap-report.md)，对照页面、包装和检测报告的差异，以及应向供应商索取的材料。

0.2.20 的隔离内核验收中，两次真实 MCP 请求均成功返回；工具选择由测试脚本控制。

本插件使用已收录的法规摘录和历史通报。实际销售前请核对适用的最新规则。此处介绍个人安装方式，未确认 Kimi 官方市场收录。我们在独立的 Kimi Work 运行环境中从上方地址安装了 0.2.22。重启后技能已加载，服务已连接，工具列表显示两项检索。此次未验证桌面导入或模型自主调用。

如果关键词检索只显示风险类别，或缺少原文链接，技能会提示助手按唯一明确的通报号复查，核对产品后再引用。仅凭化学风险类别无法确定具体物质。

[Kimi 官方个人插件说明](https://www.kimi.com/help/plugins-and-skills/create) · [插件中心说明](https://www.kimi.com/help/kimi-work/plugin-center) · [英文安装说明](../kimi/INSTALL.txt)

[Kimi Code 七工具独立连接](kimi-code-combined.md)　适用于 CLI，不需要替换现有 Kimi Work 插件。
