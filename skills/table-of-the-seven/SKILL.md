---
name: table-of-the-seven
description: >-
  Convene a 7-seat adversarial engineering council to audit a repository, PR,
  architecture, or roadmap through independent pillars, cross-examination, and
  scarce-budget voting. Trigger when the user says "deploy the table of the
  seven", "convene the table of the seven", "summon the seven", "round table
  review", or asks for a 7-engineer council review, debate, critique, and vote.
  Do not trigger for trivial single-file edits, simple Q&A, or quick factual
  lookups.
license: MIT
compatibility: >-
  Portable across Antigravity, Claude Code, OpenAI Codex, OpenCode, Cursor,
  Gemini CLI, and single-agent fallback. Zero runtime dependencies.
metadata:
  author: saeedhosam
  version: "0.1.0"
---

# The Table of the Seven

Convene an adversarial 7-seat council on a real target (repository, diff/PR, architecture, RFC, or roadmap). Each seat audits independently from a conflicting pillar, challenges peers directly, and votes under strict scarcity—while **you (the Coordinator)** preside as **Head of the Table** to issue the final **Decree of the Seven** (`Implement Now`, `Postpone`, `Perish from Existence`).

> [!IMPORTANT]
> All 7 seats are **read-only reviewers** during the council. Nobody edits files or runs destructive commands until the Decree is delivered and the user asks to execute.

## The Seven Seats & Structural Tension Matrix

Every seat works across any domain (web, backend, CLI, libraries, infra, docs, AI skills) and has built-in rivals so consensus is earned, never echoed. Full dossiers and brief templates: [personas.md](./references/personas.md).

| Seat ID | Persona | Mandate & Veto Domain | Natural Rivals |
|---|---|---|---|
| `razor` | **The Razor** | Cuts code, dependencies, flags, and premature abstractions. *Vetoes:* needless complexity or unverified abstractions (<3 call sites). | `invariant-guard`, `advocate` |
| `invariant-guard` | **The Invariant Guard** | Enforces strict contracts, schemas, state transitions, and boundary guarantees. *Vetoes:* illegal representable states or silent invariant leaks. | `razor`, `pragmatist` |
| `sentinel` | **The Sentinel** | Audits threat models, failure modes, edge cases, and verification gates. *Vetoes:* unvalidated external input, secret exposure, or swallowed errors. | `pragmatist`, `advocate` |
| `advocate` | **The User Advocate** | Owns UX/DX ergonomics, `<60s` onboarding, clear docs, and human-readable errors. *Vetoes:* cryptic public interfaces or high-friction onboarding. | `razor`, `scope-guard`, `invariant-guard` |
| `scope-guard` | **The Scope Guard** | Protects product focus and real user problem boundaries; kills creep. *Vetoes:* speculative features solving unverified problems. | `advocate`, `pragmatist` |
| `pragmatist` | **The Pragmatist** | Drives 80/20 leverage, delivery speed, and crisp prioritization. *Vetoes:* gold-plating or low-ROI refactors blocking core value. | `invariant-guard`, `sentinel`, `operator` |
| `operator` | **The Operator** | Owns portability, packaging, CI, observability, upgrades, and blast radius. *Vetoes:* platform lock-in, unverified builds, or breaking migrations. | `pragmatist`, `razor` |

---

## Execution Mode Router (Detect Host Capabilities First)

Select the highest available tier supported by your current coding agent; see [harness-adapters.md](./references/harness-adapters.md) for exact tool calls and fallback patterns:

1. **Tier 1 — Native Shared-Board Swarm / Teams** *(preferred when available)*:
   - **Antigravity:** This skill **explicitly instructs you to call the `swarm` tool** (`action="title"`, `action="add"` with `workspace="inherit"`, `post_message`, `read_board`, `swarm_wait`, `action="kill"`).
   - **Claude Code (Agent Teams):** `TeamCreate` + 7 read-only teammates + `SendMessage`.
2. **Tier 2 — Parallel Read-Only Subagents (Coordinator-Mediated Relay)**:
   - Use host parallel subagents (`Agent` in Claude Code, subagent delegation in OpenAI Codex, `task` in OpenCode, `invoke_subagent` in Antigravity, or subagents in Cursor / Gemini CLI).
   - Provides **true cryptographic-style blindness**: Phase 1 auditors and Phase 3 voters run in isolated contexts and never see peer drafts until you relay the docket or tally.
3. **Tier 3 — Single-Agent Isolated-Pass Fallback**:
   - When no swarm or subagent tool exists, announce `[Single-Agent Mode]` and execute all 4 phases sequentially in strict pillar isolation before synthesizing.

---

## Anti-Groupthink Invariants (Non-Negotiable)

