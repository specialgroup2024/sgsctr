# 04 — Target architecture: ASP.NET Core

This document proposes the replacement architecture and maps each PowerBuilder construct to a .NET
equivalent. It is a **design proposal**, not a description of observed behaviour.

## 1. Recommended stack

| Concern | Choice | Why |
|---|---|---|
| Runtime | .NET 8 (LTS) | Long support window; current at time of writing |
| Web | ASP.NET Core Razor Pages **or** Blazor Server | Data-dense internal forms; Blazor Server keeps state like a desktop app without a SPA build |
| Data | EF Core 8 + `Npgsql.EntityFrameworkCore.PostgreSQL` | Schema-first mapping to the recovered DDL; migrations for review |
| DB | PostgreSQL 15/16 | Target |
| Auth | ASP.NET Core Identity + policy/claims authorization | Replaces `n_security` / `of_checksecuritystatus` |
| Validation | FluentValidation + DataAnnotations | Replaces DataWindow validation rules |
| Grids | A mature JS grid (AG Grid / Tabulator) or a Blazor grid component | DataWindow replacement: paging, editing, totals, export |
| Reports | QuestPDF (PDF), ClosedXML (xlsx), CsvHelper | Replaces PB report/`saveasascii`/`.xls` output |
| Jobs | `BackgroundService` + Quartz.NET or Hangfire | Posting, period close, long reports |
| Logging | Serilog + OpenTelemetry | Audit and diagnostics |
| Tests | xUnit + Testcontainers (PostgreSQL) | Parity tests against a real PG |

If the team prefers a thinner first step, start with **Razor Pages + minimal APIs**; Blazor can be
introduced per screen.

## 2. Solution layout

```
src/
  Future.Domain/            entities, value objects, domain services, rules
  Future.Infrastructure/    EF Core DbContext, configurations, migrations, Npgsql
  Future.Application/       commands/queries (handlers), DTOs, validation, save pipeline
  Future.Web/               Razor Pages / Blazor components, auth, layout, menus
  Future.Reports/           report models + exporters (PDF/xlsx/CSV)
  Future.Jobs/              posting, period close, scheduled work
tests/
  Future.Domain.Tests/
  Future.Application.Tests/
  Future.IntegrationTests/  Testcontainers PostgreSQL + seed data
  Future.ParityTests/       golden SQL + fixture comparisons
```

Keep **one DbContext** for the migrated schema. Do not split by module until the schema stabilises;
the 473 FKs cross module boundaries heavily.

## 3. Construct mapping

| PowerBuilder | Target | Notes |
|---|---|---|
| `future.exe` + `PBVM90.dll` | ASP.NET Core host | No desktop runtime |
| `w_genapp_frame` | `_Layout.cshtml` / `MainLayout.razor` + navigation | One shell |
| `n_appmanager` (global state) | `IAppContext` scoped service: user, company, fiscal year, culture, permissions | Registered in DI; no globals |
| `m_mcv_frame` + 48 `m_mcv_*` menus | Menu configuration (DB or JSON) filtered by permission | One menu tree, not 48 objects |
| `*_arb` / `*_eng` windows | Resource files (`SharedResources.ar.resx`, `.en.resx`) + culture switch | Removes duplicated screens |
| `f_translate` | `IStringLocalizer` | |
| `w_master_detail` / `w_mcv_sheet` | `MasterDetailPage<THeader, TLine>` base page/component | Header + lines, toolbar verbs |
| `uo_dw_master` / `uo_dw_detail` | `MasterGrid` / `DetailGrid` components + `IEditableGrid<T>` behaviours | Dirty tracking, validation, totals |
| `d_*` DataWindow (3,414) | Query + DTO + grid definition (per screen) | Not 1:1; group by shape |
| `ds_*` DataStore (328) | Repository/service method returning `IReadOnlyList<T>` | Non-visual data access |
| `s_*` structures (261) | `record` / `class` DTOs | |
| `f_*` global functions (151) | Domain services (`IPricingService`, `IPostingService`, …) | Name-preserving where practical |
| `of_*` object functions (620) | Methods on services/components | |
| `ue_action("SAVE")` | `SaveCommand` handler | See §4 |
| `ue_presave` / `ue_postsave` | `SavePipeline` behaviours / `SaveChangesInterceptor` | See §4 |
| `ue_new` / `ue_edit` / `ue_delete` / `ue_query` | `CreateCommand`, `UpdateCommand`, `DeleteCommand`, `SearchQuery` | |
| `of_checksecuritystatus` | `[Authorize(Policy="...")]` + `IAuthorizationService` check in handlers | |
| `"You are not allowed to save the data"` | Localized `ProblemDetails` / toast | Keep exact text for parity if required |
| `cb_saveas` / `cb_savetoexcel` | `GET /reports/{id}/export?format=xlsx\|csv` | Streaming download |
| `Data\item.txt` style export | CSV endpoint + optional file-drop integration | |
| `sec_insert_*` / `sec_update_*` | `SaveChangesInterceptor` populating audit columns | Keeps DB compatible |

## 4. Command and save pipeline

Reproduce the PB command vocabulary as an explicit application layer. This is the seam that makes
parity testable.

```csharp
public interface IWindowCommand { string Name { get; } }          // "NEW", "EDIT", "SAVE", ...
public sealed record SaveCommand(string Window, int? Id, bool Silent) : IWindowCommand
{
    public string Name => Silent ? "SAVESILENT" : "SAVE";
}

public sealed class SaveHandler : IRequestHandler<SaveCommand, SaveResult>
{
    public async Task<SaveResult> Handle(SaveCommand cmd, CancellationToken ct)
    {
        await _security.EnsureAllowedAsync(cmd.Window, "SAVE", ct);   // of_checksecuritystatus
        await _pipeline.RunAsync(new PreSave(cmd), ct);               // ue_presave
        await using var tx = await _db.Database.BeginTransactionAsync(ct);
        var result = await _unitOfWork.SaveChangesAsync(cmd, ct);     // DataWindow Update()
        await _pipeline.RunAsync(new PostSave(cmd, result), ct);      // ue_postsave
        await tx.CommitAsync(ct);
        return result;
    }
}
```

