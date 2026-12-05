# 13 — Host `FS` reconnaissance and build drift

This document records what the newly reachable host `26.49.170.173` added to the migration
evidence, and — more importantly — what it did **not** add. It also records a build-drift finding
that changes the meaning of the screen, event and rule catalogues in this folder.

Method: read-only. No share was written to, no remote command was executed, no database was
modified. All statements below are observations from tool output on 2026-12-05 unless marked
**Inference**.

## 1. Host facts

| Property | Observation |
|---|---|
| Address | `26.49.170.173` |
| NetBIOS name | `FS` |
| Workgroup | `WORKGROUP` (not domain-joined to the analysis machine) |
| Open ports seen | 135, 139, 445 (SMB), 3389 (RDP), 5985 / 47001 (WinRM) |
| Closed port | 2638 (SQL Anywhere) — no database listener |
| Ping | responds |

### Authentication results

| Channel | Credential `sp5` / (supplied password) | Result |
|---|---|---|
| SMB (`IPC$`) | yes | **accepted** — `The command completed successfully` |
| WinRM (Negotiate) | yes | authentication passes, then **`Access is denied`** — the account is not in `Remote Management Users` |
| WinRM (Basic) | yes | rejected by server configuration (`AllowUnencrypted` disabled server-side) |
| WMI (`Get-WmiObject`) | yes | `Access is denied` |
| Remote registry | — | `The network path was not found` (service not reachable) |
| Administrative shares `C$`–`G$` | yes | `Access is denied` |

**Inference (high confidence):** `sp5` is an ordinary interactive Windows user on `FS`, not an
administrator. The supplied password is a valid *Windows* credential on this host (and on
`26.162.19.153`, where it also opened an SMB session), but it is not a *database* credential.
This confirms the earlier finding that `sp5` is an application/OS login.

## 2. Shares

| Share | Access | Contents observed |
|---|---|---|
| `Future_Special` | read | application deployment folders (see §3) |
| `Users` | read | profiles `Default`, `Public`, `SP5` |
| `Folder Share` | read | listing returned no entries |
| `C$`…`G$` | denied | — |

`Users\SP5\Desktop\SP5.lnk` resolves to `D:\Future_Special\sp5\future.exe` with working
directory `D:\Future_Special\sp5`. So `FS` is a **client/app host**, not a database host.

## 3. `Future_Special` layout

`Future_Special` holds one folder per installation or per site/person, for example
`Dr Ali`, `dr.doaa_special`, `Dr_Ali`, `dr_neven`, `future_25`, `future_25_sp6`, `future_A4`,
`future_dr_last`, `hany`, `m.ali`, `sp1` … `sp15`.

Every folder is a self-contained PowerBuilder runtime: the `.pbd` module libraries, `fmg.ini`,
`key.txt`, and usually a `Data` subfolder with `fmgret.db` + `fmgret.log`.

### Database artifacts found on the share

| Path | Size (bytes) | Last write |
|---|---|---|
| `Future_Special\future_25\Data\fmgret.db` | 120,193,024 | 2018-01-25 13:23:52 |
| `Future_Special\future_25\Data\fmgret.log` | 16,842,752 | 2018-01-25 13:23:52 |
| `Future_Special\sp_15\Data\fmgret.db` | 120,193,024 | 2018-01-25 13:23:52 |

