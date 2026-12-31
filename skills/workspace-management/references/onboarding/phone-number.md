# Phone number

Task ID: `phone_number`

Read `../workspace-settings.md`.

1. Call `search-phone-collections`, then use `search-phone-numbers` to check the organization's existing unassigned and collection-assigned numbers.
2. If no suitable number exists, explain that numbers are bought in the Z360 app, not through this connection. Share the phone-number settings page with a link from `get-navigable-routes` and ask the user to buy the number there.
3. Wait for the user to say the purchase is finished. Do not mark the task done on their word alone.
4. Call `search-phone-numbers` again to verify ownership and returned activation state.
5. If routing or assignment still needs configuration, explain the proposed state and confirm it before calling `update-phone-number`, then read the number back again.

If the user has not bought a number, leave the task in progress.
