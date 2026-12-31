# Team members

Task ID: `team_members`

1. Call `search-team-members` and `search-pending-invitations`.
2. Summarize who has access and explain owner, admin, and member roles only as needed.
3. Ask whether anyone should be invited.
4. Collect the email and role, fetch the fresh `manage-invitation` schema, then confirm before sending the invitation.
5. Call `search-pending-invitations` again and verify the invitation state before marking done.

Do not change an existing member's role unless the user explicitly requests it.