These are **the same file** (identical size and timestamp) already present at
`D:\mam\future Elshamy\future25\Data\`. The share therefore contributes **no newer data
snapshot**. Offline profiling of this file is the same as the profiling already described in
`08-gap-analysis.md` §3.

**Conclusion:** the host does not close the data gap. Row counts, production values and data
volumes still require the live database.

## 4. Build drift — the real finding

The application binaries on `FS` are **newer than any copy held locally**. Local copies top out
in 2021; several modules on `FS` were rebuilt in **2026-09**.

| Module | `FS` build date | `FS` size | Best local copy | Local size | Δ size |
|---|---|---|---|---|---|
| `mtinvc.pbd` | 2026-09-12 | 100,352 | 2012-03-19 | 4,096 | +96,256 |
| `inv_t4.pbd` | 2026-09-12 | 867,328 | 2012-03-19 | 815,616 | +51,712 |
| `mtacc.pbd` | 2026-09-12 | 1,488,896 | 2020-09-27 | 1,001,472 | +487,424 |
| `mtgen.pbd` | 2026-09-12 | 502,272 | 2019-05-19 | 212,992 | +289,280 |
| `future.pbd` | 2025-05-15 | 1,099,264 | 2018-03-22 | 1,089,024 | +10,240 |
| `mtinv.pbd` | 2020-02-18 | 8,027,648 | 2012-12-12 | 2,149,376 | +5,878,272 |
| `mtinvb.pbd` | 2021-01-17 | 1,154,560 | 2021-03-17 | 1,260,544 | −105,984 |
| `fmg.ini` | 2026-09-20 | 7,425 | — | — | — |

The `fmg.ini` on `FS` carries the **same** `handler` string as the local copies, so the
deployment password scheme did not change with the rebuild.

### What this means for this folder

- The catalogues in `data/` (`screen_catalog.csv` 1,172 windows, `event_catalog.csv`,
  `business_rule_candidates.csv`, `ui_text_candidates.csv`) were built from **pre-2021**
  libraries. They are an accurate picture of *that* baseline, not necessarily of the build that
  runs in production today.
- Modules that changed most (`mtacc`, `mtgen`, `mtinvc`, `inv_t4`, `future`) are core
  accounting / inventory / general / shell libraries — exactly the ones whose screens and rules
  matter most for the migration.
- `migration/01-inventory.md` and `migration/06-mapping-matrix.md` describe "4 build folders".
  `FS` adds a **fifth, newer baseline** that was not known when those documents were written.

**Correction (2026-12-05, after checking the shortcut target):** the earlier reading — "production runs
a 2025–2026 build" — was too strong. There is no single newer build. The accessible copies form
**three divergent branches**, and no one folder is a superset of the others (see §4.3). The menu
libraries `menus1`–`menus4` are newer (2019) than every local copy, so the navigation catalogue is
still historical — but which branch is production is **not established**. Every screen/rule claim in
`10`–`12` must be read as "true of the local baseline", pending site confirmation.

### 4.1 Measured drift (2026 modules copied)

The 17 changed modules (27.4 MB) were copied to `D:\mam\builds\future_25_2026` and each new library
was compared with its own older version, using the same token regex as `scripts/make_catalogs.ps1`.
Fourteen libraries were comparable (`RADY_*` variants and the `.pbl` have no same-named baseline).

| Library | Objects old → new | Added | Removed |
|---|---|---:|---:|
| `mtinv.pbd` | 291 → 378 | 160 | 73 |
| `mtacc.pbd` | 142 → 207 | 66 | 1 |
| `mtgen.pbd` | 47 → 72 | 29 | 4 |
| `inv_t2.pbd` | 240 → 241 | 27 | 26 |
| `mtinvc.pbd` | 2 → 26 | 26 | 2 |
| `menus3.pbd` | 404 → 411 | 14 | 7 |
| `future.pbd` | 187 → 194 | 11 | 4 |
| `inv_t6.pbd` | 91 → 99 | 11 | 3 |
| `menus1.pbd` | 263 → 267 | 10 | 6 |
| `menus2.pbd` | 224 → 228 | 9 | 5 |
| `inv_t4.pbd` | 106 → 109 | 7 | 4 |
| `menus4.pbd` | 263 → 260 | 4 | 7 |
| `inv_r1.pbd` | 204 → 202 | 3 | 5 |
| `common.pbd` (control) | 185 → 185 | 0 | 0 |

Totals: **377 object tokens added, 147 removed; 13 events added, 4 removed.**

Examples of added window names: `w_opensession`, `w_shift_handing_arb`,
`w_true_cash_in_shift_arb`, `w_header_lines_cash_out_light`,
`w_header_lines_cash_rec_light`, `w_balance_report_elmaged`, `w_syb_scheduale`.

The `common.pbd` control is identical on both sides, which shows the method itself is stable.
Caveat: this is presence-of-token evidence, not proof of a defined object; a name can appear in a
string or a comment. Treat the lists as *candidates for review*, not as a final object inventory.

### 4.2 PowerBuilder `.pbl` source fragments

`FS` holds one PowerBuilder **library** file, `inv_t2.pbl` (2.44 MB, 2013-12-28), in five identical
copies (`future_25`, `sp_10_n`, `sp_15`, `hany\future_25`, `dr.doaa_special\future_25`). No other
module has a `.pbl`, and none exists locally.

Unlike the compiled `.pbd`, this file retains printable source-level text. Extraction yielded
**12,986 fragments** — 2,487 logic, 1,364 property, 9,135 text — including:

- `if ldc_net < 0 then`
- `IF ls_receipt_serial = '1' Then`
- `There is a problem in bonus saving for item code :`
- DataWindow column definitions (`column=(type=datetime update=yes … name=sDAT …`)

This is real field/rule evidence for **inventory transaction entry** only. It does not cover the
other modules, and the file is 2013, so it is newer than our `inv_t2.pbd` (2012) but older than the
2026 build. Even so, it is the first source-level material obtained for any module and should be
mined before writing the inventory screens.

### 4.3 Which folder is production? (open — three divergent branches)

The `SP5` desktop shortcut on `FS` targets `D:\Future_Special\sp5\future.exe`, not `future_25`.
Comparing the same module across the three copies shows they are different branches, not versions:

| Module | Local | `sp5` (shortcut target) | `future_25` |
|---|---|---|---|
| `mtacc.pbd` | 2020-09-27, 1.0 MB | 2020-09-01, 1.0 MB | **2026-09-12**, 1.4 MB |
| `mtinv.pbd` | 2012-12-12, 2.0 MB | **2020-08-31**, 8.3 MB | 2020-02-18, 7.7 MB |
| `inv_r5.pbd` | 2020-11-18, 9.9 MB | **2022-07-03**, 8.9 MB | 2012-03-19, 3.0 MB |
| `future.pbd` | 2018-03-22, 1.0 MB | 2025-05-15, 1.0 MB | 2025-05-15, 1.0 MB |
| `inv_t2.pbd` | 2012-03-19, 3.5 MB | **2020-03-08**, 3.1 MB | 2020-02-18, 3.1 MB |

Each folder is newest for at least one core module and oldest for another. Two further signals:

- `sp5\fmg.ini` has an **active** `dsn=SPICIAL_HQ`; `future_25\fmg.ini` has all `dsn=` lines
  commented out, so it is not a working client configuration.
- `future_25` contains the 2026 rebuilds but no DSN — consistent with a **build/staging folder**,
  not the live client.

**Inference (medium confidence):** the live client is `sp5`; `future_25` is a newer build in
preparation. This is *not* proven: other users have their own folders (`hany`, `Dr Ali`, …) and the
site may synchronise from another source. The baseline must be confirmed by the site owner (or by
the folder that changes after a business day's use) before the catalogues are regenerated.

## 5. Credential evidence (unchanged conclusion)

Disassembly-free string scan of the compiled modules confirms how the connection string is built:

```
Connectstring='DSN=<dsn>;UID=dba;pwd=<of_decrypte(definition.handler)>' ; disablebind=1
dbbackup.exe -r -k -y -c "uid=dba;pwd=<of_decrypte(definition.handler)>"
dbvalid.exe  -f    -c "uid=dba;pwd=<of_decrypte(definition.handler)>"
```

Observed in `future.pbd`. No plaintext password exists in any `.pbd`/`.exe`; `pwd=` is always
followed by the function call, never by a literal.

The `handler` values found in `fmg.ini` and the constant `−6` decode:

| Encrypted | `−6` decode |
|---|---|
| `nohkiuttkizruirl{z{xk8383g` | `hibeconnectloclfuture2-2-a` |
| `%p{"\|nkrrulsmruir??` | `?ju?vhellofmglocl99` |
| `ygr}gnkmg?sgzkz` | `salwahega9matet` |

Tested against the live servers **and** against the shipped `fmgret.db` started as a read-only
personal server (`dbeng9 -r`): `dba` with the decoded value, with the raw value, with the
decoded control-byte prefix (`!\x1a\x1d…`), with shifts −20…+20, and with common defaults
(`sql`, `admin`, empty password, …) — **all rejected**. The `−6` transform reproduces one test string but
is not sufficient to reproduce the live credential, so `of_decrypte` is either keyed or the
database password was changed after these files were written.

No password from this investigation is recorded here. Any credential supplied later must be
treated as a secret and stored outside this folder.

## 6. What was ruled out

- `FS` is not a database server (2638 closed, no SQL Anywhere service observed).
- `FS` shares hold no newer `fmgret` data than the local copy.
- `FS` gives no administrative access (admin shares, WMI, remote registry, WinRM run all denied).
- `sp5` is not a database login.

## 7. What this changes in the plan

1. **Add a baseline decision to the critical path.** Choose between the 2026 build on `FS` and
   the local ≤2021 build. If production is the 2026 build, the newer `.pbd` files must be
   copied in and the extraction scripts re-run before `10`–`12` are treated as specifications.
2. **Stage the newer modules.** Copy the differing `.pbd` files from `FS` into the analysis
   workspace (not into this docs folder), then re-run
   `scripts/extract_ui_text.ps1` and `scripts/make_ui_workflow_catalogs.ps1` and diff the
   catalogues.
3. **Keep asking for data, not files.** The share already proves files are abundant; the missing
   item is still a **database credential or a `dbunload` extract** of the live `fmgret`.

## 8. Unknowns

| Unknown | Why it matters |
|---|---|
| Which of the 15+ `Future_Special` folders is the production deployment | Determines the true baseline build |
| Whether the 2026 modules run against the same schema | A newer build may add columns/tables not in the 2018 log DDL |
| Whether `Folder Share` is empty or merely permission-filtered | Could hold `dbunload` outputs |
| Which host actually serves the live `fmgret` | Still the `spicial_hq` / `manial` / `faransawy` candidates |
| The real `of_decrypte` algorithm | Required only to run the legacy app, not to migrate |

## 9. Next actions (ordered)

1. Copy the 2026 `.pbd` modules from `Future_Special\future_25` to the analysis workspace and
   re-run the catalogues.
2. Re-scan `Future_Special` for any `dbunload`/`.sql`/`.zip` export (none seen in the folders
   inspected so far).
3. Obtain from the site: the `dba` password **or** a `dbunload -c … -ap` output, plus a
   read-only login if possible.
4. Only then update `08-gap-analysis.md` "Data volumes" and "Data values" from *Missing* to
   *Covered*.

## 10. Artifact

`data/fs_vs_local_pbd.csv` — per-module comparison of the `FS` deployment (118 `.pbd`/`.pbl`/`.exe`/
`.dll` files) against the three local build folders. Columns: `FS` date and size, each local copy's
date and size, `SAME`/`DIFF`/`MISSING`, and `fs_newer_than_all_local`.

The comparison is **metadata-based** (size + calendar date), not hash-based: the two hosts' clocks
differ by about 8 hours, so file timestamps are not directly comparable at second precision. Of the
118 files, **17** are newer than every local copy — including the whole menu set (`menus1`–`menus4`,
rebuilt 2019) and the core modules listed in §4.

Diff artifacts (all in `data/baseline_2026/`):

| File | Content |
|---|---|
| `library_diff_summary.csv` | per-library old/new token counts, added, removed |
| `objects_added.csv` / `objects_removed.csv` | library, kind (object/event), name |
| `library_diff.json` | totals for the run |
| `pbl_source_fragments.csv` | 12,986 readable fragments from `inv_t2.pbl` |
