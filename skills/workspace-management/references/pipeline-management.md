---
name: pipeline-management
description: Find, inspect, create, update, configure, or delete Z360 lead pipelines and their outbound outreach cadence. Read this reference when the user wants to define how leads progress, when contacts should be contacted, or what should happen after each stage.
---

# Pipeline management

Read `../../product-model/references/pipelines.md` for the pipeline definition. Share a Z360 navigation link only when returned by `get-navigable-routes`; use returned record IDs to fill placeholders.

## Choose the organization's mode

Before creating a pipeline or choosing status transitions, read `../../product-model/contrasts/work-items-vs-inquiries.md`. If a known inquiry or Work Item already establishes the mode for a record-specific task, use that mode. Otherwise, call `get-organization-pipeline-mode` as described below. Follow only the matching section when writing a goal or interpreting statuses. Tool names that contain `inquiry` do not determine the mode.

## Write a pipeline goal

Use this section when the create or update tool's input schema accepts `goal`. If it does not, follow the schema guidance below and use the Z360 Pipeline UI for the AI flow.

### Define the goal

Read `skill-management.md` before writing or substantially revising a goal. Ask the user for the pipeline's purpose, target context, stages, stage-transition evidence, messages and channels, follow-up cadence, business actions, stop conditions, terminal outcomes, and exception handling. Ask about missing business rules instead of assuming them. Before saving, confirm the trigger, intended outcome, and what success means. Write a declarative, business-readable goal that answers:

- What happens when an inquiry or Work Item enters the pipeline?
- Which message, action, or channel applies at each step, and when does a follow-up occur?
- Which stage or status changes, and what evidence triggers the change?
- What happens when a contact replies, does not reply, cannot be reached, or provides incomplete information?
- When does the cadence pause, stop, complete, or require a user decision?
- How are retries, duplicate events, conflicting records, and tool failures handled?

Use explicit conditions and stop criteria. State that achieving the pipeline's purpose requires moving to its defined final stage and setting the completion status for the organization's mode. Keep unrelated workflows out of one pipeline, and do not invent identifiers or tool schemas in the goal. For a large lifecycle, use labeled phases or branches within the field's supported size. Create a separate pipeline only when the business needs a distinct cadence.

Read the current stage and status together. A stage name alone does not prove completion or failure. Apply the final stage and completion status defined for the resolved mode.

### Inquiry mode

Read `../../product-model/references/inquiries.md`. Write the goal and example flow around the inquiry's stages and statuses. When the pipeline goal is achieved, use its final stage and set the inquiry status to `Secured`. `Secured` means the goal was achieved, not necessarily that a new customer was acquired. Use `Dropped`, `Declined`, or `Idle` only when the goal, conversation, user, or product state establishes that outcome.

### Work mode

Read `../../product-model/references/work-items.md`. Write the goal and example flow around the Work Item's stages, stakeholders, and statuses. When the pipeline goal is achieved, use its final stage and set the Work Item status to `completed`. Use `failed` only when the goal's failure or stop condition is confirmed. Do not use inquiry statuses in a Work goal.

#### Configure sender channels

When the create or update schema exposes `goal` but omits `pipeline_channel_type` and `pipeline_channels`, put sender channels in the goal's YAML frontmatter instead of pipeline channel settings. Resolve active email and texting channel IDs with `search-email-accounts` and `search-phone-numbers`. Confirm the senders with the user and include each approved sender as a typed entry before the Markdown goal:

```yaml
---
channels:
  - type: email
    id: 123
---
```

Replace `123` with an active channel ID returned by search. The list is the Work agent's sender allowlist. Do not invent IDs or include unapproved channels.

### Review and confirm the goal

Once the goal is drafted, show the user the exact goal text and a short example flow in the main chat—for example, entry trigger → first outreach → reply/no-reply branch → stage transition → scheduled follow-up → completion status for the active execution mode. Treat this as a review step: invite corrections, revise the goal, and get final confirmation before creating or updating the pipeline.


## Pipeline tools and context

### Tools and organization context

The pipeline tools keep the word `inquiry` in their names for compatibility, even though this reference and the user-facing concept are lead pipelines: `search-inquiry-pipelines`, `get-inquiry-pipeline`, `get-organization-pipeline-mode`, `create-inquiry-pipeline`, `update-inquiry-pipeline`, `update-inquiry-pipeline-intake-field`, and `delete-inquiry-pipeline`.

Resolve organization-specific pipeline context with these tools:

