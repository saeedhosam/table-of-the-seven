# Cross-Agent Runtime Adapters

Use the highest tier supported by your active coding agent. Never abort just because a host lacks a specific multi-agent primitive.

---

## Tier Capability Matrix

| Host Agent | Preferred Tier | Native Primitives | Transcript Destination |
|---|---|---|---|
| **Antigravity** | Tier 1 (`swarm`) | `swarm` (`title`, `add` with `workspace="inherit"`, `kill`), `post_message`, `read_board`, `swarm_wait` | User-facing `council_transcript.md` artifact |
| **Claude Code** *(Agent Teams on)* | Tier 1 (Teams) | `TeamCreate`, `Agent` (read-only), `SendMessage`, team cleanup | Chat Decree + optional user-requested file |
| **Claude Code** *(Standard)* | Tier 2 (Subagents) | 7 parallel `Agent` calls across 3 isolated waves | Chat Decree + optional user-requested file |
| **OpenAI Codex** | Tier 2 (Subagents) | Parallel read-only subagent delegation across 3 waves | Chat Decree + optional user-requested file |
| **OpenCode** | Tier 2 (Subagents) | Parallel read-only `task` / subagent invocations across 3 waves | Chat Decree + optional user-requested file |
| **Cursor / Gemini CLI / Windsurf** | Tier 2 -> Tier 3 | Parallel read-only subagents if available; else Tier 3 | Chat Decree + optional user-requested file |

---

## Tier 1 — Native Shared-Board Swarm / Agent Teams

### Antigravity (`swarm`)
1. Call `swarm(action="title", title="The Table of the Seven: <short topic>")`.
2. Spawn all 7 seats (`razor`, `invariant-guard`, `sentinel`, `advocate`, `scope-guard`, `pragmatist`, `operator`) in parallel with `swarm(action="add", name=<seat_id>, workspace="inherit", brief=...)`. Instruct each seat to end its message with `@coordinator` when done.
3. End your turn to let workers post Opening Statements, or use `swarm_wait(since=<head>, mentions_only=false)`.
   - **Anti-Deadlock Rule:** Always check `read_board(status=true)` before calling `swarm_wait`. **Never** call `swarm_wait` once all 7 seats have already posted for the current phase.
   - If 1 seat stalls after a ping, proceed cleanly at **`6/7` quorum**.
4. Post `@all` with the consolidated docket (`D1..Dn`) to open Debate Round 1 (and Round 2 only if a sharp high-stakes clash remains).
5. Post `@all` calling the **Sealed Roll-Call Vote** (forbidding reading peer ballots before casting; enforcing budget caps and `>=1 PERISH`).
6. Resolve all `VETO`s and ties **first**, *then* dismiss all 7 workers via `swarm(action="kill", name=...)`.

### Claude Code (Agent Teams)
1. Create a team via `TeamCreate`, spawn 7 read-only teammates with distinct seat briefs, and enforce the Blind Phase 1 rule in their initial prompts.
2. Relay the consolidated docket (`D1..Dn`) via `SendMessage`, run 1–2 debate exchanges, collect ballots, resolve vetoes, then shut down teammates.

---

## Tier 2 — Parallel Read-Only Subagents (True Blind Isolation)

This tier works identically in **Claude Code (`Agent`)**, **OpenAI Codex**, **OpenCode (`task`)**, **Antigravity (`invoke_subagent`)**, and **Cursor / Gemini CLI** subagents:

1. **Wave 1 — Blind Opening (7 parallel subagent calls):**
   - Launch all 7 seats concurrently with read-only instructions and their seat dossier. Because subagents have isolated contexts, true blindness is guaranteed mechanically.
   - If any subagent fails or times out, retry once; proceed at `6/7` quorum if needed.
2. **Wave 2 — Curated Debate (7 parallel subagent calls):**
   - Synthesize Wave 1 into `D1..Dn` (preserving competing `a/b` options and noting which item has the highest Wave 1 backing).
   - Send every seat the **anonymized or attributed Opening Summaries + `D1..Dn`**, instructing it to challenge at least 1 peer proposal (no `"+1"` agreement) and stress-test the majority favorite.
   - Optional Wave 2b only for the 2–3 seats locked in an unresolved clash.
3. **Wave 3 — Sealed Ballots (7 parallel subagent calls):**
   - Send every seat the final `D1..Dn` + Debate Summary + strict Scarce Budget rules (`IMPLEMENT <= ceil(N/2)` if `N<=5` else `ceil(N/3)`; `>= 1 PERISH` if `N>=4`; max 1 in-domain `VETO`).
   - Collect all 7 ballots, validate budget compliance (1 retry if a seat overspends), run the **Groupthink Check** (>80% agreement or >=6 identical ballots triggers a 1-turn Rival Stress-Test), then issue the Decree.

---

## Tier 3 — Single-Agent Isolated-Pass Fallback

When the host has neither `swarm` nor subagents:
1. Explicitly prefix the response with: **`[Mode: Single-Agent Isolated Passes — no multi-agent tool available]`**.
2. Inspect the target codebase/artifact once to gather exact `path:line` evidence.
3. Run **Pass 1 (7 Independent Pillar Audits)** sequentially, strictly writing each seat's `P1..Pk` purely from its own mandate and forcing >=1 cut/risk per seat without cross-referencing earlier seats.
4. Curate `D1..Dn`, then run **Pass 2 (Forced Rival Clashes)** pairing each natural rival pair (`razor` vs `invariant-guard`, `sentinel` vs `pragmatist`, `advocate` vs `scope-guard`, `operator` vs `pragmatist`/`razor`) in explicit point-counterpoint.
5. Run **Pass 3 (Budgeted Ballots)** enforcing the exact `IMPLEMENT` cap and `>=1 PERISH` quota per seat before issuing the Decree.

---

## Portable Transcript Storage Rules

- **Antigravity:** Save the full verbatim log (Openings, Debate, Ballot Table, Vetoes, Decree) as a user-facing `council_transcript.md` artifact and link it.
- **Claude Code / Codex / OpenCode / Cursor / Gemini CLI:** Do **not** create untracked `.md` files inside the user's git repository unless they explicitly ask to save the transcript. Stream the Decision Matrix Decree + Vetoes + concise clash highlights directly in chat (or write to agent scratch/temp dir if supported).
