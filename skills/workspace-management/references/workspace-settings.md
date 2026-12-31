---
name: workspace-settings
description: "Inspect and change Z360 organization, account, team, channel, product, compliance, billing, and AI Studio agent settings. Read this reference when a workspace setting or its related configuration must be discovered, changed, or verified."
---

# Workspace settings

Read `../../product-model/SKILL.md` before interpreting Z360 terminology, then open only the direct product-model reference needed for the setting: [team members](../../product-model/references/team-members.md), [inbox](../../product-model/references/inbox.md), [inquiries](../../product-model/references/inquiries.md), [pipelines](../../product-model/references/pipelines.md), or [integrations](../../product-model/references/integrations.md). Read this reference when the request concerns configuration that changes how the organization, its users, channels, products, or AI Studio agent behave. Each tool's own description and input schema remain authoritative when the live application differs from this reference.

## Contents

- [Scope and boundaries](#scope-and-boundaries)
- [Use the settings tools](#use-the-settings-tools)
- [Settings lifecycle](#settings-lifecycle)
- [AI Studio agent settings](#ai-studio-agent-settings)
- [User notification preferences](#user-notification-preferences)
- [Organization, team, and invitations](#organization-team-and-invitations)
- [Billing and usage](#billing-and-usage)
- [Email settings](#email-settings)
- [Phone settings](#phone-settings)
- [A2P 10DLC settings](#a2p-10dlc-settings)
- [Product settings](#product-settings)
- [Safety and failure rules](#safety-and-failure-rules)
- [Related references and boundaries](#related-references-and-boundaries)

## Scope and boundaries

A workspace setting is configuration for the current Z360 organization or user. Settings can affect future records, routing, team access, customer-facing channels, AI behavior, provider subscriptions, compliance status, or billing. Treat organization-level settings as shared changes even when the request comes from one user.

The settings tools cover four permission scopes. Use the narrowest matching scope and let the tool enforce the exact authorization.

| Scope | Settings covered |
| --- | --- |
| `manage_account_settings` | Organization details, team members, invitations, email accounts and collections, phone numbers and collections, and A2P 10DLC registration. |
| `manage_product_settings` | Live chat, inquiry pipelines, and contact custom fields. |
| `manage_billing` | Usage logs. The live service applies its billing authorization rules. |
| `manage_agent` | AI Studio agent configuration. It is changed in the Z360 app; see below. |

Notification preferences apply to the current user and are not an organization-wide setting. Use the action's authorization and returned error as the source of truth.

Settings tools do not replace record tools. Use contact, conversation, request, inquiry, company, note, reminder, and lead actions for records. Use automation management for automation lifecycle operations, skill management for reusable procedures, and expert management for AI Studio Experts. A pipeline is a product setting here, but its lead-goal and outreach lifecycle needs the deeper pipeline reference.

## Use the settings tools

Each settings operation is its own tool on the connected Z360 server, named for what it does; the sections below name them. Call the tool directly and build its arguments from its input schema. Read the whole response, including warnings, instead of treating a successful call as proof that the setting changed.

Some settings are changed only in the Z360 app: purchases and fee-bearing submissions, and AI Studio agent and voice settings. For those, read what the connected tools can show, share the settings page with a link from `get-navigable-routes`, and report a change only after a read or the user confirms it.

## Settings lifecycle

Use this sequence for every settings request.

1. Classify the request as a current-user preference, account setting, communication channel setting, product setting, agent setting, billing read, compliance submission, or record operation. If it is a record operation or automation, skill, or expert lifecycle request, use the matching tool and reference instead.
2. Identify the current organization, the user or agent affected, the setting record or collection, the requested outcome, and any shared, customer-facing, provider, compliance, billing, or access impact. Ask for missing business facts rather than guessing them.
3. Choose the narrowest tool. Follow search pagination and use IDs returned by the current organization. Do not reuse a name, ID, enum, collection, pipeline, user, agent, or provider value from another tenant.
4. Read current state before a write. Use the search action to resolve an ID, then the get or detail action when one exists. Read current settings before partial updates, array replacements, routing changes, deletes, role changes, or compliance submissions.
5. Read the tool's input schema before the call. Use only its current fields, required branches, enum values, limits, and descriptions. Dynamic options such as notification keys, ledger units, contact-field presets, agent voices, A2P values, and organization IDs must come from the live response or schema.
6. Construct the smallest valid payload. Preserve omitted values when the tool documents partial behavior. When an array replaces a collection or a full order is required, merge the current collection with the requested change and send the complete desired array.
7. Show the exact shared or external effect and get confirmation before consequential writes. This includes changing access or roles, removing members, changing customer-facing routing, changing AI behavior, activating pipeline outreach, changing billing-related behavior, or deleting settings or pipelines.
8. Call the tool and inspect the response, warnings, returned IDs, and status before the read back. A message such as an update success proves only that the application accepted that update; it does not prove provider health, campaign approval, pipeline performance, or downstream delivery.
9. Read back the setting or resource with the appropriate read action. Verify the fields that changed, the preserved fields that matter, server-normalized values, next-run or provider metadata when applicable, and any warning. Report the returned state and distinguish saved configuration from an external process that is still pending.
10. If a write fails or times out, read the current state before retrying. The application or an external provider may have accepted part of the request. Surface validation, permission, provider, billing, and compliance errors exactly and do not retry with invented values.

## AI Studio agent settings

The agent name, the reasoning and approval defaults for the Email, SMS, and Live Chat channels, and the voice settings are saved on the AI Studio Agent page in Z360. No tool on this connection reads or writes them. Help the user decide the values, share the page with a link from `get-navigable-routes`, and report them as saved only after the user confirms it.

A channel default changes the reasoning effort and approval behavior of conversation threads started afterward; it does not change a thread that is already running.

## User notification preferences

`get-notification-preferences` reads the current user's preferences and `get-notification-preference-options` returns the current notification types and key structure. Build keys from those options; do not hardcode a type list. `update-notification-preferences` changes only the current user. Read the preferences back when the exact resulting state matters.

## Organization, team, and invitations

Renaming the organization with `update-organization-details` is a shared change and should be confirmed. Avatar upload is not available through this connection.

Use the user IDs returned by `search-team-members` for role, routing, assignee, and invitation operations.

`update-team-member` changes a team member. A role change alters the member's access, so confirm the exact member and the resulting access before the call.

`remove-team-member` also cleans this organization's phone-number assignments and IVR triggers for the member and deletes that member's private automations, experts, and skills in the organization. Organization-owned automations remain. A user cannot remove themselves and an admin cannot remove an owner. Treat this as a multi-resource destructive change and confirm the exact member first.

Use `search-pending-invitations` before changing or deleting an invitation. With `manage-invitation`, only owners can invite or assign an owner, a duplicate pending invitation is rejected, and an accepted or expired invitation cannot have its role changed. Resending sends the invitation again. Confirm the recipient, role, or resend effect. Read an invitation and confirm before `delete-invitation`.

## Billing and usage

Prices are shown on the Billing page in Z360; do not quote prices from memory. `search-usage-logs` returns usage as detailed ledger rows or as totals grouped by unit. Use the units in its current schema because billing categories can change.

## Email settings

`search-email-collections` and `create-email-collection` manage email collections. `search-email-accounts` returns collection-assigned accounts only when the collection filter is supplied. No tool here connects or disconnects an email account; see `email-account-management.md`.

With `update-email-account`, assignee IDs must belong to the current organization and may include the AI agent sentinel `0`. Read active outreach pipelines before removing the AI agent from an account's default assignees, because the service rejects that change when the account is in use. Read the current account before changing collection, assignee, or proactive-message behavior and confirm customer-facing impact.

## Phone settings

`search-phone-collections` and `create-phone-collection` manage phone collections. `search-phone-numbers` returns collection-assigned numbers only when the collection filter is supplied. Use the returned fields rather than assuming a number's current configuration.

Read `get-phone-number-availability` before changing phone routing or unavailability behavior.

`update-phone-number` preserves fields that are not sent, but read the current number and construct the complete intended routing state before changing related fields.

- The integer sentinel `0` means the AI agent. As a receiver it may be used alone but cannot be combined with human receivers.
- Human receiver, allowed-caller, and assignee IDs must belong to the current organization.
- Read active outreach pipelines before removing `0` from default assignees or disabling texting on a number that a pipeline uses.
- A forwarding number is required for transfer mode or a forward override.
- Confirm customer-facing routing, call costs, and messaging impact before changing these settings.

Buying a number is done in the Z360 app, not through this connection. Share the phone-number settings page with a link from `get-navigable-routes`, then verify the new number with `search-phone-numbers` after the user buys it.

## A2P 10DLC settings

Read `a2p-10dlc.md` for the dedicated compliance workflow. `get-a2p-registration-details` takes no arguments and returns current registration state, SMS availability, temporary messaging status and expiry, limits, errors, campaign prefills, and current options for form statuses, brand statuses, entity types, verticals, and stock exchanges. Call it first and use its values to resume the correct registration stage.

Brand submissions, campaign submissions, and appeals carry fees and are submitted by the user in the Z360 app. Use the registration read to tell the user which stage they are at and what to prepare, and read it again after they submit.

## Product settings

### Live chat widget

For logo uploads, a file attached in Claude or ChatGPT is not an Ask Z attachment. Use an upload path only when a cataloged Z360 operation returns it and confirms access in the current context. If no such operation is available, direct the user to upload the logo on the Z360 Live Chat settings page; do not fabricate an attachment path. Other supported setting changes can proceed independently.

`get-live-chat-settings` returns every field the update accepts. With `update-live-chat-settings`, send only the fields to change. Setting the name, logo, or foreground color to `null` restores its default, and `livechat_default_assignees` replaces the whole assignee list (`0` is the AI agent).

After every successful update, read the live chat settings again and summarize the saved values. Use `get-navigable-routes` to share a verified Live Chat settings link when available so the user can preview the widget in Z360.

### Inquiry pipelines

The pipeline setting actions are `get-organization-pipeline-mode`, `search-inquiry-pipelines`, `get-inquiry-pipeline`, `create-inquiry-pipeline`, `update-inquiry-pipeline`, `update-inquiry-pipeline-intake-field`, and `delete-inquiry-pipeline`. Use `pipeline-management.md` for goal, outreach, stage-transition, and lifecycle rules. This section covers the settings tool boundary and nested configuration shape.

Find a pipeline with `search-inquiry-pipelines`, then call `get-inquiry-pipeline` for its full configuration.

`update-inquiry-pipeline` merges nested objects and leaves omitted values unchanged, but a supplied array replaces that collection. `update-inquiry-pipeline-intake-field` is the narrowest tool for one intake field. Use `get-organization-pipeline-mode` when the organization's mode is unknown; tool schemas describe supported fields, not the mode.

- Preserve the protected system contact fields `first_name`, `last_name`, `email`, and `phone`, including their stable IDs, types, required state, and visibility.
- An active phone channel requires texting and the AI agent `0` in the number's default assignees.
- Disable rather than remove a channel that existing inquiries use.
- Switching from phone to email is blocked when the pipeline has a default call node.

When creating or broadly updating a pipeline, inspect the current schema for `goal`. If it contains `goal`, use that field and never send `ai_flow`. If it does not contain `goal`, send neither `goal` nor `ai_flow` and explain that the AI flow must be completed in the Z360 Pipeline UI. For AI-only canvas changes in that mode, do not call the update action. Deleting a pipeline is a hard delete that cascades to associated lead records, and deletion is blocked when the pipeline is connected to a Meta lead form. Search, inspect, confirm, and report the exact pipeline before deletion.

### Contact custom fields

The tools are `create-contact-custom-field`, `update-contact-custom-field`, and `delete-contact-custom-field`. Use `get-contact-custom-fields` to discover existing field IDs.

Preset keys and the names, types, and options they supply come from the current schema. Field names must be unique within the organization.

With `update-contact-custom-field`, changing the type or options can delete incompatible stored values from contacts, so read the field and confirm that data consequence first. `delete-contact-custom-field` deletes the definition and all stored values. Treat both type changes and deletion as destructive data changes even when the tool is marked non-destructive or idempotent.

## Safety and failure rules

- Use only IDs returned for the current organization and the current action schemas. Never substitute a numeric ID from another organization or system.
- Use `0` only where the schema defines it as the AI agent sentinel. It is not a generic placeholder and must not be combined with human receivers where the phone rules forbid that combination.
- Read before write. Search results can be compact, paginated, or filtered, so follow pagination and use a detail action when the write depends on fields that search omits.
- Preserve all current values that the user did not ask to change. For replacement arrays, pipeline stages, sources, channels, schedules, assignees, or language lists, send the complete intended collection.
- Confirm access changes, member removal, invitation delivery, customer-facing channel routing, AI configuration, pipeline outreach, billing-impacting changes, and all settings or pipeline deletes.
- Treat EINs, phone numbers, addresses, email addresses, compliance samples, policy URLs, provider identifiers, and credentials as sensitive. Do not invent them, expose secrets, or place them in reusable instructions.
- Interpret annotations such as read-only, idempotent, or non-destructive as implementation metadata, not as a reason to skip context, confirmation, or read-back. A role change, routing change, or field-type change can have material effects even when technically idempotent.
- Inspect warnings and normalized response values. A saved configuration does not prove provider approval, message delivery, number health, campaign registration, pipeline execution, or downstream agent behavior.
- After a failed or timed-out write, read current state before retrying. Do not assume the operation was atomic across separate tools or that an external provider did nothing.

## Related references and boundaries

Use `automation-management.md` for creating, updating, activating, pausing, running, or deleting automations. Settings such as agent configuration, channels, team membership, and pipelines can affect an automation's future behavior, but settings tools do not manage an automation record.

Use `pipeline-management.md` for pipeline goals, lead stages, outreach cadence, status transitions, and lifecycle completion. Use `a2p-10dlc.md` for the fuller compliance collection and confirmation workflow. Use `skill-management.md` for reusable procedures and `expert-management.md` for AI Studio Experts. Use the product-model references for [team members](../../product-model/references/team-members.md), [inbox](../../product-model/references/inbox.md), [inquiries](../../product-model/references/inquiries.md), [pipelines](../../product-model/references/pipelines.md), and [integrations](../../product-model/references/integrations.md) when the setting's meaning depends on those objects.

When a request spans settings and records, complete the settings read and confirmation boundary first, then use the record-specific action. Keep each action's returned state separate and report which part is saved configuration versus a record or provider operation.
