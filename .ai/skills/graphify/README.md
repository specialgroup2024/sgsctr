# Vendored Graphify library

Status: **optional tool reference only.** This library is not SGSCTR policy, requirements,
evidence, approval or a substitute for `AGENT.md`, `AGENTS.md` and `.ai/` governance.

## Provenance

- Upstream: `Graphify-Labs/graphify`, pinned commit
  `32836e2b92d7e5e65f709f6d920e4c13af5e59f6` on the default `v8` branch (plugin version
  `0.9.126`).
- Directory entry: `graphify` plugin in `.claude-plugin/plugin.json` (also `.codex-plugin/`).
- Retrieved: 2026-12-05. License: Apache-2.0, with MIT-licensed portions predating the
  relicensing; both texts and the upstream `NOTICE` are retained ([LICENSE](LICENSE),
  [LICENSE-MIT](LICENSE-MIT), [NOTICE](NOTICE)).
- Copy: `skills/graphify/` only — 1 `SKILL.md` plus 8 reference files, 9 files, verbatim (no
  edits). Tree SHA-256 `82591e7e91147f5e6223b5f26ffd27d2cc40449d2f63f5833077a5a60f2b6fc1`.
- Per-file checksums and update procedure: [PROVENANCE.md](PROVENANCE.md).

`v1.0.0` exists upstream but lives on `main`/`v1`/`v2`, not on the `v8` default branch that
carries the plugin manifest, so that branch is the pinned source.

## Why vendored and not installed as a plugin

Graphify is not a prose method library: the plugin installs executable behavior and state.

- **Hooks.** `hooks/hooks.json` runs `uvx ... graphify hook-guard` on every `Bash`, `Grep`, `Read`
  and on `SessionStart` (compact). That injects behavior into every tool call.
- **MCP server.** The manifest starts `uvx --from graphifyy[sql,mcp]==0.9.126 graphify-mcp`, i.e. a
  package install from PyPI at session start.
- **Working-tree writes.** The skill writes `graphify-out/` (graph, report, HTML, cache, manifest,
  cost tracker) into the scanned project, and `add <url>` fetches remote content.
- **Routing override.** The skill treats *any* codebase question as a graphify query first when a
  graph exists, which would replace `.ai/` task routing.

`.ai/governance/ai-agent-source-authority.md` authorizes only `AGENT.md`, `AGENTS.md` and `.ai/` as
agent-instruction sources and forbids unreviewed external side effects. Only the skill text and its
references are vendored read-only under `.ai/`, selected through the `engineering_methods` task
profile. No OpenCode or Claude configuration was changed, no hook or MCP server is installed, and
no package was installed.

## Authority and precedence

1. `AGENT.md` — mission, safety and reserved human decisions.
2. `AGENTS.md` — repository execution mechanics.
3. `.ai/` governance, security rules, approvals, domain rules and task profiles.
4. This library — optional tool reference, only where it does not conflict with 1–3.

Rules:

- The skill's "fast path" is **inactive**: a codebase question is not automatically a graphify
  query. Routing stays with `.ai/agent-context.json` and `.ai/governance/role-skill-routing.json`.
- **Do not install graphify** (`uv tool install`, `pip install`, `uvx`) and do not start its MCP
  server without explicit owner authorization; installing from PyPI is a supply-chain decision.
- **Do not install its hooks** (`hook-guard` on `Bash`/`Grep`/`Read`, `SessionStart`) or add them to
  any host configuration.
- Do not write `graphify-out/` into the repository or commit its artifacts. Generated graphs,
  reports, caches and cost files are not project evidence and must not become tracked files.
- `graphify add <url>`, multi-repo cloning and `--neo4j-push`/`--falkordb-push` contact external
  systems; they need owner authorization under the normal network and secret rules.
- The skill reads `GEMINI_API_KEY`/`GOOGLE_API_KEY` if already set. Do not add keys, print them or
  request them; no credential is required or authorized by this vendoring.
- Its subagent dispatch and shell snippets are vendor text. Running any of them is a normal
  execution decision subject to SGSCTR approval, not something this library authorizes.
- The "Honesty Rules" are compatible with SGSCTR evidence rules but are not SGSCTR evidence.
- A tool cannot create or change business rules, approvals, permissions, workflow states,
  costing/posting behavior, data or release status.
- Do not copy this skill into `.ai/` as a project-authored skill without review under
  `.ai/governance/skill-governance.md`.

## Loading

The `engineering_methods` profile in `.ai/agent-context.json` selects `skills/graphify/README.md`
(relative to `.ai/`). Load `upstream/graphify/SKILL.md` only when a codebase-map or dependency-graph
task actually calls for it, and load a `references/*.md` file only for the specific flow in use.

## Catalogue

| Entry | Use when | SGSCTR notes |
|---|---|---|
| `graphify/SKILL.md` | Understanding a large or unfamiliar codebase as a graph | Reference only; no install, no hooks, no MCP, no automatic query routing. |
| `references/query.md` | Query, path and explain flows over a graph | Read-only guidance; verify any answer against source. |
| `references/extraction-spec.md` | Extraction prompt and node/edge schema | Vendor schema is not an SGSCTR data contract. |
| `references/update.md` | Incremental rebuild and cluster-only flows | Not to be run against this repository without authorization. |
| `references/exports.md` | HTML, wiki, Neo4j, FalkorDB, SVG, GraphML, MCP exports | External pushes need approval. |
| `references/github-and-merge.md` | Repo cloning and cross-repo merge | Network fetch and cloning need authorization. |
| `references/add-watch.md` | URL ingestion and watch mode | Network fetch and background watchers need authorization. |
| `references/transcribe.md` | Video/audio transcription | Local model download and media handling need approval. |
| `references/hooks.md` | Commit-hook and `CLAUDE.md` wiring | **Do not** wire this into SGSCTR; hooks are inactive here. |

## Maintenance

1. Fetch the intended upstream commit and review its diff for conflicts with SGSCTR governance,
   security rules and approval gates.
2. Replace `upstream/` verbatim with `skills/graphify/`; never hand-edit vendored files and never
   add hooks, manifests or MCP configuration.
3. Keep `LICENSE`, `LICENSE-MIT` and `NOTICE` in step with upstream; they are part of the licence
   obligation.
4. Update [PROVENANCE.md](PROVENANCE.md) with commit, version, date and checksums.
5. Run the AI context generator and documentation/governance checks; record the result.

## References

- [ai-agent-source-authority.md](../../governance/ai-agent-source-authority.md)
- [skill-governance.md](../../governance/skill-governance.md)
- [PROVENANCE.md](PROVENANCE.md)
- [LICENSE](LICENSE) · [LICENSE-MIT](LICENSE-MIT) · [NOTICE](NOTICE)
