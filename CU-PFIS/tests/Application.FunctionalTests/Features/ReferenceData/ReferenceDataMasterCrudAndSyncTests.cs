using Chula.Application.Common.Exceptions;
using Chula.Application.Features.Integration.CuppepSync.Commands.SyncReferenceDataToCuppep;
using Chula.Application.Features.ReferenceData.AcademicPositions.Commands.CreateAcademicPosition;
using Chula.Application.Features.ReferenceData.AcademicPositions.Commands.DeleteAcademicPosition;
using Chula.Application.Features.ReferenceData.AcademicPositions.Commands.UpdateAcademicPosition;
using Chula.Application.Features.ReferenceData.AcademicPositions.Queries.GetAcademicPositions;
using Chula.Application.Features.ReferenceData.AcademicYears.Commands.CreateAcademicYear;
using Chula.Application.Features.ReferenceData.AcademicYears.Commands.DeleteAcademicYear;
using Chula.Application.Features.ReferenceData.AcademicYears.Commands.UpdateAcademicYear;
using Chula.Application.Features.ReferenceData.AdministrativePositions.Commands.CreateAdministrativePosition;
using Chula.Application.Features.ReferenceData.AdministrativePositions.Commands.DeleteAdministrativePosition;
using Chula.Application.Features.ReferenceData.AdministrativePositions.Commands.UpdateAdministrativePosition;
using Chula.Application.Features.ReferenceData.AdministrativePositions.Queries.GetAdministrativePositions;
using Chula.Application.Features.ReferenceData.AdmissionRounds.Commands.CreateAdmissionRound;
using Chula.Application.Features.ReferenceData.AdmissionRounds.Commands.DeleteAdmissionRound;
using Chula.Application.Features.ReferenceData.AdmissionRounds.Commands.UpdateAdmissionRound;
using Chula.Application.Features.ReferenceData.AdmissionRounds.Queries.GetAdmissionRounds;
using Chula.Application.Features.ReferenceData.Departments.Commands.CreateDepartment;
using Chula.Application.Features.ReferenceData.Departments.Commands.DeleteDepartment;
using Chula.Application.Features.ReferenceData.Departments.Commands.UpdateDepartment;
using Chula.Application.Features.ReferenceData.Majors.Commands.CreateMajor;
using Chula.Application.Features.ReferenceData.Majors.Commands.UpdateMajor;
using Chula.Application.Features.ReferenceData.Prefixes.Commands.CreatePrefix;
using Chula.Application.Features.ReferenceData.Prefixes.Commands.DeletePrefix;
using Chula.Application.Features.ReferenceData.Prefixes.Commands.UpdatePrefix;
using Chula.Application.Features.ReferenceData.Prefixes.Queries.GetPrefixes;
using Chula.Domain.Common;
using Chula.Domain.Enums.ReferenceData;
using Microsoft.EntityFrameworkCore;
using NUnit.Framework;
using Shouldly;

namespace Chula.Application.FunctionalTests.Features.ReferenceData;

[TestFixture]
public sealed class ReferenceDataMasterCrudAndSyncTests : FunctionalTestBase
{
    [Test]
    public async Task Prefix_CreateUpdateDelete_ShouldPersistInPfisAndBestEffortSyncToCuppep()
    {
        var uniqueCode = $"PFX_{Guid.NewGuid():N}"[..16].ToUpperInvariant();

        // Create -> auto best-effort sync to CU-PPEP
        var createRes = await SendAsync(new CreatePrefixCommand(
            uniqueCode,
            "ศ.ดร.ภก.",
            "Prof. Dr. Pharm.",
            IsStudent: false,
            IsTeacher: true,
            IsPreceptor: true,
            SortOrder: 20));

        createRes.ExternalId.ShouldNotBe(Guid.Empty);
        createRes.SyncedToCuppep.ShouldBeTrue();
        createRes.CuppepRecordId.ShouldNotBeNull();
        createRes.SyncWarning.ShouldBeNull();

        // Duplicate code rejected by FluentValidation
        await Should.ThrowAsync<ValidationException>(async () =>
            await SendAsync(new CreatePrefixCommand(uniqueCode, "ซ้ำ", "Dup")));

        // Update -> preserves CuppepRecordId & syncs
        var updateRes = await SendAsync(new UpdatePrefixCommand(
            createRes.ExternalId,
            uniqueCode,
            "ศ.ดร.ภก. (อัปเดต)",
            "Prof. Dr. Pharm. (Updated)",
            IsStudent: true,
            IsTeacher: true,
            IsPreceptor: false,
            SortOrder: 21,
            IsActive: true));

        updateRes.SyncedToCuppep.ShouldBeTrue();
        updateRes.CuppepRecordId.ShouldBe(createRes.CuppepRecordId);

        var list = await SendAsync(new GetPrefixesQuery(ActiveOnly: false));
        list.ShouldContain(x => x.ExternalId == createRes.ExternalId && x.CuppepRecordId == createRes.CuppepRecordId);

        // Soft-delete -> deactivates in CU-PPEP rather than hard deleting
        var deleteRes = await SendAsync(new DeletePrefixCommand(createRes.ExternalId));
        deleteRes.SyncedToCuppep.ShouldBeTrue();
        CuppepReferenceSync.RecordedCalls.ShouldContain(c => c.StartsWith($"Prefix:{uniqueCode}:Active=False"));
    }

