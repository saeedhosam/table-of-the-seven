# Council Output & Transcript Template

Keep the final chat response scannable: lead with the **Decision Matrix** and **Decree**, and keep verbatim back-and-forth exchanges in the transcript artifact (Antigravity) or brief collapse/summary (other hosts).

---

## Chat Decree Format (All Harnesses)

```markdown
## Decree of the Seven — <Target / Scope>
*(Mode: <Tier 1 Swarm | Tier 2 Subagents | Tier 3 Single-Agent> · Quorum: <7/7 or 6/7>)*

### Decision Matrix

| ID | Proposal | Verdict | Tally (`I/Po/Pe/V`) | Key Dissent | Target |
|---|---|---|---|---|---|
| `D1` | <concise summary> | **IMPLEMENT** | `5 / 2 / 0 / 0` | `razor`: warns of extra indirection | `src/auth.rs:42` |
| `D2` | <concise summary> | **POSTPONE** | `2 / 4 / 1 / 0` | `pragmatist`: defer until v2 traffic | `docs/api.md` |
| `D3` | <concise summary> | **PERISH** | `0 / 1 / 6 / 1` | `scope-guard` (`VETO`): unrequested scope creep | — |

### Implement Now
- **`D1` — <Title>** (`<target files>`) — Owner pillar: `<seat>` — Next action: <concrete step>.

### Postpone
- **`D2` — <Title>** — Unlock condition: <concrete milestone or metric>.

### Perish from Existence
- **`D3` — <Title>** — Why it died: <concise reason>.

### Vetoes & Overrides
- **`<seat>` VETO on `D3`** (*Domain:* `<veto domain>`): "<1-sentence rationale>" -> **UPHELD** *(or **VETO_OVERRIDE**: <documented risk accepted by Head of the Table>)*.

---
Want me to begin executing the **Implement Now** list?
```

---

## Full Transcript Template (`council_transcript.md`)

Use this structure when writing an Antigravity `council_transcript.md` artifact (or when the user requests saving a transcript file):

```markdown
# The Table of the Seven — Council Transcript

**Target:** `<scope>`  
**Mode:** `<Tier 1 | Tier 2 | Tier 3>` · **Quorum:** `<7/7 | 6/7>`  
**Date:** `<YYYY-MM-DD>`

## 1. Phase 1 — Blind Opening Statements
- **`razor`:** ...
- **`invariant-guard`:** ...
- **`sentinel`:** ...
- **`advocate`:** ...
- **`scope-guard`:** ...
- **`pragmatist`:** ...
- **`operator`:** ...

## 2. Phase 2 — Consolidated Docket & Debate Highlights
### Docket (`D1..Dn`)
...

### Sharpest Clashes & Rebuttals
- **`<seat A>` vs `<seat B>` on `D#`:** "..." -> Rebuttal: "..."

## 3. Phase 3 — Roll-Call Vote & Veto Log
*(Include full 7-seat ballot matrix + pairwise agreement note + any Groupthink Rival Stress-Test triggered.)*

## 4. Phase 4 — Decree of the Seven
*(Copy the exact Decree sections above.)*
```
