using FluentValidation;

namespace Chula.Application.Features.Security.Roles.Commands.UpdateRolePermissions;

public sealed class UpdateRolePermissionsValidator : AbstractValidator<UpdateRolePermissionsCommand>
{
    public UpdateRolePermissionsValidator()
    {
        RuleFor(x => x.RoleName)
            .NotEmpty()
            .MaximumLength(80);

        RuleFor(x => x.PermissionCodes)
            .NotNull();
    }
}
