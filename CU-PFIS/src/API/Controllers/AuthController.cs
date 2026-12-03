using Chula.Application.Features.Security.Auth.Commands.ChangePassword;
using Chula.Application.Features.Security.Auth.Commands.Login;
using Chula.Application.Features.Security.Auth.Queries.GetCurrentUser;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace Chula.API.Controllers;

public sealed class AuthController : BaseController
{
    [AllowAnonymous]
    [HttpPost("login")]
    public async Task<ActionResult<AuthSessionDto>> Login(
        [FromBody] LoginCommand command,
        CancellationToken cancellationToken = default)
    {
        var session = await Mediator.Send(command, cancellationToken);
        return Ok(session);
    }

    [HttpGet("me")]
    public async Task<ActionResult<CurrentUserSessionDto>> GetCurrentUser(
        [FromQuery] string policyVersion = "2026.1",
        CancellationToken cancellationToken = default)
    {
        var result = await Mediator.Send(new GetCurrentUserQuery(policyVersion), cancellationToken);
        return Ok(result);
    }

    [HttpPost("change-password")]
    public async Task<IActionResult> ChangePassword(
        [FromBody] ChangePasswordCommand command,
        CancellationToken cancellationToken = default)
    {
        await Mediator.Send(command, cancellationToken);
        return NoContent();
    }
}
