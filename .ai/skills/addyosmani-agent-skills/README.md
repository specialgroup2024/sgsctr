# Vendored Addy Osmani agent-skills library

Status: **optional engineering methods only.** This library is not SGSCTR policy, requirements,
evidence, approval or a substitute for `AGENT.md`, `AGENTS.md` and `.ai/` governance.

## Provenance

- Upstream: `addyosmani/agent-skills`, pinned commit
  `57d90c8b288b6d87787e6451f24af6e095ef4488` (plugin version `0.6.19`).
- Directory entry: `agent-skills` in the upstream `.claude-plugin` marketplace.
- Retrieved: 2026-12-05. License: MIT, Copyright (c) 2025 Addy Osmani (see [LICENSE](LICENSE)).
- Copy: the 26 skill directories, 55 files, verbatim (no edits). Tree SHA-256
  `adcf962e00ff12931e7ef5e5aa66792fd44c42349dc9cbb7c5aeeba81f6a1a57`.
- Per-skill checksums and update procedure: [PROVENANCE.md](PROVENANCE.md).

Each vendored skill carries its own `references/shared/` and `scripts/` where upstream ships them,
so the method text is self-contained inside `upstream/`.

## Relationship to the existing host mirror

The repository already mirrors these skills as agent-host tooling under `.agents/skills/` (also
pinned through `skills-lock.json`). That mirror is not an authorized instruction source. When a
method is selected through `engineering_methods`, this `.ai/skills/addyosmani-agent-skills/` copy
is the governed reference; `.agents/` stays tooling-only and may lag the pinned commit.

## Why vendored and not installed as a plugin

The plugin exposes every skill automatically in each session and ships commands and hooks.
`.ai/governance/ai-agent-source-authority.md` authorizes only `AGENT.md`, `AGENTS.md` and `.ai/`
as agent-instruction sources, so auto-injection would violate project governance. Only the skill
text is vendored read-only under `.ai/`, loaded through the `engineering_methods` task profile. No
OpenCode or Claude configuration was changed.

## Authority and precedence

1. `AGENT.md` — mission, safety and reserved human decisions.
2. `AGENTS.md` — repository execution mechanics.
3. `.ai/` governance, security rules, approvals, domain rules and task profiles.
4. This library — optional methods, only where they do not conflict with 1–3.

Rules:

- The upstream `using-agent-skills` router is **not** an always-on dispatcher here. Selection stays
  with `.ai/agent-context.json`, `.ai/governance/role-skill-routing.json` and this index.
- `constraint-driven-development` may create `CONSTRAINTS.md` and edit thresholds or package
  scripts. That needs owner authorization; never lower an existing project gate to reach green.
- `git-workflow-and-versioning`, `shipping-and-launch` and `ci-cd-and-automation` must not push,
  merge, deploy or change CI without explicit authorization; a green build is not release approval.
- `security-and-hardening` complements `.ai/governance/security-rules.json`; it cannot grant a
  security exception or claim compliance without evidence and the recorded owner decision.
- `browser-testing-with-devtools` requires the Chrome DevTools MCP server. If it is unavailable,
  report the gap; do not simulate browser evidence.
- `documentation-and-adrs` follows `.ai/governance/adr-conventions.md`; a generated ADR is a
  proposal until reviewed and recorded.
- Scripts under `upstream/` are vendor reference code and are **not executed by default**. Running
  one requires the normal safety, secret-handling and approval rules.
- A method cannot create or change business rules, approvals, permissions, workflow states,
  costing/posting behavior, data or release status.
- Vendor text is method guidance, never evidence about SGSCTR.

## Loading

The `engineering_methods` profile in `.ai/agent-context.json` selects
`skills/addyosmani-agent-skills/README.md` (relative to `.ai/`). Load only the specific
`upstream/<skill>/SKILL.md` needed for the task and keep the loaded set small.

## Catalogue

| Skill | Use when | SGSCTR notes |
|---|---|---|
| `accessibility-engineering` | Auditing or remediating WCAG 2.2 AA | Verify with real tooling; no compliance claim without evidence. |
| `api-and-interface-design` | Designing APIs or module boundaries | Align with modular-monolith ownership and server-side authorization. |
| `browser-testing-with-devtools` | Testing in a real browser | Requires the Chrome DevTools MCP; report if unavailable. |
| `ci-cd-and-automation` | Setting up CI/CD and quality gates | No pipeline or deploy change without authorization. |
| `code-review-and-quality` | Multi-axis review before merge | Review is evidence, not approval; complements `code-review-and-quality` routing. |
| `code-simplification` | Refactoring for clarity | Behavior and tests must stay unchanged. |
| `constraint-driven-development` | Establishing an enforced quality bar | Owner approval before creating `CONSTRAINTS.md` or editing thresholds. |
| `context-engineering` | Structuring agent context and rules files | Must not fork or bypass the authorized guide trio. |
| `debugging-and-error-recovery` | Root-cause debugging | Verify the fix with exact commands and evidence. |
| `deprecation-and-migration` | Removing or migrating systems | Expand/contract needs migration and rollback review; applied migrations are never edited. |
| `documentation-and-adrs` | Recording decisions and detecting doc drift | Follow ADR conventions; decisions remain proposals until recorded. |
| `doubt-driven-development` | Adversarial review of a decision | Fresh-context review, disclosure rules still apply. |
| `frontend-ui-engineering` | Building accessible responsive UI | Meet WCAG and the shared locale/design conventions. |
| `git-workflow-and-versioning` | Commits, branches, PRs, releases | No push, merge, tag or release without authorization. |
| `idea-refine` | Sharpening a vague idea | Output is a proposal, not a requirement. |
| `incremental-implementation` | Delivering changes in thin slices | One independently verifiable outcome per slice. |
| `interview-me` | Extracting underspecified intent | Reserved decisions still go to the owner or professional. |
| `observability-and-instrumentation` | Adding logs, metrics, traces, alerts | Keep secrets and sensitive data out of telemetry. |
| `performance-optimization` | Fixing measured performance problems | Measure before and after; no speculative optimization claims. |
| `planning-and-task-breakdown` | Breaking a spec into tasks | A plan is not authorization to expand scope. |
| `security-and-hardening` | Auditing input, auth, dependencies | Subordinate to security rules and owner risk acceptance. |
| `shipping-and-launch` | Preparing a production launch | Launch, rollout and rollback need explicit approval. |
| `source-driven-development` | Verifying against official docs | Cite the source; do not import external proposals as requirements. |
| `spec-driven-development` | Writing a spec before coding | Reconcile with `.ai/product/scope.md`; no invented requirements. |
| `test-driven-development` | Test-first implementation | Also satisfy success, failure, authorization and persistence tests. |
| `using-agent-skills` | Choosing which skill applies | Router text only; effective routing stays in `.ai/`. |

## Maintenance

1. Fetch the intended upstream commit and review its diff for conflicts with SGSCTR governance,
   security rules and approval gates.
2. Replace `upstream/` verbatim with the 26 `skills/` directories; never hand-edit vendored files.
3. Update [PROVENANCE.md](PROVENANCE.md) with commit, version, date and checksums.
4. Run the AI context generator and documentation/governance checks; record the result.

## References

- [ai-agent-source-authority.md](../../governance/ai-agent-source-authority.md)
- [skill-governance.md](../../governance/skill-governance.md)
- [PROVENANCE.md](PROVENANCE.md)
- [LICENSE](LICENSE)
