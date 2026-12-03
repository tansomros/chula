using Chula.Application.Common.Interfaces;
using Chula.Application.Common.Security;
using MediatR;
using Microsoft.EntityFrameworkCore;

namespace Chula.Application.Features.Integration.CuppepSync.Commands.SyncReferenceDataToCuppep;

/// <summary>
/// Manual (or scheduled) bulk push-sync of CU-PFIS master reference data to CU-PPEP (chula_pps):
/// Prefixes -> dbo.Prefixs, Departments -> dbo.Departments, Majors -> dbo.Major, AcademicPositions -> dbo.Positions.
/// </summary>
[RequirePermission(PermissionConstants.ReferenceData.Manage)]
public sealed record SyncReferenceDataToCuppepCommand(string Scope = "All")
    : IRequest<CuppepReferenceSyncSummaryDto>;

public sealed record CuppepReferenceSyncCategoryResult(
    string Category,
    string TargetTable,
    int Processed,
    int Inserted,
    int Updated,
    int Failed,
    IReadOnlyList<string> Warnings);

public sealed record CuppepReferenceSyncSummaryDto(
    DateTimeOffset SyncedAt,
    string Scope,
    int TotalProcessed,
    int TotalInserted,
    int TotalUpdated,
    int TotalFailed,
    IReadOnlyList<CuppepReferenceSyncCategoryResult> Categories);

