# Business profile and AI basics

The organization memory path identifies Z360 storage, not a file on the Claude or ChatGPT host. Before reading or saving it, discover catalog actions that explicitly support organization memory and inspect their schemas and scope. Use those actions only; do not use host filesystem or personal-memory tools. If remote read/write access is unavailable, collect or summarize confirmed context in this conversation and provide a proposed addition for the user to apply in Ask Z. Do not treat inaccessible memory as empty, claim it was saved, or mark a task requiring persistence complete. Return a verified Z360 navigation link when available.

Task ID: `business_profile_ai_basics`

Read `../workspace-settings.md`, then review organization memory only through a supported Z360 catalog action. Use the Z360 action group and fetch a fresh schema before every action.

1. Use `z360-read-get-organization-details` and `z360-read-get-agent-config` to read the supported application settings. Ask only for missing or uncertain information.
2. Confirm the organization name, industry, website, phone, email, what the business does, its main customers, and the outcomes expected from Z360. Use `z360-write-update-organization-details` only when the confirmed organization name must change; save other confirmed facts only through a supported organization-memory action. Otherwise provide the proposed context for the user to apply in Ask Z and report that persistence remains pending.
3. Explain briefly that the agent name is customer-facing. Ask the user to choose a name or explicitly accept the default `Z`; do not silently skip this choice.
4. When the name changes, use `z360-write-update-agent-config` with the complete required payload and preserve all three current channel defaults from the read result.
5. Read the organization and agent configuration back, then verify any required memory save through the catalog before marking the task done. If that verification is unavailable, leave the task incomplete and report the handoff.

Do not infer an industry from the organization name or overwrite reliable existing context without confirmation.
