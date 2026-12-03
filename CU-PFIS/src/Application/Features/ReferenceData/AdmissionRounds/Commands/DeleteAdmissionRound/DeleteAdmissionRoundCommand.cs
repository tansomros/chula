using Chula.Application.Common.Exceptions;
using Chula.Application.Common.Interfaces;
using Chula.Application.Common.Security;
using Chula.Domain.Common;
using Chula.Domain.Entities.ReferenceData;
using MediatR;
using Microsoft.EntityFrameworkCore;

namespace Chula.Application.Features.ReferenceData.AdmissionRounds.Commands.DeleteAdmissionRound;

[RequirePermission(PermissionConstants.ReferenceData.Manage)]
public sealed record DeleteAdmissionRoundCommand(Guid ExternalId) : IRequest;

public sealed class DeleteAdmissionRoundCommandHandler
    : IRequestHandler<DeleteAdmissionRoundCommand>
{
    private readonly IChulaDbContext _context;

    public DeleteAdmissionRoundCommandHandler(IChulaDbContext context)
    {
        _context = context;
    }

    public async Task Handle(DeleteAdmissionRoundCommand request, CancellationToken cancellationToken)
    {
        var entity = await _context.AdmissionRounds
            .FirstOrDefaultAsync(x => x.ExternalId == request.ExternalId, cancellationToken)
            ?? throw new NotFoundException(nameof(AdmissionRound), request.ExternalId);

        var hasChildren = await _context.AdmissionRounds.AnyAsync(x => x.ParentRoundId == entity.Id, cancellationToken);
        if (hasChildren)
        {
            throw new DomainException("ไม่สามารถลบหมวดรอบรับเข้าที่มีรอบย่อยสังกัดอยู่ได้ (Cannot delete a category that still has sub-rounds).");
        }

        var inUseByStudents = await _context.Students.AnyAsync(x => x.AdmissionRoundId == entity.Id, cancellationToken);
        if (inUseByStudents)
        {
            throw new DomainException("ไม่สามารถลบรอบรับเข้าที่มีข้อมูลนิสิตอ้างอิงอยู่ได้ กรุณาปิดการใช้งานแทน (Cannot delete an admission round referenced by students; deactivate it instead).");
        }

        entity.Deactivate();
        _context.AdmissionRounds.Remove(entity);
        await _context.SaveChangesAsync(cancellationToken);
    }
}
