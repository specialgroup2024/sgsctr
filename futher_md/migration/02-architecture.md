# 02 — Architecture of the shipped application

This is a **static, evidence-based** description. Names, event tables and string operands are read
from the compiled libraries; control flow is not decoded. Each inference is labelled.

## 1. Runtime shape

```
future.exe (PE32, 37 imports)
  └─ PBVM90.dll            PowerBuilder 9 virtual machine
       └─ *.pbd libraries  compiled objects + P-code
            ├─ windows (w_*), menus (m_*), user objects (n_*, uo_*)
            ├─ DataWindows (d_*) and DataStores (ds_*)
            └─ embedded SQL / Dynamic SQL → SQL Anywhere 9.0.2 (fmgret.db)
```

- The launcher imports only `PBVM90.dll` and `KERNEL32.dll` (`ev_28ee5ccb…`), so there is no other
  application runtime to migrate.
- The database is SQL Anywhere 9.0.2.2451, shipped as a single 120 MB `fmgret.db` plus a 16.8 MB
  transaction log.

## 2. Layering observed in the object names

| Layer | Objects | Role (observed / inferred) |
|---|---|---|
| Application shell | `w_genapp_frame`, `n_appmanager`, `gn_manager` | Frame window and a global application manager (company, fiscal year, language, user) |
| Menu shell | `m_mcv_frame`, `m_mcv_frame_arb`, 48 `m_mcv_*` menus | Main menu bars, one family per module, each with an Arabic (`_arb`) variant |
| Master-detail framework | `w_master_detail`, `w_mcv_sheet`, `uo_dw_master`, `uo_dw_detail`, `m_maint_master_detail`, `m_maint_header_lines` | Reusable master/detail window and its menu, with two DataWindow user objects (header + lines) |
| Business windows | 1,168 `w_*` | Screens and reports |
| Data access | 3,414 `d_*`, 328 `ds_*` | DataWindow definitions and non-visual DataStores |
| Domain helpers | 151 `f_*`, 620 `of_*`, 261 `s_*` | Global functions, object methods, structures |
| Security | `n_security`, `inv_security`, `of_checksecuritystatus` | Permission checks before actions |
| Localization | `f_translate`, `*_arb` / `*_eng` objects, `gs_lang` | Arabic/English UI variants |

The presence of a *single* `w_mcv_sheet` and one `w_master_detail` alongside 1,168 windows indicates
a framework-driven application: most screens are instances/descendants of a few base windows, not
1,168 bespoke designs. That is good news for the rewrite — the target can reproduce the framework
once and then port screens as configurations.

## 3. Command bus: `ue_action`

Menus and toolbar buttons do not call business logic directly. They pass a **string command** to the
window's `ue_action` event.

Observed in `fmgances.pbd` (`73a6075e…`) at offset ~406,928, a dispatch table:

| Command | Handler |
|---|---|
| `CHOICE` | `ue_choice` |
| `NEW` | `ue_new` |
| `EDIT` | `ue_edit` |
| `DELETE` | `ue_delete` |
| `SAVE` | `ue_save` |
| `SAVESILENT` | silent-save branch |
| `QUERY` | `ue_query` |
| `CLEARQUERY` | clear-query branch |
| `RETRIEVE` | `ue_refresh_master` |

The same `parentwindow … "SAVE" ue_action` operand sequence appears in `menus1.pbd` at ~1376451 and
in `fmgances.pbd` at ~597345.

**Inference (high confidence):** a menu/toolbar click calls `parentwindow.ue_action("SAVE")`, and the
window's dispatcher routes it to `ue_save`. Basis: literal operand adjacency in two libraries plus a
readable case table. The call itself is not decoded.

**Implication for the rewrite:** the command vocabulary is already a clean seam. In ASP.NET Core it
maps to one command handler per verb (`Create`, `Edit`, `Delete`, `Save`, `SaveSilent`, `Query`,
`ClearQuery`, `Retrieve`), which keeps parity auditable.

## 4. Save pipeline

Save is represented at four layers:

1. **Menu item** `m_save` (with `m_msave`, `m_savewithoutpost(ing)`), labelled `&Save`, shortcut
   `Ctrl+S` (one variant `F8`), toolbar item `Save!`, microhelp `Save` / `Save changes`.
2. **Controls** `cb_save`, `cb_saveas`, `cb_savetoexcel`, `cb_save_to_ext_file`, `cb_save_to_file`,
   `cb_savedat`, `uo_save_as_button`.
3. **Events** `ue_save`, `ue_presave`, `ue_postsave` (declared in 29 `future_25` libraries),
   plus `ue_beforesave`.
