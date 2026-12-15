# DeepSeek Harness · Windows isolated startup for R14

## 中文

适用范围为 Windows、Node.js 24.9 或更高、DeepSeek Harness 0.2.2-rc.5 和已经安装的霄楚插件 0.2.0。此包用于 Web 配置出现 `agent-preset/invalid` 或 `deployment:persona-prefix` 的情形。现有配置工作正常时无需切换。

1. 解压到一个新目录。保留 `project\.dsh\skills\xc-eu-compliance\SKILL.md`。先检查脚本和插件来源。这个包不含插件依赖，不安装任何软件。插件需来自以下固定提交，依赖位于同层 node_modules。
2. 在解压目录打开普通 PowerShell，运行下面的检查命令。默认检查当前 DSH_HOME 下的 web 插件，未设置时使用用户目录中的 .dsh。其他位置请通过 `-PluginDirectory` 传入已安装的 dsh-plugin-xc-compliance 目录。预检只检查版本、指定文件和配置组合，不验证全部依赖、工具连接或账号。
3. 预检成功后，运行启动命令。在本机浏览器打开终端显示的本地地址，不分享该地址。选择 Standard，使用随包的 project 目录。Minimal 无法加载本项目技能。若服务要求登录，请自行在官方界面处理。不要复制原配置、凭据或密钥。
4. 在工具列表中确认下方两项。仅在确认模型额度后尝试核对一条公开通报；请查看调用记录。退出时在终端按 Ctrl+C，中断可能返回 130。不要在隔离配置中再装同一插件。

## PowerShell

Check / 检查

```powershell
& .\Start-XcR14.ps1
```

Start / 启动

```powershell
& .\Start-XcR14.ps1 -Start
```

Pinned plugin source / 插件来源

https://github.com/outsmall/dsh-plugin-xc-compliance/tree/b7791a0f7cb8cb4ab01e5fa1af2837d8472e0610

Both commands use a separate Harness home at `%LOCALAPPDATA%\Xiaochu\Harness-R14`. The isolated profile persists between runs. 可用 `-CleanHome` 指定新的本地绝对路径。配置会保留，不覆盖用户原配置。请勿降低系统执行策略；若组织不允许执行脚本，请停止并联系管理员。

## English

Use this Windows workaround only if your web preset fails with the error above. It requires Node.js 24.9 or later, DeepSeek Harness 0.2.2-rc.5 and a trusted installation of the pinned 0.2.0 plugin with hoisted dependencies. No installer or dependency tree is included.

Extract into a new folder, review the script and run the check there in a regular PowerShell terminal. It expects the web plugin in your existing DSH_HOME or the default .dsh under your user directory. For a different install, add `-PluginDirectory` followed by the installed plugin folder to both commands. The check verifies specific files and the profile configuration. It does not verify every dependency or sign in.

Use the start command above. Open the local address printed in your terminal and keep it private. Choose Standard with the included project directory. Minimal does not load this Skill. Sign in through the official client only if needed. Do not copy credentials or install the plugin again in the separate profile. Use `-CleanHome` for a new local absolute path. If script execution is restricted, stop and consult your administrator.

## Verification / 验证

- Service / 服务 `https://agent.xiaochucompliance.com/agent-tools/mcp/deepseek`
- Tools / 工具 `search_legal_sources`, `search_risk_cases`
- Check model costs before prompting. Use only public queries and verify actual tool calls. The startup script sends no model prompt. Harness itself may contact its configured services.
- Stop with Ctrl+C. Exit 130 means interrupted. The temporary YAML is removed on normal script cleanup. The isolated home remains.
