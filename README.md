# The Table of the Seven

[![CI](https://github.com/saeedhosam/table-of-the-seven/actions/workflows/ci.yml/badge.svg)](https://github.com/saeedhosam/table-of-the-seven/actions/workflows/ci.yml)
[![Release](https://img.shields.io/github/v/release/saeedhosam/table-of-the-seven)](https://github.com/saeedhosam/table-of-the-seven/releases/latest)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](./LICENSE)
[![Agent Skills](https://img.shields.io/badge/agentskills.io-compatible-brightgreen.svg)](https://agentskills.io)

An adversarial **7-seat engineering council** skill for AI coding agents. Instead of seven agreeable personas rubber-stamping the same answer, **The Table of the Seven** enforces blind audits, structural rivalries, scarce `IMPLEMENT` budgets, mandatory `PERISH` cuts, and binding in-domain vetoes—ending in a crisp **Decree of the Seven** (`Implement Now`, `Postpone`, `Perish from Existence`).

Works natively across **Antigravity**, **Claude Code**, **OpenAI Codex**, **OpenCode**, **Cursor**, **Gemini CLI**, and single-agent sessions with **zero runtime dependencies**.

---

## Anti-Groupthink by Design

Standard multi-agent reviews collapse into 7x unanimous agreement because agents see each other's drafts, face zero cost to vote yes, and share generic "good engineering" prompts. **The Table of the Seven** (`v0.1.1`) fixes this mechanically:

1. **Blind Phase 1 Audits:** Seats inspect real files (`path:line`) and submit Opening Statements without reading peer posts—each required to name at least 1 cut, risk, or rejection.
2. **Competing-Option Docket:** The Coordinator preserves real disagreements as split options (`D3a` vs `D3b`) instead of smoothing them away.
3. **No Rubber-Stamping in Debate:** Pure `"+1"` / `"back"` replies are banned. Every seat must challenge at least 1 peer proposal, and the highest-supported item must be stress-tested by its natural rival.
4. **Scarce `IMPLEMENT` Budget + Mandatory `PERISH`:**
   - Each seat can vote `IMPLEMENT` on at most **`ceil(N / 2)`** items (`N <= 5`) or **`ceil(N / 3)`** items (`N >= 6`).
   - Every seat must vote **`PERISH` on at least 1 item** whenever `N >= 4`.
5. **Binding In-Domain `VETO`:** One `VETO` per seat inside its Veto Domain blocks automatic `IMPLEMENT` until the Head of the Table either **Upholds** it or logs an explicit **`VETO_OVERRIDE`** with documented risk acceptance.
6. **Groupthink Check + Quorum Recovery:** If `> 80%` pairwise agreement occurs without dissent, a Rival Stress-Test triggers automatically. Stalled seats trigger 1 retry then proceed cleanly at `6/7` quorum.

---

## The Seven Seats & Structural Tension Matrix

Every persona is **domain-universal** (codebases, CLIs, web apps, APIs, infra, docs, skills, roadmaps) and paired with natural rivals:

| Seat ID | Persona | Mandate & Veto Domain | Natural Rivals |
|---|---|---|---|
| `razor` | **The Razor** | Cuts code, deps, flags, and premature abstractions (`<3` call sites). | `invariant-guard`, `advocate` |
| `invariant-guard` | **The Invariant Guard** | Enforces contracts, schemas, state transitions, and boundary invariants. | `razor`, `pragmatist` |
| `sentinel` | **The Sentinel** | Audits threat models, failure modes, edge cases, and verification gates. | `pragmatist`, `advocate` |
| `advocate` | **The User Advocate** | Owns UX/DX ergonomics, `<60s` onboarding, docs, and human-readable errors. | `razor`, `scope-guard`, `invariant-guard` |
| `scope-guard` | **The Scope Guard** | Protects product focus and real user problem boundaries; kills creep. | `advocate`, `pragmatist` |
| `pragmatist` | **The Pragmatist** | Drives 80/20 leverage, delivery speed, and effort-vs-impact ROI. | `invariant-guard`, `sentinel`, `operator` |
| `operator` | **The Operator** | Owns portability, packaging, CI, observability, and safe upgrades. | `pragmatist`, `razor` |

---

## Quickstart (< 60 Seconds)

### Option 1 — Copy-Paste Prompt for Your Agent

Copy this prompt into **Antigravity**, **Claude Code**, **OpenAI Codex**, **OpenCode**, **Cursor**, or **Gemini CLI** to let your agent install the skill for you:

```text
Install the "Table of the Seven" agent skill from https://github.com/saeedhosam/table-of-the-seven for the coding agent(s) I use.

Steps:
1. Shallow-clone https://github.com/saeedhosam/table-of-the-seven.git into a temporary directory (e.g. /tmp/table-of-the-seven).
2. Copy skills/table-of-the-seven/ (including SKILL.md and references/) into the global skills directory for my current agent (and any other installed agents I mention):
   - Antigravity App / Antigravity CLI (agy) / Antigravity IDE: ~/.gemini/config/skills/table-of-the-seven
   - OpenCode: ~/.config/opencode/skills/table-of-the-seven
   - Claude Code: ~/.claude/skills/table-of-the-seven
   - OpenAI Codex / Universal (agentskills.io): ~/.agents/skills/table-of-the-seven
   - Cursor: ~/.cursor/skills/table-of-the-seven
   - Gemini CLI: run `gemini extensions install https://github.com/saeedhosam/table-of-the-seven` (or copy to ~/.gemini/skills/table-of-the-seven)
3. Verify SKILL.md and references/{personas.md,harness-adapters.md,transcript-template.md} exist at the destination, then remove the temporary clone.
4. Confirm where it was installed and let me know I can trigger it with "Summon the seven to audit this repo".
```

### Option 2 — Universal Install (`npx skills add`)

Install for any supported coding agent via the open [agentskills.io](https://agentskills.io) CLI:

- **Interactive multi-agent install:**

```bash
npx skills add saeedhosam/table-of-the-seven
```

- **Claude Code (global):**

```bash
npx skills add saeedhosam/table-of-the-seven -a claude-code -g
```

- **OpenAI Codex (global):**

```bash
npx skills add saeedhosam/table-of-the-seven -a codex -g
```

- **OpenCode (global):**

```bash
npx skills add saeedhosam/table-of-the-seven -a opencode -g
```

- **Cursor (global):**

```bash
npx skills add saeedhosam/table-of-the-seven -a cursor -g
```

### Option 3 — Native Plugin / Extension Install

- **Antigravity CLI (`agy`):**

```bash
agy plugin install https://github.com/saeedhosam/table-of-the-seven
```

- **Gemini CLI:**

```bash
gemini extensions install https://github.com/saeedhosam/table-of-the-seven
```

- **Claude Code** (run each slash command in order):

```text
/plugin marketplace add saeedhosam/table-of-the-seven
```

```text
/plugin install table-of-the-seven
```

- **Cursor** (run `/add-plugin` and point it to the repository):

```text
/add-plugin
```

Repository:

```text
saeedhosam/table-of-the-seven
```

### Option 4 — Direct Copy (Zero Tooling)

**1. Clone once:**

```bash
git clone --depth 1 https://github.com/saeedhosam/table-of-the-seven.git /tmp/t7
```

**2. Copy into your agent's skill directory:**

- **Antigravity App, CLI (`agy`), & IDE (global):**

```bash
mkdir -p ~/.gemini/config/skills && cp -r /tmp/t7/skills/table-of-the-seven ~/.gemini/config/skills/
```

- **OpenCode (global):**

```bash
mkdir -p ~/.config/opencode/skills && cp -r /tmp/t7/skills/table-of-the-seven ~/.config/opencode/skills/
```

- **Claude Code (global):**

```bash
mkdir -p ~/.claude/skills && cp -r /tmp/t7/skills/table-of-the-seven ~/.claude/skills/
```

- **OpenAI Codex / Universal cross-agent (global):**

```bash
mkdir -p ~/.agents/skills && cp -r /tmp/t7/skills/table-of-the-seven ~/.agents/skills/
```

- **Cursor (global):**

```bash
mkdir -p ~/.cursor/skills && cp -r /tmp/t7/skills/table-of-the-seven ~/.cursor/skills/
```

- **Project-local (shared with your team in any repo):**

```bash
mkdir -p .agents/skills && cp -r /tmp/t7/skills/table-of-the-seven .agents/skills/
```

**3. Clean up the temporary clone (optional):**

```bash
rm -rf /tmp/t7
```

---

## How to Summon the Seven

Once installed, prompt your coding agent naturally:

- *"Deploy the table of the seven to audit this repository."*
- *"Convene the table of the seven on my current git diff / PR."*
- *"Summon the seven to critique this architecture RFC and vote on what to build vs cut."*
- *"Run a round table review of our authentication flow."*

### Execution Tiers (Automatic Detection)

| Tier | Runtime | Hosts |
|---|---|---|
| **Tier 1** | Native shared-board swarm / teams | Antigravity (`swarm`), Claude Code (Agent Teams) |
| **Tier 2** | Parallel isolated read-only subagents | Claude Code (`Agent`), OpenAI Codex, OpenCode (`task`), Cursor, Gemini CLI |
| **Tier 3** | Single-agent isolated pillar passes | Any single-agent session without subagent tools |

---

## Example Output (`Decree of the Seven`)

```markdown
### Decision Matrix

| ID | Proposal | Verdict | Tally (`I/Po/Pe/V`) | Key Dissent | Target |
|---|---|---|---|---|---|
| `D1` | Add rate-limit middleware to `/auth` | **IMPLEMENT** | `5 / 2 / 0 / 0` | `razor`: keep config static for now | `src/auth/mod.ts:42` |
| `D2` | Migrate config format to TOML + YAML | **PERISH** | `0 / 1 / 6 / 1` | `scope-guard` (`VETO`): unrequested dual-format creep | `src/config.ts:10` |
| `D3` | Add Redis cluster adapter | **POSTPONE** | `2 / 4 / 1 / 0` | `pragmatist`: single-node memory store suffices today | `src/cache.ts` |
```

---

## Repository Layout

```text
table-of-the-seven/
├── skills/table-of-the-seven/
│   ├── SKILL.md                          # Canonical agentskills.io skill
│   └── references/
│       ├── personas.md                   # 7 seat dossiers + brief template
│       ├── harness-adapters.md           # Tier 1 / 2 / 3 host instructions
│       └── transcript-template.md        # Scannable Decree & transcript template
├── plugin.json                           # Antigravity plugin manifest
├── gemini-extension.json                 # Gemini CLI extension manifest
├── .claude-plugin/                       # Claude Code plugin & marketplace manifests
├── .codex-plugin/                        # OpenAI Codex plugin manifest
├── .cursor-plugin/                       # Cursor plugin manifest
├── scripts/validate-repo.sh              # Static CI validator (frontmatter, JSON, links, parity)
└── .github/workflows/ci.yml              # GitHub Actions CI
```

## Contributing & Validation

See [CONTRIBUTING.md](./CONTRIBUTING.md) and [CHANGELOG.md](./CHANGELOG.md). Run the static repository checks before committing any changes:

```bash
./scripts/validate-repo.sh
```

## License

[MIT](./LICENSE)
