using Chula.Application.Common.Interfaces;
using FluentValidation;
using Microsoft.EntityFrameworkCore;

namespace Chula.Application.Features.ReferenceData.Majors.Commands.CreateMajor;

public sealed class CreateMajorValidator : AbstractValidator<CreateMajorCommand>
{
    public CreateMajorValidator(IChulaDbContext context)
    {
        RuleFor(x => x.Code)
            .NotEmpty()
            .MaximumLength(50)
            .MustAsync(async (code, ct) =>
            {
                var normalized = code.Trim().ToUpperInvariant();
                return !await context.Majors.AnyAsync(m => m.Code == normalized, ct);
            })
            .WithMessage("รหัสสาขาวิชานี้มีอยู่ในระบบแล้ว (Major code already exists).");

        RuleFor(x => x.NameTh).NotEmpty().MaximumLength(200);
        RuleFor(x => x.NameEn).NotEmpty().MaximumLength(200);
    }
}
