<a id="free-eu-product-compliance-check"></a>

# GPSR Listing & Label Gap Check · Free EU Product Compliance Check for Claude

**by Xiaochu Compliance**

Planning to sell a product in Europe? Start with a short product description to identify possible safety rules and missing evidence. The [free web check](https://xiaochucompliance.com/agent-check?lang=en&utm_source=dsh-plugin&utm_medium=docs&utm_campaign=gpsr_listing#own-product-precheck) needs no account or file upload.

**Use it in Claude:** [Open Free EU Product Compliance Check in the Claude directory](https://claude.ai/directory/free-eu-product-compliance-check). Sign in to Claude to view the connector and its connection status. It offers seven read-only tools and needs no Xiaochu account. The web check above remains available without signing in.

**Before appointing an EU representative:** [Find our Italian VAT number and the official VIES lookup](https://xiaochucompliance.com/?lang=en#identity). Already have a Xiaochu authorisation? [Check its record](https://xiaochucompliance.com/verify?lang=en&utm_source=dsh-plugin&utm_medium=docs&utm_campaign=gpsr_listing). To confirm an appointment for your product, check the named legal entity, covered models, duties and dates in the written mandate.

## Claude Code

The [public marketplace](https://github.com/outsmall/gpsr-mcp) includes `gpsr@xiaochu-gpsr` 1.0.4. In Claude Code, add the marketplace and install:

```sh
claude plugin marketplace add outsmall/gpsr-mcp
claude plugin install gpsr@xiaochu-gpsr
claude plugin list --json
```

Check that the plugin is enabled and `xiaochu-combined` appears in the MCP list. The plugin also includes the local GPSR spreadsheet tool pinned to `gpsr-mcp@0.3.6`. If the combined connector is already available, avoid adding a duplicate. Claude Code may require a separate account and usage charges.

For an anonymous worksheet, confirm a successful local `review_listing_fields` call. For a product description, confirm a successful remote `assess_product_intake` call and share only public facts you authorize. Do not send the worksheet to the remote server. The local package may be downloaded on first use.

## Claude directory

Search for **Free EU Product Compliance Check** by **XIAOCHU COMPLIANCE** in Claude’s connector directory. Open the listing and follow the connection options available to your account. Automatic connection is not supported; if needed, use the manual setup below.

## Check fees and appointment steps without connecting Claude

Read [Xiaochu's public EU representative guide](https://xiaochucompliance.com/guides/eu-representative?lang=en&utm_source=dsh-plugin&utm_medium=docs&utm_campaign=gpsr_listing#appointment) for what to confirm before signing, or [check current fees and eligibility](https://xiaochucompliance.com/plans?lang=en&utm_source=dsh-plugin&utm_medium=docs&utm_campaign=gpsr_listing). You can read both without signing in, submitting details or contacting anyone. Check which products and tasks the written mandate covers before using the representative's details. Neither an estimate nor a free precheck appoints a representative. If you want a quote for your products, [request a staff-reviewed quote in the customer workspace](https://xiaochucompliance.com/app?lang=en&utm_source=dsh-plugin&utm_medium=docs&utm_campaign=gpsr_listing).

## Connect in Claude

Follow [Anthropic's remote connector instructions](https://support.claude.com/en/articles/11175166-get-started-with-custom-connectors-using-remote-mcp). For the combined read-only service, enter this URL:

```
https://xiaochucompliance.com/mcp/combined?lang=en
```

For this public read-only endpoint, select No authentication if prompted. No OAuth account connection is required. Enable the connector in the conversation. Availability depends on your Claude plan and workspace settings. The older research-only endpoint `https://agent.xiaochucompliance.com/agent-tools/mcp` remains available with just the two research tools below. If already using it, keep it for research or add the combined endpoint for the additional tools.

If Claude asks permission for a tool, check its name and choose **Allow once** for a lookup you requested. No sign-in to Xiaochu is required for the public tools. Check the tool activity in the answer to confirm it ran.

If a reply only shows web search and you want a compliance tool, open the [Claude directory listing](https://claude.ai/directory/free-eu-product-compliance-check) and choose **Try in chat**. Replace the suggested prompt with your own question. The activity record shows whether Claude used a Xiaochu tool.

## What you can ask

- `assess_product_intake` — screen stated product facts for possible EU rules and evidence gaps.
- `get_product_categories` — browse intake categories.
- `get_service_info` — read public service information.
- `get_document_checklist` — see standard application materials.
- `get_annual_budget` — read the annual estimate or product-family counting rule.
- `search_legal_sources` — find included official legal and guidance excerpts.
- `search_risk_cases` — search historical public safety alerts.

Try: “I plan to sell a rechargeable desk lamp in Germany. What EU safety rules might apply? Explain which missing details could change the assessment and why.”

For an alert: “Find a historical Safety Gate alert for a similar lamp. Link the official notice and explain the differences.”

Check which tools Claude actually calls. Results are preliminary references, not product approval or a current-law guarantee. Verify the linked official sources and applicable dates. Do not share confidential files or personal data.

## Privacy and help

The service receives the query and necessary filters. Operational logs may include IP address, time, endpoint and status. See [privacy](https://agent.xiaochucompliance.com/legal/privacy) and [data management](https://agent.xiaochucompliance.com/legal/data-management). Contact [support@xiaochucompliance.com](mailto:support@xiaochucompliance.com) for help.
