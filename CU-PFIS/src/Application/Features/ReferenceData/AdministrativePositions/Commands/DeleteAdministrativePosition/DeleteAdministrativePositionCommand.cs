using Chula.Application.Common.Exceptions;
using Chula.Application.Common.Interfaces;
using Chula.Application.Common.Security;
using Chula.Domain.Entities.ReferenceData;
using MediatR;
using Microsoft.EntityFrameworkCore;

namespace Chula.Application.Features.ReferenceData.AdministrativePositions.Commands.DeleteAdministrativePosition;

[RequirePermission(PermissionConstants.ReferenceData.Manage)]
public sealed record DeleteAdministrativePositionCommand(Guid ExternalId) : IRequest;

public sealed class DeleteAdministrativePositionCommandHandler
    : IRequestHandler<DeleteAdministrativePositionCommand>
{
    private readonly IChulaDbContext _context;

    public DeleteAdministrativePositionCommandHandler(IChulaDbContext context)
    {
        _context = context;
    }

    public async Task Handle(
        DeleteAdministrativePositionCommand request,
        CancellationToken cancellationToken)
    {
        var entity = await _context.AdministrativePositions
            .FirstOrDefaultAsync(x => x.ExternalId == request.ExternalId, cancellationToken)
            ?? throw new NotFoundException(nameof(AdministrativePosition), request.ExternalId);

        entity.Deactivate();
        _context.AdministrativePositions.Remove(entity);
        await _context.SaveChangesAsync(cancellationToken);
    }
}
