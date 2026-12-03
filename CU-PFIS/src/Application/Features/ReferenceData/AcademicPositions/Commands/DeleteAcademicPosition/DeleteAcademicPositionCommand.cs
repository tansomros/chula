using Chula.Application.Common.Exceptions;
using Chula.Application.Common.Interfaces;
using Chula.Application.Common.Security;
using Chula.Domain.Common;
using Chula.Domain.Entities.ReferenceData;
using MediatR;
using Microsoft.EntityFrameworkCore;

namespace Chula.Application.Features.ReferenceData.AcademicPositions.Commands.DeleteAcademicPosition;

[RequirePermission(PermissionConstants.ReferenceData.Manage)]
public sealed record DeleteAcademicPositionCommand(Guid ExternalId) : IRequest<ReferenceDataMutationResult>;

public sealed class DeleteAcademicPositionCommandHandler
    : IRequestHandler<DeleteAcademicPositionCommand, ReferenceDataMutationResult>
{
    private readonly IChulaDbContext _context;
    private readonly ICuppepReferenceSyncService _cuppepSync;
    private readonly ICurrentUserService _currentUser;
    private readonly TimeProvider _timeProvider;

    public DeleteAcademicPositionCommandHandler(
        IChulaDbContext context,
        ICuppepReferenceSyncService cuppepSync,
        ICurrentUserService currentUser,
        TimeProvider timeProvider)
    {
        _context = context;
        _cuppepSync = cuppepSync;
        _currentUser = currentUser;
        _timeProvider = timeProvider;
    }

    public async Task<ReferenceDataMutationResult> Handle(
        DeleteAcademicPositionCommand request,
        CancellationToken cancellationToken)
    {
        var entity = await _context.AcademicPositions
            .FirstOrDefaultAsync(x => x.ExternalId == request.ExternalId, cancellationToken)
            ?? throw new NotFoundException(nameof(AcademicPosition), request.ExternalId);

        var inUse = await _context.FacultyMembers.AnyAsync(x => x.AcademicPositionId == entity.Id, cancellationToken);
        if (inUse)
        {
            throw new DomainException("ไม่สามารถลบตำแหน่งทางวิชาการที่ถูกใช้งานอยู่ได้ กรุณาปิดการใช้งาน (Inactive) แทน (Cannot delete an academic position currently referenced by faculty members; deactivate it instead).");
        }

        entity.Deactivate();
        _context.AcademicPositions.Remove(entity);
        await _context.SaveChangesAsync(cancellationToken);

        var actor = _currentUser.LoginName ?? _currentUser.UserId ?? "CU-PFIS";
        var syncResult = await _cuppepSync.SyncAcademicPositionAsync(entity, actor, cancellationToken);
        if (syncResult.Synced && syncResult.CuppepRecordId.HasValue)
        {
            entity.MarkSyncedToCuppep(syncResult.CuppepRecordId.Value, _timeProvider.GetUtcNow());
            await _context.SaveChangesAsync(cancellationToken);
        }

        return new ReferenceDataMutationResult(
            entity.ExternalId,
            syncResult.Synced,
            entity.CuppepRecordId,
            syncResult.Warning);
    }
}
