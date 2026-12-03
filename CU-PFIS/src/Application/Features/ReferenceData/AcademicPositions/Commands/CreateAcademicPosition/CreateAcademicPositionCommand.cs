using Chula.Application.Common.Interfaces;
using Chula.Application.Common.Security;
using Chula.Domain.Entities.ReferenceData;
using MediatR;

namespace Chula.Application.Features.ReferenceData.AcademicPositions.Commands.CreateAcademicPosition;

[RequirePermission(PermissionConstants.ReferenceData.Manage)]
public sealed record CreateAcademicPositionCommand(
    string Code,
    string TitleTh,
    string TitleEn,
    string ShortTitleTh,
    string ShortTitleEn,
    int SortOrder = 0) : IRequest<ReferenceDataMutationResult>;

public sealed class CreateAcademicPositionCommandHandler
    : IRequestHandler<CreateAcademicPositionCommand, ReferenceDataMutationResult>
{
    private readonly IChulaDbContext _context;
    private readonly ICuppepReferenceSyncService _cuppepSync;
    private readonly ICurrentUserService _currentUser;
    private readonly TimeProvider _timeProvider;

    public CreateAcademicPositionCommandHandler(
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
        CreateAcademicPositionCommand request,
        CancellationToken cancellationToken)
    {
        var entity = new AcademicPosition(
            request.Code,
            request.TitleTh,
            request.TitleEn,
            request.ShortTitleTh,
            request.ShortTitleEn,
            request.SortOrder);

        _context.AcademicPositions.Add(entity);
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