    [Test]
    public async Task BestEffortSync_WhenCuppepOffline_ShouldStillPersistInPfisAndReturnWarning()
    {
        CuppepReferenceSync.SimulateFailure = true;
        CuppepReferenceSync.FailureMessage = "SQL Server unreachable";

        var uniqueCode = $"DEPT_{Guid.NewGuid():N}"[..16];
        var res = await SendAsync(new CreateDepartmentCommand(
            uniqueCode,
            "ภาควิชาทดสอบออฟไลน์",
            "Offline Test Department"));

        res.ExternalId.ShouldNotBe(Guid.Empty);
        res.SyncedToCuppep.ShouldBeFalse();
        res.CuppepRecordId.ShouldBeNull();
        res.SyncWarning.ShouldBe("SQL Server unreachable");

        // Verify persisted in CU-PFIS PostgreSQL despite CU-PPEP being offline
        var persisted = await WithDbContextAsync(db =>
            db.Departments.AnyAsync(d => d.ExternalId == res.ExternalId));
        persisted.ShouldBeTrue();

        // Later manual bulk sync succeeds once CU-PPEP is back online
        CuppepReferenceSync.SimulateFailure = false;
        var summary = await SendAsync(new SyncReferenceDataToCuppepCommand("departments"));
        summary.TotalFailed.ShouldBe(0);
        summary.TotalProcessed.ShouldBeGreaterThan(0);

        var syncedDept = await WithDbContextAsync(db =>
            db.Departments.FirstAsync(d => d.ExternalId == res.ExternalId));
        syncedDept.CuppepRecordId.ShouldNotBeNull();
        syncedDept.LastSyncedToCuppepAt.ShouldNotBeNull();

        // Cleanup
        await SendAsync(new DeleteDepartmentCommand(res.ExternalId));
    }

