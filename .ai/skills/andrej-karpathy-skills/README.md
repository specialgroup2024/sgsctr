# Vendored Andrej Karpathy guidelines library

Status: **optional engineering methods only.** This library is not SGSCTR policy, requirements,
evidence, approval or a substitute for `AGENT.md`, `AGENTS.md` and `.ai/` governance.

## Provenance

- Upstream: `multica-ai/andrej-karpathy-skills`, pinned commit
  `2c606141936f1eeef17fa3043a72095b4765b9c2` (plugin version `1.0.0`).
- Directory entry: `andrej-karpathy-skills` in the `karpathy-skills` marketplace.
- Retrieved: 2026-12-05. License: MIT, as declared in the upstream `README.md` and
  `.claude-plugin/plugin.json`; upstream ships no standalone `LICENSE` file, so none is reproduced
  here (see [PROVENANCE.md](PROVENANCE.md)).
- Copy: 1 skill directory, 1 file, verbatim (no edits). Tree SHA-256
  `7bc92f195305306acd3978b564079941d1a3716b52707e64acd38e6470e09c46`.
- Per-skill checksum and update procedure: [PROVENANCE.md](PROVENANCE.md).

## Why vendored and not installed as a plugin

The plugin installs a bootstrap and exposes the guideline to every session.
`.ai/governance/ai-agent-source-authority.md` authorizes only `AGENT.md`, `AGENTS.md` and `.ai/`
as agent-instruction sources, so auto-injected external instructions would violate project
governance. The skill is therefore vendored read-only under `.ai/`, loaded only through the
`engineering_methods` task profile, with SGSCTR governance taking precedence. No OpenCode or
Claude configuration was changed.

## Authority and precedence

1. `AGENT.md` — mission, safety and reserved human decisions.
2. `AGENTS.md` — repository execution mechanics.
3. `.ai/` governance, security rules, approvals, domain rules and task profiles.
4. This library — optional methods, only where they do not conflict with 1–3.

Rules:

- Owner instructions and SGSCTR governance override any library instruction.
- "Simplicity First" must not remove required controls: server-side authorization, input
  validation, audit logging, money precision, tests and approval gates always stay.
- "Surgical Changes" still requires the change's own tests and does not authorize leaving a known
  security or correctness defect unaddressed; report it instead.
- "Goal-Driven Execution" must use verifiable repository checks, not invented success criteria.
- A method cannot create or change business rules, approvals, permissions, workflow states,
  costing/posting behavior, data or release status.
- Vendor text is method guidance, never evidence about SGSCTR.
- Do not copy this skill into `.ai/` as a project-authored skill without review under
  `.ai/governance/skill-governance.md`.

## Loading

The `engineering_methods` profile in `.ai/agent-context.json` selects
`skills/andrej-karpathy-skills/README.md` (relative to `.ai/`). Load the single `SKILL.md` on
demand and keep the loaded set small.

## Catalogue

| Skill | Use when | SGSCTR notes |
|---|---|---|
| `karpathy-guidelines` | Writing, reviewing or refactoring code | Complements but never overrides `AGENT.md`, security rules, tests or approval gates. |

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
