# CONFIG-SYNC — Perfect Echo

> One source. Every layer reads from it.

## Steps

1. **Locate** the central config file (`/config/central-config.*`, `.env` + loader, etc.)
2. **Sync all variables**: feature flags, themes, permissions, API URLs, timeouts
3. **Update derived files**: `.env.example`, `docker-compose.yml`, CI/CD secrets list
4. **Generate echo files** (e.g. `frontend-config.ts` that imports from central config, not hardcodes)
5. **Validate**: search the codebase for hardcoded URLs, tokens or config values — remove them
6. **Commit**: `chore: sync configuration`

→ Suggest next: `/validate-harmony`

## Tips
- If a value appears in more than one place, it belongs in central config
- `.env.example` must always be up to date — it is the onboarding contract for new devs
- Secrets never live in code, only in environment variables or a secrets manager
