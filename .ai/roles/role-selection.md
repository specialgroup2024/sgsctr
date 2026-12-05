# Per-task dynamic specialist-selection record

Use for substantive work. This records competency perspectives actually selected and performed for one task; it is not a permanent role catalogue or proof that independent people/agents participated. Follow [dynamic specialist selection](../governance/dynamic-role-selection.md).

## Task context

- Task: Phase 0 governance/application evidence audit and follow-up CI correction.
- Date, repository and commit: 2026-12-05; `specialgroup2024/sgsctr`; audited base `b560739855767cb7317fd10886a44ba3a9d846be`; execution branch `fix/phase0-smoke-and-memory-reconciliation-2026-12-05`.
- Desired outcome: verify governance references, reconcile Pharmacy implementation/CI facts, correct conditional-tab smoke-test assumptions, and add repeatable supplier/receiving persistence checks.
- Affected ICT boundaries: GitHub Actions, Playwright browser automation, ASP.NET Core API, PostgreSQL persistence, Next.js Pharmacy Inventory UI, AI project memory.
- Business domain: Pharmacy Inventory; no new operating, accounting, clinical or regulatory rules.
- Evidence: source tree/files, manifest hashes, approval register, GitHub Actions run and job logs at audited commit.
- Limits: no local execution, browser run, owner VM/production access, or independent qualified review.

## Selection rationale

| Stable responsibility | Selected ICT/business profile | Task-specific question and why relevant | Evidence inspected / limits |
|---|---|---|---|
| Architect | AI governance and CI/test architecture | Are authority layers coherent and do tests match UI rendering lifecycle? | Root instructions, `.ai` context, workflow, UI; source review only |
| Devil's Advocate | QA and security | Could the new checks accidentally imply approval or enable posting? | API routes, draft entities, approval register; no security penetration test |
| Clueless Client | Pharmacy inventory operator / receiving user | Does a user reach Approvals and Receiving through visible navigation? | Workspace and component source; browser execution deferred to CI |
| Subject Matter Expert | ASP.NET Core, PostgreSQL/EF Core, Playwright | Can assurance and receiving observations be persisted and reloaded without stock effects? | Endpoint handlers, entities, workflow configuration; new CI smoke checks added, not yet run |
| Maestro | Technical synthesis and evidence governance | Which source facts supersede dated memory, and what remains unverified? | Manifest, source, Actions logs, approval register |

## Execution and deliberation

- Architect proposal: move tab-content assertions out of the initial server-rendered HTML curl check; exercise the Approvals tab via Playwright after a user click.
- Devil's Advocate challenge: test persistence using unique CI-only records and assert the eligibility request remains Blocked and receipt remains Draft/non-posting.
- Clueless Client finding: Approvals and Receiving are conditional tab contents; their presence in the page navigation does not mean their panels are in the initial HTML.
- SME revision: add a browser navigation smoke script and authenticated API persistence smoke script; keep tests scoped to technical persistence and state guards.
- Maestro synthesis: update canonical current-state and append-only change log; no approvals, professional decisions or business policy changes.
- Independent review: none. These are analytical competency lenses performed in one assistant context, not independent agents or qualified professionals.

## Evidence and handoff

| Selected lens | Sources inspected | Findings | Required action | Disposition |
|---|---|---|---|---|
| Architect / QA | `scripts/smoke-test.sh`, `.github/workflows/dotnet-foundation.yml`, `InventoryWorkspace.tsx`, `ApprovalRegister.tsx` | Initial HTML assertion incorrectly expected content from inactive Approvals tab | Browser-driven navigation assertion | Added to execution branch; CI pending |
| SME | Receipt and supplier assurance endpoint handlers/entities | APIs can persist observation and assurance work request; no posting/qualification decision | API persistence round-trip assertions | Added to execution branch; CI pending |
| Maestro | `.ai/memory/current-state.md`, approval register, Actions logs | Memory stale; CI build/tests passed but later smoke failed | Reconcile current state and preserve approval boundary | Documentation update added to branch |

- Missing essential competency: qualified pharmacist, Egyptian regulatory/legal reviewer, quality reviewer, accountant/costing adviser, security approver and release authority.
- Residual risks: no independent review; browser/API scripts not yet executed; runtime deployment remains unknown.
- Verification required: CI on this branch must pass the existing suite plus new Playwright and API persistence checks. Inspect logs and artifacts; do not infer success from workflow creation.
- Follow-up: resolve any CI failures, then request owner review of the PR. Do not merge or release based solely on this automated work.

## Approval and execution boundary

- Owner approval required: existing INV-OWN-001/PHARM-OWN-001/PHARM-OWN-002/INV-OWN-003/INV-OWN-004/INV-TECH-001 scopes only.
- Professional approvals required: INV-PRO-001, INV-REG-001, INV-QLT-001 and INV-ACC-001 remain pending.
- Security/release: INV-SEC-001 and INV-REL-001 remain pending.
- Work authorized now: test-only CI improvements and evidence/memory reconciliation.
- Must remain disabled/draft-only: stock posting, receipt acceptance/quality release, supplier qualification/verification outcomes, purchasing/receiving eligibility grants, costing/valuation, dispensing/claims/GL posting and production use.
- Decision status: technical proposal submitted for review; no new business approval is created by this branch.

Never infer approval from a recommendation, role simulation, passing test, merged pull request or silence. Maestro may synthesize technical recommendations only; approval status and scope come from the authoritative approval register.
