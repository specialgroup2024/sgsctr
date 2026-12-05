# Provenance — vendored claude-mem

Read [README.md](README.md) first. This file records exactly what was vendored and how to update it.

## Source

| Field | Value |
|---|---|
| Upstream repository | `https://github.com/thedotmack/claude-mem.git` |
| Marketplace entry | `claude-mem`, source `./plugin` (`.claude-plugin/marketplace.json`) |
| Pinned commit | `b1887292f0eb8026d74f7c23f32c1ca879291e70` |
| Branch | `main` (repository default) |
| Tag distance | 1 commit after tag `v17.2.4` (`git describe`: `v17.2.4-1-gb1887292f`) |
| Plugin version | `17.2.4` (`plugin/.claude-plugin/plugin.json`) |
| Retrieval date | 2026-12-05 |
| License | Apache-2.0 — Copyright 2026 Alex Newman; `NOTICE` retained |
| Copy method | `cp -a <upstream>/plugin/skills/. .ai/skills/claude-mem/upstream/` (verbatim, no edits) |
| File count | 96 |
| Tree SHA-256 | `ccbd856ab4441041ec4c0d286bbb3d0b7a065a3f6e0d5fccc0b06fd0ab818a31` |

Tree SHA-256 is computed as SHA-256 over the newline-joined, sorted `sha256  relative/path`
lines for every file under `upstream/`.

## Deliberately not vendored

The plugin also ships behavior-changing, stateful and privacy-sensitive surfaces that must not
operate in SGSCTR:

- `hooks.json` — Bun `worker-service.cjs` on `SessionStart`, plus `UserPromptSubmit`,
  `PostToolUse`, `PostCompaction`, `Stop` and `SessionEnd` hooks;
- `.mcp.json` — the `mcp-search` stdio MCP server (`scripts/mcp-server.cjs`);
- `scripts/`, `server-runtime/`, `sqlite/`, `ui/`, `modes/`, `bun.lock`, `package.json` and the
  per-host manifests (`.codex-plugin/`, `.devin-plugin/`, `.qoder-plugin/`);
- the repository runtime: `src/`, `services/`, `install/`, `releases/`, `docker/`, `tests/`,
  `scripts/`, `docs/`, `examples/`, `integrations/`, `cowork/`, `openclaw/`, `hermes/`, `pi/`,
  `ods/`, `omp/`, `dsh/`, `claude-mem-cursor/`, `claude-mem-grok-bot/`, and `README.md`.

Those are host integration, runtime code, per-host mirrors or repository tooling. Only
`plugin/skills/` is vendored, plus the root `LICENSE` and `NOTICE` required by Apache-2.0.

`agent-cost-report` keeps its bundled `scripts/`, `tests/`, fixtures and `CHECKSUMS.txt` because
they ship inside that skill directory upstream; they are vendor code and are not executed here.

## Per-skill checksums

