using Chula.Application.Common.Interfaces;
using FluentValidation;
using Microsoft.EntityFrameworkCore;

namespace Chula.Application.Features.Security.Users.Commands.CreateUser;

public sealed class CreateUserValidator : AbstractValidator<CreateUserCommand>
{
    public CreateUserValidator(IChulaDbContext context)
    {
        RuleFor(x => x.LoginName)
            .NotEmpty()
            .MinimumLength(3)
            .MaximumLength(100)
            .MustAsync(async (login, ct) =>
            {
                var normalized = login.Trim().ToLowerInvariant();
                return !await context.UserAccounts.AnyAsync(u => u.LoginName == normalized, ct);
            })
            .WithMessage("ชื่อผู้ใช้งานนี้มีอยู่ในระบบแล้ว (Login name already exists).");

        RuleFor(x => x.Email)
            .NotEmpty()
            .EmailAddress()
            .MaximumLength(200)
            .MustAsync(async (email, ct) =>
            {
                var normalized = email.Trim().ToLowerInvariant();
                return !await context.UserAccounts.AnyAsync(u => u.Email == normalized, ct);
            })
            .WithMessage("อีเมลนี้ถูกใช้งานแล้วในระบบ (Email already exists).");

        RuleFor(x => x.DisplayNameTh).NotEmpty().MaximumLength(200);
        RuleFor(x => x.DisplayNameEn).NotEmpty().MaximumLength(200);

        RuleFor(x => x.Password)
            .NotEmpty()
            .MinimumLength(8)
            .WithMessage("รหัสผ่านต้องมีอย่างน้อย 8 ตัวอักษร (Password must be at least 8 characters).");

        RuleFor(x => x.RoleName).NotEmpty().MaximumLength(80);
    }
}
