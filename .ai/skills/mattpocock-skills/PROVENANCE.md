# Provenance — vendored Matt Pocock skills

Read [README.md](README.md) first. This file records exactly what was vendored and how to update it.

## Source

| Field | Value |
|---|---|
| Upstream repository | `https://github.com/mattpocock/skills.git` |
| Marketplace entry | `mattpocock-skills` in the `mattpocock` marketplace; also `mattpocock-skills@claude-plugins-official` |
| Pinned commit | `4536c43243015826ff5a107fa6379f3f2419ae6c` |
| Plugin version | `1.3.2` (`.claude-plugin/plugin.json`; commit is 41 commits after tag `v1.3.2`) |
| Retrieval date | 2026-12-05 |
| License | MIT — Copyright (c) 2026 Matt Pocock (see [LICENSE](LICENSE)) |
| Copy method | Copy each path in `.claude-plugin/plugin.json` `skills` verbatim into `upstream/<bucket>/<skill>/` |
| File count | 79 |
| Tree SHA-256 | `3cb3170232db613269214a6cc375280bc155b45cd9df658d1bae6e94127a98e4` |

Tree SHA-256 is computed as SHA-256 over the newline-joined, sorted `sha256  relative/path`
lines for every file under `upstream/`.

The upstream plugin ships exactly the 27 promoted skills listed in `.claude-plugin/plugin.json`.
Upstream `skills/misc/`, `skills/in-progress/` and `skills/deprecated/` are not shipped by the
plugin and are therefore not vendored. The upstream top-level `scripts/`, `docs/`, `.agents/`,
`.github/` and Changesets files are repository tooling, not plugin payload, and are not vendored.

## Per-skill checksums

| Skill | Files | `SKILL.md` SHA-256 |
|---|---|---|
| `engineering/ask-matt` | 3 | `7ad2ba121e1778e1901dbeb7da76daed2c640c8c6d08800243a0bd2abe071110` |
| `engineering/code-review` | 2 | `034f9ad06a221478f76139f907727782a4f30514142838136761c7b5446bb06d` |
| `engineering/codebase-design` | 4 | `2c20617f87ec8af6a434859f381b2f061a69b530444e74eb39e78bb016a6d1e2` |
| `engineering/diagnosing-bugs` | 3 | `849198df88cdb65fd0d97236604c1fca7ff2f22d2f705f9724a800d0266b118d` |
| `engineering/domain-modeling` | 4 | `d0ad21ef16c6d77ef309b24916c4a0fa38f54fed61b9ec07d31e6f26ac967092` |
| `engineering/grill-with-docs` | 2 | `7de372c13488f1ee96cc11cd8907b56b6809cc93eef776eeddd37de6b6cbe3fe` |
| `engineering/implement` | 2 | `2012221c05eab3e98073ef075d67e1e9b34c2319082c79f9048fac519925727c` |
| `engineering/implement-spec` | 2 | `0adfffd213d66b2bf148027a5b8ac914b5956e16fa7140626999c27e67c27442` |
| `engineering/improve-codebase-architecture` | 3 | `94c7082a62baa44c612e007c2f33d5a2b71a450ee80fe5d137c2bc69ef95fa26` |
| `engineering/pr` | 3 | `ab63f1cf78647389edcd386c9427c5dfca27ed2836930c24773ffee834c19bcd` |
| `engineering/prototype` | 4 | `04a5df3294f0af9d45607555c356cb80853ae13c6e93cfa5eb7eb8f8e22aff7a` |
| `engineering/research` | 2 | `1f629e18ab899412683bc6a1c4efb4339999e27c2fdac328f26ee10a8c031d33` |
| `engineering/retro` | 2 | `627dbb53d8d985bac9c0b13013e0f343ae975edd8ab0a213f6a18c649f2ff0e1` |
| `engineering/setup-matt-pocock-skills` | 7 | `3c44c6133cdf6cbb087d3d52c2e29856adfbbecc844e29ec07014fdfc6412ad6` |
| `engineering/tdd` | 4 | `5505d25bbaa8fc14a79e4d20163936958992a2995b7f1dd1d6197edc9ed722e0` |
| `engineering/to-spec` | 2 | `43ad9cf318e5e7d3d1fa360253a37021796dc87a0c2e595ad262661a10f85088` |
| `engineering/to-tickets` | 2 | `d952e2e773ace0bf72e06356d37e375f06e7e89c6071668699b3f6dffb3543c1` |
| `engineering/triage` | 4 | `917b0baf74be583e74f110857ed45df2766617f75c00baf61fd136d7af515edf` |
| `engineering/wayfinder` | 2 | `5faf3fc7b4beb2db8cf1f9d1e2610225f2d8d3e8fd0a7d47cf5818590ed15827` |
| `engineering/wizard` | 3 | `bdf31d48211ea559878f95a4f344aeabf8d85897488ba564382bab0b000daac1` |
| `productivity/grill-me` | 2 | `caaf8b8de1684f96e26b28f3c29189db5c89cce4b73e1c93d86164f66ef88637` |
| `productivity/grilling` | 2 | `14aa5e1d1e8c7b39d2e6a035a330b704c509304130a9f512c15b64a1b016c8fd` |
| `productivity/handoff` | 2 | `b6976f8159ee2d55c4810f955bbf6e16183c80ffcaff6f9627c0d7b6fa96fb05` |
| `productivity/teach` | 6 | `550482c2d674b085c9043b87bfdc14a8f2ec453c736119e7fcbb1e9332bffeba` |
| `productivity/to-questionnaire` | 2 | `b5eb929842ee0e93d867c5e906d183d350f2f2d149eaeaa86967d94d8eda1d3b` |
| `productivity/wait-what` | 2 | `d961bb37defd975c539427edb8f450cdbccdcdd552e213c1ece46676a7970905` |
| `productivity/writing-for-agents` | 3 | `551adca942227b44192edba88acd4e8db911f0121ce58ad16944ccf6a896a74a` |

## Checker treatment

`upstream/` is verbatim upstream content. It is excluded from the authored-document line limit and
from the local-link checker, the same way the existing `superpowers/upstream/` subtree, the
repository `skills/` and `data/` vendored tooling roots are excluded. Project-authored files in
`.ai/` — including this file, `README.md` and all other `.ai/*.md` documents — stay subject to both
checks. The exclusion is path-specific and covered by regression tests in
`scripts/test_ai_context_integrity.py`.

## Update procedure

1. Review the intended newer upstream commit for changes that conflict with SGSCTR governance,
   security rules, approval gates or the verified technology stack.
2. Re-read `.claude-plugin/plugin.json`; replace `upstream/` verbatim with the promoted skill set
   at `<bucket>/<skill>`. Do not hand-edit vendored files and do not add non-promoted buckets.
3. Recompute the tree hash and per-skill `SKILL.md` hashes; update this file and `README.md`.
4. Run `python3 scripts/ai_context_index.py`, then the governance, index, line-limit, link and
   integrity checks; record exact results.
5. Keep SGSCTR governance authoritative; a vendored update does not change approval or release
   status.
