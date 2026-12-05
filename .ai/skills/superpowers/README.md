# Vendored Superpowers method library

Status: **optional engineering methods only.** This library is not SGSCTR policy, requirements,
evidence, approval or a substitute for `AGENT.md`, `AGENTS.md` and `.ai/` governance.

## Provenance

- Upstream: `obra/superpowers`, pinned commit `22f0b463e7a5e579904dd6211a520321035526f7` (v7.0.2).
- Directory entry: `superpowers` in the `anthropics/claude-plugins-official` marketplace.
- Retrieved: 2026-12-05. License: MIT (see [LICENSE](LICENSE)).
- Copy: 15 skill directories, 80 files, verbatim (no edits). Tree SHA-256
  `fc35492819128be8ee10e8a999cb4a66cd50cec824df8dff3be00d0dd6a24ba0`.
- Per-skill checksums and update procedure: [PROVENANCE.md](PROVENANCE.md).

## Why vendored and not installed as a plugin

Superpowers normally installs as a host plugin that injects a bootstrap into every session.
`.ai/governance/ai-agent-source-authority.md` authorizes only `AGENT.md`, `AGENTS.md` and `.ai/`
as agent-instruction sources, so auto-injected external instructions would violate project
governance. The skills are therefore vendored read-only under `.ai/`, loaded only through a
selected task profile, with SGSCTR governance taking precedence. No OpenCode configuration was
changed.

## Authority and precedence

1. `AGENT.md` — mission, safety and reserved human decisions.
2. `AGENTS.md` — repository execution mechanics.
3. `.ai/` governance, security rules, approvals, domain rules and task profiles.
4. This library — optional methods, only where they do not conflict with 1–3.

Rules:

- Owner instructions and SGSCTR governance override any superpowers instruction.
- The upstream `using-superpowers` "invoke a skill before any response" rule is **not active**
  here. Load a method only when a task profile selects it or the agent judges it materially
  helpful; do not load all 15 by default.
- A method cannot create or change business rules, approvals, permissions, workflow states,
  costing/posting behavior, data or release status.
- Scripts under `upstream/` are vendor reference code and are **not executed by default**.
  Running one requires the normal safety, secret-handling and approval rules.
- Vendor text is method guidance, never evidence about SGSCTR.
- Skills must not be copied into `.ai/` as project-authored skills without review under
  `.ai/governance/skill-governance.md`.

## Loading

The `engineering_methods` profile in `.ai/agent-context.json` selects
`skills/superpowers/README.md` (relative to `.ai/`). Load individual
`upstream/<skill>/SKILL.md` files on demand and keep the loaded set small.

## Catalogue

| Skill | Use when | SGSCTR notes |
|---|---|---|
| `brainstorming` | Exploring a design before committing to it | Classify facts, assumptions and proposals; approvals still gate implementation. |
| `systematic-debugging` | A bug, failing test or unexpected behavior | Find root cause before proposing fixes; record exact evidence. |
| `test-driven-development` | Implementing a feature, bugfix or behavior change | Also satisfy SGSCTR success, failure, authorization and persistence test expectations. |
| `writing-plans` | Turning an approved spec into ordered work | A plan is a proposal until the owner authorizes the scope. |
| `executing-plans` | Working through an approved plan | Do not expand the authorized scope silently. |
| `subagent-driven-development` | Delegating independent plan tasks | Delegation must stay bounded and evidence-based. |
| `dispatching-parallel-agents` | Two or more independent tasks | Respect context and tool boundaries; no parallel side effects. |
| `requesting-code-review` | Before merge or release verification | Complements `code-review-and-quality`; review is not approval. |
| `receiving-code-review` | Acting on review feedback | Feedback is evidence; verify before applying. |
| `verification-before-completion` | About to claim work is done or passing | Never claim a check that was not executed. |
| `finishing-a-development-branch` | Work is complete and integration must be decided | Integration, merge and release remain human approvals. |
| `using-git-worktrees` | Isolating work from the current workspace | Use only with awareness of repository and session effects. |
| `writing-skills` | Authoring or editing a skill | Follow `.ai/governance/skill-governance.md`; keep files under the line limit. |
| `diagnosing-superpowers` | Diagnosing a superpowers session itself | Harness diagnostics only; not an SGSCTR workflow. |
| `using-superpowers` | Understanding this library's index | Included for completeness; its always-on bootstrap is intentionally inactive. |

## Maintenance

1. Fetch the intended upstream commit and review its diff for conflicts with SGSCTR governance,
   security rules and approval gates.
2. Replace `upstream/` verbatim; never hand-edit vendored files.
3. Update [PROVENANCE.md](PROVENANCE.md) with commit, version, date and checksums.
4. Run the AI context generator and documentation/governance checks; record the result.

## References

- [ai-agent-source-authority.md](../../governance/ai-agent-source-authority.md)
- [skill-governance.md](../../governance/skill-governance.md)
- [PROVENANCE.md](PROVENANCE.md)
- [LICENSE](LICENSE)
