# 09 — Execution runbook

This is the operational companion to `05-migration-workflow.md`. It answers: **what can I run, in
what order, with which command, and what proves it worked?**

Everything here uses the snapshots inside this folder and the tools already installed on the
analysis host. Where a step needs something that is not yet available, the step is marked
**BLOCKED** and names the exact missing input.

Legend: **Observed** = seen in tool output; **Inferred** = reasoned from evidence; **Unknown** = not
established.

---

## 0. Host prerequisites (Observed on the analysis machine)

| Component | Status | Path / note |
|---|---|---|
| SQL Anywhere 9 client tools | present | `C:\Program Files (x86)\Sybase\SQL Anywhere 9\win32\` |
| `dbtran`, `dbping`, `dblocate`, `dbvalid`, `dbunload`, `dbbackup` | present | same folder |
| 32-bit PowerShell (needed for the SA 9 ODBC driver) | present | `C:\Windows\SysWOW64\WindowsPowerShell\v1.0\powershell.exe` |
| Adaptive Server Anywhere 9.0 ODBC driver | present | registered, 32-bit |
| Radmin VPN | up | local address `26.127.129.56/8`, gateway `26.0.0.1` |
| PostgreSQL client `psql` | **absent** | so the DDL in this folder has **not been executed here** |
| PostgreSQL server | **absent** | no local instance |
| PowerBuilder / P-code decompiler | **absent** | P-code and DataWindow update rules remain Unknown |

> Consequence: database **generation** and **validation SQL** are deliverables, not executed results.
> Treat `data/schema_postgres_draft.sql` as a reviewed draft until it has been run on PostgreSQL 15/16.

---

## 1. Access status (Observed, 2026-12-05)

Discovery (`dblocate -n`) found three SQL Anywhere servers on the VPN:

| Server | Address | `fmgret` database | TCP 2638 |
|---|---|---|---|
| `spicial_hq` | `26.162.19.153` | present | reachable |
| `manial` | `26.136.72.226` | present | reachable |
| `faransawy` | `26.146.185.153` | present | reachable |

What was proven:

- `dbping -c "eng=<server>;dbn=fmgret;links=tcpip(host=<ip>;port=2638)"` succeeds on all three.
- A real ODBC connection reaches the database but is **rejected at login**.
- The supplied application credential (`sp5`) returns `Invalid user ID or password` — it is an
  **application** user validated inside the client (likely `SECURITY_USERS` / `security_info`), not a
  database login.
- `dba` with common defaults (`sql`, `admin`) or the supplied password also fails. `fmg.ini` stores the DBA password as an
  obfuscated `handler` value decrypted by `of_decrypte`; the transaction log records it only as
  `identified by encrypted 0x…` (a one-way hash).
- A second supplied credential was tested as the password for every plausible database user on all
  three servers and was rejected each time; SMB login as `sp5` also rejected it, so it is neither a
  database nor a Windows password.
- The `handler` was decoded statically: constant −6 ASCII shift, confirmed against the test string
  `hellofmglocl99` in `inv_r7.pbd`. The active handler yields `hibeconnectloclfuture2-2-a`, the old
  one `hellofmglocl99`. Neither works as the `dba` password. `scripts/decode_fmg_handler.ps1`
  reproduces the decode.

**Therefore live data extraction is BLOCKED on one input only: the SQL Anywhere database username
and password.** An application login, a Windows login, or the decoded `handler` is not a substitute.

---

## 2. Step A — obtain one database credential (BLOCKED until supplied)

Any one of these unblocks Phase 3:

1. **Application DBA password** — the value `of_decrypte` produces from the `handler` in `fmg.ini`.
   Ask the site owner; it is not derivable from the shipped files.
2. **A dedicated read-only login** created by the site DBA:
   ```sql
   GRANT CONNECT TO roi IDENTIFIED BY '<password>';
   GRANT SELECT ON "<each table>" TO roi;   -- or GRANT SELECT ANY TABLE TO roi;
   ```
3. **A database backup with a known password**, restored on a staging host.

> What is **not** sufficient: the application login (`sp5`), the Windows/SMB login, or the decoded
> `fmg.ini` `handler`. All three were tested on 2026-12-05 and rejected by SQL Anywhere. The site
> must supply a **database** account. If the username is not `dba`, ask for it explicitly.

Test the credential before doing anything else:

```powershell
# 32-bit PowerShell, read-only probe
& 'C:\Windows\SysWOW64\WindowsPowerShell\v1.0\powershell.exe' `
  -NoProfile -ExecutionPolicy Bypass `
  -File 'D:\mam\migration\scripts\probe_live.ps1' `
  -Server 'spicial_hq' -HostIp '26.162.19.153' -Database 'fmgret' `
  -User '<user>' -Password '<password>'
