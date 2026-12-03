using Chula.Application.Common.Exceptions;
using Chula.Application.Common.Interfaces;
using Chula.Application.Common.Security;
using Chula.Domain.Common;
using Chula.Domain.Entities.ReferenceData;
using MediatR;
using Microsoft.EntityFrameworkCore;

namespace Chula.Application.Features.ReferenceData.AcademicYears.Commands.DeleteAcademicYear;

[RequirePermission(PermissionConstants.ReferenceData.Manage)]
public sealed record DeleteAcademicYearCommand(Guid ExternalId) : IRequest;

public sealed class DeleteAcademicYearCommandHandler : IRequestHandler<DeleteAcademicYearCommand>
{
    private readonly IChulaDbContext _context;

    public DeleteAcademicYearCommandHandler(IChulaDbContext context)
    {
        _context = context;
    }

    public async Task Handle(DeleteAcademicYearCommand request, CancellationToken cancellationToken)
    {
        var entity = await _context.AcademicYears
            .FirstOrDefaultAsync(x => x.ExternalId == request.ExternalId, cancellationToken)
            ?? throw new NotFoundException(nameof(AcademicYear), request.ExternalId);

        var inUseByStudents = await _context.Students.AnyAsync(x => x.CohortAcademicYearId == entity.Id, cancellationToken);
        if (inUseByStudents)
        {
            throw new DomainException("ไม่สามารถลบปีการศึกษาที่มีข้อมูลนิสิตอ้างอิงอยู่ได้ กรุณาปิดการใช้งานแทน (Cannot delete an academic year referenced by students; deactivate it instead).");
        }

        entity.UnmarkAsCurrent();
        entity.Deactivate();
        _context.AcademicYears.Remove(entity);
        await _context.SaveChangesAsync(cancellationToken);
    }
}
