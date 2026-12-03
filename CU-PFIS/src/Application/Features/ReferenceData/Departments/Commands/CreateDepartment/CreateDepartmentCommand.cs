using Chula.Application.Common.Interfaces;
using Chula.Application.Common.Security;
using Chula.Domain.Entities.ReferenceData;
using MediatR;

namespace Chula.Application.Features.ReferenceData.Departments.Commands.CreateDepartment;

[RequirePermission(PermissionConstants.ReferenceData.Manage)]
public sealed record CreateDepartmentCommand(
    string Code,
    string NameTh,
    string NameEn) : IRequest<ReferenceDataMutationResult>;

public sealed class CreateDepartmentCommandHandler
    : IRequestHandler<CreateDepartmentCommand, ReferenceDataMutationResult>
{
    private readonly IChulaDbContext _context;
    private readonly ICuppepReferenceSyncService _cuppepSync;
    private readonly ICurrentUserService _currentUser;
    private readonly TimeProvider _timeProvider;

    public CreateDepartmentCommandHandler(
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
        CreateDepartmentCommand request,
        CancellationToken cancellationToken)
    {
        var entity = new Department(request.Code, request.NameTh, request.NameEn);
        _context.Departments.Add(entity);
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