    [Test]
    public async Task AdministrativePosition_And_AdmissionRound_And_AcademicYear_Crud_ShouldWork()
    {
        // AdministrativePosition (CU-PFIS only — no CU-PPEP sync call)
        var admCode = $"ADM_{Guid.NewGuid():N}"[..16];
        var admId = await SendAsync(new CreateAdministrativePositionCommand(admCode, "ผู้ช่วยคณบดีทดสอบ", "Test Asst. Dean", 15));
        await SendAsync(new UpdateAdministrativePositionCommand(admId, admCode, "ผู้ช่วยคณบดี (แก้)", "Test Asst. Dean (Ed)", 16, true));
        var admList = await SendAsync(new GetAdministrativePositionsQuery(false));
        admList.ShouldContain(x => x.ExternalId == admId && x.NameTh == "ผู้ช่วยคณบดี (แก้)");
        CuppepReferenceSync.RecordedCalls.ShouldBeEmpty();
        await SendAsync(new DeleteAdministrativePositionCommand(admId));

        // AdmissionRound 2-tier CRUD
        var tier1Code = $"T1_{Guid.NewGuid():N}"[..14];
        var tier2Code = $"T2_{Guid.NewGuid():N}"[..14];
        var tier1Id = await SendAsync(new CreateAdmissionRoundCommand(tier1Code, "รอบทดสอบหลัก", "Test Tier 1", AdmissionRoundTier.Tier1Category, null, 90));
        var tier2Id = await SendAsync(new CreateAdmissionRoundCommand(tier2Code, "รอบทดสอบย่อย", "Test Tier 2", AdmissionRoundTier.Tier2SubRound, tier1Id, 91));

        // Cannot delete parent while child exists
        await Should.ThrowAsync<DomainException>(async () =>
            await SendAsync(new DeleteAdmissionRoundCommand(tier1Id)));

        await SendAsync(new UpdateAdmissionRoundCommand(tier2Id, tier2Code, "รอบทดสอบย่อย (แก้)", "Test Tier 2 (Ed)", AdmissionRoundTier.Tier2SubRound, tier1Id, 92, true));
        var rounds = await SendAsync(new GetAdmissionRoundsQuery(false));
        rounds.ShouldContain(r => r.ExternalId == tier2Id && r.ParentExternalId == tier1Id);

        await SendAsync(new DeleteAdmissionRoundCommand(tier2Id));
        await SendAsync(new DeleteAdmissionRoundCommand(tier1Id));

        // AcademicYear Update + Delete
        var ayId = await SendAsync(new CreateAcademicYearCommand(2595, new DateOnly(2052, 8, 1), new DateOnly(2053, 5, 31), false));
        await SendAsync(new UpdateAcademicYearCommand(ayId, 2595, new DateOnly(2052, 8, 15), new DateOnly(2053, 6, 15), false, true));
        await SendAsync(new DeleteAcademicYearCommand(ayId));
    }

    [Test]
    public async Task BulkSyncAll_And_RbacProtection_ShouldEnforceReferenceDataManagePermission()
    {
        // Sync all 4 CU-PPEP master tables (Prefixes, Departments, Majors, AcademicPositions)
        var summary = await SendAsync(new SyncReferenceDataToCuppepCommand("All"));
        summary.Categories.Count.ShouldBe(4);
        summary.TotalFailed.ShouldBe(0);
        summary.TotalProcessed.ShouldBeGreaterThan(0);

        // Faculty cannot create/update/sync reference data
        CurrentUser.RunAsFaculty(Guid.NewGuid());
        await Should.ThrowAsync<ForbiddenAccessException>(async () =>
            await SendAsync(new CreatePrefixCommand("UNAUTH", "ไม่ได้รับสิทธิ์", "Unauthorized")));
        await Should.ThrowAsync<ForbiddenAccessException>(async () =>
            await SendAsync(new SyncReferenceDataToCuppepCommand("All")));
    }

    [Test]
    public async Task Major_And_AcademicPosition_Crud_ShouldSyncToCuppepAndProtectInUseDelete()
    {
        var majorCode = $"MJ_{Guid.NewGuid():N}"[..12];
        var majorRes = await SendAsync(new CreateMajorCommand(majorCode, "สาขาทดสอบ", "Test Major"));
        majorRes.SyncedToCuppep.ShouldBeTrue();
        await SendAsync(new UpdateMajorCommand(majorRes.ExternalId, majorCode, "สาขาทดสอบ (แก้)", "Test Major (Ed)", true));

        var posCode = $"POS_{Guid.NewGuid():N}"[..12];
        var posRes = await SendAsync(new CreateAcademicPositionCommand(posCode, "อาจารย์พิเศษทดสอบ", "Test Visiting Lecturer", "อ.พิเศษ", "Vis. Lect.", 30));
        posRes.SyncedToCuppep.ShouldBeTrue();
        await SendAsync(new UpdateAcademicPositionCommand(posRes.ExternalId, posCode, "อาจารย์พิเศษ (แก้)", "Test Visiting (Ed)", "อ.พิเศษ", "Vis. Lect.", 31, true));
        var positions = await SendAsync(new GetAcademicPositionsQuery(false));
        positions.ShouldContain(p => p.ExternalId == posRes.ExternalId && p.CuppepRecordId == posRes.CuppepRecordId);
        await SendAsync(new DeleteAcademicPositionCommand(posRes.ExternalId));

        // Seeded Department 'PP' is referenced by seeded faculty/students -> cannot be deleted
        var deptPp = await WithDbContextAsync(db => db.Departments.FirstAsync(d => d.Code == "PP"));
        await Should.ThrowAsync<DomainException>(async () =>
            await SendAsync(new DeleteDepartmentCommand(deptPp.ExternalId)));
    }
}
