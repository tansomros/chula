using FluentValidation;

namespace Chula.Application.Features.Security.Auth.Commands.ChangePassword;

public sealed class ChangePasswordValidator : AbstractValidator<ChangePasswordCommand>
{
    public ChangePasswordValidator()
    {
        RuleFor(x => x.CurrentPassword).NotEmpty();

        RuleFor(x => x.NewPassword)
            .NotEmpty()
            .MinimumLength(8)
            .WithMessage("รหัสผ่านใหม่ต้องมีอย่างน้อย 8 ตัวอักษร (New password must be at least 8 characters).")
            .NotEqual(x => x.CurrentPassword)
            .WithMessage("รหัสผ่านใหม่ต้องไม่ซ้ำกับรหัสผ่านเดิม (New password must differ from current password).");
    }
}
