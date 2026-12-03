# Domain Glossary & Workflows — CU-PFIS

Shared vocabulary for **CU-PFIS** (**Chula Pharmacy Faculty Information System** / **ระบบสารสนเทศคณะเภสัชศาสตร์ จุฬาลงกรณ์มหาวิทยาลัย**) — use these terms consistently in code (entity/property names), UI copy, requirements, and commit messages so a Thai business term always maps to the same English identifier. Where a detail is marked "pending confirmation," it requires stakeholder sign-off from the requirement meeting (see `Q01–Q18` in [roadmap.md](roadmap.md) and [known-issues.md](known-issues.md)).

---

## 1. Core Domain Entities & Bilingual Glossary

### System Identity
- **CU-PFIS** — official abbreviation / short name of the system.
  - **Thai Name:** ระบบสารสนเทศคณะเภสัชศาสตร์ จุฬาลงกรณ์มหาวิทยาลัย
  - **English Name:** Chula Pharmacy Faculty Information System

### Organization & Cross-Cutting (`ReferenceData`)
- **AcademicYear (ปีการศึกษา)** — the primary partitioning dimension for historical data (kept for at least 10 years), statistics, license pass rates, and annual Abstract compilations. Note: must distinguish between Academic Year (ปีการศึกษา), Fiscal Year (ปีงบประมาณ), and Calendar Year (ปีปฏิทิน) per module.
- **Department (ภาควิชา / หน่วยงาน / สังกัด)** — academic department or administrative unit within the Faculty of Pharmaceutical Sciences.
- **Major / Track (สาขาวิชา)** — student specialization tracks referenced in licensure and student records:
  1. `IndustrialPharmacy` (สาขาวิชาเภสัชกรรมอุตสาหการ — corresponds to `IP1`, `IP2`)
  2. `PharmaceuticalCare` (สาขาวิชาการบริบาลทางเภสัชกรรม — corresponds to `PC1`, `PC2`)
- **AdmissionRound (รอบสมัครเข้าศึกษา)** — 2-tier admission round hierarchy (`req071169.pdf` pages 4–5):
  1. **รอบ Portfolio:** `Port โอลิมปิกวิชาการ`, `Port ภาษาอังกฤษ`
  2. **รอบ Quota:** `Quota สาธิตจุฬาฯ`, `Quota กีฬาชาติ`, `Quota จุฬาชนบท`, `Quota มหาดไทย`, `Quota กำเนิดวิทย์`
  3. **รอบ กสพท.**
- **DocumentTemplate (แม่แบบเอกสาร/รายงาน)** — configurable or standard templates used for exporting CVs, training approval memos, annual Abstract books, and annual reports (PDF/Word/Excel).

### Faculty Profile (`Faculty`)
- **FacultyMember (อาจารย์)** — academic staff member of the faculty. Identified by a stable personnel/staff code (`PersonnelCode`), with bilingual name (`NameTh`, `NameEn`), academic position (`AcademicPosition` / ตำแหน่งทางวิชาการ), and contact info.
- **FacultyProfile (ข้อมูลอาจารย์)** — composite profile of a `FacultyMember` comprising personal details, academic positions, education history (`FacultyEducation`), publications (`FacultyPublication`), and completed/approved trainings (`TrainingRequest`). Supports individual and bulk PDF export and periodic update reminders.
- **FacultyPublication (ผลงานตีพิมพ์)** — research papers/publications linked to a `FacultyMember`. May be entered manually/imported or synced from **Scopus** (pending API/credential confirmation).

### Training & Academic Budget (`Training`)
- **TrainingCategory (ประเภทการอบรม)** — 4 distinct categories defined in the scope (`req071169.pdf` pages 2–4):
  1. `AcademicFunded` (1.1 การอบรมที่ใช้เงินวิชาการ) — requires budget check, bank account info for finance, and approval workflow.
  2. `NonAcademicFunded` (1.2 การอบรมที่ไม่ใช้เงินวิชาการ) — requires approval workflow without cutting academic budget.
  3. `FacultyOrganized` (1.3 การอบรมที่คณะเป็นผู้จัด เช่น สัมมนาคณาจารย์, การอบรม UIC) — does **not** require approval; recorded by staff via a dedicated **"สำหรับเจ้าหน้าที่"** form selecting participating faculty members from a dropdown/multi-select.
  4. `ShortTermOrOverseas` (1.4 การอบรมระยะสั้น / ต่างประเทศทางวิชาการ) — does **not** require approval; recorded by faculty/HR/staff for CV and statistics.
