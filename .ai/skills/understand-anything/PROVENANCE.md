# Provenance — vendored Understand Anything

Read [README.md](README.md) first. This file records exactly what was vendored and how to update it.

## Source

| Field | Value |
|---|---|
| Upstream repository | `https://github.com/Egonex-AI/Understand-Anything.git` |
| Marketplace entry | `understand-anything`, source `./understand-anything-plugin` (`.claude-plugin/marketplace.json`) |
| Pinned commit | `b232f356446295e4eaa05b9b285e08ce5cd5e8a0` |
| Branch | `main` (repository default and `origin/HEAD`) |
| Tag distance | 19 commits after tag `v2.9.8` (`git describe`: `v2.9.8-19-gb232f35`) |
| Plugin version | `2.9.8` (`.claude-plugin/plugin.json`, `understand-anything-plugin/.claude-plugin/plugin.json`) |
| Retrieval date | 2026-12-05 |
| License | MIT — Copyright (c) 2026 Yuxiang Lin; Copyright (c) 2026 Infinite Universe, Inc. |
| Copy method | `cp -a <upstream>/understand-anything-plugin/skills/. .ai/skills/understand-anything/upstream/` (verbatim, no edits) |
| File count | 70 |
| Tree SHA-256 | `e0b6f07f31631c33ea4f2080b20e7330c9dbc897bc25742ac131bfc42692ada9` |

Tree SHA-256 is computed as SHA-256 over the newline-joined, sorted `sha256  relative/path`
lines for every file under `upstream/`.

## Deliberately not vendored

The upstream repository also carries behavior-changing and stateful surfaces that must not operate
in SGSCTR:

- `hooks/` — `hooks.json`, `post-tool-use-auto-update.mjs`, `session-start-stale-check.mjs` and
  `auto-update-prompt.md`;
- `agents/` — 12 persona prompts (`architecture-analyzer`, `file-analyzer`, `graph-reviewer`, …);
- `packages/` (`core`, `dashboard`, `mcp`, `viewer`, tree-sitter WASM packages), `src/`, build
  manifests (`package.json`, `pnpm-lock.yaml`, `tsconfig.json`, `vitest.config.ts`);
- root `install.sh`, `install.ps1`, `scripts/`, `tests/`, `homepage/`, `assets/`, `docs/`,
  `READMEs/`, `README.md`, `CLAUDE.md`, `CONTRIBUTING.md`, `SECURITY.md`, `CODE_OF_CONDUCT.md`;
- per-host plugin manifests (`.copilot-plugin/`, `.cursor-plugin/`) and the root
  `.claude-plugin/plugin.json` + `marketplace.json`.

Those are host integration, personas, runtime code or repository tooling, not plugin skill text.
Only `understand-anything-plugin/skills/` is vendored, plus the root `LICENSE`, which the MIT
terms require.

## Per-skill checksums

| Skill | Files | `SKILL.md` SHA-256 |
|---|---|---|
| `understand` | 57 | `7c5e6a269e6bc5274066d0bbf94a3381b98acf6764330235b14043c287513d06` |
| `understand-chat` | 1 | `5f1da70e0849ec2f3005fc232a95ab5f4b1c09cc062ced13945ce8516ca0e5f7` |
| `understand-dashboard` | 1 | `9262967905ccc5f374a5e9dc725ff673538dfc2a4ec6faa9c46c2342131c19e3` |
| `understand-diff` | 1 | `fc8dc1b216ee1a480daff421c41c27218d7a0db881d35d0c22e9858de5189379` |
| `understand-domain` | 2 | `51b41220b87819603d650dce1f694c4214fb00e18a36589dacdda8e3c0bd2a0b` |
| `understand-explain` | 1 | `661389c81c9133e6cdc99ba033678300ba7a7a377031396b259a23dad39496fe` |
| `understand-figma` | 3 | `b8f76ffb75250a265d609d597c218d1884e220618065240748f2256ef10c475d` |
| `understand-knowledge` | 3 | `e2b225a82d0fc59a83b8391afe17d1ff7f84acb831d2cf716f0ab583ba09c010` |
| `understand-onboard` | 1 | `e5be45248859ca8255546a18a340bc1556984162f5b1a3f77da1e66136a557b3` |

`understand` carries 41 Markdown reference files (`frameworks/`, `languages/`, `locales/`), 13 `.mjs`
helpers and 2 `.py` helpers. The remaining helpers are `understand-figma` (2 `.mjs`),
`understand-knowledge` (2 `.py`) and `understand-domain` (1 `.py`); the other skills are a single
`SKILL.md` each.

## Checker treatment

`upstream/` is verbatim upstream content. It is excluded from the authored-document line limit and
from the local-link checker by the generic `.ai/skills/*/upstream/` rule, the same way the other
vendored libraries are excluded. Project-authored files in `.ai/` — including this file,
`README.md` and all other `.ai/*.md` documents — stay subject to both checks.

## Update procedure

1. Review the intended newer upstream commit for changes that conflict with SGSCTR governance,
   security rules, approval gates or the verified technology stack. Record the tag distance, since
   the plugin manifest version can lag the commit.
2. Replace `upstream/` verbatim with `understand-anything-plugin/skills/`. Do not hand-edit vendored
   files and do not add hooks, installers, personas or build output.
3. Refresh `LICENSE` from the same commit.
4. Recompute the tree hash and per-skill `SKILL.md` hashes; update this file and `README.md`.
5. Run `python3 scripts/ai_context_index.py`, then the governance, index, line-limit, link and
   integrity checks; record exact results.
6. Keep SGSCTR governance authoritative; a vendored update does not change approval or release
   status.