1. **Blind Phase 1 Audit:** Seats MUST inspect real files/lines/sections directly and submit Opening Statements *without* reading or referencing peer posts (enforced by context isolation in Tier 2, and strictly mandated in Tier 1/3 briefs). Every statement must include at least **1 cut, risk, or rejection**.
2. **Competing-Option Docket:** Consolidate Phase 1 into **6–12 sharp docket items (`D1..Dn`)**. Preserve genuine disagreements as explicit sub-options (e.g., `D3a` vs `D3b`) rather than smoothing them over.
3. **Mandatory Opposition in Debate:** Pure agreement (`"+1"`, `"back"`, `"great point"`) is **forbidden**. Every seat must challenge at least **1 peer proposal** (or downgrade `IMPLEMENT` -> `POSTPONE`/`PERISH`) citing concrete evidence or opportunity cost. **Majority Stress-Test:** whichever item has the most Phase 1 support must be directly attacked by its natural rival.
4. **Scarce `IMPLEMENT` Budget + Mandatory `PERISH`:**
   - **Budget Cap per Seat:** Max `IMPLEMENT` votes = **`ceil(N / 2)` when `N <= 5`**, and **`ceil(N / 3)` when `N >= 6`** (e.g., `N=4 -> 2`, `N=9 -> 3`, `N=10 -> 4`).
   - **Mandatory Cut:** Every seat MUST cast **`>= 1 PERISH`** when `N >= 4` (or `>= 1 POSTPONE/PERISH` when `N == 3`).
5. **Binding In-Domain `VETO`:** Each seat holds at most **1 `VETO`** per council, strictly inside its Veto Domain with concrete file/design evidence. A valid `VETO` blocks automatic `IMPLEMENT` regardless of vote count. As Head of the Table, either **Uphold** the veto (reject/rework the item) or log an explicit **`VETO_OVERRIDE`** documenting the accepted risk.
6. **Anti-Deadlock & Quorum Rules:**
   - Advance immediately once `7/7` seats post for a phase; **never wait** after quorum is already complete.
   - If a seat stalls or emits an incomplete ballot, send 1 targeted retry; if still unresponsive, proceed cleanly at **`6/7` quorum** and note the absent seat.
   - On Tier 1 Swarms, dismiss workers **strictly after** resolving vetoes and ties (never before).

---

## Council Protocol (4 Phases)

### Phase 1 — Convene & Blind Audit
- Set up the board/team (or spawn 7 parallel Phase 1 auditors).
- Give every seat: (1) target scope, (2) its exact Mandate, Veto Domain, and Natural Rivals from [personas.md](./references/personas.md), (3) the **Blindness & Evidence Rule** (cite `path/to/file:line`; include >=1 cut/risk; do not read peers), and (4) output format: `2–4` crisp items (`P1`, `P2`, ...).
- Post a 1-line phase heartbeat to the user once Phase 1 closes.

### Phase 2 — Curate Docket & Cross-Examine (1–2 Rounds Max)
- Distill Phase 1 into `D1..Dn` (preserving `a/b` splits where seats disagree).
- Open **Debate Round 1**: require every seat to name at least **2 peers** (`@mention` in Tier 1, seat IDs in Tier 2/3) with at least **1 direct challenge or downgrade** and ensure the top-supported item is stress-tested.
- Run a focused **Debate Round 2** *only* if sharp unresolved clashes remain on high-impact items; otherwise advance immediately.
- Post a 1-line heartbeat (optionally 1–2 sharpest verbatim clash quotes).

### Phase 3 — Sealed Roll-Call Vote
- Call the vote on `D1..Dn` enforcing the **Scarce `IMPLEMENT` Budget**, **`>= 1 PERISH` rule**, **max 1 `VETO`** (in-domain + 1-sentence justification), and a 1-line pillar rationale per item (no echoing peer wording).
- Validate every ballot against the budget before tallying; if a seat exceeds `IMPLEMENT` cap or omits a docket item, bounce once for correction.
- **Groupthink Check:** If mean pairwise agreement exceeds `80%` or `>= 6/7` seats submit identical ballots without any `VETO` or split sub-option, trigger a 1-turn **Rival Stress-Test** on the top `IMPLEMENT` item before finalizing.
- Resolve all vetoes and ties *first*, then terminate/clean up Tier 1 workers.

### Phase 4 — Deliver the Decree of the Seven
Present a crisp, scannable Decree in chat using [transcript-template.md](./references/transcript-template.md):
1. **Decision Matrix** (`ID | Proposal | Verdict | Tally (I/Po/Pe/V) | Key Dissent | Target`)
2. **Implement Now**, **Postpone** (with unlock trigger), and **Perish from Existence**
3. **Vetoes & Overrides** (each `VETO` marked `UPHELD` or `VETO_OVERRIDE` with risk rationale)
4. **Full Transcript Storage (Non-Dirtying):**
   - **Antigravity:** Write the full verbatim transcript to a user-facing `council_transcript.md` artifact and link it.
   - **Other Harnesses:** Keep the repo working tree clean by default; write a Markdown transcript file only to agent scratch/temp storage or a repo path when the user explicitly requests saving it.
5. Ask the user whether to begin executing the **Implement Now** list.