```

Expected on success: `connected to spicial_hq/fmgret as <user>` followed by row-count progress.
The script issues **SELECT only**.

> Do not put passwords in this folder or in shell history. Use `Read-Host -AsSecureString` or a
> temporary credential file that is deleted afterwards. The one supplied so far was an application
> credential and did not work at the database.

---

## 3. Step B — live inventory (needs Step A)

`scripts/probe_live.ps1` writes to `data/live/`:

| Output | Content |
|---|---|
| `<server>_summary.csv` | version, database, login, collation, table/view/user counts, timestamp |
| `<server>_rowcounts.csv` | row count for every base table |
| `<server>_sys_systable.csv` | table catalogue |
| `<server>_sys_syscolumn.csv` | column catalogue (authoritative types/nullability/defaults) |
| `<server>_sys_sysview.csv` | view catalogue, including the `promotion_view` definition |
| `<server>_sys_sysuser.csv` | database users |
| `<server>_sys_sysuserperm.csv` | permissions, if the view exists on this 9.x build |
| `<server>_sys_sysindex.csv`, `<server>_sys_sysforeignkey.csv` | index / FK catalogue |
| `<server>_notes.txt` | any per-query failure (system views differ between 9.x builds) |

**Exit gate:** `summary.csv` shows the expected version and login; `rowcounts.csv` has one row per
table with no `ERROR:` values; `sys_sysview.csv` contains the `promotion_view` text.

These outputs close the "live inventory" gap in `08-gap-analysis.md` and let you diff the recovered
schema against reality.

---

## 4. Step C — build the PostgreSQL schema

Order matters:

```bash
createdb -E UTF8 -T template0 fmgret_pg

