using Chula.Application.Common.Exceptions;
using Chula.Application.Common.Interfaces;
using Chula.Application.Common.Security;
using Chula.Domain.Common;
using Chula.Domain.Entities.ReferenceData;
using MediatR;
using Microsoft.EntityFrameworkCore;

namespace Chula.Application.Features.ReferenceData.Departments.Commands.DeleteDepartment;

[RequirePermission(PermissionConstants.ReferenceData.Manage)]
public sealed record DeleteDepartmentCommand(Guid ExternalId) : IRequest<ReferenceDataMutationResult>;

public sealed class DeleteDepartmentCommandHandler
    : IRequestHandler<DeleteDepartmentCommand, ReferenceDataMutationResult>
{
    private readonly IChulaDbContext _context;
    private readonly ICuppepReferenceSyncService _cuppepSync;
    private readonly ICurrentUserService _currentUser;
    private readonly TimeProvider _timeProvider;

    public DeleteDepartmentCommandHandler(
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
        DeleteDepartmentCommand request,
        CancellationToken cancellationToken)
    {
        var entity = await _context.Departments
            .FirstOrDefaultAsync(x => x.ExternalId == request.ExternalId, cancellationToken)
            ?? throw new NotFoundException(nameof(Department), request.ExternalId);

        var inUseByFaculty = await _context.FacultyMembers.AnyAsync(x => x.DepartmentId == entity.Id, cancellationToken);
        var inUseByStudents = await _context.Students.AnyAsync(x => x.DepartmentId == entity.Id, cancellationToken);
        if (inUseByFaculty || inUseByStudents)
        {
            throw new DomainException("ไม่สามารถลบภาควิชาที่ถูกใช้งานอยู่ได้ กรุณาปิดการใช้งาน (Inactive) แทน (Cannot delete a department currently referenced by faculty or students; deactivate it instead).");
        }

        entity.Deactivate();
        _context.Departments.Remove(entity);
        await _context.SaveChangesAsync(cancellationToken);

        var actor = _currentUser.LoginName ?? _currentUser.UserId ?? "CU-PFIS";
        var syncResult = await _cuppepSync.SyncDepartmentAsync(entity, actor, cancellationToken);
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
