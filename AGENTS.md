# Repository Instructions (`table-of-the-seven`)

This repository packages the **Table of the Seven** (`v0.1.0`) skill cleanly across coding agents with **zero runtime dependencies**.

## Architectural Rules

1. **Single Canonical Skill:** `skills/table-of-the-seven/SKILL.md` is the sole source of truth for the protocol. Do **not** duplicate prompt prose into root `GEMINI.md` files, per-agent copies, or custom installer scripts.
2. **Zero Runtime Dependencies:** Keep `skills/table-of-the-seven/` pure Markdown (`SKILL.md` + `references/`). Do not add Python/Node runtime scripts inside the distributed skill directory.
3. **Seat ID Parity:** The exact 7 seat IDs (`razor`, `invariant-guard`, `sentinel`, `advocate`, `scope-guard`, `pragmatist`, `operator`) must stay synchronized across `SKILL.md`, `references/personas.md`, `references/harness-adapters.md`, and `README.md`.
4. **Frontmatter & Line Budget:** Keep `skills/table-of-the-seven/SKILL.md` compliant with `agentskills.io` (`name: table-of-the-seven`, `description` <= 1024 chars) and under `260` lines, with hard invariants inline.
5. **Verify Before Commit:** Always run `./scripts/validate-repo.sh` after editing manifests, skill files, or references.
