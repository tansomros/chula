using Chula.Application.Features.Security.Roles.Commands.UpdateRolePermissions;
using Chula.Application.Features.Security.Roles.Queries.GetPermissions;
using Chula.Application.Features.Security.Roles.Queries.GetRoles;
using Microsoft.AspNetCore.Mvc;

namespace Chula.API.Controllers;

public sealed class RolesController : BaseController
{
    [HttpGet]
    public async Task<ActionResult<IReadOnlyList<RoleSummaryDto>>> GetRoles(
        CancellationToken cancellationToken = default)
    {
        return Ok(await Mediator.Send(new GetRolesQuery(), cancellationToken));
    }

    [HttpGet("permissions")]
    public async Task<ActionResult<IReadOnlyList<PermissionItemDto>>> GetPermissions(
        CancellationToken cancellationToken = default)
    {
        return Ok(await Mediator.Send(new GetPermissionsQuery(), cancellationToken));
    }

    [HttpPut("{roleName}/permissions")]
    public async Task<ActionResult<IReadOnlyList<string>>> UpdateRolePermissions(
        string roleName,
        [FromBody] UpdateRolePermissionsRequest request,
        CancellationToken cancellationToken = default)
    {
        var updated = await Mediator.Send(
            new UpdateRolePermissionsCommand(roleName, request.PermissionCodes),
            cancellationToken);
        return Ok(updated);
    }
}

public sealed record UpdateRolePermissionsRequest(IReadOnlyList<string> PermissionCodes);
