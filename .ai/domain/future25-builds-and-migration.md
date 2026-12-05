# Future 25 build and migration evidence guide

## Purpose and authority
This guide governs how SGSCTR agents use the owner-designated legacy corpus. It is subordinate to root AGENT.md, AGENTS.md, the central approval register and current SGSCTR architecture. futher_md/ remains read-only.

## Source folders
- futher_md/builds/: intended build-specific artifacts and comparison evidence. At this repository inspection, no readable file was returned from this path. Treat its contents as unavailable until committed and accessible; do not claim a complete build inventory.
- futher_md/migration/: contains a migration README, numbered analysis documents and generated data. Its README describes a draft/decision-support package, not an approved execution plan.
- Root futher_md/ retains the previously inventoried legacy schema, module, UI, workflow, architecture and static-analysis artifacts.

## Build evidence protocol
For every discovered build, record source path/site, acquisition date, SHA-256, file size, timestamps, module/library identity, extraction method, comparison baseline and confidence. Keep each build's catalogue separate. A newer timestamp, larger binary, object-token delta or desktop shortcut is not proof that a build is the authoritative production baseline. Mark inaccessible artifacts and unresolved deployment identity as unknown. Never merge divergent build observations into a synthetic baseline.

## Migration evidence protocol
Treat futher_md/migration/ as an investigative blueprint. It documents SQL Anywhere-to-PostgreSQL type conversion, schema generation, data extraction/load, reconciliation, UI/domain reconstruction and phased cutover proposals. These are not SGSCTR-approved migration commands.
- The legacy schema was recovered from transaction-log evidence; it is not an authenticated live catalog or proof that production data can be extracted.
- Draft PostgreSQL DDL, generated SQL, ETL order, scripts and runbook commands must not be executed against SGSCTR databases.
- Do not assume the draft's source table counts or schema match later builds or the live production database.
- Do not attempt credential recovery, access a live legacy host, run executables or export data without explicit authorization and security review.

## SGSCTR migration gate
Before any legacy data migration, require:
1. Owner-confirmed source system/build and an authorized, immutable source snapshot or approved export.
2. Data classification, privacy/legal basis, scope and explicit exclusions.
3. Field/key/relationship mapping with source lineage, transformation, defaults, nullability and target constraints.
4. Review of ambiguous, sensitive, regulated, financial and unsupported records; quarantine rather than fabricate.
5. Target-specific schema/migration design aligned with current SGSCTR EF Core model and PostgreSQL conventions.
6. Repeatable dry-run, row counts, checksums, duplicate/orphan checks, date/quantity/money precision checks and business-balance reconciliation.
7. Tested rollback/recovery and owner plus applicable legal, pharmacy, quality, accounting, security and release approvals.

No data migration is authorized by the presence of a runbook, generated SQL, build folder or technical test. Do not migrate patients, claims, credentials, license/protection metadata or raw accounting/stock balances without separate explicit approval.

## Evidence status at inspection
- The root legacy corpus had a first-pass reconciliation covering 321 recovered tables, 5,068 columns, 475 foreign keys and 22 workflow comparisons. These are evidence dispositions, not semantic approvals.
- futher_md/migration/README.md was readable and describes the folder as draft/decision-support; its numbered documents include schema conversion, migration phases, verification/unknowns, gap analysis, runbook, domain model and build-drift reconnaissance.
- The migration notes report unresolved DBA/data extraction blockers and divergent application builds; production baseline and live-data availability remain unconfirmed.
- No readable file was found under futher_md/builds/ in this repository inspection. This is a visibility limitation, not proof that no local or external build artifacts exist.

## Required reporting
Report each artifact's exact path and evidence class. Distinguish observed static metadata, inferred behavior and unknown runtime behavior. State which build was inspected, what could not be inspected, and whether commands were merely documented or actually run. Keep business/professional approvals and operational activation pending unless the central register contains the exact approval.
