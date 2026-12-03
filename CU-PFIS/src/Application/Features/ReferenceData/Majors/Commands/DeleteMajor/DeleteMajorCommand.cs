using Chula.Application.Common.Exceptions;
using Chula.Application.Common.Interfaces;
using Chula.Application.Common.Security;
using Chula.Domain.Common;
using Chula.Domain.Entities.ReferenceData;
using MediatR;
using Microsoft.EntityFrameworkCore;

namespace Chula.Application.Features.ReferenceData.Majors.Commands.DeleteMajor;

[RequirePermission(PermissionConstants.ReferenceData.Manage)]
public sealed record DeleteMajorCommand(Guid ExternalId) : IRequest<ReferenceDataMutationResult>;

public sealed class DeleteMajorCommandHandler
    : IRequestHandler<DeleteMajorCommand, ReferenceDataMutationResult>
{
    private readonly IChulaDbContext _context;

    public DeleteMajorCommandHandler(IChulaDbContext context)
    {
        _context = context;
    }

    public async Task<ReferenceDataMutationResult> Handle(
        DeleteMajorCommand request,
        CancellationToken cancellationToken)
    {
        var entity = await _context.Majors
            .FirstOrDefaultAsync(x => x.ExternalId == request.ExternalId, cancellationToken)
            ?? throw new NotFoundException(nameof(Major), request.ExternalId);

        var inUseByStudents = await _context.Students.AnyAsync(x => x.MajorId == entity.Id, cancellationToken);
        if (inUseByStudents)
        {
            throw new DomainException("ไม่สามารถลบสาขาวิชาที่ถูกใช้งานอยู่ได้ กรุณาปิดการใช้งาน (Inactive) แทน (Cannot delete a major currently referenced by students; deactivate it instead).");
        }

        entity.Deactivate();
        _context.Majors.Remove(entity);
        await _context.SaveChangesAsync(cancellationToken);

        return new ReferenceDataMutationResult(entity.ExternalId, false, entity.CuppepRecordId, null);
    }
}
