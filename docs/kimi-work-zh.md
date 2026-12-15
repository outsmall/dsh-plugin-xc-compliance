# 在 Kimi Work 使用霄楚合规 AI 助手

想先核对报告、包装和网店的型号？可以用下面的示例试一次，不用上传报告、客户信息或账号凭据。

## 已安装的用户从这里开始

在 Kimi 电脑版切换到 **Work**，打开「插件」查看已安装的插件。若已启用霄楚合规 AI 助手，在会话中输入 `/` 选择对应插件，发送下面的问题。

> 请用霄楚合规技能核对销往欧盟的布袋。报告型号 A，包装型号 B，网店型号待定。先问供应商哪两个问题？覆盖范围不清时找谁确认？

确认回答把 A 和 B 分别列为报告型号和包装型号。网店型号尚未确定，不能直接填 A 或 B。请供应商提供型号对应表和实物规格对比。如检测覆盖范围仍不清楚，请报告出具机构书面确认。请保留原件，不要自行更改报告或标签。

如果回答没有区分三个型号，先确认插件已启用，再明确要求使用 `xc-compliance:xc-eu-compliance` 技能。请以客户端显示的技能加载记录为准。

## 第一次安装

以下两种方式任选一种。已安装 0.2.19 的用户无需重复导入。

**支持网址或文件夹导入时**，复制 [0.2.19 安装包地址](https://raw.githubusercontent.com/outsmall/dsh-plugin-xc-compliance/14c900ad6dd731cb0190c1b00c1fab92978087da/downloads/xc-compliance-kimi-0.2.19.zip)，或下载解压后选择包含 `kimi.plugin.json` 的文件夹。不要选择 DeepSeek 的 R13 项目技能包。安装后核对服务地址和两个工具，再试查下方通报。

**只提供 Plugin Builder 时**，按以下步骤操作。

1. 在 Work 的「插件」中选择「自定义插件」，也可以在会话输入 `/` 选择 **Plugin Builder**。
2. 复制下面这段话，发给 Plugin Builder。仓库里还有其他平台的文件，只选 `kimi` 子目录。

> 请把 https://github.com/outsmall/dsh-plugin-xc-compliance/tree/14c900ad6dd731cb0190c1b00c1fab92978087da/kimi 中的 Kimi 插件导入我的个人插件。只使用 kimi 子目录，保留 kimi.plugin.json 中的技能和两个只读工具。请列出服务地址和工具名称供我核对。如果无法识别这个子目录，请停止并说明原因，不要导入整个仓库。

3. 核对服务地址为 `https://agent.xiaochucompliance.com/agent-tools/mcp/kimi`。两个只读工具分别是查法规的 `search_legal_sources` 和查历史通报的 `search_risk_cases`。地址不符或出现额外权限时，先不要启用。
4. 登记后打开「插件」→「个人」，找到刚导入的插件，若尚未安装，点「＋」安装。回到会话，试用上面的型号问题。

## 确认检索工具是否工作

在启用插件的会话中单独发送下面的问题。

> 请用霄楚合规 AI 助手查询 Safety Gate 通报 0988/07，只给编号、产品类别和官方原文链接。若无法检索，请直接说明。

确认会话中有成功的工具调用，返回编号为 `0988/07`，链接指向[欧盟委员会通报详情](https://ec.europa.eu/safety-gate-alerts/screen/webReport/alertDetail/-12689)。注意链接末尾是 `-12689`，请保留负号。只看到文字或链接时，还不能确认工具已连接。若失败，先核对插件是否启用、服务地址是否正确。

本插件使用已收录的法规摘录和历史通报。实际销售前请核对适用的最新规则。此处介绍个人安装方式，未确认 Kimi 官方市场收录。在独立的 Kimi Work 运行环境中，0.2.19 已通过网址全新安装和从 0.2.18 升级测试，重启后仍能识别两项工具。中文和英文通报问答此前在 0.2.17 上实测过。0.2.19 已取消默认署名和推广，桌面导入及模型问答仍待验证。

[Kimi 官方个人插件说明](https://www.kimi.com/help/plugins-and-skills/create) · [插件中心说明](https://www.kimi.com/help/kimi-work/plugin-center) · [英文安装说明](../kimi/INSTALL.txt)
