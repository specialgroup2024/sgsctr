# Vendored Matt Pocock skills library

Status: **optional engineering methods only.** This library is not SGSCTR policy, requirements,
evidence, approval or a substitute for `AGENT.md`, `AGENTS.md` and `.ai/` governance.

## Provenance

- Upstream: `mattpocock/skills`, pinned commit `4536c43243015826ff5a107fa6379f3f2419ae6c`
  (plugin version `1.3.2`).
- Directory entry: `mattpocock-skills` in the `mattpocock` marketplace (Claude Code also lists it
  as `mattpocock-skills@claude-plugins-official`).
- Retrieved: 2026-12-05. License: MIT, Copyright (c) 2026 Matt Pocock (see [LICENSE](LICENSE)).
- Copy: the 27 promoted plugin skills only (20 engineering, 7 productivity), 79 files, verbatim
  (no edits). Tree SHA-256
  `3cb3170232db613269214a6cc375280bc155b45cd9df658d1bae6e94127a98e4`.
- Per-skill checksums and update procedure: [PROVENANCE.md](PROVENANCE.md).

Non-promoted upstream buckets (`misc/`, `in-progress/`, `deprecated/`) are intentionally not
vendored because the upstream plugin does not ship them.

## Why vendored and not installed as a plugin

The plugin installs an always-on bootstrap and auto-discovers every skill in each session.
`.ai/governance/ai-agent-source-authority.md` authorizes only `AGENT.md`, `AGENTS.md` and `.ai/`
as agent-instruction sources, so auto-injected external instructions would violate project
governance. The skills are therefore vendored read-only under `.ai/`, loaded only through the
`engineering_methods` task profile, with SGSCTR governance taking precedence. No OpenCode or
Claude configuration was changed.

## Authority and precedence

1. `AGENT.md` — mission, safety and reserved human decisions.
2. `AGENTS.md` — repository execution mechanics.
3. `.ai/` governance, security rules, approvals, domain rules and task profiles.
4. This library — optional methods, only where they do not conflict with 1–3.

Rules:

- Owner instructions and SGSCTR governance override any library instruction.
- Load a method only when a task profile selects it or the agent judges it materially helpful; do
  not load all 27 by default.
- A method cannot create or change business rules, approvals, permissions, workflow states,
  costing/posting behavior, data or release status.
- Skills that publish externally or configure tooling stay **non-operative** until authorized:
  `setup-matt-pocock-skills`, `to-spec`, `to-tickets`, `triage`, `wayfinder` and `pr` must not
  create issues, write tracker state, or change repository process without owner approval.
- `wizard` and scripts under `upstream/` are vendor reference code and are **not executed by
  default**. Running one requires the normal secret-handling, least-privilege and approval rules.
- `grill-with-docs` and `domain-modeling` may write ADRs or `GLOSSARY.md`; follow
  `.ai/governance/adr-conventions.md` and never invent legal, clinical or accounting facts.
- `research` informs evidence gathering; it does not convert external material into repository
  facts, professional advice or approval.
- Vendor text is method guidance, never evidence about SGSCTR.
- Skills must not be copied into `.ai/` as project-authored skills without review under
  `.ai/governance/skill-governance.md`.

## Loading

The `engineering_methods` profile in `.ai/agent-context.json` selects both
`skills/superpowers/README.md` and `skills/mattpocock-skills/README.md` (relative to `.ai/`). Load
individual `upstream/<bucket>/<skill>/SKILL.md` files on demand and keep the loaded set small.

## Catalogue

### Engineering

| Skill | Use when | SGSCTR notes |
|---|---|---|
| `ask-matt` | Choosing which method fits a situation | Router only; SGSCTR routing still comes from `.ai/governance/role-skill-routing.json`. |
| `diagnosing-bugs` | Hard bugs or performance regressions | Find root cause first; record exact command evidence. |
| `grill-with-docs` | Sharpening a plan or design while writing docs | ADR output follows repository ADR conventions; proposals stay proposals. |
| `triage` | Moving issues or external PRs through triage states | Tracker mutations are external side effects; require authorization. |
| `improve-codebase-architecture` | Finding module-deepening opportunities | Recommendations are proposals, not approved refactors. |
| `setup-matt-pocock-skills` | Configuring tracker, labels and docs layout | Do not run on SGSCTR without owner approval; it changes process. |
| `tdd` | Building features or fixing bugs test-first | Also satisfy SGSCTR success, failure, authorization and persistence tests. |
| `to-spec` | Turning conversation into a spec | Reconcile with `.ai/product/scope.md`; no invented requirements. |
| `to-tickets` | Breaking a plan into tracer-bullet tickets | Ticket creation is an external side effect; approval required. |
| `wayfinder` | Planning work larger than one agent session | Planning artifact only; does not authorize scope. |
| `implement` | Implementing from a spec or ticket set | Implement only authorized scope; unapproved behavior stays disabled. |
| `implement-spec` | Implementing `/to-spec` output | Same scope and approval constraints. |
| `prototype` | Throwaway prototype for a design question | Mark clearly as prototype; never present as production behavior. |
| `research` | Investigating a topic against primary sources | Distinguish facts, external evidence, assumptions and unknowns. |
| `domain-modeling` | Building or sharpening a domain model | Domain facts remain owner/professional-gated; no inferred business rules. |
| `codebase-design` | Designing module interfaces and seams | Align with the modular-monolith and ownership boundaries. |
| `code-review` | Reviewing changes since a fixed point | Review is evidence, not approval; complements `code-review-and-quality`. |
| `pr` | Writing a PR body | Do not open, merge or deploy without explicit authorization. |
| `retro` | Retrospective on a coding session | Record only evidence-backed lessons; no invented acceptance. |
| `wizard` | Interactive wizard for human-only steps | Never handle secrets outside the approved channel; scripts are not auto-run. |

### Productivity

| Skill | Use when | SGSCTR notes |
|---|---|---|
| `grill-me` | Sharpening a plan or design by interview | Answers may reveal unknowns; still classify facts vs assumptions. |
| `grilling` | Stress-testing thinking with relentless questions | Do not convert the interview into approval. |
| `handoff` | Compacting a conversation for another agent | Handoff is context, not authority; canonical sources still govern. |
| `teach` | Teaching a concept within the workspace | Explanations are not project evidence or professional advice. |
| `to-questionnaire` | Turning an unanswerable decision into questions | Route reserved decisions to the owner or qualified professional. |
| `wait-what` | Re-pitching a message that did not land | Communication aid only. |
| `writing-for-agents` | Writing skills or editing `AGENTS.md`/`CLAUDE.md` | `AGENTS.md` remains the authorized mechanics source; `CLAUDE.md` only bootstraps. |

## Maintenance

1. Fetch the intended upstream commit and review its diff for conflicts with SGSCTR governance,
   security rules and approval gates.
2. Replace `upstream/` verbatim with the promoted skill set from `.claude-plugin/plugin.json`;
   never hand-edit vendored files.
3. Update [PROVENANCE.md](PROVENANCE.md) with commit, version, date and checksums.
4. Run the AI context generator and documentation/governance checks; record the result.

## References

- [ai-agent-source-authority.md](../../governance/ai-agent-source-authority.md)
- [skill-governance.md](../../governance/skill-governance.md)
- [PROVENANCE.md](PROVENANCE.md)
- [LICENSE](LICENSE)
