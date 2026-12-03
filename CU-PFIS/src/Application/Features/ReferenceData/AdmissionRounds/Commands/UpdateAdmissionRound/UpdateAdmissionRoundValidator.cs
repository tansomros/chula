using Chula.Application.Common.Interfaces;
using Chula.Domain.Enums.ReferenceData;
using FluentValidation;
using Microsoft.EntityFrameworkCore;

namespace Chula.Application.Features.ReferenceData.AdmissionRounds.Commands.UpdateAdmissionRound;

public sealed class UpdateAdmissionRoundValidator : AbstractValidator<UpdateAdmissionRoundCommand>
{
    public UpdateAdmissionRoundValidator(IChulaDbContext context)
    {
        RuleFor(x => x.ExternalId).NotEmpty();

        RuleFor(x => x.Code)
            .NotEmpty()
            .MaximumLength(50)
            .MustAsync(async (cmd, code, ct) =>
            {
                var normalized = code.Trim().ToUpperInvariant();
                return !await context.AdmissionRounds.AnyAsync(
                    r => r.Code == normalized && r.ExternalId != cmd.ExternalId,
                    ct);
            })
            .WithMessage("รหัสรอบสมัครเข้าศึกษานี้มีอยู่ในระบบแล้ว (Admission round code already exists).");

        RuleFor(x => x.NameTh).NotEmpty().MaximumLength(200);
        RuleFor(x => x.NameEn).NotEmpty().MaximumLength(200);
        RuleFor(x => x.Tier).IsInEnum();
        RuleFor(x => x.SortOrder).GreaterThanOrEqualTo(0);

        When(x => x.Tier == AdmissionRoundTier.Tier1Category, () =>
        {
            RuleFor(x => x.ParentExternalId).Null();
        });

        When(x => x.Tier == AdmissionRoundTier.Tier2SubRound, () =>
        {
            RuleFor(x => x.ParentExternalId).NotNull();
        });
    }
}
