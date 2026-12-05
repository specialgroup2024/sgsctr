# Repository policy gaps and safe handling

This record distinguishes defects that can be fixed technically from choices that require the repository owner or a qualified reviewer. It is not an approval record.

## Root legal and security scaffolding

- `LICENSE` is absent. Do not select MIT, Apache-2.0, GPL, proprietary terms or another licence on the owner's behalf. A licence changes rights and obligations; create the file only after the owner confirms the intended rights holder, grant and distribution model with appropriate advice.
- `SECURITY.md` is absent. Do not invent a security contact, response-time commitment, disclosure policy, safe-harbour statement or incident-handling authority. The owner must designate a monitored reporting channel and approve the disclosure/response policy before publishing one.
- Until those decisions exist, do not describe the repository as open-source licensed or publish a fabricated vulnerability-reporting contact. This is a documented owner decision gap, not a CI failure.

## Root historical filenames

- `Before writing code.md` and `Before writing code_2.md` are retained as historical navigation/reference material.
- They are not canonical agent policy; root `AGENT.md`, `AGENTS.md` and `.ai/` remain authoritative.
- Do not rename, delete or move them as a cosmetic cleanup. First inspect inbound links and preserve compatibility if the owner later authorizes archival relocation.

## Markdown link checker

- The checker supports documented repository-relative Markdown link forms and local heading fragments; it is not a complete CommonMark/GFM parser.
- No reproducible false-positive example was established in the current audit. Do not weaken or rewrite the checker based on an unverified claim.
- When a real false positive is found, add a minimal fixture reproducing it, state the Markdown syntax involved, and correct parser behavior without suppressing genuine broken-link failures.

## Approval-state machine readability

- The Markdown approval register already uses structured tables and a defined status vocabulary; it remains the authoritative human-readable record.
- It is not yet a formally versioned machine-readable approval contract. Do not introduce a second status store or infer approval from application test records.
- A future schema/API projection must preserve authority, scope, evidence, conditions, approver role/identity verification and the distinction between owner, professional, security and release gates. It requires technical/security review and owner authorization before becoming authoritative.

## Documentation-check scope for agent-host tooling (2026-12-02)

- Commit `7883222` added a vendored agent-skill corpus (48 tracked Markdown files under `.agents/`, mirrored into other host folders). It is not SGSCTR documentation and is not an authorized agent instruction source.
- The corpus caused the documentation-integrity workflow to fail: 34 tracked files exceeded the 200-line limit and four `references/shared/*.md` anchors did not resolve. A local untracked `.opencode/` mirror and the gitignored `nuget-seed/` cache also polluted local runs.
- Owner direction on Q67: scope the line-limit and local-link checks to maintained project documentation. The checks now skip top-level dot-directories other than `.ai/` and `.github/`, plus `skills/` and `data/`; the line limit also skips `nuget-seed/`.
- This is a scope correction, not a weakening of project documentation checks: regression tests require a long or broken `.ai/` document to still fail. The generated index continues to record every tracked Markdown file.
- No skill file was edited, deleted or re-tracked. The corpus remains available to host tooling.

## Vendored Superpowers method library (2026-12-05)

- The owner requested the `superpowers` plugin from `anthropics/claude-plugins-official`. Its OpenCode/Claude install path injects an always-on bootstrap into every session, which conflicts with `ai-agent-source-authority.md` (only `AGENT.md`, `AGENTS.md` and `.ai/` may instruct the agent).
- Decision: vendor the upstream `obra/superpowers` v7.0.2 tree verbatim under `.ai/skills/superpowers/upstream/` (MIT, provenance and checksums recorded) and load it only through the `engineering_methods` profile. Do not install the plugin and do not change global OpenCode configuration.
- A method cannot create business rules, approvals, permissions, data or release status; SGSCTR governance always wins.
- The verbatim `upstream/` subtree is excluded from the authored-document line and link checks as vendored reference content. This is path-specific, not a general relaxing: the library index, provenance file and every other `.ai/` document remain checked, and regression tests assert both directions.

## Vendored Matt Pocock skills library (2026-12-05)

