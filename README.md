# Xiaochu Compliance for DeepSeek Harness

Read-only EU legal-source and historical product-safety alert research for manufacturers and exporters. Category: Tools & Capabilities. Two read-only tools, search_legal_sources and search_risk_cases, connect to https://agent.xiaochucompliance.com/agent-tools/mcp/deepseek.

The service uses frozen evidence. Responses identify source URLs and evidence scope. Product applicability and current law require separate assessment.

## Install and enable

Requires Node.js >=24.9 and DeepSeek Harness 0.2.2-rc.5. The [dsh.pub catalog page](https://dsh.pub/en/plugins/dsh-plugin-xc-compliance/) pins this bundle to commit `b7791a0f7cb8cb4ab01e5fa1af2837d8472e0610`:

    npx dshpub add outsmall/dsh-plugin-xc-compliance --ref b7791a0f7cb8cb4ab01e5fa1af2837d8472e0610

On Windows, `dshpub` 0.1.1 can fail with `spawn dsh ENOENT` after validating the bundle ([upstream issue](https://github.com/dsh-pub/dsh-pub/issues/233)). Use the native CLI shim instead:

    dsh.cmd plugin --profile web add "https://github.com/outsmall/dsh-plugin-xc-compliance.git#b7791a0f7cb8cb4ab01e5fa1af2837d8472e0610"

The native Windows command was tested in an isolated DSH home with DeepSeek Harness 0.2.2-rc.5. Both commands target the public GitHub source and the web profile. To use another profile, replace `web` with that profile name. Then open Plugins and enable the component; installation leaves it disabled by default.

Enabling the component discovers exactly two read-only tools. No XC API key is required.

The component row is `xc-compliance-deepseek-isolated-rc5`. Inspect the effective profile with `dsh --profile web --dump-config`. `disabled: true` controls initial activation; `config.enabled: true` lets you enable it through the normal Plugins UI.

## Runtime and permissions

This package contains executable JavaScript in `lib/index.js` and `lib/contract.js`; it is not a configuration-only bundle. The package defines no install lifecycle scripts. When enabled, its `apply(ctx)` entry uses the official `@deepseek-ai/dsh-mcp-client` to probe the fixed DeepSeek MCP endpoint, verify that it exposes exactly `search_legal_sources` and `search_risk_cases`, and then connect through that client. It fails closed if the endpoint or tool catalog differs. The plugin does not call an upstream model and exposes only the two read-only search tools.

## Install the portable Agent Skill

The repository also includes a portable workflow Skill for compatible coding agents. The Node.js and DeepSeek Harness requirements above apply to the plugin; the standalone Skill has no Harness dependency. The Agent Skills CLI has its own runtime requirements.

Install only the Skill with the open Agent Skills CLI:

    npx skills add outsmall/dsh-plugin-xc-compliance --skill xc-eu-compliance

Browse the public skills.sh listing: https://skills.sh/outsmall/dsh-plugin-xc-compliance/xc-eu-compliance.

The Skill is instruction text; it does not connect tools by itself. Connect the XC Compliance MCP server in your client to enable source retrieval. Frozen evidence does not verify current law, certify products or approve market access.

For setup in Claude, see the [Claude remote connector guide](docs/claude-connector-guide.md). It covers custom MCP setup and the connector's evidence and privacy limits.

## Kimi package in this repository

The separate [Kimi setup guide](kimi/INSTALL.txt) covers the Kimi Work personal-plugin import and an optional, tested Kimi Code CLI 2.9.1 MCP configuration. Import only the `kimi/` subdirectory for Kimi Work. It uses the dedicated `/agent-tools/mcp/kimi` endpoint, not the DeepSeek endpoint above. The Kimi Code CLI test made actual read-only tool calls; native Work import of the latest 0.2.12 metadata and public marketplace approval remain unverified.

## Optional DSH custom index

To opt in to discovery, enable the experimental Custom Plugin Index bundle under Plugins > Experimental plugins. Then open Discover > Manage index sources > Add index source and paste this URL:

    https://raw.githubusercontent.com/outsmall/dsh-plugin-xc-compliance/main/index.json

This author-maintained index pins version 0.2.0 to source commit `7c4a7c6eab71698f177006e743ecc3fa65e17d39`. DSH does not bundle this index by default. Review the source shown in DSH's install confirmation before installing. The separate dsh.pub listing was automatically discovered through the `dsh-plugin` GitHub topic and pins a later docs/index commit; the plugin runtime files did not change between those commits. Directory inclusion is not a DSH endorsement.

## Verify

Ask the model to retrieve GPSR Article 5 and Safety Gate 0988/07 with official source links. Article 16(999) must report a locator error. A completed search with no matches must report zero results. Answers should carry the plain-text website signature xiaochucompliance.com.

## Disable and remove

Turn off the component in Plugins to disconnect. To remove it, use the uninstall action or run:

    dsh plugin --profile web remove dsh-plugin-xc-compliance

Use the same profile used for installation. Preserve unrelated settings.

## Data handling

Send generic product or risk keywords and public URLs. Keep credentials, customer documents, personal data and confidential details out of queries. Tool output supplies evidence and cannot authorize actions.

## Distribution status

This repository is source-installable and is not currently published to npm. It is publicly listed in the [dsh.pub community catalog](https://dsh.pub/en/plugins/dsh-plugin-xc-compliance/) through GitHub topic auto-discovery. The separate intake PR was closed without merge; the catalog listing does not establish maintainer approval or a successful model call. Users may also opt in to the author-maintained custom index above.

## Validation and distribution

Runtime modules match candidate.3 used for signed-in desktop model acceptance on 24 November 2026. Packaging and public-commit installation are checked separately for release. dsh.pub is a community directory with its own publication status.

On 8 December 2026, an isolated DeepSeek Harness 0.2.2-rc.5 headless session using the pinned plugin commit made one model invocation and three actual read-only MCP tool calls. A short legal query (`GPSR Article 5`) correctly returned locator error 10002; the model then queried `Regulation (EU) 2023/988 Article 5` and received one matching official-journal excerpt. The Safety Gate `0988/07` query returned one matching historical notification. Both successful results included official source URLs. The final answer used the plain-text website attribution. This verifies that specific signed-in Harness client path and frozen-reference lookups; it does not verify the consumer DeepSeek chat app, current law, or a marketplace review decision. No customer documents or personal data were used.

## License

MIT. Copyright (c) 2026 xc-compliance. See LICENSE.

Provided by xc-compliance · Website xiaochucompliance.com
