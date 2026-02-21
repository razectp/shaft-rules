# FRONTEND-IMPL — Any Framework

> Use only types generated from the contract. Never hand-write API types.

## Steps

1. **Detect stack**: React, Vue, Svelte, Angular, etc.
2. **Update API client / hooks**: TanStack Query, tRPC, Apollo, SWR, plain fetch wrapper — whichever the project uses
3. **Create or update** components, forms, state management and routes
4. **Handle all states**: loading, error, empty, success — error messages must be identical to what the backend returns
5. **Run**: type-check → lint → build (fix everything before continuing)
6. **Commit**: `feat: implement <feature> in frontend`

→ Suggest next: `/config-sync`

## Tips
- Import types from the generated contract — never duplicate them
- A failed request should show the exact `error.message` from the API response
- Keep API layer (hooks/client) separate from UI components
