using Ardalis.GuardClauses;
using Chula.Domain.Common;

namespace Chula.Domain.Entities.ReferenceData;

/// <summary>
/// Master administrative position (ตำแหน่งทางบริหาร) managed in CU-PFIS.
/// </summary>
public sealed class AdministrativePosition : SoftDeletableEntityBase, IHasActiveFlag
{
    private AdministrativePosition()
    {
    }

    public AdministrativePosition(
        string code,
        string nameTh,
        string nameEn,
        int sortOrder = 0)
    {
        Update(code, nameTh, nameEn, sortOrder);
        IsActive = true;
    }

    public string Code { get; private set; } = string.Empty;

    public string NameTh { get; private set; } = string.Empty;

    public string NameEn { get; private set; } = string.Empty;

    public int SortOrder { get; private set; }

    public bool IsActive { get; private set; } = true;

    public void Update(
        string code,
        string nameTh,
        string nameEn,
        int sortOrder)
    {
        Code = Guard.Against.NullOrWhiteSpace(code, nameof(code)).Trim().ToUpperInvariant();
        NameTh = Guard.Against.NullOrWhiteSpace(nameTh, nameof(nameTh)).Trim();
        NameEn = Guard.Against.NullOrWhiteSpace(nameEn, nameof(nameEn)).Trim();
        SortOrder = Guard.Against.Negative(sortOrder, nameof(sortOrder));
    }

    public void Activate() => IsActive = true;

    public void Deactivate() => IsActive = false;
}
