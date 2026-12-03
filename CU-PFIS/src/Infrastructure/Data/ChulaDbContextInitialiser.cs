using Chula.Application.Common.Interfaces;
using Chula.Application.Common.Security;
using Chula.Domain.Entities.Faculty;
using Chula.Domain.Entities.ReferenceData;
using Chula.Domain.Entities.Security;
using Chula.Domain.Entities.Students;
using Chula.Domain.Entities.Training;
using Chula.Domain.Enums.ReferenceData;
using Chula.Domain.Enums.Training;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Logging;

namespace Chula.Infrastructure.Data;

public sealed class ChulaDbContextInitialiser
{
    private readonly ChulaDbContext _context;
    private readonly IPasswordHasher _passwordHasher;
    private readonly ILogger<ChulaDbContextInitialiser> _logger;

    public ChulaDbContextInitialiser(
        ChulaDbContext context,
        IPasswordHasher passwordHasher,
        ILogger<ChulaDbContextInitialiser> logger)
    {
        _context = context;
        _passwordHasher = passwordHasher;
        _logger = logger;
    }

    public async Task InitialiseAsync(CancellationToken cancellationToken = default)
    {
        try
        {
            await _context.Database.MigrateAsync(cancellationToken);
        }
        catch (Exception ex)
        {
            _logger.LogError(ex, "An error occurred while applying database migrations.");
            throw;
        }
    }

    public async Task SeedAsync(CancellationToken cancellationToken = default)
    {
        await SeedReferenceDataAsync(cancellationToken);
        await SeedSampleFacultyAndStudentsAsync(cancellationToken);
        await SeedTrainingPoliciesAndSamplesAsync(cancellationToken);
        await SeedSecurityPermissionsAndUsersAsync(cancellationToken);
    }

