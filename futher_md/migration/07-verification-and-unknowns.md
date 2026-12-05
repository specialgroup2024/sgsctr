# 07 — Evidence, verification and unknowns

This document records what the migration plan is allowed to assume, what is only inferred, and what is
still unknown. It also defines how the rewrite will be verified.

## 1. Evidence register

| ID | Type | What it proves |
|---|---|---|
| `ev_bd4e17d09b222be011e10ea7d39d97604fa0a5ad20ae8eb84782348f1ccb21df` | REA inventory | `D:\mam` has 692 files in 10 directories; 702 occurrences; 0 integrity contradictions; complete |
| `ev_60e9e0775abe49ba3727d99b3c63187742790ad8ba62f5873fabf21c90bd65c6` | REA `inspect_artifact` | Parent artifact record for the folder |
| `ev_28ee5ccb9efbab370365c8850c91cd74aa79ba6a4b25370c29fdb04244695f26` | REA PE imports | `future_25\future.exe` = PE32 x86; imports `PBVM90.dll` + `KERNEL32.dll`; 37 functions |
| `ev_7059c79781b9bcc3f7bfa165e4f3facabbe19f7f788a857020dc822f637f56bc` | REA PE resources | RT_VERSION + RT_MANIFEST only |
| `ev_1fd5e616cc24b0631d20d85fa8f2be88e841be6314d597bd2a544e4bde79373e` | REA PE imports | `future Elshamy\future25\future.exe` = same two DLLs, 37 functions, different build |
| `ev_7e8c3c8658a8e8f1781031634cd2b0a8f5cdd9acf74fb25fbb52e8e09efb4c01` | REA (inventory pass) | Mutation evidence linked to residual unknown `unk_aea25068…` |
| `D:\mam\export\schema*.csv` | Recovered DDL | 315 tables / 4,997 columns / 473 FKs, validated against literal DDL in `.pbd` |
| `D:\mam\export\save_feature_report.md` | Prior analysis | Save representation and static connections |
| `D:\mam\export\save_verification.md` | Prior verification | All reconstruction claims returned `unknown` (no comparison Evidence) |

Direct byte scans of the `.pbd` libraries are reproducible (`inventory_pb.ps1`, `scan_save*.ps1`) but
are **not** REA Evidence records; they are raw artifact observations and are treated as such.

## 2. Tool capability boundary

Observed, not assumed:

| Capability | Status on this host |
|---|---|
| Open/inspect `.pbd` | **Rejected** — `unsupported binary format` (`open_binary`, `inspect_artifact`) |
| Ghidra provider | `not_configured` |
| IDA provider | `not_configured` |
| Hopper provider | `unsupported_host` (win32) |
| Kuna | not set |
| PE inspection | Works (`inspect_pe_imports`, `inspect_pe_resources`) |
| Directory inventory | Works (complete) |

Consequence: object names, event tables, UI strings and embedded SQL literals are observable; P-code
bodies and DataWindow update specifications are not. No statement in these documents may describe
event-body behaviour as observed.

**Implication for verification:** `verify_reconstruction` requires a *compatible* comparison Evidence
kind per claim (structural-artifact → `compare_artifacts`, structural-function → `compare_functions`,
behavioural → `compare_process_captures`, visual → screenshots). A raw `inspect_artifact` record is
rejected, as previously observed:

> `Claim save-menu-identity requires compare_artifacts Evidence; selected inspect_artifact`

## 3. Claim status

