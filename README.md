# Z360 plugin

Connect your AI app to [Z360](https://z360.biz) and work with your organization's contacts, conversations, tickets and inquiries in plain language.

## What it includes

- **Z360 MCP server** (`https://beta.z360.biz/mcp`): a remote server that lets the AI app search and run Z360 actions. You sign in with your Z360 account (OAuth) and pick one organization. The AI app only gets the actions your Z360 role allows.
- **Skills** that teach the model how Z360 works and how to use its actions:
  - `product-model`: Z360's records, relationships and terms, such as contacts, conversations, tickets, inquiries and pipelines.
  - `customer-communication`: customer conversations, messages, follow-ups, lead playbooks and calls.
  - `harness-migration`: move an organization's legacy abilities and flow-based pipelines to skills and goals. Used only when the user asks for a Harness migration.
  - `workspace-management`: organization setup and settings, onboarding, team members, knowledge base, experts, automations, pipelines, phone and messaging readiness.

## Setup

1. Install the plugin: `/plugin install z360 --marketplace Z360BIZ-LLC/z360-plugin`
2. When the AI app asks, sign in with your Z360 account and choose an organization.
3. Ask things like "find the contact John Smith" or "show my open tickets".

To disconnect, open Z360 → Settings → MCP Connections and revoke the connection.

## Host compatibility

The same skills support Claude and ChatGPT through the authenticated Z360 action catalog. Available operations depend on the connection and permissions. Local host files, uploaded attachments, and host memory are not automatically accessible in Z360.

Organization-memory changes, saved Z360 skills, fax attachments, and logo uploads require appropriate remote operations. When those operations are unavailable, the plugin prepares a draft or guides the user to complete the step in Z360; it does not claim the change was saved. Website imports use the host's available browsing tools or source text supplied by the user. Follow-ups require the user to return to the conversation.

## Data and privacy

The plugin sends your requests and the tool results only between your AI app and Z360 (`beta.z360.biz`). It runs no local code and sends data nowhere else. If your organization has connected integrations in Z360 (for example email or messaging apps), actions you run through them send data from Z360 to those services, as they do in the Z360 app. See the [Z360 privacy policy](https://z360.biz/privacy-policy) and [terms](https://z360.biz/terms).

## Maintenance

The skills are adapted from the Z360 text agent for Claude and ChatGPT. Run `scripts/sync-skills.sh` with the path to the agent-layer repository to export upstream candidates into a separate temporary directory. Review the diff and port selected changes manually, preserving host compatibility and verified references. The script never replaces this repository's skills and is for maintainers only; the plugin never runs it.

## Support

Read the [Z360 documentation](https://docs.z360.biz) or [contact Z360 support](https://z360.biz/contact).
