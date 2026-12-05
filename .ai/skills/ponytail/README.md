# Vendored Ponytail method library

Status: **optional engineering methods only.** This library is not SGSCTR policy, requirements,
evidence, approval or a substitute for `AGENT.md`, `AGENTS.md` and `.ai/` governance.

## Provenance

- Upstream: `DietrichGebert/ponytail`, pinned commit
  `ebd8654c2c627f721eb8f9c0d1bd4090a29f9e10` (plugin version `5.3.3`, 4 commits after tag
  `v5.3.3`).
- Directory entry: `ponytail` (MIT, Copyright (c) 2026 DietrichGebert; see [LICENSE](LICENSE)).
- Retrieved: 2026-12-05.
- Copy: the 6 plugin skills only, 6 files, verbatim (no edits). Tree SHA-256
  `c0fbfe91ce56307b31265d4550c7dce546afdf5697ef771337165c213c44baf5`.
- Per-skill checksums and update procedure: [PROVENANCE.md](PROVENANCE.md).

## Why vendored and not installed as a plugin

Ponytail normally installs as an always-on plugin: `pre_llm_call` / `pre_gateway_dispatch` hooks,
slash commands, a persistent mode with level state, and optional telemetry (a local CSV and an
optional webhook). Those surfaces change agent behavior and write state outside the repository.
`.ai/governance/ai-agent-source-authority.md` authorizes only `AGENT.md`, `AGENTS.md` and `.ai/`
as agent-instruction sources, so auto-injection would violate project governance. Only the skill
text is vendored read-only under `.ai/`, loaded through the `engineering_methods` task profile.
No OpenCode or Claude configuration was changed, no hook is installed, and no telemetry runs.

## Authority and precedence

1. `AGENT.md` — mission, safety and reserved human decisions.
2. `AGENTS.md` — repository execution mechanics.
3. `.ai/` governance, security rules, approvals, domain rules and task profiles.
4. This library — optional methods, only where they do not conflict with 1–3.

Rules:

- Do **not** activate "ponytail mode", levels, flag files or session-persistent behavior. Load the
  text as a method for the task at hand and return to normal governance afterward.
- Hooks, commands and telemetry are not vendored and must not be installed or recreated.
- "The smallest complete change" never removes required server-side authorization, input
  validation, security controls, audit logging, money precision, required error handling, tests or
  approval gates. Safety and correctness beat brevity.
- `ponytail-gain` reproduces an upstream benchmark scoreboard; it is vendor marketing, not SGSCTR
  evidence and not a claim about this repository.
- `ponytail-debt` is a read-only scan. Do not introduce its `shortcut:` convention as SGSCTR
  policy, and do not delete pre-existing code because a marker exists.
- `ponytail-audit` and `ponytail-review` produce reports; a report is evidence, not approval.
- A method cannot create or change business rules, approvals, permissions, workflow states,
  costing/posting behavior, data or release status.
- Vendor text is method guidance, never evidence about SGSCTR.
- Do not copy this skill into `.ai/` as a project-authored skill without review under
  `.ai/governance/skill-governance.md`.

## Loading

The `engineering_methods` profile in `.ai/agent-context.json` selects
`skills/ponytail/README.md` (relative to `.ai/`). Load only the specific
`upstream/<skill>/SKILL.md` needed for the task and keep the loaded set small.

## Catalogue

| Skill | Use when | SGSCTR notes |
|---|---|---|
| `ponytail` | Coding tasks where scope or over-engineering is a risk | Method only; do not activate persistent mode or levels. |
| `ponytail-review` | Reviewing a change, branch or PR | Report is evidence, not approval; keep security and authorization checks. |
| `ponytail-audit` | Auditing a repo or module for bugs, risk and bloat | Read-only report; findings still need verification and owner decisions. |
| `ponytail-debt` | Listing deliberate deferrals marked with `shortcut:` | Read-only scan; do not make the marker SGSCTR policy. |
| `ponytail-gain` | Viewing the upstream savings scoreboard | Vendor benchmark only; never cite as SGSCTR measurement. |
| `ponytail-help` | Understanding Ponytail levels and commands | Reference only; its levels and slash commands are not active here. |

## Maintenance

1. Fetch the intended upstream commit and review its diff for conflicts with SGSCTR governance,
   security rules and approval gates.
2. Replace `upstream/` verbatim with the six skill directories; never hand-edit vendored files and
   never add hooks, commands or telemetry.
3. Update [PROVENANCE.md](PROVENANCE.md) with commit, version, date and checksums.
4. Run the AI context generator and documentation/governance checks; record the result.

## References

- [ai-agent-source-authority.md](../../governance/ai-agent-source-authority.md)
- [skill-governance.md](../../governance/skill-governance.md)
- [PROVENANCE.md](PROVENANCE.md)
- [LICENSE](LICENSE)