| Skill | Files | `SKILL.md` SHA-256 |
|---|---|---|
| `agent-cost-report` | 54 | `59168b556e3fe23849c152978bd2288f6fa8915977bc0722fcff34caf59a2c39` |
| `babysit` | 1 | `e322b0c36fa1c62caa399170e660672096f527f9f6761fb7b6477bf8f1c106ea` |
| `backup-setup` | 1 | `f91a65d592ae32ad765c2d617a859ac60e08c4dcdcc7db6b8c060f27d9c79a0c` |
| `build` | 1 | `52b35986ac81129d11293e5afdc38c826ad164593a29acc584aa4b68b78f86e6` |
| `build-and-release` | 1 | `57d8ce129e44089ad7e216093d91e3b9bd476f125f230d37e53fa458ae5bf499` |
| `ccs-align` | 1 | `fd5364f5a255776225153b63ed1c7a80dfa6ec1c52d799bc31cd4fa3a412e3d2` |
| `childhood` | 1 | `1cfa842a6e429a2d8214b455b967001a8fb2283f0808b62c5f5286857f6a25ff` |
| `cloud-sync` | 1 | `3995095e1dc9a3f35d892dce8503329c03b28828d433dd6d57beebbfa976d5f3` |
| `design-is` | 1 | `7b03b23df6407956653db1a11d31a6e123bf50a0ac2b9195593470311c6d91ec` |
| `do` | 1 | `993ea03d417bb8ddcc32b62f2a09408a06a6a71889466046fb05ebc0ec9a994a` |
| `handoff` | 1 | `35238e64ad5f3d11914e82f34f57c3a5f560a86d65e9d200e6573af12e629e17` |
| `how-it-works` | 2 | `5d52a12ac36a3c716670b7164b7acf80fca9c777af44025ef6f9cef83817823f` |
| `knowledge-agent` | 1 | `538de006ebe2619b8a47dd47b09c5afa51ccbe0f806f5fd17ab348609eef6fd1` |
| `learn-codebase` | 1 | `7dece1f0742473515d009d9aa5255305fcec326cabdebb4792d38c5dfb5a71c6` |
| `make-plan` | 1 | `31452dd10451e6930278809396701321e89772595d706f9b718051946841fff7` |
| `mem-search` | 1 | `572e83a205544550665442f23fcf352f859648945be9603ba367ab9acb3032f9` |
| `mode-creator` | 6 | `ab6882abae4de20d087fa8c0766b414419d6e7aa2013ef1457dcc5a4bebdafbf` |
| `oh-my-issues` | 1 | `7fa136e3d1ada6935304ebe641f711d708898b9cc9e9ac1b6d9200a491a4b03c` |
| `owner-goals` | 3 | `f818670918007f4cd2023e53fd31933adffb32a2b8dbcf738785927d097e17cf` |
| `pathfinder` | 1 | `a3e17bf66e7c2eb198f4b04c06adaff29bf62b7cbd09005c7c234cdcf4ad796b` |
| `release` | 1 | `f19b13f15cfb9279d0de9ef6b17fb3eeeed4321d866cd82f1e758cfb03c99f9e` |
| `request-progress` | 2 | `f78391a1fee0a182069a62ad9634a9a6c403dbb53e10d8b6e2188780ab1f062e` |
| `screenpipe` | 2 | `ea608da42c83b37ac9821d0f7aba1814a66d70a02443b0d1ce6b124fad171f56` |
| `smart-explore` | 1 | `2fdd5815913ab10741fa34636a5bc6e7e7f815bfc40d3de67302d771c08a9a46` |
| `standup` | 3 | `2b2f8b72790cb728e3db24a91bcb229cd8a06284d4f734d09393ea13a8083335` |
| `timeline-report` | 1 | `67db337f28a95da9aa14ba8613e4215a0c257413e1af290b05b22370321a1197` |
| `version-bump` | 2 | `43a52988fe5198451086def3968c90ea6da1a32c75ceaf87123521a26349f395` |
| `weekly-digests` | 1 | `e95abbaa1cadcf7f9ac732b8407673826d1edcebba77a26ecc7d7baecfe0f16f` |
| `what-the` | 1 | `408a7fe8df05094631b9201b97a206a25830fb88c1bb36fb2ea631eeb9719697` |
| `wowerpoint` | 1 | `38884c17fc7b4a5c3cf0b06dc5eef3160c91795dd8a9172014801ddc0735a004` |

## Checker treatment

`upstream/` is verbatim upstream content. It is excluded from the authored-document line limit and
from the local-link checker by the generic `.ai/skills/*/upstream/` rule, the same way the other
vendored libraries are excluded. Project-authored files in `.ai/` — including this file,
`README.md` and all other `.ai/*.md` documents — stay subject to both checks.

## Update procedure

1. Review the intended newer upstream commit for changes that conflict with SGSCTR governance,
   privacy, security rules and approval gates. Record the tag distance, since the manifest version
   can lag the commit.
2. Replace `upstream/` verbatim with `plugin/skills/`. Do not hand-edit vendored files and do not
   add hooks, MCP configuration, scripts, per-host mirrors or memory storage.
3. Refresh `LICENSE` and `NOTICE` from the same commit.
4. Recompute the tree hash and per-skill `SKILL.md` hashes; update this file and `README.md`.
5. Run `python3 scripts/ai_context_index.py`, then the governance, index, line-limit, link and
   integrity checks; record exact results.
6. Keep SGSCTR governance authoritative; a vendored update does not change approval or release
   status.
