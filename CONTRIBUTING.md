# Contributing to The Table of the Seven

Contributions that sharpen the council's independence, cross-agent reliability, or documentation clarity are welcome.

## Architectural Rules

1. **Single Canonical Skill:** `skills/table-of-the-seven/SKILL.md` is the sole source of truth for the protocol. Do not duplicate prompt text into root `GEMINI.md` shims or per-agent copies.
2. **Zero Runtime Dependencies:** Keep `skills/table-of-the-seven/` pure Markdown (`SKILL.md` + `references/`). Do not add runtime scripts inside the skill directory.
3. **7-Seat Parity:** Keep the exact seven seat IDs (`razor`, `invariant-guard`, `sentinel`, `advocate`, `scope-guard`, `pragmatist`, `operator`) synchronized across:
   - `skills/table-of-the-seven/SKILL.md`
   - `skills/table-of-the-seven/references/personas.md`
   - `skills/table-of-the-seven/references/harness-adapters.md`
   - `README.md`
4. **Line & Frontmatter Budgets:** `skills/table-of-the-seven/SKILL.md` must stay under `260` lines and remain compliant with the [agentskills.io](https://agentskills.io) specification.

## Local Validation

Run the repository validation suite before opening a pull request:

```bash
./scripts/validate-repo.sh
```

This checks shell syntax, prohibited runtime bloat, `SKILL.md` frontmatter and line limits, relative Markdown links, all 6 plugin/extension JSON manifests, and 7-seat parity.
