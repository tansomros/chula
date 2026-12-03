using Chula.Application.Common.Interfaces;
using Chula.Application.Common.Security;
using MediatR;
using Microsoft.EntityFrameworkCore;

namespace Chula.Application.Features.Security.Roles.Queries.GetRoles;

[RequirePermission(PermissionConstants.Security.RolesManage)]
public sealed record GetRolesQuery : IRequest<IReadOnlyList<RoleSummaryDto>>;

public sealed record RoleSummaryDto(
    string RoleName,
    bool IsBuiltIn,
    int UserCount,
    IReadOnlyList<string> PermissionCodes);

public sealed class GetRolesQueryHandler : IRequestHandler<GetRolesQuery, IReadOnlyList<RoleSummaryDto>>
{
    private static readonly string[] BuiltInRoles =
    [
        RoleConstants.Admin,
        RoleConstants.Staff,
        RoleConstants.Faculty
    ];

    private readonly IChulaDbContext _context;

    public GetRolesQueryHandler(IChulaDbContext context)
    {
        _context = context;
    }

    public async Task<IReadOnlyList<RoleSummaryDto>> Handle(
        GetRolesQuery request,
        CancellationToken cancellationToken)
    {
        var rolePerms = await _context.RolePermissions
            .AsNoTracking()
            .Include(x => x.Permission)
            .Where(x => x.Permission != null && x.Permission.IsActive)
            .ToListAsync(cancellationToken);

        var userCounts = await _context.UserAccounts
            .AsNoTracking()
            .GroupBy(x => x.RoleName)
            .Select(g => new { RoleName = g.Key, Count = g.Count() })
            .ToDictionaryAsync(x => x.RoleName, x => x.Count, StringComparer.OrdinalIgnoreCase, cancellationToken);

        var allRoleNames = BuiltInRoles
            .Concat(rolePerms.Select(x => x.RoleName))
            .Concat(userCounts.Keys)
            .Distinct(StringComparer.OrdinalIgnoreCase)
            .OrderBy(r =>
            {
                var idx = Array.FindIndex(BuiltInRoles, b => b.Equals(r, StringComparison.OrdinalIgnoreCase));
                return idx >= 0 ? idx : 100;
            })
            .ThenBy(r => r)
            .ToList();

        return allRoleNames.Select(roleName =>
        {
            var isBuiltIn = BuiltInRoles.Any(b => b.Equals(roleName, StringComparison.OrdinalIgnoreCase));
            var codes = rolePerms
                .Where(rp => rp.RoleName.Equals(roleName, StringComparison.OrdinalIgnoreCase))
                .Select(rp => rp.Permission!.Code)
                .Distinct(StringComparer.OrdinalIgnoreCase)
                .OrderBy(c => c)
                .ToList();
            userCounts.TryGetValue(roleName, out var count);

            return new RoleSummaryDto(roleName, isBuiltIn, count, codes);
        }).ToList();
    }
}
