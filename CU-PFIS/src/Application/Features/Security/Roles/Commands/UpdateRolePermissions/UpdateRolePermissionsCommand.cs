using Chula.Application.Common.Interfaces;
using Chula.Application.Common.Security;
using Chula.Domain.Common;
using Chula.Domain.Entities.Security;
using MediatR;
using Microsoft.EntityFrameworkCore;

namespace Chula.Application.Features.Security.Roles.Commands.UpdateRolePermissions;

[RequirePermission(PermissionConstants.Security.RolesManage)]
public sealed record UpdateRolePermissionsCommand(
    string RoleName,
    IReadOnlyList<string> PermissionCodes) : IRequest<IReadOnlyList<string>>;

public sealed class UpdateRolePermissionsCommandHandler
    : IRequestHandler<UpdateRolePermissionsCommand, IReadOnlyList<string>>
{
    private readonly IChulaDbContext _context;

    public UpdateRolePermissionsCommandHandler(IChulaDbContext context)
    {
        _context = context;
    }

    public async Task<IReadOnlyList<string>> Handle(
        UpdateRolePermissionsCommand request,
        CancellationToken cancellationToken)
    {
        var roleName = request.RoleName.Trim();
        var requestedCodes = request.PermissionCodes
            .Where(c => !string.IsNullOrWhiteSpace(c))
            .Select(c => c.Trim().ToLowerInvariant())
            .Distinct(StringComparer.OrdinalIgnoreCase)
            .ToHashSet(StringComparer.OrdinalIgnoreCase);

        if (string.Equals(roleName, RoleConstants.Admin, StringComparison.OrdinalIgnoreCase))
        {
            if (!requestedCodes.Contains(PermissionConstants.Security.RolesManage) ||
                !requestedCodes.Contains(PermissionConstants.Security.UsersManage))
            {
                throw new DomainException("บทบาท Admin ต้องมีสิทธิ์ security.users.manage และ security.roles.manage เสมอ (Admin role cannot remove security management permissions).");
            }
        }

        var validPermissions = await _context.Permissions
            .Where(x => x.IsActive && requestedCodes.Contains(x.Code))
            .ToListAsync(cancellationToken);

        var existingLinks = await _context.RolePermissions
            .Where(x => x.RoleName == roleName)
            .ToListAsync(cancellationToken);

        var targetIds = validPermissions.Select(x => x.Id).ToHashSet();

        foreach (var existing in existingLinks.Where(x => !targetIds.Contains(x.PermissionId)))
        {
            _context.RolePermissions.Remove(existing);
        }

        var existingIds = existingLinks.Select(x => x.PermissionId).ToHashSet();
        foreach (var perm in validPermissions.Where(x => !existingIds.Contains(x.Id)))
        {
            _context.RolePermissions.Add(new RolePermission(roleName, perm.Id));
        }

        await _context.SaveChangesAsync(cancellationToken);

        return validPermissions
            .Select(x => x.Code)
            .OrderBy(c => c)
            .ToList();
    }
}
