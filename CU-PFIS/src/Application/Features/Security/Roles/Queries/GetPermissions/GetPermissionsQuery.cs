using Chula.Application.Common.Interfaces;
using Chula.Application.Common.Security;
using MediatR;
using Microsoft.EntityFrameworkCore;

namespace Chula.Application.Features.Security.Roles.Queries.GetPermissions;

[RequirePermission(PermissionConstants.Security.RolesManage)]
public sealed record GetPermissionsQuery : IRequest<IReadOnlyList<PermissionItemDto>>;

public sealed record PermissionItemDto(
    Guid ExternalId,
    string Code,
    string Module,
    string NameTh,
    string NameEn,
    string? Description,
    bool IsActive);

public sealed class GetPermissionsQueryHandler
    : IRequestHandler<GetPermissionsQuery, IReadOnlyList<PermissionItemDto>>
{
    private readonly IChulaDbContext _context;

    public GetPermissionsQueryHandler(IChulaDbContext context)
    {
        _context = context;
    }

    public async Task<IReadOnlyList<PermissionItemDto>> Handle(
        GetPermissionsQuery request,
        CancellationToken cancellationToken)
    {
        return await _context.Permissions
            .AsNoTracking()
            .Where(x => x.IsActive)
            .OrderBy(x => x.Module)
            .ThenBy(x => x.Code)
            .Select(x => new PermissionItemDto(
                x.ExternalId,
                x.Code,
                x.Module,
                x.NameTh,
                x.NameEn,
                x.Description,
                x.IsActive))
            .ToListAsync(cancellationToken);
    }
}
