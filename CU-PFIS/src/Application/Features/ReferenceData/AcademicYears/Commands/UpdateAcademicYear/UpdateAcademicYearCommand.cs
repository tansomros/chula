using Chula.Application.Common.Exceptions;
using Chula.Application.Common.Interfaces;
using Chula.Application.Common.Security;
using Chula.Domain.Entities.ReferenceData;
using MediatR;
using Microsoft.EntityFrameworkCore;

namespace Chula.Application.Features.ReferenceData.AcademicYears.Commands.UpdateAcademicYear;

[RequirePermission(PermissionConstants.ReferenceData.Manage)]
public sealed record UpdateAcademicYearCommand(
    Guid ExternalId,
    int YearBe,
    DateOnly StartDate,
    DateOnly EndDate,
    bool IsCurrent,
    bool IsActive) : IRequest<Guid>;

public sealed class UpdateAcademicYearCommandHandler : IRequestHandler<UpdateAcademicYearCommand, Guid>
{
    private readonly IChulaDbContext _context;

    public UpdateAcademicYearCommandHandler(IChulaDbContext context)
    {
        _context = context;
    }

    public async Task<Guid> Handle(UpdateAcademicYearCommand request, CancellationToken cancellationToken)
    {
        var entity = await _context.AcademicYears
            .FirstOrDefaultAsync(x => x.ExternalId == request.ExternalId, cancellationToken)
            ?? throw new NotFoundException(nameof(AcademicYear), request.ExternalId);

        if (request.IsCurrent)
        {
            var otherCurrent = await _context.AcademicYears
                .Where(x => x.IsCurrent && x.Id != entity.Id)
                .ToListAsync(cancellationToken);

            foreach (var year in otherCurrent)
            {
                year.UnmarkAsCurrent();
            }

            entity.MarkAsCurrent();
        }
        else
        {
            entity.UnmarkAsCurrent();
        }

        entity.Update(request.YearBe, request.StartDate, request.EndDate);
        if (request.IsActive) entity.Activate();
        else entity.Deactivate();

        await _context.SaveChangesAsync(cancellationToken);
        return entity.ExternalId;
    }
}
