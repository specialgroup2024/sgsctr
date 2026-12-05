# Vendored Understand Anything library

Status: **optional tool reference only.** This library is not SGSCTR policy, requirements,
evidence, approval or a substitute for `AGENT.md`, `AGENTS.md` and `.ai/` governance.

## Provenance

- Upstream: `Egonex-AI/Understand-Anything`, pinned commit
  `b232f356446295e4eaa05b9b285e08ce5cd5e8a0` on `main` (19 commits after tag `v2.9.8`;
  plugin version `2.9.8`).
- Directory entry: `understand-anything` plugin, source `./understand-anything-plugin`
  (`.claude-plugin/marketplace.json`).
- Retrieved: 2026-12-05. License: MIT, Copyright (c) 2026 Yuxiang Lin and Infinite Universe, Inc.
  (see [LICENSE](LICENSE)).
- Copy: the 9 plugin skill directories, 70 files, verbatim (no edits). Tree SHA-256
  `e0b6f07f31631c33ea4f2080b20e7330c9dbc897bc25742ac131bfc42692ada9`.
- Per-skill checksums and update procedure: [PROVENANCE.md](PROVENANCE.md).

The vendored `upstream/understand/` keeps its `frameworks/`, `languages/` and `locales/`
subdirectories, and every skill keeps the `.mjs`/`.py` helper scripts upstream ships beside it,
so the method text is self-contained. Those scripts are vendor code (see the rules below).

## Why vendored and not installed as a plugin

This plugin is executable tooling, not prose guidance:

- `install.sh` / `install.ps1` symlink skills into host directories such as `~/.agents/skills`
  and clone the plugin into `~/.understand-anything-plugin` — host mutation outside the repo.
- `hooks/hooks.json` runs `PostToolUse` (`^(Bash|exec)$`) and `SessionStart` Node scripts
  (`post-tool-use-auto-update.mjs`, `session-start-stale-check.mjs`).
- The skills require `pnpm install` and `pnpm --filter @understand-anything/core build`, and the
  dashboard skill starts a local web server with an access token.
- Every analysis writes `.ua/` or legacy `.understand-anything/` artifacts into the scanned
  project.

`.ai/governance/ai-agent-source-authority.md` authorizes only `AGENT.md`, `AGENTS.md` and `.ai/` as
agent-instruction sources and forbids unreviewed external side effects. Only the skill text and its
bundled helpers are vendored read-only under `.ai/`, selected through the `engineering_methods` task
profile. No OpenCode or Claude configuration was changed, no hook is installed, no package was
installed or built, and no installer was run.

## Authority and precedence

1. `AGENT.md` — mission, safety and reserved human decisions.
2. `AGENTS.md` — repository execution mechanics.
3. `.ai/` governance, security rules, approvals, domain rules and task profiles.
4. This library — optional tool reference, only where it does not conflict with 1–3.

Rules:

- **Do not run `install.sh`/`install.ps1`**, do not symlink skills into host skill directories, and
  do not install or build the plugin packages without owner authorization.
- **Do not install the hooks.** The `PostToolUse` Bash hook and the `SessionStart` stale-graph check
  are inactive; `--auto-update` and `$UA_DIR/config.json` are not used here.
- Do not write `.ua/` or `.understand-anything/` into this repository, and do not commit generated
  graphs, manifests, dashboards, tours or lesson files. They are not project evidence.
- The vendored `.mjs`/`.py` helpers are vendor code. Running one is a normal execution decision
  under SGSCTR approval, secret-handling and dependency rules — vendoring does not authorize it.
- `understand-figma` makes outbound calls to `api.figma.com` with `FIGMA_TOKEN`. That needs
  authorization; never add, print or commit the token.
- `understand-dashboard` starts a local server and prints a tokenized URL. Do not record the token
  in docs, logs or evidence.
- `understand-knowledge` treats `CLAUDE.md`/`AGENTS.md` as input schema. It must not rewrite,
  fork or replace this repository's `AGENT.md`, `AGENTS.md` or `.ai/` guides.
- `.understandignore` generation reads `.gitignore` and writes an ignore file into the data
  directory; treat that as a configuration change needing review.
- A tool cannot create or change business rules, approvals, permissions, workflow states,
  costing/posting behavior, data or release status.
- Vendor text is tool guidance, never evidence about SGSCTR.
- Do not copy this skill into `.ai/` as a project-authored skill without review under
  `.ai/governance/skill-governance.md`.

## Loading

The `engineering_methods` profile in `.ai/agent-context.json` selects
`skills/understand-anything/README.md` (relative to `.ai/`). Load only the specific
`upstream/<skill>/SKILL.md` needed for the task and keep the loaded set small.

## Catalogue

| Skill | Use when | SGSCTR notes |
|---|---|---|
| `understand` | Building a codebase knowledge graph | Pipeline writes `.ua/`; requires build and subagent dispatch — authorization needed. |
| `understand-chat` | Asking questions against an existing graph | Read-only; answers still need source verification. |
| `understand-diff` | Analysing a diff or PR against a graph | Report is evidence, not review approval. |
| `understand-domain` | Extracting business domains and flows | Describe only what the code shows; never invent business rules. |
| `understand-explain` | Deep-diving a file, function or module | Cite real paths and line numbers. |
| `understand-onboard` | Generating an onboarding guide | A guide is a draft; owner review before it is treated as documentation. |
| `understand-dashboard` | Visualising a graph in a browser | Starts a local server with a token; needs authorization and token hygiene. |
| `understand-figma` | Building a design graph from Figma | Outbound `api.figma.com` calls and `FIGMA_TOKEN` need authorization. |
| `understand-knowledge` | Graphing a wiki/knowledge base | Reads `CLAUDE.md`/`AGENTS.md` as schema only; never rewrites the guide trio. |

## Maintenance

1. Fetch the intended upstream commit and review its diff for conflicts with SGSCTR governance,
   security rules and approval gates.
2. Replace `upstream/` verbatim with `understand-anything-plugin/skills/`; never hand-edit vendored
   files and never add hooks, installers or build steps.
3. Update [PROVENANCE.md](PROVENANCE.md) with commit, tag distance, version, date and checksums.
4. Run the AI context generator and documentation/governance checks; record the result.

## References

- [ai-agent-source-authority.md](../../governance/ai-agent-source-authority.md)
- [skill-governance.md](../../governance/skill-governance.md)
- [PROVENANCE.md](PROVENANCE.md)
- [LICENSE](LICENSE)