Design rules:

- **One transaction per save**, spanning every table the screen writes — the PB `Update()` batches
  tables and the target must match atomicity.
- **Pre/post hooks are explicit pipeline behaviours**, not hidden event handlers, so they can be
  listed and tested.
- **`SAVESILENT`** is a flag on the same handler, not a separate path, unless testing shows a
  different rule set.
- **Optimistic concurrency**: add `xmin` (Npgsql) or a `rowversion`-style column only after checking
  how the PB app handles concurrent edits. By default, mimic last-write-wins if that is what the
  source does.

## 5. Master-detail screens

Most business screens are header + lines. Model them once:

```
/w/{module}/{screen}
  header form (THeader)
  lines grid (TLine) with add/edit/delete, totals, validation
  toolbar: New | Edit | Delete | Save | SaveSilent | Query | ClearQuery | Retrieve
```

- `THeader` and `TLine` are EF entities with a navigation collection.
- The grid edits a tracked list; `SaveChanges` writes header and lines in one transaction.
- Totals are computed in the domain (not the grid), because PB DataWindows compute them in expressions
  that are not visible statically. Derive rules from business users and test them.
- Retrieval arguments become query parameters bound to `SearchQuery`.

## 6. Security

`n_security` + `of_checksecuritystatus` currently gate commands with fixed denial messages. In .NET:

- **Policies per command**: `Save.Item`, `Delete.Item`, `Post.Journal`, etc.
- **Claims** carry company/store scope; a global query filter enforces tenant isolation.
- **Deny messages** are localized and returned as `403` with the same wording where parity matters.
- **Audit** every denied and allowed command to a table (the source only shows messages, not an audit
  trail — confirm before adding).

**Unknown:** the permission granularity and the source of permissions (`sysuserperm` is a candidate
but unproven). Do not invent a role model; derive it from the source's actual checks.

## 7. Company / fiscal-year scoping

`company` is the hub of the schema (55 FKs). The target must treat company scope as ambient context,
like `n_appmanager` does:

```csharp
public interface IAppContext
{
    int CompanyId { get; }
    int FiscalYearId { get; }
    string UserId { get; }
    CultureInfo Culture { get; }
}
```

Apply `HasQueryFilter(e => e.CompanyId == _ctx.CompanyId)` on company-scoped entities, and always set
`CompanyId` on insert from context — never from the request body.

## 8. Reporting and export

Replace the `saveas` family (`cb_saveas`, `cb_savetoexcel`, `cb_save_to_ext_file`,
`cb_save_to_file`, `cb_savedat`) with:

| Source control | Target |
|---|---|
| `cb_saveas` | `ExportFormat.Xlsx` / `.Csv` / `.Pdf` from a report model |
| `cb_savetoexcel` | xlsx via ClosedXML |
| `cb_save_to_ext_file` | CSV/ASCII with the same column order and delimiters |
| `cb_save_to_file` | CSV download or configured drop folder |
| `cb_savedat` | dataset snapshot export (confirm semantics first) |

Rules:

- Reuse the same report model for screen, PDF and Excel so figures cannot diverge.
- Keep the source's column order and headers where parity is required; `item.txt` is a reference
  sample of the CSV dialect (comma-separated, 104 fields).
- Stream large exports; do not buffer 120 MB in memory.

## 9. Data access rules

- Schema-first: generate entities from the migrated PostgreSQL schema, then hand-tune names.
- No dynamic SQL built from UI strings; the PB app embeds literals, but the target must parameterize.
- Map the 1,641 `char(n)` columns to `string` with explicit `HasMaxLength` + `IsFixedLength` where it
  matters for padding.
- `numeric(p,s)` → `decimal` with `HasPrecision(p, s)`; never `double`.
- `timestamp` → `DateTime` (`Kind.Unspecified`), `date` → `DateOnly`, `time` → `TimeOnly`.
- Enable `EnableRetryOnFailure` only for transient faults, not for business retries.

## 10. Parity traps (plan for them)

| Trap | Mitigation |
|---|---|
| DataWindow update rules unknown | Build a capture harness; log SQL per screen; compare with PB output |
| Computed/total columns | Derive from user interviews + fixture data; unit-test totals |
| Edit masks and code lookups | Reproduce as validation + lookup components; data-drive from the same tables |
| Implicit "dirty" semantics | Explicit `IsDirty` tracking in grid components |
| Message text | Extract all user-facing strings from libraries (they are readable) into resources |
| Bilingual layout | RTL support (`dir="rtl"`) for Arabic; single component tree |
| Report fidelity | Golden-file tests on exported xlsx/csv |
| Silent save | One handler with a flag; test both paths |
| Posting side effects | Posting text exists in `fas_s1.pbd` (`"There is no accounts to be posted"`); model posting as a domain service with explicit rules |

## 11. What not to do

- Do not auto-translate 1,168 windows 1:1. Group them by framework shape and module; many are
  variants (`_arb`, `_eng`, `_old`, `_RADY`) that collapse into one page.
- Do not copy PB `UPDATE` literals into the target; they contain placeholder values
  (e.g. `sec_update_date ='2012-03-18 …'`) and are not live statements.
- Do not move to `timestamptz`, `text` everywhere, or identity-everywhere before the parity tests
  justify it.
