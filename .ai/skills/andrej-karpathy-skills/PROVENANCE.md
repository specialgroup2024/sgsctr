# Provenance — vendored Andrej Karpathy guidelines

Read [README.md](README.md) first. This file records exactly what was vendored and how to update it.

## Source

| Field | Value |
|---|---|
| Upstream repository | `https://github.com/multica-ai/andrej-karpathy-skills.git` |
| Marketplace entry | `andrej-karpathy-skills` in the `karpathy-skills` marketplace |
| Pinned commit | `2c606141936f1eeef17fa3043a72095b4765b9c2` |
| Plugin version | `1.0.0` (`.claude-plugin/plugin.json`) |
| Retrieval date | 2026-12-05 |
| License | MIT — declared in upstream `README.md` and `.claude-plugin/plugin.json`; no standalone `LICENSE` file exists upstream |
| Copy method | `cp -a <upstream>/skills/karpathy-guidelines .ai/skills/andrej-karpathy-skills/upstream/` (verbatim, no edits) |
| File count | 1 |
| Tree SHA-256 | `7bc92f195305306acd3978b564079941d1a3716b52707e64acd38e6470e09c46` |

Tree SHA-256 is computed as SHA-256 over the newline-joined, sorted `sha256  relative/path`
lines for every file under `upstream/`.

The upstream plugin ships exactly one skill, `./skills/karpathy-guidelines`. The repository also
carries `CLAUDE.md`, `CURSOR.md`, `.cursor/rules/` and README files; these are host bootstraps and
documentation, not plugin skill payload, and are not vendored.

## License note

Upstream declares MIT in `README.md` and `.claude-plugin/plugin.json`, and the vendored `SKILL.md`
carries `license: MIT` in its front matter, but the repository contains no `LICENSE` file and no
explicit copyright line. No licence text is fabricated here. If a standalone licence file is
required, obtain it from upstream or the rights holder before redistributing this content outside
the repository.

## Per-skill checksums

| Skill | Files | `SKILL.md` SHA-256 |
|---|---|---|
| `karpathy-guidelines` | 1 | `6e22cc54cb02a5e98ae42d06d9d7292db0c1b43894831b32879beb0166b2aea7` |

## Checker treatment

`upstream/` is verbatim upstream content. It is excluded from the authored-document line limit and
from the local-link checker by the generic `.ai/skills/*/upstream/` rule, the same way
`superpowers/upstream/` and `mattpocock-skills/upstream/` are excluded. Project-authored files in
`.ai/` — including this file, `README.md` and all other `.ai/*.md` documents — stay subject to both
checks. The exclusion is path-specific and covered by regression tests in
`scripts/test_ai_context_integrity.py`.

## Update procedure

1. Review the intended newer upstream commit for changes that conflict with SGSCTR governance,
   security rules, approval gates or the verified technology stack.
2. Replace `upstream/` verbatim with the plugin skill set from `.claude-plugin/plugin.json`. Do
   not hand-edit vendored files.
3. Recompute the tree hash and per-skill `SKILL.md` hashes; update this file and `README.md`.
4. Run `python3 scripts/ai_context_index.py`, then the governance, index, line-limit, link and
   integrity checks; record exact results.
5. Keep SGSCTR governance authoritative; a vendored update does not change approval or release
   status.
