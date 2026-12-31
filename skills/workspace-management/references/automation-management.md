---
name: automation-management
description: "Create, inspect, run, update, pause, and delete Z360 AI Studio automations that run the main agent on a schedule or an application event. Read this reference when repeatable work should start without a new chat or when an existing automation needs management."
---

# Automation management

Read `../../product-model/references/automations.md` for the product definition and `../../product-model/contrasts/skills-vs-automations.md` or `../../product-model/contrasts/automations-vs-reminders.md` when the requested behavior could be a different object. The automation tools are the source of truth for automation records, trigger options, schemas, permissions, and connected accounts when their current response differs from this reference.

This reference covers automation management, lifecycle decisions, current trigger and schedule constraints, and tool-specific execution. The product-model reference covers what an automation means; keep that conceptual definition separate from this operational workflow.

## Supported automation types

### Schedules

A schedule runs the main agent according to `schedule_rrule` in the required IANA `schedule_timezone`. The service calculates `next_run_at` for an active schedule. A paused schedule has no next run.

`get-automation-options` returns the current schedule presets and day codes.

Use a valid RRULE string returned by the schedule options or supplied by the user. The service accepts an optional `RRULE:` prefix. The schedule options also return the day codes `SU`, `MO`, `TU`, `WE`, `TH`, `FR`, and `SA`.

The scheduler checks due schedules every 15 minutes and dispatches up to 100 due schedules in one pass. A run can therefore start within the scheduler's polling window rather than at the exact RRULE boundary. The live service validates the schedule and reports the next occurrence.

The default active-automation limit is 20 per organization. Active schedules must be at least 15 minutes apart by their next occurrence. These values are configurable, so treat a validation response as authoritative when the live organization has different limits.

### Event triggers

An event trigger starts an active automation when an event arrives from Z360 or from a connected application. The trigger is selected together with the action group that owns the event source. The selected trigger and action group must belong to the same integration.

`get-automation-options` returns the current triggers, built-in and from connected applications. A trigger with no configuration takes `{}`.

The conversation-tag trigger accepts selected string tag names. An empty `tags` array means that any conversation tag starts the automation. Get the current tag options from `get-automation-trigger-config`; do not invent tag values or pass numeric tags.

Connected-application triggers are dynamic. The option list can include an event such as a new Gmail message when a connected Gmail action group is available. Do not hardcode the external trigger list. Use the current option row, account label, and returned trigger schema.

Internal Z360 triggers do not register an external provider. A connected-app trigger can create or update a provider subscription as part of its lifecycle. The provider identifier is server-managed and is returned only in detailed automation output.

## Ownership, access, and agent policies

Every automation has one of these ownership values:

| Value | Meaning |
| --- | --- |
| `organization` | Shared with the organization. |
| `user_private` | Visible only to the current user. |

`search-automations` returns the organization-shared and private automations available in the current context. Changing ownership changes visibility, so confirm that change with the user.

The `approval_policy` controls how the automation's agent run handles tool approval:

| Value | Use |
| --- | --- |
| `ask` | Ask for approval before write tools. Use for sensitive work. |
| `auto` | Run low-risk tools automatically and ask when approval is needed. |
| `full` | Run all tools without asking. Use only for a fully trusted routine. |

The default is `auto`. An `ask` policy can leave an unattended run waiting for human approval, so do not choose it when the automation must complete without intervention.

The `reasoning_mode` controls the agent's reasoning effort:

| Value | Meaning |
| --- | --- |
| `low` | Everyday work. This is the default. |
| `medium` | More complex planning and execution. |
| `high` | The most demanding work. |

Use the lowest mode that can handle the task. Raise it when the automation must plan across several records or branches, and explain the cost or latency tradeoff when that choice matters.

## Automation lifecycle

Use this sequence for every automation request.

