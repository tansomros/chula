using Chula.Application.Common.Interfaces;
using Chula.Application.Features.Security.Auth.Commands.Login;
using MediatR;
using Microsoft.EntityFrameworkCore;

namespace Chula.Application.Features.Security.Auth.Queries.GetCurrentUser;

public sealed record GetCurrentUserQuery(string PolicyVersion = "2026.1") : IRequest<CurrentUserSessionDto>;

public sealed record CurrentUserSessionDto(
    AuthUserDto User,
    bool HasAcceptedPdpa,
    DateTimeOffset? PdpaAcceptedAt);

public sealed class GetCurrentUserQueryHandler : IRequestHandler<GetCurrentUserQuery, CurrentUserSessionDto>
{
    private readonly IChulaDbContext _context;
    private readonly ICurrentUserService _currentUser;

    public GetCurrentUserQueryHandler(IChulaDbContext context, ICurrentUserService currentUser)
    {
        _context = context;
        _currentUser = currentUser;
    }

    public async Task<CurrentUserSessionDto> Handle(GetCurrentUserQuery request, CancellationToken cancellationToken)
    {
        if (string.IsNullOrWhiteSpace(_currentUser.UserId))
        {
            throw new UnauthorizedAccessException();
        }

        var policyVersion = string.IsNullOrWhiteSpace(request.PolicyVersion) ? "2026.1" : request.PolicyVersion.Trim();

        Domain.Entities.Security.UserAccount? user = null;
        if (Guid.TryParse(_currentUser.UserId, out var externalId))
        {
            user = await _context.UserAccounts
                .AsNoTracking()
                .Include(x => x.Department)
                .Include(x => x.FacultyMember)
                .FirstOrDefaultAsync(x => x.ExternalId == externalId && x.IsActive, cancellationToken);
        }

        if (user is null && !string.IsNullOrWhiteSpace(_currentUser.LoginName))
        {
            var login = _currentUser.LoginName.Trim().ToLowerInvariant();
            user = await _context.UserAccounts
                .AsNoTracking()
                .Include(x => x.Department)
                .Include(x => x.FacultyMember)
                .FirstOrDefaultAsync(x => x.LoginName == login && x.IsActive, cancellationToken);
        }

        if (user is null)
        {
            throw new UnauthorizedAccessException("User account is not found or inactive.");
        }

        var permissions = await _context.RolePermissions
            .AsNoTracking()
            .Where(rp => rp.RoleName == user.RoleName && rp.Permission != null && rp.Permission.IsActive)
            .Select(rp => rp.Permission!.Code)
            .OrderBy(code => code)
            .ToListAsync(cancellationToken);

        var userIdStr = user.ExternalId.ToString();
        var pdpa = await _context.PdpaConsents
            .AsNoTracking()
            .Where(x => (x.UserId == userIdStr || x.UserId == _currentUser.UserId || x.LoginName == user.LoginName)
                        && x.PolicyVersion == policyVersion)
            .OrderByDescending(x => x.AcceptedAt)
            .FirstOrDefaultAsync(cancellationToken);

        var dto = new AuthUserDto(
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

        return new CurrentUserSessionDto(dto, pdpa is not null, pdpa?.AcceptedAt);
    }
}
