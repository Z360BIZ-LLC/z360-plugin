# Existing Requests and legacy tickets

Use this reference to find, inspect, answer, or skip existing Requests on the user's behalf, and to handle a legacy ticket the user explicitly refers to. Call each tool by its name and use the IDs it returns.

## Find and inspect Requests

Use `search-requests` and `get-request`. Follow pagination before claiming there are no matches. Assignment identifies responsibility and does not expand visibility.

## Answer or skip

When the user asks to answer or skip an existing Request, inspect it and use `respond-to-request` with their stated response. Do not invent an answer or treat a skip as approval.

Submission starts a run on the Request's originating thread, and Z360 closes the Request as Answered or Skipped once it accepts the run. Verify the returned result before reporting submission. A successful submission does not prove the agent completed the underlying work. On an uncertain result, inspect the current state before retrying.

This connection has no tool that creates, edits, or deletes a Request. A closed Request cannot be changed.

## Legacy tickets

Use `search-tickets`, `get-ticket-options`, `update-ticket`, or `delete-ticket` only when the user explicitly refers to an existing ticket. Preserve existing details and use returned option IDs for status, priority, and type. Delete only when requested. Do not create new tickets, configure ticket settings, or move old tickets into Requests implicitly.
