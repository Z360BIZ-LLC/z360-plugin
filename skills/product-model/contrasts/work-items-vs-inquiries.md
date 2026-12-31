# Work Items vs inquiries

A **Work Item** is one execution of a pipeline goal in Work mode. Its intake and linked conversations may involve several stakeholders. Its statuses are `todo`, `in_progress`, `completed`, and `failed`.

An **inquiry** is the lead record for a customer's progression through a pipeline in Inquiry mode. It can appear as a composition in an Inbox conversation and uses inquiry statuses.

## Boundary

The organization's pipeline mode is the model for new executions. Existing inquiries can coexist with Work Items after an organization adopts Work, and each keeps its own record type and status vocabulary. If the current task does not establish the mode, call the read-only `get-organization-pipeline-mode` Z360 action. It returns `work` or `inquiry` for the current organization. Use that mode's record, workflow, and statuses throughout the task. A known Work Item or inquiry already establishes the mode for work on that record; do not look up the mode again just to handle it. Do not create a parallel record for the same execution or apply the other model's statuses.

Related definitions: [Work Items](../references/work-items.md) and [Inquiries](../references/inquiries.md).