- The owner requested `https://github.com/mattpocock/skills.git` (plugin `mattpocock-skills` v1.3.2). Its host install auto-discovers every skill in each session, which conflicts with `ai-agent-source-authority.md`.
- Decision: vendor only the 27 skills the upstream plugin actually ships (per `.claude-plugin/plugin.json`), verbatim under `.ai/skills/mattpocock-skills/upstream/`, with MIT license, provenance and per-skill checksums. The non-promoted `misc/`, `in-progress/` and `deprecated/` buckets are not vendored.
- The library is selected by the same `engineering_methods` profile as `superpowers`; no OpenCode or Claude configuration was changed and no always-on injection exists.
- Track-writing and tracker-configuring skills (`setup-matt-pocock-skills`, `to-spec`, `to-tickets`, `triage`, `wayfinder`, `pr`) remain non-operative until the owner authorizes the external side effect.
- The `upstream/` exclusion in the line-limit and link checkers is generalized to any `.ai/skills/*/upstream/`; the library index, provenance file and every other `.ai/` document remain checked, with regression tests for both directions.

## Vendored Ponytail method library (2026-12-05)

- The owner requested `https://github.com/DietrichGebert/ponytail.git` (plugin `ponytail` v5.3.3). The plugin installs `pre_llm_call` / `pre_gateway_dispatch` hooks, slash commands, a session-persistent mode with level state, and optional telemetry (local CSV plus webhook). Those surfaces would inject behavior and write state outside the repository, conflicting with `ai-agent-source-authority.md` and the no-external-side-effect rule.
- Decision: vendor only the six `skills/ponytail*` directories verbatim under `.ai/skills/ponytail/upstream/` with MIT licence, provenance and checksums. Hooks, commands, per-host mirrors, telemetry, scripts, benchmarks and docs are not vendored.
- The library is selected by the same `engineering_methods` profile. "Ponytail mode", level switching, flag files and session persistence are explicitly inactive; the text is a method only.
- "Smallest complete change" is subordinate to server-side authorization, input validation, security controls, audit logging, money precision, required error handling, tests and approval gates.
- `ponytail-gain` is an upstream benchmark scoreboard, recorded as vendor marketing and not as SGSCTR evidence or measurement.

## Vendored Addy Osmani agent-skills library (2026-12-05)

- The owner requested `https://github.com/addyosmani/agent-skills.git` (plugin `agent-skills` v0.6.19). The plugin auto-exposes 26 skills and ships commands and hooks, which conflicts with `ai-agent-source-authority.md`.
- Decision: vendor the 26 `skills/` directories verbatim under `.ai/skills/addyosmani-agent-skills/upstream/` (55 files, MIT, provenance and checksums). Each skill keeps its own `references/shared/` and `scripts/` copies. Commands, hooks, personas (`agents/`), per-host mirrors, root `references/`, `scripts/` validators, `evals/` and docs are not vendored.
- The repository already mirrors these skills as host tooling under `.agents/skills/` pinned at `e997ac5`; that mirror is not an authorized instruction source and was not re-synced. The `.ai` copy is the governed method reference.
- The upstream `using-agent-skills` router is not an always-on dispatcher; task-profile selection stays in `.ai/agent-context.json` and `role-skill-routing.json`.
- `constraint-driven-development` needs owner approval before creating `CONSTRAINTS.md` or editing quality thresholds; `git-workflow-and-versioning`, `shipping-and-launch` and `ci-cd-and-automation` must not push, merge, deploy or change CI without authorization; vendored scripts are not executed by default.

## Vendored Graphify library (2026-12-05)

