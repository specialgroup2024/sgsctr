# Provenance — vendored Graphify

Read [README.md](README.md) first. This file records exactly what was vendored and how to update it.

## Source

| Field | Value |
|---|---|
| Upstream repository | `https://github.com/Graphify-Labs/graphify.git` |
| Marketplace entry | `graphify` in `.claude-plugin/plugin.json` and `.codex-plugin/plugin.json` |
| Pinned commit | `32836e2b92d7e5e65f709f6d920e4c13af5e59f6` |
| Branch | `v8` (repository default and `origin/HEAD`) |
| Plugin version | `0.9.126` |
| Retrieval date | 2026-12-05 |
| License | Apache-2.0, plus MIT for portions predating relicensing; `NOTICE` retained |
| Copy method | `cp -a <upstream>/skills/graphify .ai/skills/graphify/upstream/` (verbatim, no edits) |
| File count | 9 |
| Tree SHA-256 | `82591e7e91147f5e6223b5f26ffd27d2cc40449d2f63f5833077a5a60f2b6fc1` |

Tree SHA-256 is computed as SHA-256 over the newline-joined, sorted `sha256  relative/path`
lines for every file under `upstream/`.

The upstream repository also carries a `v1.0.0` tag, but it is on `main`, `v1` and `v2`, not on the
`v8` default branch that holds the plugin manifest. The plugin declares `0.9.126`, so `v8` is the
pinned source. This is recorded so a later update does not silently mix branches.

## Deliberately not vendored

The upstream plugin ships behavior-changing and stateful surfaces that must not operate in SGSCTR:

- `hooks/hooks.json` — `PreToolUse` on `Bash|Grep` and `Read|Glob`, plus `SessionStart` (compact),
  each running `uvx --from graphifyy[sql,mcp]==0.9.126 graphify hook-guard`;
- the MCP server declaration (`uvx ... graphify-mcp`) from the plugin manifests;
- `graphify/` Python package, `graphify/skills/<host>/` generated mirrors, `tools/`, `scripts/`,
  `tests/`, `worked/`, `docs/`, `benchmarks` and `CHANGELOG.md`;
- root `AGENTS.md`, `GEMINI.md`, `README.md`, `ARCHITECTURE.md`, `CONTRIBUTING.md`,
  `SECURITY.md`, `Dockerfile`, `pyproject.toml`, `uv.lock`, `.github/`, `.pre-commit-config.yaml`.

Those are host integration, runtime code or repository tooling, not plugin skill text. Only
`skills/graphify/` (the path the manifest's `"skills": "./skills/"` resolves to) is vendored, and
the licence files are included because Apache-2.0 and the `NOTICE` require them.

## Per-file checksums

| Path | SHA-256 |
|---|---|
| `graphify/SKILL.md` | `bbddbc077b4374a2d6b5181e0d9d0e7cac576df46dff328d7934a1c2f077bc4d` |
| `graphify/references/add-watch.md` | `1e77351815547334c7e030f018dba513b303d397bf73d11fac47df03ace3b3f4` |
| `graphify/references/exports.md` | `13ecd58be3826dc0172222579cf66ae64c5c1b780c468d40f4f7ca3e2b0f35b4` |
| `graphify/references/extraction-spec.md` | `c21c9fbffec8a65f3fc8ad93c34ec698633846c3ba3a0e3543c71b1a32a6cad5` |
| `graphify/references/github-and-merge.md` | `e5ebd90c7686f50363ff7a535556bc2f596d4c47ec1e6c8b95e11e36a0dfea2b` |
| `graphify/references/hooks.md` | `c3141e7124be8d1f0e96ff3895220a1b6318a644c4c6a60120e4aa6b1cd92d4a` |
| `graphify/references/query.md` | `314e98daa21478e697643ec5b7cef5a35d04c4eb410037b37e22ac457610a147` |
| `graphify/references/transcribe.md` | `676a1e39aa6d43cdfcc416ec56616e36f7bad74066a82bd33a9485515b9a865c` |
| `graphify/references/update.md` | `66a13120e96344c0c5c39c54d899b94244c1f50dad6b093af3d633f0a44a3654` |

## Checker treatment

`upstream/` is verbatim upstream content. It is excluded from the authored-document line limit and
from the local-link checker by the generic `.ai/skills/*/upstream/` rule, the same way the other
vendored libraries are excluded. Project-authored files in `.ai/` — including this file,
`README.md` and all other `.ai/*.md` documents — stay subject to both checks.

## Update procedure

1. Check which branch carries the plugin manifest and confirm the version it declares; do not
   assume the newest tag is the plugin source. Review the diff for conflicts with SGSCTR
   governance, security rules and approval gates.
2. Replace `upstream/graphify/` verbatim with `skills/graphify/`. Do not hand-edit vendored files
   and do not add hooks, MCP configuration or package pins.
3. Refresh `LICENSE`, `LICENSE-MIT` and `NOTICE` from the same commit.
4. Recompute the tree hash and per-file hashes; update this file and `README.md`.
5. Run `python3 scripts/ai_context_index.py`, then the governance, index, line-limit, link and
   integrity checks; record exact results.
6. Keep SGSCTR governance authoritative; a vendored update does not change approval or release
   status.