1. Decide whether an automation is the right product object. Use a skill for a reusable procedure, a reminder to tell a teammate to act later, a Request to get an answer or follow-up from a person, and a note to record what happened. Use an automation only when the work must start on a schedule or application event.
2. Define the outcome and boundary. Identify what starts the run, which records or contacts it may affect, what success means, what actions are allowed, when it must stop, when a human must take over, and how it handles missing, duplicate, stale, or already complete records.
3. Search existing automations before creating one. Check title, type, ownership, status, trigger source, schedule, and instructions for duplicates or overlapping runs. Follow pagination before claiming that no matching automation exists.
4. Choose the type and discover current configuration. Use a schedule for time-based work or a trigger for a Z360 or connected-application event. For a trigger, select one option row and fetch its configuration schema. For a schedule, read the presets and confirm the user's timezone and recurrence.
5. Draft the instructions and settings. Include the objective, event payload or scheduled context, decision rules, allowed actions, duplicate protection, stop conditions, failure handling, and the result to report. Choose ownership, approval, reasoning, and active state. Use organization ownership only for shared work. Use a paused automation for a draft or a configuration that needs review.
6. Show the exact proposal and get confirmation. Include the title, type, instructions, ownership, policy, schedule and timezone or trigger and configuration. Confirm before creating, activating, changing active behavior, changing a trigger or schedule, changing ownership, or deleting an automation.
7. Write, read back, and observe. Use only fields from the fresh schema. Report the returned ID and state after create or update. A successful write proves that the configuration was saved. A manual run proves dispatch only, so check run metadata or agent history before claiming completion. To pause, update `is_active` to `false`. To change the type or trigger source, create and confirm a replacement before deleting the old automation. To stop future runs because behavior is not ready or a provider is unavailable, pause the automation.
8. Delete only after the exact record is read and the user confirms the hard-delete consequence. Existing run history remains, so report what was deleted without saying that past runs were removed.

### Write good automation instructions

Write instructions for repeated execution, not a description of the feature. The agent needs enough information to make the same safe decision every time. Cover these questions:

- What is the business outcome?
- What event or scheduled context does the run receive?
- Which records, fields, contacts, and action groups are in scope?
- What evidence allows each action?
- What must the agent do when the record is missing, duplicated, stale, or already complete?
- What must it never send, change, delete, or promise?
- When must it stop, retry, or ask a human?
- What short result should the run leave in its history?

Make the instructions idempotent. Tell the agent to search for an existing result before creating a duplicate note, reminder, message, or contact. Event delivery and queued execution can repeat, so a successful first action is not enough protection against a second run.

## Use the automation tools

Each automation operation is its own tool: `search-automations`, `get-automation`, `get-automation-options`, `get-automation-trigger-config`, `create-automation`, `update-automation`, `delete-automation`, and `run-automation`. Call the tool directly and follow its input schema. Never invent an automation ID, integration trigger ID, action-group ID, trigger field, or enum.

### What the schemas do not say

- **Search** results are paginated and compact: they leave out the full instructions and the trigger configuration. Follow pagination before claiming that nothing matches, and use `get-automation` for the complete configuration.
- **Options and trigger configuration:** call `get-automation-options` before creating a trigger, and keep the `integration_trigger_id` and `ai_action_group_id` from the same option row. Build `trigger_config` from the schema that `get-automation-trigger-config` returns.
- **Create:** send only the fields for the chosen type and no server-managed field. Read the returned automation and report its ID, type, ownership, active state, and schedule or trigger. Surface a returned validation error; do not retry with guessed values.
- **Update:** send only the fields the user wants changed. `instructions` replaces the entire text, so read the old instructions first. There is no separate pause tool: set `is_active` to `false`. The type, trigger, and action group cannot be changed; create a replacement and delete the old automation only after the replacement is confirmed.
- **Run now:** works only for an active schedule and proves dispatch only. It does not replace the schedule's next occurrence. Get confirmation unless the user asked to run it now. To test a trigger, use the real event path with a narrowly scoped active automation, then pause it.
- **Delete:** hard-deletes the configuration. Existing run history remains, so do not say that past runs were removed. Tell the user the exact title and ID and get confirmation first.

## Safety and failure rules

- Read the exact automation before an update, pause, activation, manual run, ownership change, or delete. Search first when the ID is not in context. If a write fails, read the record again before retrying because a provider may have accepted the request.
- Get fresh trigger options and a fresh trigger configuration schema before creating a trigger. Keep the IDs from one option row together and use only returned fields, IDs, and enum values.
- Confirm persistent or externally visible behavior before creating, activating, changing active behavior, changing a trigger or schedule, changing ownership, or deleting an automation. Use a paused draft when the instruction, trigger configuration, or output is not clear. Choose `ask` or narrower instructions when a routine sends messages, places calls, creates or deletes records, or performs bulk work.
- Put duplicate protection and stop conditions in the instructions. Event delivery and queued execution can repeat, so do not rely on the queue or provider to make a business action idempotent. Do not enable an unreviewed behavior just to test it.
- Do not guess a trigger, account, schedule, timezone, record ID, provider identifier, or other business value. Report validation, permission, provider errors, and warnings exactly. A dispatched run is not a completed run.
- Keep credentials, API keys, and provider secrets out of automation instructions and user-facing responses.
