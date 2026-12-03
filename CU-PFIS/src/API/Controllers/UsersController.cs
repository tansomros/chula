using Chula.Application.Features.Security.Users.Commands.CreateUser;
using Chula.Application.Features.Security.Users.Commands.DeleteUser;
using Chula.Application.Features.Security.Users.Commands.UpdateUser;
using Chula.Application.Features.Security.Users.Queries.GetUsers;
using Microsoft.AspNetCore.Mvc;

namespace Chula.API.Controllers;

public sealed class UsersController : BaseController
{
    [HttpGet]
    public async Task<ActionResult<IReadOnlyList<UserAccountDto>>> GetUsers(
        [FromQuery] string? search = null,
        [FromQuery] string? roleName = null,
        [FromQuery] bool includeInactive = true,
        CancellationToken cancellationToken = default)
    {
        return Ok(await Mediator.Send(new GetUsersQuery(search, roleName, includeInactive), cancellationToken));
    }

    [HttpPost]
    public async Task<ActionResult<Guid>> CreateUser(
        [FromBody] CreateUserCommand command,
        CancellationToken cancellationToken = default)
    {
        var externalId = await Mediator.Send(command, cancellationToken);
        return CreatedAtAction(nameof(GetUsers), new { externalId }, externalId);
    }

    [HttpPut("{externalId:guid}")]
    public async Task<ActionResult<Guid>> UpdateUser(
        Guid externalId,
        [FromBody] UpdateUserRequest request,
        CancellationToken cancellationToken = default)
    {
        var id = await Mediator.Send(
            new UpdateUserCommand(
                externalId,
                request.Email,
                request.DisplayNameTh,
                request.DisplayNameEn,
                request.RoleName,
                request.DepartmentExternalId,
                request.FacultyMemberExternalId,
                request.IsActive,
                request.NewPassword,
                request.MustChangePassword),
            cancellationToken);
        return Ok(id);
    }

    [HttpDelete("{externalId:guid}")]
    public async Task<IActionResult> DeleteUser(
        Guid externalId,
        CancellationToken cancellationToken = default)
    {
        await Mediator.Send(new DeleteUserCommand(externalId), cancellationToken);
        return NoContent();
    }
}

public sealed record UpdateUserRequest(
    string Email,
    string DisplayNameTh,
    string DisplayNameEn,
    string RoleName,
    Guid? DepartmentExternalId,
    Guid? FacultyMemberExternalId,
    bool IsActive,
    string? NewPassword = null,
    bool MustChangePassword = false);