- **TrainingWorkType (ประเภทของงานประชุม/อบรม)** — classification of the event topic, e.g., `วิจัย` (Research), `วิชาการ` (Academic).
- **TrainingRequest (คำขอ/รายการอบรม)** — a record of a faculty member's training attendance or request. Tracks event details, dates, expenses, bank account info (for reimbursement, strictly access-controlled), verification status (`กำลังดำเนินการ`), and approval status (`อนุมัติ`).
- **Staff Training Views (2 มุมมองหลักของเมนูการอบรม):**
  1. **เมนู "ข้อมูลอบรมของอาจารย์" (Per-Faculty Budget & Training Summary):** displays faculty name + academic title, department, annual support budget (default 10,000 THB/person/year, configurable per year), amount used, and remaining balance.
  2. **เมนู "ชื่องานประชุม/อบรมทั้งหมด" (Per-Event Summary):** displays event name, work type (วิจัย/วิชาการ), average cost per person, event dates, and expandable list/icon of participating faculty members with individual amounts used.
- **TrainingBudgetPolicy (เกณฑ์งบประมาณอบรมรายปีงบประมาณ)** — configurable annual budget allocation per faculty member per **Thai Fiscal Year (ปีงบประมาณ: 1 ต.ค. – 30 ก.ย.)** (default: **10,000 THB/person/fiscal year**, reset annually, configurable per year rather than hardcoded — `A06`).
- **TrainingBudgetLedger (สมุดคุมงบประมาณอบรม)** — append-only ledger tracking budget movements for a `FacultyMember` per `FiscalYear`: `Reserve` (กันวงเงินชั่วคราวก่อนอนุมัติ), `Consume` (ตัดยอดจริง **หลังคณบดีลงนาม/อนุมัติ** — `A05`), `Release` (คืนวงเงินเมื่อยกเลิกก่อนอนุมัติ), and **Future Quota Borrowing** (`BorrowAdvance` / `CarryForwardDeduction` — กรณีอาจารย์ใช้ครบวงเงินปีปัจจุบันและยืมโควต้าปีงบประมาณถัดไปของตนเองมาใช้ล่วงหน้า ยอดปีถัดไปจะถูกหักลดลงตามจำนวนที่ยืม — `A06`).

### Student Profile, Achievements & Graduate Tracking (`Students`)
- **Student (นิสิต / บัณฑิต)** — pharmacy student or graduate, identified by `StudentCode` (รหัสนิสิต) and cohort/admission year (`CohortYear` / รุ่นปีที่เข้าศึกษา).
- **StudentProfile (นิสิต)** — comprehensive student profile combining general info, academic advisor (`Advisor`), project advisor (`ProjectAdvisor`), high school education, professional practice rotations (การฝึกงานจาก CUPPEP), admission round (`AdmissionRound` / รอบรับเข้า), senior project, verified achievements (`StudentAchievement`), license exam results (`LicenseExamResult`), graduate employment (`GraduateEmployment`), and employer evaluation (`EmployerEvaluation`).
- **StudentAchievement (ผลงานและรางวัลนิสิต)** — student awards, competitions, or scholarships submitted via CUPPEP and verified by faculty staff in this system before appearing on the `Students`.
- **GraduateEmployment (ข้อมูลการได้งานทำ)** — graduate employment status tracked across two sources:
  1. **Faculty Round (ข้อมูลรอบคณะ)** — initial survey submitted via CUPPEP.
  2. **Chula Final Dataset (ข้อมูลชุด Final จากจุฬาฯ)** — central university employment survey, treated as the **authoritative baseline (ยึดข้อมูลจุฬาฯ เป็นหลัก)** and verified/reconciled by staff.
