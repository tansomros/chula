using Chula.Application.Common.Interfaces;
using FluentValidation;
using Microsoft.EntityFrameworkCore;

namespace Chula.Application.Features.ReferenceData.AdministrativePositions.Commands.CreateAdministrativePosition;

public sealed class CreateAdministrativePositionValidator
    : AbstractValidator<CreateAdministrativePositionCommand>
{
    public CreateAdministrativePositionValidator(IChulaDbContext context)
    {
        RuleFor(x => x.Code)
            .NotEmpty()
            .MaximumLength(50)
            .MustAsync(async (code, ct) =>
            {
                var normalized = code.Trim().ToUpperInvariant();
                return !await context.AdministrativePositions.AnyAsync(p => p.Code == normalized, ct);
            })
            .WithMessage("รหัสตำแหน่งทางบริหารนี้มีอยู่ในระบบแล้ว (Administrative position code already exists).");

        RuleFor(x => x.NameTh)
            .NotEmpty()
            .MaximumLength(200);

        RuleFor(x => x.NameEn)
            .NotEmpty()
            .MaximumLength(200);

        RuleFor(x => x.SortOrder)
            .GreaterThanOrEqualTo(0);
    }
}
