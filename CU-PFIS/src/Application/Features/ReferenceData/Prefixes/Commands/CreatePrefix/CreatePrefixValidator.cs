using Chula.Application.Common.Interfaces;
using FluentValidation;
using Microsoft.EntityFrameworkCore;

namespace Chula.Application.Features.ReferenceData.Prefixes.Commands.CreatePrefix;

public sealed class CreatePrefixValidator : AbstractValidator<CreatePrefixCommand>
{
    public CreatePrefixValidator(IChulaDbContext context)
    {
        RuleFor(x => x.Code)
            .NotEmpty()
            .MaximumLength(50)
            .MustAsync(async (code, ct) =>
            {
                var normalized = code.Trim().ToUpperInvariant();
                return !await context.Prefixes.AnyAsync(p => p.Code == normalized, ct);
            })
            .WithMessage("รหัสคำนำหน้าชื่อนี้มีอยู่ในระบบแล้ว (Prefix code already exists).");

        RuleFor(x => x.NameTh)
            .NotEmpty()
            .MaximumLength(100);

        RuleFor(x => x.NameEn)
            .NotEmpty()
            .MaximumLength(100);

        RuleFor(x => x.SortOrder)
            .GreaterThanOrEqualTo(0);
    }
}
