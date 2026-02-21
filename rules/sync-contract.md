# SYNC-CONTRACT — Single Source of Truth

> Run this first. Every feature starts here.

## Steps

1. **Locate or create** `/contracts/` or `/schemas/` at the project root
2. **Analyze the request** → map all endpoints, payloads, responses, errors, auth rules, pagination and realtime events
3. **Update the contract** using OpenAPI 3.1 (YAML/JSON) or Zod schemas with `.describe()`
4. **Auto-generate types** for both backend and frontend from the contract
5. **Validate** the contract (`npm run validate-contract`, `swagger-cli validate`, or equivalent)
6. **Commit**: `chore: sync api contract`

→ Suggest next: `/backend-impl`

## Tips
- If a field, endpoint or error is not in the contract, it does not exist yet
- Use `$ref` (OpenAPI) or `z.lazy()` (Zod) for shared types — never copy-paste
- Document every field with `.describe()` or OpenAPI `description` — it becomes the team's living documentation
