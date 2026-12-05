# Vendored claude-mem library

Status: **optional tool reference only.** This library is not SGSCTR policy, requirements,
evidence, approval or a substitute for `AGENT.md`, `AGENTS.md` and `.ai/` governance.

## Provenance

- Upstream: `thedotmack/claude-mem`, pinned commit
  `b1887292f0eb8026d74f7c23f32c1ca879291e70` on `main` (1 commit after tag `v17.2.4`;
  plugin version `17.2.4`).
- Directory entry: `claude-mem` plugin, source `./plugin` (`.claude-plugin/marketplace.json`).
- Retrieved: 2026-12-05. License: Apache-2.0, Copyright 2026 Alex Newman; `NOTICE` retained
  ([LICENSE](LICENSE), [NOTICE](NOTICE)).
- Copy: the 30 plugin skills, 96 files, verbatim (no edits). Tree SHA-256
  `ccbd856ab4441041ec4c0d286bbb3d0b7a065a3f6e0d5fccc0b06fd0ab818a31`.
- Per-skill checksums and update procedure: [PROVENANCE.md](PROVENANCE.md).

## Why vendored and not installed as a plugin

claude-mem is a persistent-memory service, not a prose method library:

- `hooks.json` starts a Bun `worker-service.cjs` on `SessionStart` and runs its hooks on
  `UserPromptSubmit`, `PostToolUse`, `PostCompaction`, `Stop` and `SessionEnd`.
- `.mcp.json` starts an `mcp-search` MCP server from the plugin's `scripts/mcp-server.cjs`.
- It stores observations in a local SQLite/Chroma store under `~/.claude-mem`, and
  `cloud-sync` uploads observation narratives and full prompt text to `cmem.ai`.
- The upstream install path runs `npx claude-mem install`, and several skills assume the worker's
  local API on `127.0.0.1`.

`.ai/governance/ai-agent-source-authority.md` authorizes only `AGENT.md`, `AGENTS.md` and `.ai/` as
agent-instruction sources and forbids unreviewed external side effects. Only the skill text is
vendored read-only under `.ai/`, selected through the `engineering_methods` task profile. No
OpenCode or Claude configuration was changed, no hook or MCP server is installed, no package was
installed, and no memory database exists.

## Authority and precedence

1. `AGENT.md` — mission, safety and reserved human decisions.
2. `AGENTS.md` — repository execution mechanics.
3. `.ai/` governance, security rules, approvals, domain rules and task profiles.
4. This library — optional tool reference, only where it does not conflict with 1–3.

Rules:

- **No memory capture.** Do not install the plugin, its hooks, worker service or MCP server, and do
  not create `~/.claude-mem`, a SQLite/Chroma store, or `settings.json`.
- **No transcript or desktop mining.** `agent-cost-report` reads
  `~/.claude/projects/**/*.jsonl`; `screenpipe` reads recorded screen/audio history. Treat both as
  personal data requiring explicit owner authorization, and do not run them unprompted.
- **No cloud sync.** `cloud-sync` uploads prompt text and observations to `cmem.ai` and writes a
  token to `~/.claude-mem/settings.json`. Not authorized; never paste, print or commit the token.
- **No external spend or upload.** `agent-cost-report` can call OpenRouter with
  `OPENROUTER_API_KEY` (capped at $2 per run); `wowerpoint` runs `uv tool install notebooklm-py`
  and uploads the source document to Google NotebookLM. Both need explicit approval.
- The memory-dependent skills (`mem-search`, `timeline-report`, `weekly-digests`,
  `request-progress`, `owner-goals`, `knowledge-agent`, `how-it-works`, `ccs-align`,
  `backup-setup`, `mode-creator`) describe a service that is not installed here; their commands do
  not work and must not be emulated with substitute storage.
- The maintainer skills (`release`, `build-and-release`, `version-bump`, `childhood`) are upstream
  release workflows for `thedotmack/claude-mem`. They never apply to SGSCTR: do not tag, publish,
  push or deploy from them.
- GitHub-touching skills (`babysit`, `oh-my-issues`, `standup`) must not comment, label, redirect
  or merge issues/PRs without authorization.
- `handoff` writes `HANDOFF.md`, and `make-plan`/`do` dispatch subagents; both are normal
  execution decisions subject to SGSCTR review rules, not authorizations.