public sealed class SyncReferenceDataToCuppepCommandHandler
    : IRequestHandler<SyncReferenceDataToCuppepCommand, CuppepReferenceSyncSummaryDto>
{
    private readonly IChulaDbContext _context;
    private readonly ICuppepReferenceSyncService _cuppepSync;
    private readonly ICurrentUserService _currentUser;
    private readonly TimeProvider _timeProvider;

    public SyncReferenceDataToCuppepCommandHandler(
        IChulaDbContext context,
        ICuppepReferenceSyncService cuppepSync,
        ICurrentUserService currentUser,
        TimeProvider timeProvider)
    {
        _context = context;
        _cuppepSync = cuppepSync;
        _currentUser = currentUser;
        _timeProvider = timeProvider;
    }

    public async Task<CuppepReferenceSyncSummaryDto> Handle(
        SyncReferenceDataToCuppepCommand request,
        CancellationToken cancellationToken)
    {
        var scope = string.IsNullOrWhiteSpace(request.Scope) ? "All" : request.Scope.Trim();
        var actor = _currentUser.LoginName ?? _currentUser.UserId ?? "CU-PFIS";
        var now = _timeProvider.GetUtcNow();
        var categories = new List<CuppepReferenceSyncCategoryResult>();

        if (ShouldSync(scope, "prefixes"))
        {
            categories.Add(await SyncPrefixesAsync(actor, now, cancellationToken));
        }

        if (ShouldSync(scope, "departments"))
        {
            categories.Add(await SyncDepartmentsAsync(actor, now, cancellationToken));
        }

        if (ShouldSync(scope, "majors"))
        {
            categories.Add(await SyncMajorsAsync(actor, now, cancellationToken));
        }

        if (ShouldSync(scope, "academic-positions", "academicpositions", "positions"))
        {
            categories.Add(await SyncAcademicPositionsAsync(actor, now, cancellationToken));
        }

        await _context.SaveChangesAsync(cancellationToken);

        return new CuppepReferenceSyncSummaryDto(
            now,
            scope,
            categories.Sum(x => x.Processed),
            categories.Sum(x => x.Inserted),
            categories.Sum(x => x.Updated),
            categories.Sum(x => x.Failed),
            categories);
    }

    private async Task<CuppepReferenceSyncCategoryResult> SyncPrefixesAsync(
        string actor,
        DateTimeOffset now,
        CancellationToken cancellationToken)
    {
        var items = await _context.Prefixes
            .OrderBy(x => x.SortOrder)
            .ThenBy(x => x.Code)
            .ToListAsync(cancellationToken);

        int inserted = 0, updated = 0, failed = 0;
        var warnings = new List<string>();

        foreach (var item in items)
        {
            var res = await _cuppepSync.SyncPrefixAsync(item, actor, cancellationToken);
            if (res.Synced && res.CuppepRecordId.HasValue)
            {
                item.MarkSyncedToCuppep(res.CuppepRecordId.Value, now);
                if (res.Action == "Inserted") inserted++;
                else updated++;
            }
            else
            {
                failed++;
                if (!string.IsNullOrWhiteSpace(res.Warning))
                {
                    warnings.Add($"{item.Code}: {res.Warning}");
                }
            }
        }

        return new CuppepReferenceSyncCategoryResult(
            "prefixes",
            "dbo.Prefixs",
            items.Count,
            inserted,
            updated,
            failed,
            warnings);
    }

    private async Task<CuppepReferenceSyncCategoryResult> SyncDepartmentsAsync(
        string actor,
        DateTimeOffset now,
        CancellationToken cancellationToken)
    {
        var items = await _context.Departments
            .OrderBy(x => x.Code)
            .ToListAsync(cancellationToken);

        int inserted = 0, updated = 0, failed = 0;
        var warnings = new List<string>();

        foreach (var item in items)
        {
            var res = await _cuppepSync.SyncDepartmentAsync(item, actor, cancellationToken);
            if (res.Synced && res.CuppepRecordId.HasValue)
            {
                item.MarkSyncedToCuppep(res.CuppepRecordId.Value, now);
                if (res.Action == "Inserted") inserted++;
                else updated++;
            }
            else
            {
                failed++;
                if (!string.IsNullOrWhiteSpace(res.Warning))
                {
                    warnings.Add($"{item.Code}: {res.Warning}");
                }
            }
        }

        return new CuppepReferenceSyncCategoryResult(
            "departments",
            "dbo.Departments",
            items.Count,
            inserted,
            updated,
            failed,
            warnings);
    }

    private async Task<CuppepReferenceSyncCategoryResult> SyncMajorsAsync(
        string actor,
        DateTimeOffset now,
        CancellationToken cancellationToken)
    {
        var items = await _context.Majors
            .OrderBy(x => x.Code)
            .ToListAsync(cancellationToken);

        int inserted = 0, updated = 0, failed = 0;
        var warnings = new List<string>();

        foreach (var item in items)
        {
            var res = await _cuppepSync.SyncMajorAsync(item, actor, cancellationToken);
            if (res.Synced && res.CuppepRecordId.HasValue)
            {
                item.MarkSyncedToCuppep(res.CuppepRecordId.Value, now);
                if (res.Action == "Inserted") inserted++;
                else updated++;
            }
            else
            {
                failed++;
                if (!string.IsNullOrWhiteSpace(res.Warning))
                {
                    warnings.Add($"{item.Code}: {res.Warning}");
                }
            }
        }

        return new CuppepReferenceSyncCategoryResult(
            "majors",
            "dbo.Major",
            items.Count,
            inserted,
            updated,
            failed,
            warnings);
    }

    private async Task<CuppepReferenceSyncCategoryResult> SyncAcademicPositionsAsync(
        string actor,
        DateTimeOffset now,
        CancellationToken cancellationToken)
    {
        var items = await _context.AcademicPositions
            .OrderBy(x => x.SortOrder)
            .ThenBy(x => x.Code)
            .ToListAsync(cancellationToken);

        int inserted = 0, updated = 0, failed = 0;
        var warnings = new List<string>();

        foreach (var item in items)
        {
            var res = await _cuppepSync.SyncAcademicPositionAsync(item, actor, cancellationToken);
            if (res.Synced && res.CuppepRecordId.HasValue)
            {
                item.MarkSyncedToCuppep(res.CuppepRecordId.Value, now);
                if (res.Action == "Inserted") inserted++;
                else updated++;
            }
            else
            {
                failed++;
                if (!string.IsNullOrWhiteSpace(res.Warning))
                {
                    warnings.Add($"{item.Code}: {res.Warning}");
                }
            }
        }

        return new CuppepReferenceSyncCategoryResult(
            "academic-positions",
            "dbo.Positions",
            items.Count,
            inserted,
            updated,
            failed,
            warnings);
    }

    private static bool ShouldSync(string scope, params string[] aliases)
    {
        if (scope.Equals("All", StringComparison.OrdinalIgnoreCase))
        {
            return true;
        }

        return aliases.Any(a => scope.Equals(a, StringComparison.OrdinalIgnoreCase));
    }
}
