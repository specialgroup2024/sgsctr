# Provenance — vendored Superpowers

Read [README.md](README.md) first. This file records exactly what was vendored and how to update it.

## Source

| Field | Value |
|---|---|
| Upstream repository | `https://github.com/obra/superpowers.git` |
| Marketplace entry | `superpowers` in `anthropics/claude-plugins-official` |
| Pinned commit | `22f0b463e7a5e579904dd6211a520321035526f7` |
| Release | v7.0.2 |
| Retrieval date | 2026-12-05 |
| License | MIT — Copyright (c) 2025 Jesse Vincent (see [LICENSE](LICENSE)) |
| Copy method | `cp -a <upstream>/skills/. .ai/skills/superpowers/upstream/` (verbatim, no edits) |
| File count | 80 |
| Tree SHA-256 | `fc35492819128be8ee10e8a999cb4a66cd50cec824df8dff3be00d0dd6a24ba0` |

Tree SHA-256 is computed as SHA-256 over the newline-joined, sorted `sha256  relative/path`
lines for every file under `upstream/`.

## Per-skill checksums

| Skill | Files | `SKILL.md` SHA-256 |
|---|---|---|
| `brainstorming` | 8 | `2c9ca71f94886f9ca9f4aef055f7cafb3e1a9bdf3aeebf8f4cb547c69405d207` |
| `diagnosing-superpowers` | 20 | `3143de8695c5a2d63e8b1675f33837578076f464deb127c2ebdd0b46fceef886` |
| `dispatching-parallel-agents` | 1 | `1968923066f3b707eb01d1992cdf4c42284c3855f70253b9cd5000ff45fca13c` |
| `executing-plans` | 3 | `deaf176fa179827e80f2ea3101db3ea90fdf562ebef340eba761e4687940f5f5` |
| `finishing-a-development-branch` | 1 | `8db5a922b242dd4e1bf824cb91c13b3e8d8e8a86d6ceaf7f0774eb9cce909d65` |
| `receiving-code-review` | 1 | `091df1629510af1b92fc4abd6f96732ebedb4cb2c0f3457e8f2740b0504a2438` |
| `requesting-code-review` | 2 | `2180e14a448e9410bec88e6646a2d1f0ce7fdd58de27388c1e052e929679d2bc` |
| `subagent-driven-development` | 15 | `1baf70e307bde682c462513c86116333f1f066168c6710f45145bf5f0b00828d` |
| `systematic-debugging` | 6 | `51c6435d98c83c42c96ba7c35725a0b2c376cd487fb1a4e6bd0ddbe7e33ef202` |
| `test-driven-development` | 2 | `64b03fce4aee5a97a93160cea8111f3ba13a17b7c001db4bd5836d67fd10705d` |
| `using-git-worktrees` | 1 | `8cfb86f121269e8f7f12361e6795c4f6738828340e28964c9229d365666c9edd` |
| `using-superpowers` | 8 | `82c5c8866ad7f5dd4440ce66bd7806ba48a2f13771beae5cf112e53f08fe36ba` |
| `verification-before-completion` | 1 | `2befe7fc55bcadaa3d97dd9e8efeb633d2561c0ebe74c5a8b17c4d9e7e4520b3` |
| `writing-plans` | 1 | `a6c67c1900064347c2a329990dd3c555657c51c3ec53b259a08aa01a2c26139a` |
| `writing-skills` | 10 | `8cb3ac68c6d8c4bb46886b998b09af7989643cab8bd0e46ee86dd62e64546bbe` |

## Checker treatment

`upstream/` is verbatim upstream content. It is excluded from the authored-document line limit and
from the local-link checker, the same way the repository's existing `skills/` and `data/` vendored
tooling roots are excluded. Project-authored files in `.ai/` — including this file, `README.md` and
all other `.ai/*.md` documents — stay subject to both checks. The exclusion is path-specific and
covered by regression tests in `scripts/test_ai_context_integrity.py`.

## Update procedure

1. Review the intended newer upstream commit for changes that conflict with SGSCTR governance,
   security rules, approval gates or the verified technology stack.
2. Replace `upstream/` verbatim with the new `skills/` tree. Do not hand-edit vendored files.
3. Recompute the tree hash and per-skill `SKILL.md` hashes; update this file and `README.md`.
4. Run `python3 scripts/ai_context_index.py`, then the governance, index, line-limit, link and
   integrity checks; record exact results.
5. Keep SGSCTR governance authoritative; a vendored update does not change approval or release
   status.
