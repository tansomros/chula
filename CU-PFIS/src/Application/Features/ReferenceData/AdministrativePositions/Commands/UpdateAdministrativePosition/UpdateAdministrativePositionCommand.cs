using Chula.Application.Common.Exceptions;
using Chula.Application.Common.Interfaces;
using Chula.Application.Common.Security;
using Chula.Domain.Entities.ReferenceData;
using MediatR;
using Microsoft.EntityFrameworkCore;

namespace Chula.Application.Features.ReferenceData.AdministrativePositions.Commands.UpdateAdministrativePosition;

[RequirePermission(PermissionConstants.ReferenceData.Manage)]
public sealed record UpdateAdministrativePositionCommand(
    Guid ExternalId,
    string Code,
    string NameTh,
    string NameEn,
    int SortOrder,
    bool IsActive) : IRequest<Guid>;

public sealed class UpdateAdministrativePositionCommandHandler
    : IRequestHandler<UpdateAdministrativePositionCommand, Guid>
{
    private readonly IChulaDbContext _context;

    public UpdateAdministrativePositionCommandHandler(IChulaDbContext context)
    {
        _context = context;
    }

    public async Task<Guid> Handle(
        UpdateAdministrativePositionCommand request,
        CancellationToken cancellationToken)
    {
        var entity = await _context.AdministrativePositions
            .FirstOrDefaultAsync(x => x.ExternalId == request.ExternalId, cancellationToken)
            ?? throw new NotFoundException(nameof(AdministrativePosition), request.ExternalId);

        entity.Update(request.Code, request.NameTh, request.NameEn, request.SortOrder);
        if (request.IsActive)
        {
            entity.Activate();
        }
        else
        {
            entity.Deactivate();
        }

        await _context.SaveChangesAsync(cancellationToken);
        return entity.ExternalId;
    }
}