    private async Task SeedReferenceDataAsync(CancellationToken cancellationToken)
    {
        if (!await _context.AcademicYears.AnyAsync(cancellationToken))
        {
            for (var yearBe = 2560; yearBe <= 2569; yearBe++)
            {
                var yearCe = yearBe - 543;
                _context.AcademicYears.Add(new AcademicYear(
                    yearBe,
                    new DateOnly(yearCe, 8, 1),
                    new DateOnly(yearCe + 1, 5, 31),
                    isCurrent: yearBe == 2569));
            }
        }

        if (!await _context.Departments.AnyAsync(cancellationToken))
        {
            _context.Departments.AddRange(
                new Department("PP", "ภาควิชาเภสัชกรรมปฏิบัติ", "Department of Pharmacy Practice"),
                new Department("PI", "ภาควิชาวิทยาการเภสัชกรรมและเภสัชอุตสาหกรรม", "Department of Pharmaceutics and Industrial Pharmacy"),
                new Department("PH", "ภาควิชาเภสัชวิทยาและสรีรวิทยา", "Department of Pharmacology and Physiology"),
                new Department("PG", "ภาควิชาเภสัชเวทและเภสัชพฤกษศาสตร์", "Department of Pharmacognosy and Pharmaceutical Botany"),
                new Department("SA", "ภาควิชาเภสัชกรรมสังคมและบริหาร", "Department of Social and Administrative Pharmacy"));
        }

        if (!await _context.Majors.AnyAsync(cancellationToken))
        {
            _context.Majors.AddRange(
                new Major("PC", "สาขาวิชาการบริบาลทางเภสัชกรรม", "Pharmaceutical Care"),
                new Major("IP", "สาขาวิชาเภสัชกรรมอุตสาหการ", "Industrial Pharmacy"));
        }

        if (!await _context.AcademicPositions.AnyAsync(cancellationToken))
        {
            _context.AcademicPositions.AddRange(
                new AcademicPosition("PROF", "ศาสตราจารย์", "Professor", "ศ.", "Prof.", 1),
                new AcademicPosition("ASSOC", "รองศาสตราจารย์", "Associate Professor", "รศ.", "Assoc. Prof.", 2),
                new AcademicPosition("ASST", "ผู้ช่วยศาสตราจารย์", "Assistant Professor", "ผศ.", "Asst. Prof.", 3),
                new AcademicPosition("LECT", "อาจารย์", "Lecturer", "อ.", "Lect.", 4));
        }

        if (!await _context.Prefixes.AnyAsync(cancellationToken))
        {
            _context.Prefixes.AddRange(
                new Prefix("MR", "นาย", "Mr.", isStudent: true, isTeacher: true, isPreceptor: true, sortOrder: 1),
                new Prefix("MRS", "นาง", "Mrs.", isStudent: true, isTeacher: true, isPreceptor: true, sortOrder: 2),
                new Prefix("MISS", "นางสาว", "Miss", isStudent: true, isTeacher: true, isPreceptor: true, sortOrder: 3),
                new Prefix("DR", "ดร.", "Dr.", isStudent: false, isTeacher: true, isPreceptor: true, sortOrder: 4),
                new Prefix("PHARM_M", "ภก.", "Pharm. (M)", isStudent: false, isTeacher: true, isPreceptor: true, sortOrder: 5),
                new Prefix("PHARM_F", "ภญ.", "Pharm. (F)", isStudent: false, isTeacher: true, isPreceptor: true, sortOrder: 6),
                new Prefix("DR_PHARM_M", "ดร.ภก.", "Dr. Pharm. (M)", isStudent: false, isTeacher: true, isPreceptor: true, sortOrder: 7),
                new Prefix("DR_PHARM_F", "ดร.ภญ.", "Dr. Pharm. (F)", isStudent: false, isTeacher: true, isPreceptor: true, sortOrder: 8));
        }

        if (!await _context.AdministrativePositions.AnyAsync(cancellationToken))
        {
            _context.AdministrativePositions.AddRange(
                new AdministrativePosition("DEAN", "คณบดี", "Dean", 1),
                new AdministrativePosition("ASSOC_DEAN_ACAD", "รองคณบดีฝ่ายวิชาการ", "Associate Dean for Academic Affairs", 2),
                new AdministrativePosition("ASSOC_DEAN_RES", "รองคณบดีฝ่ายวิจัยและนวัตกรรม", "Associate Dean for Research and Innovation", 3),
                new AdministrativePosition("ASSOC_DEAN_ADMIN", "รองคณบดีฝ่ายบริหาร", "Associate Dean for Administration", 4),
                new AdministrativePosition("ASST_DEAN", "ผู้ช่วยคณบดี", "Assistant Dean", 5),
                new AdministrativePosition("HEAD_DEPT", "หัวหน้าภาควิชา", "Head of Department", 6));
        }

        await _context.SaveChangesAsync(cancellationToken);

        if (!await _context.AdmissionRounds.AnyAsync(cancellationToken))
        {
            var portfolio = new AdmissionRound("PORTFOLIO", "รอบ Portfolio", "Portfolio Round", AdmissionRoundTier.Tier1Category, null, 1);
            var quota = new AdmissionRound("QUOTA", "รอบ Quota", "Quota Round", AdmissionRoundTier.Tier1Category, null, 2);
            var cotmes = new AdmissionRound("COTMES", "รอบ กสพท.", "COTMES / National Admission Round", AdmissionRoundTier.Tier1Category, null, 3);

            _context.AdmissionRounds.AddRange(portfolio, quota, cotmes);
            await _context.SaveChangesAsync(cancellationToken);

            _context.AdmissionRounds.AddRange(
                new AdmissionRound("PORT_OLYMPIAD", "Port โอลิมปิกวิชาการ", "Portfolio — Academic Olympiad", AdmissionRoundTier.Tier2SubRound, portfolio.Id, 1),
                new AdmissionRound("PORT_ENGLISH", "Port ภาษาอังกฤษ", "Portfolio — English Proficiency", AdmissionRoundTier.Tier2SubRound, portfolio.Id, 2),
                new AdmissionRound("QUOTA_SATIT", "Quota สาธิตจุฬาฯ", "Quota — Chulalongkorn Demonstration School", AdmissionRoundTier.Tier2SubRound, quota.Id, 1),
                new AdmissionRound("QUOTA_SPORT", "Quota กีฬาชาติ", "Quota — National Athlete", AdmissionRoundTier.Tier2SubRound, quota.Id, 2),
                new AdmissionRound("QUOTA_RURAL", "Quota จุฬาชนบท", "Quota — Chula Rural", AdmissionRoundTier.Tier2SubRound, quota.Id, 3),
                new AdmissionRound("QUOTA_INTERIOR", "Quota มหาดไทย", "Quota — Ministry of Interior", AdmissionRoundTier.Tier2SubRound, quota.Id, 4),
                new AdmissionRound("QUOTA_KVIS", "Quota กำเนิดวิทย์", "Quota — Kamnoetvidya (KVIS)", AdmissionRoundTier.Tier2SubRound, quota.Id, 5));

            await _context.SaveChangesAsync(cancellationToken);
        }
    }

