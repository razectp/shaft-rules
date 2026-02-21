# VALIDATE-HARMONY — Alignment Guarantee

> Nothing ships until this passes.

## Steps

1. **Run all tests**: backend (unit + integration + contract) and frontend (unit + E2E if available)
2. **Start local servers**: backend and frontend simultaneously
3. **Validate integration**:
   - All contract endpoints respond correctly
   - Frontend renders expected data for each state (loading, error, success, empty)
   - Auth flow works end-to-end
   - CORS and headers are correct
4. **Check cross-cutting concerns**: type-safety, standardized errors, config values, rate-limiting
5. **Document** results in `ARCHITECTURE-HARMONY.md` (date, what was tested, results, known issues)
6. **If all green** → final commit: `release: <feature> ready for review`  
   **If not** → list every discrepancy with file + line reference, fix, re-run

## Tips
- A discrepancy is any difference between what the contract defines and what backend or frontend actually does
- Document failures too — they are useful context for the next dev (or LLM session)
