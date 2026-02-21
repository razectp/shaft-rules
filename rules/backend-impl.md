# BACKEND-IMPL — Any Language / Framework

> Always follow the latest contract. Never invent endpoints.

## Steps

1. **Detect stack** via `go.mod`, `package.json`, `requirements.txt`, `pom.xml`, `Cargo.toml`, etc.
2. **Locate or create** the necessary files: routes/controllers, services, repositories, models
3. **Implement endpoints** exactly as the contract defines:
   `bind input → validate → call service → return standardized response`
4. **Standardized response shape** (adapt to your stack):
   ```json
   { "data": {}, "error": null, "meta": {} }
   ```
5. **Update tests**: contract tests first, then unit tests for business logic
6. **Run**: lint → type-check → tests → build (fix everything before continuing)
7. **Commit**: `feat: implement <feature> in backend`

→ Suggest next: `/frontend-impl`

## Tips
- Validation lives at the entry point (middleware or decorator), not deep in services
- Error messages must match exactly what the contract specifies — the frontend depends on them
- Never expose internal stack traces to the client
