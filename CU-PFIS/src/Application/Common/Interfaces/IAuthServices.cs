namespace Chula.Application.Common.Interfaces;

public interface IPasswordHasher
{
    string HashPassword(string password);

    bool VerifyPassword(string password, string passwordHash);
}

public interface IJwtTokenService
{
    JwtTokenResult GenerateToken(JwtTokenUserPayload user);

    JwtValidatedPrincipal? ValidateToken(string token);
}

public sealed record JwtTokenUserPayload(
    string UserId,
    string LoginName,
    string RoleName,
    IReadOnlyCollection<string> Permissions,
    Guid? DepartmentExternalId,
    Guid? FacultyMemberExternalId);

public sealed record JwtTokenResult(
    string AccessToken,
    DateTimeOffset ExpiresAt);

public sealed record JwtValidatedPrincipal(
    string UserId,
    string LoginName,
    string RoleName,
    IReadOnlyCollection<string> Permissions,
    Guid? DepartmentExternalId,
    Guid? FacultyMemberExternalId);
