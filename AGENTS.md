# Repository execution instructions

This file is intentionally limited to repository mechanics. Universal behavior/approval boundaries are in [AGENT.md](AGENT.md); context loading is in [.ai/README.md](.ai/README.md) and [.ai/agent-context.json](.ai/agent-context.json).

## Before editing
- Confirm repository, branch, commit and working-tree state.
- Read the machine-readable baseline, then select the task profile; do not load the entire documentation tree by default.
- Inspect affected source, callers, tests, migrations, configuration and deployment files.
- For legacy Pharmacy work, inspect relevant futher_md evidence, including builds/ and migration/ when present, and follow .ai/domain/future25-builds-and-migration.md.
- Map affected modules, APIs, data, UI, security, tests, docs, rollback and approvals.
- Preserve unrelated work; use focused branches and reviewable commits for multi-file changes.

## Legacy evidence handling
- futher_md/ is read-only. Do not edit, rename, delete or generate files inside it.
- Inventory build folders by provenance, path, file hashes, timestamps, module/library identity and observed differences. A newer timestamp or larger file does not establish the deployed/production baseline.
- Keep build-specific catalogues tied to the exact build manifest. Mark missing, inaccessible, divergent or unverified artifacts explicitly; do not merge evidence from different builds into one assumed application.
- For the 2026-12-05 migration evidence, distinguish Layer A (newest-per-module local unified reference set) from Layer B (functional union across six local folders and its 2,164-row feature register). Layer A is not a verified deployed build; Layer B is a coverage checklist, not proof every token is a live object.
- The migration notes identify six local folders, 590 PBD copies and 122 module names. The sp5 shortcut target, future_25 staging candidate and local unified set are divergent; the site owner must confirm the operational baseline. The 17-module 2026 copy and the 2013 inv_t2.pbl fragments have limited provenance/scope and must not be generalized to every module.
- Use migration/data/unified/ for the newer local union catalogue when present; mark the older migration/data/ catalogue as historical. Keep the 14-new and 11-older-only screen differences visible for SME decisions. Counts and names remain static token evidence until screen walkthroughs.
- Keep schema snapshots separate: the root future25_schema.sql recovery (321 tables / 5,068 columns / 475 FKs) and migration data/schema/ / PostgreSQL draft (315 tables / 4,997 columns / 473 FKs) are not interchangeable. Reconcile source lineage and differences before any target mapping.
- Read migration/05–14 as decision-support only. Never run the PowerShell scripts, generated SQL, DDL, ETL, validation or runbook commands as part of an SGSCTR task. Do not use their phase labels as authorization.
- Treat futher_md/migration/ as draft decision-support. Its generated PostgreSQL DDL, ETL order, SQL scripts and runbook commands describe the legacy conversion investigation, not authorized SGSCTR migrations.
- Before data migration, require an authorized source snapshot, data classification, target-specific field/key mapping, transformation review, reconciliation criteria, rehearsal, rollback and explicit release approval. The recovered transaction-log schema is not proof of a live catalog or extractable production data.
- Never run legacy executables, connect to legacy production systems, attempt credential recovery, or transmit source data externally without explicit authorization and applicable security review.

## Implementation conventions
- Backend: ASP.NET Core/C# and EF Core/Npgsql. Confirm pins in global.json, project files and Directory.Packages.props.
- Database: PostgreSQL; inspect migration SQL and model snapshots.
- Web: Next.js/TypeScript; follow shared locale provider, BFF and design conventions.
- Mobile: React Native is direction; verify project/toolchain before claiming it exists.
- Keep module ownership explicit; use transactions and constraints for persistent invariants.
- Use fixed-precision decimal with explicit currency; never floating point for money.
- Use UTC timestamps and explicit source timezone where required.
- Authorize every API request server-side; default deny.
- Make retries idempotent. Never edit an applied migration; add a forward correction.
- Keep secrets and sensitive data out of Git/logs.
- Optional engineering methods are vendored verbatim at .ai/skills/*/upstream/ with provenance; load them only via engineering_methods, never as project policy. Ponytail, Graphify, Understand Anything and claude-mem hooks, commands, servers, capture and telemetry are not installed.

## Hidden repository configuration
- Keep only hidden paths with a verified project, build, security, or active-agent purpose: `.ai/`, `.agents/`, `.continue/`, `.github/`, `.dockerignore`, `.env.example` and `.gitignore`.
- `.ai/` is canonical SGSCTR context/governance; `.agents/skills/` is the tooling-only skill mirror; `.continue/skills/` is the retained Continue compatibility alias; `.github/` contains active GitHub automation and the Copilot bootstrap.
- Keep required Docker/environment/git files even though they are hidden. Never delete hidden files solely because their names begin with a dot.
- Do not add broad vendor-specific skill-symlink forests or empty host directories. Add a host adapter only when the platform is actually used, its supported instruction entry point is verified, and the adapter bootstraps canonical policy without duplicating it.
- Before removing a hidden path, inspect its contents, references, build/runtime usage and governance role. Preserve unknown or potentially active configuration until its purpose is established.

## Verification
- Add tests for changed behavior, failure paths, authorization and persistence.
- Run applicable build, tests, format/lint, EF parity, migration, documentation and security checks.
- Record exact command, environment, result and evidence. Runner not started = Blocked/Not Run.
- Validate machine-readable agent context, specialist routing, security policy and every referenced path:
  python scripts/check_ai_governance.py
- Regenerate/check context metadata after Markdown changes:
  python scripts/ai_context_index.py
  python scripts/ai_context_index.py --check
- Run Markdown line-limit and relative-link checks. Never claim a check passed unless executed.
- Keep maintained project Markdown below 200 lines (target 180). The read-only futher_md/ corpus and generated .ai/index.md are exempt from the authored-document line limit; the generated index remains subject to its generator check. Vendored upstream method trees and host/tooling mirrors remain excluded according to the integrity checker.
- Update current-state/open-questions/project-facts only when evidence requires it; do not duplicate one-off chat summaries.

## Release
Do not deploy or merge without explicit authorization. Follow .ai/delivery/release-and-rollback.md and the approval register. A successful build is not release approval.
