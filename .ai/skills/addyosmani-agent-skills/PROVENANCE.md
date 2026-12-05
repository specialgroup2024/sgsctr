# Provenance — vendored Addy Osmani agent-skills

Read [README.md](README.md) first. This file records exactly what was vendored and how to update it.

## Source

| Field | Value |
|---|---|
| Upstream repository | `https://github.com/addyosmani/agent-skills.git` |
| Marketplace entry | `agent-skills` in the upstream `.claude-plugin` marketplace |
| Pinned commit | `57d90c8b288b6d87787e6451f24af6e095ef4488` |
| Plugin version | `0.6.19` (`plugin.json` and `.claude-plugin/plugin.json`) |
| Retrieval date | 2026-12-05 |
| License | MIT — Copyright (c) 2025 Addy Osmani (see [LICENSE](LICENSE)) |
| Copy method | `cp -a <upstream>/skills/*/ .ai/skills/addyosmani-agent-skills/upstream/` (verbatim, no edits) |
| File count | 55 |
| Tree SHA-256 | `adcf962e00ff12931e7ef5e5aa66792fd44c42349dc9cbb7c5aeeba81f6a1a57` |

Tree SHA-256 is computed as SHA-256 over the newline-joined, sorted `sha256  relative/path`
lines for every file under `upstream/`.

## Deliberately not vendored

The upstream repository also carries `hooks/`, `commands/`, `.claude/`, `.agents/`, `.gemini/`,
`.opencode/`, `.codex-plugin/`, per-host mirrors, `agents/` personas, the root `references/`
sync source, `scripts/` validators, `evals/`, `docs/`, `README.md`, `AGENTS.md` and `CLAUDE.md`.
These are host integration, personas or repository tooling, not skill payload. The vendored
`skills/` directories already include their own `references/shared/` and `scripts/` copies where
upstream ships them, so the method text is self-contained.

The repository's existing `.agents/skills/` mirror and `skills-lock.json` are separate host
tooling pinned at an older commit (`e997ac5`). They are not replaced or re-synced by this vendoring
and are not an authorized instruction source.

## Per-skill checksums

| Skill | Files | `SKILL.md` SHA-256 |
|---|---|---|
| `accessibility-engineering` | 3 | `75890ff5b6ec110606d023905a2905294b5fd87de60ae7b5f675099ee24dcebe` |
| `api-and-interface-design` | 1 | `cc5e2166c484b2c297e8253f56e7525e5031f81d66101ca4e760ef378ea6bad0` |
| `browser-testing-with-devtools` | 1 | `16375691721c2dd26b36037d2090509ea5c10628f336161a591900e25ca3fd00` |
| `ci-cd-and-automation` | 1 | `db0d56d0c442442cc63bf7bc746ec71229535537e1c836309dfe5ece7c273b36` |
| `code-review-and-quality` | 4 | `56a436f56ccc9863081f57ea779f7a8c5b043eab13c3031240d23582d849313d` |
| `code-simplification` | 1 | `e13b433345e6bf425c3625442ac1b3507b371c18d7ea3e3db822da7a7f742a29` |
| `constraint-driven-development` | 3 | `4b8934e4026745ae663dbe80150230f2bbcdbb3dec49a6fbcaef23e07f34b22a` |
| `context-engineering` | 2 | `aaa46e0956c9c46a303772134fde44aab75db05a36b851b0b72526fb545650a7` |
| `debugging-and-error-recovery` | 2 | `1d3cf0730acb9d03f924689c9cde5f4f1afdc3d05cc6153a5e318299f8aa8db4` |
| `deprecation-and-migration` | 1 | `1896d7db836fc067e2856739664db9ff5bb642526fdff2126d08ec0d588da4b7` |
| `documentation-and-adrs` | 1 | `e346deb22a9aa12f1983663a8c36b463f6a3ab4281d9005f3a03f86b99e5cad9` |
| `doubt-driven-development` | 2 | `f2f381941259630dde8163c7a1640b04b8a4675f0b25d3db3cf7e73abc4c64f8` |
| `frontend-ui-engineering` | 2 | `f433fd2f53ed5310855e6c4135a0ba073818f2266e92f64b4ad561da046ff21a` |
| `git-workflow-and-versioning` | 2 | `eda099c54b9fd33ae280b315dba346d6ef56f3cba93f5f1940b71888ef794dd1` |
| `idea-refine` | 5 | `c226c1cd369bef2671073f5fd1f4108731691f725ef28f8c8c01d247c214d0c3` |
| `incremental-implementation` | 2 | `91364c5768309c0787a17f017de877cab40d199f1c2f320b007fc1f05188da72` |
| `interview-me` | 1 | `ace4b675999bb504593d572e0f73f3d7e803ad6fddf318445598c82c11939db2` |
| `observability-and-instrumentation` | 2 | `34a1c3889dfd2558692fcbf1ada020e71f41116722e30c1a7dbeb6268953d4cc` |
| `performance-optimization` | 3 | `4faf8222e2f1adf55458501bb3ab16fee81b229041421a8b733feb545af26853` |
| `planning-and-task-breakdown` | 2 | `79a81f25f4e32ad94fb654e6fa85f63cc69455f1ff2edc8704647d4e0d6c23e1` |
| `security-and-hardening` | 3 | `61eb8050566ffab5ab0f891c247cacae615f685b83f0d9e02283561761ea692b` |
| `shipping-and-launch` | 5 | `ba569d7e9252c3c946794fd310dff3adc5361ba16e8062a03a8ae73a9fe84b08` |
| `source-driven-development` | 1 | `36d95022095067b424c533041132e03577be99d4eb8165d30d76f1bb719e04c8` |
| `spec-driven-development` | 1 | `516eaa5fbe8b1dd2e3a675f0a4361443d3828c41aec04750ae4b3143bb4f82ed` |
| `test-driven-development` | 2 | `e091e4569a448c03bce50e2eef565f10c04a24d58392b454ae625804132f2ac0` |
| `using-agent-skills` | 2 | `64480af1093a735cc8844ffe6157295a7920c4d5e4160b7c1967098a4545c5f3` |

## Checker treatment

`upstream/` is verbatim upstream content. It is excluded from the authored-document line limit and
from the local-link checker by the generic `.ai/skills/*/upstream/` rule, the same way the other
vendored libraries are excluded. Project-authored files in `.ai/` — including this file,
`README.md` and all other `.ai/*.md` documents — stay subject to both checks.

## Update procedure

1. Review the intended newer upstream commit for changes that conflict with SGSCTR governance,
   security rules, approval gates or the verified technology stack.
2. Replace `upstream/` verbatim with the 26 `skills/` directories. Do not hand-edit vendored files
   and do not add hooks, commands or personas.
3. Recompute the tree hash and per-skill `SKILL.md` hashes; update this file and `README.md`.
4. Run `python3 scripts/ai_context_index.py`, then the governance, index, line-limit, link and
   integrity checks; record exact results.
5. Keep SGSCTR governance authoritative; a vendored update does not change approval or release
   status.