4. **Functions/state** `of_save`, `of_save_data`, `of_set_save_post_prop`, `of_setsavemessagevalue`;
   flags `ib_save`, `ib_saved`, `ib_issue_saved`, `is_exit_with_save`, `li_savesuccess`.

Observed event table in `mtinv.pbd` (`919fa37d…`, ~807,687) for `w_header_lines_issue_arb_or`:
`ue_action`, `ue_save`, `ue_presave`, `ue_postsave`, `ue_notpostfeed`, `itemchanged`,
`ue_validate`, `dberror`, `retrieveend` — i.e. save is bracketed around DataWindow
validation and update, not just a button handler.

**Inference (medium):** `ue_save` orchestrates `ue_presave` → DataWindow `Update()` →
`ue_postsave`, with `dberror` handling failures. The bodies are not decoded.

### Record save vs. file export

Two different groups share the word "save":

- **Record save** — `m_save`/`ue_save`/`of_save`, writes business rows.
- **File export** — `cb_saveas`, `cb_savetoexcel`, `cb_save_to_ext_file`, `saveasascii`, with the
  stored dialog strings `Select File`, `Excel file (*.xls), *.xls` (`inv_r5.pbd`). These export report
  output; they do not persist records.

They must not be conflated in the migration: the first becomes a transactional command, the second a
report-export endpoint.

## 5. Security model

Observed strings and names:

- `n_security`, `inv_security`, `of_checksecuritystatus`
- denial message `"You are not allowed to save the data"`
- `SAVE_WITHOUT_POSTING`, `m_savewithoutpost`
- `"You are not allowed to do a new"` (new action)
- exit prompt `"Changes not saved"` / `"Save changes?"`

**Inference (high):** each command is gated by a permission check on the current user/role before it
executes, and the UI shows a fixed denial message. The permission source table is not established
(`sysuserperm` exists but is not linked by evidence).

## 6. Bilingual UI

The same screen frequently exists twice: `*_arb` (Arabic) and `*_eng` (English), e.g.
`w_issue_food_interaction_arb` / `_eng`, `w_issue_drug_interaction_arb` / `_eng`, and every
`m_mcv_*` menu has an `_arb` twin. `f_translate` and `gs_lang` are the translation hooks.

**Implication:** the target should use resource files + a culture switch, not duplicated pages.
This alone removes a large fraction of the 1,168 windows and 737 menus.

## 7. Persistence

- Business reads/writes go through DataWindows (`d_*`) and DataStores (`ds_*`).
- Some SQL is embedded as literals. Observed examples:
  - `inv_s2.pbd`: `update item_master set itm_din_num =' ' where itc_code =' '`
  - `sal_t2.pbd`: `update customer set cus_telephone_1 … sec_update_date ='2012-03-18 08:58:14.890000' where cus_serial =0`
  - other UPDATE literals target `customer_ext`, `characteristic_rep_form_i`, `serials`,
    `current_settings`
  - `future.pbd`: 124 `insert into t_db …` statements
- **DataWindow update metadata** (`updatewhere`, `updatekeyinplace`) is not present as readable text
  in any library, so per-DataWindow target table/key rules are Unknown.

**Consequence:** the database schema can be migrated from the recovered DDL, but the *application's*
write mapping (which DataWindow writes which table with which key) must be re-derived by testing or
by a PowerBuilder-aware decoder. This is the largest single technical risk in the project.

## 8. Audit and concurrency

`sec_insert_date`, `sec_update_date`, `sec_insert_uid`, `sec_update_uid` appear across tables (the
schema contains timestamp columns on most entities). `timestamp` is used 604 times.

**Inference (medium):** the app maintains its own audit columns rather than DB triggers; the target
should write these explicitly (or via `SaveChanges` interception) to keep data compatible.

## 9. Architecture risks for the rewrite

| Risk | Why |
|---|---|
| DataWindow semantics | Edit masks, validation, computed fields, update properties, retrieval arguments and buffer/status handling have no direct .NET equivalent |
| Framework behaviour | `w_master_detail` / `uo_dw_*` implement save/query/delete pipelines in P-code that is not decoded |
| Implicit transactions | DataWindow `Update()` may batch multiple tables in one transaction; the target must reproduce atomicity |
| Pervasive char padding | 1,641 `char(n)` columns; string comparison and trimming behaviour must be matched |
| Permission granularity | `n_security` check points are not enumerated; only "save"/"new" messages are visible |
| Report fidelity | Report output (`.xls`, ASCII) is generated by PB; layout must be rebuilt and compared |
| Dead code | 4 build copies and 573 files; some libraries are variants/old copies and must be excluded from scope |