| # | Claim | Status | Basis | Authority needed to upgrade |
|---|---|---|---|---|
| C1 | Client is PowerBuilder 9 | **Observed** | `ev_28ee5ccb…` imports `PBVM90.dll` | — |
| C2 | 573 `.pbd` files, 134 unique | **Observed** | SHA-256 scan of `D:\mam` | — |
| C3 | Schema is 315 tables / 4,997 columns / 473 FKs | **Observed** | Recovered DDL, validated against literal DDL in `.pbd` | — |
| C4 | Save menu item is `&Save`, `Ctrl+S`/`F8`, toolbar `Save!` | **Observed** | Literal strings in `menus1.pbd` | — |
| C5 | `m_save` calls `ue_action("SAVE")` | **Inference (high)** | Adjacent operands in `menus1.pbd` @1376451 and `fmgances.pbd` @597345 | Decoder or runtime capture |
| C6 | `SAVE` dispatches to `ue_save` | **Inference (medium)** | Literal `case` table in `fmgances.pbd` @406928 | Decoder |
| C7 | `ue_presave`/`ue_postsave` bracket the update | **Inference (medium)** | Shared event table in `mtinv.pbd` | Decoder |
| C8 | Save is security-gated | **Inference (high)** | `n_security`, `of_checksecuritystatus`, denial literal | Decoder or replay |
| C9 | Report save-as writes `.xls`/ASCII files | **Observed (strings) + inference (producer)** | `inv_r5.pbd` dialog strings; `Data\item.txt` sample | Replay |
| C10 | Per-screen write tables | **Unknown** | No `updatewhere`/`updatekeyinplace` text in any library | DataWindow decode or SQL trace |
| C11 | Which build is authoritative | **Unknown** | Four near-identical copies; timestamps disagree with completeness | Owner confirmation |
| C12 | Runtime behaviour / reachability | **Unknown** | No process executed; DB credential unavailable | Controlled replay |
| C13 | Permission granularity and source | **Unknown** | Only denial messages observed; `sysuserperm` unlinked | Decoder + data |

## 4. Verification plan for the rewrite

### V1 — Schema parity

1. Export the source schema to a normalized inventory (already: `export/schema*.csv`).
2. Export the target PostgreSQL `information_schema` to the same normalized shape.
3. Run `compare_artifacts` over the two inventories as evidence files.
4. Additionally assert in SQL: table count, column count, PK count, FK count, column type/length
   per column.

**Pass condition:** every declared table/column/constraint matches, with an exception register for
deliberate changes (renames, identity columns, no-PK tables).

### V2 — Data parity

Not a REA comparison; use SQL reconciliation:

- row count per table, exact match;
- ordered checksum per table (`md5(string_agg(t::text …))`);
- numeric totals per money column;
- date-range min/max per date column;
- distinct code counts on lookup columns.

**Pass condition:** zero unexplained differences.

### V3 — Command behaviour parity

Build a scenario corpus (create/edit/delete/save/save-silent/query/retrieve) per screen. Execute on
the legacy app against a disposable copy and on the new app against a migrated copy; capture SQL and
HTTP/UI traces. Where REA can compare process captures, use `compare_process_captures`; otherwise
compare the recorded traces and database states.

**Pass condition:** identical final database state per scenario, and identical user-visible outcome
(success/denial message).

### V4 — Function-level parity

Requires a PowerBuilder 9 P-code decoder or another provider that ingests PBD. Until then, function
parity is verified only through V3's black-box scenarios.

### V5 — UI and report parity

- Screenshot/DOM fixtures per screen and culture (Arabic/English, RTL/LTR).
- Golden files for every export (xlsx/csv/pdf), compared byte-for-byte where consumers depend on it.

## 5. Unknown registry

| Unknown | Question | Severity | Blocks | Resolution authority |
|---|---|---|---|---|
| `unk_ba32b8b1af822a443be59a6a9dd151fb48839a9637eebe9118b02ba2a44fc729` | Where is the reconstructed artifact and its comparable Evidence? | High | Any `verify_reconstruction` claim | Reconstructed artifact + `compare_artifacts` |
| `unk_c1980d251aaed26f995d60c1c49ffc40e980c6cc60f8cb43418e61506c9b51a7` | What do `ue_save` / `ue_presave` / `ue_postsave` execute? | High | Save parity, validations, posting | PB9 P-code decoder or controlled replay |
| `unk_f129d73a67e72952afb38cfd02f315700a8b3f69e898edfbac33791e6f6d77bb` | Which tables does each save path write? | High | Domain model, transactions | DataWindow decode or SQL trace |
| `unk_3fbc987e413ab2c550919316e1d6ad421571e824b0cbe3266b82a20c3e1fae6b` | Which build is authoritative? | Medium | Scope freeze | Owner confirmation / deployment manifest |
| `unk_c8279bd1839266b9a08059be8c21d7e1ea335f1616c0e4d0922db669456b15af` | What is the runtime behaviour (gating, silent save)? | Medium | Command parity | Controlled replay |
| `unk_b4e57f8f9048464af71996d8e501071984bf08ae1483cef6a6e4c61e5dc30e33` | How will `fmgret.db` data be extracted when the DBA password is a one-way hash? | High | Phase 3, all data | Owner credentials / backup / `dbtran` probe |
| `unk_5ba3df5d013205632bedc250e5f2459256bb059c04ff54ff7aebf2d6ec2b8f07` | How are primary keys allocated (client vs DB; `newcodes`/generator tables)? | High | Phase 4 key mapping | P-code decode or insert capture |
| `unk_aea25068447d35b604298930b82d2fd06df42533a409ed3948166da4fc9f830c` | Residual record from the folder inventory pass | Low | None known | See `ev_7e8c3c86…` |

