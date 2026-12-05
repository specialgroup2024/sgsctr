# Curated project change log

Append-only record of material repository/governance state changes. Detailed evidence remains in the linked canonical records.
## 2026-11-17 — INV-03/INV-04 PostgreSQL integration evidence and test harness
- Repository event: commits on branch `feat/inv04-stock-transfer-requests` adding forward migration `PharmacyStockTransferLocationCheck` (`CK_StockTransferRequests_DifferentLocations`) and a Testcontainers.PostgreSql 4.17.0 integration suite (disposable postgres:18-alpine; the owner's configured database is never touched by tests).
- Runtime evidence: the owner's local Compose stack was rebuilt from the branch; API startup auto-applied all migrations to `sgsctr_dev` (17 rows in `__EFMigrationsHistory`, including the INV-03 ledger and INV-04 transfer migrations). Read-only psql inspection confirmed the three inventory tables and constraints; `/health/ready` returned HTTP 200 with both contexts connected. Local Development observation only — not production migration, not release evidence.
- Test evidence: 164/164 passed (`dotnet test Sgsctr.slnx --configuration Release`), including 9 new integration tests covering migration apply, constraint presence, constraint rejections, restrict and cascade deletes. Build 0 errors; `has-pending-model-changes` clean.
- Dependency note: Testcontainers.PostgreSql 4.17.0 was added after the owner's "implement missing" instruction following the audit that flagged the harness authorization requirement. It is a test-only dependency.
- Approval status: unchanged. Q12/Q13, Q33, Q53, security review and release gates remain open; no posting, valuation or production use was enabled.
- Canonical documents updated: [current state](current-state.md); deliberation addendum in .ai/roles/inv04-stock-transfer-requests-deliberation.md.
## 2026-11-17 — SDK pin fact reconciliation
- Repository evidence: owner commit `e685aa3` ("fix", 2026-11-16) changed global.json from SDK 10.0.403 to 10.0.115.
- Correction: current-state.md and architecture/system-context.md previously stated the pin as 10.0.403; both now record 10.0.115 with the commit reference. global.json remains authoritative.
- No approval, release or dependency-policy decision is implied; the pin change was made by the owner.
## 2026-11-17 — INV-04-02 draft-only stock transfer requests (branch feat/inv04-stock-transfer-requests)
- Repository event: commits `5c184f2` and `3497632` on branch `feat/inv04-stock-transfer-requests`, based on master merge commit `1965a609fb18023e4c958623b8adbfbf54f272af` which contains the owner's direct `phase02`/`phase INV03 execute`/`INV-04-01` commits.
- Implementation: additive migration `20261117140845_PharmacyStockTransferRequests` with regenerated snapshot; Draft-only transfer request endpoints (create/list/detail/submit/send-for-approval/approve/reject/cancel); `CanSendForApproval` and `AreLocationsDistinct` state-machine rules; separation of duties on approve/reject; 43 new rule tests. Approval creates Draft StockMovement rows only; no posting or balance effect.
- Technical validation: verified locally — build 0 errors, tests 155/155, `has-pending-model-changes` clean. Migration not applied to any database; PostgreSQL integration, BFF/UI coverage, CI and runtime evidence remain outstanding.
- Approval status: unchanged. Q12/Q13, Q53, security review and release gates remain open; the merge of the owner's phase commits and this branch do not approve costing, posting or production use.
- Canonical documents updated: [current state](current-state.md); deliberation record .ai/roles/inv04-stock-transfer-requests-deliberation.md.
## 2026-11-16 — AI context integrity acceptance (PR #81)
- Repository event: PR #81 merged to master at ef831fc7878ffa5229ad18310fb41a790e1cf893.
- Implementation: deterministic context manifest/index, repository-relative link checking and regression-test coverage are present on master.
- Technical validation: BLOCKED. CI jobs showed no assigned runner or visible steps; exact checked-in regression tests and full-tree checks were not executed from a clean checkout. Equivalent isolated fixture 3/3 is limited evidence, not full acceptance.
- Business/professional approvals: unchanged; no approval was granted by merge.
- Canonical detail: [AI context technical acceptance](../delivery/ai-context-index-technical-acceptance.md).
## 2026-11-16 — AI context documentation completion proposal (PR #82)
- Branch: docs/complete-ai-context-docs; PR: https://github.com/specialgroup2024/sgsctr/pull/82.
- Six empty project documents populated; root instruction ownership separated; machine-readable minimum-load profiles added.
- Generated context manifest/index updated to 132 source Markdown documents and zero empty placeholders at the branch head recorded in PR #82.
- This is an open documentation PR, not a merge or technical acceptance. Full-tree checks remain unrun.
- Business, professional, security/privacy and production-release approvals unchanged.
## 2026-11-25 — Pharmacy Group Option B boundary matrix

- Owner decision: PHARM-OWN-002 selects four independent operational modules (Regular Medications, Chemotherapy Drugs, Medical Supplies and Cosmetics), with module-level management financial records/reporting and group-level oversight/consolidation.
- Evidence snapshot: master commit `94236489089407e598cd68ead41ee7454c47c3e8`; source inspection found generic catalogue/family proposal, supplier and receipt drafts, stock movement ledger and stock-transfer request APIs. Movement/transfer approval remains draft-only and no posting/dispatch/receipt effect was evidenced in inspected routes.
- Reconciliation: current-state addendum corrects the earlier 2026-11-16 snapshot where it said no ledger/transfer artifacts existed on master. Five provisional product-family labels do not equal the four selected modules.
- Canonical matrix: [Pharmacy Group four-module boundary matrix](../domain/pharmacy-four-module-boundary-matrix.md); per-task deliberation: [role selection](../roles/phase0-pharmacy-four-module-boundary-matrix.md).
- Open decisions Q58-Q65 record shared supplier, site/module ownership, inter-module transfers, taxonomy, management accounting, costing and permissions. No application code, database schema, migrations, operational rules, stock posting, financial calculations or production configuration were changed. Local scripts, builds, tests and runtime checks were not run; repository evidence only.
## 2026-11-25 — Future 25 full legacy-to-Pharmacy reconciliation baseline

- Source: owner-designated read-only `futher_md/` corpus (12 files); recovered SQL Anywhere DDL contains 321 tables, 475 FK clauses, 36 indexes and one view. The DDL is transaction-log recovery, not an authenticated live catalog export.
- Added complete table-name/disposition register, 5,068-column inventory, complete FK register, 36-index and one-view inventories, 46-row first-pass source-to-target field mapping, and 17-family workflow/capability mapping under `.ai/delivery/future25-legacy-*`; main record preserves [O]/[I]/[U] confidence boundaries.
- Compared source evidence with current `AppDbContext`, Pharmacy API, UI and tests. Confirmed partial catalogue, supplier-draft, receipt-draft, stock movement/transfer and regulatory foundations; full purchasing/PO, dispensing/claims, GL/costing, payroll and fixed-assets workflows are not evidenced as implemented.
- Updated Pharmacy boundary matrix, Q66 status, AI context entrypoint and context manifest. Option B remains the selected four-module model; non-Pharmacy legacy families are not automatically in scope. No application code, schema, migration, operational rule, financial posting, stock effect or production configuration changed. No local scripts, build, tests, database or VM checks were run; GitHub source inspection only.
- Branch: `feat/future25-full-pharmacy-reconciliation-2026-11-25`. PR pending. PR #105 governance/source-authority change is already merged to master.
## 2026-11-25 — Documentation line-limit scope aligned with immutable legacy evidence

- Initial PR workflow run found that `scripts/check_markdown_line_limit.py` scanned all Markdown, including the owner-designated read-only `futher_md/` source corpus (multiple source documents exceed 200 lines).
- Root `AGENTS.md` now limits the rule to maintained project documentation. The checker excludes only the root `futher_md/` evidence corpus and generated `.ai/index.md`; regression tests verify that long legacy/generated evidence is exempt while long maintained Markdown still fails.
- No source file under `futher_md/` was changed. GitHub Actions rerun is pending; do not claim the correction passed until the new run completes.
## 2026-11-26 — Full Future 25 source-to-SGSCTR current-code reconciliation

- Corrected the source inventory: `futher_md/` contains exactly 12 files, not 13.
- Added a 321-table disposition register, five column-disposition CSVs covering all 5,068 columns, a 475-FK disposition register and a 22-workflow reconciliation matrix.
- Inspected current AppDbContext/EF model snapshot, pharmacy catalogue/supplier/receipt/stock/transfer/regulatory API extensions, relevant web workspaces and rule/PostgreSQL integration test sources.
- Confirmed Option B remains selected but the current generic catalogue and stock/transfer models do not yet enforce independent module ownership. Receipt drafts and transfer approvals remain non-posting; no full PO, dispensing, claims, GL or cost-center workflow was evidenced.
- Full record: [Future 25 full SGSCTR reconciliation](../delivery/future25-full-sgsctr-reconciliation.md). First-pass dispositions are not semantic approval; runtime, individual report/DataWindow lineage, migration and professional decisions remain open.
- No application business code, schema, migration, financial policy, posting behavior or production configuration changed; a CI workflow-only change removes the VM-specific `network: host` build entitlement from the ephemeral GitHub-hosted runner workspace.
- PR #108 CI evidence: documentation integrity passed; Release build passed; 164/164 tests passed; both EF pending-model-change checks passed. Compose smoke startup initially failed before container creation because BuildKit denied `network.host`; a CI-only default-network workaround was committed, but the rerun remains unverified. No local VM runtime test was run.
- Work branch: `feat/future25-semantic-reconciliation-phase0-2026-11-26`.
## 2026-12-02 — Transfer draft lifecycle UI, read hardening and web typecheck fix

- Fixed the duplicate `Select unit` key in `web/lib/i18n/messages.ts` that made `tsc --noEmit` (and thus web CI) fail on master after commit `521e1d8`.
- Restricted pharmacy stock-transfer list/detail reads to the existing Administrator policy, matching receipt-draft reads; added `StockTransferAccessRules` and 3 unit tests. Read scoping by location remains pending Q22/Q64.
- Added BFF list/detail/action proxies (allowlisted actions, UUID validation, same-origin POST) and extended the Stock Transfers workspace with status filtering, line detail and the existing draft lifecycle transitions. Approval remains draft-movement only; no stock effect.
- Added EN/AR strings for the new UI and ignored `node_modules`/`.next`/`*.tsbuildinfo` in `.gitignore`.
- Verification: Release build 0 errors; 167/167 tests; web typecheck and production build passed; i18n and AI governance passed; context index regenerated.
- Pre-existing documentation-check failures were observed, not introduced: `.agents/skills/**` (committed in `7883222`) exceeds the Markdown line limit and has 4 unresolved anchors; `scripts/check_markdown_line_limit.py` also scans untracked `.opencode/**`. No checker was weakened; an owner scope decision is required.
- Evidence: [Pharmacy transfer draft lifecycle UI](../delivery/pharmacy-transfer-draft-lifecycle-ui.md).
## 2026-12-02 — HTTP authorization tests and transfer paging fix

- Added test-only `Microsoft.AspNetCore.Mvc.Testing` 10.0.4, a `public partial class Program` marker, and a Testcontainers-hosted HTTP fixture with a deterministic test authentication scheme.
- New tests verify the transfer list endpoint denies anonymous (401) and non-Administrator (403) callers and serves an Administrator (200).
- The test exposed a real defect: non-nullable `int page, int pageSize` made both query parameters mandatory, so the UI request returned HTTP 400. Parameters are now nullable with page 1 / 50 defaults.
- Suite now passes 170/170. Identity bearer login is not exercised by the fixture and remains untested.
## 2026-12-02 — Multi-line transfer drafts and versioned draft editing

- Added `StockTransferRequest.Version` as an optimistic-concurrency token with additive migration `20261202123434_StockTransferRequestVersion` (existing rows default to 1); `has-pending-model-changes` reports no drift.
- Added `PUT /api/v1/pharmacy/inventory/stock-transfers/{id}`: Draft-only, version-checked replacement of locations, reason and lines; returns 409 for stale or post-submission edits, audits `StockTransferRequestUpdated` and keeps stock effects at zero.
- Extracted shared create/update validation into `ValidateDraftInputAsync`; list/detail responses now include `version`.
- BFF supports PUT on the detail route; the UI composes 1-50 lines and can edit Drafts, with EN/AR strings and a transfer-specific line grid.
- Tests: create → edit (version 1→2, two lines) → stale edit 409 → submit → edit-after-submit 409. Suite passes 171/171; web typecheck, production build and i18n checks pass.
- EF model parity rechecked. No posting, dispatch, receipt or valuation behavior changed.
## 2026-12-02 — Local Development runtime verification of the transfer workspace

- Rebuilt `sgsctr-api`/`sgsctr-web` from `feat/pharmacy-transfer-draft-lifecycle-ui` and recreated the compose services over the existing PostgreSQL 18 volume.
- Startup applied migration `20261202123434_StockTransferRequestVersion`; `__EFMigrationsHistory` now has 19 rows; API `/health/ready` healthy before web.
- Playwright (Chromium 140) exercised `/pharmacies/inventory` → Stock transfers in EN desktop, AR/RTL desktop and EN 390px mobile: draft create, edit to version 2, detail panel; no console errors, no horizontal overflow.
- Database assertions: latest request `Draft`/`Version 2`; 0 `StockMovements` linked to transfer requests; `StockTransferRequestCreated` and `StockTransferRequestUpdated` audit rows present.
- Development-only seeded catalogue/unit/draft records remain in the local database. No merge, release or production deployment occurred.
## 2026-12-02 — Q67 closed: documentation checks scoped to project documentation

- Owner direction executed: the line-limit and local-link checkers now skip vendored agent-host tooling — top-level dot-directories other than `.ai/` and `.github/`, plus `skills/` and `data/`; the line limit also skips the gitignored `nuget-seed/` cache.
- Added regression tests: a 260-line `.agents` file and a broken `.agents` link are skipped, while a long or broken `.ai` document still fails.
- Recorded the decision in `AGENTS.md`, the integrity policy, repository policy decisions and Q67; regenerated the context index. Both documentation checks pass; the index still inventories all tracked Markdown.
- No skill file was edited, deleted or re-tracked. CI is expected to go green on the next documentation run; that run is not yet observed.
## 2026-12-02 — Committed transfer browser smoke test and CI workflow repair

- Added `web/transfer-smoke.mjs`: self-seeding Playwright check for the transfer workspace (create, edit, detail, EN/AR/RTL, overflow) that works with authentication enabled or disabled.
- Wired it into `.github/workflows/dotnet-foundation.yml` with screenshot artifact upload; it passed against the local rebuilt stack.
- Found and repaired pre-existing corruption in that workflow: HEAD content was invalid YAML (truncated BuildKit/Start step and a duplicated `appdbcontext-model-parity-diagnostic` job), so Actions could not schedule it. The file now validates as two jobs with all runtime steps intact. First real CI run remains unobserved.
- No application behavior changed by the workflow repair.
## 2026-12-02 — CI run reveals and fixes authentication-enabled login blocker

- PR #122 triggered the repaired workflow; documentation and web-quality jobs passed, the new stack step succeeded, and the run failed in the pre-existing RTL sign-in step.
- Root cause: the app-wide fallback policy also covered the Identity API credential endpoints, so `/api/v1/auth/login` returned 401 whenever `Authentication:Enabled=true`. Local Development runs with authentication disabled, which masked the defect.
- Fixed by marking the seven credential endpoints anonymous via a route-group convention; `/auth/me` and `/auth/manage/*` remain protected.
- Added a metadata regression test (172/172 pass). Verified locally with an auth-enabled stack: login 200 + Bearer, anonymous `/me` 401, authenticated `/me` 200, anonymous transfers 401; browser smoke passed with authentication enabled and disabled.
- CI rerun on this fix is pending.
## 2026-12-05 — Vendored Superpowers method library (no plugin)

- Vendored `obra/superpowers` v7.0.2 at commit `22f0b463e7a5e579904dd6211a520321035526f7` verbatim under `.ai/skills/superpowers/upstream/`: 15 skill directories, 80 files, MIT. Source, retrieval date, file count, tree hash and per-skill checksums recorded in `PROVENANCE.md`.
- Did not install the OpenCode/Claude plugin; its always-on bootstrap would inject external instructions and conflict with `.ai/governance/ai-agent-source-authority.md`. No OpenCode configuration was changed.
- Added the `engineering_methods` profile and the governed index `.ai/skills/superpowers/README.md`; updated source-authority, skill-governance, `.ai/README.md`, `AGENT.md` and `AGENTS.md`.
- Added a path-specific vendored-upstream exclusion to the line-limit and link checkers plus two regression tests; project `.ai` documents remain enforced.
- Verification: `check_ai_governance.py` passed; `ai_context_index.py --check` passed after regeneration; `check_markdown_line_limit.py` passed; `check_markdown_links.py` passed (472 local links, 10 external not fetched); `test_ai_context_integrity.py` 8/8 passed. No application code, schema, migration, product rule or approval status changed.
## 2026-12-05 — Vendored Matt Pocock skills library (no plugin)

- Vendored `mattpocock/skills` at commit `4536c43243015826ff5a107fa6379f3f2419ae6c` (plugin v1.3.2) under `.ai/skills/mattpocock-skills/upstream/`: the 27 promoted skills from `.claude-plugin/plugin.json` only (20 engineering, 7 productivity), 79 files, MIT. Source, retrieval date, file count, tree hash and per-skill checksums recorded in `PROVENANCE.md`.
- Did not install the plugin; its automatic skill discovery would inject external instructions and conflict with `.ai/governance/ai-agent-source-authority.md`. No OpenCode or Claude configuration was changed.
- Added the library index to the existing `engineering_methods` profile; generalized the vendored-upstream rule in source-authority and skill-governance, and updated `.ai/README.md`, `AGENT.md` and `AGENTS.md` to `.ai/skills/*/upstream/`.
- Generalized the line-limit and link-checker exclusion from the single `superpowers/upstream` path to any `.ai/skills/*/upstream/`, with two new mattpocock regression tests; project `.ai` documents remain enforced.
- Verification: `check_ai_governance.py` passed; `ai_context_index.py --check` passed after regeneration; `check_markdown_line_limit.py` passed; `check_markdown_links.py` passed; `test_ai_context_integrity.py` 10/10 passed. No application code, schema, migration, product rule or approval status changed.
## 2026-12-05 — Vendored Andrej Karpathy guidelines library (no plugin)

- Vendored `multica-ai/andrej-karpathy-skills` at commit `2c606141936f1eeef17fa3043a72095b4765b9c2` (plugin v1.0.0) under `.ai/skills/andrej-karpathy-skills/upstream/`: 1 skill, 1 file, verbatim. Source, retrieval date, file count, tree hash and checksum recorded in `PROVENANCE.md`.
- Did not install the plugin; exposing the guideline in every session would conflict with `.ai/governance/ai-agent-source-authority.md`. No OpenCode or Claude configuration was changed.
- Added the library index to the existing `engineering_methods` profile; updated `.ai/README.md`, `.ai/governance/ai-agent-source-authority.md`, `.ai/governance/skill-governance.md`, `AGENTS.md` and policy decisions.
- Upstream declares MIT in `README.md` and `.claude-plugin/plugin.json` but ships no standalone LICENSE file; the licence is recorded as declared without fabricating text or a rights holder.
- The generic `.ai/skills/*/upstream/` line-limit and link exclusion already covered the new library; no checker or test change was required.
- Verification: `check_ai_governance.py` passed; `ai_context_index.py --check` passed after regeneration; `check_markdown_line_limit.py` passed; `check_markdown_links.py` passed (547 local links, 10 external not fetched); `test_ai_context_integrity.py` 10/10 passed. No application code, schema, migration, product rule or approval status changed.
## 2026-12-05 — Vendored Ponytail method library (no plugin, no hooks)

- Vendored `DietrichGebert/ponytail` at commit `ebd8654c2c627f721eb8f9c0d1bd4090a29f9e10` (plugin v5.3.3) under `.ai/skills/ponytail/upstream/`: the six plugin skills, 6 files, verbatim. Source, retrieval date, file count, tree hash and per-skill checksums recorded in `PROVENANCE.md`.
- Did not install the plugin: its hooks, slash commands, persistent mode/level state and telemetry (local CSV plus optional webhook) would inject behavior and write state outside the repository. No OpenCode or Claude configuration was changed.
- Recorded that "ponytail mode", levels, flag files and session persistence are inactive, and that "smallest complete change" is subordinate to authorization, validation, security, audit logging, money precision, required error handling, tests and approvals.
- Added the library index to the existing `engineering_methods` profile; updated `.ai/README.md`, `.ai/governance/ai-agent-source-authority.md`, `.ai/governance/skill-governance.md`, `AGENTS.md` and policy decisions.
- `ponytail-gain` recorded as an upstream benchmark scoreboard, not SGSCTR evidence.
- Verification: `check_ai_governance.py` passed; `ai_context_index.py --check` passed after regeneration; `check_markdown_line_limit.py` passed; `check_markdown_links.py` passed (565 local links, 10 external not fetched); `test_ai_context_integrity.py` 10/10 passed. No application code, schema, migration, product rule or approval status changed.
## 2026-12-05 — Reverted vendored Andrej Karpathy library

- Owner directed that commit `b0759ce` not be published. It was already on `origin/master`, so the change is reversed by a new forward commit instead of rewriting shared history.
- Removed `.ai/skills/andrej-karpathy-skills/` and its `engineering_methods` entry; removed its references from `AGENTS.md`, `.ai/README.md`, `ai-agent-source-authority.md`, `skill-governance.md` and the policy-decision section. The original `b0759ce` change-log entry is retained as history; `superpowers`, `mattpocock-skills` and `ponytail` remain vendored and unchanged.
- Verification: `check_ai_governance.py` passed; `ai_context_index.py --check` passed after regeneration; `check_markdown_line_limit.py` passed; `check_markdown_links.py` passed (565 local links, 10 external not fetched); `test_ai_context_integrity.py` 10/10 passed. No application code, schema, migration, product rule or approval status changed.
## 2026-12-05 — Vendored Addy Osmani agent-skills library (no plugin)

- Vendored `addyosmani/agent-skills` at commit `57d90c8b288b6d87787e6451f24af6e095ef4488` (plugin v0.6.19) under `.ai/skills/addyosmani-agent-skills/upstream/`: all 26 skill directories, 55 files, verbatim. Source, retrieval date, file count, tree hash and per-skill checksums recorded in `PROVENANCE.md`.
- Did not install the plugin; auto-exposing 26 skills plus commands and hooks would conflict with `.ai/governance/ai-agent-source-authority.md`. No OpenCode or Claude configuration was changed.
- Vendored each skill's own `references/shared/` and `scripts/` copies; commands, hooks, personas, per-host mirrors, root `references/`, validator scripts, `evals/` and docs are not vendored.
- Recorded that the pre-existing `.agents/skills/` mirror and `skills-lock.json` stay tooling-only at their older pin (`e997ac5`) and are not an authorized instruction source; the `.ai` copy is the governed reference. The library index was added to `engineering_methods`, and `.ai/README.md`, source-authority, skill-governance, `AGENTS.md` and policy decisions were updated.
- Verification: `check_ai_governance.py` passed; `ai_context_index.py --check` passed after regeneration; `check_markdown_line_limit.py` passed; `check_markdown_links.py` passed (618 local links, 10 external not fetched); `test_ai_context_integrity.py` 10/10 passed. No application code, schema, migration, product rule or approval status changed.
## 2026-12-05 — Vendored Graphify library (no plugin, no hooks)

- Vendored `Graphify-Labs/graphify` at commit `32836e2b92d7e5e65f709f6d920e4c13af5e59f6` (plugin v0.9.126, `v8` default branch) under `.ai/skills/graphify/upstream/`: `skills/graphify/` only, 9 files, verbatim, plus `LICENSE`, `LICENSE-MIT` and `NOTICE`. Source, retrieval date, file count, tree hash and per-file checksums recorded in `PROVENANCE.md`.
- Did not install the plugin: it registers `PreToolUse` (`Bash|Grep`, `Read|Glob`) and `SessionStart` hooks, declares an `uvx ... graphify-mcp` server, and writes `graphify-out/` into the scanned tree. No package was installed and no OpenCode or Claude configuration was changed.
- Recorded that the skill's "graphify query first" routing override is inactive, that `add <url>`, multi-repo cloning and `--neo4j-push`/`--falkordb-push` need authorization, and that `graphify-out/` artifacts must not be committed.
- Noted that upstream's `v1.0.0` tag is on `main`/`v1`/`v2` while the plugin manifest lives on `v8` at 0.9.126, so the pin follows the manifest branch. The library index was added to `engineering_methods`, and `.ai/README.md`, source-authority, skill-governance, `AGENTS.md` and policy decisions were updated.
- Verification: `check_ai_governance.py` passed; `ai_context_index.py --check` passed after regeneration; `check_markdown_line_limit.py` passed; `check_markdown_links.py` passed (642 local links, 10 external not fetched); `test_ai_context_integrity.py` 10/10 passed. No application code, schema, migration, product rule or approval status changed.
## 2026-12-05 — Vendored Understand Anything library (no plugin, no hooks)

- Vendored `Egonex-AI/Understand-Anything` at commit `b232f356446295e4eaa05b9b285e08ce5cd5e8a0` (plugin v2.9.8, 19 commits after tag `v2.9.8`) under `.ai/skills/understand-anything/upstream/`: all 9 skill directories, 70 files, verbatim, plus `LICENSE`. Source, tag distance, retrieval date, file count, tree hash and per-skill checksums recorded in `PROVENANCE.md`.
- Did not install: `install.sh`/`install.ps1` symlink into host skill directories and clone into `~/.understand-anything-plugin`; `hooks/hooks.json` runs `PostToolUse`/`SessionStart` Node scripts; skills require `pnpm install`/build and write `.ua/`. No hook, package, build or host config change was made.
- Recorded that `--auto-update` and the stale-graph hooks are inactive, that `.ua/`/`.understand-anything/` artifacts must not be committed, and that `understand-figma` (`FIGMA_TOKEN`, outbound `api.figma.com`) and `understand-dashboard` (local server plus printed token) need authorization and token hygiene.
- Recorded that `understand-knowledge` may read `CLAUDE.md`/`AGENTS.md` as schema but must not rewrite the guide trio, and that `.understandignore` generation is a configuration change. The library index was added to `engineering_methods`, and `.ai/README.md`, source-authority, skill-governance, `AGENTS.md` and policy decisions were updated.
- Verification: `check_ai_governance.py` passed; `ai_context_index.py --check` passed after regeneration; `check_markdown_line_limit.py` passed; `check_markdown_links.py` passed (703 local links, 10 external not fetched); `test_ai_context_integrity.py` 10/10 passed. No application code, schema, migration, product rule or approval status changed.
## 2026-12-05 — Vendored claude-mem library (no plugin, no capture)

- Vendored `thedotmack/claude-mem` at commit `b1887292f0eb8026d74f7c23f32c1ca879291e70` (plugin v17.2.4, 1 commit after tag `v17.2.4`) under `.ai/skills/claude-mem/upstream/`: all 30 skills, 96 files, verbatim, plus `LICENSE` and `NOTICE`. Source, tag distance, retrieval date, file count, tree hash and per-skill checksums recorded in `PROVENANCE.md`.
- Did not install: `hooks.json` starts a Bun `worker-service.cjs` on six lifecycle events, `.mcp.json` starts `mcp-search`, and the service stores observations under `~/.claude-mem`. No hook, MCP server, package, memory database or host configuration was added.
- Recorded the privacy boundary: no observation capture; `agent-cost-report` reads `~/.claude/projects/**/*.jsonl` and can spend with `OPENROUTER_API_KEY`; `screenpipe` reads desktop screen/audio history; `cloud-sync` uploads prompts/observations to `cmem.ai` and writes a token to `~/.claude-mem/settings.json`; `wowerpoint` installs `notebooklm-py` and uploads to NotebookLM. Each needs explicit authorization.
- Recorded that `release`, `build-and-release`, `version-bump` and `childhood` are upstream-maintainer workflows that never apply here, and that `babysit`, `oh-my-issues` and `standup` must not comment, label, redirect or merge on GitHub without authorization. The library index was added to `engineering_methods`, and `.ai/README.md`, source-authority, skill-governance, `AGENTS.md` and policy decisions were updated.
- Verification: `check_ai_governance.py` passed; `ai_context_index.py --check` passed after regeneration; `check_markdown_line_limit.py` passed; `check_markdown_links.py` passed (751 local links, 10 external not fetched); `test_ai_context_integrity.py` 10/10 passed. No application code, schema, migration, product rule or approval status changed.
## 2026-12-05 — Phase 0 evidence reconciliation and Pharmacy Inventory CI correction

- Audited master base `b560739855767cb7317fd10886a44ba3a9d846be`: all 493 context manifest entries, paths and blob hashes matched; inspected agent-context/role-routing references resolved. Reconciled Pharmacy source: assurance and receiving observations persist, but are not decisions or stock posting; movements/transfers remain Draft; Option B module ownership is not explicit in inspected entities.
- Base CI: documentation passed; .NET build and 172/172 tests passed; application smoke failed because it expected conditionally rendered Approvals content in initial HTML.
- Branch `fix/phase0-smoke-and-memory-reconciliation-2026-12-05`: added Playwright navigation checks, API persistence round-trips for supplier assurance and receiving observations, workflow steps, current-state reconciliation and task-specific specialist record; regenerated context manifest.
- New CI checks are not yet verified. No local/VM/database runtime or professional review was performed. Approval status unchanged; no qualification, eligibility grant, stock posting, valuation or production use enabled.

## 2026-12-05 — Documentation integrity repair at `docs/future25-domain-ui-workflow-reconciliation-2026-12-05` base

- Repository evidence: at master base commit `1fdce76` the committed `.ai/CONTEXT_MANIFEST.json` and `.ai/index.md` were stale relative to that commit's own tree, so the CI step `python scripts/ai_context_index.py --check` failed at HEAD; the generated catalogue was regenerated (generator-only change, never hand-edited).
- The full local-link check also failed with four unresolved targets inside the read-only legacy corpus (`futher_md/migration/data/unified_docs/00_index.md` links to migration artifacts that were never committed). Because `futher_md/` is immutable legacy evidence, `scripts/check_markdown_links.py` now excludes that corpus from link guarantees, matching the exclusion already applied by `check_markdown_line_limit.py` and the AGENTS.md legacy-evidence policy. Project documentation remains enforced.
- Regression coverage: new test `test_link_checker_skips_read_only_legacy_corpus_but_still_checks_project_docs` in `scripts/test_ai_context_integrity.py`; the checker now honors an optional root argument consistent with the line-limit checker.
- Verification executed in this environment: `check_ai_governance.py` passed; `test_ai_context_integrity.py` 11/11 passed; `check_markdown_line_limit.py` passed; `ai_context_index.py --check` passed after regeneration; `check_markdown_links.py` passed (849 local links checked, 10 external not fetched). dotnet/node toolchains are not present here, so build/tests/typecheck remain Not Run in this environment; prior evidence for them is recorded above.
- Approval status unchanged: no application code, schema, migration, product rule or gate was modified; INV-PRO-001, INV-REG-001, INV-QLT-001, INV-ACC-001, INV-OWN-002, INV-SEC-001, INV-REL-001 and Q38/Q47-Q66 remain pending. No release or deployment was performed.