    private async Task SeedSampleFacultyAndStudentsAsync(CancellationToken cancellationToken)
    {
        if (!await _context.FacultyMembers.AnyAsync(cancellationToken))
        {
            var deptPp = await _context.Departments.FirstAsync(x => x.Code == "PP", cancellationToken);
            var deptPi = await _context.Departments.FirstAsync(x => x.Code == "PI", cancellationToken);
            var posAssoc = await _context.AcademicPositions.FirstAsync(x => x.Code == "ASSOC", cancellationToken);
            var posProf = await _context.AcademicPositions.FirstAsync(x => x.Code == "PROF", cancellationToken);

            var somchai = new FacultyMember(
                "PHARM-1001",
                "สมชาย",
                "เภสัชศาสตร์",
                "Somchai",
                "Phesatchasat",
                posAssoc.Id,
                deptPp.Id,
                "somchai.p@pharm.chula.ac.th",
                "ดร.ภก.",
                "Dr. Pharm.",
                "รองคณบดีฝ่ายวิชาการ",
                "Associate Dean for Academic Affairs",
                "02-218-8401",
                "57191234501",
                "0000-0002-1825-0097");

            somchai.AddEducation(
                "ปร.ด. (เภสัชกรรมคลินิก)",
                "จุฬาลงกรณ์มหาวิทยาลัย",
                2016,
                "Ph.D. (Clinical Pharmacy)",
                "Chulalongkorn University",
                1);

            somchai.AddPublication(
                "Clinical Pharmacist Interventions in Antimicrobial Stewardship Across Thai University Hospitals",
                "International Journal of Clinical Pharmacy",
                2025,
                "10.1007/s11096-025-01842-x",
                "2-s2.0-85210045123",
                "Scopus",
                "2-s2.0-85210045123",
                DateTimeOffset.UtcNow);

            var napawan = new FacultyMember(
                "PHARM-1002",
                "นภาวรรณ",
                "วิทยาการยา",
                "Napawan",
                "Wittayakanya",
                posProf.Id,
                deptPi.Id,
                "napawan.w@pharm.chula.ac.th",
                "ดร.ภญ.",
                "Dr. Pharm.",
                "หัวหน้าภาควิชาวิทยาการเภสัชกรรมและเภสัชอุตสาหกรรม",
                "Head, Department of Pharmaceutics and Industrial Pharmacy",
                "02-218-8392",
                "57191234502",
                "0000-0003-2190-4412");

            napawan.AddEducation(
                "Ph.D. (Pharmaceutics)",
                "University of Wisconsin-Madison, USA",
                2012,
                "Ph.D. (Pharmaceutics)",
                "University of Wisconsin-Madison, USA",
                1);

            _context.FacultyMembers.AddRange(somchai, napawan);
            await _context.SaveChangesAsync(cancellationToken);
        }

        if (!await _context.Students.AnyAsync(cancellationToken))
        {
            var ay2564 = await _context.AcademicYears.FirstAsync(x => x.YearBe == 2564, cancellationToken);
            var ay2565 = await _context.AcademicYears.FirstAsync(x => x.YearBe == 2565, cancellationToken);
            var majorPc = await _context.Majors.FirstAsync(x => x.Code == "PC", cancellationToken);
            var majorIp = await _context.Majors.FirstAsync(x => x.Code == "IP", cancellationToken);
            var deptPp = await _context.Departments.FirstAsync(x => x.Code == "PP", cancellationToken);
            var deptPi = await _context.Departments.FirstAsync(x => x.Code == "PI", cancellationToken);
            var roundOlympiad = await _context.AdmissionRounds.FirstAsync(x => x.Code == "PORT_OLYMPIAD", cancellationToken);
            var roundSatit = await _context.AdmissionRounds.FirstAsync(x => x.Code == "QUOTA_SATIT", cancellationToken);
            var somchai = await _context.FacultyMembers.FirstAsync(x => x.PersonnelCode == "PHARM-1001", cancellationToken);
            var napawan = await _context.FacultyMembers.FirstAsync(x => x.PersonnelCode == "PHARM-1002", cancellationToken);

            var student1 = new Student(
                "6433012533",
                "กิตติภพ",
                "รัตนเภสัช",
                "Kittiphop",
                "Rattanaphesat",
                ay2564.Id,
                6,
                majorPc.Id,
                deptPp.Id,
                roundOlympiad.Id,
                somchai.Id,
                "โรงเรียนเตรียมอุดมศึกษา",
                "Triam Udom Suksa School",
                "CUPPEP",
                "CUPPEP-STU-6433012533",
                DateTimeOffset.UtcNow);

            student1.AddInternship(
                "โรงพยาบาลจุฬาลงกรณ์ สภากาชาดไทย",
                "ฝึกปฏิบัติงานบริบาลทางเภสัชกรรมผู้ป่วยใน",
                "พ.ค. – มิ.ย. 2569",
                "King Chulalongkorn Memorial Hospital",
                "Inpatient Clinical Pharmacy Clerkship",
                "ROT-101");

            var student2 = new Student(
                "6533048233",
                "ชนิกานต์",
                "อุตสาหกรรมยา",
                "Chanikan",
                "Utsahakamya",
                ay2565.Id,
                5,
                majorIp.Id,
                deptPi.Id,
                roundSatit.Id,
                napawan.Id,
                "โรงเรียนสาธิตจุฬาลงกรณ์มหาวิทยาลัย ฝ่ายมัธยม",
                "Chulalongkorn University Demonstration Secondary School",
                "CUPPEP",
                "CUPPEP-STU-6533048233",
                DateTimeOffset.UtcNow);

            _context.Students.AddRange(student1, student2);
            await _context.SaveChangesAsync(cancellationToken);
        }
    }