- `search-team-members` for assignee IDs.
- `search-phone-numbers` for phone channel IDs. Filter to active numbers. Because collection-assigned numbers require a collection filter, use `search-phone-collections` first and search each relevant collection when needed.
- `search-email-accounts` for email channel IDs. Filter to active accounts. Because collection-assigned accounts require a collection filter, use `search-email-collections` first and search each relevant collection when needed.

### Check input schemas

Treat the create or update tool's input schema as the source of truth for fixed choices and numeric limits, including drop-lead actions, form and iframe submit actions, and outbound-call concurrency. Use only IDs returned by the context searches and values the schema allows. Never infer or invent a user ID, channel ID, enum value, or limit. If a required option cannot be resolved, explain what is missing and ask the user instead of attempting the write.

When the mode is unknown, call `get-organization-pipeline-mode` once before choosing a workflow. Do not infer organization mode from the create or update schemas.

Use the create or update schema to determine which fields the tool accepts:

- If the schema contains `goal`, collect and send `goal` when the request needs it. Never send `ai_flow`.
- If the schema does not contain `goal`, never send either `goal` or `ai_flow`. Explain only that the AI flow must be completed in the Z360 Pipeline UI. Do not name or explain another implementation.

### Preserve intake fields

Treat the intake flow returned by `get-inquiry-pipeline` as the current source of truth. Preserve every system contact field and its protected identity, type, required state, and visibility. Change only metadata the user requested and the tool accepts. When a write supplies an intake page or field collection, build the complete desired collection from the current flow plus the requested changes.

### Inspect results

After every pipeline call, read the whole response. Surface `ai_status` and every string in `warnings` when present. Do not turn a warning into a success claim or omit it.

## Find or inspect pipelines

Use `search-inquiry-pipelines` to find a pipeline and `get-inquiry-pipeline` for its current details. Distinguish an empty result from a failed search and report the identifiers and current lifecycle details returned.

## Create a pipeline

1. Read the input schema of `create-inquiry-pipeline`.
2. Collect the supported required fields. Use the resolved organization mode for the workflow and the schema for supported fields. If the request includes a cadence and the schema accepts `goal`, conduct the goal-definition and review flow above. If it requests a cadence but the schema omits `goal`, explain that the AI flow must be completed in the Z360 Pipeline UI.
3. Call `create-inquiry-pipeline` with the supported arguments.
4. Inspect and report `ai_status` and `warnings`.
5. After a successful create with a returned pipeline ID, summarize the saved pipeline and share a verified navigation link when available. Full editing belongs in the Z360 Pipeline UI.

## Update a pipeline

1. Search for the pipeline, then get its current details before proposing a change. Never guess the ID or current values.
2. Choose the narrowest update tool:
   - For one intake field, use `update-inquiry-pipeline-intake-field`. Pass the stable field ID returned by `get-inquiry-pipeline` and only the requested field changes in `patch`.
   - For any broader pipeline change, use `update-inquiry-pipeline` and put only the requested pipeline changes in `changes`. Omitted values remain unchanged and nested objects merge. A supplied array replaces that collection, so construct it from the current value plus the requested change.
3. Compare the request with the selected schema and current values. Never execute an empty update. If changing `goal` and the schema accepts it, conduct the goal-definition and review flow above. Show the user what lifecycle behavior and final status handling will change, and get confirmation.
4. For a general pipeline update involving the goal or AI flow, apply the schema field check:
   - When `goal` is absent, for a mixed request containing supported changes plus an unsupported canvas or AI flow change, execute only the supported changes. Explain from the schema that the AI flow must be completed in the Z360 Pipeline UI even when `warnings` may be absent because unsupported fields were not sent. Surface the warning if one is returned.
   - For an AI-only canvas request when `goal` is absent, do not call the update tool. State clearly that nothing changed, explain that the AI flow must be completed in the Z360 Pipeline UI, and share a verified navigation link to the existing pipeline when available.
5. After a successful update, inspect and report `ai_status` and `warnings`, then summarize the saved pipeline and share a verified navigation link when available. Full editing belongs in the Z360 Pipeline UI.

## Delete a pipeline

1. Search for the pipeline and get its current details first.
2. Explain that deletion is a hard delete: the pipeline and its associated execution records are deleted in a cascade, and the operation is irreversible.
3. Ask the user to confirm the exact pipeline.
4. After confirmation, call `delete-inquiry-pipeline`.
5. Report its message and the deleted pipeline ID and name. Also surface `warnings` if unexpectedly present.