- The owner requested `https://github.com/Graphify-Labs/graphify.git` (plugin `graphify` v0.9.126, pinned at `32836e2` on the `v8` default branch). The plugin is not prose only: it registers `PreToolUse` (`Bash|Grep`, `Read|Glob`) and `SessionStart` hooks, declares a `uvx --from graphifyy[sql,mcp]==0.9.126 graphify-mcp` server, and writes `graphify-out/` into the scanned working tree. That conflicts with `ai-agent-source-authority.md` and the no-unreviewed-external-side-effect rule.
- Decision: vendor only `skills/graphify/` (9 files, verbatim) with `LICENSE`, `LICENSE-MIT` and `NOTICE`. Hooks, MCP manifest, the Python package, per-host mirrors, tools, tests and docs are not vendored. No package was installed and no OpenCode or Claude configuration was changed.
- The skill's routing override (treat any codebase question as a graphify query first when a graph exists) is explicitly inactive; task routing stays in `.ai/agent-context.json` and `role-skill-routing.json`.
- Recorded that `graphify add <url>`, multi-repo cloning, `--neo4j-push`/`--falkordb-push` and the optional Gemini keys are external effects requiring authorization, and that `graphify-out/` artifacts must not be committed as project evidence.
- Upstream carries a `v1.0.0` tag on `main`/`v1`/`v2`, but the plugin manifest lives on `v8` at 0.9.126; the pin follows the manifest branch rather than the newest tag.

## Vendored Understand Anything library (2026-12-05)

- The owner requested `https://github.com/Egonex-AI/Understand-Anything.git` (plugin `understand-anything` v2.9.8, commit `b232f35` on `main`, 19 commits after tag `v2.9.8`). Its `install.sh` symlinks skills into `~/.agents/skills` and clones into `~/.understand-anything-plugin`, `hooks/hooks.json` runs `PostToolUse`/`SessionStart` Node scripts, and the skills require `pnpm install`/build and write `.ua/` into the scanned project.
- Decision: vendor only `understand-anything-plugin/skills/` (9 skills, 70 files including their bundled reference and helper files) plus `LICENSE`. Hooks, installer, personas, packages, build manifests, per-host plugin manifests and docs are not vendored. No installer ran, no package was installed or built, and no OpenCode or Claude configuration was changed.
- `--auto-update`, `$UA_DIR/config.json` and the stale-graph hooks are explicitly inactive; generated `.ua/`/`.understand-anything/` artifacts must not be committed as evidence.
- `understand-figma` makes outbound `api.figma.com` calls with `FIGMA_TOKEN`; `understand-dashboard` starts a local server that prints an access token. Both need authorization and token hygiene (never log or commit the token).
- `understand-knowledge` reads `CLAUDE.md`/`AGENTS.md` as input schema only; it must not rewrite or fork this repository's `AGENT.md`, `AGENTS.md` or `.ai/` guides. `.understandignore` generation is a configuration change needing review.
- The plugin manifest version lags the commit; the pin records the tag distance so a later update does not assume the tag equals the commit.

## Vendored claude-mem library (2026-12-05)

- The owner requested `https://github.com/thedotmack/claude-mem.git` (plugin `claude-mem` v17.2.4, commit `b188729`, 1 commit after tag `v17.2.4`). It is a persistent-memory service: `hooks.json` starts a Bun `worker-service.cjs` on six lifecycle events, `.mcp.json` starts an `mcp-search` server, observations live in a local SQLite/Chroma store under `~/.claude-mem`, and `cloud-sync` uploads observation narratives and full prompt text to `cmem.ai`.
- Decision: vendor only `plugin/skills/` (30 skills, 96 files, verbatim) plus `LICENSE` and `NOTICE`. Hooks, MCP configuration, scripts, worker runtime, per-host manifests and the repository runtime are not vendored. No installer ran, no package was installed, no host configuration changed, and no memory database exists.
- Recorded as inactive and unauthorized: observation capture, the worker service, `mcp-search`, `cloud-sync` (including the `~/.claude-mem/settings.json` token), `backup-setup`, and `mode-creator`.
- Recorded the privacy boundary: `agent-cost-report` reads `~/.claude/projects/**/*.jsonl` and can spend with `OPENROUTER_API_KEY`; `screenpipe` reads recorded desktop screen/audio history; `wowerpoint` runs `uv tool install notebooklm-py` and uploads the source document to Google NotebookLM. Each needs explicit owner authorization.
- Recorded that `release`, `build-and-release`, `version-bump` and `childhood` are upstream-maintainer workflows that never apply to SGSCTR, and that `babysit`, `oh-my-issues` and `standup` must not mutate GitHub issues, PRs or branches without authorization.
