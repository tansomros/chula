using Chula.Application.Common.Interfaces;
using FluentValidation;
using Microsoft.EntityFrameworkCore;

namespace Chula.Application.Features.ReferenceData.Majors.Commands.UpdateMajor;

public sealed class UpdateMajorValidator : AbstractValidator<UpdateMajorCommand>
{
    public UpdateMajorValidator(IChulaDbContext context)
    {
        RuleFor(x => x.ExternalId).NotEmpty();

        RuleFor(x => x.Code)
            .NotEmpty()
            .MaximumLength(50)
            .MustAsync(async (cmd, code, ct) =>
            {
                var normalized = code.Trim().ToUpperInvariant();
                return !await context.Majors.AnyAsync(
                    m => m.Code == normalized && m.ExternalId != cmd.ExternalId,
                    ct);
            })
            .WithMessage("รหัสสาขาวิชานี้มีอยู่ในระบบแล้ว (Major code already exists).");

        RuleFor(x => x.NameTh).NotEmpty().MaximumLength(200);
        RuleFor(x => x.NameEn).NotEmpty().MaximumLength(200);
    }
}
