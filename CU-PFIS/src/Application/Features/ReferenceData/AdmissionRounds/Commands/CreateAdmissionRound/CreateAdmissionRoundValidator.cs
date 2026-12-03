using Chula.Application.Common.Interfaces;
using Chula.Domain.Enums.ReferenceData;
using FluentValidation;
using Microsoft.EntityFrameworkCore;

namespace Chula.Application.Features.ReferenceData.AdmissionRounds.Commands.CreateAdmissionRound;

public sealed class CreateAdmissionRoundValidator : AbstractValidator<CreateAdmissionRoundCommand>
{
    public CreateAdmissionRoundValidator(IChulaDbContext context)
    {
        RuleFor(x => x.Code)
            .NotEmpty()
            .MaximumLength(50)
            .MustAsync(async (code, ct) =>
            {
                var normalized = code.Trim().ToUpperInvariant();
                return !await context.AdmissionRounds.AnyAsync(r => r.Code == normalized, ct);
            })
            .WithMessage("รหัสรอบสมัครเข้าศึกษานี้มีอยู่ในระบบแล้ว (Admission round code already exists).");

        RuleFor(x => x.NameTh).NotEmpty().MaximumLength(200);
        RuleFor(x => x.NameEn).NotEmpty().MaximumLength(200);
        RuleFor(x => x.Tier).IsInEnum();
        RuleFor(x => x.SortOrder).GreaterThanOrEqualTo(0);

        When(x => x.Tier == AdmissionRoundTier.Tier1Category, () =>
        {
            RuleFor(x => x.ParentExternalId)
                .Null()
                .WithMessage("หมวดรอบรับเข้าหลัก (Tier 1) ต้องไม่ระบุหมวดแม่ (Tier 1 cannot have a parent).");
        });

        When(x => x.Tier == AdmissionRoundTier.Tier2SubRound, () =>
        {
            RuleFor(x => x.ParentExternalId)
                .NotNull()
                .WithMessage("รอบรับเข้าย่อย (Tier 2) ต้องระบุหมวดรอบรับเข้าหลัก (Tier 2 must specify a parent category).");
        });
    }
}
