using Chula.Application.Common.Interfaces;
using Chula.Application.Common.Security;
using Chula.Domain.Entities.ReferenceData;
using MediatR;

namespace Chula.Application.Features.ReferenceData.Prefixes.Commands.CreatePrefix;

[RequirePermission(PermissionConstants.ReferenceData.Manage)]
public sealed record CreatePrefixCommand(
    string Code,
    string NameTh,
    string NameEn,
    bool IsStudent = false,
    bool IsTeacher = true,
    bool IsPreceptor = false,
    int SortOrder = 0) : IRequest<ReferenceDataMutationResult>;

public sealed class CreatePrefixCommandHandler
    : IRequestHandler<CreatePrefixCommand, ReferenceDataMutationResult>
{
    private readonly IChulaDbContext _context;
    private readonly ICuppepReferenceSyncService _cuppepSync;
    private readonly ICurrentUserService _currentUser;
    private readonly TimeProvider _timeProvider;

    public CreatePrefixCommandHandler(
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
        CreatePrefixCommand request,
        CancellationToken cancellationToken)
    {
        var entity = new Prefix(
            request.Code,
            request.NameTh,
            request.NameEn,
            request.IsStudent,
            request.IsTeacher,
            request.IsPreceptor,
            request.SortOrder);

        _context.Prefixes.Add(entity);
        await _context.SaveChangesAsync(cancellationToken);

        var actor = _currentUser.LoginName ?? _currentUser.UserId ?? "CU-PFIS";
        var syncResult = await _cuppepSync.SyncPrefixAsync(entity, actor, cancellationToken);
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
