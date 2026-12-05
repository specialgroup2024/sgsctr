# Provenance — vendored Ponytail methods

Read [README.md](README.md) first. This file records exactly what was vendored and how to update it.

## Source

| Field | Value |
|---|---|
| Upstream repository | `https://github.com/DietrichGebert/ponytail.git` |
| Marketplace entry | `ponytail` plugin in the upstream `.claude-plugin` marketplace |
| Pinned commit | `ebd8654c2c627f721eb8f9c0d1bd4090a29f9e10` |
| Plugin version | `5.3.3` (4 commits after tag `v5.3.3`) |
| Retrieval date | 2026-12-05 |
| License | MIT — Copyright (c) 2026 DietrichGebert (see [LICENSE](LICENSE)) |
| Copy method | Copy the six `skills/ponytail*` directories verbatim into `upstream/` |
| File count | 6 |
| Tree SHA-256 | `c0fbfe91ce56307b31265d4550c7dce546afdf5697ef771337165c213c44baf5` |

Tree SHA-256 is computed as SHA-256 over the newline-joined, sorted `sha256  relative/path`
lines for every file under `upstream/`.

## Deliberately not vendored

The upstream plugin also ships behavior-changing or stateful surfaces that must not operate in
SGSCTR:

- `hooks/` (`pre_llm_call`, `pre_gateway_dispatch`, hook JSON and Band telemetry types);
- `commands/` and per-host command/rule mirrors (`.opencode/`, `.cursor/`, `.kiro/`, `.agents/`,
  `.clinerules/`, `.openclaw/`, `.qoder*`, `.grok-plugin/`, `.kimi-plugin/`, `.devin-plugin/`,
  `.windsurf/`, etc.);
- telemetry writing `~/.config/ponytail/band/*.csv` and the optional webhook;
- `scripts/`, `tests/`, `benchmarks/`, `docs/`, `assets/`, `i18n/`, README/INSTALL files and
  `__init__.py`.

Those are host integration and repository tooling, not plugin skill payload. Only the six
`skills/ponytail*` directories are vendored, and `skills/plugin.json` is metadata rather than a
skill.

## Per-skill checksums

| Skill | Files | `SKILL.md` SHA-256 |
|---|---|---|
| `ponytail` | 1 | `9badd22a32e19cb884e46dfa8d3aae82bb81dfa5484105b8b4f0262df823a509` |
| `ponytail-audit` | 1 | `2b3223a02c386d1263e1b08343cb8eb3a53e444cdafb1d79e26c8ec2a8fcad28` |
| `ponytail-debt` | 1 | `b5ec2762f6ba8c4af9ea7173aa6c9f91b88655a25e43f9de0264f6ce8722b25f` |
| `ponytail-gain` | 1 | `231034a896d6762e4b5c8468287083422c56b499119976ec9f76821f7d083090` |
| `ponytail-help` | 1 | `86ab0ce0af70cbeeeef499d5c884873b393f87f86401dcc45553662ce2c1eff9` |
| `ponytail-review` | 1 | `33fe4ebe22a460924e5d4a261e223df22e409cc94ab76182bee9fb91a3ef022e` |

## Checker treatment

`upstream/` is verbatim upstream content. It is excluded from the authored-document line limit and
from the local-link checker by the generic `.ai/skills/*/upstream/` rule, the same way the other
vendored libraries are excluded. Project-authored files in `.ai/` — including this file,
`README.md` and all other `.ai/*.md` documents — stay subject to both checks.

## Update procedure

1. Review the intended newer upstream commit for changes that conflict with SGSCTR governance,
   security rules, approval gates or the verified technology stack.
2. Replace `upstream/` verbatim with the six skill directories. Do not hand-edit vendored files and
   do not add hooks, commands or telemetry.
3. Recompute the tree hash and per-skill `SKILL.md` hashes; update this file and `README.md`.
4. Run `python3 scripts/ai_context_index.py`, then the governance, index, line-limit, link and
   integrity checks; record exact results.
5. Keep SGSCTR governance authoritative; a vendored update does not change approval or release
   status.
