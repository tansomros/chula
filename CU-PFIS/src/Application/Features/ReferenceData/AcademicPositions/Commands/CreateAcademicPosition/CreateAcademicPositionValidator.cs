using Chula.Application.Common.Interfaces;
using FluentValidation;
using Microsoft.EntityFrameworkCore;

namespace Chula.Application.Features.ReferenceData.AcademicPositions.Commands.CreateAcademicPosition;

public sealed class CreateAcademicPositionValidator : AbstractValidator<CreateAcademicPositionCommand>
{
    public CreateAcademicPositionValidator(IChulaDbContext context)
    {
        RuleFor(x => x.Code)
            .NotEmpty()
            .MaximumLength(50)
            .MustAsync(async (code, ct) =>
            {
                var normalized = code.Trim().ToUpperInvariant();
                return !await context.AcademicPositions.AnyAsync(p => p.Code == normalized, ct);
            })
            .WithMessage("รหัสตำแหน่งทางวิชาการนี้มีอยู่ในระบบแล้ว (Academic position code already exists).");

        RuleFor(x => x.TitleTh).NotEmpty().MaximumLength(150);
        RuleFor(x => x.TitleEn).NotEmpty().MaximumLength(150);
        RuleFor(x => x.ShortTitleTh).NotEmpty().MaximumLength(50);
        RuleFor(x => x.ShortTitleEn).NotEmpty().MaximumLength(50);
        RuleFor(x => x.SortOrder).GreaterThanOrEqualTo(0);
    }
}
