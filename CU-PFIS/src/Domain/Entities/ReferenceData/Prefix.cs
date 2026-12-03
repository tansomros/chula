using Ardalis.GuardClauses;
using Chula.Domain.Common;

namespace Chula.Domain.Entities.ReferenceData;

/// <summary>
/// Master name prefix (คำนำหน้าชื่อ) managed in CU-PFIS and synced to CU-PPEP (dbo.Prefixs).
/// </summary>
public sealed class Prefix : SoftDeletableEntityBase, IHasActiveFlag
{
    private Prefix()
    {
    }

    public Prefix(
        string code,
        string nameTh,
        string nameEn,
        bool isStudent = false,
        bool isTeacher = true,
        bool isPreceptor = false,
        int sortOrder = 0)
    {
        Update(code, nameTh, nameEn, isStudent, isTeacher, isPreceptor, sortOrder);
        IsActive = true;
    }

    public string Code { get; private set; } = string.Empty;

    public string NameTh { get; private set; } = string.Empty;

    public string NameEn { get; private set; } = string.Empty;

    public bool IsStudent { get; private set; }

    public bool IsTeacher { get; private set; }

    public bool IsPreceptor { get; private set; }

    public int SortOrder { get; private set; }

    public bool IsActive { get; private set; } = true;

    public int? CuppepRecordId { get; private set; }

    public DateTimeOffset? LastSyncedToCuppepAt { get; private set; }

    public void Update(
        string code,
        string nameTh,
        string nameEn,
        bool isStudent,
        bool isTeacher,
        bool isPreceptor,
        int sortOrder)
    {
        Code = Guard.Against.NullOrWhiteSpace(code, nameof(code)).Trim().ToUpperInvariant();
        NameTh = Guard.Against.NullOrWhiteSpace(nameTh, nameof(nameTh)).Trim();
        NameEn = Guard.Against.NullOrWhiteSpace(nameEn, nameof(nameEn)).Trim();
        IsStudent = isStudent;
        IsTeacher = isTeacher;
        IsPreceptor = isPreceptor;
        SortOrder = Guard.Against.Negative(sortOrder, nameof(sortOrder));
    }

    public void MarkSyncedToCuppep(int cuppepRecordId, DateTimeOffset syncedAt)
    {
        CuppepRecordId = Guard.Against.NegativeOrZero(cuppepRecordId, nameof(cuppepRecordId));
        LastSyncedToCuppepAt = syncedAt;
    }

    public void Activate() => IsActive = true;

    public void Deactivate() => IsActive = false;
}
