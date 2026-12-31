---
name: app-connection-management
description: Use when the user wants to connect an app, use a custom API or custom MCP builder, or remove a configured app, custom API, or custom MCP server.
---

# App integration management

Read `../../product-model/SKILL.md` before interpreting integrations, action groups, or custom connections. Browsing the app catalog, connecting an app, and removing one are done in the Z360 app, not through this connection. Your part is to guide the user to the right screen and to check the result afterward.

## Choose app integration or email account

Use app integrations when Ask Z or AI Studio needs an app's tools, triggers, automations, or Expert actions. This includes pre-built apps and the custom API/MCP builders.

For Gmail or Outlook inbox, sending, receiving, conversations, shared mailboxes, or email collections, read `email-account-management.md`.

## Open app setup

Use `get-navigable-routes` to find the relevant Z360 setup page. Share only a returned URL and ask the user to choose the app and complete authorization or setup there. If no suitable route is available, direct the user to AI Studio in Z360 without inventing a URL.

The custom API and custom MCP builders are on the same screen. The user enters the endpoint or server details and chooses authentication during setup. Never ask the user to paste credentials into this conversation.

A link alone does not establish a connection. After the user finishes, treat the app as connected only when a Z360 read shows it.

## Use connected capabilities

A connected app's actions run inside Z360, for Ask Z, Experts, skills, and automations. They are not tools on this connection, so do not offer to run them from here.

For an automation, follow `automation-management.md`. `get-automation-options` returns the usable trigger and action-group identifiers after connection, and `get-automation-trigger-config` returns the required trigger fields. A trigger's display name is not a configured automation trigger identifier.

For an Expert, follow `expert-management.md` to give the Expert access to the connection.

## Remove configured apps

Removal is done in the Z360 app. Explain the scope before the user removes anything: removing a connected app or a custom MCP server removes the whole connection and its actions, while a custom API action is removed one at a time. Automations and Experts that used the connection lose it. Share the page with a link from `get-navigable-routes`, and report the app as removed only after the user confirms it.