- **EmployerEvaluation (ข้อมูลผู้ใช้บัณฑิต)** — satisfaction/evaluation responses submitted by graduates' supervisors (ผู้บังคับบัญชา) via Google Form/Sheet, matched to the corresponding `Student`.

### Professional License (`ProfessionalLicense`)
- **LicenseExamResult (ผลสอบใบประกอบวิชาชีพ)** — pharmacy licensure exam results submitted by students via CUPPEP and aggregated in this system.
- **LicenseExamType (ประเภทการสอบใบประกอบ)** — exam components specified in the scope:
  - Core track: `CC1`, `CC2`
  - Industrial Pharmacy track: `IP1`, `IP2`
  - Pharmaceutical Care track: `PC1`, `PC2`
- **LicensePassSummary (สรุปผลสอบใบประกอบตามรุ่น)** — headcount and percentage of students passing each exam component and receiving their license, grouped by student cohort (`CohortYear`).

### Senior Projects & Utilization (`SeniorProjects`)
- **SeniorProject (โครงงานนิสิต / Senior Project)** — individual or group research project linked to student members (`SeniorProjectMember`) and faculty advisors (`SeniorProjectAdvisor`). Stores the actual project **PDF file** (not just a Google Drive link) and publication flag (`IsPublished` / สถานะเผยแพร่).
- **AbstractCompilation (เล่มรวมบทคัดย่อรายปี)** — automated compilation of project abstracts for a selected `AcademicYear` by extracting the abstract page (specified as **page 3 of the PDF** in the scope document, subject to validation against sample files).
- **ProjectUtilization (การใช้ประโยชน์จากโครงงาน)** — post-completion tracking filled in by the project advisor describing how the senior project has been utilized.

---

## 2. Core Business Workflows

### 2.1 Training Verification & Approval Workflow (`Training` — `A04`, `A05`, `A06`)
> **Critical distinction:** "Staff Verification (ตรวจข้อมูลถูกต้อง)" and "Dean Approval Notification (แจ้งอนุมัติหลังคณบดีลงนาม)" are two separate steps.

- **Confirmed Channel — Option B (`A04`):** Faculty fill training requests directly in `CU-PFIS`, plus **Excel import** is supported for historical training data migration.
  1. Faculty fills training request in the system (`Draft` → `Submitted`).
  2. System notifies staff → Staff reviews and either **Requests Revision (ขอแก้ไข)** or **Marks Verified (รับข้อมูลถูกต้อง / กำลังดำเนินการ)**.
  3. System generates the official PDF memo and emails it (bilingual TH/EN) to the faculty member to print/submit for the Dean's physical/external signature. (Before Dean approval, request/reservation can still be cancelled.)
  4. Once signed by the Dean outside the system, staff records **Approved (อนุมัติ)** in the system → **Budget is deducted (`Consume`) in `TrainingBudgetLedger`** (`A05`), applying **Future Fiscal-Year Quota Borrowing** if exceeding current fiscal-year balance (`A06`), system notifies the faculty member, and reflects the training on the `Faculty`.
- Note: `FacultyOrganized` (ประเภทที่ 3) and `ShortTermOrOverseas` (ประเภทที่ 4) do **not** require the approval request workflow above.

### 2.2 Student Achievement Verification (`Students` — `A02`, `A08`)
```text
Student self-confirms in CUPPEP (no file attachment required)  →  Synced to CU-PFIS (Pending Review)
  →  Staff reviews  →  [Request Revision] OR [Approve/Verify (ตกลง)]
  →  Displayed on Students
```

### 2.3 Graduate Employment Reconciliation (`Students` — `A07`)
```text
1st Round (Faculty via CUPPEP displayed in CU-PFIS)
  →  Staff manually rechecks by eye against Chula Final data
  →  Staff edits & confirms authoritative employment record directly in CU-PFIS (RecheckedVerified)
  →  Re-imports from CUPPEP must NEVER silently overwrite staff-confirmed records
  (Syncing confirmed data back to CUPPEP is deferred for future planning)
```

