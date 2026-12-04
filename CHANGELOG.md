# Changelog

## 2.0.0 — 2026-12-04

Complete production overhaul based on a live self-upgrade audit by the Table of the Seven:

- **Anti-Groupthink Architecture:**
  - Enforced Blind Phase 1 audits (forbidding peer-post reads before locking Opening Statements) and required >= 1 cut/risk per opening.
  - Added Competing-Option Docket (`D#a` vs `D#b`) curation and banned pure `"+1"` / `"back"` debate replies.
  - Added Majority Stress-Test rule and automatic Groupthink Check (>80% agreement or >=6 identical ballots triggers a Rival Stress-Test).
  - Introduced Scarce `IMPLEMENT` Budget (`ceil(N/2)` for `N <= 5`, `ceil(N/3)` for `N >= 6`) plus mandatory `>= 1 PERISH` (`N >= 4`).
  - Made in-domain `VETO`s binding (require `UPHELD` or explicit `VETO_OVERRIDE` with documented risk) and moved worker termination strictly *after* resolution.
  - Added 1-retry + `6/7` quorum recovery and anti-deadlock rules.
- **Domain-Universal 7 Seats & Tension Matrix:**
  - Replaced Rust/UI-locked seats with `razor`, `invariant-guard`, `sentinel`, `advocate`, `scope-guard`, `pragmatist`, and `operator`, each paired with explicit natural rivals.
- **Cross-Agent Portability & Packaging:**
  - Added 3-Tier Execution Mode Router (Native Swarm/Teams -> Parallel Read-Only Subagents -> Single-Agent Isolated Passes).
  - Structured repository per `agentskills.io` (`skills/table-of-the-seven/`) with thin declarative manifests for Antigravity, Claude Code, OpenAI Codex, Cursor, OpenCode, and Gemini CLI, backed by `scripts/validate-repo.sh` and GitHub Actions CI.
  - Streamlined output UX to 1-line heartbeats, a scannable Decision Matrix with `Key Dissent`, and non-dirtying transcript handling.

## 1.0.0

- Initial Antigravity `swarm` skill prototype.
