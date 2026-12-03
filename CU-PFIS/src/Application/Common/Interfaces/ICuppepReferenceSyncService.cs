using Chula.Domain.Entities.ReferenceData;

namespace Chula.Application.Common.Interfaces;

/// <summary>
/// Port for pushing CU-PFIS master reference data (Prefix, Department, Major, AcademicPosition)
/// to CU-PPEP MS SQL Server (chula_pps) via idempotent upsert.
/// Keeps Application/Domain layers decoupled from MS SQL Server details.
/// </summary>
public interface ICuppepReferenceSyncService
{
    Task<CuppepMasterSyncItemResult> SyncPrefixAsync(
        Prefix entity,
        string actor,
        CancellationToken cancellationToken = default);

    Task<CuppepMasterSyncItemResult> SyncDepartmentAsync(
        Department entity,
        string actor,
        CancellationToken cancellationToken = default);

    Task<CuppepMasterSyncItemResult> SyncMajorAsync(
        Major entity,
        string actor,
        CancellationToken cancellationToken = default);

    Task<CuppepMasterSyncItemResult> SyncAcademicPositionAsync(
        AcademicPosition entity,
        string actor,
        CancellationToken cancellationToken = default);
}

public sealed record CuppepMasterSyncItemResult(
    bool Synced,
    int? CuppepRecordId,
    string Action,
    string? Warning = null);

public sealed record ReferenceDataMutationResult(
    Guid ExternalId,
    bool SyncedToCuppep,
    int? CuppepRecordId,
    string? SyncWarning = null);
