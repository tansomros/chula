using Chula.Application.Common.Interfaces;
using Chula.Domain.Common;
using MediatR;
using Microsoft.EntityFrameworkCore;

namespace Chula.Application.Features.Security.Auth.Commands.Login;

public sealed record LoginCommand(
    string LoginNameOrEmail,
    string Password,
    string PolicyVersion = "2026.1") : IRequest<AuthSessionDto>;

public sealed record AuthUserDto(
    Guid ExternalId,
    string LoginName,
    string Email,
    string DisplayNameTh,
    string DisplayNameEn,
    string RoleName,
    Guid? DepartmentExternalId,
    string? DepartmentCode,
    string? DepartmentNameTh,
    string? DepartmentNameEn,
    Guid? FacultyMemberExternalId,
    string? FacultyPersonnelCode,
    bool MustChangePassword,
    DateTimeOffset? LastLoginAt,
    IReadOnlyList<string> Permissions);

public sealed record AuthSessionDto(
    string AccessToken,
    DateTimeOffset ExpiresAt,
    AuthUserDto User,
    bool HasAcceptedPdpa,
    DateTimeOffset? PdpaAcceptedAt);

public sealed class LoginCommandHandler : IRequestHandler<LoginCommand, AuthSessionDto>
{
    private readonly IChulaDbContext _context;
    private readonly IPasswordHasher _passwordHasher;
    private readonly IJwtTokenService _jwtTokenService;
    private readonly TimeProvider _timeProvider;

    public LoginCommandHandler(
        IChulaDbContext context,
        IPasswordHasher passwordHasher,
        IJwtTokenService jwtTokenService,
        TimeProvider timeProvider)
    {
        _context = context;
        _passwordHasher = passwordHasher;
        _jwtTokenService = jwtTokenService;
        _timeProvider = timeProvider;
    }

    public async Task<AuthSessionDto> Handle(LoginCommand request, CancellationToken cancellationToken)
    {
        var identifier = request.LoginNameOrEmail.Trim().ToLowerInvariant();

        var user = await _context.UserAccounts
            .Include(x => x.Department)
            .Include(x => x.FacultyMember)
            .FirstOrDefaultAsync(
                x => x.LoginName == identifier || x.Email == identifier,
                cancellationToken);

        if (user is null || !_passwordHasher.VerifyPassword(request.Password, user.PasswordHash))
        {
            throw new DomainException("ชื่อผู้ใช้งานหรือรหัสผ่านไม่ถูกต้อง (Invalid username or password).");
        }

        if (!user.IsActive)
        {
            throw new DomainException("บัญชีผู้ใช้งานนี้ถูกปิดการใช้งาน กรุณาติดต่อผู้ดูแลระบบ (This account is deactivated).");
        }

        var permissions = await _context.RolePermissions
            .AsNoTracking()
            .Where(rp => rp.RoleName == user.RoleName && rp.Permission != null && rp.Permission.IsActive)
            .Select(rp => rp.Permission!.Code)
            .OrderBy(code => code)
            .ToListAsync(cancellationToken);

        var now = _timeProvider.GetUtcNow();
        user.RecordLogin(now);
        await _context.SaveChangesAsync(cancellationToken);

        var userIdStr = user.ExternalId.ToString();
        var tokenResult = _jwtTokenService.GenerateToken(new JwtTokenUserPayload(
            userIdStr,
            user.LoginName,
            user.RoleName,
            permissions,
            user.Department?.ExternalId,
            user.FacultyMember?.ExternalId));

        var policyVersion = string.IsNullOrWhiteSpace(request.PolicyVersion) ? "2026.1" : request.PolicyVersion.Trim();
        var pdpa = await _context.PdpaConsents
            .AsNoTracking()
            .Where(x => (x.UserId == userIdStr || x.LoginName == user.LoginName) && x.PolicyVersion == policyVersion)
            .OrderByDescending(x => x.AcceptedAt)
            .FirstOrDefaultAsync(cancellationToken);

        var userDto = new AuthUserDto(
            user.ExternalId,
            user.LoginName,
            user.Email,
            user.DisplayNameTh,
            user.DisplayNameEn,
            user.RoleName,
            user.Department?.ExternalId,
            user.Department?.Code,
            user.Department?.NameTh,
            user.Department?.NameEn,
            user.FacultyMember?.ExternalId,
            user.FacultyMember?.PersonnelCode,
            user.MustChangePassword,
            user.LastLoginAt,
            permissions);

        return new AuthSessionDto(
            tokenResult.AccessToken,
            tokenResult.ExpiresAt,
            userDto,
            pdpa is not null,
            pdpa?.AcceptedAt);
    }
}
