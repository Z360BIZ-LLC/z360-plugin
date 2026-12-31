# Business profile and AI basics

Task ID: `business_profile_ai_basics`

Read `../workspace-settings.md` and the organization-memory rule in `../onboarding.md`, then review organization memory only through a connected Z360 tool that supports it.

1. Use `get-organization-details` to read the organization settings. Ask only for missing or uncertain information.
2. Confirm the organization name, industry, website, phone, email, what the business does, its main customers, and the outcomes expected from Z360. Use `update-organization-details` only when the confirmed organization name must change; save other confirmed facts only through a supported organization-memory action. Otherwise provide the proposed context for the user to apply in Ask Z and report that persistence remains pending.
3. Explain briefly that the agent name is customer-facing. Ask the user to choose a name or explicitly accept the default `Z`; do not silently skip this choice.
4. The agent name is saved on the AI Studio Agent page in Z360, not through this connection. Share that page with a link from `get-navigable-routes` and ask the user to save the chosen name there.
5. Read the organization details back, ask the user to confirm the agent name was saved, and verify any required memory save through a connected Z360 tool before marking the task done. If that verification is unavailable, leave the task incomplete and report the handoff.

Do not infer an industry from the organization name or overwrite reliable existing context without confirmation.
