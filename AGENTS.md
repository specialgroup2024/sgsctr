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