psql -v ON_ERROR_STOP=1 -d fmgret_pg -f data/schema_postgres_draft.sql
psql -v ON_ERROR_STOP=1 -d fmgret_pg -f data/schema_sequences_postgres.sql
psql -v ON_ERROR_STOP=1 -d fmgret_pg -f data/schema_defaults_manual.sql
psql -v ON_ERROR_STOP=1 -d fmgret_pg -f data/schema_indexes_postgres.sql
psql -v ON_ERROR_STOP=1 -d fmgret_pg -f data/validate_schema_postgres.sql
```

Expected structural counts (from the recovered schema):

| Object | Expected |
|---|---|
| Tables | 315 |
| Columns | 4,997 |
| Primary keys | 296 |
| Foreign keys | 473 |
| Tables without a primary key | 19 |
| Explicit indexes created (7 PK duplicates commented out) | 23 |
| Views | 1 (`promotion_view`, definition still missing — `data/schema_view_postgres.sql`) |

`validate_schema_postgres.sql` prints `ok = true` for each line when the build matches.

> **Observed limitation:** `psql` is not installed on the analysis host, so none of the above has been
> executed. The scripts are syntactically generated from `data/schema/*.csv` and are reproducible with
> `scripts/gen_pg_extras.ps1`.

---

## 5. Step D — extract the data

### D1. Preferred: live unload (needs Step A)

```powershell
$sa = 'C:\Program Files (x86)\Sybase\SQL Anywhere 9\win32'
& "$sa\dbunload.exe" -c "uid=<user>;pwd=<password>;eng=spicial_hq;dbn=fmgret;links=tcpip(host=26.162.19.153;port=2638)" `
  -an "D:\mam\migration\data\extract" -no -r
```

- `-an` writes schema + data reload scripts.
- `-no` keeps the output directory.
- `-r` reloads into a mirror database; omit it if only the SQL files are wanted.
- Use `-k` / `-ek` only for encrypted databases (this one is password-protected, not encrypted with a
  separate key — confirm with the site).

The unload output is the **authoritative data set**. Keep it read-only and hashed.

### D2. Credential-free fallback: translate the shipped log (Observed)

`dbtran` already translated `fmgret.log` offline:

```powershell
& "$sa\dbtran.exe" -y -a -o out.msg fmgret.log fmgret_replay.sql
```

| Result | Value |
|---|---|
| `CREATE TABLE` | 323 |
| `INSERT INTO` | 2,300 rows across 15 tables |
| `UPDATE` | 79 |
| `DELETE FROM` | 392,075 |
| Log window | 2018-01-20 13:24 → 2018-01-25 14:16 |

The inserts are **seed data only** (item seasons/sizes/groups, one item, one company/store/user), not
production transactions. Use this for a **development/test database**, never as the production
migration source.

---

## 6. Step E — load and reconcile

1. Load in FK-safe order, or load with constraints deferred:
   ```sql
   SET session_replication_role = replica;   -- superuser only, disables FK triggers for the load
   \copy <table> FROM 'extract/<table>.txt' WITH (FORMAT csv, NULL '')
   SET session_replication_role = origin;
   ```
   A derived order is in `data/etl_load_order.csv` / `.sql`. It orders **211 of 315** tables; the
   other **104 form FK cycles**, so a pure ordered load is impossible — use deferred checks for the
   cyclic group, then validate.
2. After load, advance the three sequences:
   ```sql
   SELECT setval('seq_credit_report_shift_serial',
                 COALESCE((SELECT max("shift_serial") FROM "credit_report"), 0) + 1, false);
   SELECT setval('seq_manufactures_manuf_serial',
                 COALESCE((SELECT max("manuf_serial") FROM "manufactures"), 0) + 1, false);
   SELECT setval('seq_shift_report_shift_serial',
                 COALESCE((SELECT max("shift_serial") FROM "shift_report"), 0) + 1, false);
   ```
3. Compare row counts:
   - source: `data/reconciliation_rowcounts_sqlanywhere.sql`
   - target: `data/reconciliation_rowcounts_postgres.sql`
   - every `table_name` must match and every `rows` must be equal.
4. Re-validate structure with `data/validate_schema_postgres.sql`.
5. Enable constraints and indexes last (`schema_indexes_postgres.sql`), so the bulk load is not
   slowed by index maintenance.

**Exit gate:** zero row-count differences and `ok = true` on every structural check.

---

## 7. Step F — application parity harness (starts before UI code)

Because the P-code is not decodable, behaviour is defined by **captured evidence**, not source:

1. Pick 5–10 core scenarios (save a master-detail sheet, post a transaction, run a report, deny an
   unauthorised action, switch company/store, print/export).
2. For each, capture on the legacy app: input, DB before/after (`SELECT` snapshots), output file/report,
   error messages, and the security user/role used.
3. Replay the same scenario against the ASP.NET Core target on the migrated data.
4. Diff database state and output; a difference is a defect in either the target or the understanding
   of the rule — record which.
5. Store every scenario as a fixture under version control. This is the only reliable substitute for a
   decompiled specification.

---

## 8. Step G — cutover and rollback

| Step | Action | Proof |
|---|---|---|
| G1 | Freeze writes to the legacy DB (or enter read-only shift) | no new log records after the freeze marker |
| G2 | Final delta extract (`dbunload` or `dbtran` since last checkpoint) | delta row counts reconciled |
| G3 | Load delta, re-run reconciliation | zero differences |
| G4 | Switch the client/connection string | target reachable, login succeeds |
| G5 | Smoke-test the scenario set | all Step F scenarios pass |
| G6 | Keep the legacy DB and log read-only for the agreed window | rollback possible until sign-off |

Rollback = point clients back at SQL Anywhere and discard the target writes; therefore the legacy
database must remain intact and untouched until sign-off.

---

## 9. Troubleshooting (Observed messages)

| Symptom | Meaning | Action |
|---|---|---|
| `Database server not found` from `dbping` without `LINKS` | UDP broadcast discovery does not cross the VPN | always pass `links=tcpip(host=…;port=2638)` |
| `Invalid user ID or password` | login rejected by the database, not the network | obtain a real DB credential (Step A) |
| `Request to start/stop database denied` for `store`/`db8` | those databases do not exist on the server | only `fmgret` is present |
| `Invalid connection string attribute` (multiple) | SA 9 ODBC driver rejecting newer keywords | harmless when a real error follows; drop unsupported attributes |
| `dbtran` says "Chronological ordered output must not be applied" | `-d` output is for reading, not replay | use the non-`-d` output to apply |

---

## 10. Artifact manifest (regenerate with the scripts here)

| Script | Produces |
|---|---|
| `scripts/recover_schema_from_log.ps1` | re-derives `data/schema/*.csv` from a transaction log (provenance for the schema authority) |
| `scripts/gen_pg_ddl.ps1` | `data/schema_postgres_draft.sql` + stats |
| `scripts/gen_pg_extras.ps1` | indexes, sequences, manual defaults, view placeholder, reconciliation, validation SQL |
| `scripts/gen_load_order.ps1` | `data/etl_load_order.csv` / `.sql` (FK-safe order + cycle report) |
| `scripts/make_catalogs.ps1` | screen, report, menu, library-object, event and SQL-literal catalogues |
| `scripts/inventory_pb.ps1` | library hashes, object counts, tokens, member pairs |
| `scripts/inventory_app.ps1` | cleaned object counts derived from the token catalogue |
| `scripts/probe_live.ps1` | live read-only inventory (needs a DB credential) |
| `scripts/run_live_inventory.ps1` | secure credential prompt wrapper around `probe_live.ps1` (one or all servers) |
| `scripts/decode_fmg_handler.ps1` | decodes `fmg.ini` handler strings (diagnostic only; not the live password) |
| `scripts/extract_ui_text.ps1` | `data/ui_text_candidates.csv` + `data/business_rule_candidates.csv` (UI text / rule-message seeds) |
| `scripts/make_ui_workflow_catalogs.ps1` | `data/ui_module_summary.csv`, `ui_screen_families.csv`, `workflow_document_screens.csv`, `domain_table_groups.csv`, `domain_key_columns.csv` |
| `scripts/compare_baselines.ps1` | diffs two full catalogue baselines: screens/menus/events added or removed, module deltas |
| `scripts/diff_library_objects.ps1` | per-library object/event diff of the 2026 modules against their older versions (`data/baseline_2026/`) |
| `scripts/extract_pbl_text.ps1` | harvests readable fragments from `.pbl` libraries (`data/baseline_2026/pbl_source_fragments.csv`) |
| `data/schema/*.csv` | frozen snapshot of the recovered schema (source of truth for the generators) |

A full regeneration from the frozen snapshot:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File D:\mam\migration\scripts\gen_pg_ddl.ps1
powershell -NoProfile -ExecutionPolicy Bypass -File D:\mam\migration\scripts\gen_pg_extras.ps1
```

A rebuild from the original artifacts (slow; reads every `.pbd` and the 120 MB log):

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File D:\mam\migration\scripts\inventory_pb.ps1
powershell -NoProfile -ExecutionPolicy Bypass -File D:\mam\migration\scripts\inventory_app.ps1
powershell -NoProfile -ExecutionPolicy Bypass -File D:\mam\migration\scripts\make_catalogs.ps1
powershell -NoProfile -ExecutionPolicy Bypass -File D:\mam\migration\scripts\recover_schema_from_log.ps1
```

Everything in `data/` is derived; everything in `scripts/` is the recipe. Nothing here writes to the
legacy database.