### 2.4 Senior Project Abstract Compilation & Utilization Reminder (`SeniorProjects` — `A10`, `A11`, `A12`)
1. **Project & PDF Upload:** Staff creates `SeniorProject`, links students & advisors, uploads the full PDF, and sets publication status (`Publish` — searchable/viewable by **Staff, Faculty, and Students only**, not public).
2. **Annual Abstract Book (`A11`):** Staff selects an `AcademicYear` → System auto-detects the Abstract page within **pages 3–5** (first line containing centered `"Abstract"`), allows staff preview/manual override for scanned or non-standard PDFs → Compiles into an annual Abstract Book PDF containing **Cover Page (page 1)** followed directly by each project's Abstract page.
3. **Utilization Reminder Loop (`A12`):**
   - Starts **1 full year after Publication Date (`PublishedDate`)**.
   - For legacy/older projects, Staff has a **manual trigger button** to send a reminder; subsequent annual reminders count from **`LastRemindedAt`**.
   - Sends a bilingual reminder email to the project advisor once per year.
   - Stops immediately once utilization is recorded **or** after **3 reminders / 3 years** with no response.

---

## 3. External Systems & Integration Boundaries

- **CUPPEP (ระบบฝึกปฏิบัติงานวิชาชีพเภสัชกรรม):**
  - Existing system used by students and faculty for pharmacy practice rotations.
  - **Existing data pulled from CUPPEP:** Student general info, academic advisor, project advisor, high school education, and internship/rotation records.
  - **Implemented new inputs in CUPPEP (`CU-PPEP/Chula-PPS` & `CU-PPEP/sql/01–05`, completed 2026-12-01):** Admission round (`dbo.Students.AdmissionRound` on `Student_Reg.aspx`/`Student_Bio.aspx`), senior project info & co-advisors (`dbo.StudentSeniorProjects`, `dbo.StudentSeniorProjectCoAdvisors` on `StudentSeniorProject.aspx`), student achievements (`dbo.StudentAchievements` on `StudentAchievement.aspx`/`StudentAchievementModify.aspx`), and 1st-round graduate employment (`dbo.StudentEmployment` on `StudentEmployment.aspx`). *(Deferred on `CU-PPEP` side: license exam checklist `CC1/CC2`, `IP1/IP2`, `PC1/PC2` will be added to `Chula-PPS` later).*
  - **Sync rule:** Being the Master System does **not** mean blindly overwriting CUPPEP or letting repeated CUPPEP imports overwrite staff-corrected records in **CU-PFIS**. Conflicts go to a review queue with full provenance (`SourceSystem`, `SourceRecordId`, `ImportedAt`).
- **Google Form / Google Sheet / Google Drive:**
  - Used for **Employer Evaluation (ผู้ใช้บัณฑิต)** and potentially **Training Option A** or legacy data migration.
  - Sheet imports must use stable unique identifiers/timestamps, never row numbers (which shift when rows are edited/deleted).
- **Chula Central Employment Data (ข้อมูลการได้งานทำชุด Final จากจุฬาฯ):**
  - Imported to reconcile and serve as the primary truth for graduate employment.
- **Scopus:**
  - Proposed optional source for pulling `FacultyPublication` records into `Faculty` (subject to API key/institutional access confirmation `Q16`).

### 3.1 Cross-System Data Ownership & Integration Matrix

