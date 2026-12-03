using Ardalis.GuardClauses;
using Chula.Domain.Common;
using Chula.Domain.Entities.Faculty;
using Chula.Domain.Entities.ReferenceData;

namespace Chula.Domain.Entities.Security;

/// <summary>
/// Local/SSO-compatible application user account for CU-PFIS.
/// Supports role-based permissions, department-scoped Staff access (A03),
/// and Faculty own-profile ownership linking.
/// </summary>
public sealed class UserAccount : SoftDeletableEntityBase, IHasActiveFlag
{
    private UserAccount()
    {
    }

    public UserAccount(
        string loginName,
        string email,
        string displayNameTh,
        string displayNameEn,
        string passwordHash,
        string roleName,
        int? departmentId = null,
        int? facultyMemberId = null,
        bool mustChangePassword = false)
    {
        LoginName = NormalizeLoginName(loginName);
        PasswordHash = Guard.Against.NullOrWhiteSpace(passwordHash, nameof(passwordHash));
        UpdateProfile(email, displayNameTh, displayNameEn, roleName, departmentId, facultyMemberId);
        MustChangePassword = mustChangePassword;
        IsActive = true;
    }

    public string LoginName { get; private set; } = string.Empty;

    public string Email { get; private set; } = string.Empty;

    public string DisplayNameTh { get; private set; } = string.Empty;

    public string DisplayNameEn { get; private set; } = string.Empty;

    public string PasswordHash { get; private set; } = string.Empty;

    public string RoleName { get; private set; } = string.Empty;

    public int? DepartmentId { get; private set; }

    public Department? Department { get; private set; }

    public int? FacultyMemberId { get; private set; }

    public FacultyMember? FacultyMember { get; private set; }

    public bool IsActive { get; private set; } = true;

    public bool MustChangePassword { get; private set; }

    public DateTimeOffset? LastLoginAt { get; private set; }

    public void UpdateProfile(
        string email,
        string displayNameTh,
        string displayNameEn,
        string roleName,
        int? departmentId = null,
        int? facultyMemberId = null)
    {
        Email = ValidateEmail(email);
        DisplayNameTh = Guard.Against.NullOrWhiteSpace(displayNameTh, nameof(displayNameTh)).Trim();
        DisplayNameEn = Guard.Against.NullOrWhiteSpace(displayNameEn, nameof(displayNameEn)).Trim();
        RoleName = Guard.Against.NullOrWhiteSpace(roleName, nameof(roleName)).Trim();

        if (departmentId.HasValue && departmentId.Value <= 0)
        {
            throw new DomainException("DepartmentId must be positive when specified.");
        }

        if (facultyMemberId.HasValue && facultyMemberId.Value <= 0)
        {
            throw new DomainException("FacultyMemberId must be positive when specified.");
        }

        DepartmentId = departmentId;
        FacultyMemberId = facultyMemberId;
    }

    public void SetPasswordHash(string passwordHash, bool mustChangePassword = false)
    {
        PasswordHash = Guard.Against.NullOrWhiteSpace(passwordHash, nameof(passwordHash));
        MustChangePassword = mustChangePassword;
    }

    public void RecordLogin(DateTimeOffset loggedInAt)
    {
        LastLoginAt = loggedInAt;
    }

    public void Activate() => IsActive = true;

    public void Deactivate() => IsActive = false;

    private static string NormalizeLoginName(string loginName)
    {
        var normalized = Guard.Against.NullOrWhiteSpace(loginName, nameof(loginName)).Trim().ToLowerInvariant();
        if (normalized.Length < 3)
        {
            throw new DomainException("ชื่อผู้ใช้งาน (LoginName) ต้องมีอย่างน้อย 3 ตัวอักษร");
        }

        return normalized;
    }

    private static string ValidateEmail(string email)
    {
        var trimmed = Guard.Against.NullOrWhiteSpace(email, nameof(email)).Trim().ToLowerInvariant();
        if (!trimmed.Contains('@') || trimmed.StartsWith('@') || trimmed.EndsWith('@'))
        {
            throw new DomainException("รูปแบบอีเมลไม่ถูกต้อง (Invalid email address format).");
        }

        return trimmed;
    }
}
