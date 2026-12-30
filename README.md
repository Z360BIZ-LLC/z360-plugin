# Z360 plugin

[Z360](https://z360.biz) is a business AI platform where your people and AI work together. This plugin connects your AI app to it, so you can hand work to your AI team, answer customers, and manage contacts, customer requests and what your AI knows, in plain language.

## What it includes

- **Z360 MCP server** (`https://beta.z360.biz/mcp/connector`): a remote server that gives the AI app one tool for each Z360 operation. You sign in with your Z360 account (OAuth) and pick one organization. The AI app only gets the actions your Z360 role allows.
- **Skills** that teach the model how Z360 works and how to use its actions:
  - `product-model`: Z360's records, relationships and terms, such as contacts, conversations and customer requests.
  - `customer-communication`: customer conversations, messages, follow-ups and lead playbooks.
  - `workspace-management`: organization setup and settings, onboarding, team members, knowledge base, experts, automations, pipelines, phone and messaging readiness.

## Setup

1. Install the plugin: `/plugin install z360 --marketplace Z360BIZ-LLC/z360-plugin`
2. When the AI app asks, sign in with your Z360 account and choose an organization.
3. Ask things like "find the contact John Smith" or "show my open customer requests".

To disconnect, open Z360 → Settings → MCP Connections and revoke the connection.

## Host compatibility

The same skills support Claude and ChatGPT through the same Z360 MCP server. Available operations depend on the connection and permissions. Local host files, uploaded attachments, and host memory are not automatically accessible in Z360.

Organization-memory changes, saved Z360 skills, fax attachments, and logo uploads require appropriate remote operations. When those operations are unavailable, the plugin prepares a draft or guides the user to complete the step in Z360; it does not claim the change was saved. Website imports use the host's available browsing tools or source text supplied by the user. Follow-ups require the user to return to the conversation.

## Data and privacy

The plugin sends your requests and the tool results only between your AI app and Z360 (`beta.z360.biz`). It runs no local code and sends data nowhere else. If your organization has connected integrations in Z360 (for example email or messaging apps), actions you run through them send data from Z360 to those services, as they do in the Z360 app. See the [Z360 privacy policy](https://z360.biz/privacy-policy) and [terms](https://z360.biz/terms).

## Support

Read the [Z360 documentation](https://docs.z360.biz) or [contact Z360 support](https://z360.biz/contact).