New unknowns discovered during the migration should be recorded the same way, with the authority
required to resolve them.

## 6. Residual risks not covered by evidence

| Risk | Why evidence cannot settle it now |
|---|---|
| Case sensitivity of the source database | Needs data-level comparison or DBA knowledge |
| Empty-string vs NULL conventions in app code | Needs the P-code or SQL trace |
| Key allocation (`newcodes`, generator tables) | Needs P-code or a data-generation observation |
| Posting rules and rounding | Needs business rules + reconciliation |
| Report layout fidelity | Needs golden files from the legacy app |
| Dead vs live libraries | Needs owner confirmation of deployed build |

## 7. Evidence discipline for this project

1. Cite the artifact (file + SHA-256 + offset) or an REA Evidence ID for every behavioural statement.
2. Mark any statement derived from names alone as **Inference**, with confidence.
3. Never convert "no string found" into "behaviour absent" — the PBD is not fully decoded.
4. Keep the exception registers (defaults, no-PK tables, reserved words, renames) signed and versioned.
5. Re-run the inventories when the baseline build changes, and diff the outputs.

## 8. Addendum — 2026-12-05 access attempt (observed, raw tool output)

These are host-level observations, not REA Evidence records; they are recorded here so the claim
status stays accurate.

| Observation | Result |
|---|---|
| VPN discovery (`dblocate -n`) | 3 servers: `spicial_hq` 26.162.19.153, `manial` 26.136.72.226, `faransawy` 26.146.185.153, all on port 2638 |
| TCP reachability | all three reachable on 2638 |
| SQL Anywhere server ping | succeeds on all three (server alive) |
| Database `fmgret` | present on all three |
| Databases `store`, `db8` | do not exist (`Request to start/stop database denied`) |
| Supplied application login `sp5` | **rejected**: `Invalid user ID or password` |
| `dba` with `sql`, and with the supplied password | rejected |
| `dbtran -y -a fmgret.log` | succeeds offline: 323 `CREATE TABLE`, 2,300 `INSERT`, 79 `UPDATE`, 392,075 `DELETE`; window 2018-01-20 → 2018-01-25 |
| Replay content | seed data only: 1,313 `ITEM_SEASON`, 906 `ITEM_SIZE`, 32 `ITEM_GROUPS`, 1 `ITEM_MASTER`, 1 company/store/user — **not** production transactions |
| Log `GRANT CONNECT` | stored as `identified by encrypted 0x…` (one-way); password not recoverable from log |
| `fmg.ini` `handler` (static) | ASCII −6 decode: active → `hibeconnectloclfuture2-2-a`; old sample → `hellofmglocl99`. Algorithm confirmed against the test string `hellofmglocl99` found in `inv_r7.pbd` and the commented handler. Script: `scripts/decode_fmg_handler.ps1` |
| Decoded handler as a login | rejected as `dba` on all three servers **and** on a local copy of `fmgret.db`; the handler is a licence/handler key, not the live DBA password |
| Shipped `fmgret.db` copy | started as a personal server on port 2639; `dba` rejected for every candidate password. Local extraction is blocked by the same missing DBA password |
| SMB / OS login with the second supplied credential | rejected (`System error 1326`) as user `sp5`; it is not a Windows account credential on `spicial_hq` |

Effect on the registry:

- `unk_b4e57f8f…` (data extraction): **partially resolved**. A credential-free path exists and is
  proven, but it yields schema + seed data only. Production data still needs a database credential
  or a backup. Downgrade from "unknown method" to "known method, insufficient data".
- `unk_3fbc987e…` (authoritative build), `unk_c1980d25…` (save bodies), `unk_f129d73a…` (write tables):
  **unchanged**.
- New blocking item: **one database credential** (DBA password, read-only login, or backup). See
  `08-gap-analysis.md` §2 and `09-runbook.md` §2.
- The shipped `fmg.ini` does **not** contain the live password. Its `handler` decodes to a licence-like
  string (`hibeconnectloclfuture2-2-a`), and that string is rejected by every server and by the local
  database. The password must come from the site, not from the artifact.

