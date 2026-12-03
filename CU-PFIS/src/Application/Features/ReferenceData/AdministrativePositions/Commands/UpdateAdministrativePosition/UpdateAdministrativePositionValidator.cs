using Chula.Application.Common.Interfaces;
using FluentValidation;
using Microsoft.EntityFrameworkCore;

namespace Chula.Application.Features.ReferenceData.AdministrativePositions.Commands.UpdateAdministrativePosition;

public sealed class UpdateAdministrativePositionValidator
    : AbstractValidator<UpdateAdministrativePositionCommand>
{
    public UpdateAdministrativePositionValidator(IChulaDbContext context)
    {
        RuleFor(x => x.ExternalId).NotEmpty();

        RuleFor(x => x.Code)
            .NotEmpty()
            .MaximumLength(50)
            .MustAsync(async (cmd, code, ct) =>
            {
                var normalized = code.Trim().ToUpperInvariant();
                return !await context.AdministrativePositions.AnyAsync(
                    p => p.Code == normalized && p.ExternalId != cmd.ExternalId,
                    ct);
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