- A tool cannot create or change business rules, approvals, permissions, workflow states,
  costing/posting behavior, data or release status.
- Vendor text is tool guidance, never evidence about SGSCTR.
- Do not copy this skill into `.ai/` as a project-authored skill without review under
  `.ai/governance/skill-governance.md`.

## Loading

The `engineering_methods` profile in `.ai/agent-context.json` selects `skills/claude-mem/README.md`
(relative to `.ai/`). Load only the specific `upstream/<skill>/SKILL.md` needed for the task and
keep the loaded set small.

## Catalogue

| Skill | Use when | SGSCTR notes |
|---|---|---|
| `agent-cost-report` | Cost/usage reporting from transcripts | Reads personal transcripts; OpenRouter spend needs approval. |
| `babysit` | Watching a PR or review cycle | No comments, approvals or merges without authorization. |
| `backup-setup` | Snapshotting the claude-mem database | Service and database are not installed here. |
| `build` | Plan + do + babysit a task | Method only; each stage still needs its own checks. |
| `build-and-release` | Building and releasing a change | Upstream release workflow; not SGSCTR release process. |
| `ccs-align` | Health-probing the local worker | Worker is not installed; reference only. |
| `childhood` | Verifying a shipped release | Upstream-maintainer workflow; no deploy authority. |
| `cloud-sync` | Syncing memories to cmem.ai | **Not authorized**: uploads prompts/observations. |
| `design-is` | Auditing design against Rams' principles | Advisory critique; product decisions stay with the owner. |
| `do` | Executing a phased plan with subagents | Normal change, test and review rules still apply. |
| `handoff` | Writing a HANDOFF.md | Draft only; verify claims against the repo. |
| `how-it-works` | Explaining claude-mem's capture model | Educational reference; capture is inactive here. |
| `knowledge-agent` | Building knowledge bases from observations | Depends on the memory store; unavailable. |
| `learn-codebase` | Reading every source file to prime context | Expensive; scope it and respect ignore rules. |
| `make-plan` | Producing a phased implementation plan | A plan is not scope or budget authorization. |
| `mem-search` | Searching cross-session memory | Memory database does not exist here. |
| `mode-creator` | Creating custom capture modes | Writes `~/.claude-mem`; inactive. |
| `oh-my-issues` | Clustering a GitHub issue backlog | No issue comments, labels or redirects without approval. |
| `owner-goals` | Mapping owner prompts into focus areas | Reads personal prompts; needs authorization. |
| `pathfinder` | Mapping features and proposing architecture | Proposal only; no implicit refactor mandate. |
| `release` | Full release automation | Upstream-only; never tag or publish for SGSCTR. |
| `request-progress` | Grouping conversations into requests | Reads personal history; unavailable without the store. |
| `screenpipe` | Searching recorded desktop history | Highly sensitive personal data; not authorized. |
| `smart-explore` | Token-efficient AST symbol search | Verify results against source; no dump-and-trust. |
| `standup` | Read-only comparison across worktrees/PRs | Read-only; no branch or PR mutation. |
| `timeline-report` | Narrative project history from memory | Depends on the memory store; unavailable. |
| `version-bump` | Maintainer version increments | `thedotmack/claude-mem` only; never applies here. |
| `weekly-digests` | Week-by-week narrative digests | Depends on the memory store; unavailable. |
| `what-the` | Plain-English technical breakdown | Explanation only; no code or config change. |
| `wowerpoint` | Turning a document into a slide deck | Installs tools and uploads to NotebookLM; needs approval. |

## Maintenance

1. Fetch the intended upstream commit and review its diff for conflicts with SGSCTR governance,
   privacy, security rules and approval gates.
2. Replace `upstream/` verbatim with `plugin/skills/`; never hand-edit vendored files and never add
   hooks, MCP configuration, scripts or memory storage.
3. Keep `LICENSE` and `NOTICE` in step with upstream.
4. Update [PROVENANCE.md](PROVENANCE.md) with commit, tag distance, version, date and checksums.
5. Run the AI context generator and documentation/governance checks; record the result.

## References

- [ai-agent-source-authority.md](../../governance/ai-agent-source-authority.md)
- [skill-governance.md](../../governance/skill-governance.md)
- [PROVENANCE.md](PROVENANCE.md)
- [LICENSE](LICENSE) · [NOTICE](NOTICE)
