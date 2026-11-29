# Chula Workspace UX/UI & Engineering Guidelines

## 1. CU-PPEP (`CU-PPEP/Chula-PPS` — ASP.NET WebForms VB.NET)

### Visual Design System & Brand Tokens
- **Palette**:
  - Primary Chula Pharmacy Green: `#008749` / `#006b3a` (surface `#f0fdf6` / `#ebfaf2`, border `#c2e7d5` / `#bbe8d3`)
  - Accent Chula Pink: `#de5c8e` / `#c74878`
  - Semantic accents: Info Blue `#2563eb`, Warning Amber `#f59e0b`, PDF/Danger Rose `#e11d48`
  - Slate Neutrals: `#0f172a` (primary text), `#334155` (body), `#64748b` (muted/EN subtitle), `#e2e8f0` (borders), `#f8fafc` / `#f4f7fa` (soft surfaces)
- **Shared Modern Stylesheets** (reuse these before creating new ones; register any new CSS under `css\` in `Chula-PPEP.vbproj` and bump `?v=N` on edits):
  - `css/ppep-layout.css` — Master layout, white Phra Kiao logo (`images/chulalogo-w.png`), mobile header clearance (`body.ppep-modern .main-header { height: auto !important; max-height: none !important; }`)
  - `css/student-achievement.css` — Core `.ach-page`, `.ach-hero`, `.ach-card`, `.ach-btn`, `.ach-count-pill`, `.ach-dt-wrap`, `.std-*`
  - `css/ppep-preceptor.css` — `.prc-*` filter cards, modern `GridView` (`.prc-grid-wrap` / `.prc-grid`), status pills, grade pills, checklist cards, student profile summary card, centered auth/report cards, modern PDF viewer (`.prc-pdf-*`)
  - `css/ppep-location.css` — `.reg-tabs-nav` bilingual tab navigation (`.loc-tab-th` + `.loc-tab-en`)
  - `css/ppep-home.css` & `css/ppep-default.css` — Home dashboard and Login portal

### User UX/UI Preferences
- **Non-bold student code & name**: Student IDs (`รหัสนิสิต`) and Student Names (`ชื่อ-นามสกุล`) in tables MUST use normal weight (`font-weight: 400`), never bold.
- **Bilingual TH/EN support**: Preceptor, training-site, and policy pages support international sites. Detect language via `HttpCookie("LANG")` (`"en"` vs Thai) where dynamic switching applies, and pair Thai labels/tabs with subtle English subtitles.
- **Active tab contrast**: On active green tabs (`#008749` background), English subtitles (`.loc-tab-en`) MUST use high-contrast light text (`rgba(255, 255, 255, 0.88)`), never green text.
- **Clean DataTables**: Default `pageLength` MUST be `10` on all DataTables (never `25`), use concise search labels (`ค้นหา` / `Filter`) with comfortable spacing, and disable sorting on action columns.
- **No mobile overlap**: Never set fixed `height: 50px` on `.main-header` so mobile stacked headers never overlap Hero Banners.

### ASP.NET WebForms VB.NET Safety Rules
- **UTF-8 with BOM on all `.aspx` files**: Always ensure every edited/created `.aspx` file in `CU-PPEP/Chula-PPS` has a UTF-8 BOM (`EF BB BF`) after writing (e.g., via `[System.IO.File]::WriteAllText($p, $content, (New-Object System.Text.UTF8Encoding($true)))`). Without BOM, ASP.NET WebForms on Windows Thai locale misreads files as `windows-874` and corrupts Thai text.
- **Single-quoted attributes with inline VB**: When an HTML attribute (like `href`) contains `<%= ... row("Col") ... %>` with double quotes, wrap the HTML attribute in single quotes (`href='...<%= ... row("Col") %>...'`) so IDE HTML formatters never split the VB string literal across lines.
- **Single-statement `<% ... %>`**: Keep every inline `<% ... %>` block to a single VB statement. Never place multiple `Dim`/statements in one block or embed quoted VB `If(...)` inside HTML attributes like `class="..."` (IDE auto-formatting breaks line wrapping). Use separate `<% If ... Then %> ... <% Else %> ... <% End If %>` tags.
- **Never wrap `runat="server"` inside `<% If %>`**: Keep `<asp:GridView>` and other server controls unconditionally in the control tree; hide empty wrappers via CSS (`.prc-grid-wrap:not(:has(table)) { display: none; }`).
- **100% Designer & Code-Behind Parity**: Preserve all `Protected WithEvents` control IDs and exact control types (`Button`, `LinkButton`, `ImageButton`), `GridView` column indexes (`Cells(i)`), `DataKeyNames`, `FindControl(...)` targets, `UpdatePanel` triggers, and legacy controls inside `<!-- ... -->` if declared in `.aspx.designer.vb`.
- **Never reuse `id="tbuser"`**: `Site.Master` attaches a legacy date-sort on column 7 to `#tbuser`. Always use a unique page-scoped table ID (e.g., `#tbStudentList`, `#tbAssesseeList`).
- **Avoid `.mailbox-messages` iCheck**: Do not apply `.mailbox-messages` to checkboxes/radios on modernized pages (iCheck breaks after `UpdatePanel`/`AutoPostBack`). Use native inputs with `accent-color: #008749`.
- **Clean `<head>`**: Remove obsolete `<meta http-equiv="Content-Type" content="text/html; charset=windows-874" />` and duplicate legacy jQuery 1.9/1.10 script tags (`Site.Master` handles UTF-8, jQuery, Bootstrap, Select2, and DataTables).

## 2. CU-PFIS (`CU-PFIS/src/vuewebui` — Vue 3 + Vuetify)
- Use `CHULALONGKORN` OTF font for headings (`h1`–`h6`, `.text-h1`–`.text-h6`).
- Maintain high-contrast muted text (`on-surface-variant: '#1F2430'`) for readable PDPA/body content.
- Use DataTables.net (`datatables.net-vue3`, `src/styles/datatables.css`, `th.json`/`en.json`) for list views, wide content container, and compact sidebar submenu indentation.
