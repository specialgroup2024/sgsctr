---
name: pharmacy-inventory
description: Discover, design or implement approved pharmacy catalogue and inventory capabilities while preserving safety and professional approval gates.
---

# Workflow
1. Read the pharmacy-domain profile, Egyptian requirements/evidence registers and approval register.
2. Identify whether the task concerns catalogue, supplier, purchasing, receiving, batch/expiry, storage, stock, transfer, recall, costing, legacy build analysis or migration.
3. For legacy evidence, use .ai/domain/future25-builds-and-migration.md; inspect futher_md/builds/ and futher_md/migration/ only as read-only evidence and preserve build/source provenance.
4. Check the exact approved phase. INV-01 is generic Draft-only product identity, units/conversions and pharmacy-location reference metadata. Supplier intake/assurance and transactional stock workflows remain bounded by their exact approval records; do not infer wider authority.
5. For regulated attributes, retrieve current original Egyptian evidence and record source class, publication/effective date, applicability and coverage gaps.
6. Separate owner-provided facts, verified evidence, provisional proposals and qualified professional decisions.
7. Define tests for authorization, auditability, duplicate handling, unit conversions, concurrency and integrity within authorized scope.
8. Keep product activation, stock mutation, dispensing, recall disposition, valuation and production migration disabled until their specific gates are approved.

## Legacy migration guardrails
- A build inventory is not a production-baseline decision; compare hashes and module provenance and retain divergent branches separately.
- Recovered SQL Anywhere DDL, generated PostgreSQL DDL and ETL scripts are not executable SGSCTR migrations.
- Do not load legacy data until an authorized snapshot, approved mappings, privacy classification, reconciliation plan, rehearsal, rollback and release authorization exist.

## Guardrails
- Never make clinical decisions or invent storage/handling requirements.
- Do not infer product taxonomy, EPTTS applicability or site licensing from examples.
- A proposed field or AI evidence assessment is not pharmacist/regulatory approval.

## References
See roles/pharmacy-domain.md, the four-module boundary matrix, the Future 25 evidence guide, pharmacy inventory requirements and the approval register.
