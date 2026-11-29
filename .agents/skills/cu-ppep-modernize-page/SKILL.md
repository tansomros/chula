---
name: cu-ppep-modernize-page
description: >-
  Modernize ASP.NET WebForms (.aspx) pages in CU-PPEP (Chula-PPS) using the
  established Chula-PPEP UX/UI design system while preserving 100% of VB.NET
  code-behind, GridView column indexes, and designer server controls. Use when
  asked to redesign, modernize, or beautify any CU-PPEP .aspx page.
---

# Modernize CU-PPEP WebForms Page

Use this runbook whenever modernizing one or more `.aspx` pages in `CU-PPEP\Chula-PPS`.

## Step 1: Inspect Before Editing
Read `<Page>.aspx`, `<Page>.aspx.vb`, and extract all `Protected WithEvents` controls from `<Page>.aspx.designer.vb`. Check:
- `GridView` `Cells(i)` indexes, `DataKeyNames`, `FindControl(...)`, and `RowCommand` `CommandSource` type checks (`ImageButton`, etc.).
- `UpdatePanel` triggers and `AutoPostBack` events (`OnTextChanged`, `OnCheckedChanged`).
- Legacy controls inside `<!-- ... -->` still declared in `.designer.vb`.
- `Request.Cookies("LANG")` bilingual logic and `Visible` toggles.

## Step 2: Select Matching Layout Pattern
Include `css/student-achievement.css?v=15` + `css/ppep-preceptor.css?v=3` (or `css/ppep-location.css?v=4` for tabbed forms).

1. **Directory / Search List (DataTable)** — *Reference: `Student.aspx`, `AssesseeList.aspx`, `AssesseeComment.aspx`*
   - `.ach-page` → `.ach-hero` (icon + title + subtitle + optional `.prc-year-pill` / actions)
   - `.ach-card.prc-filter-card` (clean responsive Bootstrap grid + aligned `.prc-filter-actions`)
   - `.ach-card` with `.ach-count-pill` + `.ach-dt-wrap` + custom `#tb<PageName>` table
   - Non-bold `.prc-code-text` / `.prc-student-name`, `.prc-status-pill` (`done`/`pending`), tonal `.prc-act-eval` / `.std-act-btn` buttons, TH/EN DataTables init via `LANG` cookie.
2. **Filter & GridView Table** — *Reference: `Requirements.aspx`, `ResultProceptor.aspx`, `AssessmentResultPreceptor.aspx`*
   - Wrap `<asp:GridView CssClass="table prc-grid">` inside `.prc-grid-wrap` (auto-hides when empty via CSS).
   - Use `.prc-qty-input` for numeric inputs, `.prc-radio-list` for inline radios, `.prc-inline-alert` for `lblValidate`/`lblResult`, and `.prc-progress-bar` inside `UpdateProgress`.
3. **Multi-Tab Detail Form** — *Reference: `Location.aspx`, `Student_Reg.aspx`*
   - Use `.reg-tabs-nav` with bilingual `.loc-tab-th` + small `.loc-tab-en` subtitle underneath (white contrast `rgba(255,255,255,0.88)` on active green tab).
4. **Student Evaluation Form** — *Reference: `AssesseeEvaluationGroup.aspx`, `AssessmentStudent.aspx`, `AssessmentStudentComment.aspx`*
   - `.prc-profile-layout` student summary card (rounded `.prc-avatar-frame` + `.prc-info-grid`)
   - `.prc-grade-pills` for A–F grade selectors, `.prc-check-list` (`.prc-check-pros` / `.prc-check-cons`) in equal 6+6 columns, `.prc-round-summary` for live score totals, and `.prc-action-bar` footer.
5. **Centered Form / Report / PDF Viewer** — *Reference: `ChangePassword.aspx`, `ReportConditionBySubject.aspx`, `ReportViewerStudentBio.aspx`*
   - `.prc-centered-wrap` (with `.prc-pw-toggle` eye buttons & `.prc-success-card`), `.prc-report-wrap`, or `.prc-pdf-card` (toolbar + dark slate `.prc-pdf-stage` + `.prc-pdf-loader` + fullscreen toggle + open-in-new-tab).

If adding a new CSS file under `css\`, register `<Content Include="css\<file>.css" />` in `Chula-PPEP.vbproj` and bump `?v=N`.

## Step 3: Mandatory UTF-8 BOM & Verification
After editing, **always ensure UTF-8 with BOM (`EF BB BF`)** on every touched `.aspx` file (since `write_file`/`edit_file` may save UTF-8 without BOM, which breaks Thai rendering in ASP.NET WebForms) and run this PowerShell check to guarantee **0 missing designer controls** and valid `.vbproj` XML (never use `$matches` as a variable name because `-notmatch` overwrites automatic `$Matches`):

```powershell
$base = 'd:\Projects\Chula\CU-PPEP\Chula-PPS'
$pages = @('<PageName>')
$utf8Bom = New-Object System.Text.UTF8Encoding($true)
$totalMissing = 0
foreach ($p in $pages) {
    $aspxPath = "$base\$p.aspx"
    $aspx = [System.IO.File]::ReadAllText($aspxPath, [System.Text.Encoding]::UTF8)
    [System.IO.File]::WriteAllText($aspxPath, $aspx, $utf8Bom)
    $designer = Get-Content -Raw "$base\$p.aspx.designer.vb"
    $ctrlMatches = [regex]::Matches($designer, 'Protected WithEvents (\w+) As ([^\r\n]+)')
    $missing = @()
    foreach ($m in $ctrlMatches) {
        $id = $m.Groups[1].Value
        if ($aspx -notmatch "ID=`"$id`"") { $missing += $id }
    }
    $totalMissing += $missing.Count
    Write-Host ("{0,-32} : {1,2}/{2,2} OK | BOM=True | missing={3}" -f "$p.aspx", ($ctrlMatches.Count - $missing.Count), $ctrlMatches.Count, $missing.Count)
    if ($missing.Count -gt 0) { Write-Host "  MISSING: $($missing -join ', ')" }
}
[xml]$proj = Get-Content -Raw "$base\Chula-PPEP.vbproj"
Write-Host "Chula-PPEP.vbproj XML valid: $($null -ne $proj)"
if ($totalMissing -gt 0) { exit 1 }
```
