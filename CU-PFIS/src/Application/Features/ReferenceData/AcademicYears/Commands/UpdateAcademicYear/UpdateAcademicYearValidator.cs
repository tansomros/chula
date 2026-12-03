using Chula.Application.Common.Interfaces;
using FluentValidation;
using Microsoft.EntityFrameworkCore;

namespace Chula.Application.Features.ReferenceData.AcademicYears.Commands.UpdateAcademicYear;

public sealed class UpdateAcademicYearValidator : AbstractValidator<UpdateAcademicYearCommand>
{
    public UpdateAcademicYearValidator(IChulaDbContext context)
    {
        RuleFor(x => x.ExternalId).NotEmpty();

        RuleFor(x => x.YearBe)
            .InclusiveBetween(2500, 2700)
            .MustAsync(async (cmd, yearBe, ct) =>
                !await context.AcademicYears.AnyAsync(
                    y => y.YearBe == yearBe && y.ExternalId != cmd.ExternalId,
                    ct))
            .WithMessage("ปีการศึกษานี้มีอยู่ในระบบแล้ว (Academic year already exists).");

        RuleFor(x => x.EndDate)
            .GreaterThanOrEqualTo(x => x.StartDate)
            .WithMessage("วันสิ้นสุดต้องมากกว่าหรือเท่ากับวันเริ่มต้น (EndDate must be >= StartDate).");
    }
}
