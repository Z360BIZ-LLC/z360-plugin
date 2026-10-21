---
name: email-account-management
description: Use when the user wants to connect Gmail or Outlook as a Z360 email account for inbox, sending, conversations, or email collections.
---

# Email account connections

Read `../product-model/SKILL.md` before interpreting email accounts or collections. Use this reference for Settings → Emails connections. For an app's Ask Z tools or automation triggers, use `../workspace-management/references/app-connection-management.md` instead.

Use the email account flow for inbox, sending, receiving, conversations, shared mailboxes, and email collections. Use the app integration flow when the user asks for tools, triggers, automations, or Expert actions. Ask one concise choice only when the surrounding context does not establish either goal.

Use the live tool schemas as the authority for supported actions.

## Connect Gmail or Outlook

1. Call `z360-read-search-email-accounts` and record the active accounts for the selected provider. If the user wants another account, continue with a new connection.
2. Direct the user to Settings → Emails in Z360 to connect Gmail or Outlook. Use `get-navigable-routes` for a verified link when available; never invent a URL.
3. If the account belongs in a collection, help the user identify the intended collection through the existing email-collection tools and select it in Z360.
4. Ask the user to complete authorization in Z360. Do not request passwords or OAuth codes in chat.
5. When the user finishes or asks to continue, call `z360-read-search-email-accounts` again and verify that the intended provider account is active. Treat the connection as complete only after verification.
