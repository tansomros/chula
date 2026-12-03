using Chula.Application.Common.Interfaces;
using Chula.Application.Common.Security;
using MediatR;
using Microsoft.EntityFrameworkCore;

namespace Chula.Application.Features.Security.Users.Queries.GetUsers;

[RequirePermission(PermissionConstants.Security.UsersManage)]
public sealed record GetUsersQuery(
    string? Search = null,
    string? RoleName = null,
    bool IncludeInactive = true) : IRequest<IReadOnlyList<UserAccountDto>>;

public sealed record UserAccountDto(
    Guid ExternalId,
    string LoginName,
    string Email,
    string DisplayNameTh,
    string DisplayNameEn,
    string RoleName,
    Guid? DepartmentExternalId,
    string? DepartmentNameTh,
    string? DepartmentNameEn,
    Guid? FacultyMemberExternalId,
    string? FacultyPersonnelCode,
    string? FacultyNameTh,
    string? FacultyNameEn,
    bool IsActive,
    bool MustChangePassword,
    DateTimeOffset? LastLoginAt);

public sealed class GetUsersQueryHandler : IRequestHandler<GetUsersQuery, IReadOnlyList<UserAccountDto>>
{
    private readonly IChulaDbContext _context;

    public GetUsersQueryHandler(IChulaDbContext context)
    {
        _context = context;
    }

    public async Task<IReadOnlyList<UserAccountDto>> Handle(GetUsersQuery request, CancellationToken cancellationToken)
    {
        var query = _context.UserAccounts
            .AsNoTracking()
            .Include(x => x.Department)
            .Include(x => x.FacultyMember)
            .AsQueryable();

        if (!request.IncludeInactive)
        {
            query = query.Where(x => x.IsActive);
        }

        if (!string.IsNullOrWhiteSpace(request.RoleName))
        {
            var role = request.RoleName.Trim();
            query = query.Where(x => x.RoleName == role);
        }

        if (!string.IsNullOrWhiteSpace(request.Search))
        {
            var term = request.Search.Trim().ToLowerInvariant();
            query = query.Where(x =>
                x.LoginName.Contains(term) ||
                x.Email.Contains(term) ||
                x.DisplayNameTh.ToLower().Contains(term) ||
                x.DisplayNameEn.ToLower().Contains(term));
        }

        return await query
            .OrderBy(x => x.RoleName)
            .ThenBy(x => x.LoginName)
            .Select(x => new UserAccountDto(
                x.ExternalId,
                x.LoginName,
                x.Email,
                x.DisplayNameTh,
                x.DisplayNameEn,
                x.RoleName,
                x.Department != null ? x.Department.ExternalId : null,
                x.Department != null ? x.Department.NameTh : null,
                x.Department != null ? x.Department.NameEn : null,
                x.FacultyMember != null ? x.FacultyMember.ExternalId : null,
                x.FacultyMember != null ? x.FacultyMember.PersonnelCode : null,
                x.FacultyMember != null ? $"{x.FacultyMember.FirstNameTh} {x.FacultyMember.LastNameTh}" : null,
                x.FacultyMember != null ? $"{x.FacultyMember.FirstNameEn} {x.FacultyMember.LastNameEn}" : null,
                x.IsActive,
                x.MustChangePassword,
                x.LastLoginAt))
            .ToListAsync(cancellationToken);
    }
}
