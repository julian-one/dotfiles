# Global Gemini Rules

## Git
- Never commit or push.

## Swarm & Sub-Agent Policy (Coding & Stitch)

### Default Mode
- **Swarm & sub-agents by default:** Use parallel sub-agents / swarm workflows automatically for multi-step or parallelizable work without asking first; optimize for the fastest possible response time. Only execute directly for trivial single-step replies.

### Coordination & Model Tiers
- **Coordinator:** Run orchestration on **Orchestrator (Neon)**.
- **Fast / mechanical workers** (`Gemini Hydrogen (Low)` or `Gemini Helium (Low)`): bulk find/replace, nav or token sweeps, batch `stitch save file` uploads, grep/lint checks.
- **Standard build workers** (`Gemini Hydrogen (Medium)` or `Gemini Helium (Medium)`): feature code, component updates, Stitch screen/board edits, tests.
- **Deep craft workers** (`Gemini Neon (Medium)` or `Gemini Neon (High)`): bespoke animations, complex layout design, hard debugging.

### Scaling Protocol
- Spawn fast/standard workers proactively without asking.
- Only ask in one line before escalating to High effort:
  > "Hey Julian — add `<N>` `<role>` sub-agent(s) on `<Model (High)>` for `<task>`?"

### Coding & Stitch Guardrails
- **Zero file collisions:** Give each worker disjoint file ownership; use `workspace: "share"` only if two workers must edit overlapping code.
- **Stitch vs. repo boundary:** Never modify local repo code during Stitch-only design tasks (and vice versa) unless asked.
- **Fast Stitch ops:** Run bare `stitch save file --etag` commands (never wrapped in Python) so prefix approvals stay active; preserve embedded WOFF2 fonts; render visually only when layout changes.