    private async Task SeedTrainingPoliciesAndSamplesAsync(CancellationToken cancellationToken)
    {
        if (!await _context.TrainingBudgetPolicies.AnyAsync(cancellationToken))
        {
            for (var fyBe = 2568; fyBe <= 2571; fyBe++)
            {
                _context.TrainingBudgetPolicies.Add(new TrainingBudgetPolicy(
                    fyBe,
                    annualQuotaAmount: 10_000m,
                    allowFutureQuotaBorrowing: true,
                    maxBorrowAmount: 10_000m));
            }

            await _context.SaveChangesAsync(cancellationToken);
        }

        if (!await _context.TrainingRequests.AnyAsync(cancellationToken))
        {
            var somchai = await _context.FacultyMembers
                .FirstOrDefaultAsync(x => x.PersonnelCode == "PHARM-1001", cancellationToken);
            var napawan = await _context.FacultyMembers
                .FirstOrDefaultAsync(x => x.PersonnelCode == "PHARM-1002", cancellationToken);

            if (somchai is not null)
            {
                var now = DateTimeOffset.UtcNow;

                // Approved AcademicFunded training in FY 2570 (shows in Faculty Section 8 + deducts 6,500 THB in Ledger)
                var req1 = new TrainingRequest(
                    somchai.Id,
                    TrainingCategory.AcademicFunded,
                    TrainingWorkType.Research,
                    "การประชุมวิชาการนานาชาติทางเภสัชกรรมคลินิกแห่งเอเชีย (ACCP 2026)",
                    "ศูนย์ประชุมแห่งชาติสิริกิติ์ กรุงเทพฯ",
                    new DateOnly(2026, 11, 10),
                    new DateOnly(2026, 11, 12),
                    requestedAmount: 6_500m,
                    titleEn: "Asian Conference on Clinical Pharmacy (ACCP 2026)",
                    organizerAndVenueEn: "Queen Sirikit National Convention Center, Bangkok",
                    bankName: "ธนาคารไทยพาณิชย์ (SCB)",
                    bankAccountNumber: "045-2-99123-4",
                    bankAccountHolderName: "รศ.ดร.ภก.สมชาย เภสัชศาสตร์");

                req1.Submit("somchai.p", now.AddDays(-14));
                req1.MarkVerified("staff.pharmcare", now.AddDays(-10));
                req1.ApproveByDean("staff.pharmcare", 6_500m, now.AddDays(-5), "คณบดีลงนามอนุมัติแล้ว");
                _context.TrainingRequests.Add(req1);
                await _context.SaveChangesAsync(cancellationToken);

                _context.TrainingBudgetLedgerEntries.Add(new TrainingBudgetLedgerEntry(
                    somchai.Id,
                    req1.Id,
                    req1.FiscalYearBe,
                    BudgetLedgerEntryType.Consume,
                    6_500m,
                    now.AddDays(-5),
                    "staff.pharmcare",
                    $"Approved training spend: {req1.TitleTh}"));

                // Submitted training awaiting staff verification
                var req2 = new TrainingRequest(
                    somchai.Id,
                    TrainingCategory.AcademicFunded,
                    TrainingWorkType.Academic,
                    "การอบรมเชิงปฏิบัติการเภสัชจลนศาสตร์คลินิกขั้นสูง",
                    "คณะเภสัชศาสตร์ จุฬาลงกรณ์มหาวิทยาลัย",
                    new DateOnly(2027, 2, 18),
                    new DateOnly(2027, 2, 19),
                    requestedAmount: 5_000m,
                    titleEn: "Advanced Clinical Pharmacokinetics Workshop",
                    organizerAndVenueEn: "Faculty of Pharmaceutical Sciences, Chulalongkorn University",
                    bankName: "ธนาคารไทยพาณิชย์ (SCB)",
                    bankAccountNumber: "045-2-99123-4",
                    bankAccountHolderName: "รศ.ดร.ภก.สมชาย เภสัชศาสตร์");

                req2.Submit("somchai.p", now.AddDays(-2));
                _context.TrainingRequests.Add(req2);

                // Category 3 (FacultyOrganized — no approval required, directly approved for both faculty members)
                var facSem1 = new TrainingRequest(
                    somchai.Id,
                    TrainingCategory.FacultyOrganized,
                    TrainingWorkType.Academic,
                    "สัมมนาคณาจารย์คณะเภสัชศาสตร์ ประจำปี 2569",
                    "คณะเภสัชศาสตร์ จุฬาลงกรณ์มหาวิทยาลัย",
                    new DateOnly(2026, 10, 20),
                    new DateOnly(2026, 10, 21),
                    requestedAmount: 0m,
                    titleEn: "Annual Faculty Retreat & Curriculum Seminar 2026",
                    sessionTopicTh: "การบูรณาการ AI ในการเรียนการสอนเภสัชศาสตร์",
                    sessionTopicEn: "Integrating AI into Pharmacy Education",
                    organizerAndVenueEn: "Faculty of Pharmaceutical Sciences, Chulalongkorn University");
                facSem1.RecordDirectlyAsApproved("admin", 0m, now.AddDays(-20));
                _context.TrainingRequests.Add(facSem1);

                if (napawan is not null)
                {
                    var facSem2 = new TrainingRequest(
                        napawan.Id,
                        TrainingCategory.FacultyOrganized,
                        TrainingWorkType.Academic,
                        "สัมมนาคณาจารย์คณะเภสัชศาสตร์ ประจำปี 2569",
                        "คณะเภสัชศาสตร์ จุฬาลงกรณ์มหาวิทยาลัย",
                        new DateOnly(2026, 10, 20),
                        new DateOnly(2026, 10, 21),
                        requestedAmount: 0m,
                        titleEn: "Annual Faculty Retreat & Curriculum Seminar 2026",
                        sessionTopicTh: "การบูรณาการ AI ในการเรียนการสอนเภสัชศาสตร์",
                        sessionTopicEn: "Integrating AI into Pharmacy Education",
                        organizerAndVenueEn: "Faculty of Pharmaceutical Sciences, Chulalongkorn University");
                    facSem2.RecordDirectlyAsApproved("admin", 0m, now.AddDays(-20));
                    _context.TrainingRequests.Add(facSem2);
                }

                await _context.SaveChangesAsync(cancellationToken);
            }
        }
    }