| ชุดข้อมูล (Dataset) | แหล่งข้อมูลตาม Scope (`req071169.pdf`) | หน้าที่ของระบบหลัก (`CU-PFIS`) | ขอบเขตฝั่ง `CUPPEP` / ภายนอกที่ต้องยืนยัน |
| --- | --- | --- | --- |
| ข้อมูลทั่วไปนิสิต / อาจารย์ที่ปรึกษา / การศึกษามัธยม / การฝึกงาน | `CUPPEP` (มีอยู่เดิม) | ดึงข้อมูลและเชื่อมโยงแสดงใน `Students` | ตรวจสอบโครงสร้างฟิลด์ ช่องทางเชื่อมต่อ และรหัสจับคู่ (`StudentCode`) |
| รอบรับเข้า (`AdmissionRound`) / ข้อมูลโครงการเบื้องต้น | พัฒนาแล้วใน `CUPPEP` (`dbo.Students.AdmissionRound`, `dbo.StudentSeniorProjects` + `CoAdvisors`) | ดึงข้อมูลและดูแลข้อมูลหลักแสดงใน `Students` / `SeniorProjects` | หน้ากรอกใน `Chula-PPS` เสร็จแล้ว (`Student_Reg.aspx`, `StudentSeniorProject.aspx`) — เหลือเชื่อมดึงข้อมูลใน `SqlCuppepDataSource` |
| ผลงานและรางวัลนิสิต (`StudentAchievement`) | พัฒนาแล้วใน `CUPPEP` (`dbo.StudentAchievements`) | เจ้าหน้าที่ตรวจสอบ ขอแก้ไข หรือรับรอง (`Verified`) ก่อนแสดงใน `Students` | หน้ากรอกใน `Chula-PPS` เสร็จแล้ว (`StudentAchievement.aspx`, `StudentAchievementModify.aspx`) — เหลือเชื่อมซิงก์ใน `CU-PFIS` Phase 3 |
| การได้งานทำ (`GraduateEmployment`) | รอบแรกพัฒนาแล้วใน `CUPPEP` (`dbo.StudentEmployment`) + รอบสองชุด Final จากจุฬาฯ | จับคู่ด้วย `StudentCode` เทียบข้อมูลโดยยึดชุด Final จุฬาฯ เป็นหลัก เจ้าหน้าที่ปรับปรุง/รับรองโดยไม่ถูกเขียนทับเมื่อนำเข้าซ้ำ | หน้ากรอกรอบแรกใน `Chula-PPS` เสร็จแล้ว (`StudentEmployment.aspx`) — เหลือเชื่อมซิงก์ใน `CU-PFIS` Phase 3 (`A07`) |
| ผลสอบใบประกอบวิชาชีพ (`LicenseExamResult`) | เสนอให้นิสิตกรอกใน `CUPPEP` (`CC1/CC2`, `IP1/IP2`, `PC1/PC2`) | รวบรวม แสดงรายชื่อ และคำนวณจำนวน/ร้อยละผู้สอบผ่านตามรุ่น | ยืนยันหน้ากรอกใน `CUPPEP` หลักฐานผลสอบ และสูตรตัวหารร้อยละ (`Q08`, `Q09`) |
| การอบรมและงบประมาณ (`TrainingRequest`) | ทางเลือก A (`Google Form/Sheet`) หรือ ทางเลือก B (กรอกใน `CU-PFIS`) | ตรวจความถูกต้อง ออก PDF แจ้งอนุมัติหลังคณบดีลงนาม คุมงบผ่าน `TrainingBudgetLedger` และแสดงใน `Faculty` | ยืนยันการเลือกทางเลือก B หรือการใช้คู่กันช่วงเปลี่ยนผ่าน (`Q04`, `Q05`, `Q06`) |
| ข้อมูลผู้ใช้บัณฑิต (`EmployerEvaluation`) | ผู้บังคับบัญชาตอบผ่าน `Google Form/Sheet` | นำเข้า จับคู่กับบัณฑิต ค้นหา เรียงลำดับ และส่งออกรายงาน | ขอตัวอย่าง Sheet จริงและกำหนดคีย์อ้างอิงที่ไม่พึ่งเลขแถว (`Q18`) |
| โครงงานนิสิตและการใช้ประโยชน์ (`SeniorProject`) | เจ้าหน้าที่และอาจารย์บันทึกใน `CU-PFIS` | จัดเก็บไฟล์ PDF จริง กำหนดสถานะเผยแพร่ รวมเล่ม Abstract หน้าที่ 3 รายปี และแจ้งเตือนการใช้ประโยชน์ปีที่ 1–3 | ยืนยันสิทธิ์การดูไฟล์ที่เผยแพร่ และทดสอบโครงสร้างหน้า 3 จากไฟล์ PDF ตัวอย่างจริง (`Q10`, `Q11`, `Q12`) |
