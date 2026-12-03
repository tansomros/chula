using Chula.Application.Common.Interfaces;
using FluentValidation;
using Microsoft.EntityFrameworkCore;

namespace Chula.Application.Features.ReferenceData.Departments.Commands.UpdateDepartment;

public sealed class UpdateDepartmentValidator : AbstractValidator<UpdateDepartmentCommand>
{
    public UpdateDepartmentValidator(IChulaDbContext context)
    {
        RuleFor(x => x.ExternalId).NotEmpty();

        RuleFor(x => x.Code)
            .NotEmpty()
            .MaximumLength(50)
            .MustAsync(async (cmd, code, ct) =>
            {
                var normalized = code.Trim().ToUpperInvariant();
                return !await context.Departments.AnyAsync(
                    d => d.Code == normalized && d.ExternalId != cmd.ExternalId,
                    ct);
            })
            .WithMessage("รหัสภาควิชานี้มีอยู่ในระบบแล้ว (Department code already exists).");

        RuleFor(x => x.NameTh).NotEmpty().MaximumLength(200);
        RuleFor(x => x.NameEn).NotEmpty().MaximumLength(200);
    }
}
