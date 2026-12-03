using System.Security.Claims;
using Chula.Application.Common.Interfaces;

namespace Chula.API.Infrastructure;

/// <summary>
/// Validates standard RFC 7519 Bearer JWT tokens on incoming API requests and builds the ClaimsPrincipal.
/// Always active in all environments (Development, Staging, Production).
/// </summary>
public sealed class JwtTokenAuthenticationMiddleware
{
    private readonly RequestDelegate _next;

    public JwtTokenAuthenticationMiddleware(RequestDelegate next)
    {
        _next = next;
    }

    public async Task InvokeAsync(HttpContext context, IJwtTokenService jwtTokenService)
    {
        var authHeader = context.Request.Headers.Authorization.FirstOrDefault();
        if (!string.IsNullOrWhiteSpace(authHeader) &&
            authHeader.StartsWith("Bearer ", StringComparison.OrdinalIgnoreCase))
        {
            var token = authHeader["Bearer ".Length..].Trim();
            var validated = jwtTokenService.ValidateToken(token);
            if (validated is not null)
            {
                var claims = new List<Claim>
                {
                    new(ClaimTypes.NameIdentifier, validated.UserId),
                    new(ClaimTypes.Name, validated.LoginName),
                    new(ClaimTypes.Role, validated.RoleName)
                };

                foreach (var permission in validated.Permissions)
                {
                    claims.Add(new Claim("permission", permission));
                }

                if (validated.DepartmentExternalId.HasValue)
                {
                    claims.Add(new Claim("department_external_id", validated.DepartmentExternalId.Value.ToString()));
                }

                if (validated.FacultyMemberExternalId.HasValue)
                {
                    claims.Add(new Claim("faculty_member_external_id", validated.FacultyMemberExternalId.Value.ToString()));
                }

                var identity = new ClaimsIdentity(claims, "BearerJwt");
                context.User = new ClaimsPrincipal(identity);
            }
        }

        await _next(context);
    }
}
