using Chula.Application.Common.Exceptions;
using Chula.Application.Common.Interfaces;
using Chula.Application.Common.Security;
using Chula.Domain.Entities.ReferenceData;
using MediatR;
using Microsoft.EntityFrameworkCore;

namespace Chula.Application.Features.ReferenceData.AcademicPositions.Commands.UpdateAcademicPosition;

[RequirePermission(PermissionConstants.ReferenceData.Manage)]
public sealed record UpdateAcademicPositionCommand(
    Guid ExternalId,
    string Code,
    string TitleTh,
    string TitleEn,
    string ShortTitleTh,
    string ShortTitleEn,
    int SortOrder,
    bool IsActive) : IRequest<ReferenceDataMutationResult>;

public sealed class UpdateAcademicPositionCommandHandler
    : IRequestHandler<UpdateAcademicPositionCommand, ReferenceDataMutationResult>
{
    private readonly IChulaDbContext _context;
    private readonly ICuppepReferenceSyncService _cuppepSync;
    private readonly ICurrentUserService _currentUser;
    private readonly TimeProvider _timeProvider;

    public UpdateAcademicPositionCommandHandler(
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
        UpdateAcademicPositionCommand request,
        CancellationToken cancellationToken)
    {
        var entity = await _context.AcademicPositions
            .FirstOrDefaultAsync(x => x.ExternalId == request.ExternalId, cancellationToken)
            ?? throw new NotFoundException(nameof(AcademicPosition), request.ExternalId);

        entity.Update(
            request.Code,
            request.TitleTh,
            request.TitleEn,
            request.ShortTitleTh,
            request.ShortTitleEn,
            request.SortOrder);

        if (request.IsActive) entity.Activate();
        else entity.Deactivate();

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