    private async Task SeedSecurityPermissionsAndUsersAsync(CancellationToken cancellationToken)
    {
        var catalog = new (string Code, string Module, string NameTh, string NameEn)[]
        {
            (PermissionConstants.ReferenceData.View, "ReferenceData", "ดูข้อมูลหลักอ้างอิง", "View Reference Data"),
            (PermissionConstants.ReferenceData.Manage, "ReferenceData", "จัดการข้อมูลหลักและซิงก์ CU-PPEP", "Manage Reference Data & Sync CU-PPEP"),

            (PermissionConstants.Faculty.ViewOwn, "Faculty", "ดูข้อมูลอาจารย์ของตนเอง", "View Own Faculty Profile"),
            (PermissionConstants.Faculty.EditOwn, "Faculty", "แก้ไขข้อมูลอาจารย์ของตนเอง", "Edit Own Faculty Profile"),
            (PermissionConstants.Faculty.ExportOwn, "Faculty", "ส่งออก CV อาจารย์ของตนเอง", "Export Own Faculty CV"),
            (PermissionConstants.Faculty.ViewAll, "Faculty", "ดูข้อมูลอาจารย์ทั้งหมด/ตามภาควิชา", "View All/Department Faculty"),
            (PermissionConstants.Faculty.EditAll, "Faculty", "เพิ่ม/แก้ไขข้อมูลอาจารย์ทั้งหมด", "Create/Edit Faculty Profiles"),
            (PermissionConstants.Faculty.ExportAll, "Faculty", "ส่งออกข้อมูลอาจารย์ทั้งหมด", "Export All Faculty CVs"),
            (PermissionConstants.Faculty.NotifyUpdate, "Faculty", "ส่งแจ้งเตือนอาจารย์ให้อัปเดตข้อมูล", "Send Faculty Update Reminders"),

            (PermissionConstants.Students.View, "Students", "ดูข้อมูลนิสิตและศิษย์เก่า", "View Students & Graduates"),
            (PermissionConstants.Students.Edit, "Students", "แก้ไขและตรวจรับรองข้อมูลนิสิต", "Edit & Verify Student Records"),
            (PermissionConstants.Students.Export, "Students", "ส่งออกข้อมูลนิสิต", "Export Student Records"),
            (PermissionConstants.EmployerEvaluations.View, "Students", "ดูข้อมูลประเมินผู้ใช้บัณฑิต", "View Employer Evaluations"),

            (PermissionConstants.TrainingRequests.ViewOwn, "Training", "ดูคำขออบรมของตนเอง", "View Own Training Requests"),
            (PermissionConstants.TrainingRequests.CreateOwn, "Training", "ยื่นคำขออบรมของตนเอง", "Submit Own Training Requests"),
            (PermissionConstants.TrainingRequests.UpdateOwn, "Training", "แก้ไขคำขออบรมของตนเอง", "Edit Own Training Requests"),
            (PermissionConstants.TrainingRequests.ViewAll, "Training", "ดูคำขออบรมและงบประมาณทั้งหมด", "View All Training Requests & Budgets"),
            (PermissionConstants.TrainingRequests.Verify, "Training", "ตรวจสอบคำขออบรม (เจ้าหน้าที่)", "Verify Training Requests"),
            (PermissionConstants.TrainingRequests.Approve, "Training", "บันทึกการอนุมัติหลังคณบดีลงนาม", "Approve Training Requests (Dean Signed)"),
            (PermissionConstants.TrainingRequests.ViewBankAccount, "Training", "ดูข้อมูลเลขบัญชีธนาคารสำหรับเบิกจ่าย (PDPA)", "View Reimbursement Bank Account (PDPA)"),
            (PermissionConstants.TrainingRequests.Export, "Training", "ส่งออกรายงานการอบรมและงบประมาณ", "Export Training & Budget Reports"),
            (PermissionConstants.TrainingBudgetPolicies.Manage, "Training", "ตั้งค่าวงเงินงบประมาณอบรมประจำปีงบประมาณ", "Manage Training Budget Policies"),

            (PermissionConstants.SeniorProjects.ViewAll, "SeniorProjects", "ดูโครงงานนิสิตทั้งหมด", "View All Senior Projects"),
            (PermissionConstants.SeniorProjects.Manage, "SeniorProjects", "จัดการโครงงานนิสิต", "Manage Senior Projects"),
            (PermissionConstants.SeniorProjects.UploadPdf, "SeniorProjects", "อัปโหลดไฟล์ PDF เล่มโครงงาน", "Upload Senior Project PDF"),
            (PermissionConstants.SeniorProjects.DownloadPdf, "SeniorProjects", "ดาวน์โหลดไฟล์ PDF เล่มโครงงาน", "Download Senior Project PDF"),
            (PermissionConstants.SeniorProjects.Publish, "SeniorProjects", "กำหนดสถานะเผยแพร่โครงงาน", "Publish Senior Projects"),
            (PermissionConstants.SeniorProjects.CompileAbstract, "SeniorProjects", "รวมเล่ม Abstract ประจำปี", "Compile Annual Abstract Book"),
            (PermissionConstants.SeniorProjects.ViewAdvised, "SeniorProjects", "ดูโครงงานที่ตนเองเป็นที่ปรึกษา", "View Advised Senior Projects"),
            (PermissionConstants.SeniorProjects.SubmitUtilization, "SeniorProjects", "บันทึกการนำไปใช้ประโยชน์ของโครงงาน", "Submit Project Utilization"),

            (PermissionConstants.Security.UsersManage, "Security", "จัดการบัญชีผู้ใช้งาน", "Manage User Accounts"),
            (PermissionConstants.Security.RolesManage, "Security", "จัดการบทบาทและสิทธิ์การใช้งาน", "Manage Roles & Permissions"),
        };

        var existingCodes = await _context.Permissions
            .Select(x => x.Code)
            .ToListAsync(cancellationToken);
        var existingSet = new HashSet<string>(existingCodes, StringComparer.OrdinalIgnoreCase);

        foreach (var item in catalog)
        {
            if (!existingSet.Contains(item.Code))
            {
                _context.Permissions.Add(new Permission(item.Code, item.Module, item.NameTh, item.NameEn));
            }
        }

        await _context.SaveChangesAsync(cancellationToken);

        var allPermissions = await _context.Permissions.ToListAsync(cancellationToken);
        var permByCode = allPermissions.ToDictionary(x => x.Code, x => x.Id, StringComparer.OrdinalIgnoreCase);

        if (!await _context.RolePermissions.AnyAsync(cancellationToken))
        {
            var adminCodes = catalog.Select(x => x.Code).ToArray();
            var staffCodes = new[]
            {
                PermissionConstants.ReferenceData.View,
                PermissionConstants.Faculty.ViewAll,
                PermissionConstants.Faculty.EditAll,
                PermissionConstants.Faculty.ExportAll,
                PermissionConstants.Faculty.NotifyUpdate,
                PermissionConstants.Students.View,
                PermissionConstants.Students.Edit,
                PermissionConstants.Students.Export,
                PermissionConstants.EmployerEvaluations.View,
                PermissionConstants.TrainingRequests.ViewAll,
                PermissionConstants.TrainingRequests.Verify,
                PermissionConstants.TrainingRequests.Approve,
                PermissionConstants.TrainingRequests.ViewBankAccount,
                PermissionConstants.TrainingRequests.Export,
                PermissionConstants.SeniorProjects.ViewAll,
                PermissionConstants.SeniorProjects.Manage,
                PermissionConstants.SeniorProjects.UploadPdf,
                PermissionConstants.SeniorProjects.DownloadPdf,
                PermissionConstants.SeniorProjects.Publish,
                PermissionConstants.SeniorProjects.CompileAbstract
            };
            var facultyCodes = new[]
            {
                PermissionConstants.ReferenceData.View,
                PermissionConstants.Faculty.ViewOwn,
                PermissionConstants.Faculty.EditOwn,
                PermissionConstants.Faculty.ExportOwn,
                PermissionConstants.TrainingRequests.ViewOwn,
                PermissionConstants.TrainingRequests.CreateOwn,
                PermissionConstants.TrainingRequests.UpdateOwn,
                PermissionConstants.SeniorProjects.ViewAdvised,
                PermissionConstants.SeniorProjects.SubmitUtilization
            };

            foreach (var code in adminCodes)
                _context.RolePermissions.Add(new RolePermission(RoleConstants.Admin, permByCode[code]));

            foreach (var code in staffCodes)
                _context.RolePermissions.Add(new RolePermission(RoleConstants.Staff, permByCode[code]));

            foreach (var code in facultyCodes)
                _context.RolePermissions.Add(new RolePermission(RoleConstants.Faculty, permByCode[code]));

            await _context.SaveChangesAsync(cancellationToken);
        }

        if (!await _context.UserAccounts.AnyAsync(cancellationToken))
        {
            var deptPp = await _context.Departments.FirstOrDefaultAsync(x => x.Code == "PP", cancellationToken);
            var somchai = await _context.FacultyMembers.FirstOrDefaultAsync(x => x.PersonnelCode == "PHARM-1001", cancellationToken);

            _context.UserAccounts.AddRange(
                new UserAccount(
                    "admin",
                    "admin@pharm.chula.ac.th",
                    "ผู้ดูแลระบบ (Admin คณะ)",
                    "System Administrator (Faculty)",
                    _passwordHasher.HashPassword("Admin@1234"),
                    RoleConstants.Admin),
                new UserAccount(
                    "staff.pharmcare",
                    "staff.pp@pharm.chula.ac.th",
                    "น.ส.ฐิติกานต์ ม่วงมะเริง (ฝ่ายวิชาการ)",
                    "Ms. Thitikan Muangmaroeng (Dept. Staff — Pharmacy Practice)",
                    _passwordHasher.HashPassword("Staff@1234"),
                    RoleConstants.Staff,
                    departmentId: deptPp?.Id),
                new UserAccount(
                    "somchai.p",
                    "somchai.p@pharm.chula.ac.th",
                    "รศ.ดร.ภก.สมชาย เภสัชศาสตร์",
                    "Assoc. Prof. Dr. Somchai Phesatchasat",
                    _passwordHasher.HashPassword("Faculty@1234"),
                    RoleConstants.Faculty,
                    departmentId: deptPp?.Id,
                    facultyMemberId: somchai?.Id));

            await _context.SaveChangesAsync(cancellationToken);
        }
    }
}
