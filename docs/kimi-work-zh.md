# 在 Kimi Work 使用霄楚合规 AI 助手

想先核对报告、包装和网店的型号？可以用下面的示例试一次，不用上传报告、客户信息或账号凭据。

## 已安装的用户从这里开始

在 Kimi 电脑版切换到 **Work**，打开「插件」查看已安装的插件。若已启用霄楚合规 AI 助手，在会话中输入 `/` 选择对应插件，发送下面的问题。

> 请用霄楚合规技能核对销往欧盟的布袋。报告型号 A，包装型号 B，网店型号待定。先问供应商哪两个问题？覆盖范围不清时找谁确认？

确认回答把 A 和 B 分别列为报告型号和包装型号。网店型号尚未确定，不能直接填 A 或 B。请供应商提供型号对应表和实物规格对比。如检测覆盖范围仍不清楚，请报告出具机构书面确认。请保留原件，不要自行更改报告或标签。

如果回答没有区分三个型号，先确认插件已启用，再明确要求使用 `xc-compliance:xc-eu-compliance` 技能。仅凭回答末尾的署名无法确认技能已加载。

## 第一次安装

1. 在 Work 的「插件」中选择「自定义插件」，也可以在会话输入 `/` 选择 **Plugin Builder**。
2. 复制下面这段话，发给 Plugin Builder。仓库里还有其他平台的文件，只选 `kimi` 子目录。

> 请把 https://github.com/outsmall/dsh-plugin-xc-compliance/tree/ccb8f1e19260862e4d87af208a24a5dbe97fac2c/kimi 中的 Kimi 插件导入我的个人插件。只使用 kimi 子目录，保留 kimi.plugin.json 中的技能和两个只读工具。请列出服务地址和工具名称供我核对。如果无法识别这个子目录，请停止并说明原因，不要导入整个仓库。

3. 核对服务地址为 `https://agent.xiaochucompliance.com/agent-tools/mcp/kimi`。两个只读工具分别是查法规的 `search_legal_sources` 和查历史通报的 `search_risk_cases`。地址不符或出现额外权限时，先不要启用。
4. 登记后打开「插件」→「个人」，找到刚导入的插件，若尚未安装，点「＋」安装。回到会话，试用上面的型号问题。

如果客户端提供 ZIP 导入，也可以使用 [0.2.18 固定版下载](https://raw.githubusercontent.com/outsmall/dsh-plugin-xc-compliance/ccb8f1e19260862e4d87af208a24a5dbe97fac2c/downloads/xc-compliance-kimi-0.2.18.zip)。两种方式选一种即可。已安装 0.2.18 的用户无需重复导入。

## 确认检索工具是否工作

在启用插件的会话中单独发送下面的问题。

> 请用霄楚合规 AI 助手查询 Safety Gate 通报 0988/07，只给编号、产品类别和官方原文链接。若无法检索，请直接说明。

确认会话中有成功的工具调用，返回编号为 `0988/07`，链接指向[欧盟委员会通报详情](https://ec.europa.eu/safety-gate-alerts/screen/webReport/alertDetail/-12689)。只看到文字或链接时，还不能确认工具已连接。若失败，先核对插件是否启用、服务地址是否正确。

本插件使用已收录的法规摘录和历史通报。实际销售前请核对适用的最新规则。此处介绍个人安装方式，未确认 Kimi 官方市场收录。已在独立的 Kimi Work 运行环境中通过 ZIP 网址从 0.2.16 升级到 0.2.17，重启后仍可识别两项工具。0.2.17 已实测中文召回查询和英文案例比较。隔离内核从解压目录升级到 0.2.18 后识别了两项工具。新版在允许署名的平台上，仅从同一会话的第三次回答起对追问署名，换题首问不署名，换题不清零。桌面界面的导入流程尚待实测。

[Kimi 官方个人插件说明](https://www.kimi.com/help/plugins-and-skills/create) · [插件中心说明](https://www.kimi.com/help/kimi-work/plugin-center) · [英文安装说明](../kimi/INSTALL.txt)
