using Chula.Application.Common.Interfaces;
using Chula.Domain.Entities.ReferenceData;

namespace Chula.Application.FunctionalTests;

public sealed class FakeCuppepReferenceSyncService : ICuppepReferenceSyncService
{
    private int _nextPrefixId = 100;
    private int _nextDeptId = 200;
    private int _nextMajorId = 300;
    private int _nextPositionId = 400;

    public bool SimulateFailure { get; set; }

    public string FailureMessage { get; set; } = "Simulated CU-PPEP SQL Server offline.";

    public List<string> RecordedCalls { get; } = new();

    public void Reset()
    {
        SimulateFailure = false;
        FailureMessage = "Simulated CU-PPEP SQL Server offline.";
        RecordedCalls.Clear();
    }

    public Task<CuppepMasterSyncItemResult> SyncPrefixAsync(
        Prefix entity,
        string actor,
        CancellationToken cancellationToken = default)
    {
        RecordedCalls.Add($"Prefix:{entity.Code}:Active={entity.IsActive && !entity.IsDeleted}");
        if (SimulateFailure)
        {
            return Task.FromResult(new CuppepMasterSyncItemResult(false, entity.CuppepRecordId, "Failed", FailureMessage));
        }

        var isUpdate = entity.CuppepRecordId.HasValue;
        var id = entity.CuppepRecordId ?? ++_nextPrefixId;
        return Task.FromResult(new CuppepMasterSyncItemResult(true, id, isUpdate ? "Updated" : "Inserted"));
    }

    public Task<CuppepMasterSyncItemResult> SyncDepartmentAsync(
        Department entity,
        string actor,
        CancellationToken cancellationToken = default)
    {
        RecordedCalls.Add($"Department:{entity.Code}:Active={entity.IsActive && !entity.IsDeleted}");
        if (SimulateFailure)
        {
            return Task.FromResult(new CuppepMasterSyncItemResult(false, entity.CuppepRecordId, "Failed", FailureMessage));
        }

        var isUpdate = entity.CuppepRecordId.HasValue;
        var id = entity.CuppepRecordId ?? ++_nextDeptId;
        return Task.FromResult(new CuppepMasterSyncItemResult(true, id, isUpdate ? "Updated" : "Inserted"));
    }

    public Task<CuppepMasterSyncItemResult> SyncMajorAsync(
        Major entity,
        string actor,
        CancellationToken cancellationToken = default)
    {
        RecordedCalls.Add($"Major:{entity.Code}:Active={entity.IsActive && !entity.IsDeleted}");
        if (SimulateFailure)
        {
            return Task.FromResult(new CuppepMasterSyncItemResult(false, entity.CuppepRecordId, "Failed", FailureMessage));
        }

        var isUpdate = entity.CuppepRecordId.HasValue;
        var id = entity.CuppepRecordId ?? ++_nextMajorId;
        return Task.FromResult(new CuppepMasterSyncItemResult(true, id, isUpdate ? "Updated" : "Inserted"));
    }

    public Task<CuppepMasterSyncItemResult> SyncAcademicPositionAsync(
        AcademicPosition entity,
        string actor,
        CancellationToken cancellationToken = default)
    {
        RecordedCalls.Add($"AcademicPosition:{entity.Code}:Active={entity.IsActive && !entity.IsDeleted}");
        if (SimulateFailure)
        {
            return Task.FromResult(new CuppepMasterSyncItemResult(false, entity.CuppepRecordId, "Failed", FailureMessage));
        }

        var isUpdate = entity.CuppepRecordId.HasValue;
        var id = entity.CuppepRecordId ?? ++_nextPositionId;
        return Task.FromResult(new CuppepMasterSyncItemResult(true, id, isUpdate ? "Updated" : "Inserted"));
    }
}
