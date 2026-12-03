using Chula.Application.Common.Interfaces;
using FluentValidation;
using Microsoft.EntityFrameworkCore;

namespace Chula.Application.Features.Security.Users.Commands.UpdateUser;

public sealed class UpdateUserValidator : AbstractValidator<UpdateUserCommand>
{
    public UpdateUserValidator(IChulaDbContext context)
    {
        RuleFor(x => x.ExternalId).NotEmpty();

        RuleFor(x => x.Email)
            .NotEmpty()
            .EmailAddress()
            .MaximumLength(200)
            .MustAsync(async (cmd, email, ct) =>
            {
                var normalized = email.Trim().ToLowerInvariant();
                return !await context.UserAccounts.AnyAsync(
                    u => u.Email == normalized && u.ExternalId != cmd.ExternalId,
                    ct);
            })
            .WithMessage("อีเมลนี้ถูกใช้งานแล้วในระบบ (Email already exists).");

        RuleFor(x => x.DisplayNameTh).NotEmpty().MaximumLength(200);
        RuleFor(x => x.DisplayNameEn).NotEmpty().MaximumLength(200);
        RuleFor(x => x.RoleName).NotEmpty().MaximumLength(80);

        When(x => !string.IsNullOrWhiteSpace(x.NewPassword), () =>
        {
            RuleFor(x => x.NewPassword!)
                .MinimumLength(8)
                .WithMessage("รหัสผ่านใหม่ต้องมีอย่างน้อย 8 ตัวอักษร (New password must be at least 8 characters).");
        });
    }
}
